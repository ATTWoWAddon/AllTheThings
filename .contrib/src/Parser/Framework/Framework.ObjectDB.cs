using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;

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
			int[] patch = Config["DataPatch"];
			string[] tags = Config["PreProcessorTags"];
			// Include unsupported expansion tags too. An inherited RETAIL tag
			// must not hide a conflicting target such as WOD.
			var targets = new HashSet<string>(tags);
			targets.IntersectWith(FIRST_EXPANSION_PHASE.Keys.Concat(new[] { "RETAIL", "PTR", "PTR2", "BETA", "TALEBOUND" }));

			// Both special Classic builds also define CLASSIC. Beta and Talebound
			// inherit RETAIL, so only the live Standard output can select Retail.
			if (targets.Contains("FOREVER") || targets.Contains("SEASON_OF_DISCOVERY"))
				targets.Remove("CLASSIC");
			string target = targets.Count == 1 ? targets.Single() : null;
			// The project's Classic configs extend through TWW. From MID onward
			// an expansion starts at ten times its patch major (MID 120, TLT 130).
			// Check both inherited settings without pinning Retail to one expansion.
			bool retailPhase = phase != null && FIRST_EXPANSION_PHASE.TryGetValue(phase, out int firstPhase)
				&& firstPhase >= FIRST_EXPANSION_PHASE["MID"]
				&& patch != null && patch.Length > 0 && firstPhase == 10L * patch[0];
			return (target, folder, phase) switch
			{
				("RETAIL", "Standard", _) when retailPhase && !tags.Contains("ANYCLASSIC") => "Retail",
				("CLASSIC", "Vanilla", "CLASSIC") => "Classic",
				("SEASON_OF_DISCOVERY", "VanillaSOD", "SEASON_OF_DISCOVERY") => "Classic",
				("FOREVER", "Camelot", "FOREVER") => "Forever",
				("TBC", "TBC", "TBC") => "Burning Crusade",
				("WRATH", "Wrath", "WRATH") => "Wrath",
				("CATA", "Cata", "CATA") => "Cataclysm",
				("MOP", "Mists", "MOP") => "Mists",
				_ => throw new InvalidDataException($"UseObjectDBTsv requires one supported build. " +
					$"db-relative='{folder}', DataPhase='{phase}', DataPatch=[{string.Join(",", patch ?? Array.Empty<int>())}], " +
					$"PreProcessorTags=[{string.Join(", ", tags)}].")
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

			/**
			 * @brief Recognize an ATT label that decorates the edition's complete English name.
			 * @param english Final Lua English name before export.
			 * @param ignoreWowhead Lua flags a manually maintained label, such as a fish school.
			 * @return True for color, numbered steps, or a qualified manually maintained name.
			 * @note Only protect additions to the complete name. A spelling correction or
			 * an unchanged name with ignorewowhead still permits ordinary translations.
			 */
			public bool IsAnnotated(string english, bool ignoreWowhead)
			{
				if (!IsLiteral("en") || string.IsNullOrEmpty(english)) return false;
				string original = (string)this["en"];
				if (original == english || string.IsNullOrWhiteSpace(original)) return false;
				string plain = Regex.Replace(english, @"\|c[0-9a-fA-F]{8}|\|r", "");
				if (!ignoreWowhead && plain == english && !Regex.IsMatch(english, @"#[0-9]+|\bStep [0-9]+:"))
					return false;
				int index = plain.IndexOf(original, StringComparison.Ordinal);
				if (index < 0) return false;
				int end = index + original.Length;
				return (index == 0 || char.IsWhiteSpace(plain[index - 1])) &&
					(end == plain.Length || char.IsWhiteSpace(plain[end]));
			}

			/** @brief Keep only actual Lua or harvested fields for opt-outs and source-like debug exports. */
			public Dictionary<string, object> LuaNames() =>
				this.Where(name => !IsLiteral(name.Key)).ToDictionary(p => p.Key, p => p.Value);

			/**
			 * @brief Decide whether identical parent and child strings have the same meaning.
			 * @param locale Child locale being considered for omission.
			 * @param parent Locale the client would inherit.
			 * @param name Their shared raw text, before quoting.
			 * @return True for ordinary duplicates. Only Lua can supply an expression or placeholder.
			 */
			public bool CanInherit(string locale, string parent, string name) =>
				IsLiteral(locale) == IsLiteral(parent) ||
				(!IsExportStringRawAPI(name) && !IsExportStringVerbatim(name) && name != ObjectHarvester.TODO_NAME);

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
		 * @brief Normalize Lua text before applying any overrides to an object's names.
		 * @param id Object ID used to locate malformed input.
		 * @param value Parsed text table or a single English string, including an explicit blank.
		 * @return The supplied locales, or null when an empty table supplies none.
		 * @throws InvalidDataException Lua supplied a non-string name or an invalid table shape.
		 */
		private static Dictionary<string, object> ObjectNamesFromLua(long id, object value)
		{
			if (value is string english) return new Dictionary<string, object> { ["en"] = english };
			// ParseAsObject cannot infer key types for {} and returns an empty list.
			if (value is List<object> { Count: 0 }) return null;
			if (!(value is Dictionary<string, object> locales))
				throw new InvalidDataException($"ObjectDB[{id}].text must be a string or a locale table.");
			foreach (var locale in locales)
			{
				if (!(locale.Value is string))
					throw new InvalidDataException($"ObjectDB[{id}].text.{locale.Key} must be a string.");
			}
			return locales.Count == 0 ? null : locales;
		}

		/**
		 * @brief Extract only the translations a consolidated object group can safely share.
		 * @param ids Nonempty group with the same Lua readable label.
		 * @param translations Per-ID assignments after fallback and literal quoting.
		 * @return Shared assignments by locale, removed from the individual output.
		 * @note A missing assignment inherits that ID's previous value. Leave mixed
		 * groups intact so a translation cannot leak to a sibling or be discarded.
		 */
		private static Dictionary<string, string> TakeSharedObjectNames(List<long> ids,
			Dictionary<string, Dictionary<long, string>> translations)
		{
			var shared = new Dictionary<string, string>();
			foreach (var locale in translations)
			{
				var names = locale.Value;
				if (!names.TryGetValue(ids[0], out string first) ||
					!ids.All(id => names.TryGetValue(id, out string name) && name == first)) continue;
				shared.Add(locale.Key, first);
				foreach (long id in ids) names.Remove(id);
			}
			return shared;
		}

		/**
		 * @brief Merge parsed Lua ObjectDB entries after Lua has resolved shard, Dynamic and conditional values.
		 * @param db Object IDs and the fields supplied by Lua. Scalar text overrides English alone.
		 * @throws InvalidDataException A Lua entry or its text field has an invalid shape.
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
				// Validate text before publishing any fields. Read all metadata before
				// deciding how to apply the names, independent of Lua field order.
				var locales = data.TryGetValue("text", out object text) ? ObjectNamesFromLua(pair.Key, text) : null;
				if (!ObjectDB.TryGetValue(pair.Key, out var entry))
					ObjectDB[pair.Key] = entry = new Dictionary<string, object>();
				foreach (var field in data)
				{
					if (field.Key != "text") entry[field.Key] = field.Value;
				}

				// Decide before overwriting English. A new child locale would hide
				// the step, number or color previously inherited from Lua.
				entry.TryGetValue("text", out object current);
				var names = current as Dictionary<string, object>;
				if (names is TsvObjectText tsv)
				{
					bool ignoreTsv = entry.TryGetValue("ignoretsv", out bool skip) && skip;
					bool ignoreWowhead = entry.TryGetValue("ignorewowhead", out bool manual) && manual;
					if (ignoreTsv || (locales != null && locales.TryGetValue("en", out string english) &&
						tsv.IsAnnotated(english, ignoreWowhead)))
						names = tsv.LuaNames();
				}

				if (names == null || names.Count == 0) names = locales;
				else if (locales != null)
				{
					foreach (var locale in locales) SetObjectName(names, locale.Key, locale.Value);
				}
				if (names == null) entry.Remove("text");
				else entry["text"] = names;
			}
		}
	}
}
