using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text;

namespace ATT
{
	internal static class ToolJson
	{
#if ATT_USE_MINIJSON
		internal static readonly JsonData Data = new JsonData(new MiniJsonBackend());
#elif ATT_USE_NEWTONSOFTJSON
		internal static readonly JsonData Data = new JsonData(new NewtonsoftJsonBackend());
#else
		internal static readonly JsonData Data = new JsonData(new SystemTextJsonBackend());
#endif

		internal static void WriteRecordArray(string path, string name, IEnumerable<object> records)
		{
			if (name == null) throw new ArgumentNullException(nameof(name));
			var output = new StringBuilder("{\n\t").Append(Data.Serialize(name)).Append(": [");
			AppendRecordLines(output, "\t\t", records.Select(Data.Serialize));
			File.WriteAllText(path, output.Append("\n\t]\n}\n").ToString());
		}

		internal static void WriteRecordsById(string path, IEnumerable<KeyValuePair<int, object>> records)
		{
			var output = new StringBuilder("{");
			AppendRecordLines(output, "\t", records.Select(record =>
				Data.Serialize(record.Key.ToString(CultureInfo.InvariantCulture)) + ": " + Data.Serialize(record.Value)));
			File.WriteAllText(path, output.Append("\n}\n").ToString());
		}

		private static void AppendRecordLines(StringBuilder output, string indent, IEnumerable<string> records)
		{
			string separator = "\n";
			foreach (var record in records)
			{
				output.Append(separator).Append(indent).Append(record);
				separator = ",\n";
			}
		}

		[Conditional("ATT_USE_MINIJSON")]
		internal static void WriteLicenseNotice()
		{
#if ATT_USE_MINIJSON
			Console.WriteLine("MiniJSON (c) 2013 Calvin Rien");
#endif
		}
	}
}
