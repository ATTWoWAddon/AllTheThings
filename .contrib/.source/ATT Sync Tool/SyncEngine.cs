using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Runtime.InteropServices;
using System.Text;
using Microsoft.Win32;
using Microsoft.Win32.SafeHandles;

namespace ATT
{
	/// <summary>
	/// One character record in one account's saved data.
	/// </summary>
	public sealed class CharacterRecord
	{
		public AccountFile Account { get; }
		/// <summary>The raw table key, which is the character's GUID in quotes.</summary>
		public string Key { get; }
		public LuaValue Data { get; }
		public string Name => Data.GetString("name") ?? Key.Trim('"');
		public string Realm => Data.GetString("realm") ?? "";
		/// <summary>The class token, such as PALADIN.</summary>
		public string Class => Data.GetString("class") ?? "";
		public long Level => Data.GetNumber("lvl");
		/// <summary>Unix time of the character's last session. Decides which copy is the newest.</summary>
		public long LastPlayed => Data.GetNumber("lastPlayed");
		/// <summary>The Forever ruleset, or null if ATT hasn't recorded one.</summary>
		public string Ruleset => Data.GetString("ruleset");

		/// <summary>
		/// Whether another account may receive this record. This follows ATT's in-game sync: the Warband Cache and
		/// ignored characters stay on their account. A record without a time is an unfinished placeholder.
		/// </summary>
		public bool CanShare => Data.IsTable && Data.Items.Count == 0
			&& Key.StartsWith("\"Player-", StringComparison.Ordinal)
			&& !Data.IsTrue("isWarbandCache") && !Data.IsTrue("ignored") && LastPlayed > 0;

		public CharacterRecord(AccountFile account, string key, LuaValue data)
		{
			Account = account;
			Key = key;
			Data = data;
		}
	}

	/// <summary>
	/// The AllTheThings.lua of one WoW account in one game version.
	/// </summary>
	public sealed class AccountFile
	{
		/// <summary>The game version folder, such as "_retail_". Data never crosses between two of these.</summary>
		public string Flavor { get; }
		/// <summary>The World of Warcraft folder that contains the game version folder.</summary>
		public string Root { get; }
		/// <summary>The folder name of the account.</summary>
		public string Name { get; }
		/// <summary>The real path of the file, with folder links resolved.</summary>
		public string FilePath { get; }
		/// <summary>The parsed file, or null if it couldn't be read.</summary>
		public LuaDocument Document { get; }
		/// <summary>Why the account can't take part, or null.</summary>
		public string Problem { get; }
		public IReadOnlyList<CharacterRecord> Characters { get; } = new CharacterRecord[0];

		/// <summary>
		/// Read and check one account's file. Problems are reported in <see cref="Problem"/>, never thrown.
		/// </summary>
		public AccountFile(string root, string flavor, string name, string filePath)
		{
			Root = root;
			Flavor = flavor;
			Name = name;
			FilePath = filePath;
			try
			{
				var document = new LuaDocument(LuaDocument.ByteEncoding.GetString(File.ReadAllBytes(filePath)));
				if (!document.Globals.TryGetValue(SyncEngine.CharacterVariable, out LuaValue characters) || !characters.IsTable)
				{
					Problem = "No ATT characters yet. Log in with this account once.";
					return;
				}
				if (characters.Items.Count > 0 || characters.Fields.Values.Any(value => !value.IsTable))
				{
					Problem = "The character list has an unknown format.";
					return;
				}
				Document = document;
				Characters = characters.Fields.Select(pair => new CharacterRecord(this, pair.Key, pair.Value)).ToList();
			}
			catch (Exception e) when (e is IOException || e is UnauthorizedAccessException || e is FormatException)
			{
				Problem = e.Message;
			}
		}
	}

	/// <summary>
	/// One character record that will be written to one account.
	/// </summary>
	public sealed class CharacterChange
	{
		public AccountFile Target { get; }
		/// <summary>The newest copy.</summary>
		public CharacterRecord Source { get; }
		/// <summary>The older copy the target has, or null if the character is new there.</summary>
		public CharacterRecord Existing { get; }

		public CharacterChange(AccountFile target, CharacterRecord source, CharacterRecord existing)
		{
			Target = target;
			Source = source;
			Existing = existing;
		}
	}

