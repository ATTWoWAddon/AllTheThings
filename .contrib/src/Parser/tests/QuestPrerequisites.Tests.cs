using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using ATT;
using ATT.FieldTypes;
using Row = System.Collections.Generic.Dictionary<string, object>;
using Data = System.Collections.Generic.IDictionary<string, object>;

// Exercise the actual Parser assembly with small resolved records. This host
// targets the C# compiler shipped with .NET Framework, like the other suites.
internal static class QuestPrerequisitesTests
{
	private static readonly string root = Path.Combine(Path.GetTempPath(), "ATT-Quests-" + Guid.NewGuid().ToString("N"));
	private static readonly string reports = Path.Combine(root, ".contrib", "Debugging", "Graph", "Sample");
	private static readonly MethodInfo check = typeof(Framework).Assembly.GetType("ATT.QuestPrerequisites", true)
		.GetMethod("Check", BindingFlags.Static | BindingFlags.NonPublic);
	private static string output;
	private static int failures;

	// Give every fixture the same input shape that survives Parser consolidation.
	private static Row Q(long id, params long[] sources)
	{
		var row = new Row { { "questID", id } };
		if (sources.Length > 0) row.Add("sourceQuests", sources.Cast<object>().ToList());
		return row;
	}

	private static Row With(Row row, string field, object value)
	{
		row[field] = value;
		return row;
	}

	private static Row Crumb(long id, params long[] sources)
	{
		return With(Q(id, sources), "isBreadcrumb", true);
	}

	// Invoke the same internal entry point as Main. No exporter or source
	// checkout participates. Keep the failure log for a broken assertion.
	private static bool Check(bool full, bool debug, params Row[] rows)
	{
		var data = new Dictionary<string, List<object>> { { "Zones", rows.Cast<object>().ToList() } };
		return CheckContainers(full, debug, data);
	}

	// Let equivalent rules come from separate Parser containers, including
	// the case where both containers point to the same resolved table.
	private static bool CheckContainers(bool full, bool debug, Dictionary<string, List<object>> data)
	{
		var lines = new List<string>();
		bool valid = (bool)check.Invoke(null, new object[]
		{
			data, "Sample/", "test", full, debug ? root : null, new Action<string>(lines.Add)
		});
		output = string.Join("\n", lines);
		return valid;
	}

	private static void Assert(bool condition, string message)
	{
		if (!condition) throw new InvalidOperationException(message + "\n" + output);
	}

	private static void Test(string name, Action run)
	{
		try
		{
			run();
			Console.WriteLine("PASS: " + name);
		}
		catch (Exception exception)
		{
			failures++;
			Console.WriteLine("FAIL: " + name + ": " + exception.GetBaseException());
		}
	}

	private static string Read(string extension)
	{
		return File.ReadAllText(Path.Combine(reports, "prerequisites." + extension));
	}

	private static IEnumerable<object> Values(Data row, string field)
	{
		return (IEnumerable<object>)row[field];
	}

	// Verify a closed path by following actual edge indexes, not by matching a
	// rendered arrow string. The same dump must describe downstream dependents.
	private static void VerifyProof()
	{
		var dump = Framework.ToDictionary(Read("json"));
		var edges = Values(dump, "edges").Cast<Data>().ToArray();
		var proof = Values(dump, "findings").Cast<Data>().First(f => (string)f["code"] == "blocked-cycle");
		var path = Values(proof, "cycleEdges").Select(i => edges[Convert.ToInt32(i)]).ToArray();
		Assert((bool)dump["complete"] && (string)dump["view"] == "prerequisites", "Incomplete debug dump");
		Assert(path.Length == 2 && Values(proof, "deficits").Select(Convert.ToInt64).SequenceEqual(new long[] { 1, 1 }),
			"Expected both deficits even after crediting the external source");
		for (int i = 0; i < path.Length; i++)
			Assert(path[i]["to"].Equals(path[(i + 1) % path.Length]["from"]), "Broken cycle witness");
		Assert(Values(dump, "downstream").Contains("questID:4:faction:Alliance"), "Missing downstream quest");
		Assert(Read("md").Contains("```mermaid") && !Read("md").Contains("questID_4_"), "Draw only the cycle");
	}

