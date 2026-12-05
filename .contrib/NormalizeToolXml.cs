using System;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Xml;
using System.Xml.Linq;
using Microsoft.Build.Framework;
using Microsoft.Build.Utilities;

public sealed class NormalizeToolXml : Task
{
	private static readonly Regex DocumentationLineIndent = new Regex(@"(?<=\n)[ \t]*(?=\S|\z)");

	[Required]
	public ITaskItem[] Files { get; set; }

	public string OutputDirectory { get; set; }

	public override bool Execute()
	{
		try
		{
			string output = string.IsNullOrEmpty(OutputDirectory) ? null :
				Path.GetFullPath(OutputDirectory).TrimEnd(Path.DirectorySeparatorChar, Path.AltDirectorySeparatorChar);
			foreach (var path in Files.Select(file => file.GetMetadata("FullPath")).Distinct())
			{
				if (output != null && !string.Equals(Path.GetDirectoryName(path), output, StringComparison.OrdinalIgnoreCase))
				{
					continue;
				}

				string name = Path.GetFileName(path);
				if (File.Exists(path) && (name.EndsWith(".exe.config", StringComparison.OrdinalIgnoreCase) ||
					name.EndsWith(".dll.config", StringComparison.OrdinalIgnoreCase) ||
					name == "Csv.xml" || name == "Database.xml" || name == "KeraLua.xml"))
				{
					Normalize(path);
				}
			}
			return true;
		}
		catch (Exception ex)
		{
			Log.LogErrorFromException(ex, true);
			return false;
		}
	}

	private static void Normalize(string path)
	{
		byte[] original;
		using (var file = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.Read | FileShare.Delete))
		using (var buffer = new MemoryStream())
		{
			file.CopyTo(buffer);
			original = buffer.ToArray();
		}

		XDocument document;
		using (var input = new MemoryStream(original))
		{
			document = XDocument.Load(input, LoadOptions.PreserveWhitespace);
		}

		document.Nodes().OfType<XText>().Remove();
		bool documentation = document.Root.Name == "doc";
		foreach (var element in document.Root.DescendantsAndSelf())
		{
			if (element.AncestorsAndSelf().Any(e => (string)e.Attribute(XNamespace.Xml + "space") == "preserve" || e.Name == "code" || e.Name == "pre" || (documentation && e.Name == "c")))
			{
				continue;
			}
			// Reindent markup while retaining the text surrounding inline documentation elements.
			var textNodes = element.Nodes().OfType<XText>().ToArray();
			bool structural = !documentation || element.Name == "doc" || element.Name == "assembly" || element.Name == "members" || element.Name == "member";
			if (structural && element.Elements().Any() && textNodes.All(text => !(text is XCData) && string.IsNullOrWhiteSpace(text.Value)))
			{
				textNodes.Remove();
			}
			else if (documentation)
			{
				ReindentDocumentationText(element, textNodes);
			}
		}

		byte[] formatted;
		using (var output = new MemoryStream())
		{
			var settings = new XmlWriterSettings
			{
				Encoding = new UTF8Encoding(false),
				Indent = true,
				IndentChars = "  ",
				NewLineChars = "\n",
				NewLineHandling = NewLineHandling.Entitize,
				OmitXmlDeclaration = document.Declaration == null,
			};
			using (var writer = XmlWriter.Create(output, settings))
			{
				document.Save(writer);
			}
			string xml = Encoding.UTF8.GetString(output.ToArray());
			if (!documentation) xml = Regex.Replace(xml, @"[ \t]+(?=\n|\z)", "");
			formatted = Encoding.UTF8.GetBytes(xml + "\n");
		}
		if (original.SequenceEqual(formatted)) return;

		// MSBuild may hard-link copy-local files to the package cache.
		string temporary = path + "." + Guid.NewGuid().ToString("N") + ".tmp";
		try
		{
			File.WriteAllBytes(temporary, formatted);
			File.Replace(temporary, path, null);
		}
		finally
		{
			File.Delete(temporary);
		}
	}
	private static void ReindentDocumentationText(XElement element, XText[] textNodes)
	{
		string closingIndent = new string(' ', element.Ancestors().Count() * 2);
		string childIndent = closingIndent + "  ";
		foreach (var text in textNodes)
		{
			if (text is XCData) continue;
			string value = text.Value;
			// Indent after line breaks while retaining gaps around inline elements.
			text.Value = DocumentationLineIndent.Replace(value, margin =>
				margin.Index + margin.Length == value.Length && text.NextNode == null ? closingIndent : childIndent);
			text.Value = Regex.Replace(text.Value, @"[ \t]+(?=\n)", "");
		}
	}
}
