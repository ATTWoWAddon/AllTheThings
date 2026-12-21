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
	private const string Indentation = "  ";
	private static readonly Regex DocumentationLineIndent = new Regex(@"(?<=\n)[ \t]*(?=\S|\z)");

	[Required]
	public ITaskItem[] Files { get; set; }

	public string OutputDirectory { get; set; }

	/// <summary>Normalizes supported XML outputs reported by MSBuild.</summary>
	/// <returns>Whether all selected files were processed successfully.</returns>
	public override bool Execute()
	{
		try
		{
			string outputDirectory = string.IsNullOrEmpty(OutputDirectory) ? null :
				Path.GetFullPath(OutputDirectory).TrimEnd(Path.DirectorySeparatorChar, Path.AltDirectorySeparatorChar);

			foreach (string path in Files.Select(file => file.GetMetadata("FullPath")).Distinct())
			{
				// MSBuild can report writes outside the output directory.
				if (outputDirectory != null && !string.Equals(Path.GetDirectoryName(path), outputDirectory, StringComparison.OrdinalIgnoreCase))
				{
					continue;
				}

				if (File.Exists(path) && IsToolXml(Path.GetFileName(path)))
				{
					NormalizeFile(path);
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

	/// <summary>Identifies tool configuration files and supported XML documentation.</summary>
	/// <param name="fileName">The output file name without its directory.</param>
	/// <returns>Whether the file is eligible for normalization.</returns>
	private static bool IsToolXml(string fileName)
	{
		return fileName.EndsWith(".exe.config", StringComparison.OrdinalIgnoreCase) ||
			fileName.EndsWith(".dll.config", StringComparison.OrdinalIgnoreCase) ||
			fileName == "Csv.xml" ||
			fileName == "CsvHelper.xml" ||
			fileName == "Database.xml" ||
			fileName == "KeraLua.xml" ||
			fileName == "Microsoft.Bcl.AsyncInterfaces.xml";
	}

	/// <summary>Replaces a tool XML file when formatting changes its bytes.</summary>
	/// <param name="path">The full path of the generated XML file.</param>
	/// <remarks>Replacing the file protects any hard-linked copy in the NuGet package cache.</remarks>
	private static void NormalizeFile(string path)
	{
		byte[] original;
		// Keep the file replaceable by another build while reading it.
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

		NormalizeLayout(document);
		byte[] formatted = SerializeXml(document);
		if (original.SequenceEqual(formatted))
		{
			return;
		}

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

	/// <summary>Applies document and element indentation while preserving literal XML text.</summary>
	/// <param name="document">The document whose layout is updated in place.</param>
	private static void NormalizeLayout(XDocument document)
	{
		// Put the declaration, top-level comments and root element on separate lines.
		document.Nodes().OfType<XText>().Remove();
		var documentNodes = document.Nodes().ToArray();
		foreach (var node in document.Declaration == null ? documentNodes.Skip(1) : documentNodes)
		{
			node.AddBeforeSelf(new XText("\n"));
		}

		bool isDocumentation = document.Root.Name == "doc";
		foreach (var element in document.Root.DescendantsAndSelf())
		{
			if (PreservesLiteralText(element, isDocumentation))
			{
				continue;
			}

			var textNodes = element.Nodes().OfType<XText>().ToArray();
			// In documentation, only container elements may discard whitespace between children.
			bool isStructural = !isDocumentation ||
				element.Name == "doc" || element.Name == "assembly" ||
				element.Name == "members" || element.Name == "member";

			if (isStructural && element.Elements().Any() &&
				textNodes.All(text => !(text is XCData) && string.IsNullOrWhiteSpace(text.Value)))
			{
				IndentStructuralChildren(element, textNodes);
			}
			else if (isDocumentation)
			{
				ReindentDocumentationText(element, textNodes);
			}
		}
	}

	/// <summary>Resolves inherited whitespace rules and protects code examples.</summary>
	/// <param name="element">The element whose text is being considered.</param>
	/// <param name="isDocumentation">Whether inline <c>c</c> elements also represent literal code.</param>
	/// <returns>Whether the element must retain its literal text.</returns>
	/// <remarks>The closest <c>xml:space</c> value applies. Code examples retain their own protection.</remarks>
	private static bool PreservesLiteralText(XElement element, bool isDocumentation)
	{
		var scope = element.AncestorsAndSelf();
		var xmlSpace = scope.Attributes(XNamespace.Xml + "space").FirstOrDefault();
		return (string)xmlSpace == "preserve" || scope.Any(ancestor =>
			ancestor.Name == "code" || ancestor.Name == "pre" || (isDocumentation && ancestor.Name == "c"));
	}

	/// <summary>Replaces layout whitespace with indentation around structural child nodes.</summary>
	/// <param name="element">The container whose children are being indented.</param>
	/// <param name="textNodes">The whitespace-only text nodes used for the previous layout.</param>
	private static void IndentStructuralChildren(XElement element, XText[] textNodes)
	{
		textNodes.Remove();
		string closingIndent = new string(' ', element.Ancestors().Count() * Indentation.Length);
		string childIndent = "\n" + closingIndent + Indentation;
		foreach (var child in element.Nodes().ToArray())
		{
			child.AddBeforeSelf(new XText(childIndent));
		}
		element.Add(new XText("\n" + closingIndent));
	}

	/// <summary>Reindents prose after line breaks and retains inline spacing and CDATA.</summary>
	/// <param name="element">The documentation element containing the text.</param>
	/// <param name="textNodes">The direct text nodes in document order.</param>
	private static void ReindentDocumentationText(XElement element, XText[] textNodes)
	{
		string closingIndent = new string(' ', element.Ancestors().Count() * Indentation.Length);
		string childIndent = closingIndent + Indentation;
		foreach (var text in textNodes)
		{
			if (text is XCData)
			{
				continue;
			}

			string value = text.Value;
			string reindented = DocumentationLineIndent.Replace(value, margin =>
			{
				bool beforeClosingTag = text.NextNode == null && margin.Index + margin.Length == value.Length;
				return beforeClosingTag ? closingIndent : childIndent;
			});
			text.Value = Regex.Replace(reindented, @"[ \t]+(?=\n)", "");
		}
	}

	/// <summary>Serializes the prepared layout as UTF-8 without a BOM and with a final LF.</summary>
	/// <param name="document">The XML document with its layout already applied.</param>
	/// <returns>The serialized XML bytes.</returns>
	/// <remarks>Automatic writer indentation can change protected text in mixed content.</remarks>
	private static byte[] SerializeXml(XDocument document)
	{
		var settings = new XmlWriterSettings
		{
			Encoding = new UTF8Encoding(false),
			Indent = false,
			NewLineChars = "\n",
			NewLineHandling = NewLineHandling.Entitize,
			OmitXmlDeclaration = document.Declaration == null,
		};
		using (var output = new MemoryStream())
		{
			using (var writer = XmlWriter.Create(output, settings))
			{
				document.Save(writer);
			}
			output.WriteByte((byte)'\n');
			return output.ToArray();
		}
	}
}
