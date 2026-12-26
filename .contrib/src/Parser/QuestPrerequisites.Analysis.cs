using System;
using System.Collections.Generic;
using System.Linq;

namespace ATT
{
	/// <summary>
	/// Two independent questions: where does a path repeat, and can the quests
	/// reach their thresholds without assuming a member of that cycle is done?
	/// </summary>
	internal sealed partial class QuestPrerequisites
	{
		private void Analyze()
		{
			// Resolve forward references only after reading every container. Missing
			// IDs get private placeholders so even their edges have valid endpoints.
			foreach (var quest in quests.Values.ToArray())
			{
				foreach (var rule in quest.Rules.OrderBy(r => r.Container, StringComparer.Ordinal)
					.ThenBy(r => r.Field, StringComparer.Ordinal).ThenBy(r => r.Required)
					.ThenBy(r => r.Breadcrumb).ThenBy(r => r.Conditions, StringComparer.Ordinal)
					.ThenBy(r => r.Slots).ThenBy(r => r.Malformed).ThenBy(r => r.InvalidThreshold?.ToString(), StringComparer.Ordinal)
					.ThenBy(r => string.Join(",", r.Sources), StringComparer.Ordinal))
				{
					int start = quest.Inputs.Count;
					foreach (long id in rule.Sources)
					{
						var source = GetQuest(id);
						// A definition for this faction always takes precedence over
						// another occurrence with an incompatible race filter.
						source.Filtered = source.Rules.Count == 0 && excluded.Contains(id);
						var edge = new Edge { From = quest, To = source, Field = rule.Field };
						if (source.FirstReference == null) source.FirstReference = edge;
						quest.Inputs.Add(edge);
						report.AddEdge(edge, rule.Container);
					}
					report.AddRule(quest, rule, start);
				}
			}
			foreach (var quest in quests.Values) report.AddNode(quest);

			var ready = Solve(quests.Values, false);
			var possible = Solve(quests.Values, true);
			var blockers = FindBlockers(possible);
			foreach (var quest in quests.Values)
			{
				if (!quest.Filtered && !possible.ContainsKey(quest) && !blockers.Contains(quest))
					report.Downstream(quest);
			}

			// Structural SCCs retain optional inputs, including self-links. A
			// satisfied component still makes a useful fixture for the UI.
			foreach (var group in Components(quests.Values, q => true))
			{
				report.AddComponent(group);
				if (!Cyclic(group) || group.Any(blockers.Contains)) continue;
				string code = group.All(ready.ContainsKey) ? "satisfiable-cycle"
					: group.All(possible.ContainsKey) ? "conditional-cycle" : "downstream-cycle";
				report.Cycle(code, group, Witness(group), ready: ready);
			}
		}

		// Certify a cycle only if EVERY member falls short even after granting
		// every outside slot. An external blocker can hide a smaller closed cycle
		// within the same SCC. Remove newly reachable members and check it again.
		private HashSet<Quest> FindBlockers(Dictionary<Quest, int> possible)
		{
			var blockers = new HashSet<Quest>();
			var candidates = new Queue<List<Quest>>(Components(quests.Values,
				q => !possible.ContainsKey(q) && !q.Exempt && !q.Conditional).Where(Cyclic));
			while (candidates.Count != 0)
			{
				var group = candidates.Dequeue();
				var members = new HashSet<Quest>(group);
				var deficits = group.Select(q => q.Rules[0].Required -
					q.Inputs.Count(e => !members.Contains(e.To))).ToArray();
				if (deficits.All(d => d > 0))
				{
					blockers.UnionWith(group);
					report.Cycle("blocked-cycle", group, Witness(group), deficits);
					continue;
				}

				members.ExceptWith(Solve(group, true, members).Keys);
				foreach (var smaller in Components(group, members.Contains).Where(Cyclic))
					candidates.Enqueue(smaller);
			}
			return blockers;
		}

