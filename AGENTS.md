# 🤖 AGENTS.md — System Instructions & Task Routing

> **Instrukcja dla Agentów:** Przeczytaj ten plik przed rozpoczęciem wykonywania jakiegokolwiek zadania. Zawiera on tabele routingu intencji, podział ról w Swarm Triad oraz żelazne zasady wytwarzania oprogramowania w projekcie.

## Overview

AGENTS-OS v7.1 is a coordination, knowledge-integration and containerization framework for AI agent swarms (Antigravity IDE, Claude Code, Cursor, Zed). It provides architectural rigor via the async **Swarm Triad** model (Coordinator / Builder / Auditor), conflict-free distributed state sync across machines (Laptop WSL, VPS, Desktop) through `.agents/MEMORY.md` and `.agents/task.md`, hardware-gated Second Brain access (`sejf-tk`) with RODO/DPA compliance boundaries, and dynamic skill-library distribution to downstream projects via `os-init`, `os-upgrade-project`, and `os-add-skill`. This repo is itself the framework's source — changes here propagate outward to every project that bootstraps from it.

---

## 👥 Podział Ról w Architekturze Swarm Triad

1. **Coordinator (Gemini 4 Argon / Gemini 3.8 Flash Medium / Antigravity):** Planowanie, routing zadań, analiza backlogu `task.md` oraz zrzut stanu pamięci (`.agents/MEMORY.md`, `.agents/task.md`). NIE edytuje kodu aplikacyjnego/produkcyjnego poza `tmp/worktrees/`.
2. **Builder (Gemini 3.1 Pro / Claude 3.7 / Claude Opus 5.5 / Claude Code / Antigravity / Cursor):** Implementacja kodu, tworzenie testów, lokalne walidacje, atomowe commity w izolowanym środowisku worktree (`tmp/worktrees/`).
3. **Auditor (Gemini 3.8 Flash Medium):** Linting, audyt bezpieczeństwa, weryfikacja logów, sprawdzanie kontraktów matematycznych/handshake oraz akceptacja PR przed scaleniem.

---

## 🧭 Tabela Routingu Zadań Open Mercato (Task Routing Table)

| Intencja / Cel Użytkownika | Wywoływany Skill (Entrypoint) | Zintegrowany ⛓️ Łańcuch Automatyczny | Rezultat (Artifact) |
| :--- | :--- | :--- | :--- |
| **Brak kodu / Dyskusja / Architektura** | `/om-brainstorm` | Analiza repo → Debata z challengerem → Rozstrzygnięcie | Brief zadaniowy / Decyzja architektoniczna |
| **Tworzenie Specyfikacji & Mockupów UI** | `/om-auto-write-spec` | `om-spec-writing` → `om-open-pr` → `om-prepare-test-env` | PR ze specyfikacją i zrzutami ekranu |
| **Szybkie / Zwykłe Zadanie (Task Brief)** | `/om-auto-create-pr` | Worktree → Build → Validation Gate → Auto-Review Loop | Zautomatyzowany, gotowy PR |
| **Długie / Złożone Zadanie (Wielokrokowe)** | `/om-auto-create-pr-loop` | Folder `.ai/runs/` → Commit co krok → Checkpoint co ~5 kroków | Odporny na `/clear` PR z historią |
| **Obsługa Zgłoszenia z Issue (Bug/Feature)** | `/om-auto-fix-issue` | • **Bug**: Triage → Root-Cause → Fix → PR<br />• **Feature**: Write Spec → Implement Spec | Gotowy PR ze zweryfikowaną poprawką lub funkcją |
| **Wdrożenie Gotowej Specyfikacji** | `/om-auto-implement-spec` | Read Spec → `om-auto-create-pr` → Review Loop → QA | Zweryfikowany PR z dowodami ze zrzutów UI |
| **Weryfikacja Interfejsu PWA/UI w Przeglądarce** | `/om-auto-qa-pr` | Boot App → Playwright/Agent-Browser → Screenshot QA | Raport Pass/Fail ze zrzutami na PR |
| **Prowadzenie & Dociąganie PR do Merge'a** | `/om-pr-autopilot` | Diagnoza stanu PR → Fix CI → Re-review → Base Merge | PR gotowy do zmerge'owania (Merge-Ready) |
| **Wydanie & Aktualizacja Changeloga** | `/om-auto-update-changelog` | Agregacja PR-ów → Dedykowany PR z plikiem CHANGELOG.md | Dokumentacja wydania z przypisaniem autorów |

