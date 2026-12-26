using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using Data = System.Collections.Generic.IDictionary<string, object>;

namespace ATT
{
	/// <summary>
	/// Project the final Parser containers into private quest graphs. Only the checker
	/// owns the nodes, edges and counters. Nothing is added to the export records.
	/// </summary>
	internal sealed partial class QuestPrerequisites
	{
		// ATT encodes Horde as r=1 and Alliance as r=2 in the resolved records.
		private enum Faction { Horde = 1, Alliance = 2 }

		private readonly Faction faction;
		private readonly SortedDictionary<long, Quest> quests = new SortedDictionary<long, Quest>();
		private readonly Report report;
		private readonly HashSet<long> excluded = new HashSet<long>();
		private readonly HashSet<long> otherRaces = new HashSet<long>();

		private QuestPrerequisites(Faction faction, Report report)
		{
			this.faction = faction;
			this.report = report;
			// Only exclude races known to belong exclusively to the opposite side of
			// this build. Neutral or unknown races must not grant a free slot.
			var own = faction == Faction.Alliance ? Framework.ALLIANCE_ONLY : Framework.HORDE_ONLY;
			var other = faction == Faction.Alliance ? Framework.HORDE_ONLY : Framework.ALLIANCE_ONLY;
			if (own != null && other != null)
				otherRaces.UnionWith(other.Except(own).OfType<long>());
		}

		/// <summary>
		/// Interactive builds check local errors. Automated, standalone and debug
		/// runs also check reachability. Only debug runs request diagnostic files.
		/// The return value lets the caller decide whether errors block its operation.
		/// </summary>
		internal static bool Check(IDictionary<string, List<object>> containers, string database,
			string phase, bool full, string debugRoot, Action<string> log)
		{
			Export.Initialize();
			var report = new Report(database, phase, debugRoot, log);
			bool complete = false;
			try
			{
				foreach (var faction in new[] { Faction.Alliance, Faction.Horde })
				{
					var graph = new QuestPrerequisites(faction, report);
					graph.ReadContainers(containers);
					if (full || debugRoot != null) graph.Analyze();
				}
				complete = true;
			}
			finally
			{
				// A partial dump must never masquerade as a successful analysis.
				report.Finish(complete);
			}
			return !report.HasErrors;
		}

		// Keep conflicting definitions distinct. Combining their inputs or accepting
		// the first occurrence could manufacture a new requirement or hide a cycle.
		private sealed class Rule
		{
			internal string Container;
			internal string Field;
			internal long[] Sources;
			internal long Required;
			internal object InvalidThreshold;
			internal bool Breadcrumb;
			internal string Conditions;
			internal bool Conditional => Conditions.Length != 0;
			internal int Slots;
			internal bool Malformed;
			internal bool Invalid => Malformed || InvalidThreshold != null;

			internal bool SameAs(Rule other) =>
				Required == other.Required && Equals(InvalidThreshold, other.InvalidThreshold) && Breadcrumb == other.Breadcrumb &&
				Conditions == other.Conditions && Malformed == other.Malformed && Slots == other.Slots &&
				Sources.SequenceEqual(other.Sources);
		}

		private sealed class Quest
		{
			internal readonly long Id;
			internal readonly string Key;
			internal readonly List<Rule> Rules = new List<Rule>();
			internal readonly List<Edge> Inputs = new List<Edge>();
			internal Edge FirstReference;

			internal Quest(long id, Faction faction)
			{
				Id = id;
				Key = "questID:" + id.ToString(CultureInfo.InvariantCulture) + ":faction:" + faction;
			}

			// Missing, inconsistent and invalid records may only supply an entry in
			// the optimistic pass. They can never prove a mandatory dependency.
			internal bool Filtered;
			internal bool Unknown => !Filtered && (Rules.Count != 1 || Rules[0].Invalid);
			internal string Reason => Rules.Count == 0 ? "missing" : Rules.Count > 1 ? "conflict" : "invalid";
			internal bool Exempt => Filtered || (!Unknown && Rules[0].Breadcrumb);
			internal bool Conditional => !Filtered && !Unknown && Rules[0].Conditional;
		}

		private sealed class Edge
		{
			internal Quest From;
			internal Quest To;
			internal int Index;
			internal string Field;
		}

		private Quest GetQuest(long id)
		{
			if (!quests.TryGetValue(id, out Quest quest))
			{
				quest = new Quest(id, faction);
				quests.Add(id, quest);
			}
			return quest;
		}

