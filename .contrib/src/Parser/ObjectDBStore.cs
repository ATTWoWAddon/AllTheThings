using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text;

namespace ATT
{
	/**
	 * @brief Validates and locates the manifest-owned ObjectDB Lua shards.
	 */
	internal sealed class ObjectDBStore
	{
		/**
		 * @brief Gets validated shard paths in manifest order.
		 */
		public List<string> Files { get; } = new List<string>();

		/**
		 * @brief Reads and validates a split ObjectDB store.
		 * @param directory Store directory containing the manifest and shards.
		 * @throws InvalidDataException The manifest or shard inventory is invalid.
		 * @throws InvalidCastException The manifest format field is neither a string nor null.
		 * @note Reads and validates files without executing Lua. Path, I/O, and parsing errors propagate.
		 */
		public ObjectDBStore(string directory)
		{
			string root = Path.GetFullPath(directory);
			var list = ReadManifest(root);
			var expected = new HashSet<string>(StringComparer.Ordinal);
			var roots = new Dictionary<long, int>();
			var ids = new HashSet<long>();
			long last = -1;
			foreach (var value in list)
			{
				var partition = ReadPartition(value, last);
				last = partition.End;
				RecordRootCoverage(partition, roots);
				expected.Add(partition.Name);
				string file = Path.Combine(root, partition.Name);
				ValidateShard(file, partition, ids);
				Files.Add(file);
			}
			ValidateInventory(root, roots, expected);
		}

		/**
		 * @brief Reads the manifest header and returns its partition definitions.
		 * @param root Absolute store directory.
		 * @return Definitions in manifest order.
		 * @throws InvalidDataException The manifest header is unsupported.
		 * @throws InvalidCastException The manifest format field is neither a string nor null.
		 * @note Reads manifest.json. JSON, path, and I/O errors propagate.
		 */
		private static List<object> ReadManifest(string root)
		{
			var manifest = ToolJson.Data.Deserialize(File.ReadAllText(Path.Combine(root, "manifest.json"), Encoding.UTF8)) as IDictionary<string, object>;
			if (manifest == null || !manifest.TryGetValue("format", out object format) || (string)format != "ATT ObjectDB" ||
				!manifest.TryGetValue("version", out object version) || !IntegerValue(version, 1) ||
				!manifest.TryGetValue("partitions", out object parts) || !(parts is List<object> list))
				throw new InvalidDataException("Unsupported ObjectDB manifest.");
			return list;
		}

		/** @brief A validated inclusive manifest range and its canonical shard name. */
		private sealed class Partition
		{
			internal Partition(long start, int width)
			{
				Start = start;
				Width = width;
				End = checked(start + width - 1);
				Name = $"ObjectDB_{Start.ToString("D5", CultureInfo.InvariantCulture)}_{End.ToString("D5", CultureInfo.InvariantCulture)}.lua";
			}

			internal long Start { get; }
			internal long End { get; }
			internal int Width { get; }
			internal string Name { get; }
		}

		/**
		 * @brief Validates one partition against the manifest schema and preceding range.
		 * @param value Manifest partition value.
		 * @param last Last ID covered by the preceding partition, or -1 for the first partition.
		 * @return The validated inclusive range and canonical filename.
		 * @throws InvalidDataException The partition is invalid, overlapping, or misaligned.
		 */
		private static Partition ReadPartition(object value, long last)
		{
			var part = value as IDictionary<string, object>;
			if (part == null || !part.TryGetValue("start", out object startValue) || !(startValue is string text) ||
				!long.TryParse(text, NumberStyles.None, CultureInfo.InvariantCulture, out long start) ||
				start < 0 || start / 10000 * 10000 > 9007199254740991L || text != start.ToString(CultureInfo.InvariantCulture) ||
				!part.TryGetValue("width", out object widthValue)) throw new InvalidDataException("Invalid ObjectDB partition.");
			int width = IntegerValue(widthValue, 100) ? 100 : IntegerValue(widthValue, 1000) ? 1000 : IntegerValue(widthValue, 10000) ? 10000 : 0;
			if ((width != 100 && width != 1000 && width != 10000) || start % width != 0 || start <= last)
				throw new InvalidDataException("Overlapping or misaligned ObjectDB partition.");
			return new Partition(start, width);
		}