---

## 🛡️ Żelazne Zasady Projektu (Core Governance Rules)

1. **Izolacja prac w Worktree (Worktree Mandate)**: Wszystkie zadania programistyczne wykonywane przez skille z prefiksem `om-auto-*` oraz rolę Builder MUSZĄ odbywać się w odizolowanych katalogach `tmp/worktrees/`. Nigdy nie commituj bezpośrednio do `master`/`main`.
2. **Bramka Walidacyjna (Validation Gate)**: Żaden PR nie może zostać otwarty ani zmergowany bez przejścia komend sprawdzających skonfigurowanych w `.ai/agentic.config.json` (`shellcheck scripts/*.sh`, `python3 -m py_compile scripts/*.py os-add-skill`, `python3 scripts/validate-handshakes.py`).
3. **Bramka Jakości QA (QA Gate Guard)**: Etykieta `needs-qa` wymaga do scalenia obecności etykiety `qa-approved` z podpisem człowieka lub weryfikacji ze skilla `/om-auto-qa-pr --self-qa-signoff`.
4. **Human-in-the-Loop Mandate (`/plan`, `/grill-me`)**: Automatyczne zatwierdzanie polityk stop hooks ("Always Proceed") jest ZABRONIONE. Wymagana jest bezpośrednia autoryzacja człowieka przez interaktywny modal lub czat przed wykonaniem planu.
5. **Dyscyplina dystrybutora (Blast Radius)**: To repozytorium jest **dystrybutorem** (`os-init`, `os-upgrade-project`, `os-add-skill`, `vault/`). Zmiany tutaj propagują się do wszystkich projektów potomnych. Traktuj wpływ zmian jako ogólnosystemowy.

---

## 🧭 Specyficzne Zasady Rdzenia Frameworka (Core Subsystems Routing)

