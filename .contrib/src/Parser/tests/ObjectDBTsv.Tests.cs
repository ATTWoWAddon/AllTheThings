using System;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using ATT;

// The Windows suite compiles this host with the .NET Framework C# 5 compiler.
// All exports are synthetic and live in a new temporary directory for each run.
internal static class ObjectDBTsvTests
{
	private const string Header = "id\ten\tde\tes\tmx\tfr\tit\tko\tpt\tru\tcn\ttw\n";
	private const string FileName = "Retail - ObjectDB.tsv";
	private static readonly Encoding Utf8 = new UTF8Encoding(false, true);
	private static int rejected;

	/** @brief Fail the host immediately on a wrong field, accepted bad row or incomplete diagnostic. */
	private static void Check(bool condition, string message)
	{
		if (!condition) throw new InvalidOperationException(message);
	}

	/** @brief Build a wire-format row from already escaped fields. Unspecified names stay empty. */
	private static string Row(string id, params string[] names)
	{
		var fields = new string[12];
		fields[0] = id;
		names.CopyTo(fields, 1);
		return string.Join("\t", fields) + "\n";
	}

	/** @brief Require a failure on the specified line and return the diagnostic for field checks. */
	private static string Reject(byte[] bytes, int line, params string[] details)
	{
		File.WriteAllBytes(FileName, bytes);
		try
		{
			ObjectDBTsv.Read(".", "Retail").ToList();
		}
		catch (InvalidDataException ex)
		{
			// Tracer must be able to write the diagnostic and its inner exception as strict UTF-8.
			Utf8.GetByteCount(ex.ToString());
			// Match the full line number so a report for line 20 cannot pass a check for line 2.
			Check(ex.Message.Contains(FileName) && Regex.IsMatch(ex.Message, @"\bline " + line + @"\b"), ex.Message);
			foreach (string detail in details)
				Check(ex.Message.IndexOf(detail, StringComparison.OrdinalIgnoreCase) >= 0,
					"Missing '" + detail + "' in " + ex.Message);
			++rejected;
			return ex.Message;
		}
		throw new InvalidOperationException("Accepted invalid input: " + string.Join(", ", details));
	}

	/** @brief Return the diagnostic for a text fixture encoded without a BOM or newline conversion. */
	private static string Reject(string file, int line, params string[] details)
	{
		return Reject(Utf8.GetBytes(file), line, details);
	}

	/** @brief Match both field delimiters so ID 170 and locale deDE cannot pass for 17 and de. */
	private static void RejectName(string file, int line, long id, string locale, params string[] details)
	{
		string message = Reject(file, line, details);
		string context = "object ID " + id + ", locale " + locale + ":";
		Check(message.Contains(context), "Missing '" + context + "' in " + message);
	}

	/** @brief Every edition can use the same ID. Each read must return only that edition's data. */
	private static void CheckFlavors()
	{
		foreach (string flavor in new[] { "Retail", "Classic", "Burning Crusade", "Wrath", "Cataclysm", "Mists", "Forever" })
		{
			File.WriteAllText(flavor + " - ObjectDB.tsv", Header + Row("4", flavor), Utf8);
			var record = ObjectDBTsv.Read(".", flavor).Single();
			Check(record.Flavor == flavor && record.ObjectId == 4 && record.Names["en"] == flavor, flavor);
		}

		// Do not silently redirect a missing or unsupported edition to Retail.
		Directory.CreateDirectory("empty");
		try
		{
			ObjectDBTsv.Read("empty", "Classic").ToList();
			throw new InvalidOperationException("Missing export accepted");
		}
		catch (FileNotFoundException) { }
		try
		{
			ObjectDBTsv.Read(".", "PTR").ToList();
			throw new InvalidOperationException("Unknown edition accepted");
		}
		catch (ArgumentException ex) { Check(ex.ParamName == "flavor", ex.Message); }
	}

	/** @brief Check locale positions, whitespace, literal Unicode and blanks after advancing and closing. */
	private static void CheckNames()
	{
		string[] locales = "en de es mx fr it ko pt ru cn tw".Split(' ');
		string[] names = { "  Gate, west  ", "", "Árbol", "[Gate]", "e\u0301", " ", "문", "Portão", "Ворота", "门", "門" };
		File.WriteAllText(FileName, Header + Row("2", names) + Row("10", "Only English") + Row("9223372036854775807"), Utf8);
		var records = ObjectDBTsv.Read(".", "Retail").ToArray();
		Check(records.Length == 3 && records[0].LineNumber == 2 && records[2].LineNumber == 4, "Physical lines");
		Check(records[0].Names.Count == locales.Length, "Locale count");
		for (int i = 0; i < locales.Length; ++i)
			Check(records[0].Names[locales[i]] == names[i], "Changed name for " + locales[i]);
		Check(records[1].Names["en"] == "Only English" && records[1].Names["tw"] == "", "Trailing field");
		Check(records[2].ObjectId == long.MaxValue && records[2].Names.Values.All(name => name == ""), "Large ID or fallback");
	}

