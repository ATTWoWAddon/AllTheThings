#Requires -Version 5.1
<#
.SYNOPSIS
Tests Parser selection, XML documentation and cleanup in a private .NET 10 build directory.
#>
[CmdletBinding()]
param(
	[Parameter(Mandatory = $true)]
	[string] $ParserPath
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
	# Both output directories must match the documentation shipped in .tools.
	$tools = Join-Path $projectDir '..\..\.tools'
	foreach ($file in @('CsvHelper.xml', 'Microsoft.Bcl.AsyncInterfaces.xml')) {
		$tracked = (Get-FileHash -LiteralPath (Join-Path $tools $file)).Hash
		foreach ($directory in @($build, $publish)) {
			if ((Get-FileHash -LiteralPath (Join-Path $directory $file)).Hash -ne $tracked) {
				throw "$file in $directory differs from the deployed documentation."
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
