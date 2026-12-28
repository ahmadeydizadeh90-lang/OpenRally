#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

: "${OPENRALLY_RELEASE_KEYSTORE:?Set OPENRALLY_RELEASE_KEYSTORE to your private release keystore path}"
: "${OPENRALLY_KEYSTORE_PASSWORD:?Set OPENRALLY_KEYSTORE_PASSWORD}"
: "${OPENRALLY_KEY_ALIAS:?Set OPENRALLY_KEY_ALIAS}"
: "${OPENRALLY_KEY_PASSWORD:?Set OPENRALLY_KEY_PASSWORD}"

if [ ! -f "$OPENRALLY_RELEASE_KEYSTORE" ]; then
  echo "Release keystore not found: $OPENRALLY_RELEASE_KEYSTORE" >&2
  exit 1
fi

npm ci
npm run build
npx cap sync android

cd android
./gradlew assembleRelease
cd "$ROOT"

SOURCE_APK="$ROOT/android/app/build/outputs/apk/release/app-release.apk"
if [ ! -s "$SOURCE_APK" ]; then
  echo "Release APK was not created: $SOURCE_APK" >&2
  exit 1
fi

mkdir -p "$ROOT/dist"
DEST="$ROOT/dist/machine-rally-release.apk"
cp "$SOURCE_APK" "$DEST"
echo "Release APK ready: $DEST"
