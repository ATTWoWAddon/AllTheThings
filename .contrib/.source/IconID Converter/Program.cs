// Run from .contrib/.tools to replace known icon paths with file IDs in place.
using System.Net;
using System.Text;

var textureNamesToFileIDs = new Dictionary<string, string>();
foreach (var line in LoadFromDatabase())
{
	string[] row = SplitRowData(line);
	if (long.TryParse(row[0], out long id))
	{
		var fileName = (Path.GetDirectoryName(row[1]) + "/" + Path.GetFileNameWithoutExtension(row[1])).Replace("\\\\", "/").Replace("\\", "/").ToLower();
		var idString = id.ToString();
		textureNamesToFileIDs[fileName] = idString;
		//Console.WriteLine($"{fileName} -> {idString}");
	}
}

const string repositoryRoot = "../..";
char[] textureEnders = ['"', ':'];
foreach (var file in Directory.EnumerateFiles(repositoryRoot, "*.*", SearchOption.AllDirectories))
{
	if (file.EndsWith(".lua") || file.EndsWith(".js") || file.EndsWith(".cs"))
	{
		Console.Write(" >> ");
		Console.WriteLine(file);
		var contents = File.ReadAllText(file);
		int startIndex = contents.IndexOf("interface/", StringComparison.OrdinalIgnoreCase);
		if (startIndex >= 0)
		{
			var updatedContents = contents;
			do
			{
				int endIndex = updatedContents.IndexOfAny(textureEnders, startIndex + 1);
				if (endIndex >= 0)
				{
					var rawTextureFileName = updatedContents.Substring(startIndex, endIndex - startIndex);
					var cleanedTextureFileName = rawTextureFileName.Replace("\\\\", "/").Replace("\\", "/").ToLower();
					Console.Write(cleanedTextureFileName);
					Console.Write("... ");
					if (textureNamesToFileIDs.TryGetValue(cleanedTextureFileName, out var iconIDString))
					{
						updatedContents = updatedContents.Replace($"\"{rawTextureFileName}\"", iconIDString, StringComparison.OrdinalIgnoreCase);
						updatedContents = updatedContents.Replace(rawTextureFileName, iconIDString, StringComparison.OrdinalIgnoreCase);
						Console.WriteLine(iconIDString);
					}
					else
					{
						startIndex = endIndex;
						Console.WriteLine("FAILED!");
					}
					startIndex = updatedContents.IndexOf("interface/", startIndex, StringComparison.OrdinalIgnoreCase);
				}
				else break;
			}
			while (startIndex >= 0);
			if (updatedContents != contents)
			{
				// Preserve WoW's CRLF during in-place edits. Generated ItemDB tables and
				// other Lua files still use the shared writer's LF and final newline.
				if (file.EndsWith(".lua") && !IsWowExport(file))
					ATT.LuaFile.WriteIfDifferent(file, updatedContents);
				else
					File.WriteAllText(file, updatedContents);
				Console.WriteLine("Replaced the contents of the files!");
			}
		}
	}
}
Console.WriteLine("DONE!");
Console.ReadLine();

string[] textureStarts = ["interface/", "interface\\", "world/", "world\\"];
int FindTextureStart(string contents, int startIndex)
{
	int minIndex = -1;
	foreach (var start in textureStarts)
	{
		var a = contents.IndexOf(start, startIndex, StringComparison.OrdinalIgnoreCase);
		if (a >= 0 && a < minIndex) minIndex = a;
	}
	return minIndex;
}

// Match the direct WoW exports in .gitattributes relative to the repository root.
// Exploration folders also contain post-processors that follow the normal Lua rules.
static bool IsWowExport(string file)
{
	string path = Path.GetRelativePath(repositoryRoot, file);
	string name = Path.GetFileName(path);
	return Path.GetDirectoryName(path)?.Replace(Path.DirectorySeparatorChar, '/') switch
	{
		".contrib/.raw/ItemDB" => true,
		".contrib/.db/forever/.config/exploration" => name == "ExplorationAreaPositionDB.lua",
		".contrib/.db/standard/00 - DB/ExplorationDB" or
		".contrib/.db/season of discovery/00 - DB/ExplorationDB" => name.StartsWith("ExplorationDB - ", StringComparison.Ordinal),
		_ => false
	};
}

static string[] LoadFromDatabase()
{
	var fileName = $"Wago/community-listfile.csv";
	if (!File.Exists(fileName))
	{
		var data = DownloadCSVFromWAGO();
		if (string.IsNullOrEmpty(data)) throw new Exception("Failed to download data from WAGO.");
		Directory.CreateDirectory(Path.GetDirectoryName(fileName));
		File.WriteAllText(fileName, data, Encoding.UTF8);
	}
	Console.Write("Loading: ");
	Console.WriteLine(fileName);
	return File.ReadAllLines(fileName);
}

static string DownloadCSVFromWAGO()
{
	try
	{
		using WebClient webClient = new();
		string url = "https://github.com/wowdev/wow-listfile/releases/latest/download/community-listfile.csv";
		Console.Write("Downloading: ");
		Console.WriteLine(url);
		return Encoding.UTF8.GetString(webClient.DownloadData(url));
	}
	catch (Exception e)
	{
		Console.WriteLine(e);
		throw;
	}
}

static string FixText(string text)
{
	if (text.Length > 0)
	{
		text = text.Replace("\\\"", "\"");
		if (text[0] == '"' && text[text.Length - 1] == '"')
		{
			text = text.Substring(1, text.Length - 2);
		}
	}
	return text;
}

static string[] SplitRowData(string row)
{
	var index = row.IndexOf(';');
	if (index == -1) return row.Split(';');
	return [row[..index], row[(index + 1)..]];
}
