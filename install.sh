#!/usr/bin/env bash
# Neptune user installation. No sudo, shell startup edits or agent installs.
(
set -euo pipefail
umask 077
version=0.1.0
base="https://github.com/BasKitana/neptune/releases/download/v$version"
root="$HOME/.neptune"
bin="$HOME/.local/bin/neptune"
owner="$root/.managed-v1"
fail() { printf 'Neptune: %s\n' "$*" >&2; exit 1; }
link() {
  if [[ -e "$bin" || -L "$bin" ]]; then
    [[ -L "$bin" && "$(readlink "$bin")" == "$root"/releases/*/neptune ]] || fail "Another neptune exists at $bin"
  fi
}
case "${1:-install}" in
  uninstall)
    [[ -f "$owner" ]] || fail "No managed installation"
    link
    if [[ -L "$bin" ]]; then unlink "$bin"; fi
    if [[ -d "$root/releases" ]]; then mv "$root/releases" "$root/backup-$(date +%s)-$$"; fi
    echo "Removed the command. Settings and archived binaries remain in $root."
    exit 0 ;;
  install|update) ;;
  *) fail "Usage: bash install.sh [install|update|uninstall]" ;;
esac
case "$(uname -s)-$(uname -m)" in
  Linux-x86_64) platform=linux-x64 ;;
  Linux-aarch64|Linux-arm64) platform=linux-arm64 ;;
  Darwin-arm64) platform=macos-arm64 ;;
  *) fail "Supported: Linux x64/ARM64 or Apple Silicon" ;;
esac
link
[[ ! -L "$root" && ! -L "$root/releases" ]] || fail "Unexpected symlink in install path"
[[ ! -e "$root/releases" || -f "$owner" ]] || fail "Unmanaged releases directory"
mkdir -p "$root/releases" "$(dirname "$bin")"
touch "$owner"
dest="$root/releases/$version"
if [[ ! -d "$dest" ]]; then
  tmp=$(mktemp -d "$root/.stage.XXXXXXXX")
  trap 'rm -rf -- "$tmp"' EXIT
  file="neptune-$platform.tar.gz"
  for item in "$file" checksums.txt; do
    if [[ -n "${NEPTUNE_LOCAL_DIST:-}" ]]; then cp "$NEPTUNE_LOCAL_DIST/$item" "$tmp/$item"
    else curl --proto '=https' --proto-redir '=https' -fsSL --retry 2 "$base/$item" -o "$tmp/$item"; fi
  done
  (
    cd "$tmp"
    expected=$(awk -v f="$file" '$2==f {print $1}' checksums.txt)
    [[ "$expected" =~ ^[a-f0-9]{64}$ ]] || fail "Missing checksum"
    if command -v sha256sum >/dev/null; then actual=$(sha256sum "$file"); else actual=$(shasum -a 256 "$file"); fi
    [[ "${actual%% *}" == "$expected" ]] || fail "Checksum mismatch"
    mkdir package
    tar -xzf "$file" -C package
    ./package/neptune doctor
  )
  mv "$tmp/package" "$dest"
fi
[[ "$("$dest/neptune" --version)" == "Neptune $version" ]] || fail "Version mismatch"
ln -sfn "$dest/neptune" "$bin"
echo "Installed $bin"
case ":$PATH:" in *":$HOME/.local/bin:"*) echo "Run neptune in a project folder." ;; *) echo 'Add ~/.local/bin to PATH or run ~/.local/bin/neptune.' ;; esac
)
