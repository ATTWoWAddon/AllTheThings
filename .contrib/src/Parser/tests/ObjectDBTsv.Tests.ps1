#Requires -Version 5.1
<#
.SYNOPSIS
Tests the streaming ObjectDB TSV API in a built x64 Parser.exe.
.EXAMPLE
.\ObjectDBTsv.Tests.ps1 -ParserPath ..\..\..\.tools\Parser.exe
.NOTES
Run on Windows with .NET Framework 4.8.1 and the Parser dependencies beside
Parser.exe. The test host writes only synthetic exports in a temporary directory.
#>
[CmdletBinding()]
param(
	[Parameter(Mandatory = $true)]
	[string] $ParserPath
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$parser = Get-Item -LiteralPath $ParserPath
$compiler = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
if (!(Test-Path -LiteralPath $compiler -PathType Leaf)) { throw 'The x64 .NET Framework C# compiler was not found.' }

# Keep the x64 host and its binding redirects together, independent of the
# PowerShell process architecture and the directory containing the real exports.
$fixture = Join-Path ([IO.Path]::GetTempPath()) ('ATT-ObjectDBTsv-' + [Guid]::NewGuid().ToString('N'))
try {
	[void] [IO.Directory]::CreateDirectory($fixture)
	$parserCopy = Join-Path $fixture 'Parser.exe'
	Copy-Item -LiteralPath $parser.FullName -Destination $parserCopy
	Get-ChildItem -LiteralPath $parser.DirectoryName -Filter '*.dll' -File | Copy-Item -Destination $fixture
	$testHost = Join-Path $fixture 'ObjectDBTsv.Tests.exe'
	$config = $parser.FullName + '.config'
	if (Test-Path -LiteralPath $config -PathType Leaf) { Copy-Item -LiteralPath $config -Destination ($testHost + '.config') }

	# The test source contains literal Unicode and has no BOM. Use UTF-8 on every Windows locale.
	$source = Join-Path $PSScriptRoot 'ObjectDBTsv.Tests.cs'
	& $compiler /nologo /target:exe /platform:x64 /codepage:65001 "/out:$testHost" "/reference:$parserCopy" /reference:System.Core.dll $source
	if ($LASTEXITCODE -ne 0) { throw "Failed to compile the ObjectDB TSV test host: $LASTEXITCODE" }

	$process = Start-Process -FilePath $testHost -WorkingDirectory $fixture -NoNewWindow -PassThru
	try {
		[void] $process.Handle
		if (!$process.WaitForExit(45000)) {
			$process.Kill()
			throw 'ObjectDB TSV tests exceeded the 45-second timeout.'
		}
		if ($process.ExitCode -ne 0) { throw "ObjectDB TSV tests failed: $($process.ExitCode)" }
	} finally { $process.Dispose() }
} finally {
	if (Test-Path -LiteralPath $fixture) { Remove-Item -LiteralPath $fixture -Recurse -Force }
}
