# 🛸 Historia Zmian / Changelog — AGENTS-OS v6.5 (Enterprise Swarm Edition)

## 🛸 Historia Zmian / Changelog — AGENTS-OS v6.5 (Enterprise Swarm Edition)
Dokumentującą:
- Pełną refaktoryzację rdzenia i przejście na model asynchronicznych agentów (Swarm Triad).
- Usunięcie martwego kodu (dead code) i przestarzałych skryptów.
- Pełną integrację z bazą 1400+ skilli z repozytorium sickn33.
- Integrację 41 skilli Open-Mercato SDLC & Product Discovery oraz architektury Cezar Runtime.

## [Unreleased]

### 🔒 Skaner publikacji wiedzy: placeholdery i odświeżanie kopii
- 🛡️ **`scripts/publish_knowledge_to_vault.py`** (i lustro `vault/scripts/`): reguła `SECRET_CREDENTIAL` nie blokuje już wartości będących wyłącznie placeholderem: `<słowo>` (litery, `_`, spacja, `-`) albo `$ZMIENNA` / `${ZMIENNA}` (tylko wielkie litery), po odcięciu z końca wartości znaków `.,;:'"` i backticka (np. `` `X-API-Key: <token>`. ``). Losowy ciąg, `eyJ...` i długi ciąg `[A-Za-z0-9_-]` nadal blokują, a placeholder obok prawdziwej wartości nie ukrywa jej. Test `test_secret_credential_placeholders_pass_and_real_key_shapes_stay_blocked` (czerwony na starym skanerze). Przyczyna: notatki o API z opisem nagłówka `X-API-Key: <token>` były fałszywie blokowane.
- 🔧 **`os-upgrade-project`**: pętla odświeżania kopii (`cmp -s`, krok 3/7) obejmuje teraz także `publish_knowledge_to_vault.py` obok dwóch strażników. Dotąd `cp -rn` zostawiał w projekcie starą kopię skanera (nadpisywał tylko strażników), więc kopie się rozjeżdżały.

## [7.1.1-swarm] - 2026-12-14

### 🎙️ Środowisko CLI & Voice (`agy` + Claude CLI, PR #63)
- 🗣️ **Standard CLI & Voice (`AGENTS.md`, `vault/AGENTS.md`)**: ujednolicona dokumentacja konfiguracji i obsługi dyktowania głosem dla **Antigravity CLI (`agy`)** (`Ctrl + Space` toggle w `~/.gemini/antigravity-cli/keybindings.json` zamiast `F5`, Rozmowa Live `/voice live` z `F6` start/mute, `Shift + F6` mute i `F7` koniec, `altScreenMode: "always"` przez `/config`, obsługa osieroconych procesów `agy --hub`) oraz **Claude Code CLI (`claude`)** (`/voice` `hold`/`tap`/`off`, `Space` z auto-wysyłaniem w `tap` przy ≥ 3 słowach, rebind `voice:pushToTalk` w `~/.claude/keybindings.json`, `~/.claude/settings.json` `voice` + `language`, wymóg logowania `claude.ai`).
- 🔊 **Kanoniczny zestaw audio dla WSL2/WSLg**: jedna wspólna komenda dla obu CLI — `sudo apt install pulseaudio-utils sox libsox-fmt-pulse` (sam `sox` w WSL instaluje wyłącznie backend ALSA bez `/dev/snd`).
- ⚙️ **`INSTALL.sh` (kroki 5b i 5c)**: idempotentna konfiguracja `keybindings.json` dla `agy` oraz pełna, rozdzielona dla WSL vs natywnego Linuksa diagnostyka warstwy audio i zmiennych dla `agy` i `claude` (read-only, bez modyfikacji `settings.json` i bez wypisywania wartości zmiennych środowiskowych).
- 🔄 **`os-upgrade-project`**: konfiguracja/diagnostyka `agy` i `claude` uruchamiana wyłącznie pod guardami `command -v` (cisza bez narzędzia w `PATH`), wypisywanie tylko realnych problemów lub jednej linii gotowości, ostrzeżenia przy uszkodzonym `keybindings.json`, propagacja sekcji CLI & Voice do `AGENTS.md` (heredoc `VOICE_AGENTS_EOF` identyczny z `vault/AGENTS.md`) oraz automatyczna migracja starszych placeholderów `TODO(claude-cli)`.

