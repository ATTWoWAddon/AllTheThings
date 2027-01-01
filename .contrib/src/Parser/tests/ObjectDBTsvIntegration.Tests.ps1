#Requires -Version 5.1
<#
.SYNOPSIS
Checks ObjectDB TSV selection, merge, export, diagnostics and process exit codes.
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

# Exercise Main in a fresh process and output directory for every combination.
# The C# export tests alone cannot detect a failure hidden by the exit code.
function Test-ObjectDBBuilds([string] $Parser, [string] $Root, [string] $TsvFile) {
	$tools = [IO.Directory]::CreateDirectory((Join-Path $Root '.contrib/.tools')).FullName
	$raw = [IO.Directory]::CreateDirectory((Join-Path $Root '.contrib/.raw/ObjectDB')).FullName
	$base = [IO.Directory]::CreateDirectory((Join-Path $Root '.contrib/.db/shared/.config')).FullName
	$shared = [IO.Directory]::CreateDirectory((Join-Path $Root '.contrib/.db/fixture')).FullName
	$data = [IO.Directory]::CreateDirectory((Join-Path $Root '.contrib/.db/standard')).FullName

	# Load the production proxy before the synthetic shared records. A plain
	# table would bypass key conversion and conflict handling in .main.lua.
	Copy-Item -LiteralPath $TsvFile -Destination $raw
	Copy-Item -LiteralPath (Join-Path $PSScriptRoot '../../../.db/shared/.main.lua') -Destination $shared
	Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'ObjectDBTsvIntegration.Fixture.lua') -Destination $shared
	[IO.File]::WriteAllText((Join-Path $base 'root.config'), '{"shared-data":"../.db/fixture","root-data":"../.db/standard","SINGULAR_PLURAL_FIELDS_LONG":{},"IgnoreWowheadRetrieval":true}')
	$log = Join-Path $Root 'parser.log'

	# One file, a callback and GlobalDBs can all contribute to the same ID.
	# Split the label and flag, clear an opt-out, and replace plain English
	# with a punctuated step. The original 101-103 remain independent controls.
	$split = @'
AllTheThings.Zones = { { objectID = 161 }, { objectID = 162 }, { objectID = 163 } }
AllTheThings.ObjectDB = {
	[161] = { text = "Small Gate" },
	[162] = { text = "Gate", ignoretsv = true },
	[163] = { text = "Gate" },
}
POST_PROCESSING_FUNCTIONS[1] = function()
	AllTheThings.ObjectDB = {
		[161] = { text = { cn = "Small CN" } },
		[162] = { ignoretsv = false },
		[163] = { text = "Step 3:Gate." },
	}
end
GlobalDBs.ObjectDB[161] = { ignorewowhead = true }
'@

	# The file and callback each submit a single ID that looks like an array
	# to the generic converter. Check models and names so a TSV fallback cannot
	# hide a lost record. GlobalDBs supplies independent locale controls.
	$singletons = @'
AllTheThings.Zones = { { objectID = 1 }, { objectID = 2147483652 },
	{ objectID = 161 }, { objectID = 162 }, { objectID = 163 } }
AllTheThings.ObjectDB = { [1] = { text = "One", model = 4321, ignoretsv = true } }
POST_PROCESSING_FUNCTIONS[1] = function()
	AllTheThings.ObjectDB = { [2147483652] = { text = "Large", model = 5432 } }
end
GlobalDBs.ObjectDB[161] = { text = {} }
GlobalDBs.ObjectDB[162] = { text = { tw = WOWAPI_GetSpellName(123) } }
GlobalDBs.ObjectDB[163] = { text = { tw = "" } }
'@

	# Reading missing text must leave room for a guarded fallback or a string.
	# The first locale map stays shared with its author through post-processing.
	$proxyReads = @'
AllTheThings.Zones = { { objectID = 161 }, { objectID = 162 }, { objectID = 163 } }
ObjectDB[161] = { model = 4321, ignoretsv = true }
local record = ObjectDB[161]
if not record.text then record.text = { en = "Fallback", tw = "Local TW" } end
ObjectDB[162] = { icon = 777 }
local observed = ObjectDB[162].text
ObjectDB[162] = { text = "After read" }
local labels = { en = "Shared" }
ObjectDB[163] = { text = labels }
POST_PROCESSING_FUNCTIONS[1] = function() labels.tw = "Late TW" end
'@

	# Interleave English shorthand and locale maps in both orders. Existing
	# English wins, and a named field can coexist with numeric metadata.
	$proxyForms = @'