	/// <summary>
	/// Finds, combines and writes the characters that ATT saved on several accounts.
	///
	/// Only ATTCharacterData is changed. ATT rebuilds its account-wide data from the characters at login, so the
	/// result matches the in-game sync. Settings, windows and all other variables stay byte for byte the same.
	/// </summary>
	public static class SyncEngine
	{
		public const string CharacterVariable = "ATTCharacterData";
		private const string FileName = "AllTheThings.lua";
		private const string RestoredSuffix = " (restored)";
		private const string UndoneSuffix = " (before restore)";

		/// <summary>
		/// Fields that belong to the account that saved them, as in ATT's in-game sync. The receiving account keeps
		/// its own value or has none.
		/// </summary>
		private static readonly HashSet<string> AccountFields = new HashSet<string>
		{
			"\"ignored\"", "\"CustomCollects\"", "\"ArtifactRelicItemLevels\"", "\"gameAccountID\"",
			"\"__perf\"", "\"__perfscope\"",
		};

		/// <summary>The character's link name. ATT derives it again when it is missing.</summary>
		private const string DerivedField = "\"Identifier\"";

		#region Discovery
		/// <summary>
		/// Get the World of Warcraft folders from the registry. Battle.net adds an uninstall entry with the folder
		/// for each game version; older installations have their own key instead.
		/// </summary>
		/// <returns>The existing folders that contain game version folders, without duplicates.</returns>
		public static List<string> FindInstallations()
		{
			const string uninstall = @"SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall";
			var paths = new List<string>();
			using (var key = Registry.LocalMachine.OpenSubKey(uninstall))
			{
				foreach (var name in key?.GetSubKeyNames() ?? new string[0])
				{
					if (!name.StartsWith("World of Warcraft", StringComparison.OrdinalIgnoreCase)) continue;
					using (var entry = key.OpenSubKey(name)) paths.Add(entry?.GetValue("InstallLocation") as string);
				}
			}
			using (var key = Registry.LocalMachine.OpenSubKey(@"SOFTWARE\WOW6432Node\Blizzard Entertainment\World of Warcraft"))
			{
				paths.Add(key?.GetValue("InstallPath") as string);
			}
			return paths.Where(path => !string.IsNullOrWhiteSpace(path) && Directory.Exists(path)).Select(NormalizeRoot)
				.Where(root => root != null).Distinct(StringComparer.OrdinalIgnoreCase).ToList();
		}

		/// <summary>
		/// Turn a folder the player picked into the World of Warcraft folder. Picking a game version folder,
		/// or a folder inside it, also works.
		/// </summary>
		/// <returns>The folder that contains the game version folders, or null if it isn't one.</returns>
		public static string NormalizeRoot(string path)
		{
			for (var folder = new DirectoryInfo(Path.GetFullPath(path)); folder != null; folder = folder.Parent)
			{
				if (IsFlavorName(folder.Name)) return folder.Parent?.FullName;
				if (folder.Exists && folder.GetDirectories("_*_").Any(child => IsFlavorName(child.Name))) return folder.FullName;
			}
			return null;
		}

		private static bool IsFlavorName(string name)
		{
			return name.Length > 2 && name[0] == '_' && name[name.Length - 1] == '_'
				&& !name.Equals("_att_", StringComparison.OrdinalIgnoreCase);
		}

		/// <summary>
		/// Read every account that has ATT data in the given World of Warcraft folders.
		/// </summary>
		/// <remarks>Accounts whose folders are links to the same place share one file and are listed once.</remarks>
		public static List<AccountFile> FindAccounts(IEnumerable<string> roots)
		{
			var accounts = new List<AccountFile>();
			var seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
			foreach (var root in roots)
			{
				if (!Directory.Exists(root)) continue;
				foreach (var flavor in new DirectoryInfo(root).GetDirectories("_*_").Where(folder => IsFlavorName(folder.Name)))
				{
					var accountRoot = new DirectoryInfo(Path.Combine(flavor.FullName, "WTF", "Account"));
					if (!accountRoot.Exists) continue;
					foreach (var account in accountRoot.GetDirectories())
					{
						var path = Path.Combine(account.FullName, "SavedVariables", FileName);
						if (!File.Exists(path)) continue;
						path = ResolvePath(path);
						if (seen.Add(path)) accounts.Add(new AccountFile(root, flavor.Name.ToLowerInvariant(), account.Name, path));
					}
				}
			}
			return accounts;
		}

