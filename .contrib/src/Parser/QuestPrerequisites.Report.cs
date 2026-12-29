using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using Record = System.Collections.Generic.Dictionary<string, object>;

namespace ATT
{
	/// <summary>
	/// Keep console evidence small. Only debug builds retain the complete, flat
	/// graph for tools and a Markdown report for maintainers outside db/.
	/// </summary>
	internal sealed partial class QuestPrerequisites
	{
		private sealed class Report
		{
			private readonly string database;
			private readonly string phase;
			private readonly string directory;
			private readonly Action<string> log;
			private readonly List<string> nodes = new List<string>();
			private readonly List<Record> edges = new List<Record>();
			private readonly List<Record> rules = new List<Record>();
			private readonly List<string[]> components = new List<string[]>();
			private readonly List<string> downstream = new List<string>();
			private readonly List<Record> unresolved = new List<Record>();
			private readonly List<Record> findings = new List<Record>();
			internal bool HasErrors { get; private set; }

			internal Report(string database, string phase, string debugRoot, Action<string> log)
			{
				this.database = database.TrimEnd('/', '\\');
				this.phase = phase;
				this.log = log;
				if (debugRoot == null) return;
				// db-relative normally ends with a slash. Only allow a single folder
				// name here so a custom build cannot redirect diagnostics to db/.
				if (this.database == "." || this.database == ".." || this.database.Length == 0 ||
					this.database.IndexOfAny(new[] { '/', '\\', ':' }) >= 0)
					throw new InvalidDataException("Expected a database folder name for quest diagnostics.");
				directory = Path.Combine(debugRoot, ".contrib", "Debugging", "Graph", this.database);
			}

			// These local checks run even during an interactive build. A structural
			// self-link can still be satisfiable, so it is a warning on its own.
			internal void CheckRule(Quest quest, Rule rule)
			{
				bool self = rule.Sources.Contains(quest.Id);
				if (!self && !rule.Invalid) return;
				foreach (var origin in rule.Origins)
				{
					string location = origin.Field == null ? "an absent source list" : origin.Container + "." + origin.Field;
					if (self) Finding("self-reference", quest, $"{location} lists quest {quest.Id} itself.");
					if (!rule.Invalid) continue;
					string list = "[" + string.Join(", ", origin.Sources.Select(SourceText)) + "]";
					if (rule.Malformed)
						Finding("unresolved", quest, $"{location} contains an invalid source in {list}.");
					if (rule.InvalidThreshold != null)
						Finding("invalid-threshold", quest,
							$"{origin.Container}.{origin.ThresholdField}={rule.InvalidThreshold} for {rule.Slots} " +
							$"{(rule.Slots == 1 ? "entry" : "entries")} in {location} {list}.", true);
				}
			}

			// Quote malformed strings so they cannot add lines to the console
			// or Markdown, and preserve null slots explicitly.
			private static string SourceText(object value) =>
				value is string text && text == "<invalid>" ? text : ToolJson.Data.Serialize(value);

			// A reference with no definition is not a free starting point. Retain
			// the endpoint and the reason separately from the structural edges.
			internal void AddNode(Quest quest)
			{
				if (directory != null) nodes.Add(quest.Key);
				if (quest.Unknown)
				{
					var item = new Record { ["quest"] = quest.Key, ["reason"] = quest.Reason };
					var first = quest.FirstReference;
					if (first != null)
					{
						item["from"] = first.From.Key + "." + first.Field;
						if (directory != null) item["edge"] = first.Index;
					}
					unresolved.Add(item);
				}
			}

			// Keep dependent quests out of the proof of the root cause.
			internal void Downstream(Quest quest) => downstream.Add(quest.Key);

			internal void AddEdge(Edge edge, string container)
			{
				if (directory == null) return;
				edge.Index = edges.Count;
				edges.Add(new Record
				{
					["from"] = edge.From.Key,
					["type"] = "Prerequisite",
					["to"] = edge.To.Key,
					["origin"] = "ParserDB",
					["field"] = edge.Field,
					["container"] = container,
				});
			}