| Gdy zadanie dotyczy… | Przeczytaj najpierw | Kluczowe reguły |
|---|---|---|
| Swarm role definitions, SDLC flow, commit discipline | `CLAUDE.md`, `SDLC.md` | Worktree-only implementation — never commit directly to `master`/`main`; atomic commits, Conventional Commits, ≤50-char subject |
| Swarm role isolation & PreToolUse gates | `scripts/guard_coordinator_pretool.py`, `.agents/hooks/claude-pre-tool-guard.sh`, `scripts/check_coordinator_role.sh` | Coordinator NEVER writes production code outside `tmp/worktrees/`; PreToolUse gate physically blocks `write_to_file` and `replace_file_content` in root; `/plan` mandates Builder subagent delegation. |
| Architectural planning & interview (`/plan`, `/grill-me`) | `SDLC.md`, `global_skills/grill-me/SKILL.md` | **Human-in-the-Loop Mandate**: Automated review policies ("Always Proceed" / stop hook auto-approval) MUST BE REJECTED. Explicit human confirmation (via `ask_question` modal or chat input) is required before executing. |
| Cross-machine state sync (`MEMORY.md` / `task.md`) | `.agents/MEMORY.md`, `.agents/task.md`, `.gitattributes` | `merge=union` belongs only on append-only files (`MEMORY.md`). Checklist files (`task.md`, `- [ ]`/`- [x]`) must NOT carry `merge=union` — it duplicates lines instead of resolving the conflict. |
| Lifecycle hooks (session start/end, stop, pre-compact) | `.claude/settings.json`, `.agents/hooks.json` | `.claude/settings.json` is what Claude Code actually reads. `.agents/hooks.json` is the Antigravity/Coordinator-side format. The two are not interchangeable and must be kept in sync by hand when hook logic changes. |
| Handshake protocol / swarm coordination artifacts | `scripts/generate-handshake.py`, `scripts/validate-handshakes.py`, `.agents/swarm/` | Real CLI signature: `--role {builder,auditor,coordinator} --conversation-id <uuid> --status {SUCCESS,FAILURE,PARTIAL} [--files] [--notes]`. `--task`/`--branch`/`--status complete` do not exist on this script — verify with `--help` before scripting a call. |
| Installer / bootstrap scripts (`os-init`, `os-init-claude`, `os-upgrade-project`, `os-add-skill`, `INSTALL.sh`) | `scripts/*`, `os-*`, `execution/test_bootstrap.sh` | Builder role must not open these for functional edits without Coordinator approval (`CLAUDE.md` §2.5). QA gate before any PR: `shellcheck scripts/*.sh`, `python3 -m py_compile scripts/*.py os-add-skill`, `python3 scripts/validate-handshakes.py` must all pass. |
| Skill library / distribution to downstream projects | `global_skills/`, `.claude/skills/`, `vault/`, `docs/SKILLS_ARCHITECTURE.md` | This repo is a **distributor**, not just an app: a change here propagates to every project that later runs `os-init` / `os-upgrade-project` / `os-add-skill`. Treat the blast radius as repository-wide, not file-local. |
| Claude Code slash commands | `.claude/commands/*.md` | Five core commands shipped today: `/worktree-init`, `/handshake`, `/qa-gate`, `/commit`, `/grill-me`. |
| om-* agent pipeline (PR review, issue triage, spec writing) | `.ai/agentic.config.json`, `.ai/trackers/github.md`, `.ai/browsers/agent-browser.md`, `SDLC.md` | `tracker=github`, `browser=agent-browser`, `qaGate=true`, full label taxonomy. This config block lives additively alongside the repo's own `project`/`pipeline`/`swarm`/`context`/`evaluator` keys in the same JSON file — the two schemas coexist by convention, not by a shared spec. |
| Second Brain & DPA Governance (`sejf-tk`, Gemini vs Claude) | `scripts/guard_confidential_gemini.py`, `scripts/publish_knowledge_to_vault.py`, `global_skills/second-brain/SKILL.md`, `global_skills/os-publish-knowledge/SKILL.md` | Gemini consumer (bez DPA) ma twardy zakaz dostępu do `confidential: true`, `Firma/`, `raw/notes/` oraz recursive search (przekierowanie do Claude Code). Prywatny cache ISO 27001 (`~/.cache/agents-os-core/`, 0700/0600) z sumą SHA-256. Zero full-disk probing (tylko config/env/default). Hierarchia ścieżki: parametr CLI -> `OBSIDIAN_VAULT_PATH` -> `.ai/agentic.config.json` -> wartość domyślna (`/mnt/c/Users/tkogut/Documents/sejf_tk`). Na innej maszynie (np. VPS, inny laptop bez domyślnej ścieżki WSL) WYMAGANE jest ustawienie zmiennej środowiskowej `OBSIDIAN_VAULT_PATH` lub wpisu w configu; brak ścieżki skutkuje natychmiastowym fail-closed (blokada bez skanowania dysku). Plik na ścieżce hooka (`.agents/scripts/guard_confidential_gemini.py`) musi być fizyczną kopią (nie symlinkiem) identyczną z `scripts/`. Bezpieczna publikacja z `.agents/specs/knowledge/` do `raw/notes` przez `publish_knowledge_to_vault.py` / `/os-publish-knowledge` (skan PII/sekretów, zakaz nadpisywania, automatyczny scaffolding INGEST z flagą `--ingest`). Strażnik jest zarejestrowany w `.gemini/hooks.json`, `.antigravity/hooks.json` i `.agents/hooks.json` (test: `tests/test_guard_confidential_gemini.py`, rejestracja i kopie). Gemini (bez DPA) czyta wyłącznie `index-public.md` (indeks bez stron poufnych, stempel 24 h); odczyt `index.md` i `wiki/overview.md` jest blokowany; `rg`/`ag`/`ack`/`git grep` po vaulcie traktowane jak wyszukiwanie rekurencyjne. Zakaz zapisu w vaulcie dla Gemini to polityka bez blokady technicznej. Claude Code i Claude Desktop (konto MIW Group, DPA): stała zgoda na czytanie stron poufnych (vault `AGENTS.md` pkt 6). Skaner `scripts/scan_confidential_leaks.py` (QA gate) wykrywa frazy kontrolne `CANARY-SB-` i wzorce sekretów w `.agents/MEMORY.md`, `.agents/task.md` i handshake'ach. |
| Środowisko CLI & Voice (Antigravity CLI / Claude CLI) | `INSTALL.sh`, `os-upgrade-project`, `~/.gemini/antigravity-cli/keybindings.json`, `~/.claude/settings.json`, `~/.claude/keybindings.json` | Antigravity CLI (`agy`): dyktowanie `Ctrl+Space` (toggle, zamiast `F5` przechwytywanego przez IDE), `altScreenMode: "always"` przez `/config`, WSLg audio (`PULSE_SERVER`, `RDPSource`, `sox`), czyszczenie osieroconych `agy --hub` (`PPID=1`). Claude CLI (`claude`): `/voice` (`hold` = przytrzymaj `Space`, `tap` = toggle), `~/.claude/settings.json` (`voice`, `language`), rebind `voice:pushToTalk` w `~/.claude/keybindings.json`, logowanie claude.ai, WSLg + `sox libsox-fmt-pulse`. |
| Tests | `execution/test_bootstrap.sh`, `scripts/validate-handshakes.py` | The bootstrap end-to-end test creates throwaway **public** GitHub repos as a side effect. If a run aborts mid-test, clean up manually — the default `gh` token has no `delete_repo` scope. |

