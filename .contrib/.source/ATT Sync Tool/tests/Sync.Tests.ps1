<#
.SYNOPSIS
Tests how the ATT Sync Tool reads, combines, writes and restores ATT's saved data.

.DESCRIPTION
Creates a World of Warcraft folder with made-up accounts in a temporary folder and never touches a real
installation. Throws on the first failed check. Run it with Windows PowerShell 5.1 after building the tool:

    dotnet build ".contrib/.source/ATT Sync Tool/ATT Sync Tool.csproj" -c Debug -p:Platform=x64
    powershell -NoProfile -ExecutionPolicy Bypass -File ".contrib/.source/ATT Sync Tool/tests/Sync.Tests.ps1"

.PARAMETER ToolPath
The built executable. Defaults to the Debug output.
#>
param([string]$ToolPath = (Join-Path $PSScriptRoot '..\bin\x64\Debug\ATT Sync Tool.exe'))
$ErrorActionPreference = 'Stop'
# Load a copy, so the build output isn't locked.
[void][Reflection.Assembly]::Load([IO.File]::ReadAllBytes((Resolve-Path -LiteralPath $ToolPath)))

$root = Join-Path ([IO.Path]::GetTempPath()) ('att-sync-' + [guid]::NewGuid())
$utf8 = New-Object Text.UTF8Encoding $false

# Fail with a message unless the condition is true.
function Assert-True($Condition, [string]$Message) {
	if (-not $Condition) { throw "FAILED: $Message" }
	Write-Host "ok: $Message"
}

# Fail unless the action throws an error that matches the pattern.
function Assert-Throws([scriptblock]$Action, [string]$Pattern, [string]$Message) {
	$text = ''
	try { & $Action | Out-Null } catch { $text = $_.Exception.ToString() }
	Assert-True ($text -match $Pattern) $Message
}

# Write one account's saved file the way the game does and return its path.
function New-Account([string]$Flavor, [string]$Name, [string]$Characters, [string]$Rest = '') {
	$folder = Join-Path $root "$Flavor\WTF\Account\$Name\SavedVariables"
	[void](New-Item -ItemType Directory -Force $folder)
	$path = Join-Path $folder 'AllTheThings.lua'
	$text = "`nATTCharacterData = {`n$Characters}`n$Rest"
	[IO.File]::WriteAllText($path, ($text -replace "`r?`n", "`r`n"), $utf8)
	return $path
}