		/**
		 * @brief Adds one validated partition's width to its 10,000-ID root block.
		 * @param partition Aligned partition already checked for overlap.
		 * @param roots Mutable coverage totals keyed by the first ID of each root block.
		 */
		private static void RecordRootCoverage(Partition partition, Dictionary<long, int> roots)
		{
			long rootStart = partition.Start / 10000 * 10000;
			roots[rootStart] = (roots.TryGetValue(rootStart, out int size) ? size : 0) + partition.Width;
		}

		/**
		 * @brief Reads a shard and validates its entry count, ranges, and globally unique IDs.
		 * @param file Shard path to read as UTF-8.
		 * @param partition Expected shard definition.
		 * @param ids IDs already seen. Accepted IDs are added.
		 * @throws InvalidDataException The source, count, or IDs are invalid.
		 * @note File access errors propagate. Validation occurs before the next partition is read.
		 */
		private static void ValidateShard(string file, Partition partition, HashSet<long> ids)
		{
			string source = File.ReadAllText(file, Encoding.UTF8);
			var entryIds = ParseIDs(source);
			if (entryIds.Count > 700) throw new InvalidDataException("ObjectDB partition exceeds 700 entries: " + partition.Name);
			foreach (long id in entryIds)
				if (id < partition.Start || id > partition.End || !ids.Add(id)) throw new InvalidDataException("Duplicate or out-of-range ObjectDB ID: " + id);
		}

		/**
		 * @brief Checks complete root coverage and the recursive Lua file inventory.
		 * @param root Absolute store directory.
		 * @param roots Accumulated root coverage totals.
		 * @param expected Manifest-owned direct filenames.
		 * @throws InvalidDataException Coverage is incomplete or the Lua inventory differs.
		 * @note Enumerates the directory recursively; filesystem errors propagate.
		 */
		private static void ValidateInventory(string root, Dictionary<long, int> roots, HashSet<string> expected)
		{
			if (roots.Values.Any(size => size != 10000)) throw new InvalidDataException("Incomplete ObjectDB root partition.");
			var luaFiles = Directory.EnumerateFiles(root, "*", SearchOption.AllDirectories)
				.Where(file => string.Equals(Path.GetExtension(file), ".lua", StringComparison.OrdinalIgnoreCase))
				.Select(file => Path.GetFullPath(file));
			if (!new HashSet<string>(expected.Select(name => Path.Combine(root, name)), StringComparer.Ordinal).SetEquals(luaFiles))
				throw new InvalidDataException("Unknown or missing ObjectDB Lua files.");
		}

		private static bool IntegerValue(object value, long expected) =>
			value is long integer ? integer == expected : value is double number && number == expected;

		/**
		 * @brief Validates a shard source and collects its IDs without executing Lua.
		 * @param source Complete shard source.
		 * @return Unique top-level object IDs.
		 * @throws InvalidDataException The bounded source format is invalid.
		 */
		internal static HashSet<long> ParseIDs(string source) => new HashSet<long>(ParseEntries(source).Keys);

		/**
		 * @brief Reads the final top-level model assignment when it is a plain unsigned decimal literal.
		 * @param entry An ObjectDB entry source slice.
		 * @return The model, including zero, or null if absent or indeterminate.
		 * @note Supports model, ["model"], and ['model']. An unquoted function token stops scanning.
		 * @throws InvalidDataException A scanned string or comment is unterminated or a directive is encountered.
		 */
		internal static long? ReadModel(string entry)
		{
			var tokens = ReadModelTokens(entry);
			return tokens == null ? null : FindModel(tokens);
		}

