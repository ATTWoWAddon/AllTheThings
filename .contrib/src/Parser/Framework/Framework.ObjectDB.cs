using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;

namespace ATT
{
	/** @brief Build the Parser's ObjectDB from optional literal names and the final Lua records. */
	public static partial class Framework
	{
		/**
		 * @brief Start a fresh ObjectDB after applying all configuration layers, before any merges.
		 * @param directory Directory relative to the build's working directory, or an absolute test path.
		 * @throws InvalidDataException The enabled target is ambiguous, unsupported or has invalid TSV data.
		 * @note Disabled builds never inspect the path. File errors propagate and no partial index is published.
		 */
		internal static void InitializeObjectDB(string directory)
		{
			var objects = new Dictionary<long, IDictionary<string, object>>();
			if (Config["UseObjectDBTsv"])
			{
				string flavor = ObjectDBFlavor();
				foreach (var row in ObjectDBTsv.Read(Path.GetFullPath(directory), flavor))
				{
					var text = new TsvObjectText(row.Names);
					if (text.Count != 0)
						objects.Add(row.ObjectId, new Dictionary<string, object> { ["text"] = text });
				}
			}
			ObjectDB = objects;
		}

		/**
		 * @brief Match the effective build, never the name of a config file or the harvester's search order.
		 * @return The exact Wowhead edition for this build.
		 * @throws InvalidDataException No single supported target matches the merged settings.
		 */
		private static string ObjectDBFlavor()
		{
			string folder = ((string)Config["db-relative"])?.TrimEnd('/', '\\');
			string phase = Config["DataPhase"];
			string[] tags = Config["PreProcessorTags"];
			// Include unsupported expansion tags too. An inherited RETAIL tag
			// must not hide a conflicting target such as WOD.
			var targets = new HashSet<string>(tags);
			targets.IntersectWith(FIRST_EXPANSION_PHASE.Keys.Concat(new[] { "RETAIL", "PTR", "PTR2", "BETA", "TALEBOUND" }));

			// Both special Classic builds also define CLASSIC. Beta and Talebound
			// inherit RETAIL, so only the live Standard output can select Retail.
			// Its DataPhase follows the current expansion as the game advances.
			if (targets.Contains("FOREVER") || targets.Contains("SEASON_OF_DISCOVERY"))
				targets.Remove("CLASSIC");
			string target = targets.Count == 1 ? targets.Single() : null;
			return (target, folder, phase) switch
			{
				("RETAIL", "Standard", _) when !tags.Contains("ANYCLASSIC") => "Retail",
				("CLASSIC", "Vanilla", "CLASSIC") => "Classic",
				("SEASON_OF_DISCOVERY", "VanillaSOD", "SEASON_OF_DISCOVERY") => "Classic",
				("FOREVER", "Camelot", "FOREVER") => "Forever",
				("TBC", "TBC", "TBC") => "Burning Crusade",
				("WRATH", "Wrath", "WRATH") => "Wrath",
				("CATA", "Cata", "CATA") => "Cataclysm",
				("MOP", "Mists", "MOP") => "Mists",
				_ => throw new InvalidDataException($"UseObjectDBTsv requires one supported build. " +
					$"db-relative='{folder}', DataPhase='{phase}', PreProcessorTags=[{string.Join(", ", tags)}].")
			};
		}

		/**
		 * @brief Keep ordinary writable strings and one provenance bit per TSV column.
		 * @note Equal strings can mean different things in Lua and TSV. Tracking the source on the
		 * text dictionary avoids retaining rows or a second index of object IDs and names.
		 */
		private sealed class TsvObjectText : Dictionary<string, object>
		{
			private int tsvColumns;

			/**
			 * @brief Copy nonempty names, retaining all whitespace.
			 * @param names One validated row, already decoded by the TSV reader.
			 */
			public TsvObjectText(IReadOnlyDictionary<string, string> names) : base(names.Count)
			{
				foreach (var name in names)
				{
					if (name.Value.Length == 0) continue;
					Add(name.Key, name.Value);
					tsvColumns |= ColumnBit(name.Key);
				}
			}

			/** @brief The eleven name columns fit in an integer. Lua-only fields have no bit. */
			private static int ColumnBit(string locale)
			{
				int column = ObjectDBTsv.LocaleColumn(locale);
				return column < 0 ? 0 : 1 << column;
			}

			/** @brief Whether this locale still comes directly from the TSV. */
			public bool IsLiteral(string locale) => (tsvColumns & ColumnBit(locale)) != 0;

			/** @brief A later source owns this locale even when it supplies an empty or identical string. */
			public void Override(string locale, object value)
			{
				tsvColumns &= ~ColumnBit(locale);
				this[locale] = value;
			}

			/**
			 * @brief Quote a TSV name after the normal locale comparisons.
			 * @param locale Locale of the name being exported.
			 * @param name The unmodified name or Lua expression.
			 * @return Lua values pass through. For TSV, the exporter's verbatim marker
			 * prevents reinterpreting or re-quoting an already escaped Lua string.
			 */
			public string ForExport(string locale, string name)
			{
				if (!IsLiteral(locale)) return name;
				return "~\"" + name.Replace("\\", "\\\\").Replace("\"", "\\\"")
					.Replace("\t", "\\t").Replace("\r", "\\r").Replace("\n", "\\n") + "\"";
			}

			/**
			 * @brief Protect literals before the colorizer interprets leading tildes.
			 * @return A temporary copy for color expressions. Leave the original names
			 * and their source bits intact for debug output and subsequent exports.
			 */
			public Dictionary<string, object> ForColorization() => this.ToDictionary(
				p => p.Key, p => p.Value is string name ? ForExport(p.Key, name) : p.Value);
		}

		/**
		 * @brief Apply a Lua or harvested name without replacing the other locales.
		 * @param text The object's writable locale dictionary.
		 * @param locale Locale supplied by the later source.
		 * @param value Replacement value, including an explicitly empty Lua string.
		 */
		internal static void SetObjectName(Dictionary<string, object> text, string locale, object value)
		{
			if (text is TsvObjectText tsv) tsv.Override(locale, value);
			else text[locale] = value;
		}

		/**
		 * @brief Merge parsed Lua ObjectDB entries after Lua has resolved shard, Dynamic and conditional values.
		 * @param db Object IDs and the fields supplied by Lua. Scalar text overrides English alone.
		 * @throws InvalidDataException A Lua entry is not a field dictionary.
		 */
		private static void MergeObjectDB(Dictionary<long, object> db)
		{
			foreach (var pair in db)
			{
				if (!(pair.Value is Dictionary<string, object> data))
				{
					ThrowBadFormatDB("ObjectDB", pair);
					continue;
				}
				if (!ObjectDB.TryGetValue(pair.Key, out var entry))
					ObjectDB[pair.Key] = entry = new Dictionary<string, object>();

				foreach (var field in data)
				{
					if (field.Key != "text")
					{
						entry[field.Key] = field.Value;
						continue;
					}

					if (!entry.TryGetValue("text", out var current) || !(current is Dictionary<string, object> names))
					{
						entry["text"] = field.Value as Dictionary<string, object>
							?? new Dictionary<string, object> { ["en"] = field.Value };
					}
					else if (field.Value is Dictionary<string, object> locales)
					{
						foreach (var locale in locales) SetObjectName(names, locale.Key, locale.Value);
					}
					else
					{
						SetObjectName(names, "en", field.Value);
					}
				}
			}
		}
	}
}
