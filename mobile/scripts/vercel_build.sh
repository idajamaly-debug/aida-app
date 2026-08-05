#!/usr/bin/env bash
set -euo pipefail

FLUTTER_VERSION="${FLUTTER_VERSION:-stable}"
FLUTTER_HOME="${FLUTTER_HOME:-$PWD/.vercel/flutter}"

if ! command -v flutter >/dev/null 2>&1; then
  echo "Flutter SDK not found. Installing Flutter ${FLUTTER_VERSION} for Vercel build..."
  mkdir -p "$(dirname "$FLUTTER_HOME")"
  if [ ! -d "$FLUTTER_HOME/.git" ]; then
    git clone --depth 1 --branch "$FLUTTER_VERSION" https://github.com/flutter/flutter.git "$FLUTTER_HOME"
  fi
  export PATH="$FLUTTER_HOME/bin:$PATH"
fi

flutter config --enable-web
flutter pub get
flutter build web --release --base-href /