---

## 🎙️ Środowisko CLI & Voice (Antigravity CLI vs Claude CLI)

Standard konfiguracji stanowiska WSL2/Linux, aby agenty na różnych maszynach pracowały na tym samym środowisku z identycznymi możliwościami (w tym dyktowaniem głosem).

### Antigravity CLI (`agy`)
- **Wymagane środowisko (baseline):**
  - `agy` (`1.5.30+`), `Python 3.12+` (`pytest`), `Node 24+` / `npm 11+`, `git`
  - Audio WSLg: `PULSE_SERVER=unix:/mnt/wslg/PulseServer`, źródło `RDPSource` (`pactl list short sources`), `sox`
  - Pluginy w `~/.gemini/config/plugins/`: `caveman`, `agents-os-local` (68 globalnych slash-komend generowanych przez `INSTALL.sh` / `scripts/generate_commands.py`)
- **Dyktowanie głosem (`voice.start_dictation`):**
  - Domyślny klawisz `F5` jest przechwytywany przez VS Code / Antigravity IDE (*Start Debugging*). Standard harnessu mapuje dyktowanie na **`Ctrl + Space`** w `~/.gemini/antigravity-cli/keybindings.json` (konfigurowane przez `INSTALL.sh` i `os-upgrade-project`):
    ```json
    {
      "voice.start_dictation": ["ctrl+space"]
    }
    ```
  - **Obsługa (tryb toggle — nie przytrzymywać klawisza):** raz `Ctrl + Space` → start nagrywania; `Enter` lub ponownie `Ctrl + Space` → stop i wstawienie tekstu do promptu; `Esc` → anulowanie.
  - **Rozmowa Live:** `/voice live` lub `F6` (start / przełączenie wyciszenia; dedykowane wyciszenie: `Shift + F6`, koniec: `F7`).
- **Renderowanie TUI bez mrugania w terminalu IDE:**
  - W `/config` ustaw **Rendering Mode** (`altScreenMode`) na **`always`** (alternate screen). Plik `~/.gemini/antigravity-cli/settings.json` jest chroniony granicą systemu — zmianę wykonuje użytkownik przez `/config`.
- **Troubleshooting głosu (WSL / IDE):**
  - Błąd `another session on this account is already using voice input`: sprawdź `ps -ef | grep agy` pod kątem osieroconych procesów `agy --hub` (`PPID=1`), ubij je po potwierdzeniu użytkownika; jeśli blokada nie znika → `/logout` i ponowne logowanie (odnawia uprawnienia OAuth do transkrypcji).
  - Błąd mrugania / przeskakiwania linii przy `Connecting...`: upewnij się, że nie przytrzymujesz `Ctrl + Space` (autorepeat) oraz że `altScreenMode` to `always`.

