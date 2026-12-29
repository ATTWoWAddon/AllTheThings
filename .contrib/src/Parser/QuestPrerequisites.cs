using ATT.FieldTypes;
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

		// An equivalent rule can come from several containers and spellings.
		// Preserve each resolved list before removing invalid IDs and sorting.
		private sealed class Origin
		{
			internal string Container;
			internal string Field;
			internal string ThresholdField;
			internal object[] Sources;

			internal bool SameAs(Origin other) => Container == other.Container && Field == other.Field &&
				ThresholdField == other.ThresholdField && Sources.SequenceEqual(other.Sources);
		}

		// Keep conflicting definitions distinct. Equivalent definitions contribute
		// one set of inputs, with a stable representative for the edge labels.
		private sealed class Rule
		{
			internal readonly List<Origin> Origins = new List<Origin>();
			internal string Container => Origins[0].Container;
			internal string Field => Origins[0].Field;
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
		/// Follow only g and the selected faction's children. Below an excluded
		/// parent, collect explicit exclusions without importing any quest rules.
		/// Use the exporter's primary type so a tracked NPC's questID cannot donate
		/// the NPC's unlock conditions to the quest itself.
		/// </summary>
		private void ReadContainers(IDictionary<string, List<object>> containers)
		{
			string variant = faction == Faction.Alliance ? "aqd" : "hqd";
			var seen = new HashSet<Data>();
			// A shared row reached through a hidden parent must still contribute
			// its rules when reached through a visible path. Each mode also has
			// to terminate on cyclic g tables.
			var seenHidden = new HashSet<Data>();
			var pending = new Stack<(Data Row, bool Hidden)>();
			void PushChildren(IEnumerable<object> children, bool hidden)
			{
				foreach (var child in children)
					if (child is Data row) pending.Push((row, hidden));
			}

			foreach (var container in containers.OrderBy(pair => pair.Key, StringComparer.Ordinal))
			{
				// A shared table still provides evidence in each named container.
				seen.Clear();
				PushChildren(container.Value, false);
				while (pending.Count != 0)
				{
					var (row, hidden) = pending.Pop();
					if (!(hidden ? seenHidden : seen).Add(row)) continue;
					row.TryGetValue(variant, out Data specific);
					bool filtered = Value(row, specific, "r").TryConvert(out long side) &&
						(side == 1 || side == 2) && side != (long)faction;
					if (!filtered && Value(row, specific, "races") is List<object> races && races.Count > 0)
						filtered = races.All(r => r.TryConvert(out long race) && otherRaces.Contains(race));
					if (row.TryGetValue("g", out List<object> children)) PushChildren(children, hidden || filtered);
					if (specific != null && specific.TryGetValue("g", out List<object> extra)) PushChildren(extra, hidden || filtered);

					// A parent's faction alone never proves a child is exempt.
					if (hidden && !filtered) continue;

					// The resolved constructor list also includes config-defined aliases
					// such as hqt. Do not maintain a separate list of quest shortcuts.
					if (!Export.ObjectData.TryGetMostSignificantObjectType(row, out var type, out var key) ||
						(type.ObjectType != "questID" && type.ConvertedKey != "questID") ||
						!PositiveId(key, out long id)) continue;

					if (filtered) excluded.Add(id);
					else ReadRule(GetQuest(id), row, specific, variant, container.Key);
				}
			}

			// Origins are independent of traversal order. An edge uses the first
			// spelling, while diagnostics retain all the contributing fields.
			foreach (var quest in quests.Values)
				foreach (var rule in quest.Rules)
				{
					if (rule.Origins.Count > 1)
						rule.Origins.Sort((a, b) =>
						{
							int order = string.CompareOrdinal(a.Container, b.Container);
							if (order == 0) order = string.CompareOrdinal(a.Field, b.Field);
							if (order == 0) order = string.CompareOrdinal(a.ThresholdField, b.ThresholdField);
							return order != 0 ? order : string.CompareOrdinal(
								ToolJson.Data.Serialize(a.Sources), ToolJson.Data.Serialize(b.Sources));
						});
					report.CheckRule(quest, rule);
				}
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
			// Check Lua doubles before decimal conversion can round a small
			// fraction away. An integer-valued float such as 1.0 is valid.
			if (raw is double d) return d == Math.Truncate(d) && d.TryConvert(out value);
			if (raw is float f) return f == Math.Truncate(f) && f.TryConvert(out value);
			return !(raw is bool || raw is string) && raw.TryConvert(out decimal number) &&
				number == decimal.Truncate(number) && number.TryConvert(out value);
		}

		private static bool PositiveId(object raw, out long id) => Integer(raw, out id) && id > 0;

		// Lua imports already report CurrentFileName. Include the parallel JSON
		// worker's source on the error line so interleaved logs stay unambiguous.
		private static void InputError(string message) =>
			Framework.LogError(Program.QuestJsonSource == null ? message : $"{message} ({Program.QuestJsonSource})");

		// Check aliases that can change the quest graph, including fields
		// that hold nested rules. Singular sourceQuest is a separate input
		// that the ordinary array merger combines with sourceQuests.
		internal static bool IsQuestInput(string field) =>
			field is "sourceQuests" or "sqreq" or "questIDA" or "questIDH" or
				"aqd" or "hqd" or "g" or "altQuests" or "lc" or "c";

		// Compare the same list that MergeUniqueIntegerArrayData will see.
		// A single sourceQuestID also denotes a one-entry list inside aqd/hqd.
		private static object LuaAliasValue(object key, object value) =>
			key is "sourceQuests" ? Framework.Objects.CompressToList(value) ?? new List<object> { value } : value;

		// A faction override can contain more tables. Compare their keys
		// independent of enumeration order, but preserve order within lists.
		private static bool SameLuaValue(object left, object right)
		{
			if (Equals(left, right)) return true;
			if (left is List<object> a && right is List<object> b)
				return a.Count == b.Count && a.Zip(b, SameLuaValue).All(equal => equal);
			if (left is System.Collections.IDictionary x && right is System.Collections.IDictionary y)
				return x.Count == y.Count && x.Keys.Cast<object>().All(k =>
					y.Contains(k) && SameLuaValue(LuaAliasValue(k, x[k]), LuaAliasValue(k, y[k])));
			// Lua can represent the same integer as 31 or 31.0. Never
			// coerce a string, boolean or fractional value for comparison.
			return left is int or long or double && right is int or long or double &&
				Integer(left, out long l) && Integer(right, out long r) && l == r;
		}

		// Validate both operands before comparing them so an invalid ID
		// cannot disappear behind a second spelling of the same field.
		private static bool CheckLuaPair(string field, string first, object left, string second, object right)
		{
			if (field == "sqreq") return ValidateThresholdAliases(left, right);
			if (field == "sourceQuests" || field == "questIDA" || field == "questIDH")
			{
				left = LuaAliasValue(field, left);
				right = LuaAliasValue(field, right);
				bool Valid(object value) => field == "sourceQuests"
					? value is List<object> ids && ids.All(id => PositiveId(id, out _))
					: PositiveId(value, out _);
				if (!Valid(left) || !Valid(right))
				{
					InputError($"invalid-quest-id: {first} and {second} require positive integer IDs.");
					return false;
				}
			}
			if (SameLuaValue(left, right)) return true;
			InputError($"conflicting-aliases: {first} and {second} specify different values for {field}.");
			return false;
		}

		// Prefer the canonical spelling, then compare the remaining names
		// in a fixed order. A conflicting group must never supply a winner.
		internal static void MergeLuaAliases(Data row, List<(string Field, string Name, object Value)> aliases)
		{
			foreach (var group in aliases.OrderBy(a => a.Name, StringComparer.Ordinal).GroupBy(a => a.Field))
			{
				string field = group.Key, first = field;
				if (!row.TryGetValue(field, out object value))
				{
					var alias = group.First();
					first = alias.Name;
					value = alias.Value;
				}
				bool valid = true;
				foreach (var alias in group)
				{
					if (alias.Name == first) continue;
					valid &= CheckLuaPair(field, first, value, alias.Name, alias.Value);
				}
				if (valid) row[field] = value;
				else row.Remove(field);
			}
		}

		// Both names refer to the same slot within a single record. Compare
		// integer values so equivalent spellings such as 1 and 1.0 agree.
		private static bool ValidateThresholdAliases(object shortValue, object longValue)
		{
			if (Integer(shortValue, out long a) && Integer(longValue, out long b) && a >= 0 && a == b) return true;

			InputError($"invalid-threshold: sqreq={ToolJson.Data.Serialize(SourceValue(shortValue))} and " +
				$"sourceQuestNumRequired={ToolJson.Data.Serialize(SourceValue(longValue))} must be the same nonnegative integer.");
			return false;
		}

		// Only the freshly decoded JSON tree has both original spellings and
		// separate scopes for parents, children and faction overrides. Once
		// Merge splits a quest or iterates individual fields that evidence is
		// lost. Normalize the temporary records before any of them are merged.
		internal static bool NormalizeJsonThresholds(object value)
		{
			if (value is List<object> list) return list.All(NormalizeJsonThresholds);
			if (!(value is Data row)) return true;
			if (row.TryGetValue("sourceQuestNumRequired", out object longValue))
			{
				if (row.TryGetValue("sqreq", out object shortValue) &&
					!ValidateThresholdAliases(shortValue, longValue)) return false;
				row.Remove("sourceQuestNumRequired");
				row["sqreq"] = longValue;
			}
			return row.Values.All(NormalizeJsonThresholds);
		}

		// Standalone imports check the actual value before a merge can round
		// it, turn a boolean into an ID or discard a duplicate. Only the final
		// graph knows the number of prerequisites for the upper bound on k.
		internal static bool ValidateInputNumber(string field, object raw)
		{
			bool threshold = field == "sqreq";
			if (threshold ? Integer(raw, out long count) && count >= 0 : PositiveId(raw, out _)) return true;

			string code = threshold ? "invalid-threshold" : "invalid-quest-id";
			string expected = threshold ? "a nonnegative integer" : "a positive integer";
			InputError($"{code}: {field}={ToolJson.Data.Serialize(SourceValue(raw))} requires {expected}.");
			return false;
		}

		// These fields can let a character skip a source. A field's presence
		// alone never proves that the character has actually met its condition.
		private static readonly string[] ConditionalFields = { "altQuests", "lockCriteria", "c", "races" };

		// The Parser maps lockCriteria to lc and merges it into a field with
		// a backlink to its owner. Read only its flat export. A faction's
		// explicit spelling replaces either spelling on the shared record.
		private static object ConditionValue(Data row, Data specific, string field)
		{
			if (field != "lockCriteria") return Value(row, specific, field);
			var owner = specific != null && (specific.ContainsKey("lc") || specific.ContainsKey(field)) ? specific : row;
			if (!owner.TryGetValue("lc", out object value)) owner.TryGetValue(field, out value);
			if (value is LockCriteria criteria) return criteria.HasData ? criteria.AsExportType() : null;
			return value;
		}

		// Record only the scalar arguments of these known fields. Other Parser
		// tables can contain parent pointers and cannot safely enter a dump.
		private static string Condition(string field, object value)
		{
			string Scalar(object item) => item is IConvertible ? Convert.ToString(item, CultureInfo.InvariantCulture) : "?";
			return field + "=" + (value is List<object> items ? "[" + string.Join(",", items.Select(Scalar)) + "]" : Scalar(value));
		}

		// Malformed slots can themselves be Parser tables with parent links.
		// Keep scalar evidence, but never walk those tables or emit NaN as JSON.
		private static object SourceValue(object value)
		{
			if (value is double d && (double.IsNaN(d) || double.IsInfinity(d)) ||
				value is float f && (float.IsNaN(f) || float.IsInfinity(f))) return "<invalid>";
			return value == null || value is IConvertible ? value : "<invalid>";
		}

		private static void ReadRule(Quest quest, Data row, Data specific, string variant, string container)
		{
			bool replaces = specific != null && (specific.ContainsKey("sourceQuest") || specific.ContainsKey("sourceQuests"));
			var owner = replaces ? specific : row;
			var sources = new List<long>();
			bool malformed = false;
			object[] original = Array.Empty<object>();
			bool plural = owner.TryGetValue("sourceQuests", out object many);
			if (plural)
			{
				if (many is List<object> list)
					original = list.Select(SourceValue).ToArray();
				else malformed = true;
			}
			else if (owner.TryGetValue("sourceQuest", out object one))
				original = new[] { SourceValue(one) };

			foreach (var item in original)
			{
				if (PositiveId(item, out long source)) sources.Add(source);
				else malformed = true;
			}

			// Sort a private list for stable witnesses. Never sort the Parser list.
			sources.Sort();
			var threshold = Value(row, specific, "sqreq");
			long required = original.Length;
			bool badCount = threshold != null &&
				(!Integer(threshold, out required) || required < 0 || required > original.Length);
			var origin = new Origin
			{
				Container = container,
				Field = plural || owner.ContainsKey("sourceQuest")
					? (replaces ? variant + "." : "") + (plural ? "sourceQuests" : "sourceQuest") : null,
				ThresholdField = threshold == null ? null : specific != null && specific.ContainsKey("sqreq")
					? variant + ".sqreq" : "sqreq",
				Sources = original,
			};
			var rule = new Rule
			{
				Sources = sources.ToArray(),
				Required = required,
				// Never pass a malformed nested table to the flat diagnostic serializer.
				InvalidThreshold = badCount ? (Integer(threshold, out long count) ? (object)count :
					threshold is IConvertible ? Convert.ToString(threshold, CultureInfo.InvariantCulture) : "<invalid>") : null,
				Breadcrumb = Value(row, specific, "isBreadcrumb").TryConvert(out bool breadcrumb) && breadcrumb,
				Conditions = string.Join(", ", ConditionalFields.Select(f => (Field: f, Value: ConditionValue(row, specific, f)))
					.Where(c => c.Value != null).Select(c => Condition(c.Field, c.Value))),
				Malformed = malformed,
				Slots = original.Length,
			};
			var same = quest.Rules.FirstOrDefault(rule.SameAs);
			if (same == null)
			{
				rule.Origins.Add(origin);
				quest.Rules.Add(rule);
			}
			else if (!same.Origins.Any(origin.SameAs)) same.Origins.Add(origin);
		}
	}
}
