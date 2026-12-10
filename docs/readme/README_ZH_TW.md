<div align="center">

<a href="https://foxsensei001.github.io/LoveIwara/">
    <img src="../../assets/icon/launcher_icon_v2.png" alt="Love Iwara logo" title="Love Iwara" width="112"/>
</a>

# Love Iwara <sup>(2i)</sup>

### Iwara 第三方用戶端，全平台都能用

一套程式碼 → Android · Meta Quest · Windows · macOS · Linux · iOS

<a href="https://foxsensei001.github.io/LoveIwara/"><img src="https://img.shields.io/badge/%E4%B8%8B%E8%BC%89%E6%9C%80%E6%96%B0%E7%89%88-%E5%AE%98%E7%B6%B2-0877d2?style=for-the-badge&logo=github&logoColor=white" alt="下載最新版"></a>
<a href="https://foxsensei001.github.io/LoveIwara/releases.html"><img src="https://img.shields.io/badge/%E6%9B%B4%E6%96%B0%E6%97%A5%E8%AA%8C-%E6%AD%B7%E4%BB%A3%E7%89%88%E6%9C%AC-27303D?style=for-the-badge&logo=readme&logoColor=white" alt="更新日誌"></a>
<a href="https://t.me/+ITH4CV6Z_sc2ZWVl"><img src="https://img.shields.io/badge/Telegram-%E4%BA%A4%E6%B5%81%E7%BE%A4-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white" alt="Telegram"></a>

