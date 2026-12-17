#!/bin/bash
# Installs the git-root-sync launchd agent pointing at this folder. Safe to re-run.
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
LABEL=com.tomasperaxelw.git-root-sync
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"
mkdir -p "$HOME/.config/git-root-sync" "$HOME/Library/LaunchAgents" "$HOME/Library/Logs"
[ -f "$HOME/.config/git-root-sync/repos" ] || cp "$DIR/repos.example" "$HOME/.config/git-root-sync/repos"
sed -e "s#__SCRIPT__#$DIR/git-root-sync#" -e "s#__LOGS__#$HOME/Library/Logs#" "$DIR/$LABEL.plist.template" > "$PLIST"
plutil -lint -s "$PLIST"
launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$PLIST"
echo "Installed $LABEL -> $DIR/git-root-sync"