	// A three-quest graph has only six possible completion orders. This
	// independent oracle tries each one, without counters, SCCs or a work queue.
	private static bool CanFinish(int[] inputs, int[] required, int breadcrumbs)
	{
		for (int first = 0; first < 3; first++)
		{
			if (Bits(inputs[first] & breadcrumbs) < required[first]) continue;
			int afterFirst = breadcrumbs | (1 << first);
			for (int second = 0; second < 3; second++)
			{
				if (second == first || Bits(inputs[second] & afterFirst) < required[second]) continue;
				// The three indices sum to 3, leaving exactly one quest.
				int last = 3 - first - second;
				if (Bits(inputs[last] & (afterFirst | (1 << second))) >= required[last]) return true;
			}
		}
		return false;
	}

	private static int Bits(int mask)
	{
		return (mask & 1) + ((mask >> 1) & 1) + ((mask >> 2) & 1);
	}

	// Enumerate all nine directed edges (including self-links), every legal
	// threshold and all eight breadcrumb assignments. Reuse only fixture rows.
	private static void ExhaustiveTriples()
	{
		var required = new int[3];
		var rows = new Row[3];
		for (int graph = 0; graph < 512; graph++)
		{
			var inputs = new[] { graph & 7, (graph >> 3) & 7, graph >> 6 };
			for (int i = 0; i < 3; i++)
			{
				int mask = inputs[i];
				rows[i] = Q(i + 1, Enumerable.Range(0, 3).Where(j => (mask & (1 << j)) != 0).Select(j => j + 1L).ToArray());
			}
			for (required[0] = 0; required[0] <= Bits(inputs[0]); required[0]++)
				for (required[1] = 0; required[1] <= Bits(inputs[1]); required[1]++)
					for (required[2] = 0; required[2] <= Bits(inputs[2]); required[2]++)
						for (int crumbs = 0; crumbs < 8; crumbs++)
						{
							for (int i = 0; i < 3; i++)
							{
								rows[i]["sqreq"] = (long)required[i];
								rows[i]["isBreadcrumb"] = (crumbs & (1 << i)) != 0;
							}
							if (Check(true, false, rows) != CanFinish(inputs, required, crumbs))
								throw new InvalidOperationException("Graph " + graph + ", k=" + string.Join(",", required) +
									", breadcrumbs=" + crumbs + "\n" + output);
						}
		}
	}

