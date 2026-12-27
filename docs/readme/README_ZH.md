<div align="center">

<a href="https://foxsensei001.github.io/LoveIwara/">
    <img src="../../assets/icon/launcher_icon_v2.png" alt="Love Iwara logo" title="Love Iwara" width="112"/>
</a>

# Love Iwara <sup>(2i)</sup>

### Iwara 第三方客户端，全平台都能用

一套代码 → Android · Meta Quest · Windows · macOS · Linux · iOS

<a href="https://foxsensei001.github.io/LoveIwara/"><img src="https://img.shields.io/badge/%E4%B8%8B%E8%BD%BD%E6%9C%80%E6%96%B0%E7%89%88-%E5%AE%98%E7%BD%91-0877d2?style=for-the-badge&logo=github&logoColor=white" alt="下载最新版"></a>
<a href="https://foxsensei001.github.io/LoveIwara/releases.html"><img src="https://img.shields.io/badge/%E6%9B%B4%E6%96%B0%E6%97%A5%E5%BF%97-%E5%8E%86%E4%BB%A3%E7%89%88%E6%9C%AC-27303D?style=for-the-badge&logo=readme&logoColor=white" alt="更新日志"></a>
<a href="https://t.me/+ITH4CV6Z_sc2ZWVl"><img src="https://img.shields.io/badge/Telegram-%E4%BA%A4%E6%B5%81%E7%BE%A4-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white" alt="Telegram"></a>

