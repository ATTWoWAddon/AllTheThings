using CsvHelper;
using System;
using System.Collections.Generic;
using System.IO;

namespace ATT
{
	/// <summary>Applies the Wago and report header rules to records parsed by CsvHelper.</summary>
	/// <remarks>
	/// Both tools read the header as record 1 so CSVCleaner can copy its exact spelling and
	/// Parser can match properties by their first exact column name.
	/// Wago preserves field whitespace. Reports ignore padding when decoding fields but
	/// keep it in <see cref="RawRecord"/> for filtering and output.
	/// </remarks>
	/// <example>
	/// With header <c>Name_lang,ID,QuestID</c> the following two lines form record 2.
	/// <code>
	/// "Go to ""Icecrown"",
	/// then return.",6,42
	/// </code>
	/// Column 0 keeps the comma, line break and literal quotes. <see cref="IdIndex"/> is 1.
	/// </example>
	internal sealed class CsvInput : IDisposable
	{
		private readonly CsvReader reader;

		/// <summary>Gets decoded header names in file order, including duplicates.</summary>
		public List<string> Headers { get; }
		/// <summary>Gets the zero-based ID column index, or -1 for a report without one.</summary>
		public int IdIndex { get; }
		/// <summary>Counts logical records, including the header and excluding embedded line breaks.</summary>
		public long RecordNumber => reader.RowNumber;
		/// <summary>Gets the current width. Report rows may have fewer fields than their header.</summary>
		public int FieldCount => reader.FieldCount;
		/// <summary>Gets one decoded field, including any embedded line breaks.</summary>
		public string this[int index] => reader.GetString(index);
		/// <summary>Gets the original UTF-8 record without its terminator, valid until the next read.</summary>
		public ReadOnlySpan<byte> RawRecord => reader.RawRecord;

		/// <summary>Opens a CSV file and reads its header. The caller retains ownership of the input.</summary>
		/// <param name="input">Decoded CSV text.</param>
		/// <param name="wago">Require one exact ID header and uniform row widths.</param>
		/// <exception cref="InvalidDataException">The file is empty or its header is invalid.</exception>
		public CsvInput(TextReader input, bool wago)
		{
			// Both callers consume the optional BOM. CsvHelper would silently strip a second
			// one, changing the first header and possibly accepting a corrupt Wago download.
			if (input.Peek() == '\uFEFF') throw new InvalidDataException("CSV contains an extra byte order mark.");

			var options = new CsvReaderOptions
			{
				Separator = ',',
				// Read the header as a normal record to preserve its quoting. An Excel
				// separator hint must not silently replace the first row of a report.
				DetectSeparatorHint = false,
				HasHeader = false,
				SkipEmptyLines = false,
				// Reports can have spaces or tabs between a closing quote and the comma.
				// Wago must reject that padding even when the column count is correct.
				TrimWhitespace = !wago,
				IncludeValuesInExceptions = false,
				FieldCountMismatch = wago ? CsvFieldCountHandling.Throw : CsvFieldCountHandling.Allow,
				// Recovery can mask an unclosed field after a stray quote and merge later rows.
				MalformedData = CsvMalformedDataHandling.Throw
			};
			reader = CsvReader.Create(input, options, leaveOpen: true);
			try
			{
				if (!Read()) throw new InvalidDataException("CSV file is empty.");
				Headers = new List<string>(FieldCount);
				for (int i = 0; i < FieldCount; i++) Headers.Add(this[i]);
				IdIndex = wago ? Headers.IndexOf("ID")
					: Headers.FindIndex(h => h.Trim().Equals("ID", StringComparison.OrdinalIgnoreCase));
				if (wago && (IdIndex < 0 || IdIndex != Headers.LastIndexOf("ID")))
				{
					throw new InvalidDataException("Wago CSV header must contain exactly one ID column.");
				}
			}
			catch
			{
				reader.Dispose();
				throw;
			}
		}

		/// <summary>Advances one logical record, returning false at the end of the input.</summary>
		/// <exception cref="InvalidDataException">A record violates the selected CSV rules.</exception>
		public bool Read()
		{
			try
			{
				return reader.Read();
			}
			catch (CsvFormatException ex)
			{
				throw new InvalidDataException(ex.Message, ex);
			}
		}

		/// <summary>Releases CsvHelper's buffers without closing the supplied reader.</summary>
		public void Dispose() => reader.Dispose();
	}
}