# Build one character. Extra is Lua text for more fields.
function New-Character([string]$Id, [string]$Name, [long]$LastPlayed, [string]$Extra = '') {
	return "[`"Player-$Id`"] = {`n[`"guid`"] = `"Player-$Id`",`n[`"name`"] = `"$Name`",`n[`"lastPlayed`"] = $LastPlayed,`n$Extra},`n"
}

# Read the test accounts of one game version, optionally by name.
function Get-Accounts([string]$Flavor, [string[]]$Names) {
	$accounts = [ATT.SyncEngine]::FindAccounts([string[]]@($root)) | Where-Object { $_.Flavor -eq $Flavor -and (-not $Names -or $Names -contains $_.Name) }
	return , [ATT.AccountFile[]]@($accounts)
}

# Look up a character of an account.
function Get-Character($Account, [string]$Id) {
	return $Account.Characters | Where-Object { $_.Key -eq "`"Player-$Id`"" }
}

# Plan and write a combination.
function Invoke-Combine($Accounts) {
	return [ATT.SyncEngine]::Apply([ATT.SyncEngine]::Plan($Accounts, $null))
}

try {
	# Two accounts that know different characters, plus a shared one with an older copy on A.
	$rest = "ATTAccountWideData = {`n[`"Sources`"] = {`n[5] = 1,`n},`n}`nAllTheThingsSettings = {`n[`"x`"] = `"a\`"b\\ } -- c`",`nnil,`n-1.5e+3, -- [2]`n}`nEmpty = nil`n"
	$pathA = New-Account '_retail_' 'A' ((New-Character '1-A' 'Ann' 100 "[`"Quests`"] = {`nnil,`n1,`n[77] = 1,`n},`n[`"gameAccountID`"] = 9,`n[`"Identifier`"] = `"Ann-X`",`n") +
		(New-Character '1-C' 'Cay' 50 "[`"CustomCollects`"] = {`n[`"mine`"] = true,`n},`n[`"OnlyOld`"] = 3,`n[`"Quests`"] = {`n[1] = 1,`n},`n[`"Identifier`"] = `"Old-X`",`n") +
		(New-Character '1-D' 'Dot' 60 "[`"ignored`"] = true,`n") +
		"[`"Warband-1`"] = {`n[`"isWarbandCache`"] = true,`n[`"lastPlayed`"] = 500,`n},`n") $rest
	$pathB = New-Account '_retail_' 'B' ((New-Character '1-B' ('Bj' + [char]0xF6 + 'rn') 200) +
		(New-Character '1-C' 'Cay' 300 "[`"CustomCollects`"] = {`n[`"theirs`"] = true,`n},`n[`"Quests`"] = {`n[1] = 1,`n[2] = 1,`n},`n[`"Identifier`"] = `"New-X`",`n") +
		(New-Character '1-E' 'Placeholder' 0)) "Other = 1`n"
	$originalA = [IO.File]::ReadAllText($pathA)
	$originalB = [IO.File]::ReadAllText($pathB)

	$accounts = Get-Accounts '_retail_'
	$plan = [ATT.SyncEngine]::Plan($accounts, $null)
	Assert-True ($plan.Count -eq 3) 'the plan has Ann for B, and Bjorn and Cay for A'
	$backups = [ATT.SyncEngine]::Apply($plan)
	Assert-True ($backups.Count -eq 1) 'one backup is made'

	$a, $b = (Get-Accounts '_retail_')
	$cay = (Get-Character $a '1-C').Data
	Assert-True ($cay.Get('Quests').Fields.Count -eq 2 -and $cay.GetNumber('lastPlayed') -eq 300) 'the newest copy of a character wins'
	Assert-True ($cay.Get('CustomCollects').Raw -match 'mine' -and $cay.Get('CustomCollects').Raw -notmatch 'theirs') 'account-specific fields stay'
	Assert-True ($cay.GetNumber('OnlyOld') -eq 3) 'a field only the older copy has is kept'
	Assert-True ($null -eq $cay.Get('Identifier')) 'the derived name is left for ATT to rebuild'
	$ann = (Get-Character $b '1-A').Data
	Assert-True ($ann.Get('Quests').Raw -eq (Get-Character $a '1-A').Data.Get('Quests').Raw) 'lists with nil entries are copied exactly'
	Assert-True ($null -eq $ann.Get('gameAccountID')) 'account-specific fields are not copied to another account'
	Assert-True ((Get-Character $a '1-B').Name -ceq ('Bj' + [char]0xF6 + 'rn')) 'names with accents survive'
	Assert-True ($null -eq (Get-Character $b '1-D')) 'ignored characters stay on their account'
	Assert-True (-not ($b.Characters | Where-Object { $_.Key -match 'Warband' })) 'the Warband Cache stays on its account'
	Assert-True ($null -eq (Get-Character $a '1-E')) 'unfinished placeholders are not copied'
	Assert-True ([IO.File]::ReadAllText($pathA).EndsWith(($rest -replace "`n", "`r`n"))) 'everything else in the file is unchanged'
	Assert-True ([ATT.SyncEngine]::Plan((Get-Accounts '_retail_'), $null).Count -eq 0) 'combining twice changes nothing'

	# Undo.
	$latest = [ATT.SyncEngine]::LatestBackup((Get-Accounts '_retail_'))
	Assert-True ([ATT.SyncEngine]::Restore((Get-Accounts '_retail_'), $latest).Count -eq 2) 'both accounts are restored'
	Assert-True ([IO.File]::ReadAllText($pathA) -ceq $originalA -and [IO.File]::ReadAllText($pathB) -ceq $originalB) 'undo brings back the exact files'
	Assert-True ($null -eq [ATT.SyncEngine]::LatestBackup((Get-Accounts '_retail_'))) 'a restored backup is not offered again'

	# A file that changes after the plan is refused, and nothing is written.
	$plan = [ATT.SyncEngine]::Plan((Get-Accounts '_retail_'), $null)
	[IO.File]::AppendAllText($pathB, "New = 1`r`n")
	Assert-Throws { [ATT.SyncEngine]::Apply($plan) } 'changed in the meantime' 'a changed file is refused'
	Assert-True ([IO.File]::ReadAllText($pathA) -ceq $originalA) 'a refused combination writes nothing'

	# A write that fails halfway puts back what was already written.
	$plan = [ATT.SyncEngine]::Plan((Get-Accounts '_retail_'), $null)
	$last = $plan[$plan.Count - 1].Target.FilePath
	$before = @{ $pathA = [IO.File]::ReadAllText($pathA); $pathB = [IO.File]::ReadAllText($pathB) }
	$lock = [IO.File]::Open($last, 'Open', 'Read', 'Read')
	try { Assert-Throws { [ATT.SyncEngine]::Apply($plan) } 'Exception' 'a locked file is reported' } finally { $lock.Dispose() }
	Assert-True ([IO.File]::ReadAllText($pathA) -ceq $before[$pathA] -and [IO.File]::ReadAllText($pathB) -ceq $before[$pathB]) 'a failed write leaves every account as it was'
	Assert-True (-not (Get-ChildItem $root -Recurse -Filter '*.attsync')) 'no temporary files are left'

	# Game versions never mix.
	[void](New-Account '_forever_' 'A' ((New-Character '9-H' 'Hardy' 100 "[`"ruleset`"] = `"Hardcore`",`n") + (New-Character '9-N' 'Norma' 100 "[`"ruleset`"] = `"PvE`",`n")))
	[void](New-Account '_forever_' 'B' (New-Character '9-H' 'Hardy' 50))
	$mixed = [ATT.AccountFile[]]@((Get-Accounts '_retail_' 'A')[0], (Get-Accounts '_forever_' 'B')[0])
	Assert-Throws { [ATT.SyncEngine]::Plan($mixed, $null) } 'different game versions' 'accounts of different game versions are refused'
	$forever = Get-Accounts '_forever_'
	$copies = [ATT.CharacterRecord[]]@($forever | ForEach-Object { Get-Character $_ '9-H' })
	Assert-True ([ATT.SyncEngine]::IsHardcore($copies)) 'one copy with the Hardcore ruleset is enough to recognize it'
	$plan = [ATT.SyncEngine]::Plan($forever, [Func[string, bool]] { param($key) $key -ne '"Player-9-H"' })
	Assert-True ($plan.Count -eq 1 -and $plan[0].Source.Name -eq 'Norma') 'an excluded character is not copied'

	# Damaged and unusual files are listed with a problem and left alone.
	$broken = New-Account '_classic_' 'Broken' "[`"Player-1`"] = {`n"
	Assert-True ((Get-Accounts '_classic_')[0].Problem -match 'damaged or incomplete') 'a truncated file is reported'
	[IO.File]::WriteAllText($broken, 'ATTCharacterData = os.exit()')
	Assert-True ($null -ne (Get-Accounts '_classic_')[0].Problem) 'code in the file is refused'
	[IO.File]::WriteAllText($broken, 'ATTAccountWideData = {}')
	Assert-True ((Get-Accounts '_classic_')[0].Problem -match 'No ATT characters') 'an account without ATT characters is reported'

	Assert-True ([ATT.SyncEngine]::NormalizeRoot((Join-Path $root '_retail_\WTF')) -eq $root) 'picking a folder inside a game version works'
	Write-Host 'All sync tool tests passed.'
}
finally {
	if (Test-Path -LiteralPath $root) { Remove-Item -LiteralPath $root -Recurse -Force }
}
