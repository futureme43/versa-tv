#!/usr/bin/env bash
set -euo pipefail

REPO="futureme43/versa-tv"
TAG="v1.8.0"
TITLE="Versa TV v1.8.0"
APK_FILE="/mnt/c/Users/johnl/Downloads/versa-tv-v1.8.0.apk"
NOTES_FILE="/tmp/versa-tv-v1.8.0-notes.md"

echo "=== 1. Verifying APK & Checksum ==="
if [ ! -f "$APK_FILE" ]; then
  echo "ERROR: APK not found at $APK_FILE"
  exit 1
fi

SHA256_HASH=$(sha256sum "$APK_FILE" | awk '{print $1}')
APK_SIZE=$(ls -lh "$APK_FILE" | awk '{print $5}')
echo "File:   $APK_FILE"
echo "Size:   $APK_SIZE"
echo "SHA256: $SHA256_HASH"

echo "=== 2. Checking GitHub CLI Auth ==="
if ! command -v gh >/dev/null 2>&1; then
  echo "ERROR: GitHub CLI ('gh') is not installed in WSL."
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "ERROR: Not authenticated with GitHub CLI. Run: gh auth login"
  exit 1
fi

echo "=== 3. Syncing Repository Files to origin/main ==="
git add -A
if ! git diff --cached --quiet; then
  git commit -m "Prepare Versa TV $TAG release portal and assets"
fi
git push -u origin main

echo "=== 4. Updating Repository Metadata & Topics ==="
gh repo edit "$REPO" \
  --description "Android TV & Fire TV streaming app (APK) with a 3-tier multi-route playback engine, Netflix/Disney+/Max/Prime/Hulu hubs, D-pad Compose UI, heuristic discovery, cloud sync, and mobile remote pairing." \
  --homepage "https://versamovies.site" \
  --add-topic "android-tv,fire-tv,android,apk,streaming,video-player,jetpack-compose,exoplayer,media3,hls,remote-control,cloud-sync,dark-mode" >/dev/null

echo "=== 5. Generating Release Notes ==="
cat << NOTES_EOF > "$NOTES_FILE"
## What's New in Versa TV v1.8.0

- **3-Tier Multi-Route StreamEngine** — Staggered Express racing, Cloudflare DoH resolution, persistent route health scoring, and on-demand route switching.
- **Dedicated TV Network Hubs & 45-Row Genre Vaults** — Custom big-screen storefronts for Netflix, Disney+, Prime Video, Max, Hulu, Paramount+, and Apple TV+, plus weekly Top 10 rows and genre collections.
- **Heuristic Discovery & D-Pad Navigation** — Multi-step mood, world, and scale matching alongside D-pad focus navigation and multi-language sidebar support.
- **Real-Time Cloud Sync & Mobile Remote** — Cloud-synced Watchlist and Continue Watching progress, QR session sign-in, 8-character mobile remote pairing, and OTA/mandatory update dialogs.

## Package Details

- **Package:** \`com.versa23.versatv\`
- **Version:** \`1.8.0\` (Tag \`$TAG\`)
- **File:** \`versa-tv-v1.8.0.apk\` ($APK_SIZE)
- **Direct Download URL:** https://github.com/$REPO/releases/latest/download/versa-tv-v1.8.0.apk

## Installation on Android TV / Fire TV

1. Download \`versa-tv-v1.8.0.apk\` from **Assets** below.
2. On your TV device, enable **Install unknown apps** (or **Apps from Unknown Sources**) for your browser or file manager.
3. Open the downloaded APK to install and launch **Versa TV**.

## SHA-256 Verification

\`\`\`text
$SHA256_HASH  versa-tv-v1.8.0.apk
\`\`\`
NOTES_EOF

echo "=== 6. Publishing GitHub Release $TAG ==="
if gh release view "$TAG" --repo "$REPO" >/dev/null 2>&1; then
  echo "Release $TAG already exists — updating notes and uploading/replacing APK asset..."
  gh release edit "$TAG" --repo "$REPO" --title "$TITLE" --notes-file "$NOTES_FILE"
  gh release upload "$TAG" "$APK_FILE" --repo "$REPO" --clobber
else
  gh release create "$TAG" "$APK_FILE" \
    --repo "$REPO" \
    --target main \
    --title "$TITLE" \
    --notes-file "$NOTES_FILE"
fi

rm -f "$NOTES_FILE"

echo "=== 7. Done! ==="
gh release view "$TAG" --repo "$REPO" --json url,tagName,assets --jq '{url: .url, tag: .tagName, assets: [.assets[].name]}'
