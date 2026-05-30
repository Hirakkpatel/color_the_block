#!/usr/bin/env bash
# Package macOS .app into a distributable .dmg (agent 07)
# Usage: ./package-macos-dmg.sh [path-to.app]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

find_repo_root() {
  local dir="$SCRIPT_DIR"
  while [[ -n "$dir" && "$dir" != "/" ]]; do
    if [[ -f "$dir/pubspec.yaml" ]]; then
      echo "$dir"
      return 0
    fi
    dir="$(dirname "$dir")"
  done
  return 1
}

pubspec_app_name() {
  local root="$1"
  local name
  name="$(grep -E '^name:' "$root/pubspec.yaml" | head -1 | sed -E 's/^name:[[:space:]]*//')"
  echo "${name:-app}"
}

REPO_ROOT="$(find_repo_root)" || { echo "Error: pubspec.yaml not found" >&2; exit 1; }
APP_NAME="$(pubspec_app_name "$REPO_ROOT")"
RELEASE_DIR="$REPO_ROOT/build/macos/Build/Products/Release"
DEFAULT_APP="$RELEASE_DIR/${APP_NAME}.app"

if [[ -n "${1:-}" ]]; then
  APP_PATH="$1"
elif [[ -d "$DEFAULT_APP" ]]; then
  APP_PATH="$DEFAULT_APP"
else
  APP_PATH="$(find "$RELEASE_DIR" -maxdepth 1 -name '*.app' -type d 2>/dev/null | head -1)"
fi

OUT_DIR="$REPO_ROOT/build/macos/installer"
DMG_NAME="${APP_NAME}-macos.dmg"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Error: DMG packaging requires macOS." >&2
  exit 2
fi

if [[ -z "${APP_PATH:-}" || ! -d "$APP_PATH" ]]; then
  echo "Error: .app not found under $RELEASE_DIR — run build-apple.sh macos first." >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
DMG_PATH="$OUT_DIR/$DMG_NAME"
rm -f "$DMG_PATH"

echo "Creating DMG from $APP_PATH ..."
hdiutil create -volname "$APP_NAME" -srcfolder "$APP_PATH" -ov -format UDZO "$DMG_PATH"

echo "DMG: $DMG_PATH"
ls -lh "$DMG_PATH"
