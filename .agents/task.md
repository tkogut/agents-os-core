# Task Backlog: Hook Branch Safety & Main/Master Protection (AGENTS-OS v7.1 Swarm)
Branch: `fix/hook-branch-protection`
Worktree: `tmp/worktrees/fix/hook-branch-protection`

---

## 📋 Ticket Overview & Implementation Roadmap

- [x] **H1: Protected Branch Guard in Lifecycle Hooks**
  - **Description**: Zabezpieczenie hooków SessionEnd / Stop przed automatycznym pushem i commitem na gałęziach `main`/`master`.
  - **Target**: `vault/.agents/hooks.json`, `.agents/hooks.json`, `os-upgrade-project`, `docs/API.md`, `CHANGELOG.md`
  - **Status**: COMPLETE

- [x] **H2: E2E Test Suite & Handshake Verification**
  - **Description**: Uruchomienie `execution/test_bootstrap.sh`, wygenerowanie i walidacja Builder Handshake.
  - **Status**: COMPLETE

- [x] **T1: Test `os-upgrade-project` na katalogu tymczasowym** (dopisane 2026-12-22)
  - **Description**: Skrypt nie ma testu. Najpierw PRZECZYTAĆ go pod kątem skutków ubocznych (zapisy poza katalogiem docelowym: `~/.antigravity`, `$HOME`, `hooks.json`, `git config`, instalacja hooków, `sudo`, sieć), potem napisać test na katalogu tymczasowym jako celu. Scenariusz obowiązkowy: rozjechana kopia `scripts/publish_knowledge_to_vault.py` w projekcie zostaje nadpisana wersją źródłową (pętla odświeżania, krok 3/7, commit z 2026-12-22). Dodatkowo: strażnicy odświeżani, `cp -rn` nie nadpisuje innych plików. Nie uruchamiać skryptu na prawdziwym projekcie.
  - **Result**: Dodano `tests/test_os_upgrade_project.py` (11 testów w pełni izolowanych na `tempfile` + izolowane `HOME` bez `GIT_*`). Naprawiono 3 błędy: B1 (`os-upgrade-project` + `scripts/install-git-hooks.sh` i lustro `vault/scripts/install-git-hooks.sh` — walidacja własnego korzenia repozytorium git zamiast CWD i ochrona linked worktree), B2 (odświeżanie `install-git-hooks.sh` w pętli strażników), B3 (`realpath "${BASH_SOURCE[0]}"` przy uruchomieniu przez symlink + fallback `MERGE_HOOKS` na `VAULT_DIR`).
  - **Status**: COMPLETE