		/**
		 * @brief Scans model tokens, stopping immediately at a function token.
		 * @param entry Entry source to scan.
		 * @return Tokens, or null when a function makes the entry indeterminate.
		 * @throws InvalidDataException A scanned token is invalid.
		 */
		private static List<string> ReadModelTokens(string entry)
		{
			var scan = new SourceScanner(entry);
			var tokens = new List<string>();
			string token;
			while ((token = scan.Next()) != "")
			{
				if (token == "function") return null;
				tokens.Add(token);
			}
			return tokens;
		}

		/**
		 * @brief Locates the last top-level model assignment among scanned tokens.
		 * @param tokens Tokens from an entry without a function.
		 * @return A decimal literal model or null when absent or indeterminate.
		 */
		private static long? FindModel(List<string> tokens)
		{
			string token;
			int opening = tokens.IndexOf("{");
			int depth = 1;
			bool fieldStart = true;
			long? model = null;
			for (int i = opening + 1; i < tokens.Count && depth > 0; i++)
			{
				token = tokens[i];
				if (depth == 1 && fieldStart)
				{
					int valueIndex = GetModelValueIndex(tokens, i);
					if (valueIndex >= 0) model = ReadModelLiteral(tokens, valueIndex);
					fieldStart = false;
				}
				if (token == "{" || token == "[" || token == "(") depth++;
				else if (token == "}" || token == "]" || token == ")") depth--;
				else if (depth == 1 && (token == "," || token == ";")) fieldStart = true;
			}
			return model;
		}

		/**
		 * @brief Recognizes the identifier or quoted table-key forms of a model assignment.
		 * @param tokens Scanned tokens from one ObjectDB entry.
		 * @param fieldIndex Index of the first token of a top-level field.
		 * @return Index of the assignment's first value token, or -1 for other fields.
		 */
		private static int GetModelValueIndex(List<string> tokens, int fieldIndex)
		{
			string token = tokens[fieldIndex];
			if (token == "model" && fieldIndex + 2 < tokens.Count && tokens[fieldIndex + 1] == "=")
				return fieldIndex + 2;
			if (token == "[" && fieldIndex + 4 < tokens.Count &&
				(tokens[fieldIndex + 1] == "\"model\"" || tokens[fieldIndex + 1] == "'model'") &&
				tokens[fieldIndex + 2] == "]" && tokens[fieldIndex + 3] == "=")
				return fieldIndex + 4;
			return -1;
		}

		/**
		 * @brief Reads a complete model literal followed by a Lua field separator or table close.
		 * @param tokens Scanned tokens from one ObjectDB entry.
		 * @param valueIndex Index of the model assignment's first value token.
		 * @return The nonnegative Int64 value, or null for a missing terminator, expression, or overflow.
		 */
		private static long? ReadModelLiteral(List<string> tokens, int valueIndex)
		{
			if (valueIndex + 1 >= tokens.Count) return null;
			string terminator = tokens[valueIndex + 1];
			if (terminator != "," && terminator != ";" && terminator != "}") return null;

			string number = tokens[valueIndex];
			return number.Length > 0 && number.All(c => c >= '0' && c <= '9') &&
				long.TryParse(number, NumberStyles.None, CultureInfo.InvariantCulture, out long parsed)
				? (long?)parsed
				: null;
		}

