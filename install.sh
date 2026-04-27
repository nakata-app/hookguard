#!/usr/bin/env bash
# hookguard installer
set -e

HOOK_DIR="${1:-global}"

if [ "$HOOK_DIR" = "global" ]; then
    TARGET="$HOME/.git-templates/hooks"
    mkdir -p "$TARGET"
    cp pre-push "$TARGET/pre-push"
    chmod +x "$TARGET/pre-push"
    git config --global core.hooksPath "$TARGET"
    echo "[hookguard] installed globally → $TARGET"
    echo "[hookguard] applies to all repos on this machine"
else
    TARGET=".git/hooks"
    if [ ! -d "$TARGET" ]; then
        echo "[hookguard] error: not in a git repo" >&2
        exit 1
    fi
    cp pre-push "$TARGET/pre-push"
    chmod +x "$TARGET/pre-push"
    echo "[hookguard] installed locally → $TARGET"
fi
