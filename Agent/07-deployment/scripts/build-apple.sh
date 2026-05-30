#!/usr/bin/env bash
# Agent 07 — Apple build script
# Usage: ./build-apple.sh [ipa|ios|ios-no-codesign|macos|macos-dmg|all] [--skip-tests] [--no-codesign]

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

REPO_ROOT="$(find_repo_root)" || { echo "Error: pubspec.yaml not found above $SCRIPT_DIR" >&2; exit 1; }
TARGET="${1:-ipa}"
SKIP_TESTS=false
NO_CODESIGN=false

shift || true
for arg in "$@"; do
  case "$arg" in
    --skip-tests) SKIP_TESTS=true ;;
    --no-codesign) NO_CODESIGN=true ;;
  esac
done

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Error: Apple builds require macOS + Xcode." >&2
  exit 2
fi

cd "$REPO_ROOT"

echo "=== Flutter doctor (Apple) ==="
flutter doctor

if [[ "$SKIP_TESTS" != "true" ]]; then
  echo "=== flutter test ==="
  flutter test
fi

case "$TARGET" in
  ios|ios-no-codesign)
    ARGS=(build ios --release)
    [[ "$NO_CODESIGN" == "true" || "$TARGET" == "ios-no-codesign" ]] && ARGS+=(--no-codesign)
    flutter "${ARGS[@]}"
    echo "iOS app: build/ios/iphoneos/Runner.app"
    ;;
  ipa)
    echo "=== flutter build ipa (TestFlight / App Store) ==="
    flutter build ipa --release
    echo "IPA output: build/ios/ipa/"
    ls -la build/ios/ipa/*.ipa 2>/dev/null || true
    ;;
  macos)
    flutter build macos --release
    APP="$(find build/macos/Build/Products/Release -maxdepth 1 -name '*.app' -type d 2>/dev/null | head -1)"
    echo "macOS app: ${APP:-build/macos/Build/Products/Release/<name>.app}"
    ;;
  macos-dmg)
    flutter build macos --release
    bash "$SCRIPT_DIR/package-macos-dmg.sh"
    ;;
  all)
    flutter build ios --release --no-codesign
    flutter build macos --release
    bash "$SCRIPT_DIR/package-macos-dmg.sh"
    ;;
  *)
    echo "Usage: $0 [ipa|ios|ios-no-codesign|macos|macos-dmg|all] [--skip-tests] [--no-codesign]" >&2
    exit 1
    ;;
esac
