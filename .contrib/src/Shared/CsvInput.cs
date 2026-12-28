using CsvHelper;
using System;
using System.Collections.Generic;
using System.IO;
using System.Text;

namespace ATT
{
	/// <summary>Reads Wago CSV, report CSV and single-line TSV records with CsvHelper.</summary>
	/// <remarks>
	/// Both CSV callers read the header as record 1 so CSVCleaner can copy its exact spelling and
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
		private readonly TsvFile tsv;

		// CSV consumers need the raw header, even when it looks like an Excel separator hint.
		// Never recover malformed quoting because that can silently combine several records.
		private static readonly CsvReaderOptions StrictCsv = new CsvReaderOptions
		{
			Separator = ',',
			Mode = CsvMode.Rfc4180,
			DetectSeparatorHint = false,
			HasHeader = false,
			SkipEmptyLines = false,
			TrimWhitespace = false,
			IncludeValuesInExceptions = false,
			FieldCountMismatch = CsvFieldCountHandling.Throw,
			MalformedData = CsvMalformedDataHandling.Throw
		};

		// Reports allow ragged rows and padding around quoted fields. Wago requires StrictCsv.
		private static readonly CsvReaderOptions ReportCsv = StrictCsv with
		{
			TrimWhitespace = true,
			FieldCountMismatch = CsvFieldCountHandling.Allow
		};

		// TSV uses CsvHelper's header width as the schema and keeps physical line numbers.
		private static readonly CsvReaderOptions StrictTsv = StrictCsv with
		{
			Separator = '\t',
			HasHeader = true,
			AllowLineBreaksInQuotes = false,
			MissingField = CsvMissingFieldHandling.Throw,
			TrackLineNumbers = true
		};

		/// <summary>Gets decoded header names in file order, including duplicates.</summary>
		public List<string> Headers { get; }
		/// <summary>Gets the CSV ID column index, or -1 for TSV and reports without an ID.</summary>
		public int IdIndex { get; }
		/// <summary>Counts logical records, including the header and excluding embedded line breaks.</summary>
		public long RecordNumber => tsv == null ? reader.RowNumber : reader.LineNumber;
		/// <summary>Gets the current width. Report rows may have fewer fields than their header.</summary>
		public int FieldCount => reader.FieldCount;
		/// <summary>Gets one decoded field, including any embedded line breaks.</summary>
		public string this[int index] => reader.GetString(index);
		/// <summary>Gets the original UTF-8 record without its terminator, valid until the next read.</summary>
		public ReadOnlySpan<byte> RawRecord => reader.RawRecord;

		/**
		 * @brief Read the header of a TSV file with one line per row and a uniform field count.
		 * @param path UTF-8 file without a BOM, with LF after every record.
		 * @return A disposable reader before the first data row. The caller checks the header names.
		 * @throws InvalidDataException The header has invalid encoding, line endings or quoting.
		 * @note File access errors propagate. Disposing the reader closes its file.
		 */
		public static CsvInput OpenTsv(string path) => new CsvInput(path);

		/** @brief Keep the file and CsvHelper buffers together so a bad header releases both. */
		private CsvInput(string path)
		{
			tsv = new TsvFile(path);
			try
			{
				reader = CsvReader.Create(tsv, StrictTsv, leaveOpen: true);
				Headers = new List<string>(reader.Headers);
				// No comments, hints or empty lines are skipped. The only bytes CsvHelper
				// can consume before the header are a BOM, even if it spans two reads.
				if (reader.ByteOffset != 0)
					throw new InvalidDataException($"{path}, line 1: UTF-8 BOM is not allowed.");
				IdIndex = -1;
			}
			catch (CsvFormatException ex)
			{
				Dispose();
				throw new InvalidDataException($"{path}: {ex.Message}", ex);
			}
			catch
			{
				Dispose();
				throw;
			}
		}

