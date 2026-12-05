namespace ATT.DB.Types
{
	/// <summary>
	/// A Quest Line, shown as a "Storyline" on Wowhead.
	/// Headers created with a 'questLineID' take their localized text from Name_lang.
	/// https://wago.tools/db2/QuestLine
	/// </summary>
	[DataModule]
	public class QuestLine : IDBType
	{
		public long ID { get; set; }
		[Localize]
		public string Name_lang { get; set; }
		public string Description_lang { get; set; }
		public long CompletionPlayerConditionID { get; set; }
		public long Flags { get; set; }
		public long QuestID { get; set; }
		public long PlayerConditionID { get; set; }
	}
}
