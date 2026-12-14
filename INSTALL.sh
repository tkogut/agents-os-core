#!/bin/bash
# ==============================================================================
# AGENTS-OS v7.1 SWARM EDITION - UNIVERSAL INSTALLER
# Architekt: Antigravity Orchestrator & User tkogut
# ==============================================================================

set -e

# Ustalenie absolutnej ścieżki do katalogu instalatora
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 Rozpoczynam instalację AGENTS-OS v7.1 Swarm Edition z katalogu: $SCRIPT_DIR..."

# 1. Zależności systemu

if command -v agy &> /dev/null || [ -f "/usr/local/bin/agy" ] || [ -f "$HOME/.local/bin/agy" ]; then
    echo "Antigravity CLI (agy) jest już zainstalowane. Pomijam pobieranie."
else
    echo "Pobieranie i instalacja Antigravity CLI (Go Binary)..."
    # Dynamiczne pobranie adresu URL z oficjalnego manifestu wydań dla linux_amd64
    CLI_URL=$(curl -fsSL "https://antigravity-cli-auto-updater-974169037036.us-central1.run.app/manifests/linux_amd64.json" | grep -o '"url": *"[^"]*"' | sed 's/"url": *//;s/"//g')
    if [ -z "$CLI_URL" ]; then
        # Fallback w przypadku problemów z manifestem
        CLI_URL="https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.2-6109799369277440/linux-x64/cli_linux_x64.tar.gz"
    fi
    curl -fL -o antigravity.tar.gz "$CLI_URL"
    tar -xzf antigravity.tar.gz
    mv antigravity agy
    if sudo -n mv agy /usr/local/bin/ 2>/dev/null; then
        echo "✓ agy zainstalowany w /usr/local/bin"
    else
        mkdir -p "$HOME/.local/bin"
        mv agy "$HOME/.local/bin/"
        echo "✓ agy zainstalowany w $HOME/.local/bin"
    fi
    rm -f antigravity.tar.gz
fi

if ! command -v gh &> /dev/null; then
  echo "📦 Instalacja github-cli (gh) przez APT..."
  if sudo -n true 2>/dev/null; then
      sudo apt-get update -y &>/dev/null
      sudo apt-get install -y curl gpg &>/dev/null
      sudo mkdir -p /etc/apt/keyrings
      sudo chmod 0755 /etc/apt/keyrings
      curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null
      sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
      echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
      sudo apt-get update -y &>/dev/null
      sudo apt-get install -y gh &>/dev/null
      echo "✓ gh zainstalowany przez APT"
  else
      echo "⚠️ Brak bezhasłowego sudo. Próba instalacji interaktywnej gh..."
      if sudo apt-get update && sudo apt-get install -y curl gpg && \
         sudo mkdir -p /etc/apt/keyrings && sudo chmod 0755 /etc/apt/keyrings && \
         curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null && \
         sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg && \
         echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null && \
         sudo apt-get update && sudo apt-get install -y gh; then
          echo "✓ gh zainstalowany przez APT"
      else
          echo "⚠️ Nie udało się zainstalować gh. Zainstaluj ręcznie."
      fi
  fi
fi

echo "📦 Konfiguracja izolowanego środowiska Python (venv)..."
if python3 -m venv "$HOME/.antigravity/venv" 2>/dev/null; then
    "$HOME/.antigravity/venv/bin/pip" install --upgrade pip &>/dev/null || true
    echo "📦 Instalacja zależności Python (GitPython, PyGithub) w venv..."
    "$HOME/.antigravity/venv/bin/pip" install GitPython PyGithub
else
    echo "⚠️ Nie udało się utworzyć venv. Próba instalacji python3-venv..."
    if sudo -n true 2>/dev/null; then
        sudo apt-get update -y &>/dev/null
        sudo apt-get install -y python3-venv &>/dev/null
    else
        sudo apt-get update && sudo apt-get install -y python3-venv
    fi
    
    if python3 -m venv "$HOME/.antigravity/venv" 2>/dev/null; then
        "$HOME/.antigravity/venv/bin/pip" install --upgrade pip &>/dev/null || true
        echo "📦 Instalacja zależności Python (GitPython, PyGithub) w venv..."
        "$HOME/.antigravity/venv/bin/pip" install GitPython PyGithub
    else
        echo "⚠️ Nie można utworzyć venv. Instalacja globalna bibliotek Python..."
        pip3 install GitPython PyGithub --break-system-packages || pip3 install GitPython PyGithub || echo "⚠️ Nie udało się zainstalować zależności Pythona."
    fi
