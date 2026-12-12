#!/usr/bin/env bash
# Installs or updates claude-admin on this computer (root-owned, in /usr/local/bin).
#   curl -fsSL https://raw.githubusercontent.com/onebigunicorn/claude-admin/main/install.sh | bash
set -euo pipefail
SRC=https://raw.githubusercontent.com/onebigunicorn/claude-admin/main/claude-admin
T=$(mktemp); trap 'rm -f "$T"' EXIT
curl -fsSL "$SRC" -o "$T"
head -1 "$T" | grep -q '^#!/usr/bin/env bash' && bash -n "$T" || { echo "The download doesn't look right; nothing changed." >&2; exit 1; }
echo "Installing claude-admin (asks for your password once)…"
sudo install -m 755 -o root -g root "$T" /usr/local/bin/claude-admin
rm -f "$HOME/bin/claude-admin"; hash -r
echo "Installed: /usr/local/bin/claude-admin"
echo
/usr/local/bin/claude-admin help
echo
/usr/local/bin/claude-admin status
