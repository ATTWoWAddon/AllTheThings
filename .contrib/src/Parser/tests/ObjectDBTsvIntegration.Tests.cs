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
		// Production derives the effective version and preprocessor flags before selection.
		Framework.ApplyConfigSettings();
	}

	/** @brief Check a failed load against the fixture's normal TSV directory. */
	private static void Reject<T>(params string[] details) where T : Exception
	{
		RejectFrom<T>(Source, details);
	}

	/** @brief A load failure must retain the diagnostic and publish neither the good prefix nor a file. */
	private static void RejectFrom<T>(string directory, params string[] details) where T : Exception
	{
		var before = Objects;
		try { Load(directory); }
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
		// An empty locale map contributes no new names, even without TSV input.
		Merge(new Dictionary<long, object> {
			{ 81, new Fields { { "text", new Fields() } } },
			{ 82, new Fields { { "model", 761L }, { "text", new Fields() } } }
		});
		Check((string)Text(81)["en"] == "Lua only" && !Objects[82].ContainsKey("text"), "Disabled empty table");
		Configure("{\"UseObjectDBTsv\":false,\"db-relative\":\".beta/\"}", true);
		Load("missing");
		Check(Objects.Count == 0, "Explicit false did not start a fresh database");
	}

	/** @brief Check inherited versions, valid patch formats and edition flags for each Classic overlay. */
	private static void CheckClassicTarget(string folder, string phase, string flags, string flavor, int[] patch)
	{
		string[] tags = ("ANYCLASSIC " + flags).Split(' ');
		var target = new Fields {
			{ "db-relative", folder + "/" }, { "DataPhase", phase }, { "PreProcessorTags", tags }
		};
		// Removing DataPatch silently inherits Retail from the base file.
		Configure(Framework.ToJSON(target), true);
		Reject<InvalidDataException>("UseObjectDBTsv", folder, phase, "12,0,0,1");
		target["DataPatch"] = new[] { 120107 };
		Configure(Framework.ToJSON(target), true);
		Reject<InvalidDataException>(folder, phase, "120107");

		// Both version formats must select the same single edition for this ID.
		int shortPatch = patch[0] * 10000 + patch[1] * 100 + patch[2];
		foreach (var version in new[] { patch, new[] { shortPatch } })
		{
			target["DataPatch"] = version;
			Configure(Framework.ToJSON(target), true);
			Load(Source);
			Check(Framework.CURRENT_SHORT_RELEASE_VERSION == shortPatch && Objects.Count == 1 &&
				Text(81).Count == 1 && (string)Text(81)["en"] == flavor, folder);
		}

		// An auxiliary flag (even CLASSIC on a special build) cannot replace the primary tag.
		target["PreProcessorTags"] = tags.Where(tag => tag != phase).ToArray();
		Configure(Framework.ToJSON(target), true);
		Reject<InvalidDataException>(folder, phase);

		// Keep the primary tag but omit ANYCLASSIC. Selection must fail before
		// opening the missing file, even when ordinary diagnostics are ignored.
		foreach (string suffix in new[] { "", " IGNORE_ERRORS" })
		{
			target["PreProcessorTags"] = (flags + suffix).Split(' ');
			string overlay = Framework.ToJSON(target);
			Configure(overlay, true);
			RejectFrom<InvalidDataException>("missing", "UseObjectDBTsv", folder, phase, "ANYCLASSIC");
			Configure(overlay, false);
			Load(null);
			Check(Objects.Count == 0, "Disabled TSV must bypass target validation for " + folder);
		}

		// A foreign edition tag still changes Lua preprocessing even if the primary tag is valid.
		foreach (string tag in EditionFlags.Except(tags))
		{
			target["PreProcessorTags"] = tags.Concat(new[] { tag }).ToArray();
			Configure(Framework.ToJSON(target), true);
			Reject<InvalidDataException>(folder, phase, tag);
		}
	}

	// Each auxiliary flag is valid on just one of the supported build targets.
	private static readonly string[] EditionFlags =
		{ "CLASSICERA", "CLASSIC_ANNIVERSARY", "SEASON_OF_MASTERY", "CAMELOT", "MOP_BEFORE_SOO" };

	/** @brief The same ID in each edition must have only that edition's fields. */
	private static void CheckTargets()
	{
		// Contradictions take precedence over a missing file, even with IGNORE_ERRORS.
		Configure("{\"db-relative\":\"Cata/\",\"DataPhase\":\"CATA\",\"DataPatch\":[5,5,4,1]," +
			"\"PreProcessorTags\":[\"ANYCLASSIC\",\"CATA\",\"IGNORE_ERRORS\"]}", true);
		Reject<InvalidDataException>("UseObjectDBTsv", "CATA", "5,5,4,1", "IGNORE_ERRORS");
		Configure("{\"PreProcessorTags\":[\"RETAIL\",\"CLASSICERA\"]}", true);
		Reject<InvalidDataException>("RETAIL", "CLASSICERA");
		Directory.CreateDirectory(Source);
		foreach (var flavor in new[] { "Retail", "Classic", "Burning Crusade", "Wrath", "Cataclysm", "Mists", "Forever" })
			File.WriteAllText(Path.Combine(Source, flavor + " - ObjectDB.tsv"),
				Header + Row(81, flavor, flavor == "Retail" ? "Retail only" : ""), Utf8);

		// Ordinary feature flags do not select another edition.
		Configure("{\"PreProcessorTags\":[\"RETAIL\",\"EXPLORATION\",\"OBJECTIVES\"]}", true);
		Load(Source);
		Check((string)Text(81)["en"] == "Retail" && Text(81).ContainsKey("de"), "Live Retail");
		foreach (string patch in new[] { "12,1,7,1", "120107" })
		{
			Configure("{\"DataPatch\":[" + patch + "]}", true);
			Load(Source);
			Check(Framework.CURRENT_SHORT_RELEASE_VERSION == 120107 && (string)Text(81)["en"] == "Retail", patch);
		}
		Configure("{\"DataPatch\":[50504]}", true);
		Reject<InvalidDataException>("MID", "50504");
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
		CheckClassicTarget("Vanilla", "CLASSIC", "CLASSIC CLASSICERA", "Classic", new[] { 1, 15, 9, 1 });
		CheckClassicTarget("VanillaSOD", "SEASON_OF_DISCOVERY", "CLASSIC SEASON_OF_DISCOVERY SEASON_OF_MASTERY",
			"Classic", new[] { 1, 15, 9, 1 });
		CheckClassicTarget("TBC", "TBC", "TBC CLASSIC_ANNIVERSARY", "Burning Crusade", new[] { 2, 5, 6, 1 });
		CheckClassicTarget("Wrath", "WRATH", "WRATH", "Wrath", new[] { 3, 4, 5, 1 });
		CheckClassicTarget("Cata", "CATA", "CATA", "Cataclysm", new[] { 4, 4, 5, 1 });
		CheckClassicTarget("Mists", "MOP", "MOP MOP_BEFORE_SOO", "Mists", new[] { 5, 5, 4, 1 });
		CheckClassicTarget("Camelot", "FOREVER", "FOREVER CAMELOT CLASSIC", "Forever", new[] { 1, 60, 1, 1 });

		// Beta and Talebound only override the output folder. Unknown and
		// contradictory targets must also fail before any edition is opened.
		foreach (string folder in new[] { ".beta/", "WoWHack/", ".ptr/", ".ptr2/", "Unknown/" })
		{
			Configure("{\"db-relative\":\"" + folder + "\"}", true);
			Reject<InvalidDataException>("UseObjectDBTsv", folder.TrimEnd('/'));
		}
		foreach (string tag in EditionFlags.Concat(new[] { "PTR", "PTR2", "BETA", "TALEBOUND", "WRATH", "MOP", "WOD", "ANYCLASSIC" }))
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

	/** @brief Start each label from the same TSV row so it exercises a single Lua merge. */
	private static void CheckLabel(string english, bool protect, bool manual = false)
	{
		Load(Source);
		Merge(new Dictionary<long, object> {
			{ 161, new Fields { { "text", english }, { "ignorewowhead", manual } } }
		});
		var names = Text(161);
		Check((string)names["en"] == english, "Lost Lua label " + english);
		Check(protect ? !names.ContainsKey("de") : (string)names["de"] == "Tor",
			"Unexpected TSV translation for " + english);
	}

	/** @brief Punctuation can delimit a marked name. It cannot mark a plain correction by itself. */
	private static void CheckLabelBoundaries()
	{
		File.WriteAllText(Path.Combine(Source, Retail), Header + Row(161, "Gate", "Tor"), Utf8);
		foreach (string label in new[] { "Gate: #2", "[Gate] #2", "Step 3: [Gate]", "Step 3:Gate.",
			"Step 3:Gate!", "Step 3:（Gate）", "Gate (#2)", "Gate #2, Enchanted" })
			CheckLabel(label, true);
		foreach (string label in new[] { "Gate: Sparse", "Gate, Sparse", "Gate (Sparse)" })
			CheckLabel(label, true, true);
		foreach (string label in new[] { "Gate: Phase 2", "Step 3:Gateway", "OuterGate #2",
			"Step 3:Gatekeeper", "Gatehouse: #2", "Gate_2 #3", "Gate門 #2" })
			CheckLabel(label, false);
		CheckLabel("OuterGate", false, true);

		// Strip color starts and resets at either edge or inside the name.
		// Neither a longer word nor a change of case in the name is a match.
		foreach (string label in new[] { "|Cff1EFF00Gate", "|Cff1EFF00Gate|r", "|cff1EFF00Gate|R",
			"Ga|Cff1EFF00te|R", "|Cff1EFF00Ga|Rte", "Gate|R" })
			CheckLabel(label, true);
		CheckLabel("|Cff1EFF00Gateway|R", false);
		CheckLabel("|Cff1EFF00gate|R", false);
	}

	/** @brief Retain raw TSV values, overlay only supplied Lua fields and keep explicit empty strings. */
	private static void CheckMerge()
	{
		// The CLI submits 1 and the ID above Int32.MaxValue in separate Lua
		// batches. Each has a TSV fallback that could mask a dropped record.
		File.WriteAllText(Path.Combine(Source, Retail), Header +
			Row(1, "TSV one", "Eins") +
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
			// Identical decoded fields can have different Lua quoting rules.
			Row(149, "Base", "", "", "", "", "", "", "", "", "", @"A\\tB") +
			Row(150, "Base", "", "", "", "", "", "", "", "", @"A\\tB") +
			Row(151, "Base", "", "", "\"A \"\"B\"\"]\"") + Row(152, "Base", "", "\"[A \"\"B\"\"\"") +
			Row(153, "Base", @"A\\tB") + Row(154, @"A\\tB", @"A\\tB") +
			Row(155, "Seal", "", "", "Sello", "", "", "", "", "", "", "封印") +
			Row(156, "Gate", "", "", "Puerta", "", "", "", "", "", "", "門") +
			Row(157, "Seal", "Siegel") + Row(158, "Gate", "Tor") +
			Row(159, "Title", "Titel") +
			Row(161, "Gate", "Tor", "", "Puerta", "", "", "", "", "", "", "門") +
			Row(162, "Gate", "Tor") + Row(163, "Gate", "Tor") + Row(164, "~Gate", "C_Tor()") +
			Row(165, "Gate", "Tor", "", "Puerta", "", "", "", "", "", "", "門") +
			Row(166, "Gate", "Tor") + Row(167, "Gate", "Tor") +
			// TSV supplies English. The same spell expression in German and
			// Traditional Chinese must run only for the Lua translation.
			Row(168, "Anvil") + Row(169, "Anvil", "_.WOWAPI.GetSpellName(9)") +
			Row(170, "Anvil", "~_.WOWAPI.GetSpellName(9)") + Row(171, "Anvil") +
			Row(172, "Anvil") + Row(173, "Anvil") +
			Row(2147483652L, "TSV large", "Gross") +
			// Lua 5.1 can still distinguish these keys on either side of 2^53.
			// The CLI separately references the inexact 2^53 + 1 and Int64.MaxValue.
			Row(9007199254740991L, "Before") + Row(9007199254740992L, "Boundary") +
			Row(9007199254740993L, "Rounded") + Row(9007199254740994L, "After") +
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
		CheckSplitMerges();
		CheckObjectNameInputs();
	}

	/** @brief Combine partial overrides with TSV English and keep Lua-only controls for both colors. */
	private static void CheckObjectNameInputs()
	{
		const string runtime = "~_.DefaultColors.ATT";
		const string spell = "_.WOWAPI.GetSpellName(9)";
		Merge(new Dictionary<long, object> {
			{ 168, new Fields { { "text", new Fields { { "tw", "鐵砧 \"A\"" }, { "color", runtime } } } } },
			{ 169, new Fields { { "text", new Fields { { "tw", spell }, { "color", "ff112233" } } } } },
			{ 170, new Fields { { "text", new Fields { { "tw", spell }, { "color", runtime } } } } },
			// A quote normally selects a Lua long string. Both delimiters are
			// unsafe inside it, even when the name ends with the delimiter.
			{ 171, new Fields { { "text", new Fields { { "tw", "A \"B\" ]] C" } } } } },
			{ 172, new Fields { { "text", new Fields { { "tw", "A \"B\" [[ C" } } } } },
			{ 173, new Fields { { "text", new Fields { { "tw", "A \"B\" \\t ]]" }, { "color", runtime } } } } },
			{ 174, new Fields { { "text", new Fields { { "en", "Lua" }, { "tw", "~" + spell }, { "color", runtime } } } } },
			{ 175, new Fields { { "text", new Fields { { "en", spell }, { "tw", "Ignored" }, { "color", "112233" } } } } },
			// Routing to a debug file alone must not produce an empty record.
			{ 176, new Fields { { "dynamic", true } } },
			// Concatenation binds more tightly than 'or'. Preserve both the
			// fallback and the reset, and distinguish an escape from a final slash.
			{ 177, new Fields { { "text", new Fields { { "en", "Anvil" }, { "color", runtime },
				{ "tw", "~false or \"Fallback\"" }, { "de", @"A\tB\" }, { "cn", "\\\"A\"\nB" } } } } },
			{ 178, new Fields { { "text", @"Path\" }, { "icon", "~_.asset(\"MixedCase\")" } } }
		});
	}

	/** @brief Later batches can add or clear protection without losing explicit Lua values. */
	private static void CheckSplitMerges()
	{
		Merge(new Dictionary<long, object> {
			{ 161, new Fields { { "text", "Small Gate" } } },
			{ 162, new Fields { { "ignorewowhead", true } } },
			{ 163, new Fields { { "text", "Gate" } } },
			{ 164, new Fields { { "ignoretsv", true } } },
			{ 165, new Fields { { "text", new Fields { { "en", "Gate#2" }, { "de", "" } } } } },
			{ 166, new Fields { { "text", "Small Gate" }, { "ignorewowhead", true } } },
			{ 167, new Fields { { "text", "Step 3:Gate" } } }
		});
		Check((string)Text(161)["de"] == "Tor" && !Objects[164].ContainsKey("text") &&
			!Text(165).ContainsKey("tw") && !Text(166).ContainsKey("de"), "First batch protection");

		// English, the parent languages and the flag can all arrive separately.
		Merge(new Dictionary<long, object> {
			{ 161, new Fields { { "text", new Fields { { "cn", "小門" }, { "es", "Puerta pequeña" } } } } },
			{ 162, new Fields { { "text", "Small Gate" } } },
			{ 163, new Fields { { "text", "Step 3:Gate." } } },
			{ 164, new Fields { { "ignoretsv", false } } },
			{ 165, new Fields { { "text", new Fields { { "mx", "Puerta local" } } } } },
			{ 166, new Fields { { "ignorewowhead", false } } },
			{ 167, new Fields { { "text", "_.WOWAPI.GetSpellName(7)" } } }
		});
		// Keep the explicit child supplied while the label hid the TSV translations.
		Check(!Text(165).ContainsKey("tw") && (string)Text(165)["mx"] == "Puerta local", "Protected child");
		Merge(new Dictionary<long, object> {
			{ 161, new Fields { { "ignorewowhead", true } } },
			{ 165, new Fields { { "text", "Old Gate" } } }
		});
		Check(!Text(161).ContainsKey("tw") && !Text(161).ContainsKey("mx") &&
			!Text(161).ContainsKey("de") && !Text(162).ContainsKey("de"), "Disjoint flags and names");
		Check(!Text(163).ContainsKey("de") && (string)Text(164)["de"] == "C_Tor()" &&
			(string)Text(165)["tw"] == "門" && (string)Text(165)["de"] == "" &&
			(string)Text(165)["mx"] == "Puerta local" && (string)Text(166)["de"] == "Tor",
			"Replaced labels, explicit blank and cleared flags");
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
			{ 125, new Fields { { "model", 761L }, { "text", new Fields() } } },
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

		// Keep both source orders. Lua's existing serializer can turn a literal
		// backslash into an escape or trim brackets next to a quoted name.
		Merge(new Dictionary<long, object> {
			{ 149, new Fields { { "text", new Fields { { "cn", @"A\tB" } } } } },
			{ 150, new Fields { { "text", new Fields { { "tw", @"A\tB" } } } } },
			{ 151, new Fields { { "text", new Fields { { "es", "A \"B\"]" } } } } },
			{ 152, new Fields { { "text", new Fields { { "mx", "[A \"B\"" } } } } },
			{ 153, new Fields { { "text", @"A\tB" } } },
			// A step or number may touch the complete name, but not a fragment of a longer word.
			{ 155, new Fields { { "text", new Fields { { "en", "Seal#2" }, { "cn", "封印#2" }, { "es", "Sello#2" } } } } },
			{ 156, new Fields { { "text", new Fields { { "en", "Step 3:Gate" }, { "cn", "第3步:門" }, { "es", "Paso 3:Puerta" } } } } },
			{ 157, new Fields { { "text", "Sealed #2" } } },
			{ 158, new Fields { { "text", "Step 3: Gateway" } } },
			// The conditional layer can store readable inside text. It is never a locale.
			{ 159, new Fields { { "text", new Fields { { "readable", "Metadata" }, { "tw", "標題" } } } } },
			{ 160, new Fields { { "text", new Fields { { "en", "Only Lua" }, { "readable", "Other label" } } } } }
		});
		Check((string)Text(149)["cn"] == (string)Text(149)["tw"] && (string)Text(151)["es"] == (string)Text(151)["mx"],
			"Expected identical raw values before quoting");
		Check(!Text(155).ContainsKey("tw") && !Text(156).ContainsKey("mx") && Text(157).ContainsKey("de") &&
			Text(158).ContainsKey("de"), "Adjacent step and number versus word fragments");
	}

	/** @brief Inspect actual release and debug files, including consolidated names and the Dynamic boundary. */
	private static void CheckExport(string root)
	{
		Framework.DebugMode = true;
		// An unreferenced Int64 remains legal input, even if a Lua numeric key
		// could not preserve it. The CLI covers the corresponding export errors.
		foreach (long id in Objects.Keys)
			if (id != 108 && id != 9007199254740993L && id != long.MaxValue) Framework.OBJECTS_WITH_REFERENCES[id] = true;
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
		Check(en.Contains("[9007199254740991] = \"Before\"") && en.Contains("[9007199254740992] = \"Boundary\"") &&
			en.Contains("[9007199254740994] = \"After\"") && !en.Contains("[9007199254740993]"), "Lua numeric keys");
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
		// Windows runners need source checks even when Lua 5.1 is unavailable.
		Check(tw.Contains("[168] = \"|c\".._.DefaultColors.ATT..\"鐵砧 \\\"A\\\"\"..\"|r\""), "Quoted name with runtime color");
		Check(tw.Contains("[169] = \"|cff112233\"..(_.WOWAPI.GetSpellName(9))..\"|r\"") &&
			tw.Contains("[170] = \"|c\".._.DefaultColors.ATT..(_.WOWAPI.GetSpellName(9))..\"|r\"") &&
			de.Contains("[169] = \"|cff112233\"..\"_.WOWAPI.GetSpellName(9)\"..\"|r\"") &&
			de.Contains("[170] = \"|c\".._.DefaultColors.ATT..\"~_.WOWAPI.GetSpellName(9)\"..\"|r\""),
			"Colored Lua expressions and TSV literals");
		Check(tw.Contains("[171] = \"A \\\"B\\\" ]] C\"") && tw.Contains("[172] = \"A \\\"B\\\" [[ C\"") &&
			tw.Contains("\"A \\\"B\\\" \\\\t ]]\"..\"|r\""), "Lua 5.1 long string delimiters");
		Check(en.Contains("[175] = \"|cff112233\"..(_.WOWAPI.GetSpellName(9))..\"|r\"") && !tw.Contains("[175]"),
			"Colored English API overrides translations");
		Check(tw.Contains("[177] = \"|c\".._.DefaultColors.ATT..(false or \"Fallback\")..\"|r\"") &&
			en.Contains("[178] = \"Path\\\\\""), "Color precedence and trailing backslash");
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
		Check(tw.Contains("[149] = \"A\\\\tB\"") && tw.Contains("[150] = \"A\\tB\"") &&
			de.Contains("[153] = \"A\\\\tB\"") && !de.Contains("[154]"), "Escapes and same-source deduplication");
		Check(mx.Contains("[151] = \"A \\\"B\\\"]\"") && mx.Contains("[152] = [[A \"B\"]]"),
			"Quoted names with boundary brackets");
		Check(!tw.Contains("[155]") && !tw.Contains("[156]") && !mx.Contains("[155]") && !mx.Contains("[156]") &&
			de.Contains("[157] = \"Siegel\"") && de.Contains("[158] = \"Tor\""), "Adjacent labels and partial names");
		Check(en.Contains("[159] = \"Title\"") && tw.Contains("[159] = \"標題\"") && en.Contains("[160] = \"Only Lua\"") &&
			(string)Text(159)["readable"] == "Metadata", "Keep nested readable out of locale output");
		// Verify the final projection even on Windows runners without Lua 5.1.
		Check(cn.Contains("[161] = \"小門\"") && es.Contains("[161] = \"Puerta pequeña\"") &&
			!tw.Contains("[161]") && !mx.Contains("[161]") && !de.Contains("[163]"), "Split label inheritance");
		Check(en.Contains("[164] = \"~Gate\"") && de.Contains("[164] = \"C_Tor()\"") &&
			en.Contains("[167] = _.WOWAPI.GetSpellName(7),") && !de.Contains("[167]"), "Restored literal and Lua API");
		string debug = Path.Combine(root, ".contrib", "Debugging");
		string objects = File.ReadAllText(Path.Combine(debug, "ObjectDB.lua"));
		string dynamicObjects = File.ReadAllText(Path.Combine(debug, "ObjectDB (Dynamic).lua"));
		Check(!objects.Contains("[107]") && !objects.Contains("[108]") && objects.Contains("閘門"), "Debug source fields");
		Check(!dynamicObjects.Contains("From TSV") && dynamicObjects.Contains("tw = \"Dynamic\""), "Dynamic corrections");
		// Clearing an opt-out leaves only TSV names on 164. A true opt-out
		// must survive a second build even when it accompanies an English name.
		Check(!objects.Contains("[164]") && !dynamicObjects.Contains("[176]") &&
			objects.Contains("[143] = {" + Environment.NewLine + "\t\tignoretsv = true,") &&
			objects.Contains("icon = \"~_.asset(\\\"MixedCase\\\")\""), "Debug flags, asset and empty entries");
		Check((string)Text(174)["color"] == "~_.DefaultColors.ATT" &&
			(string)Text(174)["tw"] == "~_.WOWAPI.GetSpellName(9)", "Colorization changed the source");
		Check(!Directory.Exists("../.db/shared/objects/Dynamic"), "TSV produced a Dynamic file");
	}

	/** @brief A referenced typo needs the object ID, whether Lua or TSV supplies English. */
	private static void CheckInvalidLocale(string root, bool enabled)
	{
		Directory.CreateDirectory(Source);
		File.WriteAllText(Path.Combine(Source, Retail), Header + Row(201, "Title"), Utf8);
		Configure("{}", enabled);
		Load(Source);
		var typo = new Fields { { "zhTW", "錯誤" } };
		if (!enabled) typo.Add("en", "Title");
		// The first typo lacks English, the second is unreferenced. Neither is exported.
		Merge(new Dictionary<long, object> {
			{ 199, new Fields { { "text", new Fields { { "zhTW", "Skipped" } } } } },
			{ 200, new Fields { { "text", new Fields { { "en", "Unused" }, { "zhTW", "Unused translation" } } } } },
			{ 201, new Fields { { "text", typo } } }
		});
		Framework.OBJECTS_WITH_REFERENCES[199] = true;
		Framework.OBJECTS_WITH_REFERENCES[201] = true;
		var db = Directory.CreateDirectory(Path.Combine(root, "db", "Standard"));
		try { Framework.Export(root, "Standard/", db); }
		catch (InvalidDataException ex)
		{
			Check(ex.Message.Contains("ObjectDB[201].text.zhTW"), ex.Message);
			Check(!File.Exists(Path.Combine(db.FullName, "NameDB.lua")), "Wrote names before validation");
			return;
		}
		throw new InvalidOperationException("Missing ObjectDB locale diagnostic, TSV enabled: " + enabled);
	}

	/** @brief Each process exports once. The optional second argument selects a failing locale fixture. */
	public static int Main(string[] args)
	{
		try
		{
			Check(args.Length == 1 || args.Length == 2, "Expected a fixture path and optional TSV flag");
			string root = Path.GetFullPath(args[0]);
			Check(!Directory.Exists(root), "Refusing to export over an existing directory");
			Directory.SetCurrentDirectory(Directory.CreateDirectory(Path.Combine(root, ".contrib", ".tools")).FullName);
			Framework.Automated = true;
			Framework.SUPPORTED_LOCALES = Header.TrimEnd().Split('\t').Skip(1).ToArray();
			if (args.Length == 2)
			{
				CheckInvalidLocale(root, bool.Parse(args[1]));
				Console.WriteLine("ObjectDB invalid locale diagnostic passed, TSV enabled: " + args[1]);
				return 0;
			}
			CheckDisabled();
			CheckTargets();
			CheckErrors();
			CheckLabelBoundaries();
			CheckMerge();
			CheckExport(root);
			Console.WriteLine("ObjectDB TSV integration tests passed.");
			return 0;
		}
		catch (Exception ex) { Console.Error.WriteLine(ex); return 1; }
	}
}
