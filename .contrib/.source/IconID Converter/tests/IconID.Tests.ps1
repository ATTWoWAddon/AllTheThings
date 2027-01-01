<#
.SYNOPSIS
Checks IconID Converter's in-place Lua edits using only temporary files.
Run with an x64 .NET 10 host on PATH. Pass -ToolPath to test a freshly built DLL.
#>
param([string]$ToolPath = (Join-Path $PSScriptRoot '../../../.tools/IconID Converter.dll'))

$ErrorActionPreference = 'Stop'
$converter = (Resolve-Path -LiteralPath $ToolPath).ProviderPath
$root = Join-Path ([IO.Path]::GetTempPath()) ('att-iconid-' + [guid]::NewGuid())
$tools = Join-Path $root '.contrib/.tools'
$utf8 = [Text.UTF8Encoding]::new($false)

# The mock listfile resolves only the review icon. A lookup miss must leave even
# the last write time intact, so backdate the fixture before running the tool.
$source = @('ItemDB = {', ("`t" + '["icon"] = "Interface/Icons/review",'), '}', '') -join "`r`n"
$crlf = $source.Replace('"Interface/Icons/review"', '987654')
$lf = $crlf.Replace("`r`n", "`n")
$unmapped = $source.Replace('Icons/review', 'Icons/unmapped')
$miss = '.contrib/.raw/ItemDB/1.60.1 Forever - ItemDB.lua'
$timestamp = [datetime]::new(2000, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)

# The exploration post-processor shares a folder with exports but follows the
# ordinary LF rule, as do tables generated from raw ItemDB inputs.
$postProcessor = '.contrib/.db/standard/00 - DB/ExplorationDB/zzz - Post Processor.lua'
$expected = [ordered]@{
	'.contrib/.raw/ItemDB/1.15.7 Classic - ItemDB.lua' = $crlf
	'.contrib/.db/standard/00 - DB/ExplorationDB/ExplorationDB - MID.lua' = $crlf
	'.contrib/.db/season of discovery/00 - DB/ExplorationDB/ExplorationDB - VANILLA.lua' = $crlf
	'.contrib/.db/forever/.config/exploration/ExplorationAreaPositionDB.lua' = $crlf
	'.contrib/.db/standard/00 - Item DB/.dynamic/01 - Classic Era.lua' = $lf
	$postProcessor = $lf
	$miss = $unmapped
}

try {
	# The converter scans two directories above its working directory. Keep all
	# edits inside the fixture and supply the CSV locally to avoid a download.
	[void][IO.Directory]::CreateDirectory((Join-Path $tools 'Wago'))
	[IO.File]::WriteAllText((Join-Path $tools 'Wago/community-listfile.csv'), '987654;interface/icons/review.blp', $utf8)
	foreach ($name in $expected.Keys) {
		$path = Join-Path $root $name
		[void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($path))
		$text = if ($name -eq $miss) { $unmapped } else { $source }
		# The ordinary Lua writer must also remove a stale BOM and restore the final LF.
		if ($name -eq $postProcessor) { $text = [char]0xFEFF + $source.TrimEnd() }
		[IO.File]::WriteAllText($path, $text, $utf8)
	}
	[IO.File]::SetLastWriteTimeUtc((Join-Path $root $miss), $timestamp)

	Push-Location -LiteralPath $tools
	try {
		# Supply the newline consumed by the converter's final Console.ReadLine().
		'' | & dotnet $converter
		if ($LASTEXITCODE -ne 0) { throw "IconID Converter exited with code $LASTEXITCODE." }
	}
	finally {
		Pop-Location
	}

	# Compare bytes so decoding cannot hide a BOM or a changed line ending.
	foreach ($name in $expected.Keys) {
		$actual = [IO.File]::ReadAllBytes((Join-Path $root $name))
		if ([Convert]::ToBase64String($actual) -cne [Convert]::ToBase64String($utf8.GetBytes($expected[$name]))) {
			throw "Unexpected Lua bytes in $name."
		}
	}
	if ([IO.File]::GetLastWriteTimeUtc((Join-Path $root $miss)) -ne $timestamp) {
		throw "IconID Converter rewrote $miss without an icon match."
	}
	Write-Host 'IconID Converter offline tests passed.'
}
finally {
	if (Test-Path -LiteralPath $root) { Remove-Item -LiteralPath $root -Recurse -Force }
}
