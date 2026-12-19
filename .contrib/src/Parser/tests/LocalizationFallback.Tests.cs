using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Text.RegularExpressions;

internal static class LocalizationFallbackTests
{
	private static Type framework;
	private static Type luaFile;
	private static string luaNewLine;
	private static int failures;
	private static int checks;
	private static string root;

	private static void Check(bool condition, string message)
	{
		if (!condition) throw new InvalidOperationException(message);
	}

	private static Dictionary<string, object> Locales(params object[] values)
	{
		var result = new Dictionary<string, object>();
		for (int i = 0; i < values.Length; i += 2) result.Add((string)values[i], values[i + 1]);
		return result;
	}

	private static Dictionary<string, string> Expected(params string[] values)
	{
		var result = new Dictionary<string, string>();
		for (int i = 0; i < values.Length; i += 2) result.Add(values[i], values[i + 1]);
		return result;
	}

	private static void Verify<TKey>(TKey key, string field, Dictionary<string, object> locales, Dictionary<string, string> expected)
	{
		var result = new Dictionary<string, Dictionary<TKey, string>>();
		var input = new Dictionary<string, object> { { field, locales } };
		MethodInfo method = framework.GetMethod("CleanLocalizedField", BindingFlags.NonPublic | BindingFlags.Static).MakeGenericMethod(typeof(TKey));
		method.Invoke(null, new object[] { key, field, input, result });
		int count = 0;
		foreach (var locale in result)
		{
			string actual;
			if (!locale.Value.TryGetValue(key, out actual)) continue;
			count++;
			string wanted;
			Check(expected.TryGetValue(locale.Key, out wanted), "unexpected locale " + locale.Key);
			Check(actual == wanted, locale.Key + ": expected " + wanted + ", got " + actual);
		}
		Check(count == expected.Count, "expected " + expected.Count + " emitted locales, got " + count);
		foreach (var pair in expected)
		{
			Dictionary<TKey, string> values;
			string actual;
			Check(result.TryGetValue(pair.Key, out values) && values.TryGetValue(key, out actual) && actual == pair.Value,
				"missing or incorrect " + pair.Key);
		}
	}

	private static void Run(string name, Action action)
	{
		checks++;
		try { action(); Console.WriteLine("PASS: " + name); }
		catch (Exception e)
		{
			failures++;
			if (e is TargetInvocationException && e.InnerException != null) e = e.InnerException;
			Console.WriteLine("FAIL: " + name + ": " + e.Message);
		}
	}

	private static void Matrix<TKey>(TKey key, string field, string parent, string child)
	{
		string prefix = typeof(TKey).Name + "/" + field + "/" + child + "/";
		// Insertion deliberately puts the child before the parent.
		Run(prefix + "child equals English, parent differs", () => Verify(key, field,
			Locales("en", "English", child, "English", parent, "Parent"), Expected("en", "English", parent, "Parent", child, "English")));
		Run(prefix + "child equals parent", () => Verify(key, field,
			Locales("en", "English", child, "Parent", parent, "Parent"), Expected("en", "English", parent, "Parent")));
		Run(prefix + "missing parent, same as English", () => Verify(key, field,
			Locales("en", "English", child, "English"), Expected("en", "English")));
		Run(prefix + "missing parent, distinct child", () => Verify(key, field,
			Locales("en", "English", child, "Child"), Expected("en", "English", child, "Child")));
		Run(prefix + "missing child", () => Verify(key, field,
			Locales("en", "English", parent, "Parent"), Expected("en", "English", parent, "Parent")));
		Run(prefix + "all equal", () => Verify(key, field,
			Locales("en", "English", child, "English", parent, "English"), Expected("en", "English")));
		Run(prefix + "all distinct", () => Verify(key, field,
			Locales("en", "English", child, "Child", parent, "Parent"), Expected("en", "English", parent, "Parent", child, "Child")));
		Run(prefix + "empty English and child", () => Verify(key, field,
			Locales("en", "", child, "", parent, "Parent"), Expected("en", "", parent, "Parent", child, "")));
		Run(prefix + "numeric parent conversion", () => Verify(key, field,
			Locales("en", "English", child, "42", parent, 42), Expected("en", "English", parent, "42")));
		Run(prefix + "programmatic value", () => Verify(key, field,
			Locales("en", "~GetSpellInfo(5)", child, "~GetSpellInfo(5)", parent, "Parent"), Expected("en", "~GetSpellInfo(5)", parent, "Parent", child, "~GetSpellInfo(5)")));
		Run(prefix + "color processed before comparison", () =>
		{
			var locales = Locales("en", "English", child, "English", parent, "Parent", "color", "ff00ff00");
			Verify(key, field, locales, Expected("en", "|cff00ff00English|r", parent, "|cff00ff00Parent|r", child, "|cff00ff00English|r"));
			Check(!locales.ContainsKey("color"), "color was not processed");
		});
		Run(prefix + "missing English", () => Verify(key, field,
			Locales(child, "Child", parent, "Parent"), Expected()));
	}