fi

# 2. Integracja z modułem kompresji tożsamości (Caveman) oraz konfiguracja Gita
echo "🛡️ Integracja z modułem kompresji tożsamości (Caveman)..."

echo "⚙️ Konfiguracja parametrów synchronizacji Git (pull.rebase true, merge.conflictstyle diff3)..."
git config --global pull.rebase true 2>/dev/null || true
git config --global merge.conflictstyle diff3 2>/dev/null || true
git config --global core.symlinks true 2>/dev/null || true
if [ -z "$(git config --global user.name 2>/dev/null)" ]; then
    git config --global user.name "tkogut" 2>/dev/null || true
fi
if [ -z "$(git config --global user.email 2>/dev/null)" ]; then
    git config --global user.email "tkogut9@gmail.com" 2>/dev/null || true
fi
if git rev-parse --is-inside-work-tree &>/dev/null; then
    git config --local pull.rebase true 2>/dev/null || true
    git config --local merge.conflictstyle diff3 2>/dev/null || true
    git config --local core.symlinks true 2>/dev/null || true
fi

# 3. Kopiowanie The Vault
AGY_DIR="$HOME/.antigravity"
VAULT_DIR="$AGY_DIR/templates/v7.1-swarm"

# Czyszczenie starych wersji szablonów w celu zachowania czystości systemu
echo "🧹 Czyszczenie starych szablonów..."
for old_tmpl in v5.0-swarm v6.0-swarm v6.2-swarm v6.5-swarm v7.0-swarm; do
    if [ -d "$AGY_DIR/templates/$old_tmpl" ]; then
        rm -rf "$AGY_DIR/templates/$old_tmpl"
        echo "   ✓ Usunięto przestarzały szablon $old_tmpl"
    fi
done

# Automatyczna synchronizacja skilli przed wdrożeniem szablonu
if [ -f "$SCRIPT_DIR/scripts/sync-skills.sh" ]; then
    bash "$SCRIPT_DIR/scripts/sync-skills.sh"
fi

echo "✨ Deploy: The Template Vault (Złoty Standard)..."
mkdir -p "$VAULT_DIR"
cp -ra "$SCRIPT_DIR/vault/." "$VAULT_DIR/"