[![Latest release](https://img.shields.io/github/v/release/FoxSensei001/LoveIwara?label=release&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/FoxSensei001/LoveIwara/total?label=downloads&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara/releases)
[![GitHub stars](https://img.shields.io/github/stars/FoxSensei001/LoveIwara?label=stars&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara)
[![License: MIT](https://img.shields.io/github/license/FoxSensei001/LoveIwara?labelColor=27303D&color=0877d2)](../../LICENSE)
![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?style=flat&logo=flutter&logoColor=white)

[English](../../README.md) · [日本語](README_JA.md) · [简体中文](README_ZH.md) · **繁體中文** · [한국어](README_KO.md) · [ภาษาไทย](README_TH.md) · [Bahasa Indonesia](README_ID.md) · [Tiếng Việt](README_VI.md) · [Español](README_ES.md) · [Русский](README_RU.md) · [Français](README_FR.md) · [Deutsch](README_DE.md)

</div>

<br>

> [!IMPORTANT]
> **使用限制** —— 本專案僅供學習與個人參考，**不建議用於正式環境**。**嚴禁在任何公開平台上宣傳推廣本專案。** 若有違反，可能會採取停止維護、刪除儲存庫等措施。

> [!WARNING]
> **免責聲明** —— 本應用程式的開發者與 Iwara 及其內容提供者沒有任何關聯，且本應用程式**不存放任何**內容。

## 📥 下載

**[官網](https://foxsensei001.github.io/LoveIwara/)會依你的裝置挑好安裝檔**，按鈕永遠指向最新的正式版；也可以直接到 [GitHub Release](https://github.com/FoxSensei001/LoveIwara/releases/latest) 自己選。

| 平台 | 系統需求 | 安裝檔 | |
|:---|:---|:---|:---:|
| 🤖 **Android** | Android 7.0 或以上 | `arm64-v8a` · `armeabi-v7a` · `x86_64` · 通用版 `.apk` | [下載](https://foxsensei001.github.io/LoveIwara/#pf-android) |
| 🥽 **Meta Quest** | Horizon OS · 獨立的 Quest 版 | `quest-arm64-v8a.apk` | [下載](https://foxsensei001.github.io/LoveIwara/#pf-quest) |
| 📱 **iOS / iPadOS** | iOS / iPadOS 15 或以上 | `.ipa`（需自行簽署） | [下載](https://foxsensei001.github.io/LoveIwara/#pf-ios) |
| 💻 **macOS** | macOS 12 或以上 | `.dmg` | [下載](https://foxsensei001.github.io/LoveIwara/#pf-macos) |
| 🪟 **Windows** | Windows 10 / 11 · x64 | 安裝程式 `.exe` | [下載](https://foxsensei001.github.io/LoveIwara/#pf-windows) |
| 🐧 **Linux** | x64 · 未經充分測試 | `.tar.gz` | [下載](https://foxsensei001.github.io/LoveIwara/#pf-linux) |

<details>
<summary><b>安裝方式</b></summary>

- **Android** —— 用瀏覽器下載後點開安裝。第一次會要求允許這個瀏覽器「安裝不明應用程式」，允許後返回繼續即可。
  - `arm64-v8a` —— 近幾年的絕大多數手機
  - `armeabi-v7a` —— 32 位元的舊手機、電視盒
  - `x86_64` —— 電腦上的 Android 模擬器、部分 Chromebook
  - 通用版 —— 不確定就選這個，檔案會大一些
- **Meta Quest** —— 頭顯需開啟開發人員模式，再用 SideQuest 或 `adb install` 安裝。一般的 Android 版在頭顯上只是一塊平面視窗，沒有空間功能。
- **iOS / iPadOS** —— IPA 沒有簽署，無法直接安裝。請使用 AltStore、SideStore 等側載工具，以您自己的 Apple ID 簽署後安裝。
- **macOS** —— 開啟 DMG，把應用程式拖進「應用程式」資料夾。第一次開啟如果提示無法驗證開發者，請到「系統設定 › 隱私權與安全性」點「強制打開」。
- **Windows** —— 安裝程式沒有程式碼簽署，SmartScreen 會提示「已保護您的電腦」，請點「其他資訊 › 仍要執行」。開啟了「智慧型應用程式控制」的電腦會直接攔下未簽署的程式。
- **Linux** —— 先解壓縮 zip 取得 tar.gz，再解壓出 `bundle` 資料夾，執行其中的 `i_iwara`。目前沒有測試裝置，遇到問題歡迎到 GitHub 回報。

</details>

## ✨ 能做的事

瀏覽、觀看、討論、收藏，Iwara 上常做的事，都能在應用程式裡完成。

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="../imgs/video_preview.png" alt="順暢的播放器">
      <h3>🎬 順暢的播放器</h3>
      基於 libmpv：畫質、倍速、進度條預覽圖、可點擊的時間戳記、「接著看」。VR180 / 360° 的影片可以在平面螢幕上拖曳環視。
    </td>
    <td width="50%" valign="top">
      <img src="../imgs/vr_video.jpg" alt="在 Meta Quest 裡看">
      <h3>🥽 在 Meta Quest 裡看</h3>
      獨立的 Quest 版：整個應用程式都在空間環境中，影片變成可以調整距離、曲率與格式的螢幕，用手勢或手把都能操作。
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="../imgs/search_result_page.png" alt="搜尋與篩選">
      <h3>🔍 搜尋與篩選</h3>
      可搜尋影片、圖庫、貼文、使用者、論壇，並有豐富的篩選；可在 iwara.tv 與 iwara.ai 之間切換。
    </td>
    <td width="50%" valign="top">
      <img src="../imgs/gallery_detail.png" alt="圖庫">
      <h3>🖼️ 圖庫</h3>
      順暢的縮放與平移，可選擇畫質。
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="../imgs/forum_page.png" alt="社群">
      <h3>💬 社群</h3>
      論壇發文與回覆、評論、私訊、站內通知都能在應用程式裡完成。
    </td>
    <td width="50%" valign="top">
      <img src="../imgs/local_page.png" alt="本機與下載">
      <h3>📂 本機與下載</h3>
      下載影片與圖庫；本機收藏和歷史紀錄都保存在您的裝置上。
    </td>
  </tr>
</table>

| **🌍 12 種介面語言** | **🈯 一鍵翻譯** | **⭐ 本機收藏** |
|:---|:---|:---|
| 包含 Quest 上的空間面板。 | 簡介、評論、貼文、私訊都能翻譯。 | 自訂收藏資料夾，依標籤篩選。 |
| **💾 備份與還原** | **🔒 應用鎖** | **🖥️ 桌面版也好用** |
| 匯出與匯入設定和歷史紀錄。 | PIN 碼或生物辨識。 | 響應式版面、快捷鍵，拖入檔案即可播放。 |

> [!TIP]
> **想繼續用網頁版？** 如果你是**內容創作者**，或者更習慣在 Iwara 網站上看，請務必試試我們的瀏覽器擴充功能 **[Iwara Enhanced](https://github.com/FoxSensei001/iwara-enhanced)**：裡面有專為創作者打造的內容管理系統（分步發布、草稿、範本、多語言標籤、作品管理牆），以及搜尋、篩選、翻譯、卡片預覽等一大批網頁優化，原本的用法完全不變。[下載與安裝 →](https://foxsensei001.github.io/iwara-enhanced/)

<details>
<summary><b>📋 完整功能清單</b></summary>

### 🎥 影片
- 以 **media_kit**（libmpv）驅動的流暢播放
- 畫質選擇 · 播放速度控制（含預設 / 自動速度）· 全螢幕
- 進度條停留與拖曳時顯示**預覽縮圖**
- **可點擊的時間戳**——點選簡介與評論中被標示的時間戳，直接跳到該片段
- **「繼續觀看」**抽屜選單 + 可選的進入影片後自動播放
- 即時載入速度顯示
- **平面螢幕上的環視取景**——VR180 / 360° 的片子在其他地方只會顯示成兩個擠扁的半幅；在這裡是一個比例正常、可以拖曳環顧的取景窗。由於 Iwara 的檔案完全不帶球面中繼資料，格式只能靠啟發式推斷，隨時可以手動修正，修正結果會為這支影片永久記住
- **「遠近」**——按住即可把畫面推遠或拉近（平面片調畫面縮放，環視片調視野角）
- **用其他應用程式開啟**——把目前的影片交給 MX Player / VLC，交給 Skybox、Pigasus 這類 VR 播放器，桌面版還可自訂外部播放器；優先使用本機或已下載的檔案，並提供「複製連結」作為後備
- 桌面版：把本機影片檔**拖曳**到視窗即可立即播放

### 🌐 瀏覽與探索
- 多分類**搜尋**：影片 · 圖庫 · 貼文 · 使用者 · 論壇
- 執行期間在 `iwara.tv` 與 `iwara.ai` 之間**切換站台**
- 整合**最新消息**（`news.iwara.tv`）
- 整合 **Oreno3d** 標籤來源，提供更豐富的影片標籤
- 訂閱、多樣的篩選條件，以及適用於桌面／平板的響應式版面

### 🖼️ 圖庫
- 圖片瀏覽，支援流暢的縮放與平移
- 圖庫檢視器支援畫質設定

### 💬 社群
- **論壇**：建立與編輯主題和回覆
- **貼文**：瀏覽與留言
- **評論**：瀏覽與回覆
- **私訊**：瀏覽與回覆
- **站內通知**：瀏覽與回覆

### 👤 帳號與分享
- 使用者驗證、個人資料管理、追蹤系統
- **分享**影片 / 圖庫 / 貼文 / 主題 / 使用者
- Android 深層連結轉接：在其他 App 中開啟 Iwara 連結時會跳回 2i 繼續瀏覽

### 🗂️ 本機資料與實用功能
- **瀏覽紀錄**（本機）：影片 · 圖庫 · 貼文 · 論壇
- **本機收藏**，可自訂收藏資料夾
- **下載** *(Beta)*：影片 / 圖庫 / 單一檔案，可自訂路徑（含 Android 外接 SD/TF 卡）
- **備份與還原**：匯出 / 匯入設定與瀏覽紀錄
- **翻譯**：影片簡介、貼文、評論、論壇、對話等
- **應用程式鎖**：PIN／生物辨識
- 「記住上次音量」選項（PC）

### 🌍 多國語言
**介面支援 12 種語言** —— English · 简体中文 · 繁體中文 · 日本語 · 한국어 · ภาษาไทย · Bahasa Indonesia · Tiếng Việt · Español · Русский · Français · Deutsch——包括 Quest 上的空間面板，它跟隨應用程式內的語言設定而不是系統語言。標籤（Iwara / Oreno3d）的翻譯涵蓋範圍較小，見[下文](#-多語系)。

> 還有更多隱藏功能等你挖掘，也有更多功能正在路上。有想法嗎？歡迎開 [Issue](https://github.com/FoxSensei001/LoveIwara/issues) 或加入 [Telegram 群組](https://t.me/+ITH4CV6Z_sc2ZWVl)。

</details>

## 🥽 Meta Quest / VR

<table>
  <tr>
    <td width="50%"><img src="../imgs/vr_video.jpg" alt="幕布與它的控制面板"></td>
    <td width="50%"><img src="../imgs/gallery_quest.jpg" alt="圖庫：一塊幕布 + 一條膠片"></td>
  </tr>
  <tr>
    <td align="center"><b>幕布與它的控制面板</b></td>
    <td align="center"><b>圖庫：一塊幕布 + 一條膠片</b></td>
  </tr>
</table>

*以獨立的 `quest` 安裝檔發佈，基於 Meta Spatial SDK 建置。一般 Android 版不連結其中任何內容，`minSdk` 也保持不變。*

**整個應用程式住在一個空間環境裡。** 從 Quest 主畫面點開就直接進入常駐的沉浸空間。應用程式的全部——瀏覽、搜尋、留言、軟鍵盤——作為一塊 2D 面板懸浮在你面前，沒有任何功能被裁減。這塊面板是**微曲面**的（30° 弧度，預設 1.6 m 寬時約合「3000R」那一檔曲面螢幕）：定死的是弧度而不是半徑，所以視窗拉寬拉窄，彎的程度看上去始終一致。

<details>
<summary><b>視窗、布幕、畫廊與操作方式</b></summary>

**三塊視窗，一套手勢。** 應用程式面板、幕布與控制面板各自帶一圈窗框：握把扳機按在視窗本體上就能拖曳，四條邊拖曳、四個角以視窗中心為原點縮放，視窗始終面朝著你。尺寸與位置都會記住。頭部追蹤沒穩之前一律不現身——不會出現「先在錯的位置閃一下再跳過去」。

**播放器會變成空間裡的一塊幕布。** 開啟影片即自動交出（可關閉）。
- **螢幕形狀**——平面，或三段曲率。距離、幕寬與畫面比例都可調，並**依畫面比例分別記憶**：回到一支 4:3 的片子，就恢復你為 4:3 設過的那套擺位。
- **影片格式**——2D / 3D、左右半幅與全幅、上下半幅與全幅、180° 與 360° 環視；從檔案自動辨識，也可以手動修正。EAC 與魚眼會被辨識出來、標註為不支援，並轉交外部播放器。
- **播放控制**——0.5×–3.0× 倍速、循環、音量、顯示目標時間與增量的拖曳預覽、畫在幕布正中的緩衝指示，面板上還有時鐘與電量。
- **空間裡的「繼續觀看」**——和 2D 應用程式同一套分區影片池（來源清單、訂閱、播放清單、最愛、已下載、稍後觀看），帶封面。換片不必離開空間；面板會進入載入狀態，下一支載入失敗就把上一支放回去。
- **直連網址過期會自行處理**——網址會在到期前主動更新；播到一半回傳 404 也會觸發更新並從原位置續播。
- **場景**——透視，或純黑虛空。

**空間畫廊。** 圖庫開啟後是一塊大幕布加一條膠片，幾十張圖——以及混在其中的影片——始終是一個物件，而不是幾十塊合成圖層。幻燈片可選 3 / 5 / 10 / 20 秒，畫質分標準與原圖，在幕布上橫向拖曳即可翻頁。直式圖片會被裝進 16:9 的盒子裡，9:16 的插畫不會在你面前豎起一堵牆。

**手勢或控制器都行。**
- *手勢*——官方那套射線與捏合。在面板以外的任何地方捏一下，就是控制面板的顯隱開關。
- *控制器*——A/X 播放暫停，B/Y 收起面板或返回應用程式，Menu 開啟設定。握把扳機不用瞄準就能抓住幕布。搖桿左右拖曳進度並帶加速（輕推一下是 5 秒，按住能一路加到每秒 15 分鐘），上下把幕布推遠或拉近。
- 摘下頭戴裝置自動暫停、戴回來繼續；系統重新定位會把所有東西重新擺到你面前。

**第一次進來會先上一課。** 頭戴裝置上的首次導覽不是把觸控那套「雙指捏合、長按倍速」照搬過來——空間裡根本沒有可觸控的畫面。取而代之的是**空間影片**與**空間畫廊**兩組課程：控制器貼圖跟著按鍵與搖桿逐格動，幕布、面板與射線按真實幾何擺位，控制器與裸手各示範一遍。系統開了「減弱動態效果」就只畫一格有資訊量的靜止圖；設定裡隨時可以重看。

</details>

## 📸 更多截圖

<p align="center"><img src="../imgs/home_screen.png" alt="Love Iwara" width="860"></p>

| | |
|:---:|:---:|
|<img src="../imgs/gallery.png" alt="Gallery list" width="420">|<img src="../imgs/search_page.png" alt="Search" width="420">|
|<img src="../imgs/sub_page.png" alt="Subscriptions" width="420">|<img src="../imgs/thread_detail.png" alt="Thread detail" width="420">|
|<img src="../imgs/user_detail_page.png" alt="Profile" width="420">|<img src="../imgs/settings_page.png" alt="Theme settings" width="420">|

## ❓ 常見問題

<details>
<summary><b>免費嗎？是官方的嗎？</b></summary>

免費且開放原始碼（MIT）。這是社群製作的非官方用戶端，與 Iwara 沒有關聯，也不託管任何內容。

</details>

<details>
<summary><b>會收集我的資料嗎？</b></summary>

不會。應用程式內沒有統計或當機回報。連網只為載入 Iwara 的內容以及您使用的功能：檢查更新（GitHub）、標籤詞庫（jsDelivr）、翻譯（您選的翻譯服務）、Oreno3d 標籤等。歷史、收藏、下載都只存在您的裝置上。

</details>

<details>
<summary><b>怎麼更新？</b></summary>

應用程式預設每 24 小時檢查一次新版本（可在設定中關閉），也可以在「關於」中手動檢查。有新版本時，下載新的安裝包覆蓋安裝即可。

[更新日誌 →](https://foxsensei001.github.io/LoveIwara/releases.html)

</details>

<details>
<summary><b>為什麼系統提示有風險？</b></summary>

安裝包沒有透過應用程式商店發布，也沒有商業程式碼簽署，所以 Android、Windows、macOS 都會提示一次。安裝包都由 GitHub Actions 從公開原始碼建置，可以到 Release 頁面核對。

[GitHub Releases →](https://github.com/FoxSensei001/LoveIwara/releases)

</details>

## 🛠️ 參與開發

> [!NOTE]
> 本專案最初只是個學習專案——我第一次嘗試開發跨平台 Flutter 應用程式。有些程式碼可能還不夠完善，但它持續在維護，功能也相當豐富。如果你也在學 Flutter，希望我們可以一起成長。歡迎送 PR 與回饋！

### 🧰 技術架構

| 面向 | 函式庫 |
|---|---|
| 框架 | **Flutter** + Dart |
| 狀態管理 | **GetX** (`get`) |
| 路由 | **go_router** |
| 網路 | **Dio**（+ CookieJar / Cloudflare 攔截器） |
| 影片 | **media_kit**（libmpv） |
| 本機儲存 | **sqlite3** · **get_storage** · **flutter_secure_storage** |
| 多語系 | **slang** |
| 桌面外框 | **window_manager**（自訂標題列、拖放） |

### 🚀 快速開始

```bash
# 1. 複製儲存庫
git clone https://github.com/FoxSensei001/LoveIwara.git
cd LoveIwara

# 2. 檢查開發工具鏈
flutter doctor

# 3. 安裝相依套件
flutter pub get

# 4. 執行（自動選擇已連接的裝置）
flutter run --flavor standard   # Android 必須帶 flavor，見下方說明
# …或指定平台（桌面端 / iOS 不需要 flavor）：
flutter run -d windows   # macos / linux / ios
```

> [!IMPORTANT]
> **Android 有兩個產物維度（product flavor）。** `standard` 是一般手機 / 平板套件（`minSdk 24`、全 ABI）；
> `quest` 是 Meta Quest / Horizon OS 套件（`minSdk 34`、僅 arm64，內含約 50 MB 的 Meta Spatial SDK）。
> 一旦定義了 flavor，AGP 就不再存在「不帶 flavor」的變體，因此 **Android 的每一條 `flutter run` /
> `flutter build` 都必須帶 `--flavor`**，裸命令會直接失敗。

> [!TIP]
> 修改任何 `lib/i18n/*.i18n.yaml` 之後，請執行 `dart run slang` 重新產生多語系字串。
> 完整的相依套件請見 [`pubspec.yaml`](../../pubspec.yaml) —— 少數套件需要額外的設定步驟。

<details>
<summary><b>🛠️ 完整開發環境設定</b></summary>

### 事前準備
- Flutter SDK（建議使用最新穩定版）· Dart SDK · Git
- 建議的 IDE：Android Studio / VS Code / Cursor + Flutter 外掛

### 各平台需求

**Windows**
- Windows 10 以上（64 位元）、Visual Studio 2022 以上、Windows 10 SDK
```bash
flutter doctor -v
```

**macOS**
- 最新版 macOS + Xcode + CocoaPods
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

**Android** —— Android Studio + Android SDK + 模擬器／實機
**iOS** —— Xcode + 模擬器／實機 + Apple 開發者帳號（上架時需要）

### 建置發行版本
```bash
flutter build apk --release --flavor standard         # Android APK（手機 / 平板）
flutter build appbundle --release --flavor standard   # Android AAB
flutter build apk --release --flavor quest --target-platform android-arm64   # Meta Quest APK
flutter build ios --release          # iOS
flutter build windows --release      # Windows
flutter build macos --release        # macOS
flutter build linux --release        # Linux
```

### 常用指令
```bash
dart run slang     # 重新產生多語系字串
flutter analyze    # 靜態分析
flutter test       # 執行測試
flutter clean      # 清除建置快取
flutter devices    # 列出已連接的裝置
```

### 疑難排解
```bash
# 相依套件衝突
flutter pub cache repair && flutter clean && flutter pub get
# 模擬器
flutter emulators && flutter emulators --launch <emulator_id>
```

### 畫面截圖
截圖使用示例資料和佔位圖。[重新產生截圖](../imgs/README.md)。

</details>

<details>
<summary><b>🔐 Android 簽署設定</b></summary>

若要建置已簽署的發行版 APK：

**1. 產生 keystore**（在 `android/app` 目錄下執行）：
```bash
keytool -genkeypair -v -keystore keystore.jks -alias <your_key_alias> -keyalg RSA -keysize 2048 -validity 10000
```
請確認 `keystore.jks` 最後放在 `android/app` 目錄中。

**2. 設定簽署資訊**（`android/app/build.gradle`）：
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
並在 `android/gradle.properties` 中加入佔位變數：
```properties
MY_KEYSTORE_PASSWORD=${KEYSTORE_PASSWORD}
MY_KEY_ALIAS=${KEY_ALIAS}
MY_KEY_PASSWORD=${KEY_PASSWORD}
```

**3. GitHub Actions** —— 在儲存庫的 Secrets 中新增：`KEYSTORE_BASE64`（`keystore.jks` 的 base64）、`KEYSTORE_PASSWORD`、`KEY_ALIAS`、`KEY_PASSWORD`。接著在 `.github/workflows/build.yml` 中：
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

**4. 建置** —— 執行 `flutter build apk --release --flavor standard`，產物位於 `build/app/outputs/flutter-apk/app-standard-release.apk`；Quest 套件請用 `flutter build apk --release --flavor quest --target-platform android-arm64`，產物是 `app-arm64-v8a-quest-release.apk`。

</details>

### 🗺️ 近期規劃

**Quest 適配已經落地**——詳見上面的 [Meta Quest / VR](#-meta-quest--vr)。它以獨立安裝檔發佈，由獨立的 CI 工作產出，一般 Android 版不受任何影響。

頭戴裝置這邊仍然開著的帳：

- 空間面板的顯示記憶體釋放路徑目前是失效的。
- 空間場景與 Flutter 共用同一條主執行緒，這件事的影格開銷從未量過。
- 應用程式面板目前是 Activity 承載的，應當遷移到 View 承載的面板——官方明寫後者是兩者中更輕的那個。
- EAC 與魚眼投影能辨識出來，但只能轉交外部播放器，尚未自己算繪。

其他方面：下載仍標著測試版；Linux 能建置，但缺測試裝置、始終未經測試。

## 🌍 多語系

介面目前支援 **12 種語言**；除了最初那四種（English / 简体中文 / 繁體中文 / 日本語，已經人工校對）之外，其餘都是機器翻譯，還沒逐條人工校對。如果你願意幫忙改進，請從簡體中文範本開始：[`lib/i18n/zh-CN.i18n.yaml`](../../lib/i18n/zh-CN.i18n.yaml)，接著執行 `dart run slang`。完整的各語言狀態與維護指令見 **[`docs/i18n/README.md`](../i18n/README.md)**。

<details>
<summary><b>🏷️ Iwara 標籤在地化</b></summary>

Iwara 的原始標籤是英文式的 key（例如 `mother`、`blue_archive`）。App 內建了一份由社群維護的詞庫，把每個標籤對應到 **簡體中文 / 繁體中文 / 日文 / 英文**，因此在詳情頁、搜尋和標籤列表頁都會以你目前的語言顯示標籤。

運作方式：

- **詞庫**：位於 [`tool/data/iwara_tags/`](../../tool/data/iwara_tags/)，App 實際使用的是合併壓縮後的 [`iwara_tags.min.json`](../../tool/data/iwara_tags/iwara_tags.min.json)。
- **發布方式**：隨 App 內建一份離線備援（`assets/data/iwara_tags.min.json`），並透過 jsDelivr CDN 熱更新——因此**不必重新發布新版本**也能改善用詞。
- **App 內**：標籤 chip 會顯示譯名；詳情頁標籤卡片的展開／收合那一列有一個圖示按鈕，可在 **原始 key ⇄ 譯文** 之間切換；長按／右鍵點擊標籤（或在標籤列表頁點選標籤標題）會開啟對話框，同時顯示譯文與原始 key、複製按鈕以及回報連結。

這些是針對 2600 多個 ACG / Vtuber / NSFW 詞彙的盡力翻譯，可能會有錯誤。

> **發現翻譯有誤或不通順？** 歡迎在專屬的 issue 回報：**https://github.com/FoxSensei001/LoveIwara/issues/98**（App 內的標籤對話框也會連到這裡）。

**送出修正**（給維護者／貢獻者）：

1. 編輯人類可讀的 [`iwara_tags_localized.json`](../../tool/data/iwara_tags/iwara_tags_localized.json)（每個標籤的 `zh-CN` / `zh-TW` / `ja` / `en`）。
2. 重新產生合併後的產物與內建資源：`dart run tool/data/iwara_tags/build_localized_min.dart`。
3. 原始檔與產生的 `iwara_tags.min.json` 都要一起提交（詳見 [`tool/data/iwara_tags/README.md`](../../tool/data/iwara_tags/README.md)）。

第三方 **Oreno3d** 的中繼資料（原作 / 角色 / 標籤）也用同樣的方式在地化——詞庫位於 [`tool/data/oreno3d_tags/`](../../tool/data/oreno3d_tags/)，內建資源 + jsDelivr CDN，會在影片詳情頁與搜尋卡片上以你目前的語言顯示。

> [!NOTE]
> 以上兩份標籤詞庫只維護 **zh-CN / zh-TW / ja / en** 四種語言，**沒有**隨介面語言一起擴充到其餘 8 種（ko / th / id / vi / es / ru / fr / de）。這 2600 多條 ACG / Vtuber / 同人黑話高度依賴次文化圈子約定俗成的譯法，而非字面直譯；把 AI 翻譯鋪到沒人能校對的語言上，只會留下沒人發現的錯譯。在這四種之外的介面語言裡，標籤不會被翻譯成該語言，而是回退顯示詞庫裡的**英文**譯名（如 `mother` → `Mother`）。只有當某個標籤完全不在詞庫裡時，才會回退到原始 key，這與介面語言無關。詳細說明見 [`docs/i18n/README.md`](../i18n/README.md)。

</details>

## 🙏 致謝

本專案在開發過程中受到以下優秀專案的啟發，也從中學到許多實作方式與最佳實務：

<div align="center">

<table>
  <tr>
    <td align="center" width="50%">
      <a href="https://github.com/iwrqk/iwrqk">
        <img src="https://opengraph.githubassets.com/1/iwrqk/iwrqk" alt="iwrqk/iwrqk" style="width: 100%; max-width: 500px;">
      </a>
      <br />
      <b>iwrqk/iwrqk</b> —— 優秀的 Flutter 版 Iwara 用戶端
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/wgh136/PicaComic">
        <img src="https://opengraph.githubassets.com/1/wgh136/PicaComic" alt="wgh136/PicaComic" style="width: 100%; max-width: 500px;">
      </a>
      <br />
      <b>wgh136/PicaComic</b> —— 結構良好的 Flutter 漫畫應用程式
    </td>
  </tr>
</table>

</div>

### 專案貢獻者

感謝每一位為本專案付出的人！🎉

<div align="center">

<a href="https://github.com/FoxSensei001/LoveIwara/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=FoxSensei001/LoveIwara&max=100" alt="專案貢獻者" />
</a>

</div>

## 🤝 參與貢獻

歡迎送出 Pull Request！如果是比較大的更動，請先開一個 issue 討論你想改的內容。回報新問題之前，請先看看既有的 [issues](https://github.com/FoxSensei001/LoveIwara/issues)。有任何疑問嗎？歡迎加入我們的 [Telegram 群組](https://t.me/+ITH4CV6Z_sc2ZWVl)。

## 💬 交流社群

加入我們的 Telegram 社群：**[點此加入群組](https://t.me/+ITH4CV6Z_sc2ZWVl)**。

---

<div align="center">

**[官網](https://foxsensei001.github.io/LoveIwara/)** · **[更新日誌](https://foxsensei001.github.io/LoveIwara/releases.html)** · **[Releases](https://github.com/FoxSensei001/LoveIwara/releases)** · **[Issues](https://github.com/FoxSensei001/LoveIwara/issues)** · **[Telegram](https://t.me/+ITH4CV6Z_sc2ZWVl)**

以 ❤️ 與 Flutter 打造 · 這是粉絲自製的用戶端，請支持 Iwara 官方。

</div>
