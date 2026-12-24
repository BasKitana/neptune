#!/usr/bin/env bash
set -euo pipefail
export HOME="$(mktemp -d)/test home"
export NEPTUNE_LOCAL_DIST="$PWD/dist"
mkdir -p "$HOME"
cp dist/checksums.txt "$HOME/good"
echo bad > dist/checksums.txt
if bash install.sh; then exit 1; fi
test ! -e "$HOME/.local/bin/neptune"
cp "$HOME/good" dist/checksums.txt
bash install.sh
cmd="$HOME/.local/bin/neptune"
"$cmd" doctor
"$cmd" agents
settings=$("$cmd" config)
echo '# keep' >> "$settings"
bash install.sh update
bash install.sh uninstall
test ! -L "$cmd"
grep -q '# keep' "$settings"
echo "Protected file" > "$cmd"
if bash install.sh; then exit 1; fi
grep -q 'Protected file' "$cmd"