### Claude Code CLI (`claude`)
- **Wymagane środowisko (baseline):**
  - `claude` zalogowany kontem **claude.ai** (`/login`). Dyktowanie nie działa przy `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, `apiKeyHelper` ani przez Bedrock / Vertex / Foundry — te zmienne nadpisują logowanie claude.ai, usuń je ze środowiska sesji.
  - Lokalny mikrofon: dyktowanie **nie działa** w sesji SSH, w sesjach chmurowych ani w VS Code Remote / Dev Container / Codespaces.
  - WSL: wymagany **WSL2 z WSLg** (gniazdo `/mnt/wslg/PulseServer`, `PULSE_SERVER=unix:/mnt/wslg/PulseServer`). WSL1 nieobsługiwany — uruchom Claude Code natywnie w Windows.
  - Nagrywanie: wbudowany moduł natywny; na Linux/WSL zapasowo `rec` (SoX) lub `arecord` (ALSA). Na WSL: `sudo apt install sox libsox-fmt-pulse` (sam `sox` instaluje tylko backend ALSA, który w WSL nie działa — brak `/dev/snd`).
- **Aktywacja:** w sesji `claude` wpisz `/voice` (przełącza i sprawdza mikrofon) albo `/voice hold` | `/voice tap` | `/voice off`. Stan zapisuje się w `~/.claude/settings.json`:
  ```json
  {
    "voice": { "enabled": true, "mode": "hold" },
    "language": "pl"
  }
  ```
  Opcjonalnie `"autoSubmit": true` w obiekcie `voice` (wysyła prompt po zwolnieniu klawisza, gdy transkrypcja ma ≥ 3 słowa). Starszy klucz `voiceEnabled` — nie używać w nowych konfiguracjach.
- **Skrót klawiszowy:** domyślnie **`Space`**.
  - Tryb `hold` (domyślny): przytrzymaj `Space`, mów, puść → tekst trafia do promptu.
  - Tryb `tap` (toggle): stuknij `Space` raz = start, ponownie = stop (przy ≥ 3 słowach wysyła). Działa tylko na pustym prompcie.
  - `Esc` lub `Ctrl + C` anuluje nagranie.
  - Zmiana klawisza w `~/.claude/keybindings.json` (zastępuje `Space`):
    ```json
    { "bindings": [ { "context": "Chat", "bindings": { "meta+k": "voice:pushToTalk" } } ] }
    ```
    W trybie `hold` nie przypisuj gołej litery (wykrywanie przytrzymania opiera się na autorepeat); `Caps Lock` nie jest obsługiwany.
- **Język dyktowania:** klucz `language` (`/config` lub `settings.json`), np. `"pl"`; pusty = angielski. Obsługiwane m.in. `pl`, `en`, `de`, `uk`, `cs`; nieobsługiwany kod → angielski z ostrzeżeniem przy `/voice`.
- **Prywatność (ISO 27001):** dźwięk jest przesyłany do Anthropic do transkrypcji (nie lokalnie; nie zużywa tokenów). Nie dyktuj sekretów, haseł ani danych osobowych.
- **Troubleshooting (WSL / terminal IDE):**
  - `Voice mode could not find a working audio recorder in WSL` → `sudo apt install sox libsox-fmt-pulse`, sprawdź `ls -la /mnt/wslg/PulseServer` i `sox -h | grep "AUDIO DEVICE DRIVERS"` (powinno być `pulseaudio`), test `rec -q /tmp/t.wav trim 0 2`, potem **uruchom `claude` ponownie** i wpisz `/voice`.
  - `Voice mode needs SoX to record` (Linux) → `sudo apt-get install sox`.
  - `hold` nic nie robi albo wpisuje tylko 1–2 spacje → terminal (częste w terminalu IDE) nie wysyła autorepeat → przełącz na `/voice tap`.
  - `tap` wpisuje spację → prompt nie jest pusty; wyślij lub wyczyść go.
  - `No audio detected from microphone` → w Windows: *Ustawienia → Prywatność → Mikrofon* (dostęp aplikacji) i *Dźwięk* (właściwe urządzenie domyślne, niewyciszone).
  - `No speech detected` → sprawdź `language`, mów bliżej mikrofonu.
  - `Voice input is failing repeatedly and has been paused` → odczekaj ok. 10 s.
  - `Voice mode is disabled by your organization's policy` → decyzja administratora organizacji.

---

## 🧪 Komendy Walidacji (Validation Commands)

Zgodnie z `.ai/agentic.config.json` → `validation.commands`, uruchamiaj w kolejności:

1. `shellcheck scripts/*.sh`
2. `python3 -m py_compile scripts/*.py os-add-skill`
3. `python3 scripts/validate-handshakes.py`
4. `bash execution/test_bootstrap.sh`

---

## 🔗 Wskaźniki (Pointers)

- Cykl procesu: [`SDLC.md`](SDLC.md)
- Reguły code review: [`CODE_REVIEW.md`](CODE_REVIEW.md)
- Kompatybilność wsteczna: [`BACKWARD_COMPATIBILITY.md`](BACKWARD_COMPATIBILITY.md)
- Architektura skilli (Model Dwuwarstwowy): [`docs/SKILLS_ARCHITECTURE.md`](docs/SKILLS_ARCHITECTURE.md)
- Konfiguracja pipeline'u: [`.ai/agentic.config.json`](.ai/agentic.config.json)