	public static int Main()
	{
		// Normal startup supplies these race lists and constructor aliases. The
		// two sample races are sufficient to exercise mutually exclusive builds.
		Export.Initialize();
		Export.ObjectData.Insert("hqt", "hqt", "_.CreateHiddenQuestTrigger", "questID");
		Framework.ALLIANCE_ONLY = new List<object> { 1L };
		Framework.HORDE_ONLY = new List<object> { 2L };
		Directory.CreateDirectory(root);
		try
		{
			Test("quick checks flag both #2844 links and clear with the reviewed sources", () =>
			{
				Assert(Check(false, false, Q(3522, 3522), With(Q(4112), "sourceQuest", 4112L)), "Quick mode should only flag structure");
				Assert(output.Contains("self-reference questID:3522") && output.Contains("self-reference questID:4112") &&
					!output.Contains("blocked-cycle"), "Missing quick checks");
				Assert(!Check(true, false, Q(3522, 3522), Q(4112, 4112)), "Full mode must reject mandatory self-links");
				Assert(Check(true, false, Q(3521), Q(3522, 3521), Q(5891), Q(4112, 5891)) && output.Contains("0 findings"),
					"Corrected sources still flagged");
				Assert(!Directory.EnumerateFileSystemEntries(root).Any(), "Non-debug checks wrote diagnostics");
			});

			Test("k-of-N distinguishes a real entry from a mandatory pair without changing the inputs", () =>
			{
				var a = With(Q(1, 3, 2), "sqreq", 1L);
				var list = (List<object>)a["sourceQuests"];
				Assert(Check(true, false, a, Q(2, 1), Q(3)) && output.Contains("Entry 1") && output.Contains("Counted: 3"),
					"Missing entry through the free quest");
				a["sqreq"] = 2L;
				Assert(!Check(true, true, a, Q(2, 1), Q(3), Q(4, 1)), "Granting quest 3 cannot unlock 1 and 2");
				VerifyProof();
				string first = Read("json");
				Assert(!Check(true, true, Q(4, 1), Q(3), Q(2, 1), a) && Read("json") == first, "Input order changed the dump");
				Assert(a.Count == 3 && ReferenceEquals(a["sourceQuests"], list) && list.SequenceEqual(new object[] { 3L, 2L }),
					"Checker modified a Parser record");
				Assert(Check(true, false, With(Q(1, 1, 2), "sqreq", 1L), Q(2)) && output.Contains("self-reference") &&
					output.Contains("satisfiable-cycle"), "A self-link with an alternative must remain visible");
			});

			Test("a shared prerequisite, parent links and reverse links do not invent cycles", () =>
			{
				var source = With(Q(3), "nextQuests", new List<object> { 1L, 2L });
				var parent = new Row { { "g", new List<object> { Q(1, 3), Q(2, 3), source } } };
				source["__parent"] = parent;
				var npc = With(Q(5, 5), "npcID", 42L);
				Assert(Check(false, true, parent, source, npc) && output.Contains("0 findings"), "Spurious cycle");
				var dump = Framework.ToDictionary(Read("json"));
				Assert(Values(dump, "edges").Count() == 4 && Values(dump, "nodes").Count() == 6, "Expected two paths per faction");
				Assert(!Check(true, false, new Row { { "hqt", 8L }, { "sourceQuest", 8L } }), "Converted quest type was skipped");
			});

			// Reduced loops exercise the documented Retail breadcrumb patterns
			// without depending on the exact length of each live quest chain.
			Test("Highmountain, Stormsong, Bastion and Azure Span breadcrumb cycles stay visible", () =>
			{
				Assert(Check(true, true, Crumb(39386, 39417), Crumb(39417, 39386), Crumb(52068, 52069), Crumb(52069, 52068),
					Crumb(58184, 58185), Crumb(58185, 58184), Crumb(66141, 66557), Crumb(66557, 70627), Crumb(70627, 66141)),
					"Breadcrumb incorrectly blocked progress");
				Assert(output.Split('\n').Count(line => line.Contains("satisfiable-cycle")) == 8, "Expected four cycles per faction");
			});

			Test("92106 credits 92635 exactly once without completing the breadcrumb", () =>
			{
				var quest = With(Q(92106, 92435, 92635), "sqreq", 1L);
				Assert(Check(true, false, quest, Q(92435, 92106), Crumb(92635, 92106)) &&
					output.Contains("92635 (breadcrumb)"), "An exempt slot should count before the breadcrumb is ready");
				quest["sqreq"] = 2L;
				Assert(!Check(true, false, quest, Q(92435, 92106), Crumb(92635)), "A completed breadcrumb paid twice");
				Assert(!Check(true, false, Crumb(10, 11), Q(11, 11), Q(12, 10)) &&
					output.Contains("Waiting downstream: questID:10") && !output.Contains("questID:12"),
					"A breadcrumb's own rules must still be checked");
			});

			Test("72656 accepts zero, 90735 needs five of seven", () =>
			{
				Assert(Check(true, false, With(Q(72656, 72656), "sqreq", 0L)), "An explicit zero is valid");
				var quest = With(Q(90735, 1, 2, 3, 4, 5, 6, 7), "sqreq", 5L);
				Assert(!Check(true, false, quest, Q(1), Q(2), Q(3), Q(4), Q(5, 90735), Q(6, 90735), Q(7, 90735)),
					"Four sources should not suffice");
				Assert(Check(true, false, quest, Q(1), Q(2), Q(3), Q(4), Q(5), Q(6, 90735), Q(7, 90735)),
					"Five sources should suffice");
			});

			Test("SoD 79536 is invalid even when every source is ready", () =>
			{
				var sources = Enumerable.Range(1, 16).Select(i => (long)i).ToArray();
				var quest = With(Q(79536, sources), "sqreq", 20L);
				var rows = sources.Select(id => Q(id)).Concat(new[] { quest }).ToArray();
				Assert(!Check(false, false, rows) && output.Contains("sqreq=20 for 16") && !output.Contains("cycle"),
					"The quick check missed an acyclic threshold error");
				Assert(!Check(true, true, rows) && Read("json").Contains("invalid-threshold") &&
					(long)quest["sqreq"] == 20 && ((List<object>)quest["sourceQuests"]).Count == 16, "Threshold was changed or dropped");
				foreach (var invalid in new object[] { -1L, 0.5, true, "one" })
					Assert(!Check(true, false, With(Q(5, 6), "sqreq", invalid), Q(6)), "Invalid threshold was coerced");
			});

			Test("unresolved inputs never prove a deadlock or a successful entry", () =>
			{
				var a = With(Q(1, 2, 3), "sqreq", 1L);
				Assert(Check(true, false, a, Q(2, 1)) && output.Contains("conditional-cycle") && output.Contains("(missing)"),
					"Missing external input was treated as known");
				Assert(Check(true, false, a, Q(2, 1), Q(3), Q(3, 2)) && output.Contains("(conflict)") &&
					output.Contains("conditional-cycle"), "Conflicting copies were combined");
				Assert(Check(true, false, a, Q(2, 1), With(Q(3), "sourceQuest", 1.5)) && output.Contains("(invalid)"),
					"A fractional ID was rounded");
				// The malformed upstream count must not turn into a second hard error below it.
				Assert(!Check(true, false, a, Q(2, 1), With(Q(3), "sqreq", 1L)) && output.Contains("conditional-cycle") &&
					!output.Contains("blocked-cycle"), "The upstream failure was attributed to a cycle");
				foreach (string field in new[] { "altQuests", "lockCriteria", "c" })
					Assert(Check(true, false, Q(1, 2), With(Q(2, 1), field, new List<object> { 42L }), Q(42)) &&
						output.Contains("conditional-cycle"), "Unverified condition was treated as fact: " + field);
			});

			Test("merged locks give a possible entry only on the selected faction", () =>
			{
				foreach (string variant in new[] { "", "aqd", "hqd" })
				{
					var source = Q(2, 1);
					var data = variant == "" ? source : new Row();
					if (variant != "") source.Add(variant, data);
					// Mirror the Parser's field conversion, including the backlink
					// in LockCriteria. Only its flat export may enter a report.
					LockCriteria.Merge(data, new List<object> { 1L, "questID", 42L });
					Assert(Check(true, true, Q(1, 2), source, Q(42)) == (variant == ""),
						"A faction-specific lock leaked to the other side");
					var dump = Framework.ToDictionary(Read("json"));
					var rules = Values(dump, "requirements").Cast<Data>().ToDictionary(r => (string)r["quest"]);
					foreach (string side in new[] { "Alliance", "Horde" })
					{
						bool active = variant == "" || variant == (side == "Alliance" ? "aqd" : "hqd");
						string suffix = ":faction:" + side;
						string expected = active ? "conditional-cycle" : "blocked-cycle";
						Assert(output.Contains(expected + " questID:1" + suffix), "Unexpected lock verdict");
						Assert((string)rules["questID:2" + suffix]["conditions"] == (active ? "lockCriteria=[1,questID,42]" : "") &&
							Values(rules["questID:1" + suffix], "conditional").Count() == (active ? 1 : 0),
							"Missing lock evidence or incorrect consumer edge");
					}
				}
				var empty = Q(2, 1);
				empty["lc"] = new LockCriteria(empty);
				Assert(!Check(true, false, Q(1, 2), empty) && !output.Contains("conditional-cycle"),
					"An empty lock must not supply an entry");
			});

			Test("invalid inputs retain their original order and independent threshold location", () =>
			{
				var raw = new List<object> { 5L, 0L, 2L };
				var a = With(With(Q(1), "sourceQuests", raw), "sqreq", 4L);
				var b = With(Q(3, 54), "hqd", new Row { { "sqreq", 2L } });
				Assert(!Check(true, true, a, b, Q(5), Q(2), Q(54)) &&
					output.Contains("Zones.sqreq=4 for 3 entries in Zones.sourceQuests [5, 0, 2]") &&
					output.Contains("Zones.hqd.sqreq=2 for 1 entry in Zones.sourceQuests [54]"),
					"Threshold error lost the original values or attributed the wrong field");
				var dump = Framework.ToDictionary(Read("json"));
				var rules = Values(dump, "requirements").Cast<Data>().ToDictionary(r => (string)r["quest"]);
				var rule = rules["questID:1:faction:Alliance"];
				var origin = Values(rule, "origins").Cast<Data>().Single();
				var horde = Values(rules["questID:3:faction:Horde"], "origins").Cast<Data>().Single();
				Assert(Values(origin, "sources").SequenceEqual(raw) && Values(rule, "inputs").Count() == 2 &&
					(string)horde["thresholdField"] == "hqd.sqreq" && (string)horde["field"] == "sourceQuests",
					"Debug evidence must survive normalization");
				// A corrupt slot can point to its own row. Never serialize that table.
				raw[1] = a;
				Assert(!Check(true, true, a) && output.Contains("[5, <invalid>, 2]") && ReferenceEquals(raw[1], a),
					"Nested input escaped the scalar projection or the original was edited");
			});

			Test("equivalent rules retain all origins with only one set of edges", () =>
			{
				var singular = With(Q(42), "sourceQuest", 42L);
				var plural = Q(42, 42);
				var data = new Dictionary<string, List<object>> {
					{ "Zones", new List<object> { plural } }, { "Holidays", new List<object> { singular } }
				};
				Assert(!CheckContainers(true, true, data) && output.Contains("Holidays.sourceQuest lists") &&
					output.Contains("Zones.sourceQuests lists"), "Missing self-reference location");
				var dump = Framework.ToDictionary(Read("json"));
				Assert(Values(dump, "edges").Count() == 2 && Values(dump, "requirements").Cast<Data>().All(
					rule => Values(rule, "origins").Count() == 2 && Values(rule, "inputs").Count() == 1),
					"Equivalent rules changed the solver");
				data["Holidays"][0] = plural;
				Assert(!CheckContainers(true, false, data) && output.Contains("Holidays.sourceQuests lists") &&
					output.Contains("Zones.sourceQuests lists"), "A shared table hid another container");
			});

			Test("faction-specific source fields replace common inputs and keep thresholds separate", () =>
			{
				var a = With(Q(1, 2), "aqd", new Row { { "sourceQuest", 3L } });
				var b = With(Q(2, 1), "hqd", new Row { { "sourceQuests", new List<object> { 1L } }, { "sqreq", 0L } });
				Assert(Check(true, true, a, b, Q(3)) && output.Contains("satisfiable-cycle questID:1:faction:Horde") &&
					!output.Contains("satisfiable-cycle questID:1:faction:Alliance"), "Merged incompatible variants");
				Assert(Read("json").Contains("aqd.sourceQuest") && Read("json").Contains("hqd.sourceQuests"),
					"Lost the location of the variant");
				b.Remove("hqd");
				Assert(!Check(true, false, a, b, Q(3)) && output.Contains("blocked-cycle questID:1:faction:Horde") &&
					!output.Contains("blocked-cycle questID:1:faction:Alliance"), "One side hid the other side's failure");
				Assert(Check(true, true, Q(1, 2, 3), With(Q(2), "r", 2L), With(Q(3), "races", new List<object> { 2L })) &&
					output.Contains("0 unresolved"), "Known opposite-faction sources are filtered, not missing");
			});

			Test("hidden parents preserve explicit faction evidence without donating rules", () =>
			{
				foreach (long side in new[] { 1L, 2L })
				{
					string other = side == 1 ? "Alliance" : "Horde";
					var quest = With(Q(31, 30, 31), "sqreq", 1L);
					var child = With(Q(30), "r", side);
					var children = new List<object> { child };
					var parent = new Row { { "npcID", 47L }, { "r", side }, { "g", children } };
					children.Add(parent); // A shared or cyclic g path must terminate in both views.
					Assert(Check(true, true, quest, parent) && output.Contains("0 unresolved") &&
						output.Contains("satisfiable-cycle questID:31:faction:" + other), "Lost the child's explicit exclusion");
					var rules = Values(Framework.ToDictionary(Read("json")), "requirements").Cast<Data>();
					var rule = rules.Single(r => (string)r["quest"] == "questID:31:faction:" + other);
					Assert(Values(rule, "filtered").SequenceEqual(Values(rule, "inputs").Take(1)),
						"Expected only the opposite-faction source to be filtered");

					// A hidden path alone cannot classify the child. A visible path
					// to the same table must still supply a real definition.
					child.Remove("r");
					Assert(Check(true, true, quest, parent) && output.Contains("1 unresolved") &&
						output.Contains("conditional-cycle questID:31:faction:" + other), "Inferred an exclusion from the parent");
					children.Add(With(Q(30), "r", side));
					Assert(Check(true, true, quest, child, parent) && output.Contains("0 unresolved"),
						"The hidden path consumed a shared child");
					rules = Values(Framework.ToDictionary(Read("json")), "requirements").Cast<Data>();
					Assert(rules.Count(r => (string)r["quest"] == "questID:30:faction:" + other) == 1 &&
						rules.All(r => !Values(r, "filtered").Any()), "An exclusion overrode a visible definition");
				}
			});

			Test("the earliest proven entry must have real sources", () =>
			{
				// Quest 1 looks like an entry if an unknown external ID is counted.
				Assert(Check(true, false, With(Q(1, 2, 99), "sqreq", 1L), With(Q(2, 1, 3), "sqreq", 1L), Q(3)) &&
					output.Contains("Entry 2") && output.Contains("Counted: 3") && !output.Contains("Entry 1"),
					"The witness credited the unresolved input");
			});

			Test("a second closed pair can hide behind a downstream option", () =>
			{
				// Granting external source 4 frees 3, but the pair 1/2 is still closed.
				Assert(!Check(true, true, Q(1, 2, 3), Q(2, 1), With(Q(3, 1, 4), "sqreq", 1L), Q(4, 4),
					With(Q(5, 6, 4), "sqreq", 1L), Q(6, 5)) && output.Contains("blocked-cycle questID:1:") &&
					output.Contains("downstream-cycle questID:5:") && !output.Contains("blocked-cycle questID:5:"),
					"Incorrect closed group");
				var dump = Framework.ToDictionary(Read("json"));
				Assert(Values(dump, "downstream").Count() == 6, "Expected only 3, 5 and 6 downstream on both sides");
			});

			Test("all 64,000 three-quest scenarios match explicit completion orders", ExhaustiveTriples);

			Test("an interrupted analysis cannot leave a stale successful dump", () =>
			{
				// Simulate the container provider failing before any records arrive.
				try
				{
					check.Invoke(null, new object[] { null, "Sample/", "test", true, root, new Action<string>(Console.WriteLine) });
					throw new InvalidOperationException("An incomplete analysis should fail");
				}
				catch (TargetInvocationException error)
				{
					Assert(error.InnerException is ArgumentNullException && !(bool)Framework.ToDictionary(Read("json"))["complete"],
						"Expected an incomplete diagnostic after the exception");
				}
			});

			Test("deep chains use bounded call stacks and debug writes stay under Graph", () =>
			{
				const int count = 12000;
				var chain = Enumerable.Range(1, count).Select(id => id == count ? Q(id) : Q(id, id + 1)).ToArray();
				Assert(Check(true, false, chain) && output.Contains("0 findings"), "Deep chain was not fully resolved");
				Assert(Directory.EnumerateFiles(root, "*", SearchOption.AllDirectories).Count() == 2 &&
					!Directory.Exists(Path.Combine(root, "db")) && !Directory.Exists(Path.Combine(root, ".contrib", ".db")),
					"Unexpected files or directories outside the diagnostic view");
			});
		}
		finally { Directory.Delete(root, true); }
		return failures == 0 ? 0 : 1;
	}
}
