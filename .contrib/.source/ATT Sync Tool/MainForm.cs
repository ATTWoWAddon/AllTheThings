using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Windows.Forms;

namespace ATT
{
	/// <summary>
	/// The only window: pick a game version, check the accounts and characters, then combine them.
	/// It shows what will change before anything is written.
	/// </summary>
	public sealed class MainForm : Form
	{
		/// <summary>A game version in the drop-down list.</summary>
		private sealed class FlavorItem
		{
			public string Folder;
			public override string ToString()
			{
				switch (Folder)
				{
					case "_retail_": return "Retail";
					case "_forever_": return "Forever";
					case "_classic_": return "Classic (progression)";
					case "_classic_era_": return "Classic Era (Era, Hardcore, Season of Discovery)";
					case "_anniversary_": return "Classic Anniversary";
					default: return Folder.Trim('_').Replace('_', ' ');
				}
			}
		}

		/// <summary>Extra World of Warcraft folders the player added, one per line.</summary>
		private static readonly string FolderList = Path.Combine(
			Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "ATT Sync Tool", "folders.txt");

		private readonly ComboBox flavors = new ComboBox { DropDownStyle = ComboBoxStyle.DropDownList, Width = 330 };
		private readonly ListView accountList = CreateList("Account", 200, "Characters", 80, "File saved", 140, "Status", 420);
		private readonly ListView characterList = CreateList("Character", 230, "Class", 100, "Level", 50, "Ruleset", 80, "Last played", 140, "Change", 320);
		private readonly Label summary = new Label { AutoSize = true, Margin = new Padding(3, 8, 3, 8) };
		private readonly Button combine = CreateButton("Combine accounts");
		private readonly Button restore = CreateButton("Undo last combine");

		private List<AccountFile> accounts = new List<AccountFile>();
		private List<CharacterChange> plan = new List<CharacterChange>();
		/// <summary>Characters the player switched on or off. Others use the default.</summary>
		private readonly Dictionary<string, bool> characterChoices = new Dictionary<string, bool>();
		/// <summary>Set while the lists are filled, so check box events aren't taken for clicks.</summary>
		private bool filling;

		public MainForm()
		{
			Text = "ATT Sync Tool";
			Icon = Icon.ExtractAssociatedIcon(Application.ExecutablePath);
			Font = SystemFonts.MessageBoxFont;
			AutoScaleMode = AutoScaleMode.Dpi;
			ClientSize = new Size(980, 680);
			MinimumSize = new Size(700, 500);
			StartPosition = FormStartPosition.CenterScreen;

			var refresh = CreateButton("Refresh");
			var addFolder = CreateButton("Add WoW folder...");
			var top = CreateRow(new Label { Text = "Game version:", AutoSize = true, Margin = new Padding(3, 9, 3, 3) }, flavors, refresh, addFolder);
			var bottom = CreateRow(combine, restore);
			var layout = new TableLayoutPanel { Dock = DockStyle.Fill, ColumnCount = 1, Padding = new Padding(8) };
			layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
			layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
			layout.RowStyles.Add(new RowStyle(SizeType.Percent, 30));
			layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
			layout.RowStyles.Add(new RowStyle(SizeType.Percent, 70));
			layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
			layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
			layout.Controls.Add(top);
			layout.Controls.Add(CreateHeading("Accounts to combine"));
			layout.Controls.Add(accountList);
			layout.Controls.Add(CreateHeading("Characters to copy (untick one to keep it on its own account)"));
			layout.Controls.Add(characterList);
			layout.Controls.Add(summary);
			layout.Controls.Add(bottom);
			Controls.Add(layout);

			flavors.SelectedIndexChanged += (sender, e) => ShowAccounts();
			accountList.ItemChecked += (sender, e) => { if (!filling) ShowCharacters(); };
			characterList.ItemChecked += (sender, e) =>
			{
				if (filling) return;
				characterChoices[(string)e.Item.Tag] = e.Item.Checked;
				ShowCharacters();
			};
			refresh.Click += (sender, e) => Reload();
			addFolder.Click += (sender, e) => AddFolder();
			combine.Click += (sender, e) => Combine();
			restore.Click += (sender, e) => Restore();
			Shown += (sender, e) => Reload();
		}

		#region Controls
		/// <param name="columns">Pairs of a column title and its width.</param>
		private static ListView CreateList(params object[] columns)
		{
			var list = new ListView { Dock = DockStyle.Fill, View = View.Details, CheckBoxes = true, FullRowSelect = true, ShowItemToolTips = true };
			for (int i = 0; i < columns.Length; i += 2) list.Columns.Add((string)columns[i], (int)columns[i + 1]);
			return list;
		}

