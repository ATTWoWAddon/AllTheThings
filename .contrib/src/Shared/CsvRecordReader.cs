using System;
using System.Collections.Generic;
using System.IO;
using System.Text;

namespace ATT
{
	/// <summary>Reads the same logical CSV records in CSVCleaner and WagoData.</summary>
	internal sealed class CsvRecordReader
	{
		private readonly TextReader input;
		private readonly bool wago;
		private readonly StringBuilder record = new StringBuilder();
		private readonly StringBuilder field = new StringBuilder();

		public List<string> Headers { get; }
		public int IdIndex { get; }
		public int RecordNumber { get; private set; }

		/// <summary>Original quoting and whitespace for filtering and writing the current record.</summary>
		public string Text => record.ToString();

		/// <summary>Decoded values for the current record. Read reuses this list.</summary>
		public List<string> Fields { get; } = new List<string>();

		public CsvRecordReader(TextReader input, bool wago)
		{
			this.input = input;
			this.wago = wago;
			if (!ReadRecord()) throw new InvalidDataException("CSV file is empty.");
			Headers = new List<string>(Fields);
			IdIndex = wago ? Headers.IndexOf("ID")
				: Headers.FindIndex(h => h.Trim().Equals("ID", StringComparison.OrdinalIgnoreCase));
			if (wago && (IdIndex < 0 || IdIndex != Headers.LastIndexOf("ID")))
			{
				throw new InvalidDataException("Wago CSV header must contain exactly one ID column.");
			}
		}

		/// <summary>Reads one data row, including any newlines inside quoted fields.</summary>
		public bool Read()
		{
			if (!ReadRecord()) return false;
			if (wago && Fields.Count != Headers.Count)
			{
				throw new InvalidDataException($"Wago record {RecordNumber} has {Fields.Count} columns, expected {Headers.Count}.");
			}
			return true;
		}

		private bool ReadRecord()
		{
			record.Clear();
			field.Clear();
			Fields.Clear();
			bool inQuotes = false;
			bool atFieldStart = true;
			int next;
			while ((next = input.Read()) != -1)
			{
				char c = (char)next;
				if (inQuotes)
				{
					record.Append(c);
					if (c != '"')
					{
						field.Append(c);
						continue;
					}

					// A doubled quote represents one character, even before a comma
					// and a physical line break. Only a closing quote ends the field.
					int following = input.Peek();
					if (following == '"')
					{
						record.Append((char)input.Read());
						field.Append('"');
						continue;
					}
					if (wago && following != ',' && following != '\r' && following != '\n' && following != -1)
					{
						throw new InvalidDataException($"Wago record {RecordNumber + 1} has unexpected text after a closing quote.");
					}
					inQuotes = false;
					continue;
				}

				if (c == '\r' || c == '\n')
				{
					if (c == '\r' && input.Peek() == '\n') input.Read();
					break;
				}

				record.Append(c);
				if (c == ',')
				{
					Fields.Add(field.ToString());
					field.Clear();
				}
				else if (atFieldStart && c == '"') inQuotes = true;
				else field.Append(c);
				atFieldStart = c == ',';
			}

			if (inQuotes) throw new InvalidDataException("CSV file ends inside a quoted field.");
			if (next == -1 && record.Length == 0) return false;
			Fields.Add(field.ToString());
			RecordNumber++;
			return true;
		}
	}
}
