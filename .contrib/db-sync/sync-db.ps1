#Requires -Version 5.1
# Install a verified DB for the current Git worktree. Keep the stamp compatible
# with the Bash client and older installations, including history-only checkouts.
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false
$windowsHost = $env:OS -eq 'Windows_NT'
$utf8 = [Text.UTF8Encoding]::new($false, $true)
$repositoryPattern = '^[\w.-]+/[\w.-]+$'
$weeklyPattern = '^db-[0-9]{4}-W(0[1-9]|[1-4][0-9]|5[0-3])\z'

# The file checksum format is independent of Git's object ID format.
$fileHash = @{
	Name = 'sha256'
	HexLength = 64
	Create = { [Security.Cryptography.SHA256]::Create() }
}
$manifestExtension = '.' + $fileHash.Name

function Invoke-Git {
	$output = & git @args
	if ($LASTEXITCODE -ne 0) { throw "git $($args[0]) failed" }
	return $output
}

function Get-OptionalGitValue {
	$ErrorActionPreference = 'Continue'
	$output = & git @args 2>$null
	if ($LASTEXITCODE -eq 0) { return $output }
}

function Invoke-CheckoutHookManager([string]$Action) {
	# Share the Git hook installer across platforms. Use Git for Windows' Bash,
	# since bash.exe on PATH may point to a different filesystem under WSL.
	$bashPath = '/bin/bash'
	if ($windowsHost) {
		$gitRoot = [IO.Path]::GetFullPath((Join-Path (Invoke-Git --exec-path) '../../..'))
		$bashPath = Join-Path $gitRoot 'bin/bash.exe'
		if (-not [IO.File]::Exists($bashPath)) {
			$git = Get-Command git -CommandType Application | Select-Object -First 1
			$bashPath = Join-Path (Split-Path (Split-Path $git.Source)) 'bin/bash.exe'
		}
	}
	$installer = (Join-Path $PSScriptRoot 'sync-db.sh').Replace('\', '/')
	& $bashPath $installer $Action
	# Preserve the comparison result (2) separately from an installer error (1).
	exit $LASTEXITCODE
}

function Get-SourceRepositories {
	$names = @($requestedRepo, $env:ATT_DB_REPOSITORY)
	foreach ($remote in 'origin', 'upstream') {
		$url = Get-OptionalGitValue remote get-url $remote
		if ($url -match '^(?:https?://|(?:ssh://)?git@)?github\.com[/:]([^/]+/[^/]+)/?$') {
			$names += $Matches[1] -replace '\.git$', ''
		}
	}
	$names += 'ATTWoWAddon/AllTheThings'
	$names | Where-Object { $_ -match $repositoryPattern } | Select-Object -Unique
}

function Test-Identity($format, $oid) {
	if ($format -isnot [string] -or $oid -isnot [string]) { return $false }
	return (($format -ceq 'sha1' -and $oid -cmatch '^[0-9a-f]{40}\z') -or
			($format -ceq 'sha256' -and $oid -cmatch '^[0-9a-f]{64}\z'))
}

function Get-ArtifactKeys {
	"$objectFormat-$commit"
	if ($objectFormat -eq 'sha256' -and
		(Get-OptionalGitValue config --local --get extensions.compatObjectFormat) -eq 'sha1') {
		$aliasId = Get-OptionalGitValue rev-parse --output-object-format=sha1 --verify $commit
		if ((Test-Identity sha1 $aliasId) -and
			(Get-OptionalGitValue rev-parse --output-object-format=storage --verify $aliasId) -ceq $commit) {
			"sha1-$aliasId"
		}
	}
}

function Get-WeeklyTag {
	$seconds = Invoke-Git show -s --no-show-signature --no-notes --format=%ct $commit
	$date = [DateTimeOffset]::FromUnixTimeSeconds([long]$seconds).UtcDateTime
	# The Thursday of an ISO week determines its year, including at New Year.
	$thursday = $date.AddDays(3 - (([int]$date.DayOfWeek + 6) % 7))
	return 'db-{0:0000}-W{1:00}' -f $thursday.Year, [Math]::Ceiling($thursday.DayOfYear / 7.0)
}

function Assert-NoStagedDb {
	& git diff --cached --quiet $commit -- db
	if ($LASTEXITCODE -eq 1) { throw 'Local db changes are staged; commit or unstage them first' }
	if ($LASTEXITCODE -ne 0) { throw 'Unable to check the Git index' }
}

function Export-TrackedDb {
	# A private index preserves checkout attributes without changing the
	# original index, firing hooks or materializing unrelated blobs.
	$previousIndex = $env:GIT_INDEX_FILE
	$target = Join-Path $scratch 'checkout'
	[void][IO.Directory]::CreateDirectory($target)
	try {
		$env:GIT_INDEX_FILE = Join-Path $scratch 'index'
		Invoke-Git -c core.sparseCheckout=false read-tree --prefix=db/ "$($commit):db"
		$prefix = $target.Replace('\', '/') + '/'
		Invoke-Git checkout-index --ignore-skip-worktree-bits --all "--prefix=$prefix"
	} finally {
		$env:GIT_INDEX_FILE = $previousIndex
	}
	$directory = Join-Path $target 'db'
	if (-not [IO.Directory]::Exists($directory)) { throw "No tracked DB exists at $commit" }
	return $directory
}

function Get-DbFiles([string]$directory) {
	$files = [hashtable]::new([StringComparer]::Ordinal)
	$folder = [IO.DirectoryInfo]::new($directory)
	if (-not $folder.Exists) {
		if (Test-Path -LiteralPath $directory) { throw "Expected a regular db directory: $directory" }
		return $files
	}
	$queue = [Collections.Generic.Queue[IO.DirectoryInfo]]::new()
	$queue.Enqueue($folder)
	$hash = & $fileHash.Create
	try {
		while ($queue.Count) {
			$folder = $queue.Dequeue()
			if ($folder.Attributes -band [IO.FileAttributes]::ReparsePoint) {
				throw "Unsupported link in db: $folder"
			}
			foreach ($item in $folder.EnumerateFileSystemInfos()) {
				if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
					throw "Unsupported link in db: $item"
				}
				if ($item -is [IO.DirectoryInfo]) {
					$queue.Enqueue($item)
					continue
				}
				$relative = $item.FullName.Substring($directory.Length + 1).Replace('\', '/')
				$stream = $item.OpenRead()
				try {
					$bytes = $hash.ComputeHash($stream)
				} finally {
					$stream.Dispose()
				}
				$files.Add($relative, [BitConverter]::ToString($bytes).Replace('-', '').ToLowerInvariant())
			}
		}
	} finally {
		$hash.Dispose()
	}
	return $files
}

function Test-EqualDb($left, $right) {
	if ($null -eq $right -or $left.Count -ne $right.Count) { return $false }
	foreach ($path in $left.Keys) {
		if ($left[$path] -cne $right[$path]) { return $false }
	}
	return $true
}

function ConvertTo-DbPath([string]$name) {
	$name = $name.Replace('\', '/')
	foreach ($part in $name.Split('/')) {
		if (-not $part -or $part -match '[\x00-\x1f:*?"<>|]|[. ]$|^\.git$|^(CON|PRN|AUX|NUL|COM\d|LPT\d)(\.|$)') {
			throw "Unsafe DB path: $name"
		}
	}
	return $name
}

function Read-Manifest([string]$path) {
	$files = @{}
	$pattern = '^([a-f0-9]{' + $fileHash.HexLength + '})  (.+)$'
	foreach ($line in [IO.File]::ReadLines($path, $utf8)) {
		if ($line -notmatch $pattern) { throw 'Invalid checksum manifest' }
		$digest = $Matches[1].ToLowerInvariant()
		$name = ConvertTo-DbPath $Matches[2]
		if ($files.ContainsKey($name)) { throw "Duplicate checksum path: $name" }
		$files.Add($name, $digest)
	}
	if (-not $files.Count) { throw 'The checksum manifest is empty' }
	return $files
}

function Expand-DbBundle($archive, $expected, $destination) {
	Add-Type -AssemblyName System.IO.Compression.FileSystem
	$zip = [IO.Compression.ZipFile]::OpenRead($archive)
	try {
		foreach ($entry in $zip.Entries) {
			if (-not $entry.Name) { continue }
			$name = ConvertTo-DbPath $entry.FullName
			if (-not $expected.ContainsKey($name)) { throw "Unexpected file in DB archive: $name" }
			$target = [IO.Path]::Combine($destination, $name)
			[void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($target))
			# ExtractToFile creates ordinary files and refuses duplicate names.
			[IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $target)
		}
	} finally {
		$zip.Dispose()
	}
}

function Receive-PublicFile($url, $path) {
	$curl = Get-Command curl -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
	if (-not $curl) { return $false }
	$ErrorActionPreference = 'Continue'
	$null = & $curl.Source -q -fsSL --proto '=https' --proto-redir '=https' `
		--connect-timeout 15 --max-time 90 --output $path $url 2>$null
	return $LASTEXITCODE -eq 0 -and [IO.File]::Exists($path)
}

function Get-ReleaseUrls($repo, $tag, $key) {
	$base = "https://github.com/$repo/releases/download/$tag"
	"$base/db-$key"
	if ($tag -eq 'db-artifacts' -and $key.StartsWith('sha1-')) {
		"$base/db-$($key.Substring(5))"
	}
}

function Test-GitHubLogin {
	if (-not (Get-Command gh -CommandType Application -ErrorAction SilentlyContinue)) { return $false }
	$ErrorActionPreference = 'Continue'
	& gh auth token --hostname github.com >$null 2>$null
	return $LASTEXITCODE -eq 0
}

function Get-GitHubData {
	$ErrorActionPreference = 'Continue'
	$json = & gh @args 2>$null
	if ($LASTEXITCODE -eq 0 -and $json) {
		return ConvertFrom-Json -InputObject ($json -join [Environment]::NewLine) -ErrorAction Stop
	}
}

# Return the ID and reuse policy from one response. A pinned ID can select
# a preview, but only eligible successful runs may seed automatic checkouts.
function Get-BundleRun($repo, $number, $oid) {
	$run = Get-GitHubData api "repos/$repo/actions/runs/$number"
	if ($run.path -cne '.github/workflows/ParserDistribution.yml') { return }
	$eligible = ($run.event -ceq 'workflow_dispatch' -and $run.head_branch -ceq 'master') -or
		($run.event -ceq 'push' -and $run.head_sha -ceq $oid -and $run.head_branch -cin 'master','CI-test')
	if ($eligible -and $run.conclusion -ceq 'success') {
		return @{ id = $number; access = 'automatic' }
	}
	if ($requestedRun -and ($eligible -or
		($run.event -ceq 'workflow_dispatch' -and $run.head_sha -ceq $oid) -or
		($run.event -ceq 'pull_request' -and ($run.head_sha -ceq $oid -or $run.pull_requests.head.sha -ccontains $oid)))) {
		return @{ id = $number; access = 'explicit' }
	}
}

# The workflow can be gone while its exact-name artifacts are still live.
# Return candidates newest first so each caller can verify their origin.
function Get-ArtifactRunId($repo, $name) {
	# Let gh encode the query. A literal & in a URL is a command separator
	# when Windows PowerShell invokes a .cmd wrapper, including the test CLI.
	$data = Get-GitHubData api "repos/$repo/actions/artifacts" --method GET -f "name=$name" -f per_page=100
	foreach ($item in ($data.artifacts | Sort-Object updated_at -Descending)) {
		if ($item.expired -or $item.name -cne $name -or -not $item.workflow_run.id) { continue }
		$item.workflow_run.id
	}
}

function Find-BundleRun($repo, $key) {
	$name = "db-bundle-$key"
	$oid = $key.Split('-')[1]
	if ($requestedRun) {
		$candidate = Get-BundleRun $repo $requestedRun $oid
		if (-not $candidate) { return }
		if ($keys.Count -gt 1) {
			$data = Get-GitHubData api "repos/$repo/actions/runs/$requestedRun/artifacts?name=$name"
			if (-not ($data.artifacts | Where-Object { $_.name -ceq $name -and -not $_.expired })) { return }
		}
		return $candidate
	}
	foreach ($number in (Get-ArtifactRunId $repo $name)) {
		$candidate = Get-BundleRun $repo $number $oid
		if ($candidate) { return $candidate }
	}
}

function Find-LegacyRun($repo, $oid) {
	# Require both legacy files from one successful push. Generic Release
	# artifacts do not have checksums and cannot be installed by this client.
	foreach ($number in (Get-ArtifactRunId $repo "db-$oid")) {
		$run = Get-GitHubData api "repos/$repo/actions/runs/$number"
		if ($run.head_sha -cne $oid -or $run.event -cne 'push' -or $run.conclusion -cne 'success') { continue }
		$workflow = ([string]$run.path).Split('@')[0]
		if ($workflow -cnotin '.github/workflows/Parser.yml','.github/workflows/Release.yml') { continue }
		$data = Get-GitHubData api "repos/$repo/actions/runs/$number/artifacts?per_page=100"
		$names = @($data.artifacts | Where-Object { -not $_.expired } | ForEach-Object { $_.name })
		if ($names -ccontains "db-$oid" -and $names -ccontains "db-$oid-checksums") {
			return $number
		}
	}
}

function Receive-Artifact($repo, $number, $name, $directory) {
	& gh run download $number --repo $repo --name $name --dir $directory | Out-Null
	if ($LASTEXITCODE -ne 0) { throw [Net.WebException]::new("Could not download $name from $repo run $number.") }
}

function Find-Asset($directory, $name) {
	$paths = @([IO.Directory]::GetFiles($directory, $name, [IO.SearchOption]::AllDirectories))
	if ($paths.Count -ne 1) { throw "Expected one copy of $name" }
	return $paths[0]
}

function Get-RemoteDb($result, $destination) {
	$keys = @(Get-ArtifactKeys)
	$archive = Join-Path $scratch 'data.zip'
	$manifest = Join-Path $scratch "db$manifestExtension"
	if ($source -in 'auto','release') {
		$week = Get-WeeklyTag
		foreach ($key in $keys) {
			$oid = $key.Split('-')[1]
			$locations = @(
				@{ repo = $releaseRepo; tag = $week }
				@{ repo = $releaseRepo; tag = "db-$oid" }
				foreach ($repo in $repositories) { @{ repo = $repo; tag = 'db-artifacts' } }
			)
			foreach ($location in $locations) {
				foreach ($url in (Get-ReleaseUrls $location.repo $location.tag $key)) {
					if (-not (Receive-PublicFile "$url$manifestExtension" $manifest)) { continue }
					if (-not (Receive-PublicFile "$url.zip" $archive)) { continue }
					$expected = Read-Manifest $manifest
					Expand-DbBundle $archive $expected $destination
					$result.channel = 'release'
					$result.repository = $location.repo
					$result.release_tag = $location.tag
					$result.artifact_object_format, $result.artifact_commit = $key.Split('-')
					return @{ files = $expected; archive = $archive }
				}
			}
		}
	}
	if ($source -in 'auto','actions' -and (Test-GitHubLogin)) {
		foreach ($key in $keys) {
			foreach ($repo in $repositories) {
				$candidate = Find-BundleRun $repo $key
				if (-not $candidate) { continue }
				# Never combine a failed fork transfer with upstream files.
				# Keep all validation outside the transport retry handler.
				$bundle = Join-Path $scratch ([Guid]::NewGuid().ToString('N'))
				try {
					Receive-Artifact $repo $candidate.id "db-bundle-$key" $bundle
				} catch [Net.WebException] {
					if ($source -ne 'auto') { throw }
					continue
				}
				$expected = Read-Manifest (Find-Asset $bundle "db-$key$manifestExtension")
				$archive = Find-Asset $bundle "db-$key.zip"
				Expand-DbBundle $archive $expected $destination
				$result.channel = 'actions'
				$result.repository = $repo
				$result.run_id = [long]$candidate.id
				$result['run_access'] = $candidate.access
				$result.artifact_object_format, $result.artifact_commit = $key.Split('-')
				return @{ files = $expected; archive = $archive }
			}
			if ($requestedRun) { continue }
			$oid = $key.Split('-')[1]
			foreach ($repo in $repositories) {
				$number = Find-LegacyRun $repo $oid
				if (-not $number) { continue }
				# A legacy download can fail after the DB has arrived. Keep
				# the two halves together under a fresh per-attempt directory.
				$attempt = Join-Path $scratch ([Guid]::NewGuid().ToString('N'))
				$tree = Join-Path $attempt 'db'
				$bundle = Join-Path $attempt 'checksums'
				try {
					Receive-Artifact $repo $number "db-$oid" $tree
					Receive-Artifact $repo $number "db-$oid-checksums" $bundle
				} catch [Net.WebException] {
					if ($source -ne 'auto') { throw }
					continue
				}
				$expected = Read-Manifest (Find-Asset $bundle "db$manifestExtension")
				$result.channel = 'actions-legacy'
				$result.repository = $repo
				$result.run_id = [long]$number
				$result.artifact_object_format, $result.artifact_commit = $key.Split('-')
				return @{ files = $expected; archive = $null; directory = $tree }
			}
		}
	}
	if ($source -eq 'auto') { throw [Net.WebException]::new("No download is available for $commit.") }
	throw "No $source artifact is available for $commit. Retry later or use --source repo."
}

# A missing artifact permits auto fallback. A bad manifest, archive or checksum
# from a remote source must still fail before installing or replacing anything.
function Get-VerifiedDbFiles($directory, $expected) {
	$files = Get-DbFiles $directory
	if ($files.Count -ne $expected.Count) { throw 'DB file list does not match manifest' }
	foreach ($name in $expected.Keys) {
		if ($files[$name] -cne $expected[$name]) { throw "Checksum mismatch: $name" }
	}
	return $files
}

# Keep every cache component inside this worktree's Git directory. In
# particular, do not follow a redirected parent, junction or file symlink.
function Test-CachePath($path, [bool]$directory = $true) {
	try {
		$attributes = [IO.File]::GetAttributes($path)
	} catch [IO.FileNotFoundException], [IO.DirectoryNotFoundException] {
		return $false
	}
	if ($attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Unsupported cache link: $path" }
	if ([bool]($attributes -band [IO.FileAttributes]::Directory) -ne $directory) {
		throw "Invalid cache path: $path"
	}
	return $true
}

# Legacy Actions downloads contain a directory instead of a reusable ZIP.
function Copy-DbTree($directory, $destination, $expected) {
	$files = Get-VerifiedDbFiles $directory $expected
	foreach ($name in $files.Keys) {
		$target = Join-Path $destination (ConvertTo-DbPath $name)
		[void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($target))
		[IO.File]::Copy((Join-Path $directory $name), $target)
	}
}

function Save-DbCache($archive, $result) {
	# Publish only after the DB and its stamp have both been installed. The
	# worktree lock covers the rename and rollback as well as the DB install.
	if (-not (Test-CachePath $cacheRoot)) { [void][IO.Directory]::CreateDirectory($cacheRoot) }
	$staging = "$cache.$session"
	if (Test-CachePath $staging) { throw "Cache staging directory already exists: $staging" }
	[void][IO.Directory]::CreateDirectory($staging)
	try {
		[IO.File]::Copy($state, (Join-Path $staging 'record.json'))
		if ($result.channel -eq 'actions-legacy') {
			$tree = Join-Path $staging 'db'
			Copy-DbTree $db $tree $result.files
			$null = Get-VerifiedDbFiles $tree $result.files
		} else {
			[IO.File]::Copy($archive, (Join-Path $staging 'db.zip'))
		}
		$hasBackup = Test-CachePath $cacheBackup
		if (Test-CachePath $cache) {
			if ($hasBackup) { [IO.Directory]::Delete($cacheBackup, $true) }
			[IO.Directory]::Move($cache, $cacheBackup)
		}
		try {
			[IO.Directory]::Move($staging, $cache)
		} catch {
			if (Test-CachePath $cacheBackup) { [IO.Directory]::Move($cacheBackup, $cache) }
			throw
		}
		if (Test-CachePath $cacheBackup) { [IO.Directory]::Delete($cacheBackup, $true) }
	} finally {
		if (Test-CachePath $staging) { [IO.Directory]::Delete($staging, $true) }
	}
}

function Restore-DbCache($result, $destination) {
	if (-not (Test-CachePath $cacheRoot)) { return }
	$directory = $cache
	if (-not (Test-CachePath $directory)) {
		# An interrupted publish can leave the previous copy under this name.
		if (-not (Test-CachePath $cacheBackup)) { return }
		$directory = $cacheBackup
	}
	$record = Join-Path $directory 'record.json'
	if (-not (Test-CachePath $record $false)) { throw 'Missing cached DB record' }
	$json = [IO.File]::ReadAllText($record, $utf8)
	if ($json -notmatch '^\s*\{') { throw 'Invalid cached DB record' }
	$entry = ConvertFrom-Json -InputObject $json
	$fields = @($entry.PSObject.Properties.Name)
	# Old Actions bundles lack evidence that they were eligible for reuse.
	# Release and legacy-pair records have always had the original fields.
	$fieldCount = $result.Count
	if ($entry.channel -ceq 'actions') {
		if ('run_access' -cnotin $fields -or $entry.run_access -isnot [string] -or
			$entry.run_access -cne 'automatic') { throw 'Unverified cached Actions run' }
		$fieldCount++
	}
	if ($fields.Count -ne $fieldCount) { throw 'Unexpected cached DB fields' }
	foreach ($key in $result.Keys) {
		if ($key -cnotin $fields) { throw "Missing cached DB field: $key" }
	}
	if ($entry.channel -isnot [string] -or $entry.channel -cnotin 'release','actions','actions-legacy' -or
		$entry.repository -isnot [string] -or $entry.repository -notin (@($releaseRepo) + $repositories) -or
		$entry.file_hash_algorithm -isnot [string] -or $entry.file_hash_algorithm -cne $fileHash.Name -or
		-not (Test-Identity $entry.git_object_format $entry.commit) -or
		-not (Test-Identity $entry.artifact_object_format $entry.artifact_commit)) {
		throw 'Invalid or unrelated cached DB record'
	}
	# Only a SHA-256 checkout with a SHA-1 compatibility ID can have
	# distinct Git and artifact identities in a successful remote sync.
	if ($entry.commit -cne $entry.artifact_commit -and
		($entry.git_object_format -ne 'sha256' -or $entry.artifact_object_format -ne 'sha1')) {
		throw 'Inconsistent cached commit identities'
	}
	if ($entry.channel -eq 'release') {
		$tag = $entry.release_tag
		if ($null -ne $entry.run_id -or $tag -isnot [string] -or
			($tag -cnotin 'db-artifacts',"db-$($entry.artifact_commit)" -and $tag -cnotmatch $weeklyPattern)) {
			throw 'Invalid cached release'
		}
	} elseif ($null -ne $entry.release_tag -or
				($entry.run_id -isnot [long] -and $entry.run_id -isnot [int]) -or $entry.run_id -lt 1) {
		throw 'Invalid cached Actions run'
	}
	$expected = @{}
	$digestPattern = '^[0-9a-f]{' + $fileHash.HexLength + '}\z'
	if ($entry.files -isnot [PSCustomObject]) { throw 'Missing cached DB manifest' }
	foreach ($item in $entry.files.PSObject.Properties) {
		$name = ConvertTo-DbPath $item.Name
		if ($name -cne $item.Name -or $item.Value -isnot [string] -or $item.Value -cnotmatch $digestPattern) {
			throw 'Invalid cached DB manifest'
		}
		$expected.Add($name, $item.Value)
	}
	if (-not $expected.Count) { throw 'Empty cached DB manifest' }
	if ($entry.channel -eq 'actions-legacy') {
		Copy-DbTree (Join-Path $directory 'db') $destination $expected
	} else {
		$archive = Join-Path $directory 'db.zip'
		if (-not (Test-CachePath $archive $false)) { throw 'Missing cached DB archive' }
		Expand-DbBundle $archive $expected $destination
	}
	$result.files = Get-VerifiedDbFiles $destination $expected
	# Keep this checkout's identity distinct from the build it is using.
	# The cache channel deliberately misses Test-AlreadySynced on the next run.
	$result.channel = 'cache'
	foreach ($field in 'repository','run_id','release_tag','artifact_object_format','artifact_commit') {
		$result[$field] = $entry.$field
	}
}

function Get-PreviousManifest {
	# Older stamps had no file hashes. Verify against the recorded source
	# before replacing a DB that differs from the Git checkout.
	$repo = $stamp.repository
	$oid = $stamp.artifact_commit
	$format = $stamp.artifact_object_format
	if (-not $oid) {
		$oid = $stamp.commit
		$format = $stamp.git_object_format
	}
	if ($repo -notmatch $repositoryPattern -or -not (Test-Identity $format $oid)) { return }
	$key = "$format-$oid"
	$directory = Join-Path $scratch 'previous'
	[void][IO.Directory]::CreateDirectory($directory)
	if ($stamp.channel -eq 'release') {
		$tag = $stamp.release_tag
		if (-not $tag) { $tag = 'db-artifacts' }
		if ($tag -notin 'db-artifacts',"db-$oid" -and $tag -notmatch $weeklyPattern) { return }
		$manifest = Join-Path $directory "db$manifestExtension"
		foreach ($url in (Get-ReleaseUrls $repo $tag $key)) {
			if (Receive-PublicFile "$url$manifestExtension" $manifest) { return Read-Manifest $manifest }
		}
	}
	if ($stamp.run_id -notmatch '^[1-9][0-9]*$' -or -not (Test-GitHubLogin)) { return }
	if ($stamp.channel -eq 'actions') {
		Receive-Artifact $repo $stamp.run_id "db-bundle-$key" $directory
		return Read-Manifest (Find-Asset $directory "db-$key$manifestExtension")
	}
	if ($stamp.channel -eq 'actions-legacy') {
		Receive-Artifact $repo $stamp.run_id "db-$oid-checksums" $directory
		return Read-Manifest (Join-Path $directory "db$manifestExtension")
	}
}

function Test-ManagedDb($result) {
	$proposed = $result.files
	if (Test-EqualDb $current $proposed) { return $true }
	$tracked = $proposed
	if ($result.channel -ne 'repo') {
		$tracked = Get-DbFiles (Export-TrackedDb)
		if (Test-EqualDb $current $tracked) { return $true }
	}
	if ($null -eq $previous) {
		$previous = Get-PreviousManifest
		if (-not $previous) { return $false }
		if (Test-EqualDb $current $previous) { return $true }
	}
	$old = $stamp.commit
	if ($old -eq $commit -or $old -cnotmatch '^([0-9a-f]{40}|[0-9a-f]{64})$') { return $false }
	# A checkout can leave a mix of the previous sync and the new Git versions.
	$changed = Get-OptionalGitValue diff --name-only --no-renames -z $old $commit -- db
	if (-not $changed) { return $false }
	$paths = $changed.Split([char]0)
	foreach ($name in @($current.Keys) + @($previous.Keys)) {
		if ($current[$name] -ceq $previous[$name]) { continue }
		if ($paths -cnotcontains "db/$name" -or $current[$name] -cne $tracked[$name]) { return $false }
	}
	return $true
}

function Test-AlreadySynced {
	if ($force -or $stamp.commit -cne $commit -or -not (Test-EqualDb $current $previous)) { return $false }
	switch ($stamp.channel) {
		'repo' { return $source -eq 'repo' }
		'release' {
			return $source -in 'auto','release' -and $stamp.repository -eq $releaseRepo -and
				($stamp.release_tag -match $weeklyPattern -or $stamp.release_tag -ceq "db-$commit")
		}
		{ $_ -in 'actions','actions-legacy' } {
			if ($source -ne 'actions' -or $stamp.repository -ne $repositories[0]) { return $false }
			if ($requestedRun) { return $stamp.channel -eq 'actions' -and $requestedRun -eq $stamp.run_id }
			return $stamp.channel -eq 'actions-legacy' -or
				($stamp.run_access -is [string] -and $stamp.run_access -ceq 'automatic')
		}
	}
	return $false
}

function Install-VerifiedDb($selected, $result) {
	$pending = "$state.$session.tmp"
	$backup = Join-Path $scratch 'previous-db'
	try {
		$json = ConvertTo-Json -InputObject $result -Depth 4
		[IO.File]::WriteAllText($pending, $json, $utf8)
		if ((Invoke-Git rev-parse HEAD) -cne $commit) { throw 'HEAD changed during synchronization' }
		Assert-NoStagedDb
		if (-not (Test-EqualDb (Get-DbFiles $db) $current)) { throw 'Local db changed during synchronization' }
		if ([IO.Directory]::Exists($db)) { [IO.Directory]::Move($db, $backup) }
		try {
			[IO.Directory]::Move($selected, $db)
			try {
				if ([IO.File]::Exists($state)) {
					[IO.File]::Replace($pending, $state, [NullString]::Value)
				} else {
					[IO.File]::Move($pending, $state)
				}
			} catch {
				[IO.Directory]::Move($db, $selected)
				throw
			}
		} catch {
			if ([IO.Directory]::Exists($backup)) { [IO.Directory]::Move($backup, $db) }
			throw
		}
	} finally {
		[IO.File]::Delete($pending)
	}
}

function Invoke-DbSync {
	$commit = Invoke-Git rev-parse HEAD
	$objectFormat = Invoke-Git rev-parse --show-object-format
	if (-not (Test-Identity $objectFormat $commit)) { throw "Invalid $objectFormat commit: $commit" }
	Assert-NoStagedDb
	$repositories = @($requestedRepo)
	if (-not $requestedRun -and $source -ne 'repo') { $repositories = @(Get-SourceRepositories) }
	$stamp = $null
	$previous = $null
	if ([IO.File]::Exists($state)) {
		$stamp = ConvertFrom-Json -InputObject ([IO.File]::ReadAllText($state, $utf8))
		$property = $stamp.PSObject.Properties['file_hash_algorithm']
		if ($null -ne $property -and ($property.Value -isnot [string] -or
				-not [string]::Equals($property.Value, $fileHash.Name, [StringComparison]::Ordinal))) {
			throw 'Unsupported file hash algorithm'
		}
		if ($null -ne $stamp.files) {
			$previous = [hashtable]::new([StringComparer]::Ordinal)
			foreach ($item in $stamp.files.PSObject.Properties) {
				$previous.Add($item.Name, $item.Value)
			}
		}
	}
	$db = Join-Path $root 'db'
	$current = Get-DbFiles $db
	if (Test-AlreadySynced) {
		Write-Output "DB is already synchronized for $commit from $($stamp.channel)."
		return
	}
	$result = [ordered]@{
		git_object_format = $objectFormat
		commit = $commit
		channel = 'repo'
		repository = $null
		run_id = $null
		release_tag = $null
		artifact_object_format = $null
		artifact_commit = $null
		file_hash_algorithm = $fileHash.Name
		files = $null
	}
	$download = $null
	$warning = $null
	if ($source -ne 'repo') {
		$selected = Join-Path $scratch 'downloaded'
		[void][IO.Directory]::CreateDirectory($selected)
		try {
			$download = Get-RemoteDb $result $selected
		} catch [Net.WebException] {
			if ($source -ne 'auto') { throw }
			$warning = $_.Exception.Message
			# A failed Actions download may have left partial files behind.
			$selected = Join-Path $scratch 'cached'
			try {
				Restore-DbCache $result $selected
			} catch {
				$warning += " Ignoring unusable DB cache ($($_.Exception.Message))."
			}
		}
		if ($download) {
			if ($download.directory) { $selected = $download.directory }
			$result.files = Get-VerifiedDbFiles $selected $download.files
		}
	}
	if ($result.channel -eq 'repo') {
		$selected = Export-TrackedDb
		$result.files = Get-DbFiles $selected
		$origin = 'repository HEAD'
	} else {
		$origin = "$($result.repository) $($result.channel)"
		if ($result.channel -eq 'cache') { $origin += " for $($result.artifact_commit)" }
		if ($result.release_tag) { $origin += " $($result.release_tag)" }
		if ($result.run_id) { $origin += " run $($result.run_id)" }
	}
	if (-not $force -and -not (Test-EqualDb $current $previous) -and -not (Test-ManagedDb $result)) {
		throw 'Local db changes were found; refusing to overwrite them. Move or stash them first.'
	}
	Install-VerifiedDb $selected $result
	if ($warning) {
		if ($result.channel -eq 'cache') {
			$warning += " Using cached DB from $($result.artifact_commit), which may be incompatible."
		} else {
			$warning += ' No usable DB cache. Using repository HEAD.'
		}
		[Console]::Error.WriteLine("db sync: warning: $warning")
	}
	# Explicit previews need a stamp for edit protection, but cannot become last-good.
	if ($download -and ($result.channel -ne 'actions' -or $result.run_access -ceq 'automatic')) {
		try {
			Save-DbCache $download.archive $result
		} catch {
			[Console]::Error.WriteLine("db sync: warning: Could not save DB cache: $($_.Exception.Message)")
		}
	}
	Write-Output "Synchronized $($result.files.Count) db files for $commit from $origin."
}

# Without a HEAD log, only a detached checkout from the hook can be the
# temporary --apply checkout. Leave manual invocations available for recovery.
function Test-PossibleApplyCheckout {
	$from = $env:ATT_DB_CHECKOUT_FROM
	# A new worktree can have ORIG_HEAD, but its old ID is all zeros.
	if (-not $from -or $from -match '^0+$' -or (Get-OptionalGitValue symbolic-ref -q HEAD)) { return $false }
	$original = Get-OptionalGitValue rev-parse --verify -q ORIG_HEAD
	if (-not $original) { return $false }
	# A rebase starts clean. A switch after a no-op pull can carry over
	# generated files. Let normal sync verify them and protect user edits.
	& git --no-optional-locks diff --quiet --no-ext-diff --ignore-submodules=all -- db
	if ($LASTEXITCODE -eq 1) { return $false }
	if ($LASTEXITCODE -ne 0) { return $true }
	# ORIG_HEAD identifies the topic, even when rebase starts on another
	# branch. A named topic still points at its original tip during replay.
	if ($from -ceq $original -or $from -ceq (Invoke-Git rev-parse HEAD)) { return $true }
	$branch = & git for-each-ref --count=1 '--format=%(refname)' "--points-at=$original" refs/heads
	return $LASTEXITCODE -ne 0 -or [bool]$branch
}

# Git for Windows checks this before starting PowerShell from the hook.
# Keep direct .cmd and .ps1 calls in auto mode equally safe during a rebase
# and when a worktree deliberately excludes the entire DB.
function Test-SkipAutomaticSync {
	$directory = Invoke-Git rev-parse --absolute-git-dir
	foreach ($name in 'rebase-merge','rebase-apply') {
		if ([IO.Directory]::Exists((Join-Path $directory $name))) { return $true }
	}
	# The --apply checkout can precede creation of its state directory.
	$subject = Get-OptionalGitValue reflog show -1 '--format=%gs' --no-show-signature --no-notes HEAD
	if ($subject -clike '* (start): checkout *') { return $true }
	if (-not $subject -and (Test-PossibleApplyCheckout)) {
		[Console]::Error.WriteLine('db sync: No HEAD reflog. This may be a rebase. Skipping automatic DB sync.')
		[Console]::Error.WriteLine('Run sync-db.sh or sync-db.cmd manually after checkout or rebase.')
		return $true
	}
	if ((Get-OptionalGitValue config --bool core.sparseCheckout) -ne 'true') { return $false }
	# A manual deletion still has a non-skipped index entry.
	$entries = @(Invoke-Git ls-files --sparse -t -- db)
	return $entries.Count -gt 0 -and -not ($entries -cnotlike 'S *')
}

function Start-DbSync {
	$root = Invoke-Git rev-parse --show-toplevel
	Push-Location -LiteralPath $root
	try {
		$root = (Get-Location).ProviderPath
		if ($source -eq 'auto' -and (Test-SkipAutomaticSync)) { return }
		$state = Invoke-Git rev-parse --path-format=absolute --git-path att-db-sync.json
		$cacheRoot = Join-Path ([IO.Path]::GetDirectoryName($state)) 'att-db-sync'
		$cache = Join-Path $cacheRoot 'last-good'
		$cacheBackup = "$cache.previous"
		$session = [Guid]::NewGuid().ToString('N')
		$scratch = Join-Path $root ".db-sync-$session"
		$completed = $false
		$lock = "$state.lockdir"
		$candidate = "$lock.$session"
		[void][IO.Directory]::CreateDirectory($candidate)
		try {
			[IO.Directory]::Move($candidate, $lock)
		} catch {
			[IO.Directory]::Delete($candidate)
			throw 'Another db sync is running or the worktree lock cannot be created'
		}
		try {
			[void][IO.Directory]::CreateDirectory($scratch)
			Invoke-DbSync
			$completed = $true
		} finally {
			try {
				if (-not $completed -and [IO.Directory]::Exists((Join-Path $scratch 'previous-db'))) {
					Write-Warning "Rollback interrupted. The original db is in $scratch/previous-db"
				} elseif ([IO.Directory]::Exists($scratch)) {
					[IO.Directory]::Delete($scratch, $true)
				}
			} finally {
				[IO.Directory]::Delete($lock)
			}
		}
	} finally {
		Pop-Location
	}
}

$previousEncoding = $null
try {
	# Windows PowerShell decodes Git's UTF-8 paths with the console code page.
	if ($windowsHost -and $PSVersionTable.PSVersion.Major -eq 5) {
		try {
			$previousEncoding = [Console]::OutputEncoding
			[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
		} catch {
			# Some Git GUI clients start the checkout hook with no console.
			$previousEncoding = $null
		}
	}
	$source = 'auto'
	$requestedRepo = $null
	$requestedRun = $null
	$releaseRepo = $env:ATT_DB_RELEASE_REPOSITORY
	if (-not $releaseRepo) { $releaseRepo = 'ATTWoWAddon/AllTheThings-DB' }
	$force = $false
	$hookAction = $null
	for ($i = 0; $i -lt $args.Count; $i++) {
		$option, $value = $args[$i] -split '=', 2
		if ($option -in '--source','--repo','--release-repo','--run-id') {
			if ($null -eq $value) { $value = $args[++$i] }
			if (-not $value) { throw "Missing value for $option" }
		} elseif ($null -ne $value) {
			throw "Unexpected value for $option"
		}
		switch ($option) {
			{ $_ -in '-h','--help' } {
				Write-Output 'sync-db.ps1 [--source auto|repo|release|actions] [--repo OWNER/REPO] [--release-repo OWNER/REPO] [--run-id ID] [--force]'
				Write-Output 'sync-db.ps1 --install-hook | --check-hook | --update-hook | --rollback-hook'
				Write-Output 'Compare with this copy using --check-hook (exit 2 if different or absent). Hook operations work offline.'
				Write-Output 'Default: try Release, Actions, the last verified download, then the tracked DB.'
				exit 0
			}
			'--source' { $source = $value }
			'--repo' { $requestedRepo = $value }
			'--release-repo' { $releaseRepo = $value }
			'--run-id' { $requestedRun = $value }
			'--force' { $force = $true }
			{ $_ -cin '--install-hook','--check-hook','--update-hook','--rollback-hook' } {
				if ($args.Count -ne 1) { throw "Use $option on its own" }
				$hookAction = $option
			}
			default { throw "Unknown option: $option" }
		}
	}
	if ($source -cnotin 'auto','repo','release','actions') { throw "Unknown DB source: $source" }
	if (($requestedRepo -and $requestedRepo -notmatch $repositoryPattern) -or $releaseRepo -notmatch $repositoryPattern) {
		throw 'Expected an OWNER/REPO repository name'
	}
	if ($null -ne $requestedRun -and ($requestedRun -notmatch '^[1-9][0-9]*$' -or $source -ne 'actions' -or -not $requestedRepo)) {
		throw '--run-id requires a positive run ID, --source actions and --repo OWNER/REPO'
	}
	if ($hookAction) { Invoke-CheckoutHookManager $hookAction }
	Start-DbSync
	exit 0
} catch {
	[Console]::Error.WriteLine("db sync: $($_.Exception.Message)")
	exit 1
} finally {
	if ($previousEncoding) { [Console]::OutputEncoding = $previousEncoding }
}