	private static string ExportDebug(Dictionary<string, object> locales, string caseName)
	{
		framework.GetField("DebugMode", BindingFlags.Public | BindingFlags.Static).SetValue(null, true);
		var objects = (IDictionary<long, IDictionary<string, object>>)framework.GetProperty("ObjectDB", BindingFlags.NonPublic | BindingFlags.Static).GetValue(null, null);
		objects.Clear();
		objects.Add(101, new Dictionary<string, object> { { "text", locales } });
		string caseRoot = Path.Combine(root, caseName);
		Directory.CreateDirectory(caseRoot);
		framework.GetMethod("ExportDebugOutputDBs", BindingFlags.NonPublic | BindingFlags.Static).Invoke(null, new object[] { caseRoot });
		string path = Path.Combine(caseRoot, ".contrib", "Debugging", "ObjectDB.lua");
		string expected = string.Join(luaNewLine, File.ReadAllLines(path)) + luaNewLine;
		Check(File.ReadAllBytes(path).SequenceEqual(Encoding.UTF8.GetBytes(expected)), "Unexpected debug Lua encoding or line endings");
		return expected;
	}

	private static void DebugCases()
	{
		Run("debug JSON skips cyclic child and parent links", () =>
		{
			var parent = new Dictionary<object, object>();
			var child = new Dictionary<object, object> { { "__parent", parent } };
			parent.Add("g", new[] { child });
			parent.Add(42L, new[] { child });

			var toJson = framework.GetMethod("ToJSON");
			var toObject = framework.GetMethod("ToObject");
			var json = (string)toJson.Invoke(null, new object[] { parent });
			var result = (Dictionary<string, object>)toObject.Invoke(null, new object[] { json });
			var children = (List<object>)result["42"];
			Check((string)result["g"] == "<ignored>", "child link was not masked");
			Check((string)((Dictionary<string, object>)children[0])["__parent"] == "<ignored>", "nested parent link was not masked");
		});
		Run("Parser JSON reads trailing commas and numeric values", () =>
		{
			const string json = "{\"values\":[9223372036854775807,2.5,1e3,9223372036854777344,],\"timestamp\":\"2026-11-28T12:34:56Z\",}";
			var result = (Dictionary<string, object>)framework.GetMethod("ToObject").Invoke(null, new object[] { json });
			var values = (List<object>)result["values"];
			Check((long)values[0] == long.MaxValue, "integer did not keep its full precision");
			Check(values[1] is double && (double)values[1] == 2.5, "decimal was read incorrectly");
			if (framework.Assembly.GetType("ATT.MiniJsonBackend") != null)
				Check(values[2] is long && (long)values[2] == 0, "legacy MiniJSON exponent handling changed");
			else
			{
				Check(values[2] is double && (double)values[2] == 1000, "exponent was read incorrectly");
				Check(values[3] is double && (double)values[3] == 9223372036854777856d, "overflowing integer was not rounded to a Double");
			}
			Check(result["timestamp"] is string && (string)result["timestamp"] == "2026-11-28T12:34:56Z", "date-like string was converted");
		});
		Run("debug es=mx does not remove distinct tw", () =>
		{
			string text = ExportDebug(Locales("en", "English", "tw", "English", "cn", "Chinese", "es", "Spanish", "mx", "Spanish"), "tw");
			Check(text.Contains("tw = \"English\","), "tw override missing");
			Check(text.Contains("cn = \"Chinese\","), "cn missing");
			Check(text.Contains("es = \"Spanish\","), "es missing");
			Check(!text.Contains("mx = "), "duplicate mx emitted");
		});
		Run("debug mx equals English but differs from es", () =>
		{
			string text = ExportDebug(Locales("en", "English", "mx", "English", "es", "Spanish"), "mx");
			Check(text.Contains("mx = \"English\","), "mx override missing");
		});
		Run("debug English placeholder remains omitted", () =>
		{
			string text = ExportDebug(Locales("en", "English", "tw", "[English]", "cn", "Chinese"), "placeholder");
			Check(!text.Contains("tw = "), "English placeholder emitted");
		});
		Run("debug empty explicit child", () =>
		{
			string text = ExportDebug(Locales("en", "", "tw", "", "cn", "Chinese"), "empty");
			Check(text.Contains("tw = \"\","), "empty tw override missing");
		});
	}