		/**
		 * @brief Validates the bounded shard wrapper and extracts top-level entry slices.
		 * @param source Complete Lua shard source.
		 * @return Entry slices keyed by unique numeric ID, from the opening bracket through the closing brace.
		 * @throws InvalidDataException The wrapper, ID, delimiters, or scanned token is invalid.
		 * @note Preserves interior comments and excludes the following separator. Does not execute Lua.
		 */
		internal static Dictionary<long, string> ParseEntries(string source)
		{
			if (source.Contains("-- #")) throw new InvalidDataException("ObjectDB preprocessor directive is unsupported.");
			var scan = new SourceScanner(source);
			foreach (string token in new[] { "local", "ObjectDB", "=", "ObjectDB", ";", "for", "objectID", ",", "objectData", "in", "pairs", "(", "{" }) scan.Expect(token);
			var ids = new HashSet<long>();
			var entries = new Dictionary<long, string>();
			string next = scan.Next();
			while (next != "}")
			{
				ReadEntry(source, scan, next, ids, entries);
				next = scan.Next();
				if (next == ",") next = scan.Next();
				else if (next != "}") throw new InvalidDataException("Expected comma or end of ObjectDB table.");
			}
			foreach (string token in new[] { ")", "do", "ObjectDB", "[", "objectID", "]", "=", "objectData" }) scan.Expect(token);
			next = scan.Next(); if (next == ";") next = scan.Next();
			if (next != "end" || scan.Next() != "") throw new InvalidDataException("Unexpected ObjectDB wrapper content.");
			return entries;
		}

		/**
		 * @brief Reads one balanced top-level entry while retaining its original text.
		 * @param source Full shard source.
		 * @param scan Scanner positioned after the first token.
		 * @param next The first entry token.
		 * @param ids IDs already encountered in this shard. Adds the ID before validating the entry body.
		 * @param entries Destination for the extracted slice.
		 * @throws InvalidDataException The entry ID or delimiters are invalid.
		 */
		private static void ReadEntry(string source, SourceScanner scan, string next, HashSet<long> ids, Dictionary<long, string> entries)
		{
			if (next != "[") throw new InvalidDataException("Expected a top-level ObjectDB [ID] entry.");
			int start = scan.TokenStart;
			string text = scan.Next();
			if (text.Length == 0 || text.Any(c => c < '0' || c > '9') ||
				!long.TryParse(text, NumberStyles.None, CultureInfo.InvariantCulture, out long id) || id > 9007199254740991L || !ids.Add(id))
				throw new InvalidDataException("Invalid or duplicate ObjectDB ID: " + text);
			scan.Expect("]"); scan.Expect("="); scan.Expect("{");
			var stack = new Stack<string>(); stack.Push("}");
			while (stack.Count != 0)
			{
				next = scan.Next();
				if (next == "") throw new InvalidDataException("Incomplete ObjectDB entry.");
				if (next == "{") stack.Push("}");
				else if (next == "[") stack.Push("]");
				else if (next == "(") stack.Push(")");
				else if ((next == "}" || next == "]" || next == ")") && next != stack.Pop()) throw new InvalidDataException("Unbalanced ObjectDB entry.");
			}
			entries.Add(id, source.Substring(start, scan.Position - start));
		}

		/** @brief Tokenizes only the source syntax required by the ObjectDB store and cache collector. */
		private sealed class SourceScanner
		{
			private readonly string source;
			private int position;

			/** @brief Offset of the first character of the most recently read token. */
			internal int TokenStart { get; private set; }

			/** @brief Offset just after the characters consumed by the scanner. */
			internal int Position => position;

			/**
			 * @brief Starts scanning the source after an optional leading byte-order mark.
			 * @param text Source text to scan without modifying it.
			 */
			internal SourceScanner(string text)
			{
				source = text;
				position = text.Length > 0 && text[0] == '\ufeff' ? 1 : 0;
			}

