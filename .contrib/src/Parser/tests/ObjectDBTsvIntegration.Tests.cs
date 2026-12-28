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
		// ParseAsObject represents an empty Lua table as an empty List, even without TSV input.
		Merge(new Dictionary<long, object> {
			{ 81, new Fields { { "text", new List<object>() } } },
			{ 82, new Fields { { "model", 761L }, { "text", new List<object>() } } }
		});
		Check((string)Text(81)["en"] == "Lua only" && !Objects[82].ContainsKey("text"), "Disabled empty table");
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
		// A new Retail expansion can keep its inherited folder and tags. A Classic
		// phase or a mismatched patch must fail before opening even a valid file.
		Configure("{\"DataPhase\":\"TLT\",\"DataPatch\":[13,0,0,1]}", true);
		Load(Source);
		Check((string)Text(81)["en"] == "Retail", "Next Retail expansion");
		foreach (var target in new[] {
			new[] { "FOREVER", "1,60,1,71346" }, new[] { "TBC", "2,5,6,71321" },
			new[] { "CLASSIC", "1,15,9,1" }, new[] { "SEASON_OF_DISCOVERY", "1,15,9,1" },
			new[] { "WRATH", "3,4,5,1" }, new[] { "CATA", "4,4,5,1" }, new[] { "MOP", "5,5,4,1" },
			new[] { "WOD", "6,3,0,1" }, new[] { "TWW", "11,3,0,1" }
		})
		{
			Configure("{\"DataPhase\":\"" + target[0] + "\",\"DataPatch\":[" + target[1] + "]}", true);
			Reject<InvalidDataException>("UseObjectDBTsv", "Standard", target[0], target[1], "RETAIL");
		}
		Configure("{\"DataPhase\":\"FOREVER\"}", true);
		Reject<InvalidDataException>("FOREVER", "12,0,0,1");
		Configure("{\"DataPatch\":[2,5,6,71321]}", true);
		Reject<InvalidDataException>("MID", "DataPatch", "2,5,6,71321");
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

	/** @brief Bad Lua text must identify the object and field instead of leaking a CLR type into NameDB. */
	private static void RejectText(object value)
	{
		try { Merge(new Dictionary<long, object> { { 125, new Fields { { "text", value } } } }); }
		catch (InvalidDataException ex)
		{
			Check(ex.Message.Contains("125") && ex.Message.Contains("text"), ex.Message);
			return;
		}
		throw new InvalidOperationException("Accepted malformed ObjectDB text");
	}

	/** @brief Give several IDs the same English group while their translations vary independently. */
	private static Fields Group(string label)
	{
		return new Fields { { "readable", label }, { "consolidate", true }, { "text", "Group" } };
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
			Row(121, "~literal", "GetItemInfo(9)") +
			Row(122, "Pebble", "", "", "Piedra", "", "", "", "", "", "", "石頭") +
			Row(123, "Seal", "", "", "Sello", "", "", "", "", "", "", "封印") +
			Row(124, "Chest", "", "", "", "", "", "상자", "", "", "箱", "箱子") +
			Row(125, "Open", "Offen") + Row(126, "Open", "Offen") + Row(127, "Open", "Offen") +
			Row(128, "Group", "Eins") + Row(130, "Group", "Eins", "Igual") +
			Row(131, "Group", "Zwei", "Igual") + Row(133, "Group", "Zwei") +
			Row(134, "Base", "", "", "", "", "", "", "", "", "", "~GetItemInfo(8)") +
			Row(135, "Base", "", "", "", "", "", "", "", "", "~GetItemInfo(8)") +
			Row(136, "Base", "", "", "GetItemInfo(8)") + Row(137, "Base", "", "GetItemInfo(8)") +
			Row(138, "School", "Schwarm", "", "Banco") +
			Row(139, "Gate", "Tor", "", "Puerta", "", "", "", "", "", "", "大門") +
			Row(140, "GetItemInfo(8)") + Row(141, "First", "Beide") + Row(142, "Second", "Beide") +
			Row(143, "Gate", "Tor", "", "", "", "", "", "", "", "", "大門") +
			Row(144, "Gate", "Tor") + Row(145, "Gate", "Tor") +
			Row(146, "Group", "", "", "", "", "", "", "", "", "门", "門") +
			Row(147, "Group", "", "", "", "", "", "", "", "", "门", "门") +
			Row(148, "Base", "", "", "", "", "", "", "", "", "", "一樣") +
			Row(long.MaxValue, "Large"), Utf8);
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
		CheckReviewCases();
	}

	/** @brief Reproduce the Lua table shapes and per-ID overlays that need special care at export. */
	private static void CheckReviewCases()
	{
		Merge(new Dictionary<long, object> {
			// Missing children inherit the annotated Lua parent. A supplied child still wins.
			{ 122, new Fields { { "text", new Fields { { "en", "Step 3: Pebble" },
				{ "cn", "|cFFFFFFFF第3步:|r 石子 III" }, { "es", "|cFFFFFFFFStep 3:|r Piedra III" } } } } },
			{ 123, new Fields { { "text", new Fields { { "en", "Seal #2" },
				{ "cn", "封印 #2" }, { "es", "Sello #2" }, { "mx", "Sello propio #2" } } } } },
			{ 124, new Fields { { "text", "|cff1EFF00Chest" } } },
			// Empty tables have no locales. Both ways of supplying an empty string clear English.
			{ 125, new Fields { { "model", 761L }, { "text", new List<object>() } } },
			{ 126, new Fields { { "text", "" } } },
			{ 127, new Fields { { "text", new Fields { { "en", "" } } } } },
			// Only first, both different, only last. The middle pair shares Spanish.
			{ 128, Group("Bundle") }, { 129, Group("Bundle") },
			{ 130, Group("Pair") }, { 131, Group("Pair") },
			{ 132, Group("Reverse") }, { 133, Group("Reverse") },
			// Equal bytes from opposite sources can be an expression or a literal.
			{ 134, new Fields { { "text", new Fields { { "cn", "~GetItemInfo(8)" } } } } },
			{ 135, new Fields { { "text", new Fields { { "tw", "~GetItemInfo(8)" } } } } },
			{ 136, new Fields { { "text", new Fields { { "es", "GetItemInfo(8)" } } } } },
			{ 137, new Fields { { "text", new Fields { { "mx", "GetItemInfo(8)" } } } } },
			// Preserve manually qualified school names. Ordinary parents still accept translations.
			{ 138, new Fields { { "ignorewowhead", true }, { "text", new Fields {
				{ "en", "Sparse School" }, { "es", "Banco escaso" } } } } },
			{ 139, new Fields { { "text", new Fields { { "en", "Gate" }, { "cn", "门" }, { "es", "Portal" } } } } },
			{ 140, new Fields { { "text", new Fields { { "de", "GetItemInfo(8)" } } } } },
			// A common German translation need not imply a common English name.
			{ 141, new Fields { { "readable", "Token" }, { "consolidate", true } } },
			{ 142, new Fields { { "readable", "Token" }, { "consolidate", true } } },
			// Explicit exclusion also works for unmarked labels. The network flag
			// alone and a plain English correction both allow normal TSV fills.
			{ 143, new Fields { { "text", new Fields { { "en", "Gate" }, { "cn", "入口" } } }, { "ignoretsv", true } } },
			{ 144, new Fields { { "ignorewowhead", true }, { "text", "Gate" } } },
			{ 145, new Fields { { "text", "Old Gate" } } },
			// One member inherits the shared parent, the other needs an explicit child.
			{ 146, Group("Portal") }, { 147, Group("Portal") },
			{ 148, new Fields { { "text", new Fields { { "cn", "一樣" } } } } }
		});
		Check((string)Text(125)["en"] == "Open" && (string)Text(125)["de"] == "Offen" &&
			(long)Objects[125]["model"] == 761L, "Empty table and metadata");
		Check((string)Text(126)["en"] == "" && (string)Text(127)["en"] == "", "Empty English strings");
		Check(!Text(143).ContainsKey("tw") && !Text(143).ContainsKey("de") &&
			(string)Text(144)["de"] == "Tor" && (string)Text(145)["de"] == "Tor", "Opt-out boundary");
		RejectText(123L);
		RejectText(new List<object> { "unexpected" });
		RejectText(new Fields { { "de", new List<object>() } });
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
		string es = File.ReadAllText(Path.Combine(db, "Locales", "esES.lua"));
		string mx = File.ReadAllText(Path.Combine(db, "Locales", "esMX.lua"));
		string cn = File.ReadAllText(Path.Combine(db, "Locales", "zhCN.lua"));
		string tw = File.ReadAllText(Path.Combine(db, "Locales", "zhTW.lua"));
		string ko = File.ReadAllText(Path.Combine(db, "Locales", "koKR.lua"));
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
		// Assert on the actual chunks even on CI hosts without a Lua 5.1 interpreter.
		Check(!tw.Contains("[122]") && !mx.Contains("[122]") && !tw.Contains("[123]") &&
			mx.Contains("[123] = \"Sello propio #2\""), "Inherited step, number and explicit child");
		Check(!cn.Contains("[124]") && !tw.Contains("[124]") && !ko.Contains("[124]") &&
			en.Contains("[124] = \"|cff1EFF00Chest\""), "Color inherited through English");
		Check(!de.Contains("[138]") && !mx.Contains("[138]") && de.Contains("[139] = \"Tor\"") &&
			tw.Contains("[139] = \"大門\"") && mx.Contains("[139] = \"Puerta\""), "Qualified and ordinary names");
		Check(!de.Contains("[143]") && !tw.Contains("[143]") && de.Contains("[144] = \"Tor\"") &&
			de.Contains("[145] = \"Tor\""), "Explicit opt-out and unaffected translations");
		Check(en.Contains("[125] = \"Open\"") && en.Contains("[126] = \"\"") && en.Contains("[127] = \"\"") &&
			de.Contains("[125] = \"Offen\"") && de.Contains("[126] = \"Offen\"") && de.Contains("[127] = \"Offen\""),
			"Empty table versus empty names");
		Check(tw.Contains("[134] = \"~GetItemInfo(8)\"") && tw.Contains("[135] = GetItemInfo(8),") &&
			mx.Contains("[136] = \"GetItemInfo(8)\"") && mx.Contains("[137] = GetItemInfo(8),") &&
			de.Contains("[140] = GetItemInfo(8),"), "Expression and literal with identical spelling");
		Check(de.Contains("[128] = \"Eins\"") && !de.Contains("[129]") && de.Contains("[130] = \"Eins\"") &&
			de.Contains("[131] = \"Zwei\"") && !de.Contains("[132]") && de.Contains("[133] = \"Zwei\"") &&
			es.Contains("ipairs(PAIRS) do ObjectNames[objectID] = \"Igual\""), "Per-locale group names");
		Check(en.Contains("[141] = \"First\"") && en.Contains("[142] = \"Second\"") &&
			!en.Contains("ipairs(TOKENS)") && de.Contains("ipairs(TOKENS) do ObjectNames[objectID] = \"Beide\""),
			"Distinct English names and shared German translation");
		Check(cn.Contains("ipairs(PORTALS) do ObjectNames[objectID] = \"门\"") &&
			tw.Contains("[146] = \"門\"") && !tw.Contains("[147]") && !tw.Contains("[148]"),
			"Shared parent, distinct child and ordinary duplicate across sources");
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