	private static void LuaNewLineCases()
	{
		const BindingFlags flags = BindingFlags.NonPublic | BindingFlags.Static;
		var validate = (Func<string, string>)Delegate.CreateDelegate(
			typeof(Func<string, string>), luaFile.GetMethod("ValidateLuaNewLine", flags));

		Run("Lua output accepts LF and CRLF", () =>
		{
			Check(validate("\n") == "\n", "LF changed");
			Check(validate("\r\n") == "\r\n", "CRLF changed");
		});

		Run("Lua output rejects invalid line endings", () =>
		{
			foreach (string value in new[] { null, "", "\r", "\n\r", "\n\n", "\r\n\r\n", "\\n", "LF", " " })
			{
				try { validate(value); }
				catch (ArgumentOutOfRangeException) { continue; }
				throw new InvalidOperationException("Accepted invalid line ending: " + (value ?? "<null>"));
			}
		});

		Run("release Lua uses the configured line ending without a BOM", () =>
		{
			string path = Path.Combine(root, "MixedNewlines.lua");
			Directory.CreateDirectory(root);
			string source = "local a = 1\r\nlocal b = 2\nlocal c = 3\rreturn a + b + c";
			string expected = string.Join(luaNewLine, "local a = 1", "local b = 2", "local c = 3", "return a + b + c") + luaNewLine;
			framework.GetMethod("WriteReleaseLuaIfDifferent", flags).Invoke(null, new object[] { path, source });
			Check(File.ReadAllBytes(path).SequenceEqual(Encoding.UTF8.GetBytes(expected)), "Unexpected release Lua bytes");
		});

		Run("harvested ObjectDB uses the Lua file format", () =>
		{
			var export = framework.Assembly.GetType("ATT.ObjectHarvester", true).GetMethod("ExportObjectsToFilePath");
			var db = new Dictionary<long, IDictionary<string, object>>();
			string path = Path.Combine(root, "Dynamic", "objects.lua");
			export.Invoke(null, new object[] { db, path, null });
			Check(!File.Exists(path), "Empty ObjectDB created a file");

			db.Add(42, new Dictionary<string, object> { { "readable", "Icecrown  " } });
			export.Invoke(null, new object[] { db, path, "-- first\r\n-- second" });
			string expected = string.Join(luaNewLine, new[] {
				"-- first", "-- second", "local ObjectDB = ObjectDB; for objectID,objectData in pairs({",
				"\t[42] = {", "\t\treadable = \"Icecrown  \",", "\t},", "})", "do ObjectDB[objectID] = objectData; end", ""
			});
			Check(File.ReadAllBytes(path).SequenceEqual(Encoding.UTF8.GetBytes(expected)), "Unexpected ObjectDB bytes");
		});

		Run("generated Lua replaces a stale BOM and keeps a byte-identical file", () =>
		{
			Directory.CreateDirectory(root);
			string path = Path.Combine(root, "headerIDs.lua");
			string source = "\uFEFFHeaderAssignments = {\r\n\t[\"名\uFEFF字  \"] = -1,\r}\n\nNextHeaderID = -2";
			string expected = string.Join(luaNewLine, new[] {
				"HeaderAssignments = {", "\t[\"名\uFEFF字  \"] = -1,", "}", "", "NextHeaderID = -2", ""
			});
			File.WriteAllText(path, expected, new UTF8Encoding(true));
			var write = luaFile.GetMethod("WriteIfDifferent", flags);
			write.Invoke(null, new object[] { path, source, false });
			Check(File.ReadAllBytes(path).SequenceEqual(Encoding.UTF8.GetBytes(expected)), "Unexpected ID file bytes");

			// Use an old timestamp so even a fast rewrite is detectable on coarse filesystems.
			File.SetLastWriteTimeUtc(path, new DateTime(2001, 1, 1, 0, 0, 0, DateTimeKind.Utc));
			DateTime stamp = File.GetLastWriteTimeUtc(path);
			write.Invoke(null, new object[] { path, expected, false });
			Check(File.GetLastWriteTimeUtc(path) == stamp, "Unchanged Lua was rewritten");
		});
	}

	public static int Main(string[] args)
	{
		try
		{
			Check(args.Length == 2, "Expected Parser path and temporary test root.");
			root = Path.GetFullPath(args[1]);
			framework = Assembly.LoadFrom(Path.GetFullPath(args[0])).GetType("ATT.Framework", true);
			luaFile = framework.Assembly.GetType("ATT.LuaFile", true);
			luaNewLine = (string)luaFile.GetField("LuaNewLine", BindingFlags.NonPublic | BindingFlags.Static).GetValue(null);
			foreach (string field in new[] { "text", "description", "lore" })
			{
				Matrix("synthetic-key", field, "cn", "tw");
				Matrix("synthetic-key", field, "es", "mx");
				Matrix(123L, field, "cn", "tw");
				Matrix(123L, field, "es", "mx");
			}
			LuaNewLineCases();
			DebugCases();
			Console.WriteLine("Checks: " + checks + "; failures: " + failures);
			return failures == 0 ? 0 : 1;
		}
		catch (Exception e) { Console.Error.WriteLine(e); return 2; }
	}
}