			/**
			 * @brief Finds the end of a Lua long bracket string or comment.
			 * @param start Offset at which to look for the opening delimiter.
			 * @return Offset after the closing delimiter, or -1 if no opener is present.
			 * @throws InvalidDataException A recognized opening delimiter has no matching close.
			 * @note Does not move the scanner cursor.
			 */
			private int LongEnd(int start)
			{
				if (source[start] != '[') return -1;
				int cursor = start + 1;
				while (cursor < source.Length && source[cursor] == '=') cursor++;
				if (cursor >= source.Length || source[cursor] != '[') return -1;
				string close = "]" + new string('=', cursor - start - 1) + "]";
				int end = source.IndexOf(close, cursor + 1, StringComparison.Ordinal);
				if (end < 0) throw new InvalidDataException("Unterminated ObjectDB long string or comment.");
				return end + close.Length;
			}
			/**
			 * @brief Advances to the next token, skipping whitespace and comments.
			 * @return The original token text, or an empty string at end of source.
			 * @throws InvalidDataException A string or comment is unterminated, or a preprocessor directive was encountered.
			 * @note Updates TokenStart and Position. Does not evaluate any token.
			 */
			internal string Next()
			{
				SkipTrivia();
				int start = position;
				TokenStart = start;
				if (position == source.Length) return "";
				char first = source[position++];
				if (first == '\'' || first == '"')
				{
					ReadQuotedString(first);
				}
				else if (first == '[')
				{
					int end = LongEnd(start);
					if (end >= 0) position = end;
				}
				else if ((first >= 'A' && first <= 'Z') || (first >= 'a' && first <= 'z') || first == '_')
				{
					while (position < source.Length && ((source[position] >= 'A' && source[position] <= 'Z') || (source[position] >= 'a' && source[position] <= 'z') || source[position] == '_' || (source[position] >= '0' && source[position] <= '9'))) position++;
				}
				else if (first >= '0' && first <= '9')
				{
					while (position < source.Length && source[position] >= '0' && source[position] <= '9') position++;
				}
				return source.Substring(start, position - start);
			}

			/**
			 * @brief Advances past consecutive whitespace and Lua comments.
			 * @throws InvalidDataException A long comment is unterminated or a directive is present.
			 */
			private void SkipTrivia()
			{
				while (position < source.Length)
				{
					if (char.IsWhiteSpace(source[position]))
					{
						position++;
						continue;
					}
					if (position + 1 >= source.Length || source[position] != '-' || source[position + 1] != '-') return;
					SkipComment();
				}
			}

			/**
			 * @brief Consumes one comment starting at the current double hyphen.
			 * @throws InvalidDataException A long comment is unterminated or the comment starts with a directive.
			 * @note A line comment leaves the following line break for SkipTrivia.
			 */
			private void SkipComment()
			{
				position += 2;
				int commentStart = position;
				int end = position < source.Length ? LongEnd(position) : -1;
				if (end >= 0) position = end;
				else while (position < source.Length && source[position] != '\n' && source[position] != '\r') position++;
				int marker = commentStart;
				while (marker < position && char.IsWhiteSpace(source[marker])) marker++;
				if (marker < position && source[marker] == '#') throw new InvalidDataException("ObjectDB preprocessor directive is unsupported.");
			}

			/**
			 * @brief Advances past a quoted token whose opening delimiter has been consumed.
			 * @param quote The opening single or double quote.
			 * @throws InvalidDataException An unescaped line break or end of source occurs before the closing quote.
			 * @note Retains escapes as source text and consumes an escaped CRLF as one line break.
			 */
			private void ReadQuotedString(char quote)
			{
				while (position < source.Length)
				{
					char current = source[position++];
					if (current == quote) return;
					if (current == '\\')
					{
						if (position == source.Length) break;
						if (source[position++] == '\r' && position < source.Length && source[position] == '\n') position++;
					}
					else if (current == '\n' || current == '\r') break;
				}
				throw new InvalidDataException("Unterminated ObjectDB quoted string.");
			}

			/**
			 * @brief Consumes a required token of the bounded ObjectDB wrapper.
			 * @param token Required token text.
			 * @throws InvalidDataException The next token is invalid or differs from token.
			 */
			internal void Expect(string token)
			{
				if (Next() != token) throw new InvalidDataException("Expected ObjectDB source token: " + token);
			}
		}

	}
}