		[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
		private static extern uint GetFinalPathNameByHandle(SafeFileHandle file, StringBuilder path, uint length, uint flags);

		/// <summary>
		/// Resolve links, so replacing the file doesn't replace a link with a separate copy.
		/// </summary>
		/// <returns>The real path, or the given one if Windows can't tell.</returns>
		private static string ResolvePath(string path)
		{
			try
			{
				using (var stream = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.ReadWrite | FileShare.Delete))
				{
					var builder = new StringBuilder(32768);
					var length = GetFinalPathNameByHandle(stream.SafeFileHandle, builder, (uint)builder.Capacity, 0);
					if (length == 0 || length >= builder.Capacity) return path;
					var result = builder.ToString();
					if (result.StartsWith(@"\\?\UNC\", StringComparison.Ordinal)) return @"\\" + result.Substring(8);
					return result.StartsWith(@"\\?\", StringComparison.Ordinal) ? result.Substring(4) : result;
				}
			}
			catch (Exception e) when (e is IOException || e is UnauthorizedAccessException)
			{
				return path;
			}
		}

		/// <summary>
		/// Check for a game client that could overwrite the files. WoW keeps saved data in memory and writes it on
		/// logout, so a change made while it runs would be lost.
		/// </summary>
		/// <param name="flavor">The game version folder, such as "_retail_".</param>
		/// <returns>True if a client of that version runs, or a WoW client whose folder can't be read.</returns>
		public static bool IsGameRunning(string flavor)
		{
			foreach (var process in Process.GetProcesses())
			{
				using (process)
				{
					string name;
					try { name = process.ProcessName; }
					catch (InvalidOperationException) { continue; }
					if (!(name.Equals("Wow", StringComparison.OrdinalIgnoreCase)
						|| name.StartsWith("Wow-", StringComparison.OrdinalIgnoreCase)
						|| name.StartsWith("WowClassic", StringComparison.OrdinalIgnoreCase)
						|| name.Equals("WowT", StringComparison.OrdinalIgnoreCase)
						|| name.Equals("WowB", StringComparison.OrdinalIgnoreCase))) continue;
					string path = null;
					try { path = process.MainModule?.FileName; }
					catch (InvalidOperationException) { continue; } // The client closed in the meantime.
					catch (System.ComponentModel.Win32Exception) { }
					if (path == null || path.IndexOf("\\" + flavor + "\\", StringComparison.OrdinalIgnoreCase) >= 0) return true;
				}
			}
			return false;
		}
		#endregion

		#region Combining
		/// <summary>
		/// Check whether any copy of the character was seen on Forever's Hardcore ruleset. It isn't known yet if
		/// Hardcore shares collections with the other Forever rulesets.
		/// </summary>
		public static bool IsHardcore(IEnumerable<CharacterRecord> copies)
		{
			return copies.Any(copy => string.Equals(copy.Ruleset, "Hardcore", StringComparison.OrdinalIgnoreCase));
		}

		/// <summary>
		/// Work out which characters each account is missing or has an older copy of. Nothing is written.
		/// </summary>
		/// <param name="accounts">The accounts to combine. All of them must be from the same game version.</param>
		/// <param name="include">Decides per character key whether it may be copied, or null to copy all.</param>
		/// <exception cref="InvalidOperationException">The accounts are from different game versions.</exception>
		public static List<CharacterChange> Plan(IEnumerable<AccountFile> accounts, Func<string, bool> include = null)
		{
			var usable = accounts.Where(account => account.Problem == null).ToList();
			if (usable.Select(account => account.Flavor).Distinct().Count() > 1)
			{
				throw new InvalidOperationException("Accounts from different game versions can't be combined.");
			}
			var changes = new List<CharacterChange>();
			foreach (var copies in usable.SelectMany(account => account.Characters).GroupBy(character => character.Key))
			{
				if (include != null && !include(copies.Key)) continue;
				var newest = copies.Where(copy => copy.CanShare).OrderByDescending(copy => copy.LastPlayed).FirstOrDefault();
				if (newest == null) continue;
				foreach (var target in usable)
				{
					if (target == newest.Account) continue;
					var existing = copies.FirstOrDefault(copy => copy.Account == target);
					if (existing == null || existing.LastPlayed < newest.LastPlayed)
					{
						changes.Add(new CharacterChange(target, newest, existing));
					}
				}
			}
			return changes;
		}

		/// <summary>
		/// Create the new content of one account's file.
		/// </summary>
		/// <param name="account">The account that receives the characters.</param>
		/// <param name="changes">The changes for this account.</param>
		/// <returns>The old text with only the character table replaced.</returns>
		public static string Combine(AccountFile account, IEnumerable<CharacterChange> changes)
		{
			var text = account.Document.Text;
			var table = account.Document.Globals[CharacterVariable];
			var newLine = text.Contains("\r\n") ? "\r\n" : "\n";
			var characters = table.Fields.ToDictionary(pair => pair.Key, pair => pair.Value.Raw);
			foreach (var change in changes)
			{
				characters[change.Source.Key] = CombineCharacter(change, newLine);
			}
			return text.Substring(0, table.Start) + WriteTable(characters, newLine) + text.Substring(table.End);
		}

		/// <summary>
		/// Combine the newest copy of a character with what the target keeps: its account-specific fields, and
		/// fields that only the older copy has.
		/// </summary>
		private static string CombineCharacter(CharacterChange change, string newLine)
		{
			var fields = new Dictionary<string, string>();
			if (change.Existing != null)
			{
				foreach (var pair in change.Existing.Data.Fields) fields[pair.Key] = pair.Value.Raw;
			}
			foreach (var pair in change.Source.Data.Fields)
			{
				if (!AccountFields.Contains(pair.Key)) fields[pair.Key] = pair.Value.Raw;
			}
			fields.Remove(DerivedField);
			return WriteTable(fields, newLine);
		}

		private static string WriteTable(Dictionary<string, string> fields, string newLine)
		{
			var builder = new StringBuilder("{").Append(newLine);
			foreach (var pair in fields)
			{
				builder.Append('[').Append(pair.Key).Append("] = ").Append(pair.Value).Append(',').Append(newLine);
			}
			return builder.Append('}').ToString();
		}
		#endregion

		#region Writing
		/// <summary>
		/// Back up and rewrite the accounts of a plan. If anything fails, files already written are put back.
		/// </summary>
		/// <param name="changes">The plan. Files that changed since it was made are refused.</param>
		/// <returns>The backup folders, one per World of Warcraft folder.</returns>
		/// <exception cref="InvalidOperationException">The game runs, or a file changed after it was read.</exception>
		public static List<string> Apply(IReadOnlyCollection<CharacterChange> changes)
		{
			var backups = new List<string>();
			if (changes.Count == 0) return backups;
			var files = new Dictionary<AccountFile, string>();
			foreach (var group in changes.GroupBy(change => change.Target))
			{
				var text = Combine(group.Key, group);
				Verify(group.Key, text);
				files[group.Key] = text;
			}
			foreach (var account in changes.SelectMany(change => new[] { change.Target, change.Source.Account }).Distinct())
			{
				if (LuaDocument.ByteEncoding.GetString(File.ReadAllBytes(account.FilePath)) != account.Document.Text)
				{
					throw new InvalidOperationException($"The data of {account.Name} changed in the meantime. Refresh and check the list again.");
				}
			}

			// All backups must exist before the first file changes.
			var stamp = NewStamp();
			var copies = new Dictionary<AccountFile, string>();
			foreach (var account in files.Keys)
			{
				var folder = Path.Combine(BackupFolder(account), stamp);
				if (!backups.Contains(folder)) backups.Add(folder);
				copies[account] = BackUp(account, folder);
			}
			WriteAll(files.ToDictionary(pair => pair.Key, pair => LuaDocument.ByteEncoding.GetBytes(pair.Value)), copies);
			return backups;
		}

		/// <summary>
		/// Read the new text again before it is used: every old character must still be there, and every variable
		/// besides the characters must be unchanged.
		/// </summary>
		private static void Verify(AccountFile account, string text)
		{
			var before = account.Document.Globals;
			var after = new LuaDocument(text).Globals;
			if (after.Count != before.Count
				|| before.Any(pair => pair.Key != CharacterVariable && (!after.TryGetValue(pair.Key, out LuaValue value) || value.Raw != pair.Value.Raw))
				|| before[CharacterVariable].Fields.Keys.Any(key => !after[CharacterVariable].Fields.ContainsKey(key)))
			{
				throw new InvalidOperationException($"The combined data of {account.Name} failed its check. Nothing was written.");
			}
		}

		private static void WriteAll(Dictionary<AccountFile, byte[]> files, Dictionary<AccountFile, string> copies)
		{
			var written = new List<AccountFile>();
			try
			{
				foreach (var pair in files)
				{
					// Checked per file, in case the game starts while the tool is writing.
					if (IsGameRunning(pair.Key.Flavor)) throw new InvalidOperationException("Close World of Warcraft first. It would overwrite the combined data.");
					written.Add(pair.Key);
					WriteFile(pair.Key.FilePath, pair.Value);
				}
			}
			catch
			{
				foreach (var account in written) WriteFile(account.FilePath, File.ReadAllBytes(copies[account]));
				throw;
			}
		}

		/// <summary>
		/// Replace a file in one step, so a crash never leaves half a file.
		/// </summary>
		private static void WriteFile(string path, byte[] content)
		{
			var temporary = path + ".attsync";
			try
			{
				File.WriteAllBytes(temporary, content);
				File.Replace(temporary, path, null);
			}
			finally
			{
				if (File.Exists(temporary)) File.Delete(temporary);
			}
		}
		#endregion

		#region Backups
		private static string NewStamp()
		{
			return DateTime.Now.ToString("yyyy-MM-dd HH-mm-ss-fff", System.Globalization.CultureInfo.InvariantCulture);
		}

		private static string BackupFolder(AccountFile account)
		{
			return Path.Combine(account.Root, "_att_", "Backups", account.Flavor);
		}

		private static string BackUp(AccountFile account, string folder)
		{
			var copy = Path.Combine(folder, account.Name, FileName);
			Directory.CreateDirectory(Path.GetDirectoryName(copy));
			File.Copy(account.FilePath, copy, false);
			return copy;
		}

		/// <summary>
		/// Find the newest backup that hasn't been restored yet.
		/// </summary>
		/// <param name="accounts">The accounts of one game version.</param>
		/// <returns>The name of the backup, which starts with its date, or null if there is none.</returns>
		public static string LatestBackup(IEnumerable<AccountFile> accounts)
		{
			return accounts.Select(BackupFolder).Distinct().Where(Directory.Exists)
				.SelectMany(folder => new DirectoryInfo(folder).GetDirectories()).Select(folder => folder.Name)
				.Where(name => !name.EndsWith(RestoredSuffix, StringComparison.Ordinal) && !name.EndsWith(UndoneSuffix, StringComparison.Ordinal))
				.OrderByDescending(name => name, StringComparer.Ordinal).FirstOrDefault();
		}

		/// <summary>
		/// Put the files of a backup back. Progress made since then is kept in a second backup, not in the game.
		/// </summary>
		/// <param name="accounts">The accounts of one game version.</param>
		/// <param name="backup">The name from <see cref="LatestBackup"/>.</param>
		/// <returns>The accounts that were restored.</returns>
		public static List<AccountFile> Restore(IEnumerable<AccountFile> accounts, string backup)
		{
			var stamp = NewStamp() + UndoneSuffix;
			var files = new Dictionary<AccountFile, byte[]>();
			var copies = new Dictionary<AccountFile, string>();
			foreach (var account in accounts)
			{
				var path = Path.Combine(BackupFolder(account), backup, account.Name, FileName);
				if (!File.Exists(path)) continue;
				files[account] = File.ReadAllBytes(path);
				copies[account] = BackUp(account, Path.Combine(BackupFolder(account), stamp));
			}
			WriteAll(files, copies);
			foreach (var folder in files.Keys.Select(BackupFolder).Distinct())
			{
				Directory.Move(Path.Combine(folder, backup), Path.Combine(folder, backup + RestoredSuffix));
			}
			return files.Keys.ToList();
		}
		#endregion
	}
}
