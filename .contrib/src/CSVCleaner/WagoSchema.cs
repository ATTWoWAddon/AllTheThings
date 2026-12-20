using ATT;
using System.Globalization;
using System.Reflection.Metadata;
using System.Reflection.PortableExecutable;

/// <summary>Checks Wago CSV values against the table properties in the deployed Parser.exe.</summary>
/// <remarks>
/// Build one schema per file from <see cref="CsvRecordReader.Headers"/>. The reader checks
/// record structure. CSVCleaner calls <see cref="ValidateRow"/> before filtering so a
/// discarded row cannot hide a conversion error and allow a bad download to replace the cache.
/// </remarks>
/// <example>
/// For <c>QuestLine.deDE.12.1.7.71586.csv</c> with header <c>Name_lang,ID,QuestID</c>,
/// <see cref="ValidateRow"/> returns <c>6</c> for the <see cref="CsvRecordReader"/> example.
/// It also accepts <c>,6,42</c> because the name may be empty. The row <c>,6,</c> fails
/// because Parser expects an <c>Int64</c> for <c>QuestID</c>.
/// </example>
internal sealed class WagoSchema
{
	private readonly List<(int Index, string Name, SignatureTypeCode Type)> numericColumns = [];

	/// <summary>Maps columns to property types using the Parser.exe beside CSVCleaner.</summary>
	/// <param name="filepath">
	/// The file name up to the first period, hyphen or underscore selects the table in
	/// <c>ATT.DB.Types</c>. Appending a temporary suffix leaves the table name intact.
	/// </param>
	/// <param name="headers">
	/// Decoded column names in file order. The first exact match binds each property.
	/// Unmatched columns and properties absent from this header are ignored.
	/// </param>
	/// <exception cref="IOException">Parser.exe is missing or cannot be read.</exception>
	/// <exception cref="UnauthorizedAccessException">Access to Parser.exe is denied.</exception>
	/// <exception cref="BadImageFormatException">The executable or its metadata is malformed.</exception>
	/// <exception cref="InvalidDataException">
	/// Parser.exe lacks the shared CSV reader or the named table, or a matched non-ID
	/// property is an indexer or has no setter.
	/// </exception>
	public WagoSchema(string filepath, List<string> headers)
	{
		// WagoData takes the table name from the first filename segment. The
		// updater appends its temporary suffix after the original CSV name.
		string table = Path.GetFileName(filepath).Split('.', '-', '_')[0];
		// Read the deployed Parser's metadata without running its code or loading
		// its .NET Framework dependencies into the .NET 10 cleaner.
		using var parser = new PEReader(File.OpenRead(Path.Combine(AppContext.BaseDirectory, "Parser.exe")));
		var metadata = parser.GetMetadataReader();
		var types = metadata.TypeDefinitions.Select(metadata.GetTypeDefinition);
		// An older Parser can expose the same table properties but split a quoted
		// record at a line break. Do not replace or prune caches in a mixed install.
		var reader = typeof(CsvRecordReader);
		if (!types.Any(type => metadata.StringComparer.Equals(type.Name, reader.Name)
			&& metadata.StringComparer.Equals(type.Namespace, reader.Namespace)))
		{
			throw new InvalidDataException("Parser.exe lacks the shared CSV reader. Update Parser.exe and CSVCleaner together.");
		}

		foreach (var type in types)
		{
			if (!metadata.StringComparer.Equals(type.Namespace, "ATT.DB.Types")
				|| !metadata.StringComparer.Equals(type.Name, table)) continue;

			foreach (var propertyHandle in type.GetProperties())
			{
				var property = metadata.GetPropertyDefinition(propertyHandle);
				string name = metadata.GetString(property.Name);
				// Parser matches headers by exact name. Extra CSV columns are ignored
				// and some older builds omit properties that newer builds supply.
				int index = headers.IndexOf(name);
				if (index < 0 || name == "ID") continue;

				var signature = metadata.GetBlobReader(property.Signature);
				// A property signature starts with its header and index parameter count.
				signature.ReadSignatureHeader();
				if (signature.ReadCompressedInteger() != 0 || property.GetAccessors().Setter.IsNil)
				{
					throw new InvalidDataException($"Parser cannot assign Wago column {table}.{name}.");
				}
				var kind = signature.ReadSignatureTypeCode();
				if (kind != SignatureTypeCode.String) numericColumns.Add((index, name, kind));
			}
			return;
		}

		throw new InvalidDataException($"No Wago table named '{table}' in Parser.exe.");
	}

	/// <summary>Checks the current ID and mapped numeric fields without advancing the reader.</summary>
	/// <param name="record">
	/// A Wago reader with the same column order used to build this schema, positioned on a
	/// data record by a successful <see cref="CsvRecordReader.Read"/>.
	/// </param>
	/// <returns>The signed 64-bit ID that CSVCleaner can use to sort the row.</returns>
	/// <remarks>
	/// Numeric conversion uses invariant culture. String fields may be empty. Integer values
	/// must fit the declared Int32 or Int64 type, and Single and Double values must be finite.
	/// </remarks>
	/// <exception cref="InvalidDataException">
	/// The ID or a mapped number cannot be parsed, a floating-point value is non-finite,
	/// or a mapped property has an unsupported type.
	/// </exception>
	public long ValidateRow(CsvRecordReader record)
	{
		var fields = record.Fields;
		int recordNumber = record.RecordNumber;
		var culture = CultureInfo.InvariantCulture;
		if (!long.TryParse(fields[record.IdIndex], NumberStyles.Integer, culture, out long id))
		{
			throw new InvalidDataException($"Wago record {recordNumber} has an invalid Int64 ID.");
		}

		// Parser uses invariant conversion. Modern .NET can turn floating-point
		// overflow into infinity where the .NET Framework Parser would throw.
		const NumberStyles floatingPoint = NumberStyles.Float | NumberStyles.AllowThousands;
		foreach (var column in numericColumns)
		{
			string value = fields[column.Index];
			bool valid = column.Type switch
			{
				SignatureTypeCode.Int64 => long.TryParse(value, NumberStyles.Integer, culture, out _),
				SignatureTypeCode.Int32 => int.TryParse(value, NumberStyles.Integer, culture, out _),
				SignatureTypeCode.Single => float.TryParse(value, floatingPoint, culture, out float f) && float.IsFinite(f),
				SignatureTypeCode.Double => double.TryParse(value, floatingPoint, culture, out double d) && double.IsFinite(d),
				_ => throw new InvalidDataException($"Unsupported Parser type {column.Type} for Wago column {column.Name}.")
			};
			if (!valid)
			{
				throw new InvalidDataException($"Wago record {recordNumber} has an invalid {column.Type} in column {column.Name}.");
			}
		}
		return id;
	}
}
