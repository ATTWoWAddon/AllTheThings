#Requires -Version 5.1
<#
.SYNOPSIS
Checks flavor selection and rejects incomplete inputs in fresh Parser processes.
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

# Verify the actual diagnostic as well as the process status. No failed load
# may run the checker or publish a graph. Only the final control writes a dump.
# A bad setting must identify the offending field as well as its input file.
function Assert-RejectedQuestInput {
	param([string[]] $Arguments, [string] $Expected, [string] $Field = '')
	$output = (& $parser @Arguments) -join [Environment]::NewLine
	if ($LASTEXITCODE -eq 0 -or !$output.Contains($Expected) -or !$output.Contains($Field) -or
		$output.Contains('Quest prerequisites [') -or
		(Test-Path -LiteralPath (Join-Path $fixture '.contrib/Debugging/Graph'))) {
		throw "Unexpected result for $Arguments (exit $LASTEXITCODE) $output"
	}
	Write-Host "PASS rejected $Arguments ($Expected $Field)"
}

try {
	$work = Join-Path $fixture 'work'
	$shared = Join-Path $fixture '.db/shared/.config'
	[void] [IO.Directory]::CreateDirectory($shared)
	[void] [IO.Directory]::CreateDirectory((Join-Path $work 'headers'))
	[void] [IO.Directory]::CreateDirectory((Join-Path $work 'data'))
	[void] [IO.Directory]::CreateDirectory((Join-Path $work 'json'))
	# Empty Lua globals satisfy the Parser's startup contract without source
	# records. Only the selected overlay supplies the name in the summary.
	[IO.File]::WriteAllText((Join-Path $work 'headers/empty.lua'), @'
ALLIANCE_ONLY, HORDE_ONLY, ALL_RACES, ALL_CLASSES = {}, {}, {}, {}
SKILL_ID_CONVERSION_TABLE, MERGE_OBJECT_FIELDS, MERGE_FROM_OBJECT_FIELDS = {}, {}, {}
-- Include children and allow faction records to exercise nested JSON merges.
MERGE_OBJECT_FIELDS.questID = {"sourceQuests", "sqreq", "g", "aqd", "hqd"}
MERGE_FROM_OBJECT_FIELDS.questID = {"sourceQuests", "sqreq"}
MAPID_COORD_SHIFTS, SUPPORTED_LOCALES, FIRST_EXPANSION_PATCH, MAPID_MERGE_REPLACEMENTS = {}, {}, {}, {}
SORTABLE_FIELDS = { Fields = { "sourceQuests" } }
POST_PROCESSING_FUNCTIONS, GlobalDBs = {}, {}
'@)
	$root = Join-Path $shared 'root.config'
	$rootConfig = '{"root-addon":"..","root-data":"data","shared-data":"headers","SINGULAR_PLURAL_FIELDS_LONG":{}}'
	[IO.File]::WriteAllText($root, $rootConfig)
	[IO.File]::WriteAllText((Join-Path $work 'base.config'),
		'{"db-relative":"Base/","DataPhase":"MID","DataPatch":[12,1,7,71319],"PreProcessorTags":["RETAIL"],"json-directories":["json",],}')
	$source = Join-Path $work 'json/input.json'
	[IO.File]::WriteAllText($source, '{}')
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
			Assert-RejectedQuestInput @('check-quests', $base, "config=$name") "from $name"
		}
		Assert-RejectedQuestInput @('--check-quests', 'baseconfig=missing.config', 'config=base.config') 'from missing.config'
		Assert-RejectedQuestInput @('config=', $base, 'check-quests') "Missing 'config'"
		Assert-RejectedQuestInput @('check-quests', 'baseconfig=', 'config=base.config') "Missing 'baseconfig'"
		Assert-RejectedQuestInput @('check-quests', $base) 'from ../.db/standard/.config/retail/retail.config'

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

		# Valid Lua must not mask a rejected JSON source when the next stage
		# resets its errors. Check both the console and debug paths.
		$cli = @('check-quests', $base, 'config=chosen=1.config')
		$debugCli = $cli + 'debug-nolog'
		foreach ($bad in '[]', 'null', 'not-json', '{}{}', '{"key":1oops}', '{}// trailing', "{'quests':[]}") {
			[IO.File]::WriteAllText($source, $bad)
			Assert-RejectedQuestInput $cli 'input.json: Invalid format!'
			Assert-RejectedQuestInput $debugCli 'input.json: Invalid format!'
		}
		# Keep these as raw strings. A round trip through a dictionary can
		# lose the duplicate before the actual Parser sees it. A decoded key
		# must be unique even when both declarations have the same value.
		foreach ($fields in '"sqreq":1,"sourceQuestNumRequired":0,"sqreq":0',
			'"sqreq":0,"sourceQuestNumRequired":0,"sqreq":1', '"sqreq":1.1,"sqreq":0',
			'"sqreq":1,"s\u0071req":0', '"sqreq":1,"sqreq":1') {
			[IO.File]::WriteAllText($source, '{"quests":[{"questID":31,"g":[{"questID":32,"sourceQuests":[32],' + $fields + '}]}]}')
			Assert-RejectedQuestInput $cli "Duplicate JSON property 'sqreq'" 'input.json'
			Assert-RejectedQuestInput $debugCli "Duplicate JSON property 'sqreq'" 'input.json'
		}
		[IO.File]::WriteAllText($source, '{}')

		$quests = Join-Path $work 'data/quests.lua'
		$overlay = Join-Path $work 'checks.config'
		$checks = @('check-quests', 'debug-nolog', $base, 'config=checks.config')
		# The directory probes have no SOURCED overlay. Keep their input
		# independent of the conditional-cycle fixture above.
		[IO.File]::WriteAllText($quests, '_.Zones={{questID=31}}')

		# Mixing scalar and array overrides can silently select another
		# flavor or leave the previous layer's source directories in use.
		foreach ($case in @(
			@('root-data', '["other"]'), @('root-data', '{}'), @('shared-data', 'null'),
			@('db-relative', '["Selected/"]'), @('root-addon', '"  "'),
			@('json-directories', '"json"'), @('wago-directories', '"absent"'),
			@('json-directories', '["json",null]'), @('wago-directories', '[["dir"]]'),
			@('json-directories', '[" "]'), @('wago-directories', '[1]'),
			@('PreProcessorTags', '"CLASSIC"'), @('PreProcessorTags', '["CLASSIC",false]'),
			@('PreProcessorTags', '[" "]'), @('DataPhase', '["SEASON_OF_DISCOVERY"]'), @('DataPhase', '""'),
			@('DataPatch', '"1.15.9.71313"'), @('DataPatch', '[]'), @('DataPatch', '[1,2,3,4,5]'),
			@('DataPatch', '[1,-1]'), @('DataPatch', '[true]'), @('DataPatch', '[1.0000000000000001]'),
			@('DataPhase', '"NOT_REAL"'), @('DataPhase', '"UNKNOWN"'),
			@('DataPatch', '[1]'), @('DataPatch', '[9999]'), @('DataPatch', '[0,0,0,0]'),
			@('DataPatch', '[1,100,0]'), @('DataPatch', '[1,0,100]'), @('DataPatch', '[1,15,9,1000000]'),
			@('DataPatch', '[922337203,68,54,775808]'), @('DataPatch', '[2147483648]')
		)) {
			[IO.File]::WriteAllText($overlay, '{"' + $case[0] + '":' + $case[1] + '}')
			Assert-RejectedQuestInput $checks 'from checks.config' $case[0]
			Assert-RejectedQuestInput @('check-quests', $base, 'config=checks.config') 'from checks.config' $case[0]
		}

		# A valid override must actually select quest 32 in the preprocessor.
		# The default branch has no findings, so an exit code alone is insufficient.
		foreach ($case in @(
			@('CLASSIC', '"PreProcessorTags":["CLASSIC"]'),
			@('SEASON_OF_DISCOVERY', '"DataPhase":"SEASON_OF_DISCOVERY"'),
			@('BEFORE 2.0.0', '"DataPatch":[11509]'),
			@('BEFORE 2.0.0', '"DataPatch":[1,15]'),
			@('BEFORE 2.0.0', '"DataPatch":[1,15,9,71313]'),
			@('BEFORE 2.0.0', '"DataPatch":[1,99,99,999999]'),
			@('AFTER 2.0.0', '"DataPatch":[922337203,68,54,775807]')
		)) {
			[IO.File]::WriteAllText($overlay, '{"SOURCED":["questID"],' + $case[1] + '}')
			[IO.File]::WriteAllText($quests, "-- #if $($case[0])`n_.Zones={{questID=32,sourceQuests={32}}}`n-- #else`n_.Zones={{questID=31}}`n-- #endif`n")
			$output = (& $parser check-quests $base 'config=checks.config') -join [Environment]::NewLine
			if ($LASTEXITCODE -eq 0 -or !$output.Contains('blocked-cycle questID:32:faction:Alliance')) {
				throw "Wrong branch for $($case[0]) (exit $LASTEXITCODE) $output"
			}
			Write-Host "PASS selected the blocked quest under $($case[0])"
		}
		[IO.File]::WriteAllText($quests, '_.Zones={{questID=31}}')

		# A real overlay can clear inherited directories. Distinguish this
		# from omitting the field, which must still read the bad JSON above.
		[IO.File]::WriteAllText($source, 'not-json')
		[IO.File]::WriteAllText($overlay, '{"db-relative":"Selected/","json-directories":[],"wago-directories":[]}')
		$output = (& $parser check-quests $base 'config=checks.config') -join [Environment]::NewLine
		if ($LASTEXITCODE -ne 0 -or !$output.Contains('Quest prerequisites [Selected, MID]')) {
			throw "Failed to clear inherited directories (exit $LASTEXITCODE) $output"
		}
		Write-Host 'PASS an explicit empty list clears inherited directories'
		[IO.File]::WriteAllText($source, '{}')

		# IGNORE_ERRORS is an export policy. Fail on broken Lua, a missing
		# startup global and an exception while enumerating the source tree.
		foreach ($tags in '["RETAIL"]', '["RETAIL","IGNORE_ERRORS"]') {
			[IO.File]::WriteAllText($overlay, '{"PreProcessorTags":' + $tags + '}')
			[IO.File]::WriteAllText($quests, '_.Zones = {')
			Assert-RejectedQuestInput $checks 'unexpected symbol'
			[IO.File]::WriteAllText($quests, 'SKILL_ID_CONVERSION_TABLE = nil')
			Assert-RejectedQuestInput $checks "Missing 'SKILL_ID_CONVERSION_TABLE'"
			[IO.File]::WriteAllText($quests, '_.Zones = {{questID=31}}')
			foreach ($field in 'shared-data', 'root-data') {
				[IO.File]::WriteAllText($overlay, '{"PreProcessorTags":' + $tags + ',"' + $field + '":"absent-data"}')
				Assert-RejectedQuestInput $checks 'absent-data'
			}
		}

		# All three layers must consume the entire object. ATT permits a
		# trailing comma, as in base.config above, but requires separators.
		foreach ($file in '../.db/shared/.config/root.config', 'base.config', 'chosen=1.config') {
			$layer = (Resolve-Path -LiteralPath $file).ProviderPath
			$valid = [IO.File]::ReadAllText($layer)
			foreach ($bad in '{}{"db-relative":"Selected/"}', '{"db-relative":"Other/"}{"db-relative":"Selected/"}',
				'{"db-relative":"Other/"}garbage', '{"db-relative":"Other/" "DataPhase":"MID"}',
				'{"DataPatch":[12 1]}', '{"values":[1true]}', '{}// trailing', "{'db-relative':'Other/'}",
				'{"a":/*comment*/1}', '{"a":0x10}') {
				[IO.File]::WriteAllText($layer, $bad)
				Assert-RejectedQuestInput $debugCli "from $file"
			}
			[IO.File]::WriteAllText($layer, '{"root-data":["data"]}')
			Assert-RejectedQuestInput $debugCli "from $file" 'root-data'
			# Each file is a new scope. Overriding a base version is valid,
			# but one object cannot hide a build or select two versions.
			foreach ($fields in '"DataPatch":[1,15,9,1000000],"DataPatch":[12,1,7,71319]',
				'"DataPatch":[12,1,7,71319],"DataPatch":[1,15,9]', '"DataPatch":[1,15,9],"Data\u0050atch":[12,1,7,71319]') {
				[IO.File]::WriteAllText($layer, '{' + $fields + '}')
				Assert-RejectedQuestInput $debugCli "from $file" "Duplicate JSON property 'DataPatch'"
			}
			[IO.File]::WriteAllText($layer, $valid)
		}

		# A missing first layer must fail even before tags are available.
		[IO.File]::WriteAllText($root, '[]')
		Assert-RejectedQuestInput $cli 'from ../.db/shared/.config/root.config'
		[IO.File]::Move($root, (Join-Path $shared 'unused.config'))
		Assert-RejectedQuestInput $cli 'from ../.db/shared/.config/root.config'
		[IO.File]::WriteAllText($root, $rootConfig)

		# These values used to round or coerce to a valid integer before the
		# graph saw them. Exercise actual Lua imports, including faction data.
		foreach ($bad in 'sqreq=0.5', 'sqreq=1.1', 'sqreq=1.0000000000000002', 'sqreq=-0.1', 'sqreq=true', 'sqreq=false',
			'sqreq="0"', 'sourceQuestNumRequired=-0.1', 'aqd={sqreq=0.5}', 'hqd={sqreq=true}') {
			[IO.File]::WriteAllText($quests, '_.Zones={{questID=30},{questID=31,sourceQuest=30,' + $bad + '}}')
			Assert-RejectedQuestInput $debugCli 'invalid-threshold'
		}
		foreach ($bad in 'sourceQuest=31.2', 'sourceQuest="31"', 'sourceQuests={true}',
			'sourceQuests={30,30.2}', 'sourceQuests={0}', 'aqd={sourceQuest=31.2}') {
			[IO.File]::WriteAllText($quests, '_.Zones={{questID=30},{questID=31,' + $bad + '}}')
			Assert-RejectedQuestInput $debugCli 'invalid-quest-id' 'sourceQuest'
		}
		foreach ($bad in 'questID=31.2', 'questID=0', 'questID="31"', 'aqd={questID=31.2},hqd={questID=31}') {
			[IO.File]::WriteAllText($quests, '_.Zones={{' + $bad + ',sourceQuest=31}}')
			Assert-RejectedQuestInput $debugCli 'invalid-quest-id' 'questID'
		}
		# Neither Lua table enumeration order nor alias order should pick a
		# winner. Report both original names and the offending source file.
		foreach ($value in '1', '1.1', '"0"') {
			$alias = 'sourceQuestNumRequired=' + $value
			foreach ($pair in "sqreq=0,$alias", "$alias,sqreq=0") {
				[IO.File]::WriteAllText($quests, "_.Zones={{questID=31,sourceQuest=31,$pair}}")
				Assert-RejectedQuestInput $debugCli 'invalid-threshold: sqreq=0 and sourceQuestNumRequired=' 'quests.lua'
			}
		}
		foreach ($pair in 'sqreq=0,sourceQuestNumRequired=0', 'sourceQuestNumRequired=1.0,sqreq=1', 'sourceQuestNumRequired=1') {
			[IO.File]::WriteAllText($quests, "_.Zones={{questID=31,sourceQuest=31,$pair}}")
			$output = (& $parser @cli) -join [Environment]::NewLine
			$blocked = $pair.Contains('Required=1')
			if (($LASTEXITCODE -ne 0) -ne $blocked -or !$output.Contains('Quest prerequisites [Selected, MID]') -or
				$output.Contains('blocked-cycle questID:31:faction:Alliance') -ne $blocked) {
				throw "Wrong threshold for $pair (exit $LASTEXITCODE) $output"
			}
			Write-Host "PASS checked $pair"
		}

		# Run each conflicting pair in fresh processes and both key orders.
		# The diagnostic must identify both original names before a random
		# table iteration can discard a bad ID or a faction-specific rule.
		foreach ($case in @(
			@('sourceQuests={31}', 'sourceQuestIDs={30}', 'conflicting-aliases: sourceQuests and sourceQuestIDs'),
			@('sourceQuests={31.2}', 'sourceQuestIDs={30}', 'invalid-quest-id: sourceQuests and sourceQuestIDs'),
			@('sourceQuestID=31', 'sourceQuestIDs={30}', 'conflicting-aliases: sourceQuestID and sourceQuestIDs'),
			@('sourceQuests={30,31}', 'sourceQuestIDs={31,30}', 'conflicting-aliases: sourceQuests and sourceQuestIDs'),
			@('altQuests={30}', 'exclusiveWithQuests={31}', 'conflicting-aliases: altQuests and exclusiveWithQuests'),
			@('g={{questID=32}}', 'groups={{questID=33}}', 'conflicting-aliases: g and groups'),
			@('lc={1,"questID",30}', 'lockCriteria={1,"questID",31}', 'conflicting-aliases: lc and lockCriteria'),
			@('c={1}', 'classIDs={2}', 'conflicting-aliases: c and classIDs'),
			@('aqd={sourceQuests={31}}', 'allianceQuestData={sourceQuests={30}}', 'conflicting-aliases: aqd and allianceQuestData'),
			@('hqd={sourceQuests={31}}', 'hordeQuestData={sourceQuests={30}}', 'conflicting-aliases: hqd and hordeQuestData'),
			@('questIDA=31.2', 'allianceQuestID=31', 'invalid-quest-id: questIDA and allianceQuestID'),
			@('questIDH=31', 'hordeQuestID=32', 'conflicting-aliases: questIDH and hordeQuestID'),
			@('aQuestID=30', 'allyQuestID=31,allianceQuestID=30', 'conflicting-aliases: aQuestID and allyQuestID')
		)) {
			foreach ($pair in ($case[0] + ',' + $case[1]), ($case[1] + ',' + $case[0])) {
				[IO.File]::WriteAllText($quests, "_.Zones={{questID=30},{questID=31,$pair}}")
				Assert-RejectedQuestInput $cli $case[2] 'quests.lua'
				Assert-RejectedQuestInput $debugCli $case[2] 'quests.lua'
			}
		}
		# Equivalent list and nested table aliases describe one requirement.
		# A distinct singular sourceQuest still adds its own second slot.
		# Quest 30 supplies one, leaving just the self-link unsatisfied.
		foreach ($fields in 'sourceQuests={30},sourceQuestIDs={30.0}', 'sourceQuestID=30,sourceQuests={30}',
			'aqd={sourceQuests={30},sqreq=1},allianceQuestData={sourceQuestIDs={30},sourceQuestNumRequired=1.0}',
			'aqd={sourceQuestID=30},allianceQuestData={sourceQuests={30}}',
			'hordeQuestData={sourceQuestID=30},hqd={sourceQuests={30}}',
			'sourceQuest=31,sourceQuests={30}', 'sourceQuests={30},sourceQuest=31') {
			[IO.File]::WriteAllText($quests, "_.Zones={{questID=30},{questID=31,$fields}}")
			$output = (& $parser @cli) -join [Environment]::NewLine
			$two = $fields.Contains('sourceQuest=31')
			if (($LASTEXITCODE -ne 0) -ne $two -or !$output.Contains('Quest prerequisites [Selected, MID]') -or
				$output.Contains('31 needs 1 of 2') -ne $two) {
				throw "Wrong Lua alias result for $fields (exit $LASTEXITCODE) $output"
			}
			Write-Host "PASS checked Lua fields $fields"
		}

		# Primary keys bypass field merging. Neither those nor merged fields
		# may round to an integer before validation, even in an array.
		[IO.File]::WriteAllText($quests, '_.Zones={{questID=30},{questID=31}}')
		foreach ($number in '31.2', '30.0000000000000001', '31.0000000000000001', '309999999999999999e-16') {
			[IO.File]::WriteAllText($source, '{"quests":[{"questID":' + $number + '}]}')
			Assert-RejectedQuestInput $debugCli 'invalid-quest-id: questID=' 'input.json'
			[IO.File]::WriteAllText($source, '{"quests":[{"questID":31,"sourceQuests":[' + $number + ']}]}')
			Assert-RejectedQuestInput $debugCli 'invalid-quest-id: sourceQuests=' 'input.json'
		}
		foreach ($fields in '"sqreq":1.0000000000000001', '"sqreq":0,"sourceQuestNumRequired":1',
			'"sourceQuestNumRequired":1,"sqreq":0') {
			[IO.File]::WriteAllText($source, '{"quests":[{"questID":31,"sourceQuests":[30],' + $fields + '}]}')
			Assert-RejectedQuestInput $debugCli 'invalid-threshold' 'input.json'
		}
		# An exactly integral exponent must make it through the merge and
		# produce a genuine self-link. A silently skipped field would pass.
		[IO.File]::WriteAllText($source, '{"quests":[{"questID":31.0,"sourceQuests":[3.1e1],"sqreq":1.0,"sourceQuestNumRequired":1}]}')
		$output = (& $parser @cli) -join [Environment]::NewLine
		if ($LASTEXITCODE -eq 0 -or !$output.Contains('blocked-cycle questID:31:faction:Alliance')) {
			throw "Lost the integral JSON prerequisite (exit $LASTEXITCODE) $output"
		}
		Write-Host 'PASS imported exact JSON integers with decimal points and exponents'

		# Child and faction dictionaries bypass the top-level database merge.
		# Neither order may reach graph analysis, even without a debug dump.
		[IO.File]::WriteAllText($quests, '_.Zones={{questID=31}}')
		foreach ($pair in '"sqreq":0,"sourceQuestNumRequired":1', '"sourceQuestNumRequired":1,"sqreq":0') {
			foreach ($nested in @(
				('"g":[{"questID":32,"sourceQuests":[32],' + $pair + '}]'),
				('"aqd":{' + $pair + '}'), ('"hqd":{' + $pair + '}')
			)) {
				[IO.File]::WriteAllText($source, '{"quests":[{"questID":31,"sourceQuests":[31],' + $nested + '}]}')
				Assert-RejectedQuestInput $cli 'invalid-threshold: sqreq=0 and sourceQuestNumRequired=1' 'input.json'
				Assert-RejectedQuestInput $debugCli 'invalid-threshold: sqreq=0 and sourceQuestNumRequired=1' 'input.json'
			}
		}
		# A zero shared threshold and a stricter nested threshold are independent.
		# Equivalent aliases on the child count once. Only the selected faction
		# inherits the stricter override on quest 31.
		foreach ($variant in 'aqd', 'hqd') {
			[IO.File]::WriteAllText($source, ('{"quests":[{"questID":31,"sourceQuests":[31],"sqreq":0,"' +
				$variant + '":{"sourceQuestNumRequired":1},"g":[{"questID":32,"sourceQuests":[32],' +
				'"sourceQuestNumRequired":1.0,"sqreq":1}]}]}'))
			$output = (& $parser @cli) -join [Environment]::NewLine
			if ($LASTEXITCODE -eq 0 -or !$output.Contains('blocked-cycle questID:32:faction:Alliance') -or
				!$output.Contains('blocked-cycle questID:32:faction:Horde') -or
				$output.Contains('blocked-cycle questID:31:faction:Alliance') -ne ($variant -eq 'aqd') -or
				$output.Contains('blocked-cycle questID:31:faction:Horde') -ne ($variant -eq 'hqd')) {
				throw "Threshold escaped its $variant scope (exit $LASTEXITCODE) $output"
			}
			Write-Host "PASS preserved independent child and $variant thresholds"
		}

		# Use configured conversions, including a synthetic alias to catch
		# hard-coded name lists. The NPC sources 32 without defining a quest.
		# Only a successful alias import can then prove its self-dependency.
		$aliases = 'hqt', 'hqtbr', 'characterUnlockQuestID', 'vignetteID', 'testQuestID'
		$types = foreach ($alias in $aliases) {
			@{ objectType = $alias; function = "Create$alias"; shortcut = $alias; convertedKey = 'questID'; ignoredFields = @('f') }
		}
		$config = $rootConfig | ConvertFrom-Json
		$config | Add-Member -NotePropertyName ObjectTypes -NotePropertyValue $types
		[IO.File]::WriteAllText($root, ($config | ConvertTo-Json -Depth 5))
		[IO.File]::WriteAllText($quests, '_.Zones={{questID=31},{npcID=98,questID=32}}')
		foreach ($alias in $aliases) {
			$prefix = '{"quests":[{"questID":31,"g":[{"' + $alias + '":'
			[IO.File]::WriteAllText($source, $prefix + '32.0000000000000001}]}]}')
			Assert-RejectedQuestInput $debugCli "invalid-quest-id: $alias=" 'input.json'
			[IO.File]::WriteAllText($source, $prefix + '3.2e1,"sourceQuests":[32]}]}]}')
			$output = (& $parser @cli) -join [Environment]::NewLine
			if ($LASTEXITCODE -eq 0 -or !$output.Contains('blocked-cycle questID:32:faction:Alliance')) {
				throw "Lost the exact integer for $alias (exit $LASTEXITCODE) $output"
			}
			Write-Host "PASS imported an integral exponent for $alias"
		}
		[IO.File]::WriteAllText($root, $rootConfig)
		[IO.File]::WriteAllText($source, '{}')

		# Mount Mods.lua uses this zero only for an optional tracking quest.
		# A real sourceQuest=0 or questID=0 above must still fail.
		[IO.File]::WriteAllText($quests, '_.ItemDBConditional={[194839]={questID=0,type="mmID"}}')
		$output = (& $parser @cli) -join [Environment]::NewLine
		if ($LASTEXITCODE -ne 0 -or !$output.Contains('Quest prerequisites [Selected, MID]: 0 findings, 0 unresolved')) {
			throw "The empty tracking field is not a quest (exit $LASTEXITCODE) $output"
		}
		Write-Host 'PASS a mount modification without a tracking quest adds no prerequisite'

		# A genuine integer above N is a graph finding. Zero exempts a
		# self-link, and a whole Lua number is still an integer.
		foreach ($count in '0', '1.0', '2') {
			$prior = if ($count -eq '0') { 31 } else { 30 }
			[IO.File]::WriteAllText($quests, '_.Zones={{questID=30},{questID=31,sourceQuest=' + $prior + ',sqreq=' + $count + '}}')
			$output = (& $parser @cli) -join [Environment]::NewLine
			$invalid = $count -eq '2'
			if (!$output.Contains('Quest prerequisites [Selected, MID]') -or ($LASTEXITCODE -ne 0) -ne $invalid -or
				$output.Contains('invalid-threshold') -ne $invalid) {
				throw "Unexpected threshold $count (exit $LASTEXITCODE) $output"
			}
			Write-Host "PASS checked the integer threshold $count"
		}

		# An unsourced reference fails before graph analysis. An NPC tracking
		# the same ID satisfies that pass but supplies no quest definition.
		[IO.File]::WriteAllText($quests, '_.Zones={{questID=31,sourceQuests={99}}}')
		Assert-RejectedQuestInput $debugCli 'Referenced Source Quest 99 has not been Sourced'
		[IO.File]::WriteAllText($quests, '_.Zones={{questID=31,sourceQuests={99}},{npcID=98,questID=99}}')

		# Combining these cases also verifies that comment markers and quotes
		# inside strings, exponents and trailing commas survive every reader.
		[IO.File]::WriteAllText((Join-Path $work 'chosen=1.config'),
			'{"db-relative":"Selected/","SOURCED":["questID"],"SINGULAR_PLURAL_FIELDS_LONG":{"sourceQuest":"sourceQuests"},"test":["},{\"","[","// /* */",1e-3,],}  ')
		$output = (& $parser @debugCli) -join [Environment]::NewLine
		$dump = Join-Path $fixture '.contrib/Debugging/Graph/Selected/prerequisites.json'
		if ($LASTEXITCODE -ne 0 -or !$output.Contains('Quest prerequisites [Selected, MID]: 0 findings, 2 unresolved')) {
			throw "Failed the valid input control (exit $LASTEXITCODE) $output"
		}
		$graph = [IO.File]::ReadAllText($dump) | ConvertFrom-Json
		$missing = @($graph.unresolved | Where-Object { $_.reason -eq 'missing' } | ForEach-Object { $_.quest })
		if (!$graph.complete -or $missing.Count -ne 2 -or $missing -notcontains 'questID:99:faction:Alliance' -or
			$missing -notcontains 'questID:99:faction:Horde') {
			throw 'The NPC-tracked quest should be missing on both sides.'
		}
		Write-Host 'PASS the tracked ID yields a complete graph with two missing quest definitions'
		if (Test-Path -LiteralPath (Join-Path $fixture 'db')) { throw 'check-quests created an export folder.' }
	} finally { Pop-Location }
} finally {
	if (Test-Path -LiteralPath $fixture) { Remove-Item -LiteralPath $fixture -Recurse -Force }
}
