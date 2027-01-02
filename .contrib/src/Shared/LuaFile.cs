using System;
using System.IO;
using System.Linq;
using System.Text;

namespace ATT
{
	/// <summary>Writes generated Lua with the same encoding and line endings on every host.</summary>
	internal static class LuaFile
	{
		/// <summary>Line separator for generated Lua, including code embedded in strings.</summary>
		internal static readonly string LuaNewLine = ValidateLuaNewLine("\n");

		/// <summary>Accepts only the two line separators supported by the Lua generators.</summary>
		/// <exception cref="ArgumentOutOfRangeException">The separator is neither LF nor CRLF.</exception>
		internal static string ValidateLuaNewLine(string newLine)
		{
			if (newLine != "\n" && newLine != "\r\n")
				throw new ArgumentOutOfRangeException(nameof(newLine), "Lua line endings must be LF or CRLF.");

			return newLine;
		}

		/// <summary>Writes UTF-8 without a BOM and leaves an identical file untouched.</summary>
		/// <param name="filename">Destination Lua file.</param>
		/// <param name="content">Lua text, which may include platform-specific line endings.</param>
		/// <param name="compact">Remove blank lines in the Parser's compact exports only.</param>
		internal static void WriteIfDifferent(string filename, string content, bool compact = false)
		{
			// GetBytes would encode an imported BOM as text. Only remove it at the file boundary.
			string text = content.TrimStart('\uFEFF').Replace("\r\n", "\n").Replace('\r', '\n');
			// Only release exports can collapse blank lines. Other Lua can contain multiline strings.
			if (compact)
			{
				text = text.Trim();
				while (text.Contains("\n\n"))
					text = text.Replace("\n\n", "\n");
			}
			if (!text.EndsWith("\n", StringComparison.Ordinal))
				text += "\n";
			if (LuaNewLine != "\n")
				text = text.Replace("\n", LuaNewLine);

			// A decoded string comparison hides a stale BOM. GetBytes omits the preamble.
			byte[] bytes = Encoding.UTF8.GetBytes(text);
			if (!File.Exists(filename) || !File.ReadAllBytes(filename).SequenceEqual(bytes))
				File.WriteAllBytes(filename, bytes);
		}
	}
}