AllTheThings.Zones = { { objectID = 161 }, { objectID = 162 } }
ObjectDB[161] = { text = "Seed", model = 4321 }
ObjectDB[161] = { text = { en = "Ignored", tw = "Added" }, icon = 777 }
ObjectDB[162] = { text = { tw = "Kept" } }
ObjectDB[162] = { [105] = { text = "Metadata" }, text = "Added English" }
'@

	# Both 161 and 165 have a TSV child translation. Only 165 supplies its
	# own Lua child. The longer word on 162 must still accept TSV translations.
	$colorLabels = @'
AllTheThings.Zones = { { objectID = 161 }, { objectID = 162 }, { objectID = 165 } }
ObjectDB[161] = { text = { en = "|Cff1EFF00Gate", cn = "Colored CN" } }
ObjectDB[162] = { text = "|Cff1EFF00Gateway|R" }
ObjectDB[165] = { text = { en = "Ga|Cff1EFF00te|R", tw = "Explicit TW" } }
'@

	# Combine English shorthand and a locale map in both orders using the
	# production proxy. The third object gets English only from the TSV.
	$colorNames = @'
AllTheThings.Zones = { { objectID = 168 }, { objectID = 169 }, { objectID = 170 } }
ObjectDB[168] = { text = "Anvil" }
ObjectDB[168] = { text = { tw = 'Anvil "A"', color = "~_.DefaultColors.ATT" } }
ObjectDB[169] = { text = { tw = WOWAPI_GetSpellName(9), color = "ff112233" } }
ObjectDB[169] = { text = "Anvil" }
ObjectDB[170] = { text = { tw = WOWAPI_GetSpellName(9), color = "~_.DefaultColors.ATT" } }
'@

	# Keep the export-time typo and the recoverable diagnostic separate from
	# the merge failures. Only the diagnostic can succeed with IGNORE_ERRORS.
	$cases = @(
		@{ Name = 'singletons'; Lua = $singletons; Expected = '' }
		# Empty batches and empty text maps are valid. A record still needs named
		# fields, and a string key must not silently collide with its numeric ID.
		@{ Name = 'empty'; Lua = 'AllTheThings.ObjectDB = {}'; Expected = '' }
		@{ Name = 'non-table'; Lua = 'AllTheThings.ObjectDB = false'; Expected = 'ObjectDB must be a table keyed by integer IDs' }
		@{ Name = 'empty-record'; Lua = 'GlobalDBs.ObjectDB[101] = {}'; Expected = 'ObjectDB[101] must be a table with named fields' }
		@{ Name = 'array-record'; Lua = 'GlobalDBs.ObjectDB[101] = { 123 }'; Expected = 'ObjectDB[101] must be a table with named fields' }
		@{ Name = 'mixed-record'; Lua = 'GlobalDBs.ObjectDB[101][105] = { text = "Nested" }'; Expected = '' }
		@{ Name = 'string-id'; Lua = 'GlobalDBs.ObjectDB["101"] = { text = "Other" }'; Expected = 'ObjectDB["101"] must have an integer ID' }
		@{ Name = 'array-text'; Lua = 'GlobalDBs.ObjectDB[101].text = { "Name" }'; Expected = 'ObjectDB[101].text must use string locale keys' }
		# Contiguous IDs and the presence of another locale must not change validation.
		@{
			Name = 'dense'
			Lua = 'AllTheThings.ObjectDB = { [1] = { text = "One" }, [2] = { text = { tw = 123 } } }'
			Expected = 'ObjectDB[2].text.tw must be a string'
		}
		@{ Name = 'mixed-function'; Lua = 'GlobalDBs.ObjectDB[102].text.tw = WOWAPI_GetSpellName'; Expected = 'ObjectDB[102].text.tw must be a string' }
		# The proxy must reject the original key even on a lazy read. In
		# particular, neither spelling of "102" may replace the numeric record.
		@{ Name = 'proxy-key'; Lua = 'ObjectDB["102"] = { text = { de = "Neu" } }'; Expected = 'ObjectDB["102"] must have an integer ID' }
		@{ Name = 'proxy-read'; Lua = 'local entry = ObjectDB["0102"]'; Expected = 'ObjectDB["0102"] must have an integer ID' }
		@{ Name = 'proxy-nested'; Lua = 'ObjectDB["102"].text.de = "Neu"'; Expected = 'ObjectDB["102"] must have an integer ID' }
		@{ Name = 'proxy-post-key'; Lua = 'POST_PROCESSING_FUNCTIONS[1] = function() ObjectDB["bad"] = {} end'; Expected = 'ObjectDB["bad"] must have an integer ID' }
		@{ Name = 'proxy-boolean'; Lua = 'ObjectDB[true] = {}'; Expected = 'ObjectDB[true] must have an integer ID' }
		@{ Name = 'proxy-reserved'; Lua = 'ObjectDB["__Options"] = {}'; Expected = 'ObjectDB["__Options"] must have an integer ID' }
		# An invalid replacement must fail before a sibling locale can be
		# added, even when merging would have kept the old valid name.
		@{ Name = 'proxy-number'; Lua = 'ObjectDB[102] = { text = { tw = 123, de = "Neu" } }'; Expected = 'ObjectDB[102].text.tw must be a string' }
		@{ Name = 'proxy-helper'; Lua = 'ObjectDB[102] = { text = { en = WOWAPI_GetSpellName, de = "Neu" } }'; Expected = 'ObjectDB[102].text.en must be a string' }
		@{ Name = 'proxy-post-name'; Lua = 'POST_PROCESSING_FUNCTIONS[1] = function() ObjectDB[102] = { text = { tw = false } } end'; Expected = 'ObjectDB[102].text.tw must be a string' }
		@{ Name = 'proxy-scalar'; Lua = 'ObjectDB[101] = { text = 123 }'; Expected = 'ObjectDB[101].text must be a string or a locale table' }
		@{ Name = 'proxy-repaired'; Lua = 'ObjectDB[102] = { text = { de = 123 } }; ObjectDB[102].text.de = "Valid"'; Expected = 'ObjectDB[102].text.de must be a string' }
		@{ Name = 'proxy-merge'; Lua = 'ObjectDB[102] = { text = { tw = "Replacement", de = "Neu" } }'; Expected = '' }
		@{ Name = 'proxy-reads'; Lua = $proxyReads; Expected = '' }
		@{ Name = 'proxy-forms'; Lua = $proxyForms; Expected = '' }
		# Reading text cannot supply a named field. Each assignment needs one
		# of its own, even if another write to the same ID is valid.
		@{ Name = 'proxy-observed'; Lua = 'local observed = ObjectDB[30].text'; Expected = 'ObjectDB[30] must be a table with named fields' }
		@{ Name = 'proxy-empty'; Lua = 'ObjectDB[102] = {}'; Expected = 'ObjectDB[102] must be a table with named fields' }
		@{ Name = 'proxy-array'; Lua = 'ObjectDB[102] = { { text = { tw = "Lost" } } }'; Expected = 'ObjectDB[102] must be a table with named fields' }
		@{ Name = 'proxy-array-first'; Lua = 'ObjectDB[30] = { 2 }; ObjectDB[30] = { model = 123 }'; Expected = 'ObjectDB[30] must be a table with named fields' }
		# One key rounds to its neighbor in Lua 5.1. The other rounds
		# beyond Int64.MaxValue. Neither may reach the exported files.
		@{ Name = 'rounded'; Lua = 'AllTheThings.Zones = { { objectID = 9007199254740992 }, { objectID = 9007199254740993 } }'; Expected = 'ObjectDB[9007199254740993] cannot be represented exactly in Lua 5.1' }
		@{ Name = 'int64-max'; Lua = 'AllTheThings.Zones = { { objectID = 9223372036854775807 } }'; Expected = 'ObjectDB[9223372036854775807] cannot be represented exactly in Lua 5.1' }
		@{ Name = 'split'; Lua = $split; Expected = '' }
		@{ Name = 'color-labels'; Lua = $colorLabels; Expected = '' }
		@{ Name = 'color-names'; Lua = $colorNames; Expected = '' }
		# The final GlobalDBs merge has no recovery path, even for an Exports
		# error that a file or callback could ignore.
		@{ Name = 'global-exports'; Lua = 'GlobalDBs.Exports = {}'; Expected = 'Exports not in the correct format' }
		@{ Name = 'key'; Lua = 'GlobalDBs.ObjectDB[102].text.zhTW = "Typo"'; Expected = 'ObjectDB[102].text.zhTW is not a supported locale' }
		@{ Name = 'logged'; Lua = 'print("ERROR: fixture diagnostic")'; Expected = 'fixture diagnostic'; Recoverable = $true }
	)

	# An empty Exports table becomes a list and triggers a recoverable error.
	# Whichever field Lua visits first, a direct ObjectDB must take effect or
	# report its own fatal diagnostic. The shared fixture already references 101.
	$badExports = 'Exports not in the correct format'
	foreach ($route in 'perfile', 'post') {
		foreach ($batch in @(
			@{ Name = 'exports-only'; Lua = ''; Expected = $badExports }
			@{ Name = 'exports-valid'; Lua = 'AllTheThings.ObjectDB = { [101] = { text = { tw = "Correction" }, icon = 2222 } }'; Expected = $badExports }
			@{ Name = 'exports-name'; Lua = 'AllTheThings.ObjectDB = { [101] = { text = { tw = 123 } } }'; Expected = 'ObjectDB[101].text.tw must be a string' }
			@{ Name = 'exports-key'; Lua = 'AllTheThings.ObjectDB = { ["101"] = { text = "Wrong" } }'; Expected = 'ObjectDB["101"] must have an integer ID' }
		)) {
			$lua = "AllTheThings.Exports = {}`n" + $batch.Lua
			if ($route -eq 'post') { $lua = "POST_PROCESSING_FUNCTIONS[1] = function()`n$lua`nend" }
			$cases += @{
				Name = "$route-$($batch.Name)"
				Lua = $lua
				Expected = $batch.Expected
				Recoverable = $batch.Expected -eq $badExports
			}
		}
	}

	# Give exactly one merge path the fixture's records. A second merge from
	# GlobalDBs could hide a skipped direct submission or report its error later.
	$takeBatch = 'local objects = GlobalDBs.ObjectDB; GlobalDBs.ObjectDB = nil'
	$routes = [ordered]@{
		global = 'GlobalDBs.ObjectDB = objects'
		perfile = 'AllTheThings.ObjectDB = objects'
		post = 'POST_PROCESSING_FUNCTIONS[1] = function() AllTheThings.ObjectDB = objects end'
	}
	foreach ($route in $routes.GetEnumerator()) {
		# Exercise the raw Lua keys before any array or decimal conversion.
		# Even an unreferenced bad key or a lone function must stop every route.
		foreach ($invalid in @(
			@{ Name = 'one'; Data = '{ [1] = { text = { tw = 123 } } }'; Error = 'ObjectDB[1].text.tw must be a string' }
			@{ Name = 'large'; Data = '{ [2147483652] = { text = { tw = 123 } } }'; Error = 'ObjectDB[2147483652].text.tw must be a string' }
			@{ Name = 'fraction'; Data = '{ [101] = { text = "Keep" }, [33.5] = { text = "Bad" } }'; Error = 'ObjectDB[33.5] must have an integer ID' }
			@{ Name = 'function'; Data = '{ [102] = { text = { tw = WOWAPI_GetSpellName } } }'; Error = 'ObjectDB[102].text.tw must be a string' }
		)) {
			$cases += @{
				Name = "$($route.Key)-$($invalid.Name)"
				Lua = ($takeBatch, "objects = $($invalid.Data)", $route.Value) -join [char]10
				Expected = $invalid.Error
			}
		}

		# Zero leaves the batch intact. Rotate the invalid field across all
		# three IDs because Lua does not guarantee table traversal order.
		foreach ($badID in 0, 101, 102, 103) {
			$change = ''
			$expected = ''
			if ($badID) {
				# Supply English even without TSV so only the translation is invalid.
				$change = "objects[$badID].text = { en = 'Lua-$badID', tw = 123 }"
				$expected = "ObjectDB[$badID].text.tw must be a string"
			}
			$cases += @{
				Name = "$($route.Key)-$badID"
				Lua = ($takeBatch, $change, $route.Value) -join [char]10
				Expected = $expected
			}
		}
	}
	foreach ($enabled in $false, $true) {
		foreach ($ignore in $false, $true) {
			$tags = @('RETAIL')
			if ($ignore) { $tags += 'IGNORE_ERRORS' }
			foreach ($case in $cases) {
				$name = "$($case.Name)-tsv-$enabled-ignore-$ignore"
				$settings = @{
					'root-addon' = "../../$name"
					'db-relative' = 'Standard/'
					DataPhase = 'MID'
					DataPatch = @(12, 0, 0, 1)
					PreProcessorTags = $tags
					UseObjectDBTsv = $enabled
				}
				[IO.File]::WriteAllText((Join-Path $tools 'target.config'), (ConvertTo-Json $settings -Compress))
				[IO.File]::WriteAllText((Join-Path $data 'change.lua'), $case.Lua)
				$code = Invoke-FixtureProcess $Parser @('auto', 'config=target.config') $tools $log
				$message = [IO.File]::ReadAllText($log)
				$output = Join-Path $Root "$name/db"
				if ($case.Expected -and !$message.Contains($case.Expected)) { throw "$name missing diagnostic. $message" }

				if ($case.Expected -and !($case['Recoverable'] -and $ignore)) {
					# A failed build may create an empty output directory during startup.
					if ($code -eq 0 -or ((Test-Path -LiteralPath $output) -and
						(Get-ChildItem -LiteralPath $output -File -Recurse))) {
						throw "$name should fail without exporting files (exit $code). $message"
					}
					continue
				}

				if ($code -ne 0) { throw "$name failed (exit $code). $message" }
				$names = [IO.File]::ReadAllText((Join-Path $output 'Standard/NameDB.lua'))
				$de = [IO.File]::ReadAllText((Join-Path $output 'Standard/Locales/deDE.lua'))
				$tw = [IO.File]::ReadAllText((Join-Path $output 'Standard/Locales/zhTW.lua'))
				if (!$names.Contains('[101] = "First Lua"') -or !$names.Contains('[102] = "Middle Lua"') -or
					!$names.Contains('[103] = "Last Lua"') -or !$tw.Contains('[102] = "Middle"') -or
					$de.Contains('[101] = "Tor"') -ne $enabled) {
					throw "$name did not preserve all Lua names and the expected TSV translation."
				}
				if ($case.Name -like '*-exports-valid') {
					# A skipped batch would leave the shared English intact but
					# lose both the direct translation and the icon.
					if (!$tw.Contains('[101] = "Correction"') -or !$names.Contains('[101] = 2222,')) {
						throw "$name lost a direct ObjectDB override after an Exports error."
					}
				}
				if ($case.Name -eq 'color-names') {
					# Quoted text must load, API calls must remain expressions and
					# identical TSV text must stay literal with either color format.
					if (!$tw.Contains('[168] = "|c".._.DefaultColors.ATT.."Anvil \"A\"".."|r"') -or
						!$tw.Contains('[169] = "|cff112233"..(_.WOWAPI.GetSpellName(9)).."|r"') -or
						$tw.Contains('[170] = "|c".._.DefaultColors.ATT..(_.WOWAPI.GetSpellName(9)).."|r"') -ne $enabled -or
						$de.Contains('[169] = "|cff112233".."_.WOWAPI.GetSpellName(9)".."|r"') -ne $enabled -or
						$de.Contains('[170] = "|c".._.DefaultColors.ATT.."~_.WOWAPI.GetSpellName(9)".."|r"') -ne $enabled) {
						throw "$name lost an ObjectDB name or changed the meaning of a colored translation."
					}
				}
				if ($case.Name -eq 'color-labels') {
					# The missing child inherits zhCN. Preserve the Lua spelling
					# and explicit child, and keep the unrelated German fallback.
					$cn = [IO.File]::ReadAllText((Join-Path $output 'Standard/Locales/zhCN.lua'))
					if (!$names.Contains('[161] = "|Cff1EFF00Gate"') -or !$cn.Contains('[161] = "Colored CN"') -or
						$tw.Contains('[161]') -or $de.Contains('[161]') -or $de.Contains('[165]') -or
						!$names.Contains('[165] = "Ga|Cff1EFF00te|R"') -or !$tw.Contains('[165] = "Explicit TW"') -or
						$de.Contains('[162] = "Tor"') -ne $enabled) {
						throw "$name changed color markup, inheritance or the word boundary."
					}
				}
				if ($case.Name -eq 'proxy-merge') {
					# The first write supplies the model, name and opt-out. Only
					# the missing German name may be added by the second write.
					if (!$names.Contains('[102] = 4321,') -or !$de.Contains('[102] = "Neu"') -or
						[IO.File]::ReadAllText((Join-Path $output 'Standard/Locales/zhCN.lua')).Contains('[102]')) {
						throw "$name lost a model, a missing locale or ignoretsv."
					}
				}
				if ($case.Name -eq 'proxy-reads') {
					# TSV must neither hide lost Lua names nor fill an opted-out record.
					if (!$names.Contains('[161] = "Fallback"') -or !$names.Contains('[161] = 4321,') -or
						!$tw.Contains('[161] = "Local TW"') -or $de.Contains('[161]') -or
						!$names.Contains('[162] = "After read"') -or !$names.Contains('[162] = 777,') -or
						$de.Contains('[162] = "Tor"') -ne $enabled -or !$names.Contains('[163] = "Shared"') -or
						!$tw.Contains('[163] = "Late TW"') -or $message.Contains('ERROR:')) {
						throw "$name lost a fallback, a scalar name or a late locale."
					}
				}
				if ($case.Name -eq 'proxy-forms') {
					# A recoverable type diagnostic could otherwise hide a partial merge.
					if (!$names.Contains('[161] = "Seed"') -or !$tw.Contains('[161] = "Added"') -or
						!$names.Contains('[161] = 4321,') -or !$names.Contains('[161] = 777,') -or
						!$names.Contains('[162] = "Added English"') -or !$tw.Contains('[162] = "Kept"') -or
						$message.Contains('ERROR:')) {
						throw "$name failed to combine English shorthand with a locale map."
					}
				}
				if ($case.Name -eq 'singletons') {
					# ID 1 opts out. The large ID still gets its TSV translation.
					# Only TSV supplies English for the empty map, API and blank.
					if (!$names.Contains('[1] = "One"') -or !$names.Contains('[1] = 4321,') -or
						!$names.Contains('[2147483652] = "Large"') -or !$names.Contains('[2147483652] = 5432,') -or
						$de.Contains('[1] = "Eins"') -or $de.Contains('[2147483652] = "Gross"') -ne $enabled -or
						$names.Contains('[161] = "Gate"') -ne $enabled -or $tw.Contains('[161]') -ne $enabled -or
						$tw.Contains('[162] = _.WOWAPI.GetSpellName(123),') -ne $enabled -or
						$tw.Contains('[163] = ""') -ne $enabled) {
						throw "$name lost an ID, model, opt-out or locale value."
					}
				}
				if ($case.Name -eq 'split') {
					# Only 162 can take German from TSV. Traditional Chinese on 161
					# must still inherit the parent supplied by the callback.
					$cn = [IO.File]::ReadAllText((Join-Path $output 'Standard/Locales/zhCN.lua'))
					if (!$names.Contains('[161] = "Small Gate"') -or !$names.Contains('[162] = "Gate"') -or
						!$names.Contains('[163] = "Step 3:Gate."') -or !$cn.Contains('[161] = "Small CN"') -or
						$tw.Contains('[161]') -or $de.Contains('[161]') -or $de.Contains('[163]') -or
						$de.Contains('[162] = "Tor"') -ne $enabled) {
						throw "$name lost an inherited label or failed to restore a translation."
					}
				}
			}
		}
	}
	Write-Host 'ObjectDB global, per-file and post-processing merges and export exit codes passed with TSV and IGNORE_ERRORS on and off.'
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

	$inputFile = Join-Path $fixture 'data/.contrib/.raw/ObjectDB/Retail - ObjectDB.tsv'
	Test-ObjectDBBuilds $parserCopy (Join-Path $fixture 'cli') $inputFile

	# Run the real entry point with a corrupt last row. IGNORE_ERRORS must not
	# turn a missing required input into a successful or partially written build.
	$tools = [IO.Directory]::CreateDirectory((Join-Path $fixture 'bad/.contrib/.tools')).FullName
	$raw = [IO.Directory]::CreateDirectory((Join-Path $fixture 'bad/.contrib/.raw/ObjectDB')).FullName
	$base = [IO.Directory]::CreateDirectory((Join-Path $fixture 'bad/.contrib/.db/shared/.config')).FullName
	[IO.File]::WriteAllText((Join-Path $base 'root.config'), '{"SINGULAR_PLURAL_FIELDS_LONG":{},"IgnoreWowheadRetrieval":true}')
	[IO.File]::WriteAllText((Join-Path $tools 'target.config'), '{"UseObjectDBTsv":true,"db-relative":"Standard/","PreProcessorTags":["RETAIL","IGNORE_ERRORS"],"DataPhase":"MID","DataPatch":[12,0,0,1]}')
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
