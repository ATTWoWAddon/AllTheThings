using ATT;
using System.Text;
using System.Text.RegularExpressions;

// Wago downloads must have an ID column. Other CSV reports may have no ID.
bool wago = args is ["--wago", ..];
if (wago) args = args[1..];
bool formatOnly = args is ["--format-only", ..];
bool checkOnly = args is ["--check-only", ..];
bool pruneOlder = wago && args is ["--prune-older", ..];
bool singleFileMode = formatOnly || checkOnly || pruneOlder;
if (singleFileMode) args = args[1..];

if (args.Length is < 1 or > 2 || args[0].StartsWith("--", StringComparison.Ordinal)
	|| (singleFileMode && args.Length != 1))
{
	Console.Error.WriteLine("Usage: CSVCleaner [--wago] <csv> [regex-file]");
	Console.Error.WriteLine("       CSVCleaner [--wago] (--format-only | --check-only) <csv>");
	Console.Error.WriteLine("       CSVCleaner --wago --prune-older <versioned-csv>");
	Console.Error.WriteLine("Wago mode reads table columns from Parser.exe beside CSVCleaner.");
	return 1;
}

string filepath = Path.GetFullPath(args[0]);
string regexFile = args.Length == 2 ? args[1] : null;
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
	{
		using var records = new CsvInput(reader, wago);
		string header = Encoding.UTF8.GetString(records.RawRecord);
		var schema = wago ? new WagoSchema(filepath, records.Headers) : null;

		// Validate all Wago rows before a regex can hide a malformed record.
		// Other reports only need their IDs when sorting.
		bool sortById = !singleFileMode && records.IdIndex >= 0;
		var data = ReadDataRecords(records, schema, sortById);
		if (checkOnly || pruneOlder)
		{
			// The iterator checks each record as it is read. Reach EOF before
			// deleting any previous build, even when the last row is corrupt.
			foreach (var _ in data) { }
			if (pruneOlder) PruneOlderBuilds(filepath);
			return 0;
		}

		if (regexes.Length > 0) data = data.Where(row => regexes.Any(regex => regex.IsMatch(row.Text)));
		if (sortById) data = data.OrderBy(row => row.Id);

		using var output = new FileStream(temporaryPath, FileMode.CreateNew, FileAccess.Write);
		const string csvNewLine = "\r\n";
		Regex fieldLineEndings = new(@"(?<!\r)\n|\r(?!\n)");
		using StreamWriter writer = new(output, new UTF8Encoding(false, true)) { NewLine = csvNewLine };
		writer.WriteLine(fieldLineEndings.Replace(header, csvNewLine));
		foreach (var row in data)
		{
			writer.WriteLine(fieldLineEndings.Replace(row.Text, csvNewLine));
		}
	}

	File.Move(temporaryPath, filepath, overwrite: true);
	return 0;
}
catch (Exception ex) when (ex is IOException or InvalidDataException or UnauthorizedAccessException or DecoderFallbackException or BadImageFormatException)
{
	Console.Error.WriteLine($"{filepath}: {ex.Message}");
	return 1;
}
finally
{
	if (File.Exists(temporaryPath)) File.Delete(temporaryPath);
}

static IEnumerable<(string Text, long Id)> ReadDataRecords(CsvInput records, WagoSchema schema, bool sortById)
{
	while (records.Read())
	{
		long id = 0;
		if (schema != null)
		{
			id = schema.ValidateRow(records);
		}
		else if (sortById && (records.IdIndex >= records.FieldCount
			|| !long.TryParse(records[records.IdIndex].Trim(), out id)))
		{
			// Non-Wago reports keep missing or invalid IDs at the end of the stable sort.
			id = long.MaxValue;
		}
		yield return (Encoding.UTF8.GetString(records.RawRecord), id);
	}
}

static void PruneOlderBuilds(string filepath)
{
	var target = ParseWagoFilename(filepath)
		?? throw new InvalidDataException("Expected Table[.locale].major.minor.patch.build.csv for cleanup.");
	foreach (string path in Directory.EnumerateFiles(Path.GetDirectoryName(filepath), "*.csv"))
	{
		if (ParseWagoFilename(path) is not { } candidate) continue;
		if (!candidate.Stem.Equals(target.Stem, StringComparison.OrdinalIgnoreCase)) continue;
		if (candidate.Build < target.Build) File.Delete(path);
	}
}

static (string Stem, Version Build)? ParseWagoFilename(string path)
{
	// Match the whole filename so backups and other locales cannot be pruned.
	// Version compares all four components numerically, including 9 vs. 10.
	var match = Regex.Match(Path.GetFileName(path),
		@"\A(?<stem>[A-Za-z][A-Za-z0-9_]*(?:\.[a-z]{2}[A-Z]{2})?)\.(?<build>[0-9]+(?:\.[0-9]+){3})\.csv\z");
	if (!match.Success || !Version.TryParse(match.Groups["build"].Value, out var build)) return null;
	return (match.Groups["stem"].Value, build);
}