### 🔄 Skille Open-Mercato & Wiedza (PR #59, #60)
- 📦 Tygodniowa synchronizacja skilli i komend z `open-mercato/skills` (2026-11-23, #60) oraz notatka wiedzy `aktualizacja_ekosystemu_skilli_open_mercato_v7_1.md`.
- 🐛 Naprawiono niezdefiniowaną zmienną `vault_dir` w `scripts/sync_upstream_om_skills.py` (#59).

### 🔧 Skille, Instalator i Jakość Kodu (PR #55–#58, #64)
- 📝 Przegląd treści specyfikacji pod wydanie `7.1.0-swarm` (#55).
- 🔧 `INSTALL.sh`: krok rozszerzenia Remote - WSL pokazuje rzeczywistą przyczynę błędu (dawniej `&>/dev/null`), podpowiada przy błędzie certyfikatu TLS, ma limit czasu 120 s i jest oznaczony jako opcjonalny (#56).
- 🔄 Synchronizacja komendy slash `second-brain` (#57).
- 📚 Skill `os-publish-knowledge`: instrukcja dla agenta nie każe już używać `--ingest` (zarezerwowany dla sesji redaktora wiki w vaulcie — zasada jednego pisarza); dodano opis `--source` (#58).
- 🧹 `scripts/sync-knowledge.sh`: poprawki zgodności z `shellcheck` (#64).

## [7.1.0-swarm] - 2026-11-09

### 🏷️ Porządek z wersjami (2026-11-09)
- 📌 **Wydanie 7.1.0-swarm** (minor: integracja drugiego mózgu, strażnicy hooków, skaner wycieków, scalanie `hooks.json`). **Plik `VERSION`** (`7.1.0-swarm`): jedyne źródło prawdy o wersji systemu; Rule 4 w `.agents/rules/core-rule.md` przepisana pod ten plik.
- 📦 **Katalog szablonu zmienia nazwę na `~/.antigravity/templates/v7.1-swarm`**: po aktualizacji uruchom `INSTALL.sh` (instaluje nowy szablon i usuwa `v7.0-swarm`). Do tego czasu skrypty korzystają z lokalnego katalogu `vault/` repozytorium.
- 🧪 **`tests/test_version_consistency.py`**: wymusza Rule 4 (żywe pliki mają wersję z `VERSION`, `agentic.config.json`, katalog szablonu w `INSTALL.sh`, nagłówek wydania w `CHANGELOG.md`).
- 🧹 Usunięto stare ciągi v6.5/v6.0/v4.2 i podniesiono v7.0 → v7.1 w żywych plikach (README, docs, `CLAUDE.md`, `SDLC.md`, `agents.yaml`, `INSTALL.sh`, `os-*`, bootstrappery, skille, strażnicy, szablon `vault/`, `.ai/agentic.config.json`); wcześniej wykryte m.in.: `README.md`, `docs/API.md` (przykład konfiguracji: `7.0-swarm`), `docs/SKILLS_ARCHITECTURE.md`, `CLAUDE.md`, `SDLC.md`, `agents.yaml`, nagłówków `.gitignore`/`.gitattributes`, bannerów bootstrapperów, szablonów w `vault/` (`task.md`, `agents.yaml`, `SDLC.md`, `os-run-builder`, `.gitattributes`) oraz nagłówków `.agents/MEMORY.md` i `.agents/task.md`.
- 🗑️ Usunięto martwe fallbacki do katalogu szablonu `v6.5-swarm` (`os-upgrade-project`, `os-add-skill`, bootstrappery); `INSTALL.sh` i tak usuwa stare szablony.
- ℹ️ Bez zmian (historia lub treść wymagająca przeglądu): wydane wpisy `CHANGELOG.md`, dokumenty źródłowe z `knowledge/`, `.agents/specs/AGENTS-OS.md` (konstytucja v6.5-AG), `architecture.md`, `graph.json`, `swarm_audit_report.md`, `.agents/eval/evaluator.md`, specyfikacje `.ai/specs/*` z datą, `claude-pre-tool-guard.sh` (plik chroniony).

### 🧠 Second Brain: dostęp agentów bez naruszania poufności (2026-11-09, PR #44–#53)
Plan i raport: `.agents/specs/second-brain-integration-plan.md`, `.agents/specs/second-brain-propagation-report.md`.
- 🛡️ **Strażnik `guard_confidential_gemini.py`**: modele bez DPA nie czytają `index.md` ani `wiki/overview.md` (komunikat odsyła do `index-public.md`); `rg`, `ripgrep`, `ag`, `ack` i `git grep` po vaulcie traktowane jak wyszukiwanie rekurencyjne (luka: wcześniej blokowane tylko `-r`/`--recursive`/`-exec`). Cztery kopie nadal identyczne; testy 19–27.
- 🔌 **Rejestracja hooków**: `guard-confidential-gemini` i `guard-coordinator` przywrócone w `.gemini/`, `.antigravity/` i `.agents/hooks.json` (zniknęły w commicie `3efd040`); test rejestracji w trzech plikach. Wykonanie hooka potwierdzone w żywym Antigravity.
- 🔎 **`scripts/scan_confidential_leaks.py`**: skan `.agents/MEMORY.md`, `.agents/task.md`, handshake'ów i opcjonalnie opisów PR (`--stdin`/`--file`) pod kątem fraz kontrolnych (`CANARY-SB-…`) i wzorców sekretów; wypisuje tylko nazwy reguł, nigdy wartości; kod 2 przy błędzie odczytu (fail-closed). Wpięty w QA gate (`CLAUDE.md` §5).
- 🧠 **Skill `second-brain`**: `index-public.md`, stempel świeżości 24 h, kontrola markerów konfliktu, stała zgoda Claude Code/Desktop na strony poufne (konto MIW Group, DPA; decyzja właściciela 2026-11-09), zakaz zapisu w vaulcie dla Gemini jako polityka bez blokady technicznej.
- 📄 **Dokumentacja**: wiersz Second Brain w `AGENTS.md`, `CLAUDE.md` §1 i §5, wpis decyzji D1–D12 w `.agents/MEMORY.md`.
- 🚚 **Rozprowadzenie**: 10 PR-ów w projektach swarm (strażnik, rejestracja hooka, skill, skaner, sekcja `CLAUDE.md`).
- 🔧 **`os-upgrade-project`**: `hooks.json` jest SCALANY (nowe `scripts/merge_hooks_json.py`), nie nadpisywany; własne wpisy projektu zostają, opcja `--refresh-hooks` podmienia tylko wpisy zarządzane (z kopią `*.bak`); strażnicy w `scripts/` odświeżani, gdy różnią się od źródła (`cp -rn` ich nie aktualizował).
- ⚠️ **Znane ograniczenia**: `claude-pre-tool-guard.sh` kończy się kodem 1, który w Claude Code nie blokuje (decyzja właściciela: bez zmian); strażnik nie pilnuje Claude'a; zakaz zapisu Gemini to polityka.

### 🛠️ Zmiany z 2026-11-02 (PR #39–#43)
- 🔒 `fix(security)`: przywrócono bramkę PreToolUse, zsynchronizowano tabelę ról w `vault/` (#40).
- 📦 `fix(install)`: narzędzia CLI instalowane jako dowiązania symboliczne zamiast kopii (#41).
- 🪨 Skille `caveman`: synchronizacja z lokalnym stanem (#42) i przejście na trzy rodzeństwa `caveman`/`ultracave`/`megacave` (#43).
- 🛰️ Odświeżenie dokumentacji Antigravity w `.agents/mcp-servers/antigravity-docs/` (#39).

### 📝 Dokumenty
- `vault/raw_notes/OM_SKILLS_*`: napis wersji v6.5 → v7.0 (#44).

## [7.0.0-swarm] - 2026-10-27

### 📚 Automated INGEST Scaffolding & `/os-publish-knowledge` Skill
- **`scripts/publish_knowledge_to_vault.py`**: Dodano flagę `--ingest` realizującą automatyczny scaffolding procedury INGEST (wzorzec Karpathy LLM Wiki):
  - Tworzenie strony źródłowej `wiki/sources/src-<slug>.md` (kebab-case, ekstrakcja tytułu, tagów, podsumowania i nagłówków sekcji, powiązania z `raw/notes`).
  - Automatyczna rejestracja w `index.md` pod `## Źródła (sources)` oraz wpis do dziennika `log.md` (`## [YYYY-MM-DD] ingest | ...`).
  - Aktualizacja stanu notatki w `raw/notes/` (`status: processed`, znacznik daty).
  - Ochrona integralności: pomijanie istniejących stron źródłowych bez nadpisywania (`EXISTS_KEPT`).
- **Skill `/os-publish-knowledge`**: Utworzono skill w `global_skills/os-publish-knowledge/SKILL.md` (zsynchronizowany do `vault/` i `.claude/skills/`).
- **CLI `os-publish-knowledge`**: Nowe narzędzie CLI w repozytorium i instalatorze `INSTALL.sh` z automatycznym wykrywaniem `.agents/specs/knowledge`.

### 🧹 CLI & Template Version Alignment (`v7.0`)
- **`os-upgrade-project`**: Zaktualizowano wszystkie komunikaty końcowe, instrukcje zatwierdzenia zmian w Git (`chore(swarm): modernize project to AGENTS-OS v7.0`, gałąź `feature/swarm-v7.0-modernize`) oraz nagłówki generowanych plików `MEMORY.md` i `task.md` (`version: 7.0-swarm`).
- **`INSTALL.sh` & Initializers (`bootstrap.py`, `bootstrap-claude.py`, `os-init-claude`)**: Wdrożono szablon docelowy `~/.antigravity/templates/v7.0-swarm`, zaktualizowano wersję początkowych commitów do v7.0 oraz naprawiono regułę `.gitattributes` w bootstrap-claude (usunięto błędny `merge=union` z `task.md`).
- **`os-add-skill`**: Dodano hierarchiczne sprawdzanie szablonu lokalnego `v7.0-swarm` z zachowaniem fallbacku do `v6.5-swarm`.
- **Szablony `vault/`**: Wyrównano deklaracje wersji we wszystkich plikach (`AGENTS.md`, `CLAUDE.md`, `HANDOFF.md`, `GOVERNANCE.md`, `core-rule.md`, `specs/AGENTS-OS.md`, `specs/graph.json`).

### 🧠 Decoupled Second Brain Integration (`sejf-tk`) & DPA Governance (ISO 27001 Rigor)
- 🛡️ **Hardware PreToolUse Security Gate (`guard_confidential_gemini.py`)**:
  - Twarda blokada fail-closed dla modeli Gemini w konsumenckim planie (brak DPA).
  - Automatyczne przechwytywanie prób odczytu plików `confidential: true`, `raw/notes/*` oraz strefy `Firma/*` z przekierowaniem do Claude Code.
  - Ochrona przed wyciekiem w wyszukiwaniu: blokada poleceń rekurencyjnych (`grep -r`, `find -exec`) nad katalogami z poufną zawartością.
  - Zero Full-Disk Probing: hierarchiczne rozwiązywanie ścieżki (config -> env -> domyślna `C:\Users\tkogut\Documents\sejf_tk`). Brak skanowania całego dysku.
  - Bezpieczny Cache ISO 27001: przeniesiono cache z `/tmp` do prywatnego katalogu użytkownika (`~/.cache/agents-os-core/`, uprawnienia 0700 dla katalogu, 0600 dla pliku).
  - Weryfikacja Integralności: w cache'u przechowywana jest wyłącznie lista chronionych zasobów z sumą kontrolną SHA-256 (nigdy gotowa decyzja allow/deny). Wykrycie naruszenia lub uszkodzenia powoduje przebudowę; przy błędzie odczytu system blokuje dostęp (fail-closed).
- 📜 **Skrypt Bezpiecznej Publikacji Wiedzy (`scripts/publish_knowledge_to_vault.py`)**:
  - Bezpieczny transfer notatek z `.agents/specs/knowledge` do `<vault>/raw/notes` (domyślnie dry-run, zapis wymaga flagi `--apply`).
  - Skaner sekretów i PII: blokuje pliki z kluczami API, tokenami JWT, hasłami, e-mailami spoza domeny grupy, numerami PESEL i IBAN (w raporcie wyłącznie nazwa reguły, zero wycieku wartości).
  - Ochrona przed nadpisywaniem: pomija pliki o identycznym hashu, zgłasza konflikt przy rozbieżności treści.
  - Wzbogacanie metadanych YAML (`source: agents-os-core`, `sha256`, `published`, `status: new`).
- 📦 **Harness & Distribution Engine**:
  - Szablon `vault/`: dodano fizyczne kopie `vault/scripts/guard_confidential_gemini.py` oraz `vault/.agents/scripts/guard_confidential_gemini.py` (usunięto nietrwałe symlinki na rzecz pełnej spójności wieloplatformowej).
  - Wyeliminowano ryzyko zerwania hooka: w `os-upgrade-project` wdrożono fizyczną kopię pliku do `.agents/scripts/guard_confidential_gemini.py` z uprawnieniami 755 (zamiast zawodnego `ln -sf`).
  - Automatyczna weryfikacja spójności: rozszerzono `scripts/validate-handshakes.py` oraz `tests/test_guard_confidential_gemini.py` o weryfikację istnienia i zgodności sum SHA-256 między wersją kanoniczną w `scripts/` a kopią roboczą w `.agents/scripts/`.
  - Udokumentowano zasadę braku symlinków w produkcyjnym vaulcie (pliki w prawdziwym sejfie muszą być zwykłymi plikami).
  - Konfiguracja Multi-Machine: w `AGENTS.md` oraz `vault/README.md` dodano opis hierarchii ścieżki vaulta i wymóg zdefiniowania `OBSIDIAN_VAULT_PATH` na innych maszynach (np. VPS) w reżimie Zero Full-Disk Probing.
  - Nowy skill `second-brain`: dodany do `global_skills/`, `vault/.agents/skills/` oraz do listy `SHARED_SKILLS` w `scripts/sync-skills.sh`.
  - `.ai/agentic.config.json`: podbicie wersji do `7.0-swarm`, dodanie bloków `context.second_brain` i `data_protection`.

### 🔗 Pełna dystrybucja deskryptorów om-* pipeline (`.ai/trackers`, `.ai/browsers`)
- ✨ **Vault zyskuje `vault/.ai/trackers/github.md` i `vault/.ai/browsers/agent-browser.md`** — dotąd `vault/.ai/agentic.config.json` był jedynym elementem pipeline'u om-* w Złotym Standardzie; same deskryptory operacji (tracker/przeglądarka), bez których żaden skill om-* nie ma jak wykonać operacji typu `create-pr`/`comment-pr`, nigdy nie trafiały do nowych/aktualizowanych projektów automatycznie.
- 🔧 **`os-upgrade-project`**: nowy, niezależny od `.ai/agentic.config.json` blok kopiujący brakujące pliki z `.ai/trackers/` i `.ai/browsers/` — projekt z już zcustomizowanym configiem (jak `mms4tk`) nadal dostaje brakujące deskryptory, zamiast zostać pominięty przez istniejący `[ ! -f .ai/agentic.config.json ]` guard.
- 🆕 **`os-init` (przez `bootstrap.py`)**: nowe projekty dostają oba katalogi automatycznie, bez zmiany kodu — generyczna pętla `copytree` całego `vault/` już obejmuje nowe podkatalogi `.ai/trackers`/`.ai/browsers`, o ile `target/.ai` jeszcze nie istnieje (typowy przypadek świeżego projektu). Znane ograniczenie: jeśli `target/.ai` już istnieje przed inicjalizacją, generyczna kopia całego poddrzewa jest pomijana — nowy, granularny blok w `os-upgrade-project` jest wtedy właściwą ścieżką naprawczą.
- 📚 Zweryfikowane na żywym przypadku: audyt 6 projektów podłączonych do Cezara wykazał, że `mms4tk` miał kompletną, ale niestandardową konfigurację (`validation_gates`/`commands` zamiast kanonicznego `validation.commands`) i brak obu deskryptorów — naprawione ręcznie w mms4tk#104, ten commit zamyka lukę u źródła dla przyszłych projektów.

### 🚀 Auto-Deploy Standard & Distribution (`deploy-to-vps`)
- ✨ **Nowy standard auto-deployu na VPS (`deploy-to-vps`)**:
  - Dystrybucja skilla przez Złoty Standard Vault (`global_skills/deploy-to-vps/`, `vault/.agents/skills/deploy-to-vps/`, `vault/.claude/skills/deploy-to-vps`).
  - Gotowy szablon GitHub Actions workflow (`assets/deploy.yml`) z synchronizacją przez SCP, automatycznym `docker compose up -d --build` i weryfikacją `docker inspect` healthcheck loop.
  - Skrypt automatyzacji konfiguracji sekretów i dedykowanych kluczy per-projekt (`scripts/setup-deploy-secrets.sh`).
- 🛡️ **Rozwiązanie pułapki uprawnień wolumenów (SQLite / Docker non-root appuser)**:
  - Zamknięto problem nadpisywania uprawnień katalogu `./data:/app/data` przez bind mount na hoście z poziomu roota, który uniemożliwiał nieuprzywilejowanemu użytkownikowi kontenera (`USER` UID 1001 / `__DATA_UID__`) zapisywanie bazy SQLite (`attempt to write a readonly database`).
  - Szablon wymusza automatyczne `chown -R <uid>:<uid> data` i `chmod -R 777 data` bezpośrednio po `mkdir -p data`.
- 📦 **Integracja z instalatorem i modernizatorem projektów**:
  - `INSTALL.sh`: dodano instalację globalną do `~/.antigravity/skills/deploy-to-vps` oraz wpis w podsumowaniu instalatora.
  - `os-upgrade-project`: zweryfikowano i dodano wzmiankę w podsumowaniu modernizatora.
  - `scripts/sync-skills.sh`: zarejestrowano `deploy-to-vps` w `SHARED_SKILLS`.
  - `global_skills/vps-ops/SKILL.md`: wskazano `deploy-to-vps` jako kanoniczny wzorzec CI/CD w sekcjach 0.6 i 10.

---

## [6.5.6] - 2026-09-25

### 🛸 Cezar Orchestrator GitOps & CI/CD Zero-Passphrase Standard
- 🚀 **Repozytorium Cezar Runtime (`tkogut/cezar`)**:
  - Utworzono dedykowane repozytorium GitHub dla środowiska Cezar Cockpit / Runtime w Złotym Standardzie v6.5 (`os-init cezar`).
  - Wyeksportowano i zintegrowano konfigurację ze środowiska VPS (`Dockerfile`, `docker-compose.yml`, `entrypoint.sh` z patchami modeli DeepSeek, `update-password.sh`).
- 🔑 **Standard Bezhasłowego CI/CD Deploy (`vps_ci_deploy_key`)**:
  - Wprowadzono architektoniczną regułę `Zero-Passphrase` w workflowach GitHub Actions (`deploy.yml`).
  - Zastąpiono osobiste klucze z passphrase dedykowanym kluczem deploy `vps_ci_deploy_key` (ed25519) w sekretach `VPS_SSH_KEY`, eliminując zależność od sekretu `VPS_PASSPHRASE`.
  - Zaktualizowano skill `vps-ops` (Krok 0.6) oraz szablony Vault.
- 🌐 **Architektura Sieciowa Cross-Container (Cezar <-> Aplikacje VPS)**:
  - Zdefiniowano standard bezpośredniej komunikacji między kontenerami na tym samym VPS po sieci Dockera (`traefik-proxy` -> `http://<container_name>:<port>`) oraz zarządzania kontenerami przez gniazdo `/var/run/docker.sock` zamiast loopback SSH.

### 🧠 NotebookLM Expert Knowledge & AI SDLC Integration
- 📖 **Destylacja wiedzy eksperckiej z NotebookLM (`.agents/specs/knowledge/ewolucja w strone ai sdlc.md`)**: Wprowadzono ustrukturyzowany raport strategiczny łączący paradygmat AI SDLC, Task-Driven Context Routing (Single Source of Truth: `AGENTS.md`, `SDLC.md`, `.ai/agentic.config.json`), modularną flotę skilli Open Mercato oraz architekturę asynchronicznego orkiestratora Cezar.
- 🗺️ **Aktualizacja grafu wiedzy (`.agents/specs/graph.json`)**: Dodano węzeł wiedzy eksperckiej powiązany relacją `governs_knowledge` z konstytucją `AGENTS-OS.md` oraz zaktualizowano znacznik czasu destylacji.
- 📦 **Propagacja bazy wiedzy do szablonu Vault**: Zsynchronizowano bazę wiedzy (`vault/.agents/specs/knowledge/`) oraz graf (`vault/.agents/specs/graph.json`), zapewniając dostępność zdestylowanej wiedzy dla nowo bootstrapowanych projektów.

### 🛠️ Project Modernizer & Vault Upgrades (`os-upgrade-project`)
- 🔄 **Automatyczna synchronizacja wiedzy eksperckiej**: Rozszerzono `os-upgrade-project` o automatyczną propagację katalogu `.agents/specs/knowledge/` oraz grafu `graph.json` z Vault do aktualizowanych projektów.
- ⚙️ **Modernizacja szablonu Vault**: Wdrożono czystą konfigurację startową `vault/.ai/agentic.config.json` z dynamicznym placeholderem projektu oraz wyeliminowano wycofane narzędzia proxy Caveman Cloud. (#23) *(@tkogut)*

### 🏛️ Dual-Tier Skills Architecture & Swarm Modernization
- 📐 **Specyfikacja architektury dwuwarstwowej (`docs/SKILLS_ARCHITECTURE.md`)**: Zdefiniowano standard podziału skilli na Tier 1 (aktywne w kontekście: 63+ narzędzi) i Tier 2 (pasywne na żądanie: 1466+ skilli w katalogu `.agents/specs/awesome-skills-catalog.md` bez obciążania context window). (#18, #22) *(@tkogut)*
- 🤖 **Upgrade modeli Swarm Triad**: Zaktualizowano definicję ról w `.ai/agentic.config.json` i `AGENTS.md` do najnowszych modeli: Builder (Gemini 3.1 Pro), Coordinator & Auditor (Gemini 3.8 Flash Medium). (#21) *(@tkogut)*
- 🧭 **Integracja tabeli routingu Open Mercato w instrukcjach agentów**: Połączono matrycę routingu intencji z regułami Swarm Triad i twardą izolacją worktree w `AGENTS.md` oraz `CLAUDE.md`. (#20) *(@tkogut)*
- 🔄 **Automatyzacja CI/CD upstream sync**: Wdrożono cotygodniowy przepływ GitHub Actions (`.github/workflows/sync-upstream-om-skills.yml`) automatycznie synchronizujący nowe skille z `open-mercato/skills`. (#16) *(@tkogut)*

### 👥 Contributors
- @tkogut

---

## [6.5.5] - 2026-09-18

### 🚀 Open-Mercato Product Discovery & Validation Layer
- ✨ **Nowe skille produktowe z upstreamu (`open-mercato/skills`)**:
  - `om-discover`: Prowadzenie ustrukturyzowanych rozmów discovery, drzewa szans/rozwiązań oraz generowanie `product-brief.md`.
  - `om-synthetic-users`: Statystyczne panele syntetycznych person testujące flow i decyzje pod presją z uziemieniem dowodowym.
  - `om-mockup-prototype`: Generowanie neutralnych, klikalnych prototypów low-fi z symulacją danych przed wejściem w implementację.
  - `om-backlog`: Dekompozycja zwalidowanego briefu na drzewo epików, user stories i tasków z egzekwowaniem Definition of Ready.
  - `om-setup-discovery-pipeline`: Konfiguracja warstwy produktowej, ról Product Owner/Designer oraz Definition of Ready w `SDLC.md`.
- 🔄 **Pełna synchronizacja 36 istniejących skilli `om-*`**: Zaktualizowano wszystkie skille do najnowszej wersji upstream (m.in. śledzenie `QA head: <sha>`, pre-intake bramki Definition of Ready, kontrakt repo-local `.ai/skills/<name>/SKILL.md`).
- 🛠️ **Rozszerzenie `os-add-skill`**: Dodano `open-mercato/skills` jako bezpośrednie źródło instalacji skilli w CLI oraz zaktualizowano referencję w `docs/API.md`.
- 🔗 **Dystrybucja i dowiązania**: Zsynchronizowano skille we wszystkich lokalizacjach dystrybucyjnych (`global_skills/`, `.agents/skills/`, `vault/.agents/skills/`, `.claude/skills/`, `vault/.claude/skills/`).

### 🧹 Pruning biblioteki skilli & Optymalizacja Tokenowa (/grill-me)
- ✂️ **Usunięcie zbędnych skilli Caveman Cloud**: Wyeliminowano 11 skilli zależnych od zewnętrznej bramki Caveman Cloud lub dublujących narzędzia repozytorium (`caveman-setup`, `caveman-stats`, `caveman-manage`, `caveman-optimize`, `caveman-evidence-review`, `caveman-learn`, `caveman-discover`, `caveman-compress`, `caveman-commit`, `caveman-init`, `caveman-help`), redukując narzut system promptu o >1200 tokenów na każdą turę.
- 💎 **Zachowanie kluczowych lokalnych token-saverów**: Utrzymano dwuwarstwowy model agentów — zachowano `cavecrew` (niskokosztowe subagenty zwracające skompresowane odpowiedzi), `caveman-explore` (szybki lokalizator kodu `path:line`) oraz `caveman-review` (jednolinijkowe audyty).
- 📐 **Format Concise Engineering**: Zastąpiono tryb "jaskiniowca" profesjonalną zwięzłością inżynierską (logic-first Markdown) bez łamanej składni pidgin.
- ⚙️ **Aktualizacja harnessu**: Zaktualizowano `os-upgrade-project`, `docs/API.md` oraz skrypt `scripts/sync-skills.sh` do stanu 63+ skilli.
- 🧼 **Sanityzacja szablonu startowego (Vault)**: Zmodernizowano `vault/.ai/agentic.config.json` do uniwersalnego schematu Swarm v6.5 z dynamicznym placeholderem `{{PROJECT_NAME}}` oraz oczyszczono pliki `HANDOFF.md`, `agents.md` i testy z pozostałości projektu źródłowego (`mms4tk`).

## [6.5.4] - 2026-09-17

### 🛡️ Governance & Swarm Triad Protection (R-ROLE-01 & PreToolUse)
- ✨ **Hybrydowy Strażnik PreToolUse (`scripts/guard_coordinator_pretool.py`)**: Interaktywna bramka `force_ask` dla Antigravity/Gemini i Claude Code — chroni kod produkcyjny przed edycją w głównym drzewie projektu, umożliwiając 1-klikową akceptację dla szybkich hotfixów oraz wymuszając worktree dla dużych zadań. (#11) *(@tkogut)*
- 🔒 **Human-in-the-Loop Mandate (`/plan` & `/grill-me`)**: Wprowadzono Hard Rule #8 w `SDLC.md`, `AGENTS.md` oraz `global_skills/grill-me/SKILL.md` — unieważniono automatyczne systemowe sygnały IDE ("Always Proceed"), wymuszając bezpośrednie manualne potwierdzenie człowieka przed wdrożeniem planu. (#11) *(@tkogut)*
- 🛠️ **Team-wide PR Merge Permissions**: Zezwolono na polecenie `gh pr merge` w `.claude/settings.json`. (#9) *(@tkogut)*
- 🛠️ **Gitignore Claude Code Local Settings**: Dodano ignorowanie `settings.local.json` do `.gitignore`. (#8) *(@tkogut)*

### 🚀 Agentic Pipeline & Swarm Modernization
- ✨ **Konfiguracja pipeline'u `om-*` (`.ai/agentic.config.json`)**: Pełna integracja taksonomii etykiet, bramek QA, deskryptora trackera GitHub oraz providera przeglądarki `agent-browser`. (#6) *(@tkogut)*
- ✨ **Modernizacja Swarmu v6.5**: Wdrożono skill `swarm-onboarding`, wymuszono `core.symlinks true` oraz bezpieczne dowiązania `ln -sfn`. (#10) *(@tkogut)*
- ✨ **Natywne hooki Claude Code w `os-upgrade-project`**: Automatyczne wdrażanie `.claude/settings.json` z obsługą `reground.sh` i `precompact-snapshot.sh` oraz instalacja pre-commit hooków w projektach potomnych. (#7) *(@tkogut)*

### 🐛 Fixes & Supply Chain Hardening
- 🐛 **Korekta reguły `merge=union` w `.gitattributes`**: Usunięto union merge z checklisty `task.md` (pozostawiając wyłącznie na append-only `MEMORY.md`), eliminując ryzyko duplikacji wpisów zadań. (#5) *(@tkogut)*
- 🔒 **Pinning i weryfikacja SHA-256 w `os-add-skill`**: Zabezpieczono łańcuch dostaw skilli poprzez weryfikację sum kontrolnych i pinowanie referencji git. (#5) *(@tkogut)*
- 📝 **Specyfikacja podpisywania commitów**: Opracowano plan wdrożenia kryptograficznego podpisywania commitów w miejsce nieskutecznej lokalnej atestacji SHA-256 (`.agents/specs/commit-signing.md`). (#5) *(@tkogut)*

### 👥 Contributors
- @tkogut

---

## [6.5.3] - 2026-09-09

### 🛡️ Hardening: Lifecycle Hooks Branch Safety & Main/Master Protection
- **Protected Branch Guard in `hooks.json`**: Hooki `SessionEnd` i `Stop` zostały zabezpieczone warunkiem wykrywającym bieżącą gałąź (`CURR`). Automatyczny `git push origin HEAD` wykonuje się wyłącznie na gałęziach funkcyjnych/roboczych (`feature/*`, `fix/*`, `tmp/worktrees/`), kategorycznie blokując bezpośrednie commity i pushe na `main`/`master` (zgodnie z regułą SDLC).
- **Dynamic Branch Pull**: Hooki `SessionStart` i `PreInvocation` dynamicznie pobierają zmiany z właściwej gałęzi nadrzędnej (`origin "$CURR"`).
- **Synchronizacja Wdrożeniowa**: Zaktualizowano `vault/`, `os-upgrade-project`, `INSTALL.sh`, `docs/API.md` oraz pliki konfiguracyjne rdzenia.

## [6.5.2] - 2026-09-08

### 🛸 Native Executable Grill-Me Skill & Universal Symlink Automation
- **Physical Executable Skill (`vault/.agents/skills/grill-me.js`)**: Wdrożono skrypt CLI (Node.js + Python fallback `grill_me.py`) z 5 krytycznymi pytaniami pre-flight (topologia, auto-sync, bazy fail-closed, edge cases, state-dump).
- **Claude Code & Antigravity Dual Integration**: Zdefiniowano `SKILL.md` w `vault/.agents/skills/grill-me/` i `global_skills/grill-me/` oraz manifest komendy slash `.claude/commands/grill-me.md`.
- **Universal Skill Symlink Automation**: Rozszerzono automatyczne mapowanie symlinków w `INSTALL.sh`, `os-init`, `os-init-claude`, `bootstrap.py`, `bootstrap-claude.py` i `os-upgrade-project` na wszystkie skille w `.agents/skills/*` (w tym `grill-me` i `grill-me.js`).
- **E2E Test Verification**: Rozbudowano zestaw testów w `execution/test_bootstrap.sh` o weryfikację obecności i poprawności dowiązań skilla `/grill-me`.

## [6.5.1] - 2026-09-08

### ⚡ Distributed Multi-Agent Asynchronous Auto-Sync Core
- **Conflict-Free Merge (.gitattributes)**: Wdrożono regułę `merge=union` dla plików pamięci (`.agents/MEMORY.md`) i zadań (`.agents/task.md`) w szablonie Vault i repozytorium bazowym.
- **Natywne Hooki Synchronizacji Cyklu Życia**: Zdefiniowano zdarzenia `SessionStart` / `PreInvocation` (automatyczny `git pull origin main --rebase`) oraz `SessionEnd` / `Stop` (automatyczny zrzut pamięci `git add` + `git commit` + `git push origin HEAD`).
- **Globalne i Lokalne Ustawienia Git**: W instalatorze `INSTALL.sh`, `os-init`, `os-init-claude` i skryptach bootstrappera zautomatyzowano konfigurację `pull.rebase true` oraz `merge.conflictstyle diff3`.
- **Złoty Standard Pamięci (MEMORY.md v0.42.1)**: Dodano szablon pamięci maszynowej z rejestrem węzłów Swarm i logami sesji.
- **Żelazna Zasada Koordynatora (R-SYNC-01)**: Wprowadzono bezwzględny obowiązek wykonania zrzutu stanu (state-dump) przed finalnym raportem do użytkownika.
- **Claude Code Skill Visibility (.claude/skills/)**: Zaimplementowano automatyczne dowiązania symboliczne (`ln -sf`) z `.agents/skills/om-*` do `.claude/skills/` w szablonie Vault, instalatorze i bootstrapperach.
- **Project Modernizer (`os-upgrade-project`)**: Dodano dedykowane narzędzie CLI do bezpiecznej aktualizacji starszych projektów do standardu v6.5 Swarm.
- **E2E Test Suite**: Zaktualizowano `execution/test_bootstrap.sh` z pełną asercją reguł `.gitattributes`, hooków, parametrów gita, dowiązań Claude Code oraz weryfikacją `os-upgrade-project`.

## [6.5.0] - 2026-08-07

### 🏗️ Enterprise Architecture: Open-Mercato Integration & Cezar Runtime
- **36 skilli Open-Mercato SDLC**: Pełna integracja pipeline'u deweloperskiego (`om-auto-*`, `om-setup-agent-pipeline`, `om-code-review`, `om-ux-*`) do `global_skills/` i `vault/.agents/skills/`.
- **`.ai/agentic.config.json`**: Nowy centralny plik konfiguracyjny definiujący gate commands (lint, typecheck, test, build), role Swarm Triad, heartbeat, evaluator i context routing.
- **`SDLC.md`**: Source of Truth dla 6-fazowego cyklu życia kodu (Issue → Branch → Worktree → Implementation → Handshake → QA Gate → PR Merge).
- **`vault/HANDOFF.md`**: Template Cezar Runtime dla fault-tolerance i wznowienia sesji agentów.
- **Task Router** (`.agents/agents.md`): Lean entry-point router z budget kontekstowym (max 3 moduły domenowe).
- **Domain Modules**: `agents-pipeline.md` (SDLC workflow), `agents-qa.md` (QA gate policy), `agents-ux.md` (Visual Proof-of-Work).
- **Evaluator Module**: `.agents/eval/evaluator.md` + test case `tc-001` dla walidacji down-scalingu promptów.
- **Pre-commit hook** (`vault/.git-hooks/pre-commit`): Swarm Triad role enforcement z blokowaniem commita dla niedozwolonych ról.
- **Specyfikacja architektoniczna**: `vault/.agents/specs/integracja archotectury open-mercato.md` — pełna dokumentacja Enterprise Swarm.

### 🧹 Pre-Push Cleanup
- Usunięto stale artifacts: `task.md`, `design-tokens.md`, `implementation_plan.md`, `walkthrough.md`.
- Usunięto `rendered_page.html` (108KB build artifact) z tracked files.
- Zaktualizowano `.gitignore` — 50+ wzorców (pyc, pem, IDE, coverage, session artifacts).
- Wyrównano wersje: `agents.yaml`, `INSTALL.sh`, `README.md`, `CHANGELOG.md` → `v6.5-swarm`.
- Usunięto stale worktree `feature/core-init-zed`.

---

## [6.2.0] - 2026-08-06

### 🚀 Quality Infrastructure: test-creator Skill (v2.2)
- **Nowy globalny skill `test-creator`**: Dodano skill do `global_skills/test-creator/` w celu ujednolicenia standardu testów jednostkowych (Vitest), integracyjnych API (Pytest) oraz end-to-end (Playwright).
- **Szablony referencyjne**: Wdrożono wzorcowe konfiguracje `references/vitest_template.js`, `references/pytest_template.py` i `references/playwright_template.js` umożliwiające natychmiastowe generowanie pokrycia testowego w nowych projektach.

---

## [6.1.0] - 2026-07-21

### 🛡️ Hardening: Coordinator Safety Gate (R-ROLE-01)

- **Rule 6** dodana do `core-rule.md`: kategoryczny zakaz edycji kodu `/src` przez Coordinator bez delegacji.
- **`scripts/validate-handshakes.py`**: Safety Gate wykrywa self-signed Builder handshake (exit 2 `DIRECT_COORDINATOR_EDIT_FORBIDDEN`).
- **`scripts/check_coordinator_role.sh`**: Guard blokujący commit zmian w `src/` bez ważnego Builder handshake od subagenta.

---

## [5.0.0] - 2026-06-10

### 🚀 Aktualizacja Systemowa do v5.0 (System-wide Version Increment)
* **Konstytucja i Dokumentacja**: Zaktualizowano Konstytucję AGENTS-OS oraz wszystkie powiązane specyfikacje i raporty do wersji v5.0, zapewniając pełną spójność topologii systemowej w repozytorium.
* **Synchronizacja Vault**: Zsynchronizowano szablony w katalogu Vault (`vault/`), w tym Konstytucję, reguły GOVERNANCE i specyfikację diagramu zależności `graph.json`.

## [4.2.1] - 2026-05-25

### 🚀 Hardening i Zabezpieczenia (Hardening & Security)
* **Ścieżki relatywne w teście E2E**: Zaimplementowano pobieranie ścieżek relatywnych względem lokalizacji pliku skryptu `test_bootstrap.sh`, co umożliwia uruchomienie testów z dowolnego katalogu w systemie.
* **Zabezpieczenie przed Path Traversal w `os-add-skill`**: Dodano walidację nazwy skilla (blokada znaków `..`, `/`, `\`) chroniącą przed zapisem plików poza docelowym folderem projektu.

## [4.2.0] - 2026-05-24

### 🚀 Poprawki i Automatyzacja (Portability & Automation)

* **Dynamiczne dogrywanie skilli (On-Demand & RAG Catalog)**:
  * Wdrożono komendę `os-add-skill` (skrypt python `os-add-skill-run`) umożliwiający pobieranie pojedynczych skilli z repozytorium GitHub za pomocą API.
  * Zaimplementowano katalog `awesome-skills-catalog.md` w szablonie (Vault) umożliwiający asystentom AI dopasowywanie potrzeb programisty przez RAG i sugerowanie wgrania skilli za pomocą `os-add-skill`.
  * Zastąpiono pobieranie całego repozytorium `awesome-skills` lekkim dociąganiem on-demand podczas inicjalizacji.
* **Instalacja wtyczki Caveman przez URL**:
  * Zmieniono cel instalacji wtyczki `caveman` w [INSTALL.sh](file:///home/tkogut/projects/agents-os-core/INSTALL.sh) na bezpośredni link GitHub (`https://github.com/juliusbrussee/caveman`). Rozwiązuje to błąd instalacji lokalnej.
* **Automatyczne czyszczenie starych szablonów**:
  * Dodano moduł czyszczący w [INSTALL.sh](file:///home/tkogut/projects/agents-os-core/INSTALL.sh), usuwający stare wersje szablonów (np. `v4.0-swarm`) przed kopiowaniem nowych.
* **Automatyczny test E2E**:
  * Utworzono skrypt testowy [test_bootstrap.sh](file:///home/tkogut/projects/agents-os-core/execution/test_bootstrap.sh) weryfikujący tworzenie projektów, strukturę Złotego Standardu, repozytorium git, dynamiczne dociąganie skilla `postgresql-optimization` oraz push na GitHub.

---

## [4.1.0] - 2026-05-24

### 🚀 Nowości i Ulepszenia Przenaszalności (Portability)

* **Dynamiczny odczyt nazwy użytkownika GitHub (Fix 3.1)**:
  * Zastąpiono zahardkodowaną nazwę użytkownika `tkogut` w skrypcie [bootstrap.py](file:///home/tkogut/projects/agents-os-core/global_skills/swarm-bootstrapper/scripts/bootstrap.py) oraz [os-init](file:///home/tkogut/projects/agents-os-core/os-init) dynamicznym odpytywaniem przez `gh api user -q .login`.
  * Wdrożono solidny mechanizm fallback do zmiennych konfiguracyjnych git (`git config github.user` / `git config user.name`) w przypadku braku zalogowania w CLI.

* **Dynamiczne mapowanie użytkownika Windows w WSL2 (Fix 3.2)**:
  * Zastąpiono zahardkodowany profil Windows `admin_tk` w ścieżce do IDE w [os-init](file:///home/tkogut/projects/agents-os-core/os-init) dynamicznym wywołaniem systemowym `cmd.exe /c "echo %USERNAME%"`.
  * Dzięki temu edytor Antigravity IDE uruchamia się poprawnie u każdego użytkownika WSL.

* **Instalacja GitHub CLI (gh) przez APT zamiast Snap (Fix 3.3)**:
  * Zmieniono metodę instalacji `gh` w [INSTALL.sh](file:///home/tkogut/projects/agents-os-core/INSTALL.sh) ze `snap` na oficjalne repozytorium APT Debiana/Ubuntu.
  * Rozwiązuje to błąd braku demona `snapd`/`systemd` na domyślnych dystrybucjach WSL2.

* **Izolacja zależności Python w Virtualenv (Fix 3.4)**:
  * Wprowadzono tworzenie dedykowanego środowiska wirtualnego w katalogu `~/.antigravity/venv` podczas instalacji w [INSTALL.sh](file:///home/tkogut/projects/agents-os-core/INSTALL.sh).
  * Przeniesiono instalację bibliotek `GitPython` oraz `PyGithub` do venv, eliminując potrzebę używania ryzykownej flagi `--break-system-packages`.
  * Zaktualizowano [os-init](file:///home/tkogut/projects/agents-os-core/os-init), aby automatycznie używał interpretera z venv przy wywoływaniu bootstrappera.

---

*Zarządzanie wersją i dokumentacją: Antigravity Agent & tkogut.*
