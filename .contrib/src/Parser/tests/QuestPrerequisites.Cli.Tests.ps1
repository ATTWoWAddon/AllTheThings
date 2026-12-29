#Requires -Version 5.1
<#
.SYNOPSIS
Checks the selected flavor and exit status in fresh Parser processes.
.NOTES
BuildTools supplies the x64 executable. All inputs live in a temporary
directory so a fallback to the base config can never check the real DB.
#>
[CmdletBinding()]
param(
	[Parameter(Mandatory = $true)]
	[string] $ParserPath
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false
$parser = (Resolve-Path -LiteralPath $ParserPath).ProviderPath
$fixture = Join-Path ([IO.Path]::GetTempPath()) ('ATT-QuestConfig-' + [Guid]::NewGuid().ToString('N'))

# A bad layer must stop before analysis, including when it precedes the
# check-quests switch. A nonzero exit from an unrelated crash is insufficient.
function Assert-RejectedQuestConfig {
	param([string[]] $Arguments, [string] $Expected)
	$output = (& $parser @Arguments) -join [Environment]::NewLine
	if ($LASTEXITCODE -eq 0 -or !$output.Contains($Expected) -or $output.Contains('Quest prerequisites [')) {
		throw "Unexpected result for $Arguments (exit $LASTEXITCODE) $output"
	}
	Write-Host "PASS rejected $Arguments"
}

try {
	$work = Join-Path $fixture 'work'
	$shared = Join-Path $fixture '.db/shared/.config'
	[void] [IO.Directory]::CreateDirectory($shared)
	[void] [IO.Directory]::CreateDirectory((Join-Path $work 'headers'))
	[void] [IO.Directory]::CreateDirectory((Join-Path $work 'data'))
	# Empty Lua globals satisfy the Parser's startup contract without source
	# records. Only the selected overlay supplies the name in the summary.
	[IO.File]::WriteAllText((Join-Path $work 'headers/empty.lua'), @'
ALLIANCE_ONLY, HORDE_ONLY, ALL_RACES, ALL_CLASSES = {}, {}, {}, {}
SKILL_ID_CONVERSION_TABLE, MERGE_OBJECT_FIELDS, MERGE_FROM_OBJECT_FIELDS = {}, {}, {}
MAPID_COORD_SHIFTS, SUPPORTED_LOCALES, FIRST_EXPANSION_PATCH, MAPID_MERGE_REPLACEMENTS = {}, {}, {}, {}
SORTABLE_FIELDS = { Fields = { "sourceQuests" } }
POST_PROCESSING_FUNCTIONS, GlobalDBs = {}, {}
'@)
	[IO.File]::WriteAllText((Join-Path $shared 'root.config'),
		'{"root-addon":"..","root-data":"data","shared-data":"headers","SINGULAR_PLURAL_FIELDS_LONG":{}}')
	[IO.File]::WriteAllText((Join-Path $work 'base.config'),
		'{"db-relative":"Base/","DataPhase":"MID","DataPatch":[12,1,7,71319],"PreProcessorTags":["RETAIL"]}')
	[IO.File]::WriteAllText((Join-Path $work 'chosen=1.config'),
		'{"db-relative":"Selected/","SOURCED":["questID"],"SINGULAR_PLURAL_FIELDS_LONG":{"sourceQuest":"sourceQuests"}}')
	[IO.File]::WriteAllText((Join-Path $work 'malformed.config'), '{"DataPhase":"\uZZZZ"}')
	[IO.File]::WriteAllText((Join-Path $work 'array.config'), '[]')
	[IO.File]::WriteAllText((Join-Path $work 'null.config'), 'null')
	Push-Location -LiteralPath $work
	try {
		$base = 'baseconfig=base.config'
		$output = (& $parser check-quests $base 'config=chosen=1.config') -join [Environment]::NewLine
		if ($LASTEXITCODE -ne 0 -or !$output.Contains('Quest prerequisites [Selected, MID]: 0 findings')) {
			throw "Failed to check the selected flavor (exit $LASTEXITCODE) $output"
		}
		Write-Host 'PASS checked the selected flavor'
		foreach ($name in 'missing.config', 'malformed.config', 'array.config', 'null.config') {
			Assert-RejectedQuestConfig @('check-quests', $base, "config=$name") "from $name"
		}
		Assert-RejectedQuestConfig @('--check-quests', 'baseconfig=missing.config', 'config=base.config') 'from missing.config'
		Assert-RejectedQuestConfig @('config=', $base, 'check-quests') "Missing 'config'"
		Assert-RejectedQuestConfig @('check-quests', 'baseconfig=', 'config=base.config') "Missing 'baseconfig'"
		Assert-RejectedQuestConfig @('check-quests', $base) 'from ../.db/standard/.config/retail/retail.config'

		# Introduce a synthetic back edge from 1120 to 1122. Completing 1121
		# could waive 1120. Exercise the real Lua import and lockCriteria -> lc
		# merge before checking the conditional verdict on both factions.
		[IO.File]::WriteAllText((Join-Path $work 'data/quests.lua'), @'
_.Zones = {
	{ questID=1119 },
	{ questID=1120, sourceQuest=1122, lockCriteria={1,"questID",1121} },
	{ questID=1121, sourceQuest=1119, lockCriteria={1,"questID",1120} },
	{ questID=1122, sourceQuests={1120,1121} },
}
'@)
		$output = (& $parser check-quests $base 'config=chosen=1.config') -join [Environment]::NewLine
		if ($LASTEXITCODE -ne 0 -or !$output.Contains('conditional-cycle questID:1120:faction:Alliance') -or
			!$output.Contains('conditional-cycle questID:1120:faction:Horde') -or !$output.Contains('lockCriteria=[1,questID,1121]')) {
			throw "Lost the merged lock during analysis (exit $LASTEXITCODE) $output"
		}
		Write-Host 'PASS imported locks leave the synthetic cycle conditional'

		# The first layer uses the constructor, before tags or fallback
		# settings exist. It must fail as cleanly as an invalid overlay.
		$root = Join-Path $shared 'root.config'
		[IO.File]::WriteAllText($root, '[]')
		Assert-RejectedQuestConfig @('check-quests', $base, 'config=chosen=1.config') 'from ../.db/shared/.config/root.config'
		[IO.File]::Move($root, (Join-Path $shared 'unused.config'))
		Assert-RejectedQuestConfig @('check-quests', $base, 'config=chosen=1.config') 'from ../.db/shared/.config/root.config'
		if (Test-Path -LiteralPath (Join-Path $fixture 'db')) { throw 'check-quests created an export folder.' }
	} finally { Pop-Location }
} finally {
	if (Test-Path -LiteralPath $fixture) { Remove-Item -LiteralPath $fixture -Recurse -Force }
}