		/// <summary>Opens a CSV file and reads its header. The caller retains ownership of the input.</summary>
		/// <param name="input">Decoded CSV text.</param>
		/// <param name="wago">Require one exact ID header and uniform row widths.</param>
		/// <exception cref="InvalidDataException">The file is empty or its header is invalid.</exception>
		public CsvInput(TextReader input, bool wago)
		{
			// Both callers consume the optional BOM. CsvHelper would silently strip a second
			// one, changing the first header and possibly accepting a corrupt Wago download.
			if (input.Peek() == '\uFEFF') throw new InvalidDataException("CSV contains an extra byte order mark.");

			reader = CsvReader.Create(input, wago ? StrictCsv : ReportCsv, leaveOpen: true);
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

		/// <summary>Advances one logical record, returning false only at a clean end of input.</summary>
		/// <exception cref="InvalidDataException">A record violates the selected CSV or TSV rules.</exception>
		public bool Read()
		{
			try
			{
				bool hasRow = reader.Read();
				tsv?.CheckThrough(hasRow ? reader.LineNumber : null);
				return hasRow;
			}
			catch (CsvFormatException ex)
			{
				// A truncated byte sequence in a long row can look like a short record at EOF.
				tsv?.CheckThrough(ex.LineNumber);
				throw new InvalidDataException(tsv == null ? ex.Message : $"{tsv.Name}: {ex.Message}", ex);
			}
		}

		/// <summary>Release CsvHelper and any file opened here. CSV callers own their TextReader.</summary>
		public void Dispose()
		{
			reader?.Dispose();
			tsv?.Dispose();
		}

		/**
		 * @brief Enforce UTF-8 and LF endings before CsvHelper consumes the raw bytes.
		 * @note CsvHelper's byte reader can transcode UTF-16, replace invalid UTF-8 and strip CR.
		 * The decoder retains partial characters across reads and flushes them at EOF.
		 */
		private sealed class TsvFile : FileStream
		{
			private readonly Decoder decoder = new UTF8Encoding(false, true).GetDecoder();
			// Bound the validation buffer independently of the size of a record. One new byte
			// can finish a partial UTF-8 sequence as a pair of UTF-16 code units.
			private const int BlockSize = 8192;
			private readonly char[] chars = new char[BlockSize + 1];
			private long line = 1;
			private bool endedLine = true;
			private InvalidDataException pending;

			/** @brief Open the selected export for sequential, read-only use. */
			internal TsvFile(string path) : base(path, FileMode.Open, FileAccess.Read, FileShare.Read) { }

			/**
			 * @brief Surface a byte error only when CsvHelper reaches that line or the end of the stream.
			 * @param number Current physical line, or null at EOF to surface any remaining error.
			 * @throws InvalidDataException Read-ahead encountered a bad encoding or line terminator.
			 */
			internal void CheckThrough(long? number)
			{
				if (pending != null && (!number.HasValue || number >= line)) throw pending;
			}

			/**
			 * @brief Validate each synchronous block requested by CsvHelper without retaining prior rows.
			 * @return Number of bytes available to CsvHelper. Stop at EOF or the first bad line.
			 * @throws InvalidDataException The header has invalid UTF-8 or a bad line ending.
			 */
			public override int Read(byte[] buffer, int offset, int count)
			{
				if (count == 0 || pending != null) return 0;

				int read = base.Read(buffer, offset, Math.Min(count, BlockSize));
				int valid = ValidateUtf8(buffer, offset, read, out var invalid);
				// CR and LF are single bytes in UTF-8. Keep the byte count through the last
				// complete line so read-ahead never hides valid rows before a later error.
				int complete = 0;
				for (int i = 0; i < valid; ++i)
				{
					if (buffer[offset + i] == '\r') return FailAfter(complete, "expected LF, found CR.");
					if (buffer[offset + i] == '\n')
					{
						complete = i + 1;
						++line;
					}
				}
				if (invalid != null) return FailAfter(complete, "invalid UTF-8.", invalid);
				if (read == 0 && !endedLine) return FailAfter(0, "missing final LF.");
				endedLine = complete == read;
				return read;
			}

			/**
			 * @brief Check one block with a stateful decoder, flushing incomplete sequences at EOF.
			 * @return The byte count before any decoding error so the caller can locate its line.
			 */
			private int ValidateUtf8(byte[] buffer, int offset, int read, out DecoderFallbackException invalid)
			{
				invalid = null;
				try
				{
					// GetCharCount alone does not advance a decoder's state. The output is
					// scratch space only. CsvHelper parses the original bytes without re-encoding.
					decoder.GetChars(buffer, offset, read, chars, 0, read == 0);
					return read;
				}
				catch (DecoderFallbackException ex)
				{
					// A negative index means the invalid sequence began in the preceding block.
					invalid = ex;
					return Math.Max(0, ex.Index);
				}
			}

			/** @brief Stop buffering at the first bad line. CheckThrough reports it in file order. */
			private int FailAfter(int complete, string reason, Exception cause = null)
			{
				pending = new InvalidDataException($"{Name}, line {line}: {reason}", cause);
				if (line == 1) throw pending;
				return complete;
			}
		}
	}
}