echo "🔗 Konfiguracja dowiązań symbolicznych skilli Claude Code (.claude/skills/)..."
mkdir -p "$VAULT_DIR/.claude/skills"
for skill_item in "$VAULT_DIR"/.agents/skills/*; do
    if [ -d "$skill_item" ]; then
        skill_name=$(basename "$skill_item")
        (cd "$VAULT_DIR/.claude/skills" && ln -sfn "../../.agents/skills/$skill_name" "$skill_name")
    fi
done

# 4. Globalne Umiejętności (Skille)
echo "🧠 Wdrażanie systemów automatyzacji (Swarm Bootstrapper)..."
mkdir -p "$AGY_DIR/skills/swarm-bootstrapper"
cp -ra "$SCRIPT_DIR/global_skills/swarm-bootstrapper/." "$AGY_DIR/skills/swarm-bootstrapper/"

mkdir -p "$AGY_DIR/skills/browser-connectivity"
cp -ra "$SCRIPT_DIR/global_skills/browser-connectivity/." "$AGY_DIR/skills/browser-connectivity/"

mkdir -p "$AGY_DIR/skills/github-orchestrator"
cp -ra "$SCRIPT_DIR/global_skills/github-orchestrator/." "$AGY_DIR/skills/github-orchestrator/"

mkdir -p "$AGY_DIR/skills/logic-auditor"
cp -ra "$SCRIPT_DIR/global_skills/logic-auditor/." "$AGY_DIR/skills/logic-auditor/"

mkdir -p "$AGY_DIR/skills/skill-rebuild"
cp -ra "$SCRIPT_DIR/global_skills/skill-rebuild/." "$AGY_DIR/skills/skill-rebuild/"

mkdir -p "$AGY_DIR/skills/deploy-to-vps"
cp -ra "$SCRIPT_DIR/global_skills/deploy-to-vps/." "$AGY_DIR/skills/deploy-to-vps/"

echo "⚙️ Pobieranie katalogu skilli RAG..."
mkdir -p "$VAULT_DIR/.agents/specs"
curl -fsSL -o "$VAULT_DIR/.agents/specs/awesome-skills-catalog.md" "https://raw.githubusercontent.com/sickn33/antigravity-awesome-skills/main/CATALOG.md" || echo "⚠️  Nie udało się pobrać katalogu skilli."

echo "⚙️ Rejestracja narzędzi systemowych (backend)..."
# UWAGA: narzędzia poniżej są rejestrowane jako SYMLINKI do $SCRIPT_DIR, nie jako
# kopie (cp). Przed 2026-11-02 instalacja kopiowała pliki, więc zainstalowana
# wersja cicho się starzała względem repo i raz spowodowało to realny incydent
# bezpieczeństwa: nieaktualna binarka os-upgrade-project (bez self-run guarda
# i bez wpisu PreToolUse w szablonie) została uruchomiona na samym repo
# agents-os-core i skasowała aktywny guard PreToolUse z .claude/settings.json
# (patrz PR #40). Symlink eliminuje ten dryf całkowicie — binarka na PATH
# zawsze odzwierciedla aktualny stan repo, z którego uruchomiono INSTALL.sh.
if [ -f "$SCRIPT_DIR/os-init" ]; then
    # Sprzątanie: usuń stary plik os-init z v4.x jeśli istnieje w PATH
    sudo -n rm -f /usr/local/bin/os-init 2>/dev/null || rm -f "$HOME/.local/bin/os-init" 2>/dev/null || true

    if sudo -n ln -sf "$SCRIPT_DIR/os-init" /usr/local/bin/os-init-run 2>/dev/null; then
        echo "✓ os-init-run zarejestrowany w /usr/local/bin/os-init-run (symlink -> $SCRIPT_DIR/os-init)"
    else
        mkdir -p "$HOME/.local/bin"
        ln -sf "$SCRIPT_DIR/os-init" "$HOME/.local/bin/os-init-run"
        echo "✓ os-init-run zarejestrowany w $HOME/.local/bin/os-init-run (symlink -> $SCRIPT_DIR/os-init)"
    fi
fi

# --------------------------------------------------------------------------- #
# os-init-claude (VS Code + Claude Code)
# --------------------------------------------------------------------------- #
if [ -f "$SCRIPT_DIR/os-init-claude" ]; then
    sudo -n rm -f /usr/local/bin/os-init-claude 2>/dev/null || rm -f "$HOME/.local/bin/os-init-claude" 2>/dev/null || true

    if sudo -n ln -sf "$SCRIPT_DIR/os-init-claude" /usr/local/bin/os-init-claude-run 2>/dev/null; then
        echo "✓ os-init-claude-run zarejestrowany w /usr/local/bin/os-init-claude-run (symlink -> $SCRIPT_DIR/os-init-claude)"
    else
        mkdir -p "$HOME/.local/bin"
        ln -sf "$SCRIPT_DIR/os-init-claude" "$HOME/.local/bin/os-init-claude-run"
        echo "✓ os-init-claude-run zarejestrowany w $HOME/.local/bin/os-init-claude-run (symlink -> $SCRIPT_DIR/os-init-claude)"
    fi
fi

# --------------------------------------------------------------------------- #
# bootstrap-claude.py (Claude Code bootstrapper)
# --------------------------------------------------------------------------- #
BOOTSTRAP_CLAUDE_SRC="$SCRIPT_DIR/global_skills/swarm-bootstrapper/scripts/bootstrap-claude.py"
if [ -f "$BOOTSTRAP_CLAUDE_SRC" ]; then
    cp "$BOOTSTRAP_CLAUDE_SRC" "$HOME/.antigravity/skills/swarm-bootstrapper/scripts/bootstrap-claude.py" 2>/dev/null || true
    echo "✓ bootstrap-claude.py skopiowany do ~/.antigravity/skills/"
fi

if [ -f "$SCRIPT_DIR/os-add-skill" ]; then
    # Sprzątanie: usuń stary plik os-add-skill-run z v4.1.x jeśli istnieje
    sudo -n rm -f /usr/local/bin/os-add-skill-run 2>/dev/null || rm -f "$HOME/.local/bin/os-add-skill-run" 2>/dev/null || true

    if sudo -n ln -sf "$SCRIPT_DIR/os-add-skill" /usr/local/bin/os-add-skill 2>/dev/null; then
        echo "✓ os-add-skill zainstalowany w /usr/local/bin/os-add-skill (symlink -> $SCRIPT_DIR/os-add-skill)"
    else
        mkdir -p "$HOME/.local/bin"
        ln -sf "$SCRIPT_DIR/os-add-skill" "$HOME/.local/bin/os-add-skill"
        echo "✓ os-add-skill zainstalowany w $HOME/.local/bin/os-add-skill (symlink -> $SCRIPT_DIR/os-add-skill)"
    fi
fi

if [ -f "$SCRIPT_DIR/os-run-builder" ]; then
    if sudo -n ln -sf "$SCRIPT_DIR/os-run-builder" /usr/local/bin/os-run-builder 2>/dev/null; then
        echo "✓ os-run-builder zainstalowany w /usr/local/bin/os-run-builder (symlink -> $SCRIPT_DIR/os-run-builder)"
    else
        mkdir -p "$HOME/.local/bin"
        ln -sf "$SCRIPT_DIR/os-run-builder" "$HOME/.local/bin/os-run-builder"
        echo "✓ os-run-builder zainstalowany w $HOME/.local/bin/os-run-builder (symlink -> $SCRIPT_DIR/os-run-builder)"
    fi
fi

if [ -f "$SCRIPT_DIR/os-upgrade-project" ]; then
    if sudo -n ln -sf "$SCRIPT_DIR/os-upgrade-project" /usr/local/bin/os-upgrade-project 2>/dev/null; then
        echo "✓ os-upgrade-project zainstalowany w /usr/local/bin/os-upgrade-project (symlink -> $SCRIPT_DIR/os-upgrade-project)"
    else
        mkdir -p "$HOME/.local/bin"
        ln -sf "$SCRIPT_DIR/os-upgrade-project" "$HOME/.local/bin/os-upgrade-project"
        echo "✓ os-upgrade-project zainstalowany w $HOME/.local/bin/os-upgrade-project (symlink -> $SCRIPT_DIR/os-upgrade-project)"
    fi
fi

if [ -f "$SCRIPT_DIR/os-publish-knowledge" ]; then
    if sudo -n ln -sf "$SCRIPT_DIR/os-publish-knowledge" /usr/local/bin/os-publish-knowledge 2>/dev/null; then
        echo "✓ os-publish-knowledge zainstalowany w /usr/local/bin/os-publish-knowledge (symlink -> $SCRIPT_DIR/os-publish-knowledge)"
    else
        mkdir -p "$HOME/.local/bin"
        ln -sf "$SCRIPT_DIR/os-publish-knowledge" "$HOME/.local/bin/os-publish-knowledge"
        echo "✓ os-publish-knowledge zainstalowany w $HOME/.local/bin/os-publish-knowledge (symlink -> $SCRIPT_DIR/os-publish-knowledge)"
    fi
fi

echo "⚙️ Automatyczna generacja skrótów komend ukośnika (/) dla skilli..."
python3 "$SCRIPT_DIR/scripts/generate_commands.py"

echo "⚙️ Generowanie i rejestracja konfiguracji powłoki w ~/.bashrc.d/antigravity..."
mkdir -p "$HOME/.bashrc.d"
cat << 'EOF' > "$HOME/.bashrc.d/antigravity"
# Antigravity launch function for IDE
antigravity() {
    local win_user
    win_user=$(cmd.exe /c "echo %USERNAME%" 2>/dev/null | tr -d '\r')
    if [ -z "$win_user" ]; then
        local user_dir
        for user_dir in /mnt/c/Users/*; do
            if [ -f "${user_dir}/AppData/Local/Programs/Antigravity IDE/bin/antigravity-ide" ]; then
                win_user=$(basename "$user_dir")
                break
            fi
        done
    fi
    if [ -z "$win_user" ]; then
        win_user="admin_tk"
    fi
    "/mnt/c/Users/${win_user}/AppData/Local/Programs/Antigravity IDE/bin/antigravity-ide" --remote wsl+Ubuntu "$(pwd)"
}
alias antigravity-ide='antigravity'

# ==============================================================================
# os-init <nazwa-projektu>
# Shell function wrapper — umożliwia cd do nowego projektu po jego utworzeniu.
# Wywołuje właściwy skrypt os-init-run, a następnie wchodzi do nowego katalogu.
# ==============================================================================
os-init() {
    local script
    # Szukaj zainstalowanego skryptu
    if command -v os-init-run &>/dev/null; then
        script="os-init-run"
    elif [ -f "$HOME/.local/bin/os-init-run" ]; then
        script="$HOME/.local/bin/os-init-run"
    elif [ -f "/usr/local/bin/os-init-run" ]; then
        script="/usr/local/bin/os-init-run"
    else
        echo "❌ os-init: skrypt nie znaleziony. Uruchom INSTALL.sh."
        return 1
    fi

    # Uruchom skrypt i przechwytuj ścieżkę projektu
    local output
    output=$(bash "$script" "$@")
    local exit_code=$?

    # Wyświetl cały output
    echo "$output"

    if [ $exit_code -ne 0 ]; then
        return $exit_code
    fi

    # Wyciągnij ścieżkę i wejdź do folderu projektu
    local project_dir
    project_dir=$(echo "$output" | grep "^__PROJECT_DIR__:" | sed 's/^__PROJECT_DIR__://')
    if [ -n "$project_dir" ] && [ -d "$project_dir" ]; then
        echo ""
        echo "🔀 Przechodzę do katalogu projektu..."
        cd "$project_dir" && echo "📁 Jesteś w: $(pwd)"
    fi
}

# ==============================================================================
# os-init-claude <nazwa-projektu>
# Shell function wrapper dla Claude Code — analogia os-init.
# Tworzy projekt Agent-Swarm z CLAUDE.md + .claude/commands/ i otwiera VS Code.
# ==============================================================================
os-init-claude() {
    local script
    if command -v os-init-claude-run &>/dev/null; then
        script="os-init-claude-run"
    elif [ -f "$HOME/.local/bin/os-init-claude-run" ]; then
        script="$HOME/.local/bin/os-init-claude-run"
    elif [ -f "/usr/local/bin/os-init-claude-run" ]; then
        script="/usr/local/bin/os-init-claude-run"
    else
        echo "❌ os-init-claude: skrypt nie znaleziony. Uruchom INSTALL.sh."
        return 1
    fi

    local output
    output=$(bash "$script" "$@")
    local exit_code=$?

    echo "$output" | grep -v "^__PROJECT_DIR__:"

    if [ $exit_code -ne 0 ]; then
        return $exit_code
    fi

    local project_dir
    project_dir=$(echo "$output" | grep "^__PROJECT_DIR__:" | sed 's/^__PROJECT_DIR__://')
    if [ -n "$project_dir" ] && [ -d "$project_dir" ]; then
        echo ""
        echo "🔀 Przechodzę do katalogu projektu..."
        cd "$project_dir" && echo "📁 Jesteś w: $(pwd)"
    fi
}

# Skrót do wklejania obrazów ze schowka Windows (WSL)
alias clip2img="powershell.exe -Command 'Add-Type -AssemblyName System.Windows.Forms; \$img = [System.Windows.Forms.Clipboard]::GetImage(); if (\$img -ne \$null) { [System.IO.Directory]::CreateDirectory(\"tmp\") | Out-Null; \$img.Save(\"tmp/clip.png\", [System.Drawing.Imaging.ImageFormat]::Png); echo \"✓ Zapisano w tmp/clip.png\" } else { echo \"❌ Brak obrazu w schowku\" }'"

EOF
chmod +x "$HOME/.bashrc.d/antigravity"
echo "✓ Plik ~/.bashrc.d/antigravity został zapisany."

# Dodaj do ~/.bashrc
if ! grep -q "source ~/.bashrc.d/antigravity" "$HOME/.bashrc" 2>/dev/null; then
    echo "" >> "$HOME/.bashrc"
    echo "# Import Antigravity environment settings" >> "$HOME/.bashrc"
    echo "source ~/.bashrc.d/antigravity" >> "$HOME/.bashrc"
    echo "✓ Dodano import do ~/.bashrc"
fi

# 5. Instalacja rozszerzenia WSL dla Antigravity IDE
echo "🔌 Konfiguracja integracji WSL dla Antigravity IDE..."
IDE_BIN=""
for user_dir in /mnt/c/Users/*; do
    if [ -f "${user_dir}/AppData/Local/Programs/Antigravity IDE/bin/antigravity-ide" ]; then
        IDE_BIN="${user_dir}/AppData/Local/Programs/Antigravity IDE/bin/antigravity-ide"
        break
    fi
done

if [ -z "$IDE_BIN" ]; then
    WIN_USER=$(cmd.exe /c "echo %USERNAME%" 2>/dev/null | tr -d '\r')
    if [ -n "$WIN_USER" ] && [ -f "/mnt/c/Users/${WIN_USER}/AppData/Local/Programs/Antigravity IDE/bin/antigravity-ide" ]; then
        IDE_BIN="/mnt/c/Users/${WIN_USER}/AppData/Local/Programs/Antigravity IDE/bin/antigravity-ide"
    fi
fi

if [ -n "$IDE_BIN" ]; then
    echo "   📦 Instalacja rozszerzenia Remote - WSL (krok opcjonalny)..."
    WSL_EXT_RC=0
    WSL_EXT_OUT=$(timeout 120 "$IDE_BIN" --install-extension ms-vscode-remote.remote-wsl 2>&1) || WSL_EXT_RC=$?
    if [ "$WSL_EXT_RC" -eq 0 ]; then
        echo "   ✓ Rozszerzenie Remote - WSL zainstalowane pomyślnie."
    else
        echo "   ⚠️  Nie udało się zainstalować rozszerzenia Remote - WSL (kod wyjścia: $WSL_EXT_RC). Instalacja trwa dalej."
        # Pokaż rzeczywistą przyczynę (bez szumu logów wewnętrznych IDE), zamiast ją ukrywać.
        echo "$WSL_EXT_OUT" | grep -v -E '^\[createInstance\]|^Installing extensions' | grep -v '^[[:space:]]*$' | tail -3 | sed 's/^/      Przyczyna: /'
        if echo "$WSL_EXT_OUT" | grep -qi 'certificate'; then
            echo "      Wskazówka: błąd certyfikatu TLS (np. firmowy proxy / inspekcja SSL): dodaj certyfikat firmowy do zaufanych w Windows."
        fi
        echo "      Krok jest opcjonalny: Antigravity może łączyć się z WSL bez tego rozszerzenia."
        echo "      Ręcznie: \"$IDE_BIN\" --install-extension ms-vscode-remote.remote-wsl"
    fi
else
    echo "   ⚠️  Nie odnaleziono instalacji Antigravity IDE w systemie Windows."
fi

echo ""
echo "ℹ️  Aby aktywować os-init i os-add-skill w bieżącym terminalu:"
echo "   source ~/.bashrc.d/antigravity"

# 5b. Konfiguracja środowiska CLI & Voice (Antigravity CLI; Claude CLI w kroku 5c)
echo "🎙️ Konfiguracja środowiska CLI & Voice (Antigravity CLI)..."
AGY_CLI_DIR="$HOME/.gemini/antigravity-cli"
AGY_KEYBINDINGS="$AGY_CLI_DIR/keybindings.json"
mkdir -p "$AGY_CLI_DIR"
python3 - "$AGY_KEYBINDINGS" << 'PYEOF' || echo "⚠️  Nie udało się zaktualizować $AGY_KEYBINDINGS (pomijam)."
import json
import os
import sys

path = sys.argv[1]
data = {}
if os.path.exists(path):
    try:
        with open(path, "r", encoding="utf-8") as f:
            loaded = json.load(f)
        if isinstance(loaded, dict):
            data = loaded
        else:
            print(f"⚠️  {path} nie jest obiektem JSON — pozostawiam bez zmian.")
            sys.exit(0)
    except Exception as exc:
        print(f"⚠️  Niepoprawny JSON w {path} ({exc}) — pozostawiam bez zmian.")
        sys.exit(0)

if "voice.start_dictation" not in data:
    data["voice.start_dictation"] = ["ctrl+space"]
    with open(path, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=2)
        f.write("\n")
    print(f"✓ Skonfigurowano dyktowanie Antigravity CLI (Ctrl+Space) w {path}")
else:
    print(f"✓ Dyktowanie Antigravity CLI jest już skonfigurowane w {path}: {data['voice.start_dictation']}")
PYEOF

# Diagnostyka warstwy audio (niewymagana krytycznie — nie przerywa instalacji)
if grep -qi microsoft /proc/version 2>/dev/null; then
    if [ -S "/mnt/wslg/PulseServer" ] || [ -n "${PULSE_SERVER:-}" ]; then
        echo "✓ Wykryto serwer audio WSLg PulseAudio (${PULSE_SERVER:-/mnt/wslg/PulseServer})."
    else
        echo "ℹ️  Brak gniazda /mnt/wslg/PulseServer (jeśli pracujesz bez WSLg/lokalnie przez SSH, dla głosu użyj 'agy mic-serve')."
    fi
    if ! command -v pactl &> /dev/null || ! command -v sox &> /dev/null || ! dpkg -s libsox-fmt-pulse &> /dev/null; then
        echo "ℹ️  Audio WSL dla głosu (wspólny zestaw dla agy i claude): sudo apt install pulseaudio-utils sox libsox-fmt-pulse"
    else
        echo "✓ Narzędzia audio WSL (pactl + sox + libsox-fmt-pulse) zainstalowane."
    fi
else
    if [ -n "${PULSE_SERVER:-}" ]; then
        echo "✓ Wykryto serwer audio PulseAudio (${PULSE_SERVER})."
    fi
    if ! command -v pactl &> /dev/null || ! command -v sox &> /dev/null; then
        echo "ℹ️  Opcjonalne narzędzia audio dla diagnostyki głosu: sudo apt-get install -y pulseaudio-utils sox"
    fi
fi

# 5c. Claude Code CLI — Voice (/voice): weryfikacja środowiska. Ustawienia (~/.claude/settings.json)
# zapisuje sam Claude Code po /voice i /config — skrypt ich nie modyfikuje. Wartości zmiennych nie są wypisywane.
echo "🎙️ Weryfikacja środowiska Voice dla Claude Code CLI..."
if command -v claude &> /dev/null; then
    echo "✓ Wykryto Claude Code CLI ($(claude --version 2>/dev/null | head -n 1))."
    if grep -qi microsoft /proc/version 2>/dev/null; then
        if [ -S "/mnt/wslg/PulseServer" ]; then
            echo "✓ WSLg PulseAudio dostępny dla dyktowania Claude CLI."
        else
            echo "⚠️  Brak /mnt/wslg/PulseServer: /voice w Claude CLI wymaga WSL2 z WSLg (WSL1 -> Claude Code natywnie w Windows)."
        fi
        if ! command -v rec &> /dev/null || ! dpkg -s libsox-fmt-pulse &> /dev/null; then
            echo "ℹ️  Audio WSL dla /voice (wspólny zestaw dla agy i claude): sudo apt install pulseaudio-utils sox libsox-fmt-pulse"
        else
            echo "✓ SoX z backendem PulseAudio (rec + libsox-fmt-pulse) zainstalowany."
        fi
    elif [ "$(uname -s)" = "Linux" ] && ! command -v rec &> /dev/null && ! command -v arecord &> /dev/null; then
        echo "ℹ️  Zapasowy rejestrator dla /voice: sudo apt-get install sox (lub alsa-utils)"
    fi
    if [ -n "${ANTHROPIC_API_KEY:-}" ] || [ -n "${ANTHROPIC_AUTH_TOKEN:-}" ]; then
        echo "⚠️  Ustawiona zmienna ANTHROPIC_API_KEY / ANTHROPIC_AUTH_TOKEN: dyktowanie Claude CLI wymaga logowania claude.ai (/login) bez tych zmiennych."
    fi
    if [ -n "${SSH_CONNECTION:-}" ]; then
        echo "ℹ️  Sesja SSH: dyktowanie Claude CLI wymaga lokalnego mikrofonu (niedostępne przez SSH)."
    fi
    echo "   Aktywacja: w sesji claude wpisz /voice (hold: przytrzymaj Space; /voice tap = tryb toggle); język: /config -> language (np. pl)."
else
    echo "ℹ️  Claude Code CLI nie jest zainstalowany — pomijam weryfikację Voice."
fi

# 6. Autoryzacja i logowanie do usług CLI (tylko w trybie interaktywnym)
if [ -t 0 ]; then
    echo "🔑 Wykryto terminal interaktywny. Konfiguracja autoryzacji CLI..."
    
    # Logowanie GitHub CLI
    if command -v gh &> /dev/null; then
        if ! gh auth status &>/dev/null; then
            echo "🐙 Logowanie do GitHub CLI (wymagane do synchronizacji repozytoriów):"
            gh auth login || echo "⚠️ Pominięto autoryzację GitHub."
        else
            echo "✓ GitHub CLI jest już zalogowany."
        fi
    fi
    
    # Logowanie Antigravity CLI
    if command -v agy &> /dev/null; then
        echo "🪐 Uruchamianie logowania do Antigravity CLI..."
        # Wywołanie agy bez parametrów lub wymuszające logowanie
        # (Większość wersji agy automatycznie wyzwala flow logowania przy pierwszym użyciu)
        agy --version &>/dev/null || echo "⚠️ Nie udało się sprawdzić statusu logowania agy."
        
        echo "🛡️ Instalacja wtyczki Caveman w agy..."
        agy plugin install https://github.com/juliusbrussee/caveman || echo "⚠️ Nie udało się zainstalować wtyczki Caveman (zaloguj się i zainstaluj ręcznie: agy plugin install https://github.com/juliusbrussee/caveman)."
    fi
else
    echo "🖥️ Środowisko nieinteraktywne. Pomijam autoryzację CLI (wykonaj ręcznie po instalacji)."
fi

echo "===================================================================="
echo "✅ DEPLOY ZAKOŃCZONY SUKCESEM: AGENTS-OS v7.1 SWARM GOTOWY."
echo ""
echo "🚀 NAJWAŻNIEJSZE KOMENDY SYSTEMOWE:"
echo "  1. Aktywacja powłoki w bieżącym terminalu:"
echo "     source ~/.bashrc.d/antigravity"
echo ""
echo "  2. Tworzenie nowego projektu:"
echo "     • os-init nazwa-projektu         → Tworzy projekt i otwiera Antigravity IDE"
echo "     • os-init-claude nazwa-projektu  → Tworzy projekt zoptymalizowany pod VS Code / Claude Code"
echo ""
echo "  3. Modernizacja istniejących projektów:"
echo "     • os-upgrade-project [ścieżka]   → Migracja do v7.1 (auto-sync, union-merge, hooki, 80+ skilli)"
echo ""
echo "  4. Zarządzanie skillami i pracą agentów:"
echo "     • os-add-skill nazwa-skilla      → Pobiera skill z bazy 1400+ skilli RAG (sickn33)"
echo "     • os-publish-knowledge [--ingest]→ Publikacja wiedzy z projektu do Sejfu z opcjonalnym INGEST"
echo "     • os-run-builder nazwa-gałęzi    → Przygotowuje odizolowane Git Worktree (tmp/worktrees/)"
echo "     • /grill-me                      → Pre-flight wywiad architektoniczny w czacie agenta
     • /swarm-onboarding              → Automatyczny onboarding i zrzut kontekstu dla nowego agenta"
echo ""
echo "📦 Co dzieje się automatycznie przy tworzeniu/upgrade projektu:"
echo "   ✓ Kopiuje Złoty Standard (Vault) wraz z 80+ skillami (w tym 36 skilli OM, deploy-to-vps)"
echo "   ✓ Wdraża bezkonfliktowy auto-sync (.gitattributes merge=union dla MEMORY/task)"
echo "   ✓ Bezpieczne hooki cyklu życia (automatyczny pull/push z ochroną gałęzi main)"
echo "   ✓ Automatyczne dowiązania symboliczne skilli (.claude/skills/* dla Claude Code)"
echo "   ✓ Gotowy wzorzec auto-deployu na VPS (deploy-to-vps: GitHub Actions + Docker + volume permissions)"
echo "   ✓ Tworzy repozytorium GitHub, robi initial commit i otwiera właściwe IDE"
echo ""
echo "🎙️ ŚRODOWISKO CLI & VOICE:"
echo "  • Antigravity CLI (agy):"
echo "    - Dyktowanie: Ctrl+Space (toggle: raz start, Enter/Ctrl+Space stop, Esc anuluj; zapisane w ~/.gemini/antigravity-cli/keybindings.json)"
echo "    - Rozmowa Live: /voice live (F6 start/mute, Shift+F6 mute, F7 koniec); jednorazowo /logout + login jeśli brak uprawnień transkrypcji"
echo "    - Terminal IDE bez mrugania: uruchom w agy '/config' -> Rendering Mode -> always (altScreenMode)"
echo "    - Błąd zajętego strumienia: sprawdź osierocone 'agy --hub' (PPID=1) przez 'ps -ef | grep agy'"
echo "  • Claude Code CLI (claude):"
echo "    - Aktywacja: /voice (zapis w ~/.claude/settings.json: voice.enabled, voice.mode); wymaga logowania claude.ai (/login)"
echo "    - Skrót: Space — hold (przytrzymaj, mów, puść) lub /voice tap (toggle); Esc anuluje; rebind: voice:pushToTalk w ~/.claude/keybindings.json"
echo "    - Język dyktowania: /config -> language (np. pl); WSL: WSLg + sudo apt install sox libsox-fmt-pulse, potem restart claude"
echo "    - Terminal IDE bez autorepeat (hold wpisuje 1-2 spacje): przełącz na /voice tap"
echo "===================================================================="