		/// <summary>
		/// Least fixed point. A breadcrumb pays one slot in the consumer, never the
		/// source's own requirements. Index only slots still waiting for completion
		/// so a subsequently reached breadcrumb cannot be counted a second time.
		/// </summary>
		private Dictionary<Quest, int> Solve(IEnumerable<Quest> scope, bool optimistic, HashSet<Quest> members = null)
		{
			var remaining = new Dictionary<Quest, long>();
			var dependents = new Dictionary<Quest, List<Quest>>();
			var queue = new Queue<Quest>();
			foreach (var quest in scope)
			{
				if (quest.Filtered) continue;
				if (quest.Unknown)
				{
					if (optimistic) queue.Enqueue(quest);
					continue;
				}

				long needed = quest.Rules[0].Required;
				foreach (var edge in quest.Inputs)
				{
					var source = edge.To;
					if (source.Exempt || (optimistic && source.Conditional) || (members != null && !members.Contains(source)))
					{
						needed--;
						continue;
					}
					if (!dependents.TryGetValue(source, out var consumers))
						dependents.Add(source, consumers = new List<Quest>());
					consumers.Add(quest);
				}
				remaining.Add(quest, needed);
				if (needed <= 0) queue.Enqueue(quest);
			}

			// The dequeue order is a constructive proof of the first entry into
			// a satisfiable cycle, even when another apparent entry is unresolved.
			var reached = new Dictionary<Quest, int>();
			while (queue.Count > 0)
			{
				var source = queue.Dequeue();
				reached.Add(source, reached.Count);
				if (!dependents.TryGetValue(source, out var consumers)) continue;
				foreach (var quest in consumers)
					if (--remaining[quest] == 0) queue.Enqueue(quest);
			}
			return reached;
		}

		/// <summary>
		/// Iterative Tarjan traversal over the selected quest IDs. A frame remembers
		/// the next input to examine when its child finishes. Long chains do not
		/// consume the process stack. The SCC pass visits each vertex and edge once.
		/// </summary>
		private static IEnumerable<List<Quest>> Components(IEnumerable<Quest> roots, Func<Quest, bool> include)
		{
			var index = new Dictionary<Quest, int>();
			var low = new Dictionary<Quest, int>();
			var active = new HashSet<Quest>();
			var pending = new Stack<Quest>();
			var frames = new Stack<(Quest Quest, int Next)>();
			void Enter(Quest quest)
			{
				low[quest] = index[quest] = index.Count;
				pending.Push(quest);
				active.Add(quest);
				frames.Push((quest, 0));
			}

			foreach (var root in roots)
			{
				if (!include(root) || index.ContainsKey(root)) continue;
				Enter(root);
				while (frames.Count > 0)
				{
					var frame = frames.Pop();
					var quest = frame.Quest;
					if (frame.Next < quest.Inputs.Count)
					{
						frames.Push((quest, frame.Next + 1));
						var target = quest.Inputs[frame.Next].To;
						if (!include(target)) continue;
						if (!index.ContainsKey(target)) Enter(target);
						else if (active.Contains(target)) low[quest] = Math.Min(low[quest], index[target]);
						continue;
					}

					if (frames.Count > 0)
					{
						var parent = frames.Peek().Quest;
						low[parent] = Math.Min(low[parent], low[quest]);
					}
					if (low[quest] != index[quest]) continue;
					var group = new List<Quest>();
					Quest member;
					do
					{
						member = pending.Pop();
						active.Remove(member);
						group.Add(member);
					}
					while (member != quest);
					group.Sort((a, b) => a.Id.CompareTo(b.Id));
					yield return group;
				}
			}
		}

		private static bool Cyclic(List<Quest> group) =>
			group.Count > 1 || group[0].Inputs.Any(e => e.To == group[0]);

		// Every member has an internal successor. Follow one until a node repeats,
		// then drop the prefix so the report shows a closed path of real edges.
		private static List<Edge> Witness(List<Quest> group)
		{
			var members = new HashSet<Quest>(group);
			var visited = new Dictionary<Quest, int>();
			var path = new List<Edge>();
			var quest = group[0];
			while (!visited.ContainsKey(quest))
			{
				visited.Add(quest, path.Count);
				var edge = quest.Inputs.First(e => members.Contains(e.To));
				path.Add(edge);
				quest = edge.To;
			}
			return path.GetRange(visited[quest], path.Count - visited[quest]);
		}
	}
}