[![Latest release](https://img.shields.io/github/v/release/FoxSensei001/LoveIwara?label=release&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/FoxSensei001/LoveIwara/total?label=downloads&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara/releases)
[![GitHub stars](https://img.shields.io/github/stars/FoxSensei001/LoveIwara?label=stars&labelColor=27303D&color=0D1117&logo=github&logoColor=FFFFFF&style=flat)](https://github.com/FoxSensei001/LoveIwara)
[![License: MITNC-1.1](https://img.shields.io/badge/License-MITNC--1.1-0877d2?labelColor=27303D)](../../LICENSE)
![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?style=flat&logo=flutter&logoColor=white)

[English](../../README.md) · [日本語](README_JA.md) · **简体中文** · [繁體中文](README_ZH_TW.md) · [한국어](README_KO.md) · [ภาษาไทย](README_TH.md) · [Bahasa Indonesia](README_ID.md) · [Tiếng Việt](README_VI.md) · [Español](README_ES.md) · [Русский](README_RU.md) · [Français](README_FR.md) · [Deutsch](README_DE.md)

</div>

<br>

> [!IMPORTANT]
> **使用限制** —— 本项目仅供学习与个人参考，**不建议用于生产环境**。**严禁在任何公开平台进行宣传推广。** 如有违反，将采取包括但不限于停止维护、删除仓库等措施。

> [!WARNING]
> **免责声明** —— 本应用的开发者与 Iwara 及其内容提供商没有任何关联，且本应用**不托管任何**内容。

## 📥 下载安装

**[官网](https://foxsensei001.github.io/LoveIwara/)会按你的设备挑好安装包**，按钮始终指向最新的正式版；也可以直接去 [GitHub Release](https://github.com/FoxSensei001/LoveIwara/releases/latest) 自己选。

| 平台 | 系统要求 | 安装包 | |
|:---|:---|:---|:---:|
| 🤖 **Android** | Android 7.0 及以上 | `arm64-v8a` · `armeabi-v7a` · `x86_64` · 通用版 `.apk` | [下载](https://foxsensei001.github.io/LoveIwara/#pf-android) |
| 🥽 **Meta Quest** | Horizon OS · 独立的 Quest 版 | `quest-arm64-v8a.apk` | [下载](https://foxsensei001.github.io/LoveIwara/#pf-quest) |
| 📱 **iOS / iPadOS** | iOS / iPadOS 15 及以上 | `.ipa`（需自行签名） | [下载](https://foxsensei001.github.io/LoveIwara/#pf-ios) |
| 💻 **macOS** | macOS 12 及以上 | `.dmg` | [下载](https://foxsensei001.github.io/LoveIwara/#pf-macos) |
| 🪟 **Windows** | Windows 10 / 11 · x64 | 安装程序 `.exe` | [下载](https://foxsensei001.github.io/LoveIwara/#pf-windows) |
| 🐧 **Linux** | x64 · 未经充分测试 | `.tar.gz` | [下载](https://foxsensei001.github.io/LoveIwara/#pf-linux) |

<details>
<summary><b>怎么安装</b></summary>

- **Android** —— 用浏览器下载后点开安装。第一次会要求允许这个浏览器「安装未知应用」，允许后返回继续即可。
  - `arm64-v8a` —— 近几年的绝大多数手机
  - `armeabi-v7a` —— 32 位的老手机、电视盒子
  - `x86_64` —— 电脑上的安卓模拟器、Chromebook
  - 通用版 —— 不确定就选它，体积大一些
- **Meta Quest** —— 头显需开启开发者模式，再用 SideQuest 或 `adb install` 安装。普通安卓包装在头显上只是一块平面窗口，没有空间功能。
- **iOS / iPadOS** —— IPA 没有签名，不能直接安装。用 AltStore、SideStore 等侧载工具用你自己的 Apple ID 签名后安装。
- **macOS** —— 打开 DMG，把应用拖进「应用程序」。第一次打开如果提示无法验证开发者，到「系统设置 › 隐私与安全性」点「仍要打开」。
- **Windows** —— 安装程序没有代码签名，SmartScreen 会提示「已保护你的电脑」，点「更多信息 › 仍要运行」。开启了「智能应用控制」的电脑会直接拦下未签名的程序。
- **Linux** —— 先解压 zip 得到 tar.gz，再解压出 `bundle` 目录，运行其中的 `i_iwara`。缺少测试设备，遇到问题欢迎到 GitHub 反馈。

</details>

## ✨ 能做的事

浏览、观看、讨论、收藏，Iwara 上常用的事情都能在应用里做完。

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="../imgs/video_preview.png" alt="顺滑的播放器">
      <h3>🎬 顺滑的播放器</h3>
      基于 libmpv：清晰度、倍速、进度条预览图、可点击的时间戳、「接着看」。VR180 / 360° 的片子能在平面屏上拖动环视。
    </td>
    <td width="50%" valign="top">
      <img src="../imgs/vr_video.jpg" alt="在 Quest 里看">
      <h3>🥽 在 Quest 里看</h3>
      独立的 Quest 版：整个应用住在空间环境里，视频变成可以调远近、曲率和格式的幕布，手势和手柄都能操作。
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="../imgs/search_result_page.png" alt="搜索与筛选">
      <h3>🔍 搜索与筛选</h3>
      视频、图库、帖子、用户、论坛分类搜索，丰富的筛选；可以在 iwara.tv 和 iwara.ai 之间切换。
    </td>
    <td width="50%" valign="top">
      <img src="../imgs/gallery_detail.png" alt="图库">
      <h3>🖼️ 图库</h3>
      顺滑缩放和平移，可选画质。
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="../imgs/forum_page.png" alt="社区">
      <h3>💬 社区</h3>
      论坛发帖回帖、评论、私信、站内通知都能在应用里完成。
    </td>
    <td width="50%" valign="top">
      <img src="../imgs/local_page.png" alt="本地与下载">
      <h3>📂 本地与下载</h3>
      下载视频和图库，本地收藏夹、浏览历史都存在你的设备上。
    </td>
  </tr>
</table>

| **🌍 12 种界面语言** | **🈯 一键翻译** | **⭐ 本地收藏** |
|:---|:---|:---|
| 包括 Quest 上的空间面板。 | 简介、评论、帖子、私信都能翻译。 | 自定义收藏夹，按标签筛选。 |
| **💾 备份与恢复** | **🔒 应用锁** | **🖥️ 桌面也好用** |
| 配置和历史记录导出、导入。 | PIN 码或生物识别。 | 响应式布局、快捷键、拖入本地文件直接播放。 |

> [!TIP]
> **想继续用网页版？** 如果你是**内容创作者**，或者更习惯在 Iwara 网站上看，请务必试试我们的浏览器插件 **[Iwara Enhanced](https://github.com/FoxSensei001/iwara-enhanced)**：里面有专为创作者做的内容管理系统（分步发布、草稿、模板、多语言标签、作品管理墙），以及搜索、筛选、翻译、卡片预览等一大批网页优化，原来的用法一点不变。[下载与安装 →](https://foxsensei001.github.io/iwara-enhanced/)

<details>
<summary><b>📋 完整功能清单</b></summary>

### 🎥 视频
- 基于 **media_kit**（libmpv）的流畅播放
- 清晰度选择 · 播放倍速控制（含默认 / 自动倍速）· 全屏
- 进度条悬停与拖拽时的**预览缩略图**
- **可点击的时间节点**——点击简介与评论中高亮的时间戳，直接跳转到对应位置
- **「接着看」**抽屉 + 可选的进入视频自动播放
- 实时加载速率显示
- **平面屏上的环视取景**——VR180 / 360° 的片子在别处只会显示成两个挤扁的半幅；在这里是一个比例正常、可以拖动环顾的取景窗。由于 Iwara 的文件完全不带球面元数据，格式只能靠启发式推断，随时可以手动纠正，纠正结果会为这条视频永久记住
- **「远近」**——按住即可把画面推远或拉近（平面片调画面缩放，环视片调视野角）
- **用其他应用打开**——把当前视频交给 MX Player / VLC，交给 Skybox、Pigasus 这类 VR 播放器，桌面端还可自定义外部播放器；优先使用本地或已下载的文件，并提供「复制链接」兜底
- 桌面端：将本地视频文件**拖拽**到窗口即可直接播放

### 🌐 浏览与发现
- 多分类**搜索**：视频 · 图库 · 帖子 · 用户 · 论坛
- 运行时在 `iwara.tv` 与 `iwara.ai` 之间**切换站点**
- **新闻**资讯接入（`news.iwara.tv`）
- 接入 **Oreno3d** 标签源，提供更丰富的视频标签
- 订阅、丰富的筛选，以及面向桌面/平板的响应式布局

### 🖼️ 图库
- 图片浏览，支持顺滑的缩放与平移
- 图库查看器支持画质设置

### 💬 社区
- **论坛**：发布与编辑帖子、回复
- **帖子**：浏览与评论
- **评论**：浏览与回复
- **私信**：浏览与回复
- **站内消息通知**：浏览与回复

### 👤 账号与分享
- 用户认证、个人资料管理、关注系统
- **分享**视频 / 图库 / 帖子 / 论坛 / 用户
- 安卓深链跳转：在其他应用中打开 Iwara 链接会跳转回 2i 继续浏览

### 🗂️ 本地数据与实用工具
- **历史记录**（本地）：视频 · 图库 · 帖子 · 论坛
- **本地收藏**，支持自定义收藏夹
- **下载** *(测试版)*：视频 / 图库 / 单文件，支持自定义路径（含 Android 外置 SD/TF 卡）
- **备份与恢复**：导出 / 导入配置与历史记录
- **翻译**：视频描述、帖子、评论、论坛、会话等
- **应用锁**：PIN / 生物识别
- 「记住音量」选项（PC）

### 🌍 多语言
**界面支持 12 门语言** —— English · 简体中文 · 繁體中文 · 日本語 · 한국어 · ภาษาไทย · Bahasa Indonesia · Tiếng Việt · Español · Русский · Français · Deutsch——包括 Quest 上的空间面板，它跟随应用内的语言设置而不是系统语言。标签（Iwara / Oreno3d）的翻译覆盖范围更小，见[下文](#-国际化)。

> 还有更多隐藏功能等你发现，也有更多功能在路上。有想法？欢迎提交 [Issue](https://github.com/FoxSensei001/LoveIwara/issues) 或加入 [Telegram 群组](https://t.me/+ITH4CV6Z_sc2ZWVl)。

</details>

## 🥽 Meta Quest / VR

<table>
  <tr>
    <td width="50%"><img src="../imgs/vr_video.jpg" alt="幕布与它的控制面板"></td>
    <td width="50%"><img src="../imgs/gallery_quest.jpg" alt="图库：一块幕布 + 一条胶片"></td>
  </tr>
  <tr>
    <td align="center"><b>幕布与它的控制面板</b></td>
    <td align="center"><b>图库：一块幕布 + 一条胶片</b></td>
  </tr>
</table>

*作为独立的 `quest` 安装包发布，基于 Meta Spatial SDK 构建。普通安卓包不链接其中任何内容，`minSdk` 也保持不变。*

**整个应用住在一个空间环境里。** 从 Quest 主页点开就直接进入常驻的沉浸空间。应用的全部——浏览、搜索、评论、软键盘——作为一块 2D 面板悬浮在你面前，没有任何功能被裁剪。这块面板是**微曲面**的（30° 弧度，默认 1.6 m 宽时约合「3000R」那一档曲面屏）：定死的是弧度而不是半径，所以窗拉宽拉窄，弯的程度看上去始终一致。

<details>
<summary><b>窗口、幕布、画廊与操作方式</b></summary>

**三块窗，一套手势。** 应用面板、幕布、控制面板各自带一圈窗框：抓握扳机按在窗体上就能拖，四条边拖动、四个角以窗中心为原点缩放，窗始终面朝着你。尺寸与位置都会记住。头部追踪没稳之前一律不露面——不会出现「先在错的位置闪一下再跳过去」。

**播放器会变成空间里的一块幕布。** 打开视频即自动交出（可关）。
- **屏幕形状**——平面，或三档曲率。距离、幕宽与画幅都可调，并**按画面比例分别记忆**：回到一条 4:3 的片子，就恢复你为 4:3 设过的那套摆位。
- **视频格式**——2D / 3D、左右半幅与全幅、上下半幅与全幅、180° 与 360° 环视；从文件自动识别，也可以手动纠正。EAC 与鱼眼会被识别出来、标注为不支持，并转交外部播放器。
- **播放控制**——0.5×–3.0× 倍速、循环、音量、显示目标时间与增量的拖动预览、画在幕布正中的缓冲指示，面板上还有时钟与电量。
- **空间里的「接着看」**——和 2D 应用同一套分区视频池（来源列表、订阅、播放列表、最爱、已下载、稍后再看），带封面。换片不必离开空间；面板会进入加载态，下一条加载失败就把上一条放回去。
- **直链过期会自处理**——地址在到期前主动刷新；播到一半返回 404 也会触发刷新并从原位置续播。
- **场景**——直通，或纯黑虚空。

**空间画廊。** 图库打开后是一块大幕布加一条胶片，几十张图——以及混在其中的视频——始终是一个物体，而不是几十块合成层。幻灯片可选 3 / 5 / 10 / 20 秒，画质分标准与原图，在幕布上横向拖动即可翻页。竖图会被装进 16:9 的盒子里，9:16 的插画不会在你面前竖起一堵墙。

**手势或手柄都行。**
- *手势*——官方那套射线与捏合。在面板以外的任何地方捏一下，就是控制面板的显隐开关。
- *手柄*——A/X 播放暂停，B/Y 收起面板或返回应用，Menu 打开设置。抓握扳机不用瞄准就能抓住幕布。摇杆左右拖动进度并带加速（轻推一下是 5 秒，按住能一路加到每秒 15 分钟），上下把幕布推远或拉近。
- 摘下头显自动暂停、戴回来继续；系统重定位会把所有东西重新摆到你面前。

**第一次进来会先上一课。** 头显上的首次指引不是把触屏那套「双指捏合、长按倍速」照搬过来——空间里根本没有可触摸的画面。取而代之的是**空间视频**与**空间画廊**两组课程：手柄贴图跟着按键与摇杆逐帧动，幕布、面板与射线按真实几何摆位，手柄与裸手各演示一遍。系统开了「减弱动态效果」就只画一帧有信息量的静止图；设置里随时可以重看。

</details>

## 📸 更多截图

<p align="center"><img src="../imgs/home_screen.png" alt="Love Iwara" width="860"></p>

| | |
|:---:|:---:|
|<img src="../imgs/gallery.png" alt="Gallery list" width="420">|<img src="../imgs/search_page.png" alt="Search" width="420">|
|<img src="../imgs/sub_page.png" alt="Subscriptions" width="420">|<img src="../imgs/thread_detail.png" alt="Thread detail" width="420">|
|<img src="../imgs/user_detail_page.png" alt="Profile" width="420">|<img src="../imgs/settings_page.png" alt="Theme settings" width="420">|

## ❓ 常见问题

<details>
<summary><b>要钱吗？是官方的吗？</b></summary>

免费使用，源码按 MITNC-1.1 许可公开。这是社区做的非官方客户端，与 Iwara 没有关联，也不托管任何内容。

</details>

<details>
<summary><b>会收集我的数据吗？</b></summary>

不会。应用里没有统计或崩溃上报。联网只为加载 Iwara 的内容，以及你用到的功能：检查更新（GitHub）、标签词库（jsDelivr）、翻译（你选的翻译服务）、Oreno3d 标签等。历史、收藏、下载都只存在你的设备上。

</details>

<details>
<summary><b>怎么更新？</b></summary>

应用默认每 24 小时检查一次新版本（可在设置里关掉），也可以在「关于」里手动检查。有新版时下载新的安装包覆盖安装即可。

[更新日志 →](https://foxsensei001.github.io/LoveIwara/releases.html)

</details>

<details>
<summary><b>为什么系统提示有风险？</b></summary>

安装包没有经过应用商店分发，也没有商业代码签名，所以 Android、Windows、macOS 都会提示一次。安装包都由 GitHub Actions 从公开源码构建，可以到 Release 页核对。

[GitHub Releases →](https://github.com/FoxSensei001/LoveIwara/releases)

</details>

## 许可证

LoveIwara 有权重新授权的代码与文档采用 [MITNC-1.1](../../LICENSE)。此前按 MIT 发布的版本、此前按 MIT 提交的第三方贡献仍保有[原 MIT 授权](../../LICENSE-MIT)。随项目分发的第三方代码和素材各自适用其原许可证。

## 🛠️ 参与开发

> [!NOTE]
> 本项目最初是一个学习项目——我第一次尝试开发跨平台 Flutter 应用。部分代码可能还不够完善，但它一直在积极维护、功能也很丰富。如果你也在学习 Flutter，希望我们能一起进步。欢迎提交 PR 与反馈！

### 🧰 技术栈

| 领域 | 库 |
|---|---|
| 框架 | **Flutter** + Dart |
| 状态管理 | **GetX** (`get`) |
| 路由 | **go_router** |
| 网络 | **Dio**（+ CookieJar / Cloudflare 拦截器） |
| 视频 | **media_kit**（libmpv） |
| 本地存储 | **sqlite3** · **get_storage** · **flutter_secure_storage** |
| 国际化 | **slang** |
| 桌面外壳 | **window_manager**（自定义标题栏、拖拽） |

### 🚀 快速开始

```bash
# 1. 克隆仓库
git clone https://github.com/FoxSensei001/LoveIwara.git
cd LoveIwara

# 2. 检查工具链
flutter doctor

# 3. 安装依赖
flutter pub get

# 4. 运行（自动选择已连接设备）
flutter run --flavor standard   # Android 必须带 flavor，见下方说明
# …或指定平台（桌面端 / iOS 不需要 flavor）：
flutter run -d windows   # macos / linux / ios
```

> [!IMPORTANT]
> **Android 有两个产物维度（product flavor）。** `standard` 是普通手机 / 平板包（`minSdk 24`、全 ABI）；
> `quest` 是 Meta Quest / Horizon OS 包（`minSdk 34`、仅 arm64，内含约 50 MB 的 Meta Spatial SDK）。
> 一旦定义了 flavor，AGP 就不再存在「不带 flavor」的变体，因此 **Android 的每一条 `flutter run` /
> `flutter build` 都必须带 `--flavor`**，裸命令会直接失败。

> [!TIP]
> 修改任意 `lib/i18n/*.i18n.yaml` 后，运行 `dart run slang` 重新生成国际化文本。
> 完整依赖见 [`pubspec.yaml`](../../pubspec.yaml) —— 少数依赖需要额外的准备步骤。

<details>
<summary><b>🛠️ 完整开发环境配置</b></summary>

### 前置要求
- Flutter SDK（建议最新稳定版）· Dart SDK · Git
- 推荐 IDE：Android Studio / VS Code / Cursor + Flutter 插件

### 平台特定要求

**Windows**
- Windows 10+（64 位）、Visual Studio 2022+、Windows 10 SDK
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

**Android** —— Android Studio + Android SDK + 模拟器/实体设备
**iOS** —— Xcode + 模拟器/实体设备 + Apple 开发者账号（发布需要）

### 构建发布版本
```bash
flutter build apk --release --flavor standard         # Android APK（手机 / 平板）
flutter build appbundle --release --flavor standard   # Android AAB
flutter build apk --release --flavor quest --target-platform android-arm64   # Meta Quest APK
flutter build ios --release          # iOS
flutter build windows --release      # Windows
flutter build macos --release        # macOS
flutter build linux --release        # Linux
```

### 常用命令
```bash
dart run slang     # 重新生成国际化文本
flutter analyze    # 代码分析
flutter test       # 运行测试
flutter clean      # 清理构建缓存
flutter devices    # 查看已连接设备
```

### 常见问题
```bash
# 依赖冲突
flutter pub cache repair && flutter clean && flutter pub get
# 模拟器
flutter emulators && flutter emulators --launch <emulator_id>
```

### 截图展示
截图使用示例数据和占位图。[重新生成截图](../imgs/README.md)。

</details>

<details>
<summary><b>🔐 Android 签名配置</b></summary>

构建签名的发布版 APK：

**1. 生成 keystore**（在 `android/app` 目录下执行）：
```bash
keytool -genkeypair -v -keystore keystore.jks -alias <your_key_alias> -keyalg RSA -keysize 2048 -validity 10000
```
请确保 `keystore.jks` 最终位于 `android/app` 目录。

**2. 配置签名信息**（`android/app/build.gradle`）：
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
并在 `android/gradle.properties` 中添加占位符：
```properties
MY_KEYSTORE_PASSWORD=${KEYSTORE_PASSWORD}
MY_KEY_ALIAS=${KEY_ALIAS}
MY_KEY_PASSWORD=${KEY_PASSWORD}
```

**3. GitHub Actions** —— 在仓库 Secrets 中添加：`KEYSTORE_BASE64`（`keystore.jks` 的 base64）、`KEYSTORE_PASSWORD`、`KEY_ALIAS`、`KEY_PASSWORD`。然后在 `.github/workflows/build.yml` 中：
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

**4. 构建** —— `flutter build apk --release --flavor standard`，产物位于 `build/app/outputs/flutter-apk/app-standard-release.apk`；Quest 包用 `flutter build apk --release --flavor quest --target-platform android-arm64`，产物是 `app-arm64-v8a-quest-release.apk`。

</details>

### 🗺️ 近期计划

**Quest 适配已经落地**——详见上面的 [Meta Quest / VR](#-meta-quest--vr)。它以独立安装包发布，由独立的 CI 任务产出，普通安卓包不受任何影响。

头显这边仍然开着的账：

- 空间面板的显存释放路径目前是失效的。
- 空间场景与 Flutter 共用同一条主线程，这件事的帧开销从未量过。
- 应用面板目前是 Activity 承载的，应当迁移到 View 承载的面板——官方明写后者是两者中更轻的那个。
- EAC 与鱼眼投影能识别出来，但只能转交外部播放器，尚未自己渲染。

其他方面：下载仍标着测试版；Linux 能构建，但缺测试设备、始终未经测试。

## 🌍 国际化

界面目前支持 **12 门语言**；除最初那四门（English / 简体中文 / 繁體中文 / 日本語，已人工校对）外，其余均为机器翻译，尚待人工校对。如果你愿意协助改进，请从简体中文模板入手：[`lib/i18n/zh-CN.i18n.yaml`](../../lib/i18n/zh-CN.i18n.yaml)，然后运行 `dart run slang`。完整的分语言状态与维护命令见 **[`docs/i18n/README.md`](../i18n/README.md)**。

<details>
<summary><b>🏷️ Iwara 标签本地化</b></summary>

Iwara 的原始标签是英文式的 key（如 `mother`、`blue_archive`）。App 内置了一份社区维护的词库，把每个标签映射为 **简体中文 / 繁体中文 / 日语 / 英语**，因此在详情页、搜索、标签列表页都会按你当前的语言展示标签。

工作方式：

- **词库**：位于 [`tool/data/iwara_tags/`](../../tool/data/iwara_tags/)，App 实际消费合并压缩后的 [`iwara_tags.min.json`](../../tool/data/iwara_tags/iwara_tags.min.json)。
- **分发**：随包内置一份离线兜底（`assets/data/iwara_tags.min.json`），并通过 jsDelivr CDN 热更新——因此**无需重新发版**也能改进译名。
- **应用内**：标签 chip 显示译名；详情页标签卡片的展开/收起那一行有一个图标按钮，可在 **原始 key ⇄ 译文** 间切换；长按 / 右键标签（或在标签列表页点击标签标题）会弹出弹窗，同时给出译文与原始 key、复制按钮以及反馈入口。

这些是对 2600+ 个 ACG / Vtuber / NSFW 词条的尽力翻译，可能存在错误。

> **发现翻译有误或不通顺？** 欢迎到专门的 issue 反馈：**https://github.com/FoxSensei001/LoveIwara/issues/98**（App 内的标签弹窗也会链接到这里）。

**提交修正**（面向维护者 / 贡献者）：

1. 编辑可读版 [`iwara_tags_localized.json`](../../tool/data/iwara_tags/iwara_tags_localized.json)（每个标签的 `zh-CN` / `zh-TW` / `ja` / `en`）。
2. 重新生成合并产物与打包资源：`dart run tool/data/iwara_tags/build_localized_min.dart`。
3. 同时提交源文件与生成的 `iwara_tags.min.json`（详见 [`tool/data/iwara_tags/README.md`](../../tool/data/iwara_tags/README.md)）。

第三方 **Oreno3d** 的元数据（原作 / 角色 / 标签）采用同样方式本地化——词库位于 [`tool/data/oreno3d_tags/`](../../tool/data/oreno3d_tags/)，打包资源 + jsDelivr CDN，在视频详情页与搜索卡片上按当前语言展示。

> [!NOTE]
> 以上两份标签词库只维护 **zh-CN / zh-TW / ja / en** 四门语言，**没有**随界面语言一起扩展到其余 8 门（ko / th / id / vi / es / ru / fr / de）。这 2600+ 条 ACG / Vtuber / 同人黑话严重依赖亚文化圈子约定俗成的译法而非字面直译，把 AI 翻译铺到没人能校对的语言上，只会留下没人发现的错译。在这四门之外的界面语言里，标签不会被翻译成该语言，而是回退显示词库里的**英文**译名（如 `mother` → `Mother`）。只有当某个标签完全不在词库里时，才会回退到原始 key，这与界面语言无关。详细说明见 [`docs/i18n/README.md`](../i18n/README.md)。

</details>

## 🙏 致谢

本项目在开发过程中受到以下优秀项目的启发，并从中学习了许多实现方式与最佳实践：

<div align="center">

<table>
  <tr>
    <td align="center" width="50%">
      <a href="https://github.com/iwrqk/iwrqk">
        <img src="https://opengraph.githubassets.com/1/iwrqk/iwrqk" alt="iwrqk/iwrqk" style="width: 100%; max-width: 500px;">
      </a>
      <br />
      <b>iwrqk/iwrqk</b> —— 优秀的 Flutter 实现的 Iwara 客户端
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/wgh136/PicaComic">
        <img src="https://opengraph.githubassets.com/1/wgh136/PicaComic" alt="wgh136/PicaComic" style="width: 100%; max-width: 500px;">
      </a>
      <br />
      <b>wgh136/PicaComic</b> —— 结构良好的 Flutter 漫画应用
    </td>
  </tr>
</table>

</div>

### 项目贡献者

感谢所有为本项目做出贡献的开发者！🎉

<div align="center">

<a href="https://github.com/FoxSensei001/LoveIwara/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=FoxSensei001/LoveIwara&max=100" alt="项目贡献者" />
</a>

</div>

## 🤝 贡献

欢迎提交 Pull Request！对于重大更改，请先打开一个 issue 来讨论你想要更改的内容。在报告新问题之前，请先查看已有的 [issues](https://github.com/FoxSensei001/LoveIwara/issues)。有任何疑问？欢迎加入我们的 [Telegram 群组](https://t.me/+ITH4CV6Z_sc2ZWVl)。

## 💬 交流群

加入我们的 Telegram 社区：**[点击此处加入交流群](https://t.me/+ITH4CV6Z_sc2ZWVl)**。

---

<div align="center">

**[官网](https://foxsensei001.github.io/LoveIwara/)** · **[更新日志](https://foxsensei001.github.io/LoveIwara/releases.html)** · **[Releases](https://github.com/FoxSensei001/LoveIwara/releases)** · **[Issues](https://github.com/FoxSensei001/LoveIwara/issues)** · **[Telegram](https://t.me/+ITH4CV6Z_sc2ZWVl)**

用 ❤️ 与 Flutter 打造 · 这是一个粉丝制作的客户端，请支持 Iwara 官方。

</div>