			// Edge indexes are local to this snapshot. Preserve original slot counts,
			// even where the target can be exempt or the threshold is invalid.
			internal void AddRule(Quest quest, Rule rule, int start)
			{
				if (directory == null) return;
				var inputs = quest.Inputs.Skip(start).ToArray();
				rules.Add(new Record
				{
					["quest"] = quest.Key,
					["k"] = rule.InvalidThreshold ?? rule.Required,
					["container"] = rule.Container,
					["breadcrumb"] = rule.Breadcrumb,
					["slots"] = rule.Slots,
					["conditions"] = rule.Conditions,
					// Inputs are sorted solver edges. Origins retain the resolved
					// field order, invalid slots and any separate faction threshold.
					["origins"] = rule.Origins.Select(origin => new Record
					{
						["container"] = origin.Container,
						["field"] = origin.Field,
						["thresholdField"] = origin.ThresholdField,
						["sources"] = origin.Sources,
					}).ToArray(),
					["inputs"] = inputs.Select(e => e.Index).ToArray(),
					["exempt"] = inputs.Where(e => e.To.Exempt).Select(e => e.Index).ToArray(),
					["filtered"] = inputs.Where(e => e.To.Filtered).Select(e => e.Index).ToArray(),
					["conditional"] = inputs.Where(e => !e.To.Exempt && e.To.Conditional).Select(e => e.Index).ToArray(),
				});
			}

			internal void AddComponent(List<Quest> group)
			{
				if (directory != null) components.Add(group.Select(q => q.Key).ToArray());
			}

			internal Record Finding(string code, Quest quest, string detail, bool error = false)
			{
				HasErrors |= error;
				var finding = new Record
				{
					["code"] = code,
					["quest"] = quest.Key,
					["severity"] = error ? "error" : code == "satisfiable-cycle" ? "info" : "warning",
					["message"] = $"{code} {quest.Key} {detail}",
				};
				findings.Add(finding);
				return finding;
			}

			// A path witnesses structure. Only the deficits for every member of a
			// closed group prove a blockage. Keep the full proof in the JSON file.
			internal void Cycle(string code, List<Quest> group, List<Edge> path, long[] deficits = null,
				Dictionary<Quest, int> ready = null)
			{
				string detail = string.Join(" -> ", path.Take(12).Select(e => e.From.Id)) +
					(path.Count > 12 ? " -> ... (path shortened)" : " -> " + path[0].From.Id);
				detail += $" via {path[0].Field} ({group.Count} {(group.Count == 1 ? "quest" : "quests")}).";
				Edge[] counted = null;
				Quest entry = null;
				if (deficits != null)
				{
					detail += " Even with all outside sources, " +
						string.Join(", ", group.Take(12).Select((q, i) => $"{q.Id} needs {deficits[i]} of {q.Rules[0].Required}")) +
						(group.Count > 12 ? ", ..." : ".");
				}
				else if (code == "satisfiable-cycle")
				{
					entry = group.OrderBy(q => ready[q]).First();
					counted = entry.Inputs.Where(e => e.To.Exempt ||
						(ready.TryGetValue(e.To, out int rank) && rank < ready[entry])).ToArray();
					detail += $" Entry {entry.Id} needs {entry.Rules[0].Required} of {entry.Inputs.Count}.";
					if (counted.Length != 0)
						detail += " Counted: " + string.Join(", ", counted.Take(12).Select(e =>
							e.To.Id + (e.To.Filtered ? " (faction filter)" : e.To.Exempt ? " (breadcrumb)" : ""))) +
							(counted.Length > 12 ? ", ..." : ".");
				}
				else if (code == "conditional-cycle")
				{
					var uncertain = group.SelectMany(q => q.Inputs).Select(e => e.To)
						.FirstOrDefault(q => q.Unknown || q.Conditional);
					detail += uncertain == null ? " Check the upstream conditions."
						: $" Review {uncertain.Id} ({(uncertain.Unknown ? uncertain.Reason : uncertain.Rules[0].Conditions)}).";
				}
				var finding = Finding(code, path[0].From, detail, deficits != null);
				if (directory == null) return;
				finding["cycleEdges"] = path.Select(e => e.Index).ToArray();
				finding["members"] = group.Select(q => q.Key).ToArray();
				if (deficits != null) finding["deficits"] = deficits;
				if (entry != null)
				{
					finding["entry"] = entry.Key;
					finding["counted"] = counted.Select(e => e.Index).ToArray();
				}
			}