		private static Button CreateButton(string text)
		{
			return new Button { Text = text, AutoSize = true, Padding = new Padding(8, 3, 8, 3) };
		}

		private static Label CreateHeading(string text)
		{
			return new Label { Text = text, AutoSize = true, Margin = new Padding(3, 8, 3, 3), Font = new Font(SystemFonts.MessageBoxFont, FontStyle.Bold) };
		}

		private static FlowLayoutPanel CreateRow(params Control[] controls)
		{
			var row = new FlowLayoutPanel { Dock = DockStyle.Fill, AutoSize = true, WrapContents = false };
			row.Controls.AddRange(controls);
			return row;
		}
		#endregion

		#region Lists
		/// <summary>The accounts of the selected game version.</summary>
		private IEnumerable<AccountFile> CurrentAccounts =>
			accounts.Where(account => account.Flavor == (flavors.SelectedItem as FlavorItem)?.Folder);

		private static IEnumerable<string> ReadFolders()
		{
			return File.Exists(FolderList) ? File.ReadAllLines(FolderList).Where(line => line.Trim().Length > 0) : Enumerable.Empty<string>();
		}

		/// <summary>
		/// Read all files again. The game version, the unticked accounts and the character choices are kept.
		/// </summary>
		private void Reload()
		{
			Run(() =>
			{
				var selected = (flavors.SelectedItem as FlavorItem)?.Folder;
				var roots = SyncEngine.FindInstallations().Concat(ReadFolders())
					.Distinct(StringComparer.OrdinalIgnoreCase);
				accounts = SyncEngine.FindAccounts(roots);
				flavors.Items.Clear();
				flavors.Items.AddRange(accounts.Select(account => account.Flavor).Distinct()
					.Select(folder => (object)new FlavorItem { Folder = folder }).ToArray());
				var index = flavors.Items.Cast<FlavorItem>().ToList().FindIndex(item => item.Folder == selected);
				if (flavors.Items.Count > 0) flavors.SelectedIndex = Math.Max(index, 0);
				else ShowAccounts();
			});
		}

		private void ShowAccounts()
		{
			var unticked = new HashSet<string>(accountList.Items.Cast<ListViewItem>()
				.Where(item => !item.Checked).Select(item => ((AccountFile)item.Tag).FilePath));
			filling = true;
			accountList.Items.Clear();
			var names = CurrentAccounts.GroupBy(account => account.Name).ToDictionary(group => group.Key, group => group.Count());
			foreach (var account in CurrentAccounts)
			{
				// The same account can exist in a second World of Warcraft folder, such as a copy from another computer.
				var name = names[account.Name] > 1 ? $"{account.Name} ({account.Root})" : account.Name;
				var item = new ListViewItem(new[]
				{
					name, account.Characters.Count(character => !character.Data.IsTrue("isWarbandCache")).ToString(),
					File.GetLastWriteTime(account.FilePath).ToString("g"), account.Problem ?? "Ready",
				})
				{ Tag = account, ToolTipText = account.FilePath };
				item.Checked = account.Problem == null && !unticked.Contains(account.FilePath);
				if (account.Problem != null) item.ForeColor = SystemColors.GrayText;
				accountList.Items.Add(item);
			}
			filling = false;
			ShowCharacters();
		}

		private bool IsIncluded(IGrouping<string, CharacterRecord> copies)
		{
			return characterChoices.TryGetValue(copies.Key, out bool choice) ? choice : !SyncEngine.IsHardcore(copies);
		}

