using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
using ATT;
using Fields = System.Collections.Generic.Dictionary<string, object>;

// The Windows C# 5 host supplies the dictionaries produced by Lua table parsing.
// Run the real config overlay, ObjectDB merge, release export and debug export in
// a disposable .contrib tree with no network lookups or installed game data.
internal static class ObjectDBTsvIntegrationTests
{
	private const BindingFlags Internal = BindingFlags.NonPublic | BindingFlags.Static;
	private const string Header = "id\ten\tde\tes\tmx\tfr\tit\tko\tpt\tru\tcn\ttw\n";
	private const string Retail = "Retail - ObjectDB.tsv";
	private const string Source = "../.raw/ObjectDB";
	private const string BaseConfig = "{\"IgnoreWowheadRetrieval\":true,\"DataPhase\":\"MID\"," +
		"\"DataPatch\":[12,0,0,1],\"db-relative\":\"Standard/\",\"PreProcessorTags\":[\"RETAIL\"]}";
	private static readonly Encoding Utf8 = new UTF8Encoding(false, true);
	private static readonly Type Parser = typeof(Framework);
	private static readonly PropertyInfo Config = Parser.GetProperty("Config", Internal);
	private static readonly Action<string> Load = (Action<string>)Delegate.CreateDelegate(
		typeof(Action<string>), Parser.GetMethod("InitializeObjectDB", Internal));
	private static readonly Action<Dictionary<long, object>> Merge = (Action<Dictionary<long, object>>)Delegate.CreateDelegate(
		typeof(Action<Dictionary<long, object>>), Parser.GetMethod("MergeObjectDB", Internal));

	/** @brief Read the current index again after each load so stale entries cannot hide a failure. */
	private static IDictionary<long, IDictionary<string, object>> Objects
	{
		get { return (IDictionary<long, IDictionary<string, object>>)Parser.GetProperty("ObjectDB", Internal).GetValue(null, null); }
	}

	/** @brief Inspect raw strings before export applies locale inheritance and programmatic names. */
	private static Fields Text(long id) { return (Fields)Objects[id]["text"]; }

	/** @brief Stop on the first mismatch and report the relevant scenario. */
	private static void Check(bool condition, string message)
	{
		if (!condition) throw new InvalidOperationException(message);
	}

	/** @brief Supply already escaped TSV fields. Empty trailing columns must survive the reader. */
	private static string Row(long id, params string[] names)
	{
		var fields = new string[12];
		fields[0] = id.ToString();
		names.CopyTo(fields, 1);
		return string.Join("\t", fields) + "\n";
	}

	/** @brief Simulate a Retail base and a final config overlay, independent of either file's name. */
	private static void Configure(string changes, bool enabled)
	{
		File.WriteAllText("base.config", BaseConfig, Utf8);
		File.WriteAllText("target.config", changes, Utf8);
		var config = Activator.CreateInstance(Config.PropertyType, new object[] { "base.config" });
		var apply = Config.PropertyType.GetMethod("ApplyFile");
		if (enabled)
		{
			File.WriteAllText("option.config", "{\"UseObjectDBTsv\":true}", Utf8);
			apply.Invoke(config, new object[] { "option.config" });
		}
		apply.Invoke(config, new object[] { "target.config" });
		Config.SetValue(null, config, null);
	}

	/** @brief A load failure must retain the diagnostic and publish neither the good prefix nor a file. */
	private static void Reject<T>(params string[] details) where T : Exception
	{
		var before = Objects;
		try { Load(Source); }
		catch (T ex)
		{
			foreach (string detail in details) Check(ex.Message.Contains(detail), ex.Message);
			Check(ReferenceEquals(before, Objects) && !Objects.ContainsKey(91), "Partial ObjectDB after error");
			Check(!Directory.Exists("../../db") && !Directory.Exists("../Debugging"), "Output before validation");
			return;
		}
		throw new InvalidOperationException("Accepted invalid input: " + string.Join(", ", details));
	}

