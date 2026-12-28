using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Globalization;
using System.IO;
using System.Text;

namespace ATT
{
	/**
	 * @brief Streams one Wowhead ObjectDB export without loading or changing the Lua database.
	 * @see .contrib/.raw/ObjectDB/README.md (PR #2900) for file names, columns and escaping rules.
	 */
	public static class ObjectDBTsv
	{
		private static readonly string[] Flavors =
			{ "Retail", "Classic", "Burning Crusade", "Wrath", "Cataclysm", "Mists", "Forever" };
		private static readonly string[] Columns =
			{ "id", "en", "de", "es", "mx", "fr", "it", "ko", "pt", "ru", "cn", "tw" };

		/** @brief Return the one-based name column for a locale, or -1 for non-locale Lua fields. */
		internal static int LocaleColumn(string locale) => Array.IndexOf(Columns, locale, 1);

		/** @brief A validated row whose names remain available after the reader advances or closes. */
		public sealed class Record
		{
			/** @brief Wowhead edition from the source file name. IDs are scoped to this edition. */
			public string Flavor { get; }
			/** @brief One-based physical line in the source, including the header. */
			public long LineNumber { get; }
			/** @brief Positive numeric ObjectDB key. */
			public long ObjectId { get; }
			/** @brief All eleven locale codes, including empty strings for unavailable translations. */
			public IReadOnlyDictionary<string, string> Names { get; }

			/** @brief Retain this row's newly allocated dictionary without copying its names. */
			internal Record(string flavor, long lineNumber, long objectId, Dictionary<string, string> names)
			{
				Flavor = flavor;
				LineNumber = lineNumber;
				ObjectId = objectId;
				Names = new ReadOnlyDictionary<string, string>(names);
			}
		}

		/**
		 * @brief Opens one export on enumeration. Enumerate through EOF to validate the entire file.
		 * @param directory Directory containing the Wowhead TSV exports.
		 * @param flavor Exact edition name from the file, e.g. "Burning Crusade".
		 * @return Rows in increasing ID order. A header alone yields no rows. Missing names stay empty.
		 * @throws ArgumentNullException The directory is null.
		 * @throws ArgumentException The edition is unsupported.
		 * @throws FileNotFoundException The specified edition has no export in this directory.
		 * @throws InvalidDataException The file violates the encoding, header or record contract.
		 * @note File access errors propagate. Disposing the enumerator also closes a partially read file.
		 */
		public static IEnumerable<Record> Read(string directory, string flavor)
		{
			if (Array.IndexOf(Flavors, flavor) < 0)
				throw new ArgumentException($"Unsupported ObjectDB flavor '{flavor}'.", nameof(flavor));

			string path = Path.GetFullPath(Path.Combine(directory, flavor + " - ObjectDB.tsv"));
			return ReadRecords(path, flavor);
		}

		/**
		 * @brief Open the file lazily and track only the previous ID for this enumeration.
		 * @return Independent records with their source edition and physical line.
		 * @throws InvalidDataException The header or a row violates the export contract.
		 */
		private static IEnumerable<Record> ReadRecords(string path, string flavor)
		{
			using var reader = CsvInput.OpenTsv(path);
			ValidateHeader(reader.Headers, path);
			long previous = 0;
			while (reader.Read())
			{
				long line = reader.RecordNumber;
				long id = ParseObjectId(reader, path);
				ValidateObjectId(id, previous, path, line);
				previous = id;
				yield return new Record(flavor, line, id, ReadLocalizedNames(reader, id, path));
			}
		}

		/**
		 * @brief Check the decoded header before binding any fields by position.
		 * @param headers Column names in file order, compared exactly, including case and spaces.
		 * @param path Source file for diagnostics.
		 * @throws InvalidDataException A column is missing, duplicated, unexpected or out of order.
		 */
		private static void ValidateHeader(IReadOnlyList<string> headers, string path)
		{
			if (headers.Count == 0) throw new InvalidDataException($"{path}, line 1: missing header.");
			if (headers.Count != Columns.Length)
				throw new InvalidDataException($"{path}, line 1: expected {Columns.Length} header fields, found {headers.Count}.");

			var seen = new HashSet<string>(StringComparer.Ordinal);
			foreach (string header in headers)
			{
				if (!seen.Add(header)) throw new InvalidDataException($"{path}, line 1: duplicate header '{header}'.");
			}
			for (int i = 0; i < Columns.Length; ++i)
			{
				if (headers[i] != Columns[i])
					throw new InvalidDataException($"{path}, line 1: expected header '{Columns[i]}' in column {i + 1}, found '{headers[i]}'.");
			}
		}

