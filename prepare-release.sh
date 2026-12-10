#!/usr/bin/env bash
set -euo pipefail

TAG="v1.8.0"
APK_NAME="versa-tv-v1.8.0.apk"
SHA256_HASH="fb5e23da73b28f0fc2a2118e36aa5d8daa84f275f7f9e1e29008983d1278b45c"
NOTES_OUT="$PWD/RELEASE_NOTES_${TAG}.md"

echo "=== 1. Committing and Pushing Repo Files via SSH ==="
git add -A
if ! git diff --cached --quiet; then
  git commit -m "Update Versa TV $TAG release portal, images, and docs"
fi
git push -u origin main

echo "=== 2. Writing Release Notes & Checksum to $NOTES_OUT ==="
cat << NOTES_EOF > "$NOTES_OUT"
## What's New in Versa TV v1.8.0

- **3-Tier Multi-Route StreamEngine** — Staggered Express racing, Cloudflare DoH resolution, persistent route health scoring, and on-demand route switching.
- **Dedicated TV Network Hubs & 45-Row Genre Vaults** — Custom big-screen storefronts for Netflix, Disney+, Prime Video, Max, Hulu, Paramount+, and Apple TV+, plus weekly Top 10 rows and genre collections.
- **Heuristic Discovery & D-Pad Navigation** — Multi-step mood, world, and scale matching alongside D-pad focus navigation and multi-language sidebar support.
- **Real-Time Cloud Sync & Mobile Remote** — Cloud-synced Watchlist and Continue Watching progress, QR session sign-in, 8-character mobile remote pairing, and OTA/mandatory update dialogs.

## Package Details

- **Package:** \`com.versa23.versatv\`
- **Version:** \`1.8.0\` (Tag \`$TAG\`)
- **File:** \`$APK_NAME\` (31M)
- **Direct Download URL:** https://github.com/futureme43/versa-tv/releases/latest/download/$APK_NAME

## Installation on Android TV / Fire TV

1. Download \`$APK_NAME\` from **Assets** below.
2. On your TV device, enable **Install unknown apps** (or **Apps from Unknown Sources**) for your browser or file manager.
3. Open the downloaded APK to install and launch **Versa TV**.

## SHA-256 Verification

\`\`\`text
$SHA256_HASH  $APK_NAME
\`\`\`
NOTES_EOF

echo "=== 3. Done! ==="
echo "Release notes saved to: $NOTES_OUT"
