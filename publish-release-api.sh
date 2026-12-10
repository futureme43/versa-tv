#!/usr/bin/env bash
set -euo pipefail

REPO="futureme43/versa-tv"
TAG="v1.8.0"
TITLE="Versa TV v1.8.0"
APK_FILE="/mnt/c/Users/johnl/Downloads/versa-tv-v1.8.0.apk"
SHA256_HASH="fb5e23da73b28f0fc2a2118e36aa5d8daa84f275f7f9e1e29008983d1278b45c"

if [ -z "${GITHUB_TOKEN:-}" ]; then
  read -rsp "Paste your GitHub Personal Access Token: " GITHUB_TOKEN
  echo ""
fi

[ -f "$APK_FILE" ] || { echo "APK not found: $APK_FILE"; exit 1; }

git add -A
if ! git diff --cached --quiet; then
  git commit -m "Prepare Versa TV $TAG release portal and assets"
fi
git push -u origin main

gh_api() {
  curl -fsSL \
    -H "Authorization: Bearer $GITHUB_TOKEN" \
    -H "Accept: application/vnd.github+json" \
    -H "X-GitHub-Api-Version: 2022-11-28" \
    "$@"
}

# Update repository description, homepage, and topics
gh_api -X PATCH "https://api.github.com/repos/$REPO" \
  -d '{
    "description": "Android TV & Fire TV streaming app (APK) with a 3-tier multi-route playback engine, Netflix/Disney+/Max/Prime/Hulu hubs, D-pad Compose UI, heuristic discovery, cloud sync, and mobile remote pairing.",
    "homepage": "https://versamovies.site"
  }' >/dev/null

gh_api -X PUT "https://api.github.com/repos/$REPO/topics" \
  -d '{
    "names": [
      "android-tv", "fire-tv", "android", "apk", "streaming",
      "video-player", "jetpack-compose", "exoplayer", "media3",
      "hls", "remote-control", "cloud-sync", "dark-mode"
    ]
  }' >/dev/null

BODY_TEXT=$(cat << NOTES_EOF
## What's New in Versa TV v1.8.0

- **3-Tier Multi-Route StreamEngine** — Staggered Express racing, Cloudflare DoH resolution, persistent route health scoring, and on-demand route switching.
- **Dedicated TV Network Hubs & 45-Row Genre Vaults** — Custom big-screen storefronts for Netflix, Disney+, Prime Video, Max, Hulu, Paramount+, and Apple TV+, plus weekly Top 10 rows and genre collections.
- **Heuristic Discovery & D-Pad Navigation** — Multi-step mood, world, and scale matching alongside D-pad focus navigation and multi-language sidebar support.
- **Real-Time Cloud Sync & Mobile Remote** — Cloud-synced Watchlist and Continue Watching progress, QR session sign-in, 8-character mobile remote pairing, and OTA/mandatory update dialogs.

## Package Details

- **Package:** \`com.versa23.versatv\`
- **Version:** \`1.8.0\` (Tag \`$TAG\`)
- **File:** \`versa-tv-v1.8.0.apk\` (31M)
- **Direct Download URL:** https://github.com/$REPO/releases/latest/download/versa-tv-v1.8.0.apk

## Installation on Android TV / Fire TV

1. Download \`versa-tv-v1.8.0.apk\` from **Assets** below.
2. Enable **Install unknown apps** for your browser or file manager on your TV device.
3. Open the downloaded APK to install and launch **Versa TV**.

## SHA-256 Verification

\`\`\`text
$SHA256_HASH  versa-tv-v1.8.0.apk
\`\`\`
NOTES_EOF
)

RELEASE_JSON=$(gh_api -X POST "https://api.github.com/repos/$REPO/releases" \
  -d "$(jq -n --arg tag "$TAG" --arg name "$TITLE" --arg body "$BODY_TEXT" \
    '{tag_name: $tag, target_commitish: "main", name: $name, body: $body, draft: false, prerelease: false}')")

UPLOAD_URL=$(echo "$RELEASE_JSON" | jq -r '.upload_url' | sed 's/{?name,label}//')
HTML_URL=$(echo "$RELEASE_JSON" | jq -r '.html_url')

curl -fsSL -X POST \
  -H "Authorization: Bearer $GITHUB_TOKEN" \
  -H "Content-Type: application/vnd.android.package-archive" \
  --data-binary @"$APK_FILE" \
  "${UPLOAD_URL}?name=versa-tv-v1.8.0.apk" >/dev/null

echo "Published release: $HTML_URL"