	/** @brief A missing or disabled option does not even resolve the directory. Scalar Lua text still works. */
	private static void CheckDisabled()
	{
		Configure("{}", false);
		Load(null);
		Merge(new Dictionary<long, object> { { 81, new Fields { { "text", new Fields { { "de", "Tor" } } } } } });
		Merge(new Dictionary<long, object> { { 81, new Fields { { "text", "Lua only" } } } });
		Check((string)Text(81)["en"] == "Lua only" && (string)Text(81)["de"] == "Tor", "Disabled scalar text");
		Configure("{\"UseObjectDBTsv\":false,\"db-relative\":\".beta/\"}", true);
		Load("missing");
		Check(Objects.Count == 0, "Explicit false did not start a fresh database");
	}

	/** @brief The same ID in each edition must have only that edition's fields. */
	private static void CheckTargets()
	{
		Directory.CreateDirectory(Source);
		foreach (var flavor in new[] { "Retail", "Classic", "Burning Crusade", "Wrath", "Cataclysm", "Mists", "Forever" })
			File.WriteAllText(Path.Combine(Source, flavor + " - ObjectDB.tsv"),
				Header + Row(81, flavor, flavor == "Retail" ? "Retail only" : ""), Utf8);

		Configure("{}", true);
		Load(Source);
		Check((string)Text(81)["en"] == "Retail" && Text(81).ContainsKey("de"), "Live Retail");
		foreach (var target in new[] {
			new[] { "Vanilla", "CLASSIC", "CLASSIC CLASSICERA", "Classic" },
			new[] { "VanillaSOD", "SEASON_OF_DISCOVERY", "CLASSIC SEASON_OF_DISCOVERY", "Classic" },
			new[] { "TBC", "TBC", "TBC", "Burning Crusade" },
			new[] { "Wrath", "WRATH", "WRATH", "Wrath" },
			new[] { "Cata", "CATA", "CATA", "Cataclysm" },
			new[] { "Mists", "MOP", "MOP", "Mists" },
			new[] { "Camelot", "FOREVER", "FOREVER CAMELOT CLASSIC", "Forever" }
		})
		{
			Configure(Framework.ToJSON(new Fields {
				{ "db-relative", target[0] + "/" }, { "DataPhase", target[1] },
				{ "PreProcessorTags", ("ANYCLASSIC " + target[2]).Split(' ') }
			}), true);
			Load(Source);
			Check(Objects.Count == 1 && Text(81).Count == 1 && (string)Text(81)["en"] == target[3], target[0]);
		}

		// Beta and Talebound only override the output folder. Unknown and
		// contradictory targets must also fail before any edition is opened.
		foreach (string folder in new[] { ".beta/", "WoWHack/", ".ptr/", ".ptr2/", "Unknown/" })
		{
			Configure("{\"db-relative\":\"" + folder + "\"}", true);
			Reject<InvalidDataException>("UseObjectDBTsv", folder.TrimEnd('/'));
		}
		foreach (string tag in new[] { "PTR", "PTR2", "BETA", "TALEBOUND", "WRATH", "MOP", "WOD", "ANYCLASSIC" })
		{
			Configure("{\"PreProcessorTags\":[\"RETAIL\",\"" + tag + "\"]}", true);
			Reject<InvalidDataException>(tag);
		}
		Configure("{\"PreProcessorTags\":[\"WOD\",\"IGNORE_ERRORS\"]}", true);
		Reject<InvalidDataException>("WOD");
	}

	/** @brief A missing file or a corrupt last row is fatal. Other editions are never fallback files. */
	private static void CheckErrors()
	{
		Configure("{}", true);
		string path = Path.GetFullPath(Path.Combine(Source, Retail));
		File.Delete(path);
		Reject<FileNotFoundException>(Retail);
		File.WriteAllText(path, Header + Row(91, "Valid first row") + Row(92, "English", @"bad\q"), Utf8);
		Reject<InvalidDataException>(path, "line 3", "object ID 92", "locale de", @"\q");
	}

