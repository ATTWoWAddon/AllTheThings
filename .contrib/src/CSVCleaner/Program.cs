using System.Diagnostics;
using System.Text;
using System.Text.RegularExpressions;

bool formatOnly = args.Length > 0 && args[0] == "--format-only";
if (args.Length == 0 || (formatOnly && args.Length != 2))
{
	Console.Error.WriteLine("Usage: CSVCleaner <csv> [regex-file] | CSVCleaner --format-only <csv>");
	return 1;
}

string filepath = Path.GetFullPath(args[formatOnly ? 1 : 0]);
string regexFile = !formatOnly && args.Length > 1 ? args[1] : null;
Regex[] regexes = File.Exists(regexFile)
	? File.ReadAllLines(regexFile)
		.Where(l => !string.IsNullOrWhiteSpace(l))
		.Select(l => new Regex(l, RegexOptions.Compiled))
		.ToArray()
	: [];

// Write next to the original so a failed read or write leaves the input intact.
string temporaryPath = Path.Combine(Path.GetDirectoryName(filepath), $".csv-{Guid.NewGuid():N}.tmp");
try
{
	// Accept an optional UTF-8 BOM and reject invalid UTF-8, including after a BOM.
	using (StreamReader reader = new(filepath, new UTF8Encoding(true, true), detectEncodingFromByteOrderMarks: false))
	using (var records = ReadRecords(reader).GetEnumerator())
	{
		if (!records.MoveNext()) throw new InvalidDataException("CSV file is empty.");
		string header = records.Current;
		using var output = new FileStream(temporaryPath, FileMode.CreateNew, FileAccess.Write);
		const string csvNewLine = "\r\n";
		Regex fieldLineEndings = new(@"(?<!\r)\n|\r(?!\n)");
		using StreamWriter writer = new(output, new UTF8Encoding(false, true)) { NewLine = csvNewLine };
		writer.WriteLine(fieldLineEndings.Replace(header, csvNewLine));
		var data = RemainingRecords(records);
		foreach (var record in formatOnly ? data : CleanRecords(header, data, regexes))
		{
			writer.WriteLine(fieldLineEndings.Replace(record, csvNewLine));
		}
	}

	File.Move(temporaryPath, filepath, overwrite: true);
	return 0;
}
catch (Exception ex) when (ex is IOException or InvalidDataException or UnauthorizedAccessException or DecoderFallbackException)
{
	Console.Error.WriteLine($"{filepath}: {ex.Message}");
	return 1;
}
finally
{
	if (File.Exists(temporaryPath)) File.Delete(temporaryPath);
}

static IEnumerable<string> RemainingRecords(IEnumerator<string> records)
{
	while (records.MoveNext()) yield return records.Current;
}

static IEnumerable<string> CleanRecords(string header, IEnumerable<string> records, Regex[] regexes)
{
	if (regexes.Length > 0) records = records.Where(record => regexes.Any(regex => regex.IsMatch(record)));

	int idIndex = SplitCsv(header)
		.FindIndex(h => h.Trim().Equals("ID", StringComparison.OrdinalIgnoreCase));
	if (idIndex < 0)
	{
		Trace.WriteLine("No 'ID' column found in header; sorting skipped.");
		return records;
	}

	// OrderBy is stable; records with a missing/non-numeric ID go last.
	return records.Select(record =>
		{
			var fields = SplitCsv(record);
			long id = idIndex < fields.Count && long.TryParse(fields[idIndex].Trim(), out long value)
				? value
				: long.MaxValue;
			return (Record: record, Id: id);
		})
		.OrderBy(entry => entry.Id)
		.Select(entry => entry.Record);
}

// Splits one CSV record, respecting quoted fields and "" escapes.
static List<string> SplitCsv(string line)
{
	List<string> fields = [];
	StringBuilder cur = new();
	bool inQuotes = false;

	for (int i = 0; i < line.Length; i++)
	{
		char c = line[i];
		if (inQuotes)
		{
			if (c == '"' && i + 1 < line.Length && line[i + 1] == '"') { cur.Append('"'); i++; }
			else if (c == '"') inQuotes = false;
			else cur.Append(c);
		}
		else if (c == '"' && (i == 0 || line[i - 1] == ',')) inQuotes = true;
		else if (c == ',') { fields.Add(cur.ToString()); cur.Clear(); }
		else cur.Append(c);
	}
	fields.Add(cur.ToString());
	return fields;
}

// Read logical records without changing line endings or whitespace inside fields.
static IEnumerable<string> ReadRecords(TextReader reader)
{
	StringBuilder record = new();
	bool inQuotes = false;
	bool atFieldStart = true;
	int next;

	while ((next = reader.Read()) != -1)
	{
		char c = (char)next;
		if (inQuotes)
		{
			record.Append(c);
			if (c != '"') continue;
			if (reader.Peek() == '"') record.Append((char)reader.Read());
			else inQuotes = false;
			continue;
		}

		if (c is '\r' or '\n')
		{
			if (c == '\r' && reader.Peek() == '\n') reader.Read();
			yield return record.ToString();
			record.Clear();
			atFieldStart = true;
			continue;
		}

		record.Append(c);
		inQuotes = atFieldStart && c == '"';
		atFieldStart = c == ',';
	}

	if (inQuotes) throw new InvalidDataException("CSV file ends inside a quoted field.");
	if (record.Length > 0) yield return record.ToString();
}
