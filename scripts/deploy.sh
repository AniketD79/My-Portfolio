#!/usr/bin/env bash
# Build the Flutter web app and deploy it to Firebase Hosting.
#
# Flutter's output file names (main.dart.js, flutter_bootstrap.js, the icon
# font and other assets) are the same on every build, so browsers can keep
# serving an old copy. This script gives each deploy fresh URLs:
#   main.dart.js?v=<hash>, flutter_bootstrap.js?v=<hash>, v/<hash>/assets/…
#
# Usage: ./scripts/deploy.sh            # hosting only
#        ./scripts/deploy.sh --rules    # hosting + Firestore rules
#        ./scripts/deploy.sh --dry-run  # build + cache-bust only, no deploy
set -euo pipefail
cd "$(dirname "$0")/.."

rm -rf build/web
flutter build web --release

OUT=build/web
# Version = hash of the compiled code + every asset (fonts, images, manifests).
VERSION=$( (cd "$OUT" && find main.dart.js assets -type f -print0 | sort -z | xargs -0 shasum -a 256) | shasum -a 256 | cut -c1-12)

# flutter_bootstrap.js → load main.dart.js?v=VERSION
sed -i '' "s|\"mainJsPath\":\"main.dart.js\"|\"mainJsPath\":\"main.dart.js?v=$VERSION\"|" "$OUT/flutter_bootstrap.js"
grep -q "main.dart.js?v=$VERSION" "$OUT/flutter_bootstrap.js" || { echo "cache-bust failed (bootstrap)"; exit 1; }

# index.html → load flutter_bootstrap.js?v=VERSION
sed -i '' "s|src=\"flutter_bootstrap.js\"|src=\"flutter_bootstrap.js?v=$VERSION\"|" "$OUT/index.html"
grep -q "flutter_bootstrap.js?v=$VERSION" "$OUT/index.html" || { echo "cache-bust failed (index)"; exit 1; }

# Fonts & images → serve from v/VERSION/assets (engine uses assetBase + "assets/…")
mkdir -p "$OUT/v/$VERSION"
mv "$OUT/assets" "$OUT/v/$VERSION/assets"
sed -i '' "s|const assetBase = \"__ASSET_BASE__\";|const assetBase = \"v/$VERSION/\";|" "$OUT/flutter_bootstrap.js"
grep -q "const assetBase = \"v/$VERSION/\"" "$OUT/flutter_bootstrap.js" || { echo "cache-bust failed (assets)"; exit 1; }

echo "Build version: $VERSION"
[[ "${1:-}" == "--dry-run" ]] && { echo "Dry run: built in $OUT, not deployed."; exit 0; }

TARGETS="hosting"
[[ "${1:-}" == "--rules" ]] && TARGETS="hosting,firestore:rules"
firebase deploy --only "$TARGETS" --project myportfolio-84a57