	/** @brief Retain raw TSV values, overlay only supplied Lua fields and keep explicit empty strings. */
	private static void CheckMerge()
	{
		File.WriteAllText(Path.Combine(Source, Retail), Header +
			Row(101, "Gate", "Tor", "Puerta", "Puerta", "", "", "", "", "", "门", "門") +
			Row(102, "Chest", "Truhe", "Caja", "Chest", "", "", "", "", "", "箱") +
			Row(103, "  空白  ", "   ") + Row(104) + Row(105, "", "No English") +
			Row(106, "Base", "Deutsch") + Row(107, "Referenced") + Row(108, "Unreferenced") +
			Row(109, "_.WOWAPI.GetSpellName(7)", "Static") + Row(110, "Static", "Static") +
			Row(111, "~literal", "C_Literal", "GetItemName(2)", "_.literal") +
			Row(112, "\"a\"\"b]]\\\\t\\t\\n\\r\"", "Ü\\\\path") + Row(113, "C_Test()", "Test") +
			Row(114, "GetItemInfo(4)", "Info") + Row(115, "_.test", "Translated") +
			Row(116, "From TSV", "From TSV de") + Row(117, "~group", "_.group") +
			Row(118, "Gate", "Ursprung") + Row(119, "-- TODO") +
			Row(121, "~literal", "GetItemInfo(9)") + Row(long.MaxValue, "Large"), Utf8);
		Load(Source);
		Check(Objects[101].Count == 1 && (string)Text(101)["tw"] == "門", "TSV invented metadata");
		Check((string)Text(101)["es"] == (string)Text(101)["mx"], "Early mx fallback");
		Check(!Text(102).ContainsKey("tw") && !Text(103).ContainsKey("fr"), "Inferred locale");
		Check((string)Text(103)["en"] == "  空白  " && (string)Text(103)["de"] == "   ", "Whitespace");
		Check(!Objects.ContainsKey(104) && !Text(105).ContainsKey("en"), "Empty row or invented English");
		Check((string)Text(long.MaxValue)["en"] == "Large", "Int64 ID");
		Check((string)Text(112)["en"] == "a\"b]]\\t\t\n\r", "Escapes decoded twice");

		// These are the final GlobalDBs.ObjectDB fields. Dynamic and conditional
		// assignments have already taken effect in Lua before this method runs.
		Merge(new Dictionary<long, object> {
			{ 101, new Fields { { "text", new Fields { { "tw", "閘門" } } } } },
			{ 102, new Fields { { "text", new Fields { { "tw", "箱" }, { "de", "" } } } } },
			{ 103, new Fields { { "icon", 123L }, { "model", 456L }, { "readable", "Label" }, { "ignorewowhead", true } } },
			{ 106, new Fields { { "text", "Scalar" } } },
			{ 109, new Fields { { "text", new Fields { { "en", "_.WOWAPI.GetSpellName(7)" } } } } },
			{ 110, new Fields { { "text", "~GetItemInfo(8)" } } },
			{ 116, new Fields { { "dynamic", true }, { "text", new Fields { { "tw", "Dynamic" } } } } },
			{ 117, new Fields { { "readable", "Group" }, { "consolidate", true } } },
			{ 118, new Fields { { "text", new Fields { { "de", "Conditional" } } } } },
			{ 120, new Fields { { "text", "Only Lua" } } },
			// The colorizer also recognizes the verbatim marker. TSV input must stay literal there.
			{ 121, new Fields { { "text", new Fields { { "color", "ff112233" } } } } }
		});
		Check((string)Text(101)["tw"] == "閘門" && (string)Text(101)["en"] == "Gate" &&
			(string)Text(101)["de"] == "Tor", "Single-locale correction");
		Check((string)Text(102)["de"] == "" && (string)Text(102)["tw"] == "箱", "Missing versus explicit empty");
		Check((string)Text(103)["en"] == "  空白  " && (string)Objects[103]["readable"] == "Label" &&
			(bool)Objects[103]["ignorewowhead"], "Metadata-only overlay");
		Check((string)Text(106)["en"] == "Scalar" && (string)Text(106)["de"] == "Deutsch", "Scalar overlay");
		Check((string)Text(120)["en"] == "Only Lua" && (string)Text(107)["en"] == "Referenced", "Single sources");
	}

