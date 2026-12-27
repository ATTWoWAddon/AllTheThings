"""Exercise the native hook manager offline, including real linked checkouts."""

import hashlib
import shutil
import subprocess
import unittest

from test_install_hook import OfflineRepository
from verify_distribution import native_client


class HookUpdateTests(OfflineRepository):
    def setUp(self):
        super().setUp()
        self.source = self.repo / ".contrib/db-sync"
        self.runtime = self.repo / ".git/att-db-sync"
        self.selection = self.runtime / "active-client"
        self.handler = self.runtime / "hooks/post-checkout"
        self.tools = self.base / "reviewed tools"
        shutil.copytree(self.source, self.tools)
        # Give the second copy a visible behavior change on both launch paths.
        # A new ID alone would not prove that the running client changed.
        for name in ("sync-db.sh", "sync-db.ps1"):
            path = self.tools / name
            path.write_bytes(path.read_bytes().replace(b"Default: try", b"Updated client: try"))

    def invoke(self, *args, src=None, cwd=None, expected=0):
        result = subprocess.run(
            [*native_client(src or self.source), *args], cwd=cwd or self.repo, env=self.env,
            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
        )
        self.assertEqual(result.returncode, expected, result.stdout)
        return result.stdout

    def selected(self):
        return self.selection.read_text(encoding="ascii").splitlines()

    @staticmethod
    def client_key(directory, marker):
        files = ("fetch-db.sh", "install-hook.sh", "sync-db.cmd",
                "sync-db.ps1", "sync-db.sh", "cache-db.sh")
        records = hashlib.sha256()
        for name in files:
            digest = hashlib.sha256((directory / name).read_bytes()).hexdigest()
            records.update(f"{digest} {marker}{name}\n".encode("ascii"))
        return "sha256-" + records.hexdigest()

    def test_platform_independent_fingerprint_and_previous_unix_install(self):
        self.invoke("--install-hook")
        canonical = self.client_key(self.source, "*")
        self.assertEqual(self.selected(), [canonical, ""])
        # Recreate the pre-fix Unix selection even on a Windows runner.
        legacy = self.client_key(self.source, " ")
        clients = self.runtime / "clients"
        (clients / canonical).rename(clients / legacy)
        self.selection.write_bytes(f"{legacy}\n\n".encode("ascii"))
        self.invoke("--update-hook", src=self.tools)
        updated = self.client_key(self.tools, "*")
        self.assertEqual(self.selected(), [updated, legacy])
        self.invoke("--rollback-hook", src=self.tools)
        self.assertEqual(self.selected(), [legacy, updated])
        self.assertNotIn("Updated client", self.invoke("--help", src=self.runtime))
        self.invoke("--check-hook")
        self.invoke("--update-hook")
        self.assertEqual(self.selected(), [legacy, updated])

    def test_first_check_is_read_only_and_commands_are_exclusive(self):
        self.assertIn("install-hook", self.invoke("--check-hook", expected=2))
        for args in (
            ("--update-hook",), ("--rollback-hook",), ("--update-hook", "--install-hook"),
            ("--force", "--install-hook"), ("--rollback-hook", "--source", "repo"),
        ):
            with self.subTest(args=args):
                self.invoke(*args, expected=1)
        self.assertFalse(self.runtime.exists())
        self.assertFalse((self.repo / ".git/att-db-sync.json").exists())
        self.invoke("--install-hook")
        self.assertIn("matches", self.invoke("--check-hook"))
        before = self.selection.read_bytes()
        self.assertIn("No previous", self.invoke("--rollback-hook", expected=1))
        self.assertEqual(self.selection.read_bytes(), before)

    def test_compare_update_repeat_and_offline_rollback_run_the_selected_client(self):
        self.invoke("--install-hook")
        first, previous = self.selected()
        self.assertEqual(previous, "")
        self.assertIn("differs", self.invoke("--check-hook", src=self.tools, expected=2))
        self.assertEqual(self.selected(), [first, ""])
        self.invoke("--update-hook", src=self.tools)
        second, previous = self.selected()
        self.assertNotEqual(first, second)
        self.assertEqual(previous, first)
        self.invoke("--check-hook", src=self.tools)
        self.assertIn("Updated client", self.invoke("--help", src=self.runtime))
        for action in ("--install-hook", "--update-hook"):
            self.invoke(action, src=self.tools)
            self.assertEqual(self.selected(), [second, first])
        shutil.rmtree(self.tools)
        self.invoke("--rollback-hook", src=self.runtime)
        self.assertEqual(self.selected(), [first, second])
        self.assertNotIn("Updated client", self.invoke("--help", src=self.runtime))
        self.invoke("--check-hook")
        self.invoke("--rollback-hook")
        self.assertIn("Updated client", self.invoke("--help", src=self.runtime))
        self.assertEqual(self.selected(), [second, first])
        self.assertFalse((self.repo / ".git/att-db-sync.json").exists())

    def test_other_clone_can_update_a_historical_worktree_without_touching_any_db(self):
        self.invoke("--install-hook")
        self.invoke("--source", "release")
        linked = self.base / "historical checkout"
        self.git("worktree", "add", "-q", "--detach", str(linked), self.old)
        self.assertFalse((linked / ".contrib/db-sync").exists())

        def snapshot():
            result = {}
            for checkout, sha in ((self.repo, self.current), (linked, self.old)):
                stamp = self.assert_installed_release(checkout, sha)
                cache = stamp.parent / "att-db-sync/last-good"
                for path in (stamp, cache / "record.json", cache / "db.zip"):
                    result[path] = (path.read_bytes(), path.stat().st_mtime_ns)
            return result

        before = snapshot()
        self.invoke("--update-hook", src=self.tools, cwd=linked)
        self.assertIn("Updated client", self.invoke("--help", src=self.runtime))
        self.assertEqual(snapshot(), before)
        self.invoke("--rollback-hook", src=self.runtime, cwd=linked)
        self.invoke("--check-hook", cwd=linked)
        self.assertEqual(snapshot(), before)
        self.git("switch", "-q", "--detach", self.current, cwd=linked)
        self.assert_installed_release(linked, self.current)
        self.assert_installed_release(self.repo, self.current)

    def test_partial_source_lock_and_local_hook_edits_preserve_the_installation(self):
        self.invoke("--install-hook")
        before = self.selection.read_bytes()
        lock = self.runtime / ".hook-update"
        lock.mkdir()
        self.assertIn("lock", self.invoke("--update-hook", src=self.tools, expected=1))
        lock.rmdir()
        (self.tools / "cache-db.sh").unlink()
        self.assertIn("Incomplete", self.invoke("--update-hook", src=self.tools, expected=1))
        self.assertFalse(lock.exists())
        self.invoke("--check-hook")
        custom = self.handler.read_bytes() + b"\n# Local checkout hook customization\n"
        self.handler.write_bytes(custom)
        for action in ("--check-hook", "--install-hook", "--update-hook", "--rollback-hook"):
            self.invoke(action, expected=1)
            self.assertEqual(self.handler.read_bytes(), custom)
            self.assertEqual(self.selection.read_bytes(), before)
        self.assertFalse(lock.exists())

    def test_updates_preserve_custom_hook_configuration(self):
        self.invoke("--install-hook")
        self.git("config", "core.hooksPath", "local hooks")
        self.invoke("--update-hook", src=self.tools)
        self.assertIn("custom post-checkout", self.invoke("--check-hook", src=self.tools))
        self.invoke("--rollback-hook")
        self.assertEqual(self.git("config", "core.hooksPath"), "local hooks")

    def test_damaged_snapshots_are_never_activated(self):
        self.invoke("--install-hook")
        self.invoke("--update-hook", src=self.tools)
        active, previous = self.selected()
        clients = self.runtime / "clients"
        backup = clients / previous / "sync-db.sh"
        original = backup.read_bytes()
        backup.write_bytes(original + b"# corruption\n")
        self.assertIn("Rollback unavailable", self.invoke("--check-hook", src=self.tools))
        self.assertIn("verification", self.invoke("--rollback-hook", expected=1))
        self.assertEqual(self.selected(), [active, previous])
        self.assertIn("Updated client", self.invoke("--help", src=self.runtime))
        backup.write_bytes(original)
        (clients / active / "fetch-db.sh").unlink()
        self.assertIn("verification", self.invoke("--check-hook", src=self.tools, expected=1))
        self.invoke("--rollback-hook")
        self.assertEqual(self.selected(), [previous, ""])
        self.invoke("--check-hook")
        self.invoke("--rollback-hook", expected=1)

    def test_malformed_selection_never_becomes_a_path(self):
        self.invoke("--install-hook")
        active, _ = self.selected()
        for data in ("../checkout\n\n", f"{active}\n../checkout\n", f"{active}\n\nextra\n"):
            self.selection.write_bytes(data.encode())
            self.invoke("--rollback-hook", expected=1)
            self.invoke("--update-hook", src=self.tools, expected=1)
            self.assertEqual(self.selection.read_bytes(), data.encode())

    def test_same_bytes_behind_a_symlink_cannot_become_a_client(self):
        self.invoke("--install-hook")
        self.invoke("--update-hook", src=self.tools)
        before = self.selection.read_bytes()
        active, previous = self.selected()
        backup = self.runtime / "clients" / previous / "sync-db.sh"
        backup.unlink()
        try:
            backup.symlink_to(self.source / "sync-db.sh")
        except OSError as error:
            self.skipTest(f"Cannot create a symbolic link here: {error}")
        self.invoke("--rollback-hook", expected=1)
        self.assertEqual(self.selected(), [active, previous])
        self.selection.rename(self.base / "outside")
        self.selection.symlink_to(self.base / "outside")
        self.invoke("--update-hook", expected=1)
        self.assertEqual((self.base / "outside").read_bytes(), before)

    def test_rollback_restores_the_handler_expected_by_the_selected_client(self):
        # Simulate the last six-file release before handlers passed Git's
        # old HEAD. Its manager only accepts the original handler bytes.
        launcher = self.source / "sync-db.sh"
        launcher.write_bytes(launcher.read_bytes().replace(b"ATT_DB_CHECKOUT_FROM", b"UNUSED_OLD_HEAD"))
        self.invoke("--install-hook")
        current = self.handler.read_bytes()
        previous = current.replace(b'export ATT_DB_CHECKOUT_FROM="$1"\n', b'')
        self.assertNotEqual(current, previous)
        self.handler.write_bytes(previous)
        self.invoke("--update-hook", src=self.tools)
        self.assertEqual(self.handler.read_bytes(), current)
        self.invoke("--rollback-hook", src=self.tools)
        self.assertEqual(self.handler.read_bytes(), previous)
        self.invoke("--source", "repo", src=self.runtime)
        self.invoke("--rollback-hook", src=self.tools)
        self.assertEqual(self.handler.read_bytes(), current)
        self.invoke("--check-hook", src=self.tools)

    def test_failed_update_commit_keeps_both_existing_versions(self):
        self.invoke("--install-hook")
        self.invoke("--update-hook", src=self.tools)
        before = self.selection.read_bytes()
        # A failed selector rename must undo an upgrade of the managed
        # post-checkout handler as well as preserve both client versions.
        older = self.handler.read_bytes().replace(b'export ATT_DB_CHECKOUT_FROM="$1"\n', b'')
        self.handler.write_bytes(older)
        # Refuse just the final rename. The new snapshot can be fully staged
        # without becoming visible to a checkout through the installed launchers.
        with (self.source / "install-hook.sh").open("ab") as script:
            script.write(
                b'\nmv() {\n'
                b'    if [[ $* = *"/att-db-sync/active-client" ]]; then return 1; fi\n'
                b'    command mv "$@"\n}\n'
            )
        self.invoke("--update-hook", expected=1)
        self.assertEqual(self.selection.read_bytes(), before)
        self.assertEqual(self.handler.read_bytes(), older)
        self.assertIn("Updated client", self.invoke("--help", src=self.runtime))
        self.invoke("--rollback-hook", src=self.tools)
        self.assertNotIn("Updated client", self.invoke("--help", src=self.runtime))

    def make_flat_install(self, *, pre_cache=False):
        # Flat installations predate the version selector. Some already
        # sourced cache-db.sh, while earlier versions had no cache at all.
        self.handler.parent.mkdir(parents=True)
        self.handler.write_bytes(
            b'#!/bin/sh\n# AllTheThings DB sync\n[ "$3" = 1 ] || exit 0\n'
            b'/bin/bash "$(dirname "$0")/../sync-db.sh" || :\n'
        )
        self.handler.chmod(0o755)
        self.git("config", "core.hooksPath", self.handler.parent.as_posix())
        for name in ("fetch-db.sh", "install-hook.sh", "sync-db.cmd", "sync-db.ps1", "sync-db.sh"):
            shutil.copy2(self.source / name, self.runtime / name)
        if pre_cache:
            launcher = self.runtime / "sync-db.sh"
            # Model the old five-file client without bundling another copy
            # of its source. The actual Git restore path must remain usable.
            launcher.write_bytes(launcher.read_bytes().replace(
                b'source "$script_dir/cache-db.sh"',
                b'verify_db_cache() { return 1; }\nsave_db_cache() { :; }',
            ))
        else:
            shutil.copy2(self.source / "cache-db.sh", self.runtime / "cache-db.sh")

    def test_missing_cache_dependency_cannot_be_saved_for_rollback(self):
        self.make_flat_install()
        (self.runtime / "cache-db.sh").unlink()
        original = {p: p.read_bytes() for p in self.runtime.rglob("*") if p.is_file()}
        for option in ("--check-hook", "--update-hook", "--install-hook"):
            self.assertIn("Incomplete", self.invoke(option, src=self.tools, expected=1))
            self.assertEqual({p: p.read_bytes() for p in self.runtime.rglob("*") if p.is_file()}, original)

    def test_upgrade_preserves_a_pre_cache_client_for_rollback(self):
        self.make_flat_install(pre_cache=True)
        self.invoke("--check-hook", expected=2)
        self.invoke("--update-hook", src=self.tools)
        self.assertIn("Updated client", self.invoke("--help", src=self.runtime))
        self.invoke("--source", "release", src=self.runtime)
        self.assert_installed_release(self.repo, self.current)
        self.invoke("--rollback-hook")
        active, _ = self.selected()
        self.assertFalse((self.runtime / "clients" / active / "cache-db.sh").exists())
        self.assertNotIn("Updated client", self.invoke("--help", src=self.runtime))
        self.invoke("--source", "repo", src=self.runtime)
        self.assertEqual((self.repo / "db/common.lua").read_bytes(), b"tracked common\n")
        self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")

    def test_failed_launcher_migration_restores_the_old_client(self):
        self.make_flat_install()
        originals = {p: p.read_bytes() for p in self.runtime.rglob("*") if p.is_file()}
        # Fail the second bootstrap replacement after the first has succeeded.
        # Stubbing the shell function works on Git for Windows as well as Unix.
        with (self.tools / "install-hook.sh").open("ab") as script:
            script.write(
                b'\nmv() {\n'
                b'    if [[ $* = *"/att-db-sync/sync-db.ps1" ]]; then return 1; fi\n'
                b'    command mv "$@"\n}\n'
            )
        self.invoke("--update-hook", src=self.tools, expected=1)
        self.assertFalse(self.selection.exists())
        self.assertFalse((self.runtime / ".hook-update").exists())
        self.assertEqual({p: p.read_bytes() for p in originals}, originals)
        self.invoke("--update-hook")
        self.invoke("--check-hook")


if __name__ == "__main__":
    unittest.main()
