<div align="center">

<a href="https://foxsensei001.github.io/LoveIwara/">
    <img src="assets/icon/launcher_icon_v2.png" alt="Love Iwara logo" title="Love Iwara" width="112"/>
</a>

# Love Iwara <sup>(2i)</sup>

### The third-party Iwara client, everywhere

One codebase → Android · Meta Quest · Windows · macOS · Linux · iOS

<a href="https://foxsensei001.github.io/LoveIwara/"><img src="https://img.shields.io/badge/Download-website-0877d2?style=for-the-badge&logo=github&logoColor=white" alt="Download"></a>
<a href="https://foxsensei001.github.io/LoveIwara/releases.html"><img src="https://img.shields.io/badge/Release%20notes-all%20versions-27303D?style=for-the-badge&logo=readme&logoColor=white" alt="Release notes"></a>
<a href="https://t.me/+ITH4CV6Z_sc2ZWVl"><img src="https://img.shields.io/badge/Telegram-group-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white" alt="Telegram"></a>

[![Latest release](https://img.shields.io/github/v/release/FoxSensei001/LoveIwara?label=release&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/FoxSensei001/LoveIwara/total?label=downloads&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara/releases)
[![GitHub stars](https://img.shields.io/github/stars/FoxSensei001/LoveIwara?label=stars&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara)
[![License: MITNC-1.1](https://img.shields.io/badge/License-MITNC--1.1-0877d2?labelColor=27303D)](LICENSE)
![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?style=flat&logo=flutter&logoColor=white)

**English** · [日本語](docs/readme/README_JA.md) · [简体中文](docs/readme/README_ZH.md) · [繁體中文](docs/readme/README_ZH_TW.md) · [한국어](docs/readme/README_KO.md) · [ภาษาไทย](docs/readme/README_TH.md) · [Bahasa Indonesia](docs/readme/README_ID.md) · [Tiếng Việt](docs/readme/README_VI.md) · [Español](docs/readme/README_ES.md) · [Русский](docs/readme/README_RU.md) · [Français](docs/readme/README_FR.md) · [Deutsch](docs/readme/README_DE.md)

</div>

<br>

> [!IMPORTANT]
> **Usage restrictions** — This project is for learning and personal reference only and is **not recommended for production use**. **Promotion of this project on any public platform is strictly prohibited.** Violations may result in maintenance being halted and the repository being removed.

> [!WARNING]
> **Disclaimer** — The developer(s) have no affiliation with Iwara or its content providers. This application hosts **zero** content of its own.

## 📥 Download

**The [website](https://foxsensei001.github.io/LoveIwara/) picks the right package for your device**, and its buttons always point to the latest stable release. You can also pick one yourself on [GitHub Releases](https://github.com/FoxSensei001/LoveIwara/releases/latest).

| Platform | Requirements | Package | |
|:---|:---|:---|:---:|
| 🤖 **Android** | Android 7.0 or later | `arm64-v8a` · `armeabi-v7a` · `x86_64` · Universal `.apk` | [Download](https://foxsensei001.github.io/LoveIwara/#pf-android) |
| 🥽 **Meta Quest** | Horizon OS · separate Quest build | `quest-arm64-v8a.apk` | [Download](https://foxsensei001.github.io/LoveIwara/#pf-quest) |
| 📱 **iOS / iPadOS** | iOS / iPadOS 15 or later | `.ipa` (sign it yourself) | [Download](https://foxsensei001.github.io/LoveIwara/#pf-ios) |
| 💻 **macOS** | macOS 12 or later | `.dmg` | [Download](https://foxsensei001.github.io/LoveIwara/#pf-macos) |
| 🪟 **Windows** | Windows 10 / 11 · x64 | Installer `.exe` | [Download](https://foxsensei001.github.io/LoveIwara/#pf-windows) |
| 🐧 **Linux** | x64 · not well tested | `.tar.gz` | [Download](https://foxsensei001.github.io/LoveIwara/#pf-linux) |

<details>
<summary><b>How to install</b></summary>

- **Android** — Download it in your browser and open it. The first time, Android asks you to let the browser “install unknown apps” — allow it, then go back.
  - `arm64-v8a` — Almost every recent phone
  - `armeabi-v7a` — Older 32-bit phones and TV boxes
  - `x86_64` — Emulators on PC, some Chromebooks
  - Universal — Not sure? Pick this — it’s just bigger
- **Meta Quest** — Turn on developer mode on the headset, then install with SideQuest or `adb install`. The regular Android build runs only as a flat window without the spatial features.
- **iOS / iPadOS** — The IPA isn’t signed, so it can’t be installed directly. Sideload it with AltStore, SideStore or a similar tool, which signs it with your own Apple ID.
- **macOS** — Open the DMG and drag the app into Applications. If the first launch says the developer can’t be verified, go to System Settings › Privacy & Security and click “Open Anyway”.
- **Windows** — The installer isn’t code-signed, so SmartScreen shows “Windows protected your PC” — click “More info › Run anyway”. PCs with Smart App Control turned on block unsigned apps outright.
- **Linux** — Unzip to get the tar.gz, extract the `bundle` folder from it, and run `i_iwara` inside. We have no test machine, so please report problems on GitHub.

</details>

## ✨ What it does

Browse, watch, discuss and collect — everything you do on Iwara, in an app.

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="docs/imgs/video_preview.png" alt="A smooth player">
      <h3>🎬 A smooth player</h3>
      Built on libmpv: quality, speed, seek-bar previews, clickable timestamps and “Up next”. VR180 / 360° videos become a window you can drag around on a flat screen.
    </td>
    <td width="50%" valign="top">
      <img src="docs/imgs/vr_video.jpg" alt="Watch on Meta Quest">
      <h3>🥽 Watch on Meta Quest</h3>
      A dedicated Quest build: the whole app lives in a spatial room, and videos play on a screen whose distance, curve and format you control — by hand or controller.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="docs/imgs/search_result_page.png" alt="Search and filters">
      <h3>🔍 Search and filters</h3>
      Search videos, galleries, posts, users and the forum with detailed filters, and switch between iwara.tv and iwara.ai.
    </td>
    <td width="50%" valign="top">
      <img src="docs/imgs/gallery_detail.png" alt="Galleries">
      <h3>🖼️ Galleries</h3>
      Smooth zoom and pan, with a quality setting.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="docs/imgs/forum_page.png" alt="Community">
      <h3>💬 Community</h3>
      Post and reply on the forum, comment, and handle messages and notifications in the app.
    </td>
    <td width="50%" valign="top">
      <img src="docs/imgs/local_page.png" alt="Local and downloads">
      <h3>📂 Local and downloads</h3>
      Download videos and galleries; local favorites and history stay on your device.
    </td>
  </tr>
</table>

| **🌍 12 interface languages** | **🈯 Translation** | **⭐ Local favorites** |
|:---|:---|:---|
| Including the Quest spatial panels. | Descriptions, comments, posts and messages. | Custom folders, filter by tag. |
| **💾 Backup & restore** | **🔒 App lock** | **🖥️ Made for desktop too** |
| Export and import settings and history. | PIN or biometrics. | Responsive layouts, shortcuts, drop a file to play it. |

> [!TIP]
> **Prefer the website?** If you're a **content creator**, or you'd rather keep using the Iwara website, please give our browser add-on **[Iwara Enhanced](https://github.com/FoxSensei001/iwara-enhanced)** a try. It adds a content management system built for creators (step-by-step publishing, drafts, templates, multilingual tags, a wall of all your uploads), plus a long list of improvements to search, filters, translation, card previews and more, and the site still works exactly the way you're used to. [Download & install →](https://foxsensei001.github.io/iwara-enhanced/)

<details>
<summary><b>📋 Full feature list</b></summary>

### 🎥 Video
- Smooth playback powered by **media_kit** (libmpv)
- Quality selection · playback-speed control (incl. a default / auto speed) · fullscreen
- **Seek preview** thumbnails on progress-bar hover & drag
- **Clickable timestamps** — jump straight to a moment from highlighted timestamps in descriptions & comments
- **"Continue watching"** drawer + optional auto-play on entering a video
- Live loading-speed indicator
- **Panorama viewer on flat screens** — a VR180 / 360° file otherwise shows up as two squashed halves; here you get a correctly proportioned viewport you can drag to look around. Iwara's files carry no spherical metadata at all, so the format is guessed heuristically — correct it by hand and the correction is remembered for that video
- **"View distance"** — press and hold to push the picture away or pull it closer (image zoom for flat video, field of view for panoramic)
- **Open in another app** — hand the current video to MX Player / VLC, to a VR player such as Skybox or Pigasus, or to a custom external player on desktop; prefers a local or already-downloaded file, with "copy link" as a fallback
- Desktop: **drag & drop** local video files onto the window to play instantly

### 🌐 Browse & Discover
- Multi-category **search**: videos · galleries · posts · users · forums
- **Site switching** between `iwara.tv` and `iwara.ai` at runtime
- **News** feed integration (`news.iwara.tv`)
- **Oreno3d** tag source integration for richer video tagging
- Subscriptions, rich filtering, and responsive layouts for desktop/tablet

### 🖼️ Gallery
- Image browsing with smooth zoom & pan
- Gallery viewer with quality settings

### 💬 Community
- **Forum**: create & edit threads and replies
- **Posts**: browse & comment
- **Comments**: browse & reply
- **Private messages**: browse & reply
- **In-app notifications**: browse & reply

### 👤 Account & Sharing
- User authentication, profile management, following system
- **Share** videos / galleries / posts / threads / users
- Android deep-link handoff: opening an Iwara link in another app jumps back into 2i

### 🗂️ Local Data & Utilities
- **History** (local): videos · galleries · posts · forums
- **Local favorites** with custom favorite folders
- **Downloads** *(beta)*: videos / galleries / single files, with custom paths (incl. external SD/TF card on Android)
- **Backup & restore**: export / import configuration and history
- **Translation** of descriptions, posts, comments, forums, conversations, and more
- **App lock** with PIN / biometrics
- "Remember last volume" option (PC)

### 🌍 Multi-language
**12 UI languages** — English · 简体中文 · 繁體中文 · 日本語 · 한국어 · ภาษาไทย · Bahasa Indonesia · Tiếng Việt · Español · Русский · Français · Deutsch — including the spatial panels on Quest, which follow the app's language rather than the system's. Iwara/Oreno3d tag names are translated for a smaller set of these languages — see [below](#-internationalization).

> Found something else? There are more hidden gems to discover — and more on the way. Got an idea? Open an [Issue](https://github.com/FoxSensei001/LoveIwara/issues) or drop by the [Telegram group](https://t.me/+ITH4CV6Z_sc2ZWVl).

</details>

## 🥽 Meta Quest / VR

<table>
  <tr>
    <td width="50%"><img src="docs/imgs/vr_video.jpg" alt="The screen and its control panel"></td>
    <td width="50%"><img src="docs/imgs/gallery_quest.jpg" alt="A gallery: one stage plus a film strip"></td>
  </tr>
  <tr>
    <td align="center"><b>The screen and its control panel</b></td>
    <td align="center"><b>A gallery: one stage plus a film strip</b></td>
  </tr>
</table>

*Shipped as a separate `quest` APK built on the Meta Spatial SDK. The regular Android build links none of it and keeps its `minSdk` where it is.*

**The app lives in a spatial environment.** Launching from the Quest home drops you straight into a resident immersive space. The entire app — browsing, search, comments, the soft keyboard — floats in front of you as a 2D panel; nothing about it is cut down. The panel is **gently curved** (a 30° arc — about a "3000R" monitor at its default 1.6 m width). It's the arc that's fixed, not the radius, so the curve looks the same however wide or narrow you drag the window.

<details>
<summary><b>Windows, the screen, the gallery and controls</b></summary>

**Three windows, one set of gestures.** The app panel, the screen and the control panel each carry their own frame: the grip trigger drags a window by its body, the edges drag and the corners resize it around its centre, and windows keep facing you. Sizes and positions are remembered. Nothing appears until head tracking has settled — no window flashing up in the wrong place and then jumping.

**The player becomes a screen in the space.** Open a video and it hands off automatically (optional).
- **Screen shape** — flat, or three degrees of curvature. Distance, width and aspect are adjustable and are remembered *per aspect ratio*, so returning to a 4:3 clip restores the layout you set for 4:3.
- **Video formats** — 2D / 3D, half & full side-by-side, half & full over-under, 180° and 360° equirect; auto-detected from the file and correctable by hand. EAC and fisheye are recognised, labelled unsupported, and offered to an external player instead.
- **Playback** — 0.5×–3.0× speed, loop, volume, a scrub preview showing target time and delta, a buffering indicator on the screen itself, plus clock and battery on the panel.
- **"Continue watching", inside the space** — the same sectioned video pools as the 2D app (source list, subscriptions, playlists, favourites, downloads, watch later), with covers. Switch videos without leaving the space; the panel shows a loading state and puts the old video back if the next one fails to load.
- **Expiring links are handled** — sources are refreshed before they expire, and a mid-playback 404 triggers a refresh and resumes from where you were.
- **Scenes** — passthrough, or a void.

**Spatial gallery.** A gallery opens as one large stage plus a film strip, so a set of dozens of images — and the videos mixed in among them — stays a single object rather than dozens of layers. Slideshow at 3 / 5 / 10 / 20 s, standard or original quality, and a sideways drag on the stage to flip. Portrait images are fitted into a 16:9 box so a 9:16 illustration doesn't tower over you.

**Hands or controllers.**
- *Hands* — the official ray and pinch. A pinch anywhere off the panels toggles the control panel.
- *Controllers* — A/X play-pause, B/Y dismisses the panel or returns to the app, Menu opens settings. The grip trigger grabs the screen without having to aim at it. The stick scrubs left/right with acceleration (a nudge is 5 s; hold and it builds up to 15 minutes per second) and pushes the screen nearer or further up/down.
- Taking the headset off pauses playback and putting it back on resumes it; a system recenter re-places everything in front of you.

**A first run starts with a lesson.** The headset's first-time guide isn't the touchscreen one ("pinch to zoom, hold for speed") carried over — there's no touchable picture in the space. Instead there are two courses, **spatial video** and **spatial gallery**: a controller illustration animates frame by frame along with its buttons and stick, the screen, panels and rays sit at their real geometry, and every move is shown for controllers *and* for bare hands. With the system's "reduce motion" on it draws a single informative still frame instead. Replayable any time from settings.

</details>

## 📸 More screenshots

<p align="center"><img src="docs/imgs/home_screen.png" alt="Love Iwara" width="860"></p>

| | |
|:---:|:---:|
|<img src="docs/imgs/gallery.png" alt="Gallery list" width="420">|<img src="docs/imgs/search_page.png" alt="Search" width="420">|
|<img src="docs/imgs/sub_page.png" alt="Subscriptions" width="420">|<img src="docs/imgs/thread_detail.png" alt="Thread detail" width="420">|
|<img src="docs/imgs/user_detail_page.png" alt="Profile" width="420">|<img src="docs/imgs/settings_page.png" alt="Theme settings" width="420">|

## ❓ Questions

<details>
<summary><b>Is it free? Is it official?</b></summary>

Free to use, with source available under MITNC-1.1. It’s an unofficial community client, not affiliated with Iwara, and it hosts no content.

</details>

<details>
<summary><b>Does it collect my data?</b></summary>

No. There’s no analytics or crash reporting in the app. It only goes online to load Iwara’s content and for features you use: update checks (GitHub), the tag dictionary (jsDelivr), translation (the service you pick), Oreno3d tags and so on. History, favorites and downloads stay on your device.

</details>

<details>
<summary><b>How do I update?</b></summary>

By default the app checks for a new version every 24 hours (you can turn this off in settings), or check by hand under About. When there is one, download the new package and install it over the old one.

[Release notes →](https://foxsensei001.github.io/LoveIwara/releases.html)

</details>

<details>
<summary><b>Why does my system warn me?</b></summary>

The packages aren’t distributed through an app store and aren’t commercially code-signed, so Android, Windows and macOS warn once. They’re built by GitHub Actions from the public source — check them on the Release page.

[GitHub Releases →](https://github.com/FoxSensei001/LoveIwara/releases)

</details>

## License

[MITNC-1.1](LICENSE) applies to LoveIwara code and documentation that the project has the right to relicense. Earlier MIT releases and existing third-party contributions made under MIT retain their [original MIT permissions](LICENSE-MIT). Bundled third-party code and assets retain their respective licenses.

## 🛠️ Development

> [!NOTE]
> This started as a learning project — my first attempt at a cross-platform Flutter app. Some code may not be perfectly polished, but it's actively maintained and packed with features. If you're learning Flutter too, I hope we can grow together. PRs and feedback are always welcome!

### 🧰 Tech Stack

| Area | Library |
|---|---|
| Framework | **Flutter** + Dart |
| State management | **GetX** (`get`) |
| Routing | **go_router** |
| Networking | **Dio** (+ CookieJar / Cloudflare interceptors) |
| Video | **media_kit** (libmpv) |
| Persistence | **sqlite3** · **get_storage** · **flutter_secure_storage** |
| i18n | **slang** |
| Desktop shell | **window_manager** (custom title bar, drag & drop) |

### 🚀 Quick Start

```bash
# 1. Clone
git clone https://github.com/FoxSensei001/LoveIwara.git
cd LoveIwara

# 2. Verify your toolchain
flutter doctor

# 3. Install dependencies
flutter pub get

# 4. Run (auto-selects a connected device)
flutter run --flavor standard   # Android requires a flavor — see the note below
# …or target a platform (desktop/iOS need no flavor):
flutter run -d windows   # macos / linux / ios
```

> [!IMPORTANT]
> **Android ships two product flavors.** `standard` is the regular phone/tablet build (`minSdk 24`,
> all ABIs); `quest` is the Meta Quest / Horizon OS build (`minSdk 34`, arm64 only, bundles the
> ~50 MB Meta Spatial SDK). Once flavors exist, AGP no longer has a "no flavor" variant, so **every
> Android `flutter run` / `flutter build` must pass `--flavor`** — a bare command fails outright.

> [!TIP]
> After editing any `lib/i18n/*.i18n.yaml`, regenerate the localization strings with `dart run slang`.
> See [`pubspec.yaml`](pubspec.yaml) for the full dependency list — a few packages need extra setup steps.

<details>
<summary><b>🛠️ Full development environment setup</b></summary>

### Prerequisites
- Flutter SDK (latest stable recommended) · Dart SDK · Git
- Recommended IDE: Android Studio / VS Code / Cursor + Flutter plugin

### Platform-specific requirements

**Windows**
- Windows 10+ (64-bit), Visual Studio 2022+, Windows 10 SDK
```bash
flutter doctor -v
```

**macOS**
- Latest macOS + Xcode + CocoaPods
```bash
sudo gem install cocoapods
```

**Linux**
```bash
# Ubuntu/Debian
sudo apt-get install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev
# Fedora
sudo dnf install clang cmake ninja-build gtk3-devel
```

**Android** — Android Studio + Android SDK + emulator/device
**iOS** — Xcode + simulator/device + Apple Developer account (for publishing)

### Build release binaries
```bash
flutter build apk --release --flavor standard         # Android APK (phones / tablets)
flutter build appbundle --release --flavor standard   # Android AAB
flutter build apk --release --flavor quest --target-platform android-arm64   # Meta Quest APK
flutter build ios --release          # iOS
flutter build windows --release      # Windows
flutter build macos --release        # macOS
flutter build linux --release        # Linux
```

### Handy commands
```bash
dart run slang     # regenerate i18n strings
flutter analyze    # lint
flutter test       # run tests
flutter clean      # clear build cache
flutter devices    # list connected devices
```

### Troubleshooting
```bash
# Dependency conflicts
flutter pub cache repair && flutter clean && flutter pub get
# Emulator
flutter emulators && flutter emulators --launch <emulator_id>
```

### Screenshots
Screenshots use sample data and placeholder images. [Regenerate screenshots](docs/imgs/README.md).

</details>

<details>
<summary><b>🔐 Android signing configuration</b></summary>

To build a signed release APK:

**1. Generate a keystore** (run inside `android/app`):
```bash
keytool -genkeypair -v -keystore keystore.jks -alias <your_key_alias> -keyalg RSA -keysize 2048 -validity 10000
```
Make sure `keystore.jks` ends up in `android/app`.

**2. Configure signing** in `android/app/build.gradle`:
```groovy
signingConfigs {
    release {
        storeFile file("keystore.jks")
        storePassword System.getenv("KEYSTORE_PASSWORD") ?: project.findProperty("MY_KEYSTORE_PASSWORD")
        keyAlias System.getenv("KEY_ALIAS") ?: project.findProperty("MY_KEY_ALIAS")
        keyPassword System.getenv("KEY_PASSWORD") ?: project.findProperty("MY_KEY_PASSWORD")
    }
}
```
And add the placeholders to `android/gradle.properties`:
```properties
MY_KEYSTORE_PASSWORD=${KEYSTORE_PASSWORD}
MY_KEY_ALIAS=${KEY_ALIAS}
MY_KEY_PASSWORD=${KEY_PASSWORD}
```

**3. GitHub Actions** — add repository Secrets: `KEYSTORE_BASE64` (base64 of `keystore.jks`), `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`. Then in `.github/workflows/build.yml`:
```yaml
env:
  KEYSTORE_PASSWORD: ${{ secrets.KEYSTORE_PASSWORD }}
  KEY_ALIAS: ${{ secrets.KEY_ALIAS }}
  KEY_PASSWORD: ${{ secrets.KEY_PASSWORD }}

steps:
  - name: Setup Keystore
    run: |
      echo "${{ secrets.KEYSTORE_BASE64 }}" | base64 --decode > android/app/keystore.jks
    shell: bash
```

**4. Build** — `flutter build apk --release --flavor standard` → output at `build/app/outputs/flutter-apk/app-standard-release.apk`. For the Quest build, `flutter build apk --release --flavor quest --target-platform android-arm64` → `app-arm64-v8a-quest-release.apk`.

</details>

### 🗺️ Roadmap

**Quest support has landed** — see [Meta Quest / VR](#-meta-quest--vr) above. It ships as its own APK, produced by its own CI job, and the regular Android build is untouched.

Still open on the headset side:

- The GPU-memory release path for spatial panels is not yet effective.
- The spatial scene shares the main thread with Flutter; the frame cost of that has never been measured.
- The app panel is Activity-based and should migrate to a View-based panel, which the official guidance calls the lighter of the two.
- EAC and fisheye projections are detected but handed off to an external player rather than rendered.

Elsewhere: downloads are still marked beta, and Linux is built but untested for want of a test machine.

## 🌍 Internationalization

The UI now ships in **12 languages**; translations are mostly machine-generated except for the original four (English / 简体中文 / 繁體中文 / 日本語), which are human-reviewed. If you'd like to help improve a translation, start from the Simplified Chinese template: [`lib/i18n/zh-CN.i18n.yaml`](lib/i18n/zh-CN.i18n.yaml), then run `dart run slang`. See **[`docs/i18n/README.md`](docs/i18n/README.md)** for the full per-language status and maintenance commands.

<details>
<summary><b>🏷️ Iwara Tag Localization</b></summary>

Iwara's raw tags are English-ish keys (e.g. `mother`, `blue_archive`). The app ships a community-maintained dictionary that maps every tag to **Simplified Chinese / Traditional Chinese / Japanese / English**, so tags render in your current language across detail pages, search, and the tag list page.

How it works:

- **Dictionary**: lives in [`tool/data/iwara_tags/`](tool/data/iwara_tags/). The app consumes the merged, minified [`iwara_tags.min.json`](tool/data/iwara_tags/iwara_tags.min.json).
- **Delivery**: bundled as an offline fallback (`assets/data/iwara_tags.min.json`) and hot-updated from the jsDelivr CDN — so wording can improve **without shipping a new app build**.
- **In the app**: tag chips show the localized name. On a detail-page tag card, the expand/collapse row has an icon button to toggle **original key ⇄ translation**; long-press / right-click a tag (or tap the tag title on the tag list page) opens a dialog with both the translation and the original key, copy buttons, and a feedback link.

These are best-effort translations of 2600+ ACG / Vtuber / NSFW terms and may contain mistakes.

> **Spotted a wrong or awkward translation?** Please report it on the dedicated issue: **https://github.com/FoxSensei001/LoveIwara/issues/98** (the in-app tag dialog links here too).

**Contributing a fix** (for maintainers/contributors):

1. Edit the human-readable [`iwara_tags_localized.json`](tool/data/iwara_tags/iwara_tags_localized.json) (per-tag `zh-CN` / `zh-TW` / `ja` / `en`).
2. Regenerate the merged artifact and bundled asset: `dart run tool/data/iwara_tags/build_localized_min.dart`.
3. Commit both the source and the generated `iwara_tags.min.json` (see [`tool/data/iwara_tags/README.md`](tool/data/iwara_tags/README.md)).

The third-party **Oreno3d** metadata (origins / characters / tags) is localized the same way — dictionary in [`tool/data/oreno3d_tags/`](tool/data/oreno3d_tags/), bundled asset + jsDelivr CDN, shown in your current language on the video detail page and search cards.

> [!NOTE]
> Both tag dictionaries above are maintained for **zh-CN / zh-TW / ja / en only** — they are *not* extended to the other 8 UI languages (ko / th / id / vi / es / ru / fr / de). These are 2600+ ACG / Vtuber / doujin-slang terms that lean on subculture-specific phrasing rather than literal translation; scaling AI translation to 12 languages without anyone able to review the result risks silently-wrong tags nobody catches. In UI languages outside those four, tags aren't translated into that language — they fall back to the dictionary's **English** name instead (e.g. `mother` → `Mother`). Only a tag missing from the dictionary entirely falls back to its raw key, and that happens regardless of UI language. Details and rationale: [`docs/i18n/README.md`](docs/i18n/README.md).

</details>

## 🙏 Acknowledgments

This project drew inspiration and learned many best practices from these excellent repositories:

<div align="center">

<table>
  <tr>
    <td align="center" width="50%">
      <a href="https://github.com/iwrqk/iwrqk">
        <img src="https://opengraph.githubassets.com/1/iwrqk/iwrqk" alt="iwrqk/iwrqk" style="width: 100%; max-width: 500px;">
      </a>
      <br />
      <b>iwrqk/iwrqk</b> — Excellent Flutter-implemented Iwara client
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/wgh136/PicaComic">
        <img src="https://opengraph.githubassets.com/1/wgh136/PicaComic" alt="wgh136/PicaComic" style="width: 100%; max-width: 500px;">
      </a>
      <br />
      <b>wgh136/PicaComic</b> — Well-structured Flutter comic application
    </td>
  </tr>
</table>

</div>

### Contributors

Thanks to everyone who has contributed! 🎉

<div align="center">

<a href="https://github.com/FoxSensei001/LoveIwara/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=FoxSensei001/LoveIwara&max=100" alt="Contributors" />
</a>

</div>

## 🤝 Contributing

Pull requests are welcome! For major changes, please open an issue first to discuss what you'd like to change. Before reporting a new issue, check the existing [issues](https://github.com/FoxSensei001/LoveIwara/issues). Questions? Join our [Telegram group](https://t.me/+ITH4CV6Z_sc2ZWVl).

## 💬 Community

Join us on Telegram: **[Click here to join the group](https://t.me/+ITH4CV6Z_sc2ZWVl)**.

---

<div align="center">

**[Website](https://foxsensei001.github.io/LoveIwara/)** · **[Release notes](https://foxsensei001.github.io/LoveIwara/releases.html)** · **[Releases](https://github.com/FoxSensei001/LoveIwara/releases)** · **[Issues](https://github.com/FoxSensei001/LoveIwara/issues)** · **[Telegram](https://t.me/+ITH4CV6Z_sc2ZWVl)**

Made with ❤️ and Flutter · This is a fan-made client — please support official Iwara.

</div>