	/** @brief Inspect actual release and debug files, including consolidated names and the Dynamic boundary. */
	private static void CheckExport(string root)
	{
		Framework.SUPPORTED_LOCALES = Header.TrimEnd().Split('\t').Skip(1).ToArray();
		Framework.Automated = true;
		Framework.DebugMode = true;
		Framework.ApplyConfigSettings();
		foreach (long id in Objects.Keys)
			if (id != 108 && id != long.MaxValue) Framework.OBJECTS_WITH_REFERENCES[id] = true;
		string db = Path.Combine(root, "db", "Standard");
		Framework.Export(root, "Standard/", Directory.CreateDirectory(db));
		string en = File.ReadAllText(Path.Combine(db, "NameDB.lua"));
		string de = File.ReadAllText(Path.Combine(db, "Locales", "deDE.lua"));
		string mx = File.ReadAllText(Path.Combine(db, "Locales", "esMX.lua"));
		string tw = File.ReadAllText(Path.Combine(db, "Locales", "zhTW.lua"));
		Check(en.Contains("[107] = \"Referenced\"") && !en.Contains("[108]") && !en.Contains("Large"), "Reference filter");
		Check(en.Contains("[103] = 123,") && en.Contains("[103] = 456,"), "Icon and model");
		Check(en.Contains("[106] = \"Scalar\"") && de.Contains("[106] = \"Deutsch\""), "Scalar translations");
		Check(en.Contains("[120] = \"Only Lua\"") && !de.Contains("[105]"), "Lua-only or missing English");
		Check(de.Contains("[102] = \"\"") && de.Contains("[118] = \"Conditional\""), "Explicit Lua overrides");
		Check(!mx.Contains("[101]") && mx.Contains("[102] = \"Chest\""), "mx fallback");
		Check(tw.Contains("[101] = \"閘門\"") && !tw.Contains("[102]"), "tw fallback");
		Check(en.Contains("[109] = _.WOWAPI.GetSpellName(7),") && en.Contains("[110] = GetItemInfo(8),")
			&& !de.Contains("[109]") && !de.Contains("[110]"), "Programmatic English");
		Check(en.Contains("[111] = \"~literal\"") && de.Contains("[111] = \"C_Literal\"") &&
			mx.Contains("[111] = \"_.literal\""), "Literal prefix");
		Check(en.Contains("[112] = \"a\\\"b]]\\\\t\\t\\n\\r\"") && de.Contains("[112] = \"Ü\\\\path\""), "Literal escaping");
		Check(en.Contains("[113] = \"C_Test()\"") && en.Contains("[114] = \"GetItemInfo(4)\"") &&
			en.Contains("[115] = \"_.test\"") && de.Contains("[115] = \"Translated\""), "API-like TSV names");
		Check(en.Contains("ObjectNames[objectID] = \"~group\"") && de.Contains("ObjectNames[objectID] = \"_.group\""), "Consolidated literals");
		Check(en.Contains("[119] = \"-- TODO\""), "Literal placeholder");
		Check(en.Contains("[121] = \"|cff112233\"..\"~literal\"..\"|r\"") &&
			de.Contains("[121] = \"|cff112233\"..\"GetItemInfo(9)\"..\"|r\""), "Colorized literals");
		string debug = Path.Combine(root, ".contrib", "Debugging");
		string objects = File.ReadAllText(Path.Combine(debug, "ObjectDB.lua"));
		string dynamicObjects = File.ReadAllText(Path.Combine(debug, "ObjectDB (Dynamic).lua"));
		Check(!objects.Contains("[107]") && !objects.Contains("[108]") && objects.Contains("閘門"), "Debug source fields");
		Check(!dynamicObjects.Contains("From TSV") && dynamicObjects.Contains("tw = \"Dynamic\""), "Dynamic corrections");
		Check(!Directory.Exists("../.db/shared/objects/Dynamic"), "TSV produced a Dynamic file");
	}

	/** @brief Use the launcher's disposable root so the optional Lua 5.1 checks can open the generated files. */
	public static int Main(string[] args)
	{
		try
		{
			Check(args.Length == 1, "Expected an unused fixture path");
			string root = Path.GetFullPath(args[0]);
			Check(!Directory.Exists(root), "Refusing to export over an existing directory");
			Directory.SetCurrentDirectory(Directory.CreateDirectory(Path.Combine(root, ".contrib", ".tools")).FullName);
			CheckDisabled();
			CheckTargets();
			CheckErrors();
			CheckMerge();
			CheckExport(root);
			Console.WriteLine("ObjectDB TSV integration tests passed.");
			return 0;
		}
		catch (Exception ex) { Console.Error.WriteLine(ex); return 1; }
	}
}
