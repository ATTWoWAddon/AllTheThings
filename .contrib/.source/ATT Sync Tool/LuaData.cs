using System;
using System.Collections.Generic;
using System.Text;

namespace ATT
{
	/// <summary>
	/// One value of a SavedVariables file: a table, or a scalar such as a string, number, boolean or nil.
	/// The position in the source text is kept, so an unchanged value is copied exactly as the game wrote it.
	/// </summary>
	public sealed class LuaValue
	{
		/// <summary>The text of the file this value came from.</summary>
		private readonly string source;

		/// <summary>The first character of the value in the source text.</summary>
		public int Start { get; }

		/// <summary>The position after the last character of the value.</summary>
		public int End { get; }

		/// <summary>The keyed entries of a table, or null for a scalar. Keys are raw Lua text, such as "name" with its quotes.</summary>
		public IDictionary<string, LuaValue> Fields { get; }

		/// <summary>The entries of a table without a key, such as list items. Null for a scalar.</summary>
		public IList<LuaValue> Items { get; }

		/// <summary>The value exactly as written in the file.</summary>
		public string Raw => source.Substring(Start, End - Start);

		/// <summary>Whether the value is a table.</summary>
		public bool IsTable => Fields != null;

		public LuaValue(string source, int start, int end, IDictionary<string, LuaValue> fields = null, IList<LuaValue> items = null)
		{
			this.source = source;
			Start = start;
			End = end;
			Fields = fields;
			Items = items;
		}

		/// <summary>
		/// Look up a field by its string key.
		/// </summary>
		/// <param name="name">The key without quotes.</param>
		/// <returns>The value, or null if this isn't a table or it has no such field.</returns>
		public LuaValue Get(string name)
		{
			return Fields != null && Fields.TryGetValue("\"" + name + "\"", out LuaValue value) ? value : null;
		}

		/// <summary>
		/// Read a string field for display or comparison. The bytes in the file are UTF-8.
		/// </summary>
		/// <returns>The unescaped text, or null if the field is missing or isn't a string.</returns>
		public string GetString(string name)
		{
			var raw = Get(name)?.Raw;
			return raw != null && raw[0] == '"' ? LuaDocument.Unescape(raw) : null;
		}

		/// <summary>
		/// Read a numeric field, ignoring any fraction.
		/// </summary>
		/// <returns>The number, or 0 if the field is missing or isn't a number.</returns>
		public long GetNumber(string name)
		{
			var raw = Get(name)?.Raw;
			return raw != null && decimal.TryParse(raw, System.Globalization.NumberStyles.Float,
				System.Globalization.CultureInfo.InvariantCulture, out decimal number)
				&& number > long.MinValue && number < long.MaxValue ? (long)number : 0;
		}

		/// <summary>
		/// Check whether a field is the boolean true.
		/// </summary>
		public bool IsTrue(string name)
		{
			return Get(name)?.Raw == "true";
		}
	}

	/// <summary>
	/// Reads the subset of Lua that World of Warcraft writes to SavedVariables files: global names assigned to
	/// scalars and nested tables. Nothing is executed. Anything else (a function call, a truncated file) throws
	/// a <see cref="FormatException"/>, so a damaged file is never rewritten.
	/// </summary>
	public sealed class LuaDocument
	{
		/// <summary>
		/// Maps every byte to one character and back, so text in any encoding survives unchanged.
		/// </summary>
		public static readonly Encoding ByteEncoding = Encoding.GetEncoding(28591);

		private int position;

		/// <summary>The complete text of the file.</summary>
		public string Text { get; }

		/// <summary>The global variables, by name.</summary>
		public IDictionary<string, LuaValue> Globals { get; } = new Dictionary<string, LuaValue>();

		/// <summary>
		/// Parse a complete file.
		/// </summary>
		/// <param name="text">The file content, decoded with <see cref="ByteEncoding"/>.</param>
		/// <exception cref="FormatException">The text isn't a complete SavedVariables file.</exception>
		public LuaDocument(string text)
		{
			Text = text;
			// A UTF-8 byte order mark, as seen through ByteEncoding.
			if (text.StartsWith("\u00EF\u00BB\u00BF", StringComparison.Ordinal)) position = 3;
			while (true)
			{
				SkipSpace();
				if (position < Text.Length && Text[position] == ';')
				{
					++position;
					continue;
				}
				if (position >= Text.Length) break;
				var name = ReadWord();
				if (name.Length == 0 || char.IsDigit(name[0])) throw Error("a variable name");
				SkipSpace();
				Expect('=');
				var value = ReadValue();
				if (Globals.ContainsKey(name)) throw new FormatException($"{name} is defined twice.");
				Globals[name] = value;
			}
		}