		/**
		 * @brief Parse the first field as ASCII decimal digits, independent of scan ranges.
		 * @return A positive ID in the Parser's Int64 key type.
		 * @throws InvalidDataException The ID is missing, non-positive, malformed or too large.
		 */
		private static long ParseObjectId(CsvInput reader, string path)
		{
			string text = reader[0];
			if (text == Columns[0] && IsRepeatedHeader(reader))
				throw new InvalidDataException($"{path}, line {reader.RecordNumber}: repeated header.");
			// TryParse accepts trailing NULs even with NumberStyles.None.
			if (text.IndexOf('\0') >= 0 ||
				!long.TryParse(text, NumberStyles.None, CultureInfo.InvariantCulture, out long id) || id <= 0)
				throw new InvalidDataException($"{path}, line {reader.RecordNumber}: invalid object ID '{text}', expected a positive 64-bit integer.");
			return id;
		}

		/** @brief Distinguish a second complete header from an invalid ID spelled "id". */
		private static bool IsRepeatedHeader(CsvInput reader)
		{
			for (int i = 1; i < Columns.Length; ++i)
				if (reader[i] != Columns[i]) return false;
			return true;
		}

		/**
		 * @brief Compare adjacent numeric keys. Zero precedes the first positive ID in each file.
		 * @throws InvalidDataException A duplicate or decreasing ID would violate strict ordering.
		 */
		private static void ValidateObjectId(long id, long previous, string path, long line)
		{
			if (id == previous) throw new InvalidDataException($"{path}, line {line}: duplicate object ID {id}.");
			if (id < previous) throw new InvalidDataException($"{path}, line {line}: object ID {id} is out of order after {previous}.");
		}

		/**
		 * @brief Map each TSV field after the ID to its exact locale, including trailing empty fields.
		 * @throws InvalidDataException A bad name is reported with its source row, ID and locale.
		 */
		private static Dictionary<string, string> ReadLocalizedNames(CsvInput reader, long id, string path)
		{
			var names = new Dictionary<string, string>(Columns.Length - 1, StringComparer.Ordinal);
			for (int i = 1; i < Columns.Length; ++i)
			{
				string name = reader[i];
				try
				{
					// Check the source first. A decoded escape may legitimately be a tab, CR or LF.
					ValidateName(name);
					names.Add(Columns[i], DecodeEscapes(name));
				}
				catch (InvalidDataException ex)
				{
					throw new InvalidDataException($"{path}, line {reader.RecordNumber}, object ID {id}, locale {Columns[i]}: {ex.Message}", ex);
				}
			}
			return names;
		}

		/**
		 * @brief Check a name after CsvHelper removes quoting and before escape expansion.
		 * @throws InvalidDataException An unescaped control character remains, even inside quotes.
		 */
		private static void ValidateName(string name)
		{
			foreach (char c in name)
			{
				if (char.IsControl(c)) throw new InvalidDataException($"Unescaped control character U+{(int)c:X4}.");
			}
		}

		/**
		 * @brief Expand each backslash pair once from left to right, without rescanning the output.
		 * @return The decoded name or the original string if it contains no backslashes.
		 * @throws InvalidDataException A backslash is incomplete or introduces an unknown escape.
		 */
		private static string DecodeEscapes(string name)
		{
			int start = name.IndexOf('\\');
			if (start < 0) return name;

			var result = new StringBuilder(name.Length);
			result.Append(name, 0, start);
			for (int i = start; i < name.Length; ++i)
			{
				if (name[i] != '\\')
				{
					result.Append(name[i]);
					continue;
				}
				if (++i == name.Length) throw new InvalidDataException("Incomplete escape at end of name.");
				result.Append(name[i] switch
				{
					'\\' => '\\',
					't' => '\t',
					'n' => '\n',
					'r' => '\r',
					// A lone high surrogate would make the UTF-8 logger fail on this diagnostic.
					var c when char.IsHighSurrogate(c) =>
						throw new InvalidDataException($"Unknown escape character U+{char.ConvertToUtf32(name, i):X4}."),
					_ => throw new InvalidDataException($"Unknown escape '\\{name[i]}'.")
				});
			}
			return result.ToString();
		}
	}
}