		private void ShowCharacters()
		{
			var selected = accountList.Items.Cast<ListViewItem>().Where(item => item.Checked)
				.Select(item => (AccountFile)item.Tag).Where(account => account.Problem == null).ToList();
			var groups = selected.SelectMany(account => account.Characters).Where(character => character.CanShare)
				.GroupBy(character => character.Key).ToList();
			var included = groups.ToDictionary(group => group.Key, IsIncluded);
			plan = SyncEngine.Plan(selected, key => included.TryGetValue(key, out bool include) && include);
			var changes = plan.ToLookup(change => change.Source.Key);

			filling = true;
			var top = characterList.TopItem?.Index ?? 0;
			characterList.BeginUpdate();
			characterList.Items.Clear();
			foreach (var group in groups.OrderByDescending(group => group.Max(copy => copy.LastPlayed)))
			{
				var newest = group.OrderByDescending(copy => copy.LastPlayed).First();
				var added = changes[group.Key].Count(item => item.Existing == null);
				var updated = changes[group.Key].Count() - added;
				var change = !included[group.Key] ? "Stays on its account"
					: string.Join(", ", new[]
					{
						added > 0 ? $"New on {added} account{(added == 1 ? "" : "s")}" : null,
						updated > 0 ? $"Updated on {updated} account{(updated == 1 ? "" : "s")}" : null,
					}.Where(text => text != null));
				characterList.Items.Add(new ListViewItem(new[]
				{
					newest.Realm.Length > 0 ? $"{newest.Name} - {newest.Realm}" : newest.Name, newest.Class, newest.Level.ToString(),
					group.Select(copy => copy.Ruleset).FirstOrDefault(ruleset => ruleset != null) ?? "",
					DateTimeOffset.FromUnixTimeSeconds(newest.LastPlayed).LocalDateTime.ToString("g"),
					change.Length > 0 ? change : "Up to date",
				})
				{ Tag = group.Key, Checked = included[group.Key] });
			}
			characterList.EndUpdate();
			if (characterList.Items.Count > 0) characterList.TopItem = characterList.Items[Math.Min(top, characterList.Items.Count - 1)];
			filling = false;

			var targets = plan.Select(change => change.Target).Distinct().Count();
			summary.Text = accounts.Count == 0 ? "No ATT data found. Use \"Add WoW folder...\" to pick your World of Warcraft folder."
				: selected.Count < 2 ? "Tick at least two accounts to combine them."
				: plan.Count == 0 ? "These accounts already have the same characters."
				: $"{plan.Count} character update{(plan.Count == 1 ? "" : "s")} for {targets} account{(targets == 1 ? "" : "s")}.";
			if (groups.Any(SyncEngine.IsHardcore)) summary.Text += " Hardcore characters stay on their account unless you tick them.";
			combine.Enabled = plan.Count > 0;
			restore.Enabled = SyncEngine.LatestBackup(CurrentAccounts) != null;
		}
		#endregion

		#region Actions
		/// <summary>
		/// Run an action with a wait cursor and show what went wrong, if anything.
		/// </summary>
		private void Run(Action action)
		{
			Cursor = Cursors.WaitCursor;
			try
			{
				action();
			}
			catch (Exception e) when (e is IOException || e is UnauthorizedAccessException || e is InvalidOperationException
				|| e is FormatException || e is System.Security.SecurityException)
			{
				MessageBox.Show(this, e.Message, Text, MessageBoxButtons.OK, MessageBoxIcon.Warning);
			}
			finally
			{
				filling = false;
				Cursor = Cursors.Default;
			}
		}

		private void AddFolder()
		{
			using (var dialog = new FolderBrowserDialog { Description = "Pick a World of Warcraft folder. It contains folders such as _retail_ or _classic_era_." })
			{
				if (dialog.ShowDialog(this) != DialogResult.OK) return;
				Run(() =>
				{
					var root = SyncEngine.NormalizeRoot(dialog.SelectedPath)
						?? throw new InvalidOperationException("That isn't a World of Warcraft folder.");
					Directory.CreateDirectory(Path.GetDirectoryName(FolderList));
					File.WriteAllLines(FolderList, ReadFolders().Concat(new[] { root }).Distinct(StringComparer.OrdinalIgnoreCase));
				});
			}
			Reload();
		}

		private void Combine()
		{
			Run(() =>
			{
				var backups = SyncEngine.Apply(plan);
				MessageBox.Show(this, $"Done. Your old files are saved in:{Environment.NewLine}{string.Join(Environment.NewLine, backups)}"
					+ $"{Environment.NewLine}{Environment.NewLine}ATT counts the new characters the next time you log in.",
					Text, MessageBoxButtons.OK, MessageBoxIcon.Information);
			});
			Reload();
		}

		private void Restore()
		{
			var backup = SyncEngine.LatestBackup(CurrentAccounts);
			if (backup == null) return;
			if (MessageBox.Show(this, $"Put back the files from {backup.Substring(0, 16)}? ATT data saved after that is moved to a backup folder and no longer counts in the game.",
				Text, MessageBoxButtons.OKCancel, MessageBoxIcon.Question) != DialogResult.OK) return;
			Run(() => SyncEngine.Restore(CurrentAccounts, backup));
			Reload();
		}
		#endregion
	}
}