			// Emit reports even when the analysis found an error. Never serialize
			// live Parser dictionaries, recursive g links, timestamps or local paths.
			internal void Finish(bool complete)
			{
				var ordered = findings.OrderBy(f => (string)f["message"], StringComparer.Ordinal).ToArray();
				string summary = $"{ordered.Length} {(ordered.Length == 1 ? "finding" : "findings")}, " +
					$"{unresolved.Count} unresolved, {downstream.Count} downstream.";
				if (!complete) summary = "Incomplete analysis. " + summary;
				log($"Quest prerequisites [{database}, {phase}]: {summary}");
				foreach (var finding in ordered)
					log($"  {finding["severity"]}: {finding["message"]}");
				foreach (var item in unresolved.Take(10))
					log($"  review: {item["quest"]} ({item["reason"]})" +
						(item.TryGetValue("from", out object from) ? " via " + from : ""));
				if (unresolved.Count > 10) log("  Use debug-nolog for all unresolved quests.");
				if (downstream.Count != 0) log("  Waiting downstream: " + string.Join(", ", downstream.Take(10)));
				if (directory == null) return;

				var dump = new Record
				{
					["schemaVersion"] = 1,
					["kind"] = "parserGraph",
					["dbRootFolder"] = database,
					["phase"] = phase,
					["dataRevision"] = null,
					["view"] = "prerequisites",
					["mode"] = "Full",
					["complete"] = complete,
					["nodes"] = nodes,
					["edges"] = edges,
					["requirements"] = rules,
					["unresolved"] = unresolved,
					["downstream"] = downstream,
					["components"] = components.OrderBy(group => group[0], StringComparer.Ordinal).ToArray(),
					["findings"] = ordered,
				};
				Directory.CreateDirectory(directory);
				File.WriteAllText(Path.Combine(directory, "prerequisites.json"), ToolJson.Data.Serialize(dump));
				var text = new StringBuilder($"# Quest prerequisites ({database}, {phase})\n\n");
				text.Append(summary).Append("\n");
				if (downstream.Count != 0) text.Append("\nWaiting downstream: ").Append(string.Join(", ", downstream)).Append("\n");
				foreach (var finding in ordered)
				{
					text.Append($"\n## {finding["severity"]} · {finding["quest"]}\n\n{finding["message"]}\n");
					if (!finding.TryGetValue("cycleEdges", out object ids) || ((int[])ids).Length > 12) continue;
					text.Append("\n```mermaid\nflowchart LR\n");
					foreach (int i in (int[])ids)
					{
						var edge = edges[i];
						text.Append($"    {MermaidNode(edge["from"])} -->|Prerequisite| {MermaidNode(edge["to"])}\n");
					}
					text.Append("```\n");
				}
				if (unresolved.Count > 0)
				{
					text.Append("\n## Unresolved inputs\n\n");
					foreach (var item in unresolved)
					{
						text.Append($"- {item["quest"]} ({item["reason"]})");
						if (item.TryGetValue("from", out object from)) text.Append(" via ").Append(from);
						text.Append("\n");
					}
				}
				File.WriteAllText(Path.Combine(directory, "prerequisites.md"), text.ToString());
			}

			// Keys contain only typed numeric quest IDs and the faction enum.
			private static string MermaidNode(object key) =>
				((string)key).Replace(':', '_') + "[\"" + key + "\"]";
		}
	}
}
