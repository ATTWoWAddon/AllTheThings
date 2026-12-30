using NLua;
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
						objects.Add(row.ObjectId, new TsvObjectEntry(text));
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
			string phase = CURRENT_RELEASE_PHASE_NAME;
			// ApplyConfigSettings normalizes both [12,1,7,build] and [120107] to
			// 120107. The last four digits are the minor and patch components.
			long major = CURRENT_SHORT_RELEASE_VERSION / 10000;
			// Classic phase IDs do not encode a major version (TBC starts at 17).
			// From MID onward, live Retail phases start at ten times the major.
			string flavor = (folder, phase, major) switch
			{
				("Standard", _, _) when CURRENT_RELEASE_PHASE >= FIRST_EXPANSION_PHASE["MID"]
					&& CURRENT_RELEASE_PHASE == 10 * major => "Retail",
				("Vanilla", "CLASSIC", 1) => "Classic",
				("VanillaSOD", "SEASON_OF_DISCOVERY", 1) => "Classic",
				("Camelot", "FOREVER", 1) => "Forever",
				("TBC", "TBC", 2) => "Burning Crusade",
				("Wrath", "WRATH", 3) => "Wrath",
				("Cata", "CATA", 4) => "Cataclysm",
				("Mists", "MOP", 5) => "Mists",
				_ => null
			};

			// Auxiliary flags can enable another edition's Lua even when the
			// primary tag is unambiguous. They cannot replace the primary tag.
			string target = flavor == "Retail" ? "RETAIL" : phase;
			var tags = PreProcessorTags;
			// ANYCLASSIC controls both the phase cap and Lua conditions. Checking
			// only the tags that are present would miss a Classic overlay without it.
			bool matchesFamily = tags.Contains("ANYCLASSIC") == (target != "RETAIL");
			if (flavor != null && matchesFamily && tags.Contains(target) &&
				tags.All(tag => IsObjectDBTagCompatible(tag, target)))
				return flavor;

			int[] patch = Config["DataPatch"];
			string hint = flavor != null && !matchesFamily ? "Set ANYCLASSIC for Classic builds only. " : "";
			throw new InvalidDataException("UseObjectDBTsv requires one supported build. " + hint +
				$"db-relative='{folder}', DataPhase='{phase}', DataPatch=[{string.Join(",", patch ?? Array.Empty<int>())}], " +
				$"PreProcessorTags=[{string.Join(", ", tags)}].");
		}

		/**
		 * @brief Check a preprocessor tag against the selected primary build tag.
		 * @note Both special Classic builds also define CLASSIC. Unrelated feature
		 * flags are allowed, but a second expansion or a test client is not.
		 */
		private static bool IsObjectDBTagCompatible(string tag, string target)
		{
			if (tag == target) return true;
			return tag switch
			{
				"RETAIL" or "PTR" or "PTR2" or "BETA" or "TALEBOUND" => false,
				"CLASSIC" => target is "FOREVER" or "SEASON_OF_DISCOVERY",
				"CLASSICERA" => target == "CLASSIC",
				"SEASON_OF_MASTERY" => target == "SEASON_OF_DISCOVERY",
				"CLASSIC_ANNIVERSARY" => target == "TBC",
				"CAMELOT" => target == "FOREVER",
				"MOP_BEFORE_SOO" => target == "MOP",
				_ => !FIRST_EXPANSION_PHASE.ContainsKey(tag)
			};
		}

		/**
		 * @brief Keep the merged names available even when a Lua label hides TSV translations.
		 * @note A later file or callback can remove the label or clear ignoretsv. The visible
		 * text may then be missing altogether, so retain the original dictionary on the entry.
		 */
		private sealed class TsvObjectEntry : Dictionary<string, object>
		{
			public TsvObjectText Names { get; }

			/** @brief Share one dictionary until a protected label needs a Lua-only view. */
			public TsvObjectEntry(TsvObjectText names)
			{
				Names = names;
				this["text"] = names;
			}
		}

		/**
		 * @brief Keep ordinary writable strings and one provenance bit per TSV column.
		 * @note Equal strings can mean different things in Lua and TSV. Tracking the source on the
		 * text dictionary avoids retaining rows or a second index of object IDs and names.
		 */
		private sealed class TsvObjectText : Dictionary<string, object>
		{
			private readonly string originalEnglish;
			private int tsvColumns;

			/**
			 * @brief Copy nonempty names, retaining all whitespace.
			 * @param names One validated row, already decoded by the TSV reader.
			 */
			public TsvObjectText(IReadOnlyDictionary<string, string> names) : base(names.Count)
			{
				// Lua can replace English before another batch supplies ignorewowhead.
				originalEnglish = names["en"];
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
				if (string.IsNullOrEmpty(english) || originalEnglish == english ||
					string.IsNullOrWhiteSpace(originalEnglish)) return false;
				// Only the color controls accept either case. Match the English
				// name exactly, even when a control splits a word.
				string plain = Regex.Replace(english, @"\|[cC][0-9a-fA-F]{8}|\|[rR]", "");
				if (!ignoreWowhead && plain == english && !Regex.IsMatch(english, @"#[0-9]+|\bStep [0-9]+:"))
					return false;
				// Punctuation can enclose the name in [Gate] #2 or Step 3:Gate.
				// Word characters on either side still rule out OuterGate and Gateway.
				return Regex.IsMatch(plain, @"(?<!\w)" + Regex.Escape(originalEnglish) + @"(?!\w)");
			}

			/** @brief Keep only actual Lua or harvested fields for opt-outs and source-like debug exports. */
			public Dictionary<string, object> LuaNames() =>
				this.Where(name => !IsLiteral(name.Key)).ToDictionary(p => p.Key, p => p.Value);

			/**
			 * @brief Decide whether identical parent and child strings have the same meaning.
			 * @param locale Child locale being considered for omission.
			 * @param parent Locale the client would inherit.
			 * @param name Their shared raw text, before quoting.
			 * @return True when omitting the child preserves the exported value.
			 */
			public bool CanInherit(string locale, string parent, string name)
			{
				if (IsLiteral(locale) == IsLiteral(parent)) return true;
				if (IsExportStringRawAPI(name) || IsExportStringVerbatim(name) || name == ObjectHarvester.TODO_NAME)
					return false;
				// ExportStringValue can interpret Lua escapes or trim the outer
				// brackets of a quoted name. TSV literals retain every byte.
				return !name.Contains("\\") && (!name.Contains("\"") || name.Trim('[', ']') == name);
			}

			/** @brief A later source owns this locale even when it supplies an empty or identical string. */
			public void Override(string locale, object value)
			{
				tsvColumns &= ~ColumnBit(locale);
				this[locale] = value;
			}
		}

		/** @brief Encode an ObjectDB string for Lua 5.1 without interpreting escapes or API prefixes. */
		private static string QuoteObjectLiteral(string name) =>
			"\"" + name.Replace("\\", "\\\\").Replace("\"", "\\\"")
				.Replace("\t", "\\t").Replace("\r", "\\r").Replace("\n", "\\n") + "\"";

		/**
		 * @brief Format a name for the release exporter or as an operand of a color expression.
		 * @param name Original Lua value or decoded TSV field.
		 * @param literal True only for TSV text, even if it looks like a Lua expression.
		 * @param colored Wrap expressions before concatenation so a fallback such as "a or b"
		 * evaluates before either color code is applied.
		 * @return Already encoded operands use the exporter's leading tilde. Ordinary names
		 * keep the existing Lua escape and placeholder handling.
		 */
		private static string ObjectNameForExport(string name, bool literal, bool colored = false)
		{
			if (literal) return "~" + QuoteObjectLiteral(name);
			bool verbatim = IsExportStringVerbatim(name);
			if (verbatim || IsExportStringRawAPI(name))
			{
				if (!colored) return name;
				return "~(" + (verbatim ? name.Substring(1) : name) + ")";
			}

			// The colorizer embeds ordinary text inside quotes. The uncolored
			// exporter uses [[...]] for quotes, which cannot nest in Lua 5.1
			// and can lose delimiters or normalize line breaks.
			if (name.Contains("\""))
			{
				if (colored || name.Contains("[[") || name.Contains("]]") || name.Contains("\n") || name.Contains("\r"))
					return "~" + QuoteObjectLiteral(name);
			}
			else if (name.EndsWith("\\", StringComparison.Ordinal) && (name.Length - name.TrimEnd('\\').Length) % 2 != 0)
			{
				// Complete only the unpaired escape before the closing quote.
				// Doubling every backslash would change intentional escapes like \t.
				return name + "\\";
			}
			return name;
		}

		/**
		 * @brief Give the shared colorizer a copy so debug export still sees the source fields.
		 * @param names Final ObjectDB translations, with or without a TSV base.
		 * @return Color metadata and one operand per name. A readable label is never a locale.
		 */
		private static Dictionary<string, object> ObjectColorOperands(IDictionary<string, object> names)
		{
			var tsv = names as TsvObjectText;
			var result = new Dictionary<string, object> { ["color"] = names["color"] };
			foreach (var pair in names)
			{
				if (pair.Key is "color" or "readable") continue;
				result[pair.Key] = ObjectNameForExport(pair.Value.ToString(), tsv?.IsLiteral(pair.Key) == true, colored: true);
			}
			return result;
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
		 * @brief Read ObjectDB as an ID map before generic Lua array detection can discard its keys.
		 * @param value The ObjectDB field from a file, post-processing callback or GlobalDBs.
		 * @return Records keyed by their original IDs. An empty table contributes no records.
		 * @throws InvalidDataException The batch lacks integer IDs or a record lacks named fields.
		 */
		private static Dictionary<long, object> ParseLuaObjectDB(object value)
		{
			if (value is not LuaTable table)
				throw new InvalidDataException("ObjectDB must be a table keyed by integer IDs.");

			var records = new Dictionary<long, object>();
			foreach (var key in table.Keys)
			{
				// NLua exposes integral table keys as Int64, including 1 and IDs
				// above Int32.MaxValue. Converting a fractional key could round it.
				if (key is not long id)
				{
					string label = key is string text ? $"\"{text}\"" : FormattableString.Invariant($"{key}");
					throw new InvalidDataException($"ObjectDB[{label}] must have an integer ID.");
				}
				// Preserve the usual record shape. Named fields can coexist with
				// numeric metadata, but an empty record or a bare array is invalid.
				if (table[key] is not LuaTable record || !record.Keys.OfType<string>().Any())
					throw new InvalidDataException($"ObjectDB[{id}] must be a table with named fields.");
				records.Add(id, ParseAsStringDictionary(record, "text"));
			}
			return records;
		}

		/**
		 * @brief Normalize Lua text before applying any overrides to an object's names.
		 * @param id Object ID used to locate malformed input.
		 * @param value Locale table or a single English string, including an explicit blank.
		 * @return The supplied locales, or null when an empty table supplies none.
		 * @throws InvalidDataException Lua supplied a non-string name or an invalid table shape.
		 */
		private static Dictionary<string, object> ObjectNamesFromLua(long id, object value)
		{
			if (value is string english) return new Dictionary<string, object> { ["en"] = english };
			if (value is LuaTable table)
			{
				// ParseAsObject skips functions when inferring keys. Read every
				// locale so an uncalled helper cannot look like an empty table.
				var names = new Dictionary<string, object>();
				foreach (var key in table.Keys)
				{
					if (key is not string locale)
						throw new InvalidDataException($"ObjectDB[{id}].text must use string locale keys.");
					names.Add(locale, table[key]);
				}
				value = names;
			}
			if (value is not Dictionary<string, object> locales)
				throw new InvalidDataException($"ObjectDB[{id}].text must be a string or a locale table.");
			foreach (var locale in locales)
			{
				if (!(locale.Value is string))
					throw new InvalidDataException($"ObjectDB[{id}].text.{locale.Key} must be a string.");
			}
			return locales.Count == 0 ? null : locales;
		}

		/**
		 * @brief Require each referenced ObjectDB ID to round-trip through a Lua 5.1 double.
		 * @throws InvalidDataException A numeric key would round to another object ID.
		 */
		private static void ValidateObjectExportKeys()
		{
			foreach (long id in OBJECTS_WITH_REFERENCES.Keys)
			{
				// Some IDs above 2^53 are exact. Int64.MaxValue rounds up to 2^63,
				// outside the range of a safe conversion back to Int64.
				double key = id;
				if (key >= (double)long.MaxValue || (long)key != id)
					throw new InvalidDataException($"ObjectDB[{id}] cannot be represented exactly in Lua 5.1.");
			}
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

				// Apply every batch to the same names, including explicit blanks.
				// The previous batch may have exposed only the Lua fields.
				entry.TryGetValue("text", out object current);
				var names = (entry as TsvObjectEntry)?.Names ?? current as Dictionary<string, object>;
				if (names == null) names = locales;
				else if (locales != null)
				{
					foreach (var locale in locales) SetObjectName(names, locale.Key, locale.Value);
				}

				// Re-evaluate even metadata-only updates against the accumulated English.
				// Filtering the visible text must never discard a later batch's fallback.
				if (names is TsvObjectText tsv)
				{
					bool ignoreTsv = entry.TryGetValue("ignoretsv", out bool skip) && skip;
					bool ignoreWowhead = entry.TryGetValue("ignorewowhead", out bool manual) && manual;
					if (ignoreTsv || (tsv.TryGetValue("en", out string english) && tsv.IsAnnotated(english, ignoreWowhead)))
						names = tsv.LuaNames();
				}

				if (names == null || names.Count == 0) entry.Remove("text");
				else entry["text"] = names;
			}
		}
	}
}
