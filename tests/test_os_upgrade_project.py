import json
import os
import shutil
import stat
import subprocess
import tempfile
import unittest

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
UPGRADE_SCRIPT = os.path.join(REPO_ROOT, "os-upgrade-project")
INSTALL_HOOKS_SCRIPT = os.path.join(REPO_ROOT, "scripts", "install-git-hooks.sh")
VAULT_INSTALL_HOOKS_SCRIPT = os.path.join(REPO_ROOT, "vault", "scripts", "install-git-hooks.sh")
VAULT_KNOWLEDGE_DIR = os.path.join(REPO_ROOT, "vault", ".agents", "specs", "knowledge")


def _read_bytes(path):
    with open(path, "rb") as fh:
        return fh.read()


def _write_bytes(path, data, mode=None):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "wb") as fh:
        fh.write(data)
    if mode is not None:
        os.chmod(path, mode)


def _git_env():
    env = os.environ.copy()
    for var in ("GIT_DIR", "GIT_WORK_TREE", "GIT_INDEX_FILE"):
        env.pop(var, None)
    return env


def _git(cwd, *args):
    return subprocess.run(
        ["git", *args],
        cwd=cwd,
        env=_git_env(),
        capture_output=True,
        text=True,
        check=True,
    )


def _hook_state(repo_dir):
    hook_path = os.path.join(repo_dir, ".git", "hooks", "pre-commit")
    return _read_bytes(hook_path), os.stat(hook_path).st_mtime_ns


