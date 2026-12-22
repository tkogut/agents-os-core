#!/usr/bin/env bash
# install-git-hooks.sh — Installs pre-commit hook enforcing R-ROLE-01 Swarm Governance
set -e

if [ "$#" -ge 1 ] && [ -n "$1" ]; then
    TARGET_DIR="$(realpath "$1" 2>/dev/null || true)"
    if [ -z "$TARGET_DIR" ] || [ ! -d "$TARGET_DIR" ] || [ ! -e "$TARGET_DIR/.git" ]; then
        echo "⚠️  $1 nie jest korzeniem repozytorium git (.git brak). Pomijam instalację."
        exit 0
    fi
    TOPLEVEL="$(git -C "$TARGET_DIR" rev-parse --show-toplevel 2>/dev/null || true)"
    if [ -z "$TOPLEVEL" ] || [ "$(realpath "$TOPLEVEL")" != "$TARGET_DIR" ]; then
        echo "⚠️  $TARGET_DIR nie jest własnym korzeniem repozytorium git. Pomijam instalację."
        exit 0
    fi
    REPO_ROOT="$TARGET_DIR"
else
    REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || true)"
    if [ -z "$REPO_ROOT" ]; then
        echo "⚠️  Brak repozytorium git w bieżącym katalogu. Pomijam instalację."
        exit 0
    fi
fi
HOOKS_DIR="$REPO_ROOT/.git/hooks"

if [ ! -d "$HOOKS_DIR" ]; then
    echo "⚠️  .git/hooks nie istnieje w $REPO_ROOT (np. powiązany worktree). Pomijam instalację."
    exit 0
fi

PRE_COMMIT="$HOOKS_DIR/pre-commit"

cat << 'EOF' > "$PRE_COMMIT"
#!/usr/bin/env bash
# AGENTS-OS Swarm Governance Pre-Commit Gate
SCRIPT_PATH="$(git rev-parse --show-toplevel 2>/dev/null)/scripts/check_coordinator_role.sh"
if [ -f "$SCRIPT_PATH" ]; then
    bash "$SCRIPT_PATH"
fi
EOF

chmod +x "$PRE_COMMIT"
echo "✅ Zainstalowano pre-commit hook Swarm Governance w $PRE_COMMIT"
