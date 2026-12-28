#Requires -Version 5.1
<#
.SYNOPSIS
Tests CSV reports, Wago validation and cleanup using temporary files.
.NOTES
Use a 64-bit shell and keep the matching Parser.exe beside CSVCleaner.dll.
For a separate publish directory, supply the original Parser build directory
so Windows PowerShell can also load the .NET Framework dependencies.
The multiline cases load the formatted files through WagoData in Parser.exe.
.EXAMPLE
.\Wago.Tests.ps1 -CleanerPath ..\..\..\.tools\CSVCleaner.dll
.EXAMPLE
dotnet publish ..\CSVCleaner.csproj -c Release
.\Wago.Tests.ps1 -CleanerPath ..\..\..\.tools\publish\CSVCleaner.dll -ParserDirectory ..\..\..\.tools
#>
[CmdletBinding()]
param(
	[string] $CleanerPath = (Join-Path $PSScriptRoot '..\..\..\.tools\CSVCleaner.dll'),
	[string] $ParserDirectory
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$cleaner = (Resolve-Path -LiteralPath $CleanerPath).ProviderPath
$cleanerDirectory = Split-Path -Parent $cleaner
$parserPath = Join-Path $cleanerDirectory 'Parser.exe'
if (!$ParserDirectory) { $ParserDirectory = $cleanerDirectory }
$ParserDirectory = (Resolve-Path -LiteralPath $ParserDirectory).ProviderPath
if (-not (Test-Path -LiteralPath $parserPath -PathType Leaf)) {
	throw "Missing Parser.exe beside $cleaner. Wago validation requires the Parser metadata."
}
$dotnet = (Get-Command dotnet -CommandType Application | Select-Object -First 1).Source

function Assert-CleanerExit {
	param([int] $Expected, [string[]] $Arguments, [switch] $Report)

	if (!$Report) { $Arguments = @('--wago') + $Arguments }

	# Windows PowerShell can turn redirected stderr into errors. Capture the
	# diagnostic and check the exit code even when a rejection is expected.
	$ErrorActionPreference = 'Continue'
	$output = & $dotnet $cleaner @Arguments 2>&1
	if ($LASTEXITCODE -ne $Expected) {
		throw "Expected exit $Expected for $Arguments, got $LASTEXITCODE. $output"
	}
}

$directory = Join-Path ([IO.Path]::GetTempPath()) ('ATT-Wago-' + [Guid]::NewGuid().ToString('N'))
# Parser is loaded from bytes, so the host cannot probe its build directory or
# use Parser.exe.config's version redirects. Share one copy of each dependency
# across the test without locking the developer's files after the test finishes.
$csvLibraries = @{}
$resolveCsv = [ResolveEventHandler] {
	param($sender, $eventArgs)
	$name = [Reflection.AssemblyName]::new($eventArgs.Name).Name
	if ($name -notin @(
		'CsvHelper', 'Microsoft.Bcl.AsyncInterfaces', 'System.Buffers', 'System.Memory',
		'System.Numerics.Vectors', 'System.Runtime.CompilerServices.Unsafe', 'System.Threading.Tasks.Extensions'
	)) { return $null }
	if (!$csvLibraries.ContainsKey($name)) {
		$library = Join-Path $ParserDirectory "$name.dll"
		if (![IO.File]::Exists($library)) { return $null }
		$csvLibraries[$name] = [Reflection.Assembly]::Load([IO.File]::ReadAllBytes($library))
	}
	return $csvLibraries[$name]
}
[void] [IO.Directory]::CreateDirectory($directory)
[AppDomain]::CurrentDomain.add_AssemblyResolve($resolveCsv)
try {
	# Reports accept padding outside quotes. Filtering and output must still
	# use the original text, including the space or tab before the comma.
	$report = Join-Path $directory 'Report.csv'
	$reportFilter = Join-Path $directory 'Report.regex'
	$two = '"two" ,2'
	$one = '"one"' + "`t,1"
	$unsorted = "Name,ID`n$two`n$one`n"
	[IO.File]::WriteAllText($report, $unsorted)
	Assert-CleanerExit 0 @('--check-only', $report) -Report
	if ([IO.File]::ReadAllText($report) -cne $unsorted) { throw 'Checking changed a report.' }
	Assert-CleanerExit 0 @('--format-only', $report) -Report
	if ([IO.File]::ReadAllText($report) -cne $unsorted.Replace("`n", "`r`n")) { throw 'Formatting changed report fields.' }
	Assert-CleanerExit 0 @($report) -Report
	if ([IO.File]::ReadAllText($report) -cne "Name,ID`r`n$one`r`n$two`r`n") { throw 'Incorrect report order or padding.' }
	[IO.File]::WriteAllText($reportFilter, '^"two" ,2$')
	Assert-CleanerExit 0 @($report, $reportFilter) -Report
	if ([IO.File]::ReadAllText($report) -cne "Name,ID`r`n$two`r`n") { throw 'Report filter missed the original padding.' }

	foreach ($badRow in @('"two"x,2', '"unclosed,2')) {
		[IO.File]::WriteAllText($report, "Name,ID`r`n$badRow`r`n")
		Assert-CleanerExit 1 @('--check-only', $report) -Report
	}

	$current = Join-Path $directory 'Item.2.0.0.2.csv'
	$older = Join-Path $directory 'Item.1.0.0.1.csv'
	$filter = Join-Path $directory 'Item.regex'
	$valid = "ID,Name`r`n1,ok`r`n"
	[IO.File]::WriteAllText($older, $valid)
	# Exclude all bad rows from the output to test validation before filtering.
	[IO.File]::WriteAllText($filter, '^1,')

	# Both cached and staged files can have a valid ID and column count but
	# still fail in Parser because a value was truncated or incorrectly quoted.
	$effects = Join-Path $directory 'ItemXItemEffect.2.0.0.2.csv'
	$previous = Join-Path $directory 'ItemXItemEffect.1.0.0.1.csv'
	$stage = "$effects.123.456.tmp"
	$complete = "ID,ItemEffectID,ItemID`r`n40,2,17`r`n41,3,117`r`n"
	[IO.File]::WriteAllText($previous, $complete)
	foreach ($invalid in @(
		$complete.Replace("117`r`n", '')
		$complete.Replace('117', '"117" ')
		$complete.Replace('41,3,', '41,"3"' + "`t,")
		$complete.Replace('41,3,', '"4"1,3,')
		$complete.Replace('ItemID', '"ItemID" ')
	)) {
		[IO.File]::WriteAllText($effects, $invalid)
		[IO.File]::WriteAllText($stage, $invalid)
		Assert-CleanerExit 1 @('--check-only', $effects)
		Assert-CleanerExit 1 @('--format-only', $stage)
		Assert-CleanerExit 1 @($effects)
		Assert-CleanerExit 1 @($effects, $filter)
		Assert-CleanerExit 1 @('--prune-older', $effects)
		if ([IO.File]::ReadAllText($effects) -cne $invalid -or [IO.File]::ReadAllText($stage) -cne $invalid -or
			[IO.File]::ReadAllText($previous) -cne $complete) {
			throw 'Rejected Wago data changed the staged, current or previous file.'
		}
	}

	# A closing quote can be immediately followed by a comma, CRLF or EOF.
	$quoted = $complete.Replace('40,2,17', '"40",2,"17"').Replace("117`r`n", '"117"')
	[IO.File]::WriteAllText($stage, $quoted)
	Assert-CleanerExit 0 @('--format-only', $stage)
	if ([IO.File]::ReadAllText($stage) -cne ($quoted + "`r`n")) { throw 'Valid quotes changed during formatting.' }
	$text = Join-Path $directory 'HolidayNames.deDE.2.0.0.2.csv'
	[IO.File]::WriteAllText($text, "ID,Name_lang`r`n1,`r`n" + '2,"a ""quoted"" name"' + "`r`n")
	Assert-CleanerExit 0 @('--check-only', $text)

	# A doubled quote followed by a comma and a newline used to end the
	# record early in Parser, even though CSVCleaner accepted the entire row.
	# Load a fresh copy so repeated tests do not reuse cached rows or lock
	# the deployed executable while the PowerShell session stays open.
	$parser = [Reflection.Assembly]::Load([IO.File]::ReadAllBytes($parserPath))
	$wagoData = $parser.GetType('ATT.DB.WagoData', $true)
	foreach ($table in @('Achievement', 'QuestLine', 'HolidayNames')) {
		$column = if ($table -eq 'Achievement') { 'Description_lang' } else { 'Name_lang' }
		$filename = "$table.12.1.7.71586.csv"
		$path = Join-Path $directory $filename
		$prior = Join-Path $directory "$table.12.1.7.71500.csv"
		$old = "$column,ID`r`nPrevious,5`r`n"
		$csv = "$column,ID`r`n" + '"Go to ""Icecrown"",' + "`r`n" + 'then return.",6' + "`r`n"
		[IO.File]::WriteAllText($prior, $old)
		[IO.File]::WriteAllText($path, $csv.Replace('",6', '",invalid'))
		Assert-CleanerExit 1 @('--prune-older', $path)
		if ([IO.File]::ReadAllText($prior) -cne $old) { throw "Invalid multiline $table data removed the previous build." }

		[IO.File]::WriteAllText($path, $csv.Replace("`r`n", "`n"))
		Assert-CleanerExit 0 @('--format-only', $path)
		Assert-CleanerExit 0 @($path)
		if ([IO.File]::ReadAllText($path) -cne $csv) { throw "Changed multiline $table data." }

		# WagoData extracts the table from a Windows filename. Pass only the
		# basename so the same test works with other directory separators.
		$originalDirectory = [Environment]::CurrentDirectory
		try {
			[Environment]::CurrentDirectory = $directory
			$wagoData::LoadFromCSV($filename)
		} finally {
			[Environment]::CurrentDirectory = $originalDirectory
		}
		$type = $parser.GetType("ATT.DB.Types.$table", $true)
		$rows = $wagoData.GetMethod('GetAll').MakeGenericMethod($type).Invoke($null, @())
		$expected = 'Go to "Icecrown",' + "`r`nthen return."
		if ($rows.Count -ne 1 -or $rows[[long]6].$column -cne $expected) { throw "Parser misread multiline $table data." }
		Assert-CleanerExit 0 @('--prune-older', $path)
		if ([IO.File]::Exists($prior)) { throw "Validated $table data did not replace the previous build." }
	}

	foreach ($case in @(
		@('ItemBonus', 'Value_0', '2147483648', '2147483647'),
		@('WorldMapOverlay', 'OffsetX', '1e40', '-1.5'),
		@('UiMapAssignment', 'UiMin_0', 'invalid', '1.25e-3')
	)) {
		$table, $column, $badValue, $goodValue = $case
		$path = Join-Path $directory "$table.csv"
		[IO.File]::WriteAllText($path, "$column,ID`r`n$badValue,1`r`n")
		Assert-CleanerExit 1 @('--check-only', $path)
		[IO.File]::WriteAllText($path, "$column,ID`r`n$goodValue,1`r`n")
		Assert-CleanerExit 0 @('--check-only', $path)
	}

	foreach ($row in @('2', '2,extra,column', ',missing', 'N/A,invalid', '9223372036854775808,overflow')) {
		$invalid = $valid + $row + "`r`n"
		[IO.File]::WriteAllText($current, $invalid)
		Assert-CleanerExit 1 @('--check-only', $current)
		Assert-CleanerExit 1 @('--format-only', $current)
		Assert-CleanerExit 1 @($current, $filter)
		Assert-CleanerExit 1 @('--prune-older', $current)
		if ([IO.File]::ReadAllText($current) -cne $invalid -or [IO.File]::ReadAllText($older) -cne $valid) {
			throw "A rejected row changed the current or previous build. Row = $row"
		}
	}

	$keep = @(
		'Item.3.0.0.3.csv', 'Item.2.0.0.10.csv', 'Item.2026-backup.csv',
		'Item.1.0.0.1.local.csv', 'Item.1.0.0.csv', 'Item.deDE.1.0.0.1.csv',
		'Item.frFR.1.0.0.1.csv', 'ItemBonus.1.0.0.1.csv'
	)
	foreach ($name in $keep) {
		[IO.File]::WriteAllText((Join-Path $directory $name), $valid)
	}
	[IO.File]::WriteAllText($current, "Name,ID`r`n`"quoted,`r`ntext`",1`r`n")
	Assert-CleanerExit 0 @('--check-only', $current)
	if (-not [IO.File]::Exists($older)) { throw 'Check-only removed a previous build.' }
	Assert-CleanerExit 0 @('--prune-older', $current)
	if ([IO.File]::Exists($older)) { throw 'The older build was left behind.' }
	foreach ($name in $keep) {
		if (-not [IO.File]::Exists((Join-Path $directory $name))) { throw "Unexpected deletion of $name" }
	}

	$localized = Join-Path $directory 'Item.deDE.2.0.0.2.csv'
	[IO.File]::WriteAllText($localized, "ID,Name`r`n")
	Assert-CleanerExit 0 @('--prune-older', $localized)
	if ([IO.File]::Exists((Join-Path $directory 'Item.deDE.1.0.0.1.csv')) -or
		-not [IO.File]::Exists((Join-Path $directory 'Item.frFR.1.0.0.1.csv')) -or
		-not [IO.File]::Exists($current) -or -not [IO.File]::Exists($localized)) {
		throw 'Locale cleanup did not preserve the correct builds.'
	}
	Write-Host 'CSV report and Wago tests passed.'
}
finally {
	[AppDomain]::CurrentDomain.remove_AssemblyResolve($resolveCsv)
	Remove-Item -LiteralPath $directory -Recurse -Force
}
