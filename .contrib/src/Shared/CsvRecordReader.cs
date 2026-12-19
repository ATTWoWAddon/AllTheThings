using System;
using System.Collections.Generic;
using System.IO;
using System.Text;

namespace ATT
{
	/// <summary>Reads one logical CSV record at a time for CSVCleaner and WagoData.</summary>
	/// <remarks>
	/// CSVCleaner filters records using <see cref="Text"/> and normalizes line breaks to CRLF
	/// on output. Parser maps the decoded <see cref="Fields"/> to table properties. Both tools
	/// treat a quoted translation spanning several lines as one field in a single record.
	/// </remarks>
	/// <example>
	/// These three lines contain a header and one data record.
	/// <code>
	/// Name_lang,ID,QuestID
	/// "Go to ""Icecrown"",
	/// then return.",6,42
	/// </code>
	/// After the first successful <see cref="Read"/>, <see cref="RecordNumber"/> is 2 and
	/// <see cref="IdIndex"/> is 1. The first field retains the comma and line break, with
	/// one literal quote on each side of <c>Icecrown</c>.
	/// </example>
	internal sealed class CsvRecordReader
	{
		private readonly TextReader input;
		private readonly bool wago;
		private readonly StringBuilder record = new StringBuilder();
		private readonly StringBuilder field = new StringBuilder();

		/// <summary>Gets the decoded header in file order. It stays available across reads.</summary>
		public List<string> Headers { get; }
		/// <summary>Gets the zero-based ID column index, or -1 for a report without an ID column.</summary>
		public int IdIndex { get; }
		/// <summary>Counts records starting with the header at 1, ignoring embedded line breaks.</summary>
		public int RecordNumber { get; private set; }

		/// <summary>
		/// Gets the current record with its original quoting, spaces and embedded line breaks.
		/// The terminating CR, LF or CRLF is excluded so the writer can supply its own.
		/// </summary>
		public string Text => record.ToString();

		/// <summary>Gets the current decoded fields in order, including empty fields.</summary>
		/// <remarks>
		/// Each call to <see cref="Read"/> clears and reuses this list, even at end of input.
		/// Copy any values you need before advancing.
		/// </remarks>
		public List<string> Fields { get; } = new List<string>();

		/// <summary>Reads the header into <see cref="Text"/> and <see cref="Fields"/>.</summary>
		/// <param name="input">A reader that supports <see cref="TextReader.Peek"/>. The caller closes it.</param>
		/// <param name="wago">
		/// <see langword="true"/> requires exactly one column named <c>ID</c>, checks row widths
		/// and rejects text after closing quotes. <see langword="false"/> uses the first ID header
		/// that matches after trimming and ignoring case. A missing ID is allowed in that mode.
		/// </param>
		/// <exception cref="InvalidDataException">
		/// The input is empty, the header has invalid quoting, or the Wago ID requirement is not met.
		/// </exception>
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

		/// <summary>Advances past the header or current record to the next data record.</summary>
		/// <returns>
		/// <see langword="true"/> for a complete record, including a final record without a line break.
		/// <see langword="false"/> when no records remain.
		/// </returns>
		/// <exception cref="InvalidDataException">
		/// A quoted field is unterminated or, in Wago mode, a closing quote has unexpected trailing
		/// text or the record has a different number of fields than the header.
		/// </exception>
		public bool Read()
		{
			if (!ReadRecord()) return false;
			if (wago && Fields.Count != Headers.Count)
			{
				throw new InvalidDataException($"Wago record {RecordNumber} has {Fields.Count} columns, expected {Headers.Count}.");
			}
			return true;
		}

		/// <summary>Splits a header or data record into fields while retaining the original CSV text.</summary>
		/// <remarks>
		/// Only a quote at the start of a field opens a quoted section. Inside it, commas and line
		/// breaks are data, and two consecutive quotes decode to one. Outside it, a comma ends a
		/// field and CR, LF or CRLF ends the record. A trailing comma adds an empty final field.
		/// </remarks>
		/// <returns>Whether a record was read. A blank line yields one empty field.</returns>
		/// <exception cref="InvalidDataException">
		/// Input ends inside a quoted field or Wago mode rejects text after the closing quote.
		/// </exception>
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