class TestOsUpgradeProject(unittest.TestCase):
    def setUp(self):
        self.tmp_home = self._mkdtemp(prefix="aos-home-")

    def _mkdtemp(self, prefix="aos-test-"):
        d = tempfile.mkdtemp(prefix=prefix)
        self.addCleanup(shutil.rmtree, d, True)
        return d

    def _run_upgrade(self, target, cwd, args=(), bin_path=None):
        env = _git_env()
        env["HOME"] = self.tmp_home
        cmd = ["bash", bin_path or UPGRADE_SCRIPT]
        if target is not None:
            cmd.append(target)
        cmd.extend(args)
        return subprocess.run(cmd, cwd=cwd, env=env, capture_output=True, text=True)

    def _run_install_hooks(self, cwd, args=()):
        env = _git_env()
        env["HOME"] = self.tmp_home
        return subprocess.run(
            ["bash", INSTALL_HOOKS_SCRIPT, *args],
            cwd=cwd,
            env=env,
            capture_output=True,
            text=True,
        )

    def _init_repo(self, name="repo", sentinel=None, initial_commit=False):
        path = os.path.join(self._mkdtemp(prefix=f"aos-{name}-"), name)
        os.makedirs(path, exist_ok=True)
        _git(path, "init")
        if initial_commit:
            _git(path, "config", "user.name", "Test User")
            _git(path, "config", "user.email", "test@example.com")
            _git(path, "commit", "--allow-empty", "-m", "init")
        if sentinel is not None:
            hook_path = os.path.join(path, ".git", "hooks", "pre-commit")
            _write_bytes(hook_path, sentinel, mode=0o755)
        return path

    def test_t1_drifted_publish_knowledge_and_guards_refreshed(self):
        target = self._mkdtemp()
        drifted_relpaths = [
            os.path.join("scripts", "publish_knowledge_to_vault.py"),
            os.path.join("scripts", "guard_confidential_gemini.py"),
            os.path.join("scripts", "guard_coordinator_pretool.py"),
            os.path.join("scripts", "install-git-hooks.sh"),
        ]
        for rel in drifted_relpaths:
            _write_bytes(os.path.join(target, rel), b"# drifted copy\n", mode=0o644)
        agent_guard = os.path.join(target, ".agents", "scripts", "guard_confidential_gemini.py")
        _write_bytes(agent_guard, b"# drifted agent guard\n", mode=0o644)

        res = self._run_upgrade(target, cwd=target)
        self.assertEqual(res.returncode, 0, res.stderr + res.stdout)

        for rel in drifted_relpaths:
            self.assertEqual(
                _read_bytes(os.path.join(target, rel)),
                _read_bytes(os.path.join(REPO_ROOT, rel)),
                f"{rel} was not refreshed to source bytes",
            )

        self.assertFalse(os.path.islink(agent_guard))
        st = os.stat(agent_guard)
        self.assertTrue(stat.S_ISREG(st.st_mode))
        self.assertTrue(bool(st.st_mode & 0o111))
        self.assertEqual(
            _read_bytes(agent_guard),
            _read_bytes(os.path.join(REPO_ROOT, "scripts", "guard_confidential_gemini.py")),
        )

    def test_cp_rn_preserves_other_existing_files(self):
        target = self._mkdtemp()
        custom_script = os.path.join(target, "scripts", "custom_local.sh")
        custom_script_bytes = b"#!/usr/bin/env bash\necho custom-local\n"
        _write_bytes(custom_script, custom_script_bytes, mode=0o755)

        modified_shipped = os.path.join(target, "scripts", "scan_confidential_leaks.py")
        modified_shipped_bytes = b"# local custom scan_confidential_leaks sentinel\n"
        _write_bytes(modified_shipped, modified_shipped_bytes, mode=0o755)

        custom_note = os.path.join(target, ".agents", "specs", "knowledge", "custom.md")
        custom_note_bytes = b"# Custom Knowledge Note\nkeep me\n"
        _write_bytes(custom_note, custom_note_bytes)

        knowledge_files = sorted(f for f in os.listdir(VAULT_KNOWLEDGE_DIR) if f.endswith(".md"))
        self.assertGreaterEqual(len(knowledge_files), 1)
        shipped_note_name = knowledge_files[0]
        modified_note = os.path.join(target, ".agents", "specs", "knowledge", shipped_note_name)
        modified_note_bytes = b"# Modified local copy of shipped note\n"
        _write_bytes(modified_note, modified_note_bytes)

        res = self._run_upgrade(target, cwd=target)
        self.assertEqual(res.returncode, 0, res.stderr + res.stdout)

        self.assertEqual(_read_bytes(custom_script), custom_script_bytes)
        self.assertEqual(_read_bytes(modified_shipped), modified_shipped_bytes)
        self.assertEqual(_read_bytes(custom_note), custom_note_bytes)
        self.assertEqual(_read_bytes(modified_note), modified_note_bytes)

    def test_hooks_json_merge_and_claude_settings_preservation(self):
        target = self._mkdtemp()
        custom_hook = {"Stop": [{"type": "command", "command": "echo keep"}]}
        custom_sync = {"SessionStart": [{"type": "command", "command": "echo custom-sync"}]}
        initial_hooks = {"my-custom-hook": custom_hook, "distributed-sync": custom_sync}
        hooks_paths = [
            os.path.join(target, ".agents", "hooks.json"),
            os.path.join(target, ".gemini", "hooks.json"),
            os.path.join(target, ".antigravity", "hooks.json"),
        ]
        for hp in hooks_paths:
            _write_bytes(hp, (json.dumps(initial_hooks, indent=2) + "\n").encode("utf-8"))

        claude_settings = os.path.join(target, ".claude", "settings.json")
        claude_bytes = b'{"customSetting": true}\n'
        _write_bytes(claude_settings, claude_bytes)

        res = self._run_upgrade(target, cwd=target)
        self.assertEqual(res.returncode, 0, res.stderr + res.stdout)

        for hp in hooks_paths:
            cfg = json.loads(_read_bytes(hp).decode("utf-8"))
            self.assertEqual(cfg["my-custom-hook"], custom_hook)
            self.assertEqual(cfg["distributed-sync"], custom_sync)
            self.assertIn("guard-confidential-gemini", cfg)
            self.assertIn("guard-coordinator", cfg)
            self.assertFalse(os.path.exists(hp + ".bak"))

        self.assertEqual(_read_bytes(claude_settings), claude_bytes)

        res_refresh = self._run_upgrade(target, cwd=target, args=("--refresh-hooks",))
        self.assertEqual(res_refresh.returncode, 0, res_refresh.stderr + res_refresh.stdout)

        for hp in hooks_paths:
            cfg = json.loads(_read_bytes(hp).decode("utf-8"))
            self.assertEqual(cfg["my-custom-hook"], custom_hook)
            self.assertNotEqual(cfg["distributed-sync"], custom_sync)
            self.assertIn("SessionEnd", cfg["distributed-sync"])
            self.assertTrue(os.path.exists(hp + ".bak"))
            bak = json.loads(_read_bytes(hp + ".bak").decode("utf-8"))
            self.assertEqual(bak["my-custom-hook"], custom_hook)
            self.assertEqual(bak["distributed-sync"], custom_sync)

        fresh_target = self._mkdtemp()
        res_fresh = self._run_upgrade(fresh_target, cwd=fresh_target)
        self.assertEqual(res_fresh.returncode, 0, res_fresh.stderr + res_fresh.stdout)
        fresh_settings_path = os.path.join(fresh_target, ".claude", "settings.json")
        self.assertTrue(os.path.isfile(fresh_settings_path))
        raw = _read_bytes(fresh_settings_path).decode("utf-8")
        self.assertIn("Swarm: re-grounding", raw)
        parsed = json.loads(raw)
        self.assertIn("PreToolUse", parsed["hooks"])
        self.assertIn("UserPromptSubmit", parsed["hooks"])

    def test_distributor_guard_refuses_upgrade(self):
        fake_dist = self._mkdtemp()
        _write_bytes(os.path.join(fake_dist, "INSTALL.sh"), b"#!/bin/bash\n", mode=0o755)
        os.makedirs(os.path.join(fake_dist, "vault"))
        os.makedirs(os.path.join(fake_dist, "global_skills"))
        before = sorted(os.listdir(fake_dist))

        res = self._run_upgrade(fake_dist, cwd=fake_dist)
        self.assertNotEqual(res.returncode, 0)
        self.assertEqual(sorted(os.listdir(fake_dist)), before)

    def test_cwd_regression_caller_repo_untouched_and_target_git_installed(self):
        sentinel = b"#!/usr/bin/env bash\n# caller sentinel\n"
        caller = self._init_repo("caller", sentinel=sentinel)
        target = self._init_repo("target")
        caller_before = _hook_state(caller)

        res = self._run_upgrade(target, cwd=caller)
        self.assertEqual(res.returncode, 0, res.stderr + res.stdout)
        self.assertEqual(_hook_state(caller), caller_before)

        target_hook = os.path.join(target, ".git", "hooks", "pre-commit")
        self.assertTrue(os.path.isfile(target_hook))
        self.assertTrue(bool(os.stat(target_hook).st_mode & 0o111))
        self.assertIn(b"check_coordinator_role.sh", _read_bytes(target_hook))

        res_idem = self._run_upgrade(None, cwd=target)
        self.assertEqual(res_idem.returncode, 0, res_idem.stderr + res_idem.stdout)
        self.assertEqual(_hook_state(caller), caller_before)
        self.assertTrue(os.path.isfile(target_hook))
        self.assertTrue(bool(os.stat(target_hook).st_mode & 0o111))
        self.assertIn(b"check_coordinator_role.sh", _read_bytes(target_hook))

    def test_cwd_regression_non_git_target_from_caller_repo(self):
        sentinel = b"#!/usr/bin/env bash\n# caller sentinel\n"
        caller = self._init_repo("caller", sentinel=sentinel)
        target = self._mkdtemp(prefix="aos-nongit-")
        caller_before = _hook_state(caller)

        res = self._run_upgrade(target, cwd=caller)
        self.assertEqual(res.returncode, 0, res.stderr + res.stdout)
        self.assertEqual(_hook_state(caller), caller_before)
        self.assertFalse(os.path.exists(os.path.join(target, ".git")))

    def test_cwd_regression_non_git_subdir_inside_parent_repo(self):
        sentinel = b"#!/usr/bin/env bash\n# parent sentinel\n"
        parent = self._init_repo("parent", sentinel=sentinel)
        sub = os.path.join(parent, "tmp", "sub")
        os.makedirs(sub)
        parent_before = _hook_state(parent)

        res_from_parent = self._run_upgrade(sub, cwd=parent)
        self.assertEqual(res_from_parent.returncode, 0, res_from_parent.stderr + res_from_parent.stdout)
        self.assertEqual(_hook_state(parent), parent_before)
        self.assertFalse(os.path.exists(os.path.join(sub, ".git")))

        res_from_sub = self._run_upgrade(sub, cwd=sub)
        self.assertEqual(res_from_sub.returncode, 0, res_from_sub.stderr + res_from_sub.stdout)
        self.assertEqual(_hook_state(parent), parent_before)
        self.assertFalse(os.path.exists(os.path.join(sub, ".git")))

    def test_cwd_regression_linked_worktree_does_not_clobber_main_repo(self):
        sentinel = b"#!/usr/bin/env bash\n# main sentinel\n"
        main_repo = self._init_repo("main", sentinel=sentinel, initial_commit=True)
        wt_path = os.path.join(self._mkdtemp(prefix="aos-wt-"), "wt")
        _git(main_repo, "worktree", "add", wt_path, "-b", "wt-branch")
        self.assertTrue(os.path.isfile(os.path.join(wt_path, ".git")))
        main_before = _hook_state(main_repo)

        res_from_main = self._run_upgrade(wt_path, cwd=main_repo)
        self.assertEqual(res_from_main.returncode, 0, res_from_main.stderr + res_from_main.stdout)
        self.assertEqual(_hook_state(main_repo), main_before)

        res_from_wt = self._run_upgrade(wt_path, cwd=wt_path)
        self.assertEqual(res_from_wt.returncode, 0, res_from_wt.stderr + res_from_wt.stdout)
        self.assertEqual(_hook_state(main_repo), main_before)
        self.assertTrue(os.path.isfile(os.path.join(wt_path, ".git")))

    def test_install_git_hooks_direct_and_mirror_sync(self):
        self.assertEqual(_read_bytes(INSTALL_HOOKS_SCRIPT), _read_bytes(VAULT_INSTALL_HOOKS_SCRIPT))
        self.assertTrue(bool(os.stat(INSTALL_HOOKS_SCRIPT).st_mode & 0o111))
        self.assertTrue(bool(os.stat(VAULT_INSTALL_HOOKS_SCRIPT).st_mode & 0o111))

        sentinel = b"#!/usr/bin/env bash\n# caller sentinel\n"
        caller = self._init_repo("caller", sentinel=sentinel)
        target = self._init_repo("target")
        caller_before = _hook_state(caller)

        res_arg = self._run_install_hooks(cwd=caller, args=(target,))
        self.assertEqual(res_arg.returncode, 0, res_arg.stderr + res_arg.stdout)
        self.assertEqual(_hook_state(caller), caller_before)
        target_hook = os.path.join(target, ".git", "hooks", "pre-commit")
        self.assertTrue(os.path.isfile(target_hook))
        self.assertIn(b"check_coordinator_role.sh", _read_bytes(target_hook))

        sub = os.path.join(caller, "tmp", "sub")
        os.makedirs(sub)
        res_sub = self._run_install_hooks(cwd=caller, args=(sub,))
        self.assertEqual(res_sub.returncode, 0, res_sub.stderr + res_sub.stdout)
        self.assertEqual(_hook_state(caller), caller_before)

        target_noarg = self._init_repo("target-noarg")
        res_noarg = self._run_install_hooks(cwd=target_noarg)
        self.assertEqual(res_noarg.returncode, 0, res_noarg.stderr + res_noarg.stdout)
        noarg_hook = os.path.join(target_noarg, ".git", "hooks", "pre-commit")
        self.assertTrue(os.path.isfile(noarg_hook))
        self.assertIn(b"check_coordinator_role.sh", _read_bytes(noarg_hook))

        plain = self._mkdtemp(prefix="aos-plain-")
        res_plain = self._run_install_hooks(cwd=plain)
        self.assertEqual(res_plain.returncode, 0, res_plain.stderr + res_plain.stdout)
        self.assertFalse(os.path.exists(os.path.join(plain, ".git")))

    def test_symlink_invocation_resolves_real_repo_root(self):
        tmp_bin = self._mkdtemp(prefix="aos-bin-")
        sym = os.path.join(tmp_bin, "os-upgrade-project")
        os.symlink(UPGRADE_SCRIPT, sym)

        target = self._mkdtemp()
        pkv = os.path.join(target, "scripts", "publish_knowledge_to_vault.py")
        _write_bytes(pkv, b"# drifted copy via symlink test\n", mode=0o644)

        res = self._run_upgrade(target, cwd=target, bin_path=sym)
        self.assertEqual(res.returncode, 0, res.stderr + res.stdout)
        self.assertEqual(
            _read_bytes(pkv),
            _read_bytes(os.path.join(REPO_ROOT, "scripts", "publish_knowledge_to_vault.py")),
        )
        hooks_path = os.path.join(target, ".agents", "hooks.json")
        self.assertTrue(os.path.isfile(hooks_path))
        cfg = json.loads(_read_bytes(hooks_path).decode("utf-8"))
        self.assertIn("guard-confidential-gemini", cfg)
        self.assertIn("guard-coordinator", cfg)

    def test_gitattributes_migration_removes_task_md_union(self):
        target = self._mkdtemp()
        gitattr = os.path.join(target, ".gitattributes")
        _write_bytes(
            gitattr,
            b"* text=auto\ntask.md merge=union\n.agents/task.md merge=union\n",
        )

        res1 = self._run_upgrade(target, cwd=target)
        self.assertEqual(res1.returncode, 0, res1.stderr + res1.stdout)
        lines = _read_bytes(gitattr).decode("utf-8").splitlines()
        self.assertIn("* text=auto", lines)
        self.assertIn("MEMORY.md merge=union", lines)
        self.assertIn(".agents/MEMORY.md merge=union", lines)
        self.assertNotIn("task.md merge=union", lines)
        self.assertNotIn(".agents/task.md merge=union", lines)

        before = (_read_bytes(gitattr), os.stat(gitattr).st_mtime_ns)
        res2 = self._run_upgrade(target, cwd=target)
        self.assertEqual(res2.returncode, 0, res2.stderr + res2.stdout)
        self.assertEqual((_read_bytes(gitattr), os.stat(gitattr).st_mtime_ns), before)


if __name__ == "__main__":
    unittest.main()