	/** @brief Quotes are parsed first. A decoded backslash must never start a second escape. */
	private static void CheckEscapes()
	{
		File.WriteAllText(FileName, Header + Row("5", "\"A \"\"sign\"\",\\nB\"", @"\\", @"\t", @"\\t",
			@"\r\n", @"\\n\\r", @"\\\t", @"C:\\path", @"\n\n", "\uFFFD", ""), Utf8);
		var names = ObjectDBTsv.Read(".", "Retail").Single().Names;
		Check(names["en"] == "A \"sign\",\nB" && names["de"] == "\\", "Quoted name or backslash");
		Check(names["es"] == "\t" && names["mx"] == @"\t" && names["fr"] == "\r\n", "Tab, literal or CRLF");
		Check(names["it"] == @"\n\r" && names["ko"] == "\\\t" && names["pt"] == @"C:\path", "Adjacent escapes");
		Check(names["ru"] == "\n\n" && names["cn"] == "\uFFFD" && names["tw"] == "", "Unicode or empty field");
	}

	/** @brief Split multibyte characters across reads and grow past CsvHelper's 64 KiB buffer. */
	private static void CheckBuffers()
	{
		// The ASCII prefix positions a four-byte character across the 64 KiB boundary.
		string padding = new string('a', 65535 - Header.Length - "5\t".Length);
		string name = padding + "😀門";
		File.WriteAllText(FileName, Header + Row("5", name + @"\t") + Row("6", "다음"), Utf8);
		var records = ObjectDBTsv.Read(".", "Retail").ToArray();
		Check(records[0].Names["en"] == name + "\t", "Split Unicode");
		Check(records[1].Names["en"] == "다음" && records[1].LineNumber == 3, "Row after buffer growth");

		// Exercise invalid continuation bytes, truncated code points and errors after earlier rows.
		byte[] prefix = Utf8.GetBytes(Header + Row("1", "ok") + "2\t");
		Reject(prefix.Concat(new byte[] { 0xc3, 0x28, 0x0a }).ToArray(), 3, "UTF-8");
		Reject(prefix.Concat(new byte[] { 0xe2, 0x82 }).ToArray(), 3, "UTF-8");
		// An invalid continuation in the next block must not be reported as a short row.
		byte[] split = Utf8.GetBytes(Header + "5\t" + padding);
		Reject(split.Concat(new byte[] { 0xf0, 0x90, 0x20, 0x0a }).ToArray(), 2, "UTF-8");
		Reject(Encoding.Unicode.GetPreamble().Concat(Encoding.Unicode.GetBytes(Header)).ToArray(), 1, "UTF-8");
		Reject("\uFEFF" + Header, 1, "BOM");
		// Even when a later byte is invalid, the BOM is the first error in file order.
		Reject(Utf8.GetBytes("\uFEFF" + Header + Row("1")).Concat(new byte[] { 0xff }).ToArray(), 1, "BOM");
		Reject(Header.Replace("\n", "\r\n"), 1, "LF");
		Reject(Header + Row("1", "ok").Replace("\n", "\r"), 2, "LF");
		Reject(Header + Row("1", "ok").TrimEnd('\n'), 2, "LF");
	}

	/** @brief No header or row may be skipped, reshaped, loosely matched or silently repaired. */
	private static void CheckStructure()
	{
		File.WriteAllText(FileName, Header, Utf8);
		Check(!ObjectDBTsv.Read(".", "Retail").Any(), "A header is not a data row");
		Reject("", 1, "header");
		Reject(Row("2", "no header"), 1, "header");
		Reject(Header.Replace("de\tes", "es\tde"), 1, "header");
		Reject(Header.Replace("de", "en"), 1, "duplicate header 'en'");
		Reject(Header.Replace("en", "EN"), 1, "header");
		Reject(Header.Replace("\ttw", ""), 1, "header");
		Reject(Header.Replace("tw", "tw\textra"), 1, "header");
		Reject(Header.Replace("de", "\"de\"x"), 1, "quote");
		Reject(Header + Row("3") + Header, 3, "repeated header");
		Reject(Header + "\n", 2, "fields");
		Reject(Header + Row("2").Replace("\t\n", "\n"), 2, "fields");
		Reject(Header + Row("2").Replace("\n", "\t\n"), 2, "fields");
		Reject(Header + Row("2", "a\tb"), 2, "fields");
		foreach (string bad in new[] { "stray\"", "\"open", "\"close\"x", "\"a\nb\"", "\"space\" " })
			Reject(Header + Row("2", bad), 2, "quote");
	}

