#Requires -Version 5.1
<#
.SYNOPSIS
Checks opt-in ObjectDB TSV selection, merge, export and startup errors.
.EXAMPLE
.\ObjectDBTsvIntegration.Tests.ps1 -ParserPath ..\..\..\.tools\Parser.exe
.NOTES
Run on Windows with .NET Framework 4.8.1. The C# tests use synthetic data.
When lua5.1 is on PATH, also load the generated files in the addon interpreter.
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

# Bound every executable run. An accidental interactive prompt must fail CI.
function Invoke-FixtureProcess([string] $Path, [string[]] $Arguments, [string] $Directory, [string] $Log) {
	$process = Start-Process -FilePath $Path -ArgumentList $Arguments -WorkingDirectory $Directory -NoNewWindow -PassThru -RedirectStandardOutput $Log
	try {
		[void] $process.Handle
		if (!$process.WaitForExit(45000)) {
			$process.Kill()
			throw "$Path exceeded the 45-second timeout."
		}
		# The timed wait only guarantees process exit. Drain redirected output
		# before the caller checks the last line of the Parser diagnostic.
		$process.WaitForExit()
		return $process.ExitCode
	} finally { $process.Dispose() }
}

# Isolate the compiled host, binding redirects and every writable output from the checkout.
$fixture = Join-Path ([IO.Path]::GetTempPath()) ('ATT-ObjectDBIntegration-' + [Guid]::NewGuid().ToString('N'))
try {
	[void] [IO.Directory]::CreateDirectory($fixture)
	$parserCopy = Join-Path $fixture 'Parser.exe'
	Copy-Item -LiteralPath $parser.FullName -Destination $parserCopy
	Get-ChildItem -LiteralPath $parser.DirectoryName -Filter '*.dll' -File | Copy-Item -Destination $fixture
	$testHost = Join-Path $fixture 'ObjectDBTsvIntegration.Tests.exe'
	$config = $parser.FullName + '.config'
	if (Test-Path -LiteralPath $config -PathType Leaf) {
		Copy-Item -LiteralPath $config -Destination ($parserCopy + '.config')
		Copy-Item -LiteralPath $config -Destination ($testHost + '.config')
	}

	# UTF-8 keeps the test names independent of the Windows system code page.
	$source = Join-Path $PSScriptRoot 'ObjectDBTsvIntegration.Tests.cs'
	& $compiler /nologo /target:exe /platform:x64 /codepage:65001 "/out:$testHost" "/reference:$parserCopy" /reference:System.Core.dll $source
	if ($LASTEXITCODE -ne 0) { throw "Compiling the ObjectDB integration host failed: $LASTEXITCODE" }
	$log = Join-Path $fixture 'host.log'
	$code = Invoke-FixtureProcess $testHost @('data') $fixture $log
	Get-Content -LiteralPath $log
	if ($code -ne 0) { throw "ObjectDB integration tests failed: $code" }

	# The Parser advances through export stages only once. Isolate each bad
	# locale fixture so the previous successful export cannot mask its error.
	foreach ($enabled in 'true', 'false') {
		$code = Invoke-FixtureProcess $testHost @("bad-locale-$enabled", $enabled) $fixture $log
		Get-Content -LiteralPath $log
		if ($code -ne 0) { throw "ObjectDB locale diagnostic failed with TSV=$enabled (exit $code)" }
	}

	$lua = Get-Command lua5.1 -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
	if ($lua) {
		& $lua.Source (Join-Path $PSScriptRoot 'ObjectDBTsvIntegration.Tests.lua') (Join-Path $fixture 'data') (Join-Path $PSScriptRoot '../../../.db/shared/.main.lua')
		if ($LASTEXITCODE -ne 0) { throw "Lua 5.1 round trip failed: $LASTEXITCODE" }
	} else {
		Write-Host 'Lua 5.1 unavailable. Skipping the interpreter round trip.'
	}

	# Run the real entry point with a corrupt last row. IGNORE_ERRORS must not
	# turn a missing required input into a successful or partially written build.
	$tools = [IO.Directory]::CreateDirectory((Join-Path $fixture 'bad/.contrib/.tools')).FullName
	$raw = [IO.Directory]::CreateDirectory((Join-Path $fixture 'bad/.contrib/.raw/ObjectDB')).FullName
	$base = [IO.Directory]::CreateDirectory((Join-Path $fixture 'bad/.contrib/.db/shared/.config')).FullName
	[IO.File]::WriteAllText((Join-Path $base 'root.config'), '{"SINGULAR_PLURAL_FIELDS_LONG":{},"IgnoreWowheadRetrieval":true}')
	[IO.File]::WriteAllText((Join-Path $tools 'target.config'), '{"UseObjectDBTsv":true,"db-relative":"Standard/","PreProcessorTags":["RETAIL","IGNORE_ERRORS"],"DataPhase":"MID","DataPatch":[12,0,0,1]}')
	$inputFile = Join-Path $fixture 'data/.contrib/.raw/ObjectDB/Retail - ObjectDB.tsv'
	$firstRows = [IO.File]::ReadAllLines($inputFile)[0..1]
	$badFile = Join-Path $raw 'Retail - ObjectDB.tsv'
	[IO.File]::WriteAllText($badFile, (($firstRows + $firstRows[1]) -join [char]10) + [char]10)
	$log = Join-Path $fixture 'parser.log'
	$code = Invoke-FixtureProcess $parserCopy @('auto', 'config=target.config') $tools $log
	$message = [IO.File]::ReadAllText($log)
	if ($code -eq 0 -or !$message.Contains('Retail - ObjectDB.tsv, line 3: duplicate object ID') -or
		(Test-Path -LiteralPath (Join-Path $fixture 'bad/db'))) {
		throw "Parser did not stop before output on invalid TSV (exit $code). $message"
	}

	# The overlay inherits both the opt-in and Retail patch. Neither a missing
	# Cataclysm file nor the corrupt Retail file may mask a target conflict.
	$conflicts = @(
		'{"db-relative":"Cata/","DataPhase":"CATA","PreProcessorTags":["ANYCLASSIC","CATA","IGNORE_ERRORS"]}'
		'{"PreProcessorTags":["RETAIL","MOP_BEFORE_SOO","IGNORE_ERRORS"]}'
	)
	foreach ($overlay in $conflicts) {
		[IO.File]::WriteAllText((Join-Path $tools 'overlay.config'), $overlay)
		$code = Invoke-FixtureProcess $parserCopy @('auto', 'baseconfig=target.config', 'config=overlay.config') $tools $log
		$message = [IO.File]::ReadAllText($log)
		if ($code -eq 0 -or !$message.Contains('UseObjectDBTsv requires one supported build') -or
			!$message.Contains('DataPatch=[12,0,0,1]') -or (Test-Path -LiteralPath (Join-Path $fixture 'bad/db'))) {
			throw "Parser did not reject overlay $overlay before opening a TSV (exit $code). $message"
		}
	}
} finally {
	if (Test-Path -LiteralPath $fixture) { Remove-Item -LiteralPath $fixture -Recurse -Force }
}
