#Requires -Version 5.1
<#
.SYNOPSIS
Runs the read-only quest checker against synthetic records using an existing x64 Parser.
.EXAMPLE
powershell.exe -NoProfile -File .\QuestPrerequisites.Tests.ps1 -ParserPath ..\..\..\.tools\Parser.exe
.NOTES
BuildTools discovers this suite automatically. No database or game client is needed.
#>
[CmdletBinding()]
param(
	[Parameter(Mandatory = $true)]
	[string] $ParserPath
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$parser = (Resolve-Path -LiteralPath $ParserPath).ProviderPath
$compiler = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
if (!(Test-Path -LiteralPath $compiler -PathType Leaf)) { throw 'The x64 .NET Framework C# compiler was not found.' }

# Isolate assembly loading, graph dumps and the test database sentinel from the checkout.
$fixture = Join-Path ([IO.Path]::GetTempPath()) ('ATT-QuestPrerequisites-' + [Guid]::NewGuid().ToString('N'))
try {
	[void] [IO.Directory]::CreateDirectory($fixture)
	$parserCopy = Join-Path $fixture 'Parser.exe'
	Copy-Item -LiteralPath $parser -Destination $parserCopy
	Get-ChildItem -LiteralPath ([IO.Path]::GetDirectoryName($parser)) -Filter '*.dll' -File | Copy-Item -Destination $fixture
	$testHost = Join-Path $fixture 'QuestPrerequisites.Tests.exe'
	if (Test-Path -LiteralPath ($parser + '.config')) { Copy-Item -LiteralPath ($parser + '.config') -Destination ($testHost + '.config') }
	$source = Join-Path $PSScriptRoot 'QuestPrerequisites.Tests.cs'
	& $compiler /nologo /target:exe /platform:x64 /optimize+ "/out:$testHost" "/reference:$parserCopy" /reference:System.Core.dll $source
	if ($LASTEXITCODE -ne 0) { throw "Failed to compile quest prerequisite tests: $LASTEXITCODE" }

	# A broken traversal must fail CI even if the checker stops making progress.
	$process = Start-Process -FilePath $testHost -WorkingDirectory $fixture -NoNewWindow -PassThru
	try {
		[void] $process.Handle
		if (!$process.WaitForExit(45000)) {
			$process.Kill()
			throw 'Quest prerequisite tests exceeded the 45-second timeout.'
		}
		if ($process.ExitCode -ne 0) { throw "Quest prerequisite tests failed: $($process.ExitCode)" }
	} finally { $process.Dispose() }
} finally {
	if (Test-Path -LiteralPath $fixture) { Remove-Item -LiteralPath $fixture -Recurse -Force }
}
