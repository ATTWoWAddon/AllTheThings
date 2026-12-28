#Requires -Version 5.1

<#
.SYNOPSIS
Checks that CSVCleaner ships the selected Parser and matching CSV documentation.
.DESCRIPTION
Builds and publishes CSVCleaner in a temporary directory with the .NET 10 SDK.
Both outputs must replace a newer, stale Parser.exe and match the expected
CsvHelper and Microsoft.Bcl.AsyncInterfaces XML. A subsequent clean must
preserve Parser.exe when it is supplied as an input.
.PARAMETER ParserPath
Path to the Parser.exe that both the build and publish outputs must contain.
.PARAMETER UseParserXml
Compare XML against the files beside ParserPath. Use this on a Dependabot
NuGet PR while .tools still contains the previous package documentation.
By default both outputs must match the XML already checked into .tools.
.EXAMPLE
.\Wago.Build.Tests.ps1 -ParserPath ..\..\..\.tools\Parser.exe
.EXAMPLE
.\Wago.Build.Tests.ps1 -ParserPath "$env:RUNNER_TEMP\parser\MiniJson\Parser.exe" -UseParserXml
#>
[CmdletBinding()]
param(
	[Parameter(Mandatory = $true)]
	[string] $ParserPath,
	[switch] $UseParserXml
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$parser = Get-Item -LiteralPath $ParserPath
$expected = (Get-FileHash -LiteralPath $parser.FullName).Hash
$projectDir = Split-Path -Parent $PSScriptRoot
# Keep the build and its clean list separate from developer outputs. Use a
# project-relative path so MSBuild must compare it with an absolute TargetDir.
$relative = 'obj/WagoBuild-' + [Guid]::NewGuid().ToString('N')
$workDir = Join-Path $projectDir $relative
$build = Join-Path $workDir 'build'
$publish = Join-Path $workDir 'publish'
$options = @(
	(Join-Path $projectDir 'CSVCleaner.csproj')
	'--configuration', 'Release', '-p:Platform=x64', '--nologo'
	"-p:OutputPath=$relative/build/", "-p:IntermediateOutputPath=$relative/intermediate/"
)

try {
	# A newer timestamp used to keep a stale Parser. The marker only tests
	# copying and is never executed.
	foreach ($directory in @($build, $publish)) {
		[void] [IO.Directory]::CreateDirectory($directory)
		$copy = Join-Path $directory 'Parser.exe'
		[IO.File]::WriteAllText($copy, 'stale')
		[IO.File]::SetLastWriteTimeUtc($copy, $parser.LastWriteTimeUtc.AddMinutes(5))
	}
	& dotnet publish @options "-p:WagoParserPath=$($parser.FullName)" --output $publish
	if ($LASTEXITCODE -ne 0) { throw "CSVCleaner publish failed: $LASTEXITCODE" }
	foreach ($directory in @($build, $publish)) {
		if ((Get-FileHash -LiteralPath (Join-Path $directory 'Parser.exe')).Hash -ne $expected) {
			throw "CSVCleaner kept the stale Parser in $directory."
		}
	}

	# Publish can copy package XML again after the build has normalized it.
	# A pending package update ships the Parser build's XML. Other builds must
	# still match the documentation already committed to .tools.
	$xmlDirectory = if ($UseParserXml) { $parser.DirectoryName } else { Join-Path $projectDir '..\..\.tools' }
	foreach ($file in @('CsvHelper.xml', 'Microsoft.Bcl.AsyncInterfaces.xml')) {
		$expectedXml = (Get-FileHash -LiteralPath (Join-Path $xmlDirectory $file)).Hash
		foreach ($directory in @($build, $publish)) {
			if ((Get-FileHash -LiteralPath (Join-Path $directory $file)).Hash -ne $expectedXml) {
				throw "$file in $directory differs from the documentation in $xmlDirectory."
			}
		}
	}

	# The previous output is now an input. Neither incremental cleanup nor
	# an explicit clean may remove it.
	$source = "-p:WagoParserPath=$relative/build/Parser.exe"
	& dotnet build @options $source
	if ($LASTEXITCODE -ne 0) { throw "CSVCleaner build failed: $LASTEXITCODE" }
	& dotnet clean @options $source
	if ($LASTEXITCODE -ne 0) { throw "CSVCleaner clean failed: $LASTEXITCODE" }
	if (Test-Path -LiteralPath (Join-Path $build 'CSVCleaner.dll')) { throw 'Clean left CSVCleaner.dll behind.' }
	if ((Get-FileHash -LiteralPath (Join-Path $build 'Parser.exe')).Hash -ne $expected) {
		throw 'Cleanup changed the supplied Parser.exe.'
	}
	Write-Host 'Wago Parser copy, XML documentation and cleanup tests passed.'
}
finally {
	if (Test-Path -LiteralPath $workDir) { Remove-Item -LiteralPath $workDir -Recurse -Force }
}
