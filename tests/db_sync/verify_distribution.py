"""Round-trip the actual DB channels in a clean, disposable Actions checkout."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import urllib.error
import urllib.request


TOOLS = Path(__file__).resolve().parents[2] / '.contrib' / 'db-sync'
sys.path.insert(0, str(TOOLS))
from sync_db import DEFAULT_RELEASE_REPOSITORY, current_identity, weekly_release_tag


def native_client(directory):
    """Invoke the user-facing entry point, including the default shell on macOS."""
    if os.name == 'nt':
        return ['cmd.exe', '/d', '/c', 'call', str(directory / 'sync-db.cmd')]
    script = str(directory / 'sync-db.sh')
    if sys.platform == 'darwin':
        return ['/bin/zsh', '-f', '-c', 'exec "$@"', 'db-sync', script]
    return [script]


def git(*args):
    return subprocess.check_output(['git', *args], text=True).strip()


def checksums():
    root = Path('db')
    return {p.relative_to(root).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest()
            for p in root.rglob('*') if p.is_file()}


def has_asset(url):
    request = urllib.request.Request(url, method='HEAD')
    try:
        with urllib.request.urlopen(request, timeout=15):
            return True
    except urllib.error.HTTPError as error:
        if error.code != 404:
            print(f'Could not check {url}: {error}', file=sys.stderr)
    except (urllib.error.URLError, TimeoutError) as error:
        print(f'Could not check {url}: {error}', file=sys.stderr)
    return False


def available_release(root, object_format, commit):
    # Probe this pair directly. A weekly release can contain many other commits.
    for tag in (weekly_release_tag(root, commit), f'db-{commit}'):
        base = f'https://github.com/{DEFAULT_RELEASE_REPOSITORY}/releases/download/{tag}'
        prefix = f'{base}/db-{object_format}-{commit}'
        if all(has_asset(f'{prefix}.{ext}') for ext in ('zip', 'sha256')):
            return tag
    return None


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--channels', choices=('repo', 'actions', 'release'), nargs='+', required=True)
    parser.add_argument('--release-if-available', action='store_true',
                        help='also verify the public release when this commit has both assets')
    args = parser.parse_args()
    channels = args.channels
    if channels not in (['repo', 'actions'], ['repo', 'actions', 'release']):
        parser.error('expected repo actions [release]')
    if os.environ.get('GITHUB_ACTIONS') != 'true' or git('status', '--porcelain', '--', 'db'):
        raise RuntimeError('Run in a clean, disposable Actions checkout')

    object_format, commit = current_identity(Path.cwd())
    if args.release_if_available and 'release' not in channels:
        tag = available_release(Path.cwd(), object_format, commit)
        if tag:
            channels.append('release')
            print(f'Found the published {object_format}-{commit} pair in {tag}.', flush=True)
        else:
            pending = f'Public DB release verification pending for {object_format}-{commit}. Checking repo and Actions.'
            print(pending, flush=True)
            if os.environ.get('GITHUB_STEP_SUMMARY'):
                with open(os.environ['GITHUB_STEP_SUMMARY'], 'a', encoding='utf-8') as stream:
                    print(pending, file=stream)

    state = Path(git('rev-parse', '--git-path', 'att-db-sync.json'))
    # Release publication is asynchronous. Only the event can authorize
    # preview drift. A missing or unfamiliar event must stay strict.
    preview = os.environ.get('GITHUB_EVENT_NAME') == 'pull_request' and 'release' not in channels
    original = checksums()
    if not original or state.exists():
        raise AssertionError('Expected tracked DB files and a fresh sync state')
    packaged = None
    # Exercise every direction, including a second overwrite after returning to Git.
    cycle = (['repo', 'actions', 'release', 'actions', 'repo', 'release', 'repo']
            if 'release' in channels else ['repo', 'actions', 'repo', 'actions', 'repo'])
    # Run the real source switches through the same installed launchers used
    # on an older checkout. The disposable source tree may predate the client.
    manager = native_client(TOOLS)
    subprocess.run([*manager, '--install-hook'], check=True)
    subprocess.run([*manager, '--check-hook'], check=True)
    runtime = Path(git('rev-parse', '--path-format=absolute', '--git-common-dir')) / 'att-db-sync'
    client = native_client(runtime)
    print(f"Testing native DB client: {' '.join(client)}", flush=True)
    for channel in cycle:
        command = [*client, '--source', channel]
        if channel != 'repo':
            command += ['--repo', os.environ['GITHUB_REPOSITORY']]
        if channel == 'actions':
            command += ['--run-id', os.environ['GITHUB_RUN_ID']]
        subprocess.run(command, check=True)
        stamp = json.loads(state.read_text(encoding='utf-8'))
        actual = checksums()
        if (stamp['channel'], stamp['commit'], stamp['files']) != (channel, commit, actual):
            raise AssertionError(f'Incorrect source, commit, or installed file hashes after {channel}')
        if stamp.get('file_hash_algorithm') != 'sha256':
            raise AssertionError(f'Expected a SHA-256 file hash algorithm after {channel}')
        if stamp['git_object_format'] != object_format:
            raise AssertionError('Installed DB stamp used a different Git object format')
        if channel != 'repo' and (stamp['artifact_object_format'], stamp['artifact_commit']) != (object_format, commit):
            raise AssertionError('Expected the artifact built for the checkout’s native Git identity')
        if channel == 'actions' and str(stamp['run_id']) != os.environ['GITHUB_RUN_ID']:
            raise AssertionError('Unexpected Actions run')
        if preview and channel == 'actions':
            # The live PR artifact may be installed for this run only.
            if stamp.get('run_access') != 'explicit' or (state.parent / 'att-db-sync/last-good').exists():
                raise AssertionError('PR preview was marked for automatic reuse or saved as last-good')
        if channel == 'repo' and actual != original:
            raise AssertionError('Returning to Git did not restore the original checkout')
        if channel != 'repo':
            if packaged is None:
                packaged = actual
            elif packaged != actual:
                raise AssertionError(f'{channel} installed different files for the same commit')
        print(f'Verified {channel}: {len(actual)} files at {commit}', flush=True)

    # Exercise the normal CLI after a user edit, and prove both the edit and
    # the previously installed source survive the refused switch.
    marker = Path('db') / next(iter(sorted(original)))
    with marker.open('ab') as stream:
        stream.write(b'\nlocal edit for the DB sync smoke test\n')
    edited = checksums()
    before = state.read_bytes()
    refusal = subprocess.run([*client, '--source', 'repo'],
                            stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    if (not refusal.returncode or 'local db changes' not in refusal.stderr.lower()
            or checksums() != edited or state.read_bytes() != before):
        raise AssertionError(f'Local edit protection failed: {refusal.stderr}')
    drift = sorted(key for key in original.keys() | packaged.keys()
                    if original.get(key) != packaged.get(key))
    summary = (f"Verified {' -> '.join(cycle)} without --force, including local edit protection. "
                f"Compared {len(packaged)} distributed files with Git and found {len(drift)} differing paths.")
    print(summary, flush=True)
    if os.environ.get('GITHUB_STEP_SUMMARY'):
        with open(os.environ['GITHUB_STEP_SUMMARY'], 'a', encoding='utf-8') as stream:
            print(summary, file=stream)
    if drift:
        print('\n'.join(drift), flush=True)
        if not preview:
            raise AssertionError('Distributed DB must match the tracked Git snapshot')


if __name__ == '__main__':
    main()
