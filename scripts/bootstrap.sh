#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../app"

if command -v flutter >/dev/null 2>&1; then
  FLUTTER_BIN="flutter"
elif command -v flutter.bat >/dev/null 2>&1; then
  FLUTTER_BIN="flutter.bat"
else
  echo "Flutter not found on PATH (tried flutter and flutter.bat)." >&2
  exit 1
fi

"$FLUTTER_BIN" pub get
"$FLUTTER_BIN" doctor -v
echo "Bootstrap complete."
