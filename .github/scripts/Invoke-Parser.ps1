[CmdletBinding()]
param(
	# Omit -Config for Retail. Other flavors supply their own overrides.
	[string] $Config
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# The workflow runs from .contrib/.tools. Every flavor starts with the Retail
# base, and ordinary Parser checks use the checked-in settings unchanged.
$parserArgs = @('auto', 'baseconfig=../.db/standard/.config/retail/retail.config')
if ($env:RELEASE_BUILD -eq 'true') {
	$simplifyConfig = '../.db/standard/.config/options/simplify.config'
	if ($Config) {
		# Parser keeps only the last config= argument. Appending simplify.config
		# would discard the flavor settings, so merge the two configs here.
		$flavor = Get-Content -LiteralPath $Config -Raw | ConvertFrom-Json -AsHashtable
		$options = Get-Content -LiteralPath $simplifyConfig -Raw | ConvertFrom-Json
		# NOSIMPLIFY overrides SimplifyStructures. Remove just that tag.
		# @() preserves the JSON array even if only one tag remains.
		$flavor.PreProcessorTags = @($flavor.PreProcessorTags -ne 'NOSIMPLIFY')
		$flavor.SimplifyStructures = $options.SimplifyStructures

		# Each parallel step writes its own file and leaves the source config intact.
		$Config = Join-Path $env:RUNNER_TEMP (Split-Path -Leaf $Config)
		$flavor | ConvertTo-Json -Depth 100 | Set-Content -LiteralPath $Config -Encoding utf8NoBOM
	} else {
		# Retail has no separate flavor override, so it can use simplify.config directly.
		$Config = $simplifyConfig
	}
}

if ($Config) {
	$parserArgs += "config=$Config"
}
& .\Parser.exe @parserArgs
# Propagate Parser failures so the workflow can block the artifact upload.
exit $LASTEXITCODE