	/** @brief Reject signs, padding, overflow and numeric duplicates, even with different spellings. */
	private static void CheckIds()
	{
		foreach (string id in new[] { "", "0", "-1", "+1", " 1", "1 ", "1.5", "1e2", "abc", "id", "２", "1\0", "9223372036854775808" })
			Reject(Header + Row(id), 2, "invalid object ID '" + id + "'");
		Reject(Header + Row("2") + Row("02"), 3, "duplicate object ID 2.");
		// The diagnostic must name the current ID first and the previous ID second.
		Reject(Header + Row("10") + Row("2"), 3, "object ID 2 is out of order after 10.");
	}

	/** @brief Only escaped control characters are legal. Report the exact affected name. */
	private static void CheckInvalidNames()
	{
		RejectName(Header + Row("17", "ok", @"\q"), 2, 17, "de", "unknown escape", @"\q");
		// An unknown escape can span two UTF-16 code units. Report the whole character.
		RejectName(Header + Row("18", "ok", @"\😀"), 2, 18, "de", "unknown escape", "U+1F600");
		RejectName(Header + Row("21", "", "", "", "", "", "", "", "", "", "", "end\\"), 2, 21, "tw", "incomplete");
		RejectName(Header + Row("4", "\"a\tb\""), 2, 4, "en", "U+0009");
		foreach (char control in new[] { '\0', '\u0001', '\u007f', '\u0085' })
			RejectName(Header + Row("7", "a" + control + "b"), 2, 7, "en", "control");
	}

	/** @brief A caller can stop after one row. A full read must reach the later error and release the file. */
	private static void CheckStreaming()
	{
		string file = Header + Row("1", "ok") + Row("2", @"\z");
		File.WriteAllText(FileName, file, Utf8);
		Check(ObjectDBTsv.Read(".", "Retail").First().ObjectId == 1, "Eager validation");
		// Opening exclusively is the assertion. A leaked reader would still hold the file.
		using (File.Open(FileName, FileMode.Open, FileAccess.Read, FileShare.None)) { }
		RejectName(file, 3, 2, "en", "unknown escape");
		Check(File.ReadAllText(FileName, Utf8) == file, "Input was rewritten");

		// A byte error in a later row can arrive in the same read as the header.
		// The first complete row must still be available before the bad row fails.
		byte[] badUtf8 = Utf8.GetBytes(Header + Row("1", "ok") + "2\t").Concat(new byte[] { 0xff }).ToArray();
		File.WriteAllBytes(FileName, badUtf8);
		Check(ObjectDBTsv.Read(".", "Retail").First().ObjectId == 1, "UTF-8 read-ahead");
		Reject(badUtf8, 3, "UTF-8");
		string badCr = Header + Row("1", "ok") + Row("2", "bad\r");
		File.WriteAllText(FileName, badCr, Utf8);
		Check(ObjectDBTsv.Read(".", "Retail").First().ObjectId == 1, "CR read-ahead");
		Reject(badCr, 3, "LF");
	}

	/** @brief Run all cases in a fresh directory, even if the host is launched outside the wrapper. */
	public static int Main()
	{
		string original = Directory.GetCurrentDirectory();
		string data = Path.Combine(Path.GetTempPath(), "ATT-ObjectDBTsvData-" + Guid.NewGuid().ToString("N"));
		Directory.CreateDirectory(data);
		try
		{
			Directory.SetCurrentDirectory(data);
			CheckFlavors();
			CheckNames();
			CheckEscapes();
			CheckBuffers();
			CheckStructure();
			CheckIds();
			CheckInvalidNames();
			CheckStreaming();
			Console.WriteLine("ObjectDB TSV tests passed, including " + rejected + " invalid inputs.");
			return 0;
		}
		catch (Exception ex) { Console.Error.WriteLine(ex); return 1; }
		finally
		{
			Directory.SetCurrentDirectory(original);
			Directory.Delete(data, true);
		}
	}
}
