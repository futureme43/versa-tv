<div align="center">
  <img src="tvbanner.jpeg" alt="Versa TV Banner" width="100%" />

  <h1>Versa TV</h1>
  <p><strong>Living-room Android TV and Fire TV streaming powered by a 3-tier multi-route playback engine, dedicated network hubs, D-pad focus navigation, heuristic discovery, and real-time cloud sync.</strong></p>

  <p>
    <a href="https://github.com/futureme43/versa-tv/releases/latest">
      <img src="https://img.shields.io/github/v/release/futureme43/versa-tv?style=for-the-badge&color=0038FF&labelColor=020611" alt="Latest Release" />
    </a>
    <a href="https://github.com/futureme43/versa-tv/releases">
      <img src="https://img.shields.io/github/downloads/futureme43/versa-tv/total?style=for-the-badge&color=0F172A&labelColor=020611" alt="Total Downloads" />
    </a>
    <img src="https://img.shields.io/badge/Platform-Android%20TV%20%26%20Fire%20TV-0F172A?style=for-the-badge&labelColor=020611" alt="Android TV & Fire TV" />
    <img src="https://img.shields.io/badge/UI-Jetpack%20Compose%20TV-0038FF?style=for-the-badge&labelColor=020611" alt="Jetpack Compose TV" />
  </p>

  <p>
    <a href="https://github.com/futureme43/versa-tv/releases/latest"><strong>Download Latest APK</strong></a> &nbsp;|&nbsp;
    <a href="#key-features">Features</a> &nbsp;|&nbsp;
    <a href="#screenshots">Screenshots</a> &nbsp;|&nbsp;
    <a href="#installation">Installation</a> &nbsp;|&nbsp;
    <a href="CHANGELOG.md">Changelog</a>
  </p>
</div>

---

## Overview

**Versa TV** is a native big-screen streaming client built for Android TV and Amazon Fire TV devices (`com.versa23.versatv`). Designed around a deep obsidian and royal-blue interface (`#020611`) with crisp D-pad spatial navigation, Versa TV pairs a 3-tier stream engine and Media3/ExoPlayer playback with curated network storefronts, heuristic pick generation, real-time cloud Watchlist/History sync, and mobile remote pairing.

---

## Key Features

### 3-Tier Multi-Route StreamEngine & Media3 Playback
- **Staggered Tier Racing & Health Scoring** — Races primary Express routes first, followed by secondary Ultra mirrors and Reserve fallbacks, ranking sources dynamically using persistent route health scores and 5-minute stream caching.
- **Cloudflare DoH & Pooled OkHttp Networking** — Uses dedicated DNS-over-HTTPS resolution and connection pooling alongside `DefaultRenderersFactory` decoder fallback for smooth playback across Android TV boxes and Fire TV sticks.
- **Live Route & Quality Selection** — Inspects HLS master playlists (`#EXT-X-STREAM-INF`) and stream variants, with live route status indicators (`IDLE`, `CONNECTING`, `ACTIVE`, `READY`, `UNAVAILABLE`, `FAILED`) and manual route switching.
- **Resume Playback & Next-Episode Flow** — Tracks watch timestamps and episode progress so you can resume right where you left off or jump straight into the next episode.

### Dedicated Streaming Network Hubs & 45-Row Genre Vaults
- **Custom TV Network Storefronts** — Dedicated big-screen experiences styled for **Netflix**, **Disney+** (complete with Disney, Pixar, Marvel, Star Wars, National Geographic, Hulu, and ESPN universe grids), **Prime Video**, **Max**, **Hulu**, **Paramount+**, and **Apple TV+**.
- **Weekly Top 10 & 45-Row Genre Hubs** — Refreshes weekly Top 10 network rows and builds multi-row genre catalogs across eras, ratings, and moods with instant toggle switching between Movies and TV Shows.
- **Cinematic Title Details & Cast Explorer** — Animated hero backdrops, live title streak styling, season/episode pickers, trailer previews, similar-title carousels, and actor filmography screens.

### Heuristic Discovery Engine & Fast TV Search
- **3-Step Heuristic Pick Engine** — Guides viewers through quick mood, world setting, and story-scale choices before analyzing trait vectors and surfacing a tailored movie spotlight.
- **D-Pad TV Search & Collapsible Sidebar** — Fast TV search grid paired with a sleek collapsible sidebar rail supporting multi-language labels (`EN`, `ES`, `FR`, `DE`, `PT`, `IT`, `HI`, `JA`, `KO`, `ZH`, `AR`, `RU`).

### Cloud Sync, QR Sign-In, Phone Remote & OTA Updates
- **Real-Time Watchlist & History Sync** — Synchronizes Watchlist items and Continue Watching progress across TV and mobile profiles with live realtime subscription updates.
- **Phone-to-TV Remote & QR Session Pairing** — Generates an 8-character room code and scannable QR code so the Versa mobile app can pair over WebSockets for remote D-pad control, volume commands, and one-tap TV playback.
- **In-App Mandatory & OTA Update Dialogs** — Checks app version and over-the-air release notes on launch, displaying progress bars and guided installer launches for major binary upgrades.

---

## Screenshots

| TV Home | TV Explore & Networks | TV Search | TV Title Details |
| :---: | :---: | :---: | :---: |
| <img src="tvhome.jpeg" width="240" alt="Versa TV Home Screen" /> | <img src="tvexplore.jpeg" width="240" alt="Versa TV Explore & Networks" /> | <img src="tvsearch.jpeg" width="240" alt="Versa TV Search Screen" /> | <img src="tvdetails.jpeg" width="240" alt="Versa TV Details Screen" /> |

---

## Installation

1. Open the **[Latest Release](https://github.com/futureme43/versa-tv/releases/latest)** page on your device or download `versa-tv-v1.8.0.apk` to transfer to your Android TV or Fire TV.
2. On your TV device, go to **Settings > My Fire TV / Device Preferences > Security & restrictions** (or **Apps > Special app access > Install unknown apps**) and allow installation from your browser or file manager app.
3. Open `versa-tv-v1.8.0.apk` in your file manager or browser downloads and select **Install**.
4. Launch **Versa TV** from your app launcher.

### Updating
Versa TV checks for updates automatically. When an OTA changelog or required binary update is published, an on-screen dialog displays the version notes and download progress before launching the installer.

---

## Troubleshooting & Tips

- **App Not Installed / Signature Mismatch:** Uninstall any earlier test or debug build of Versa TV before installing a new signed release APK.
- **Low-Memory TV Sticks:** If a Fire TV or Android TV stick stutters after long sessions, restart the device from system settings to clear cached decoder and memory state.
- **Pairing Your Mobile Remote:** Open **Profile > Pair Phone Remote** on Versa TV to view your 8-character room code, then enter it in the **Remote** tab on your Versa mobile app.

---

## Feedback & Bug Reports

Running into a playback stall, D-pad focus snag, or device-specific issue? Open an issue in the **[Issues](https://github.com/futureme43/versa-tv/issues)** tab using the bug report or feature request template.
