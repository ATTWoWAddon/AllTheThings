using ATT;
using System.Globalization;
using System.Reflection.Metadata;
using System.Reflection.PortableExecutable;

/// <summary>Checks the CSV columns that WagoData converts when loading one table.</summary>
internal sealed class WagoSchema
{
	private readonly List<(int Index, string Name, SignatureTypeCode Type)> numericColumns = [];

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

	/// <summary>Validates every mapped numeric field and returns the ID for sorting.</summary>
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
