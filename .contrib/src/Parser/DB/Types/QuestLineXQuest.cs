namespace ATT.DB.Types
{
	/// <summary>
	/// The quests of a Quest Line, in order.
	/// https://wago.tools/db2/QuestLineXQuest
	/// </summary>
	[DataModule]
	public class QuestLineXQuest : IDBType, IWagoQuestID
	{
		public long ID { get; set; }
		public long QuestLineID { get; set; }
		public long QuestID { get; set; }
		public long OrderIndex { get; set; }
		public long Flags { get; set; }
	}
}