		/// <summary>
		/// Follow only g and the selected faction's children. A visited set handles
		/// shared tables without following parent pointers or recursing on the stack.
		/// Use the exporter's primary type so a tracked NPC's questID cannot donate
		/// the NPC's unlock conditions to the quest itself.
		/// </summary>
		private void ReadContainers(IDictionary<string, List<object>> containers)
		{
			string variant = faction == Faction.Alliance ? "aqd" : "hqd";
			var seen = new HashSet<Data>();
			var pending = new Stack<Data>();
			void PushChildren(IEnumerable<object> children)
			{
				foreach (var child in children)
					if (child is Data row) pending.Push(row);
			}

			foreach (var container in containers.OrderBy(pair => pair.Key, StringComparer.Ordinal))
			{
				PushChildren(container.Value);
				while (pending.Count != 0)
				{
					var row = pending.Pop();
					if (!seen.Add(row)) continue;
					row.TryGetValue(variant, out Data specific);
					bool filtered = Value(row, specific, "r").TryConvert(out long side) &&
						(side == 1 || side == 2) && side != (long)faction;
					if (!filtered && Value(row, specific, "races") is List<object> races && races.Count > 0)
						filtered = races.All(r => r.TryConvert(out long race) && otherRaces.Contains(race));
					if (!filtered)
					{
						if (row.TryGetValue("g", out List<object> children)) PushChildren(children);
						if (specific != null && specific.TryGetValue("g", out List<object> extra)) PushChildren(extra);
					}

					// The resolved constructor list also includes config-defined aliases
					// such as hqt. Do not maintain a separate list of quest shortcuts.
					if (!Export.ObjectData.TryGetMostSignificantObjectType(row, out var type, out var key) ||
						(type.ObjectType != "questID" && type.ConvertedKey != "questID") ||
						!PositiveId(key, out long id)) continue;

					if (filtered) excluded.Add(id);
					else ReadRule(GetQuest(id), row, specific, variant, container.Key);
				}
			}

			// Report the canonical copy even when identical rows were encountered
			// in a different order or used the singular spelling.
			foreach (var quest in quests.Values)
				foreach (var rule in quest.Rules)
					report.CheckRule(quest, rule);
		}

		// Faction-specific fields replace shared fields. Treat the singular and
		// plural spellings as one field so they can never be counted together.
		private static object Value(Data row, Data specific, string field)
		{
			if (specific != null && specific.TryGetValue(field, out object value)) return value;
			return row.TryGetValue(field, out object common) ? common : null;
		}

		// Convert.ChangeType rounds fractional IDs and treats booleans as 0 or 1.
		// Neither is a valid quest reference or a valid threshold.
		private static bool Integer(object raw, out long value)
		{
			value = 0;
			return !(raw is bool || raw is string) && raw.TryConvert(out decimal number) &&
				number == decimal.Truncate(number) && number.TryConvert(out value);
		}

		private static bool PositiveId(object raw, out long id) => Integer(raw, out id) && id > 0;

		// These fields can let a character skip a source. A field's presence
		// alone never proves that the character has actually met its condition.
		private static readonly string[] ConditionalFields = { "altQuests", "lockCriteria", "c", "races" };

		// Record only the scalar arguments of these known fields. Other Parser
		// tables can contain parent pointers and cannot safely enter a dump.
		private static string Condition(string field, object value)
		{
			string Scalar(object item) => item is IConvertible ? Convert.ToString(item, CultureInfo.InvariantCulture) : "?";
			return field + "=" + (value is List<object> items ? "[" + string.Join(",", items.Select(Scalar)) + "]" : Scalar(value));
		}

		private static void ReadRule(Quest quest, Data row, Data specific, string variant, string container)
		{
			bool replaces = specific != null && (specific.ContainsKey("sourceQuest") || specific.ContainsKey("sourceQuests"));
			var owner = replaces ? specific : row;
			var sources = new List<long>();
			bool malformed = false;
			int slots = 0;
			bool plural = owner.TryGetValue("sourceQuests", out object many);
			if (plural)
			{
				if (many is List<object> list)
				{
					slots = list.Count;
					foreach (var item in list)
					{
						if (PositiveId(item, out long source)) sources.Add(source);
						else malformed = true;
					}
				}
				else malformed = true;
			}
			else if (owner.TryGetValue("sourceQuest", out object one))
			{
				slots = 1;
				if (PositiveId(one, out long source)) sources.Add(source);
				else malformed = true;
			}

			// Sort a private list for stable witnesses. Never sort the Parser list.
			sources.Sort();
			var threshold = Value(row, specific, "sqreq");
			long required = slots;
			bool badCount = threshold != null &&
				(!Integer(threshold, out required) || required < 0 || required > slots);
			var rule = new Rule
			{
				Container = container,
				Field = (replaces ? variant + "." : "") + (plural ? "sourceQuests" : "sourceQuest"),
				Sources = sources.ToArray(),
				Required = required,
				// Never pass a malformed nested table to the flat diagnostic serializer.
				InvalidThreshold = badCount ? (Integer(threshold, out long original) ? (object)original :
					threshold is IConvertible ? Convert.ToString(threshold, CultureInfo.InvariantCulture) : "<invalid>") : null,
				Breadcrumb = Value(row, specific, "isBreadcrumb").TryConvert(out bool breadcrumb) && breadcrumb,
				Conditions = string.Join(", ", ConditionalFields.Where(f => Value(row, specific, f) != null)
					.Select(f => Condition(f, Value(row, specific, f)))),
				Malformed = malformed,
				Slots = slots,
			};
			var same = quest.Rules.FirstOrDefault(rule.SameAs);
			if (same == null) quest.Rules.Add(rule);
			else if (same.Container == container && string.CompareOrdinal(rule.Field, same.Field) < 0)
				same.Field = rule.Field;
		}
	}
}
