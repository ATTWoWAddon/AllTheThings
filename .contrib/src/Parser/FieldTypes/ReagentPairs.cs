using System.Collections;
using System.Collections.Generic;
using static ATT.Framework;

namespace ATT.FieldTypes
{
	/// <summary>
	/// Packs the ReagentsDB for the compiled database. The source files stay readable, { [reagentItemID] = { [recipeID] = { craftedItemID, reagentCount } } },
	/// and the addon gets craftedItemID * 10000 + reagentCount for each pair, since a table for each of them costs a lot of memory.
	/// Keep this the same as app.PackReagent and app.UnpackReagent in src/base.lua.
	/// </summary>
	public static class ReagentPairs
	{
		private const long CountLimit = 10000;

		/// <summary>
		/// Returns the packed copy of a ReagentsDB. Pairs in another format are left out and logged as an error.
		/// </summary>
		public static object Pack(string name, object db)
		{
			// Emptied before a new harvest
			if (db is ICollection collection && collection.Count == 0) return db;

			var packed = new Dictionary<long, object>();
			if (!(db is Dictionary<long, object> reagents))
			{
				LogError($"Invalid Format for {name}: {db?.GetType()}");
				return packed;
			}

			foreach (var reagent in reagents)
			{
				if (!(reagent.Value is Dictionary<long, object> recipes))
				{
					LogError($"Invalid Format for {name} reagent {reagent.Key}: {ToJSON(reagent.Value)}");
					continue;
				}

				var packedRecipes = new Dictionary<long, object>();
				foreach (var recipe in recipes)
				{
					if (recipe.Value is List<object> pair && pair.Count == 2
						&& pair[0].TryConvert(out long craftedItemID) && pair[1].TryConvert(out long count)
						&& craftedItemID > 0 && count > 0 && count < CountLimit)
					{
						packedRecipes[recipe.Key] = craftedItemID * CountLimit + count;
						continue;
					}
					LogError($"Invalid Format for {name} reagent {reagent.Key}, recipe {recipe.Key}: {ToJSON(recipe.Value)}");
				}
				packed[reagent.Key] = packedRecipes;
			}
			return packed;
		}
	}
}