		/// <summary>
		/// Convert a quoted Lua string to display text.
		/// </summary>
		/// <param name="raw">The string with its quotes and escapes.</param>
		public static string Unescape(string raw)
		{
			var builder = new StringBuilder(raw.Length);
			for (int i = 1; i < raw.Length - 1; ++i)
			{
				var c = raw[i];
				if (c != '\\')
				{
					builder.Append(c);
					continue;
				}
				c = raw[++i];
				if (char.IsDigit(c))
				{
					// Up to three decimal digits for one byte.
					int value = 0, digits = 0;
					while (digits < 3 && i < raw.Length - 1 && char.IsDigit(raw[i]))
					{
						value = value * 10 + (raw[i++] - '0');
						++digits;
					}
					--i;
					builder.Append((char)(value & 0xFF));
				}
				else builder.Append(c == 'n' ? '\n' : c == 'r' ? '\r' : c == 't' ? '\t' : c);
			}
			return Encoding.UTF8.GetString(ByteEncoding.GetBytes(builder.ToString()));
		}

		private FormatException Error(string expected)
		{
			var line = 1;
			for (int i = 0; i < position && i < Text.Length; ++i) if (Text[i] == '\n') ++line;
			return new FormatException($"Expected {expected} on line {line}. The file may be damaged or incomplete.");
		}

		private void Expect(char c)
		{
			if (position >= Text.Length || Text[position] != c) throw Error($"'{c}'");
			++position;
		}

		/// <summary>Skip whitespace and "--" comments. Long comments aren't written by the game and are rejected.</summary>
		private void SkipSpace()
		{
			while (position < Text.Length)
			{
				var c = Text[position];
				if (c == ' ' || c == '\t' || c == '\r' || c == '\n') ++position;
				else if (c == '-' && position + 1 < Text.Length && Text[position + 1] == '-')
				{
					if (string.CompareOrdinal(Text, position, "--[[", 0, 4) == 0
						|| string.CompareOrdinal(Text, position, "--[=", 0, 4) == 0) throw Error("a value instead of a long comment");
					while (position < Text.Length && Text[position] != '\n') ++position;
				}
				else break;
			}
		}

		private static bool IsWordCharacter(char c)
		{
			return c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z' || c >= '0' && c <= '9' || c == '_';
		}

		private string ReadWord()
		{
			var start = position;
			while (position < Text.Length && IsWordCharacter(Text[position])) ++position;
			return Text.Substring(start, position - start);
		}

		private LuaValue ReadValue()
		{
			SkipSpace();
			if (position >= Text.Length) throw Error("a value");
			var start = position;
			var c = Text[position];
			if (c == '{') return ReadTable();
			if (c == '"')
			{
				for (++position; ; ++position)
				{
					if (position >= Text.Length) throw Error("the end of a string");
					if (Text[position] == '\\') ++position;
					else if (Text[position] == '"') break;
				}
				++position;
				return new LuaValue(Text, start, position);
			}

			// Numbers include signs, fractions, exponents and the "1.#INF" style of the Windows client.
			while (position < Text.Length && (IsWordCharacter(Text[position]) || "+-.#".IndexOf(Text[position]) >= 0)) ++position;
			var word = Text.Substring(start, position - start);
			if (word != "nil" && word != "true" && word != "false" && word != "inf" && word != "nan"
				&& (word.Length == 0 || !(char.IsDigit(word[0]) || "+-.".IndexOf(word[0]) >= 0)))
			{
				position = start;
				throw Error("a value");
			}
			return new LuaValue(Text, start, position);
		}

		private LuaValue ReadTable()
		{
			var start = position;
			var fields = new Dictionary<string, LuaValue>();
			var items = new List<LuaValue>();
			++position;
			while (true)
			{
				SkipSpace();
				if (position >= Text.Length) throw Error("'}'");
				var c = Text[position];
				if (c == '}')
				{
					++position;
					return new LuaValue(Text, start, position, fields, items);
				}
				if (c == '[')
				{
					++position;
					var key = ReadValue().Raw;
					SkipSpace();
					Expect(']');
					SkipSpace();
					Expect('=');
					// Lua keeps the last one of a repeated key.
					fields[key] = ReadValue();
				}
				else items.Add(ReadValue());
				SkipSpace();
				if (position < Text.Length && (Text[position] == ',' || Text[position] == ';')) ++position;
				else if (position >= Text.Length || Text[position] != '}') throw Error("',' or '}'");
			}
		}
	}
}
