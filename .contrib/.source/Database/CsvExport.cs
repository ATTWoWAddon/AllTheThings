using System.IO;
using System.Text;

namespace ATT
{
	internal static class CsvExport
	{
		internal const string NewLine = "\r\n";
		private static readonly Encoding Utf8WithoutBom = new UTF8Encoding(
			encoderShouldEmitUTF8Identifier: false, throwOnInvalidBytes: true);

		// The builders put CRLF between records. Terminate the last record here,
		// including files that contain only a header or a single row.
		internal static void WriteFile(string path, string records)
		{
			using (var writer = new StreamWriter(path, false, Utf8WithoutBom) { NewLine = CsvExport.NewLine })
			{
				writer.WriteLine(records);
			}
		}
	}
}
