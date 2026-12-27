// LoveIwara 落地页生成器：node tool/landing/build.mjs → tool/landing/dist/（index.html + 素材），浏览器直接打开即可。
// - 视觉和 Iwara Enhanced 的下载页是同一套（Geist、网格光晕、bento、FAQ），主色取应用默认的种子色 #2563EB
// - 下载按钮全部指向 GitHub Release：构建时用 `gh api` 取一份最新正式版的快照写进页面；
//   页面打开后再向 GitHub API 查一次，有更新就换成新的；查不到就用快照；某个安装包缺了就回退到 Release 页
// - 安装包按文件名归类（RULES），不写死版本号
// - 按访客环境推荐安装包：Quest → quest 包；Android 按 CPU 选 arm64 / armeabi-v7a / x86_64；iOS → ipa；macOS → dmg；Windows → 安装程序；Linux → tar.gz
// - 不被搜索引擎收录：noindex meta + robots.txt，不加分享卡片、不加 sitemap
// - 12 种语言：中文 / English / 日本語写在源码里，其余语言的译文在 i18n/<code>.json（见 i18n.mjs）；另有更新日志页 releases.html（见 releases.mjs）
// - --offline：不联网，用上次构建留下的 dist/release.json
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';
import { execFileSync } from 'node:child_process';
import { LANGS, CODES, EXTRA, L, tr, spans, langCss, langPickJs, i18nReport } from './i18n.mjs';
import { parseUpdateLogs, releasesMain, RELEASES_CSS, RELEASES_JS, GROUPS_CSS } from './releases.mjs';

const here = path.dirname(fileURLToPath(import.meta.url));
const ASSETS = path.join(here, 'assets');
const DIST = path.join(here, 'dist');
const REPO = 'FoxSensei001/LoveIwara';
const REPO_URL = `https://github.com/${REPO}`;
const RELEASES_URL = `${REPO_URL}/releases/latest`;
const TELEGRAM = 'https://t.me/+ITH4CV6Z_sc2ZWVl';
const ENHANCED_URL = 'https://foxsensei001.github.io/iwara-enhanced/';
const ENHANCED_REPO = 'https://github.com/FoxSensei001/iwara-enhanced';

// 安装包归类：按顺序匹配，先到先得（quest 必须排在 arm64 前面）。页面脚本用同一份规则
const RULES = [
  ['quest', '-quest-arm64-v8a\\.apk$'],
  ['arm64', '-arm64-v8a\\.apk$'],
  ['v7a', '-armeabi-v7a\\.apk$'],
  ['x64', '-x86_64\\.apk$'],
  ['universal', '-universal\\.apk$'],
  ['ipa', '\\.ipa$'],
  ['dmg', '\\.dmg$'],
  ['exe', '\\.exe$'],
  ['linux', 'linux.*\\.(tar\\.gz|tar\\.gz\\.zip|zip|AppImage|deb)$'],
];

// ── 取最新正式版（预发布版不会出现在 releases/latest 里） ──
const slim = (r) => ({
  tag: r.tag_name, name: r.name || r.tag_name, date: String(r.published_at || '').slice(0, 10), url: r.html_url,
  assets: (r.assets || []).map((a) => ({ name: a.name, size: a.size, url: a.browser_download_url })),
});
function loadRelease() {
  const cache = path.join(DIST, 'release.json');
  if (process.argv.includes('--offline')) {
    if (!fs.existsSync(cache)) throw new Error('--offline 需要上次构建留下的 dist/release.json');
    return JSON.parse(fs.readFileSync(cache, 'utf8'));
  }
  const raw = execFileSync('gh', ['api', `repos/${REPO}/releases/latest`], { encoding: 'utf8' });
  return slim(JSON.parse(raw));
}
const rel = loadRelease();
// 全部发布过的版本（更新日志页只列这些）；--offline 时用上次构建留下的 dist/releases.json
function loadTags() {
  const cache = path.join(DIST, 'releases.json');
  if (process.argv.includes('--offline')) return fs.existsSync(cache) ? JSON.parse(fs.readFileSync(cache, 'utf8')) : {};
  const raw = execFileSync('gh', ['api', `repos/${REPO}/releases?per_page=100`], { encoding: 'utf8' });
  // 草稿（draft）对有写权限的令牌也会列出来，但还没发布，不能当成已发版
  return Object.fromEntries(JSON.parse(raw).filter((r) => !r.draft).map((r) => [r.tag_name, { pre: !!r.prerelease, url: r.html_url, date: String(r.published_at || '').slice(0, 10) }]));
}
const tags = loadTags();
const files = {};
for (const a of rel.assets) for (const [k, re] of RULES) if (!files[k] && new RegExp(re, 'i').test(a.name)) { files[k] = a; break; }

const esc = (s) => String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[c]);
const mb = (n) => (n ? (n / 1048576).toFixed(1) + ' MB' : '');

const P = {
  arrow: '<path d="M5 12h14M13 6l6 6-6 6"/>',
  down: '<path d="M12 4v11M7 10l5 5 5-5M5 20h14"/>',
  chev: '<path d="m6 9 6 6 6-6"/>',
  check: '<path d="m5 12 5 5 9-10"/>',
  ext: '<path d="M14 4h6v6M20 4l-9 9M18 14v5a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1V7a1 1 0 0 1 1-1h5"/>',
  github: '<path d="M9 19c-4.3 1.4-4.3-2.5-6-3m12 5v-3.5c0-1 .1-1.4-.5-2 2.8-.3 5.5-1.4 5.5-6a4.6 4.6 0 0 0-1.3-3.2 4.2 4.2 0 0 0-.1-3.2s-1.1-.3-3.5 1.3a12.3 12.3 0 0 0-6.2 0C6.5 2.8 5.4 3.1 5.4 3.1a4.2 4.2 0 0 0-.1 3.2A4.6 4.6 0 0 0 4 9.5c0 4.6 2.7 5.7 5.5 6-.6.6-.6 1.2-.5 2V21"/>',
  tg: '<path d="m21 4-3 16-6-5-3 3v-5l9-8-11 7-5-2Z"/>',
  sun: '<circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4"/>',
  moon: '<path d="M20 14.5A8 8 0 0 1 9.5 4 8 8 0 1 0 20 14.5Z"/>',
  monitor: '<rect x="3" y="4" width="18" height="12" rx="2"/><path d="M8 20h8M12 16v4"/>',
  globe: '<circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c2.5 2.7 3.8 5.7 3.8 9s-1.3 6.3-3.8 9c-2.5-2.7-3.8-5.7-3.8-9S9.5 5.7 12 3Z"/>',
  auto: '<path d="M4 12a8 8 0 0 1 14-5.3L20 9M20 4v5h-5M20 12a8 8 0 0 1-14 5.3L4 15M4 20v-5h5"/>',
  info: '<circle cx="12" cy="12" r="9"/><path d="M12 11v5M12 8h.01"/>',
  // 平台
  android: '<path d="M5 16V11a7 7 0 0 1 14 0v5Z"/><path d="M5 16h14v1a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2ZM7.5 5.5 6 3.5M16.5 5.5 18 3.5"/><circle cx="9.5" cy="11" r=".6"/><circle cx="14.5" cy="11" r=".6"/>',
  quest: '<path d="M3 9.5A3.5 3.5 0 0 1 6.5 6h11A3.5 3.5 0 0 1 21 9.5v4a3.5 3.5 0 0 1-3.5 3.5h-2.2a2 2 0 0 1-1.6-.8l-.9-1.2a1 1 0 0 0-1.6 0l-.9 1.2a2 2 0 0 1-1.6.8H6.5A3.5 3.5 0 0 1 3 13.5Z"/>',
  apple: '<path d="M16.5 12.6c0-2.3 1.9-3.4 2-3.5a4.3 4.3 0 0 0-3.4-1.8c-1.4-.1-2.8.9-3.5.9s-1.8-.9-3-.8a4.5 4.5 0 0 0-3.8 2.3c-1.6 2.8-.4 7 1.2 9.2.8 1.1 1.7 2.3 2.9 2.3 1.1 0 1.6-.7 3-.7s1.8.7 3 .7 2-1.1 2.8-2.2a9.7 9.7 0 0 0 1.2-2.6 4 4 0 0 1-2.4-3.8ZM14.3 5.6A4 4 0 0 0 15.2 2.7a4.1 4.1 0 0 0-2.7 1.4 3.8 3.8 0 0 0-1 2.8 3.4 3.4 0 0 0 2.8-1.3Z"/>',
  phone: '<rect x="6" y="2.5" width="12" height="19" rx="2.5"/><path d="M10.5 18.5h3"/>',
  windows: '<path d="M3.5 5.8 10.5 4.8v6.7h-7ZM12.5 4.5l8-1.2v8.2h-8ZM3.5 12.5h7v6.7l-7-1ZM12.5 12.5h8v8.2l-8-1.2Z"/>',
  linux: '<rect x="3" y="4" width="18" height="16" rx="2"/><path d="m7 9 3 3-3 3M12.5 15H17"/>',
  // 功能
  play: '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="m10 9 5 3-5 3Z"/>',
  search: '<circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/>',
  image: '<rect x="3" y="4" width="18" height="16" rx="2"/><circle cx="9" cy="10" r="1.6"/><path d="m21 16-5-5-9 9"/>',
  chat: '<path d="M4 5h16v11H9l-5 4Z"/>',
  folder: '<path d="M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2Z"/>',
  lang: '<path d="M4 5h8M8 3v2M11 5c-1 4-3.6 7-7 8M6 9c1.4 2 3.4 3.4 6 4M13 21l4-9 4 9M14.5 18h5"/>',
  dl: '<path d="M12 3v12M7 10l5 5 5-5"/><path d="M4 17v2a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-2"/>',
  lock: '<rect x="5" y="11" width="14" height="10" rx="2"/><path d="M8 11V8a4 4 0 0 1 8 0v3"/>',
  backup: '<path d="M4 7c0-1.7 3.6-3 8-3s8 1.3 8 3-3.6 3-8 3-8-1.3-8-3ZM4 7v5c0 1.7 3.6 3 8 3s8-1.3 8-3V7M4 12v5c0 1.7 3.6 3 8 3s8-1.3 8-3v-5"/>',
  heart: '<path d="M12 20s-7-4.4-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.6-7 10-7 10Z"/>',
  trans: '<path d="M3 5h12M9 3v2M4 13c3-1 5.5-4 6-8M7 9c1 2 3 3.5 5 4"/><path d="m13 21 4-9 4 9M14.5 18h5"/>',
  site: '<path d="M7 7h10v10H7z"/><path d="M4 12h3M17 12h3M12 4v3M12 17v3"/>',
  spark: '<path d="m12 3 1.8 4.7 4.7 1.8-4.7 1.8L12 16l-1.8-4.7-4.7-1.8 4.7-1.8Z"/>',
};
const ico = (name, size = 16, sw = 1.6, cls = '') => `<svg class="i${cls ? ' ' + cls : ''}" width="${size}" height="${size}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="${sw}" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${P[name]}</svg>`;

// 一个下载链接：href / 大小由构建快照填好，页面脚本按最新数据再刷一遍（data-file）
const fileHref = (k) => (files[k] ? files[k].url : rel.url);
const fileLink = (k, label, cls = 'btn sm', extra = '') =>
  `<a class="${cls}" data-file="${k}" href="${esc(fileHref(k))}" rel="noopener"${extra}>${ico('down', 15)}${label}<span class="size" data-size="${k}">${mb(files[k]?.size)}</span></a>`;

// ── 平台卡片 ──
const PLATS = [
  {
    p: 'android', icon: 'android', name: 'Android',
    req: L('Android 7.0 及以上', 'Android 7.0 or later', 'Android 7.0 以降'),
    body: () => `
      <div class="pf-main">${fileLink('arm64', `<span class="lbl-abi" data-abi-label>arm64-v8a</span>`, 'btn primary', ' id="and-main"')}</div>
      <details class="abis">
        <summary>${L('其他 CPU 架构', 'Other CPU types', 'ほかの CPU')}${ico('chev', 14)}</summary>
        <ul>
          ${[
            ['arm64', 'arm64-v8a', L('近几年的绝大多数手机', 'Almost every recent phone', 'ここ数年のほぼすべてのスマホ')],
            ['v7a', 'armeabi-v7a', L('32 位的老手机、电视盒子', 'Older 32-bit phones and TV boxes', '古い 32 ビット端末・TV ボックス')],
            ['x64', 'x86_64', L('电脑上的安卓模拟器、Chromebook', 'Emulators on PC, some Chromebooks', 'PC のエミュレーター・一部の Chromebook')],
            ['universal', L('通用版', 'Universal', 'ユニバーサル'), L('不确定就选它，体积大一些', 'Not sure? Pick this — it’s just bigger', '迷ったらこれ（サイズ大きめ）')],
          ].map(([k, name, note]) => `<li data-abi="${k}"><a data-file="${k}" href="${esc(fileHref(k))}" rel="noopener"><b>${name}<i class="tag rec-tag">${L('推荐', 'Suggested', 'おすすめ')}</i></b><small>${note}</small><span class="size" data-size="${k}">${mb(files[k]?.size)}</span>${ico('down', 15)}</a></li>`).join('')}
        </ul>
      </details>`,
    tip: L('用浏览器下载后点开安装。第一次会要求允许这个浏览器「安装未知应用」，允许后返回继续即可。',
      'Download it in your browser and open it. The first time, Android asks you to let the browser “install unknown apps” — allow it, then go back.',
      'ブラウザでダウンロードして開きます。初回は「不明なアプリのインストール」の許可を求められるので、許可して戻ります。'),
  },
  {
    p: 'quest', icon: 'quest', name: 'Meta Quest',
    req: L('Horizon OS · 独立的 Quest 版', 'Horizon OS · separate Quest build', 'Horizon OS・Quest 専用版'),
    body: () => `<div class="pf-main">${fileLink('quest', L('Quest 版 APK', 'Quest APK', 'Quest 版 APK'), 'btn primary')}</div>
      <p class="pf-note">${L('整个应用住在空间环境里，视频变成可以摆放的幕布。', 'The whole app lives in a spatial room; videos play on a screen you can place.', 'アプリ全体が空間に入り、動画は好きな位置に置けるスクリーンで再生。')}</p>`,
    tip: L('头显需开启开发者模式，再用 SideQuest 或 <code>adb install</code> 安装。普通安卓包装在头显上只是一块平面窗口，没有空间功能。',
      'Turn on developer mode on the headset, then install with SideQuest or <code>adb install</code>. The regular Android build runs only as a flat window without the spatial features.',
      'ヘッドセットで開発者モードを有効にし、SideQuest か <code>adb install</code> で入れます。通常の Android 版は平面ウィンドウのみで、空間機能はありません。'),
  },
  {
    p: 'ios', icon: 'phone', name: 'iPhone / iPad',
    req: L('iOS / iPadOS 15 及以上', 'iOS / iPadOS 15 or later', 'iOS / iPadOS 15 以降'),
    body: () => `<div class="pf-main">${fileLink('ipa', 'IPA', 'btn primary')}</div>`,
    tip: L('IPA 没有签名，不能直接安装。用 AltStore、SideStore 等侧载工具用你自己的 Apple ID 签名后安装。',
      'The IPA isn’t signed, so it can’t be installed directly. Sideload it with AltStore, SideStore or a similar tool, which signs it with your own Apple ID.',
      'IPA は未署名のため直接はインストールできません。AltStore や SideStore などで自分の Apple ID で署名してサイドロードします。'),
  },
  {
    p: 'macos', icon: 'apple', name: 'macOS',
    req: L('macOS 12 及以上', 'macOS 12 or later', 'macOS 12 以降'),
    body: () => `<div class="pf-main">${fileLink('dmg', 'DMG', 'btn primary')}</div>`,
    tip: L('打开 DMG，把应用拖进「应用程序」。第一次打开如果提示无法验证开发者，到「系统设置 › 隐私与安全性」点「仍要打开」。',
      'Open the DMG and drag the app into Applications. If the first launch says the developer can’t be verified, go to System Settings › Privacy & Security and click “Open Anyway”.',
      'DMG を開いてアプリを「アプリケーション」へドラッグ。初回に開発元を確認できないと表示されたら、「システム設定 › プライバシーとセキュリティ」で「このまま開く」を押します。'),
  },
  {
    p: 'windows', icon: 'windows', name: 'Windows',
    req: L('Windows 10 / 11 · x64', 'Windows 10 / 11 · x64', 'Windows 10 / 11・x64'),
    body: () => `<div class="pf-main">${fileLink('exe', L('安装程序', 'Installer', 'インストーラー'), 'btn primary')}</div>
      <p class="pf-note for-winarm" hidden>${L('检测到 ARM 版 Windows：x64 版可以在 Windows 11 上通过仿真运行。', 'ARM Windows detected: the x64 build runs on Windows 11 through emulation.', 'ARM 版 Windows を検出：x64 版は Windows 11 のエミュレーションで動きます。')}</p>`,
    tip: L('安装程序没有代码签名，SmartScreen 会提示「已保护你的电脑」，点「更多信息 › 仍要运行」。开启了「智能应用控制」的电脑会直接拦下未签名的程序。',
      'The installer isn’t code-signed, so SmartScreen shows “Windows protected your PC” — click “More info › Run anyway”. PCs with Smart App Control turned on block unsigned apps outright.',
      'インストーラーはコード署名されていないため SmartScreen が「PC を保護しました」と表示します。「詳細情報 › 実行」を押してください。スマート アプリ コントロールが有効な PC では未署名アプリはブロックされます。'),
  },
  {
    p: 'linux', icon: 'linux', name: 'Linux',
    req: L('x64 · 未经充分测试', 'x64 · not well tested', 'x64・十分に未検証'),
    body: () => `<div class="pf-main">${fileLink('linux', 'tar.gz', 'btn primary')}</div>`,
    tip: L('先解压 zip 得到 tar.gz，再解压出 <code>bundle</code> 目录，运行其中的 <code>i_iwara</code>。缺少测试设备，遇到问题欢迎到 GitHub 反馈。',
      'Unzip to get the tar.gz, extract the <code>bundle</code> folder from it, and run <code>i_iwara</code> inside. We have no test machine, so please report problems on GitHub.',
      'zip を展開して tar.gz を取り出し、さらに <code>bundle</code> フォルダーを展開して中の <code>i_iwara</code> を実行します。検証環境がないため、問題は GitHub へお知らせください。'),
  },
];

const platCards = PLATS.map((x) => `
      <article class="plat spot" data-p="${x.p}" id="pf-${x.p}">
        <div class="pf-hd">
          <span class="pf-ic">${ico(x.icon, 20)}</span>
          <div><h3>${x.name}<i class="tag you-tag">${L('你的设备', 'Your device', 'お使いの端末')}</i></h3><small>${x.req}</small></div>
        </div>
        ${x.body()}
        <details class="tip"><summary>${ico('info', 15)}${L('怎么安装', 'How to install', 'インストール方法')}${ico('chev', 14, 1.6, 'chev')}</summary><p>${x.tip}</p></details>
      </article>`).join('');

// ── 功能 ──
const FEATS = [
  ['play', 'video_preview.jpg', L('顺滑的播放器', 'A smooth player', 'なめらかなプレーヤー'),
    L('基于 libmpv：清晰度、倍速、进度条预览图、可点击的时间戳、「接着看」。VR180 / 360° 的片子能在平面屏上拖动环视。',
      'Built on libmpv: quality, speed, seek-bar previews, clickable timestamps and “Up next”. VR180 / 360° videos become a window you can drag around on a flat screen.',
      'libmpv ベース。画質・速度・シークバーのプレビュー・クリックできるタイムスタンプ・「続けて見る」。VR180 / 360° も平面画面でドラッグして見回せます。')],
  ['quest', 'vr_video.jpg', L('在 Quest 里看', 'Watch on Meta Quest', 'Meta Quest で見る'),
    L('独立的 Quest 版：整个应用住在空间环境里，视频变成可以调远近、曲率和格式的幕布，手势和手柄都能操作。',
      'A dedicated Quest build: the whole app lives in a spatial room, and videos play on a screen whose distance, curve and format you control — by hand or controller.',
      'Quest 専用版。アプリ全体が空間に入り、動画は距離・曲率・形式を変えられるスクリーンで再生。ハンドでもコントローラーでも。'), 'dark'],
  ['search', 'search_result_page.jpg', L('搜索与筛选', 'Search and filters', '検索とフィルター'),
    L('视频、图库、帖子、用户、论坛分类搜索，丰富的筛选；可以在 iwara.tv 和 iwara.ai 之间切换。',
      'Search videos, galleries, posts, users and the forum with detailed filters, and switch between iwara.tv and iwara.ai.',
      '動画・ギャラリー・投稿・ユーザー・フォーラムを細かく絞り込んで検索。iwara.tv と iwara.ai を切り替えられます。')],
  ['image', 'gallery_detail.jpg', L('图库', 'Galleries', 'ギャラリー'),
    L('顺滑缩放和平移，可选画质。', 'Smooth zoom and pan, with a quality setting.', 'なめらかな拡大・移動、画質も選べます。')],
  ['chat', 'forum_page.jpg', L('社区', 'Community', 'コミュニティ'),
    L('论坛发帖回帖、评论、私信、站内通知都能在应用里完成。', 'Post and reply on the forum, comment, and handle messages and notifications in the app.', 'フォーラムの投稿・返信、コメント、メッセージ、通知までアプリで。')],
  ['folder', 'local_page.jpg', L('本地与下载', 'Local and downloads', 'ローカルとダウンロード'),
    L('下载视频和图库，本地收藏夹、浏览历史都存在你的设备上。', 'Download videos and galleries; local favorites and history stay on your device.', '動画とギャラリーをダウンロード。お気に入りと履歴は端末に保存。')],
];
const featCards = FEATS.map(([ic, img, h, p, tone]) => `
      <article class="feat spot rv${tone ? ' ' + tone : ''}">
        <div class="ft-txt"><span class="gl">${ico(ic, 17)}</span><h3>${h}</h3><p>${p}</p></div>
        <div class="ft-img"><img src="${img}" alt="" loading="lazy" decoding="async" width="1600" height="${img.startsWith('vr_') ? 900 : 983}"></div>
      </article>`).join('');

const MORE = [
  ['lang', L('12 种界面语言', '12 interface languages', '12 の表示言語'), L('包括 Quest 上的空间面板。', 'Including the Quest spatial panels.', 'Quest の空間パネルも含めて。')],
  ['trans', L('一键翻译', 'Translation', 'ワンタップ翻訳'), L('简介、评论、帖子、私信都能翻译。', 'Descriptions, comments, posts and messages.', '説明・コメント・投稿・メッセージを翻訳。')],
  ['heart', L('本地收藏', 'Local favorites', 'ローカルお気に入り'), L('自定义收藏夹，按标签筛选。', 'Custom folders, filter by tag.', 'フォルダー分けとタグで絞り込み。')],
  ['backup', L('备份与恢复', 'Backup & restore', 'バックアップと復元'), L('配置和历史记录导出、导入。', 'Export and import settings and history.', '設定と履歴を書き出し・読み込み。')],
  ['lock', L('应用锁', 'App lock', 'アプリロック'), L('PIN 码或生物识别。', 'PIN or biometrics.', 'PIN または生体認証。')],
  ['site', L('桌面也好用', 'Made for desktop too', 'デスクトップでも快適'), L('响应式布局、快捷键、拖入本地文件直接播放。', 'Responsive layouts, shortcuts, drop a file to play it.', 'レスポンシブ、ショートカット、ファイルをドロップして再生。')],
];

const FAQ = [
  [L('要钱吗？是官方的吗？', 'Is it free? Is it official?', '無料ですか？公式ですか？'),
    L('免费使用，源码按 MITNC-1.1 许可公开。这是社区做的非官方客户端，与 Iwara 没有关联，也不托管任何内容。',
      'Free to use, with source available under MITNC-1.1. It’s an unofficial community client, not affiliated with Iwara, and it hosts no content.',
      '無料で利用でき、ソースコードは MITNC-1.1 で公開されています。コミュニティによる非公式クライアントで、Iwara とは無関係、コンテンツも一切ホストしません。')],
  [L('会收集我的数据吗？', 'Does it collect my data?', 'データを収集しますか？'),
    L('不会。应用里没有统计或崩溃上报。联网只为加载 Iwara 的内容，以及你用到的功能：检查更新（GitHub）、标签词库（jsDelivr）、翻译（你选的翻译服务）、Oreno3d 标签等。历史、收藏、下载都只存在你的设备上。',
      'No. There’s no analytics or crash reporting in the app. It only goes online to load Iwara’s content and for features you use: update checks (GitHub), the tag dictionary (jsDelivr), translation (the service you pick), Oreno3d tags and so on. History, favorites and downloads stay on your device.',
      'いいえ。解析やクラッシュ送信はありません。通信するのは Iwara のコンテンツの読み込みと、使う機能（更新確認＝GitHub、タグ辞書＝jsDelivr、翻訳＝選んだサービス、Oreno3d タグなど）だけです。履歴・お気に入り・ダウンロードは端末にだけ保存されます。')],
  [L('怎么更新？', 'How do I update?', '更新するには？'),
    L('应用默认每 24 小时检查一次新版本（可在设置里关掉），也可以在「关于」里手动检查。有新版时下载新的安装包覆盖安装即可。',
      'By default the app checks for a new version every 24 hours (you can turn this off in settings), or check by hand under About. When there is one, download the new package and install it over the old one.',
      'アプリは既定で 24 時間ごとに新しいバージョンを確認します（設定でオフ可）。「このアプリについて」から手動でも確認できます。新しい版が出たらパッケージをダウンロードして上書きインストールします。')],
  [L('安卓该下哪个包？', 'Which Android package should I get?', 'Android はどれをダウンロードすれば？'),
    L('本页已按你的设备选好。一般是 arm64-v8a；32 位老设备用 armeabi-v7a；模拟器用 x86_64；实在不确定就下通用版，只是体积大一些。Quest 请用 Quest 版。',
      'This page picks one for your device. Usually it’s arm64-v8a; older 32-bit devices need armeabi-v7a; emulators need x86_64. If you’re unsure, the universal build works everywhere — it’s just bigger. On Quest, use the Quest build.',
      'このページがお使いの端末に合わせて選んでいます。通常は arm64-v8a、古い 32 ビット端末は armeabi-v7a、エミュレーターは x86_64。迷ったらユニバーサル版（サイズ大きめ）を。Quest は Quest 版を使ってください。')],
  [L('为什么系统提示有风险？', 'Why does my system warn me?', 'なぜ警告が出るのですか？'),
    L('安装包没有经过应用商店分发，也没有商业代码签名，所以 Android、Windows、macOS 都会提示一次。安装包都由 GitHub Actions 从公开源码构建，可以到 Release 页核对。',
      'The packages aren’t distributed through an app store and aren’t commercially code-signed, so Android, Windows and macOS warn once. They’re built by GitHub Actions from the public source — check them on the Release page.',
      'アプリストア経由ではなく、商用のコード署名もないため、Android・Windows・macOS で一度警告が出ます。パッケージは公開ソースから GitHub Actions でビルドされており、Release ページで確認できます。')],
];

const check = ico('check', 15, 2, 'ck');
const RULES_JS = JSON.stringify(RULES);


// ── 页面外壳：两页共用 <head>、样式、顶栏、页脚和公共脚本 ──
const CSS = `
  @font-face { font-family: "Geist"; src: url(Geist-Variable.woff2) format("woff2"); font-weight: 100 900; font-display: swap; }
  @font-face { font-family: "Geist Mono"; src: url(GeistMono-Variable.woff2) format("woff2"); font-weight: 100 900; font-display: swap; }

  :root {
    --sans: "Geist", ui-sans-serif, system-ui, -apple-system, "Segoe UI", "PingFang SC", "Hiragino Sans", "Hiragino Kaku Gothic ProN", "Noto Sans CJK SC", "Microsoft YaHei", sans-serif;
    --mono: "Geist Mono", ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
    --r: 12px; --ease: cubic-bezier(.2,.8,.2,1); --hdr: 64px;
    --bg: #000; --bg-1: #0a0a0a; --bg-2: #141414; --bg-3: #1c1c1c; --line: #1f1f1f; --line-2: #2e2e2e; --line-3: #454545;
    --fg: #ededed; --fg-2: #a1a1a1; --fg-3: #707070; --inv: #ededed; --inv-fg: #0a0a0a;
    --grid: rgba(255,255,255,.06); --glow: rgba(37,99,235,.30); --spot: rgba(255,255,255,.06);
    --ok: #45d483; --info: #52a8ff; --ac: #5b8def; --ac-soft: rgba(91,141,239,.14); --menu: #0f0f0f;
    --shadow: 0 0 0 1px rgba(255,255,255,.06), 0 24px 80px -24px rgba(0,0,0,.9);
  }
  :root[data-theme="light"] {
    --bg: #fff; --bg-1: #fafafa; --bg-2: #f2f2f2; --bg-3: #ebebeb; --line: #ebebeb; --line-2: #e0e0e0; --line-3: #c9c9c9;
    --fg: #171717; --fg-2: #5e5e5e; --fg-3: #8f8f8f; --inv: #171717; --inv-fg: #fff;
    --grid: rgba(0,0,0,.055); --glow: rgba(37,99,235,.18); --spot: rgba(0,0,0,.035);
    --ok: #1a9e55; --info: #0068d6; --ac: #2563eb; --ac-soft: rgba(37,99,235,.08); --menu: #fff;
    --shadow: 0 0 0 1px rgba(0,0,0,.06), 0 24px 60px -28px rgba(0,0,0,.35);
  }
  @media (prefers-color-scheme: light) {
    :root:not([data-theme="dark"]) {
      --bg: #fff; --bg-1: #fafafa; --bg-2: #f2f2f2; --bg-3: #ebebeb; --line: #ebebeb; --line-2: #e0e0e0; --line-3: #c9c9c9;
      --fg: #171717; --fg-2: #5e5e5e; --fg-3: #8f8f8f; --inv: #171717; --inv-fg: #fff;
      --grid: rgba(0,0,0,.055); --glow: rgba(37,99,235,.18); --spot: rgba(0,0,0,.035);
      --ok: #1a9e55; --info: #0068d6; --ac: #2563eb; --ac-soft: rgba(37,99,235,.08); --menu: #fff;
      --shadow: 0 0 0 1px rgba(0,0,0,.06), 0 24px 60px -28px rgba(0,0,0,.35);
    }
  }

  [data-lang="tw"] { --sans: "Geist", ui-sans-serif, system-ui, -apple-system, "Segoe UI", "PingFang TC", "Microsoft JhengHei", "Noto Sans CJK TC", sans-serif; }
  [data-lang="ja"] { --sans: "Geist", ui-sans-serif, system-ui, -apple-system, "Segoe UI", "Hiragino Sans", "Hiragino Kaku Gothic ProN", "Yu Gothic UI", "Noto Sans CJK JP", "Meiryo", sans-serif; }
  [data-lang="ko"] { --sans: "Geist", ui-sans-serif, system-ui, -apple-system, "Segoe UI", "Apple SD Gothic Neo", "Malgun Gothic", "Noto Sans CJK KR", sans-serif; }
  [data-lang="th"] { --sans: "Geist", ui-sans-serif, system-ui, -apple-system, "Segoe UI", "Thonburi", "Leelawadee UI", "Noto Sans Thai", sans-serif; }

  *, *::before, *::after { box-sizing: border-box; }
  html { -webkit-text-size-adjust: 100%; scroll-behavior: smooth; scroll-padding-top: calc(var(--hdr) + 16px); }
  body { margin: 0; background: var(--bg); color: var(--fg); font: 15px/1.6 var(--sans); -webkit-font-smoothing: antialiased; text-rendering: optimizeLegibility; overflow-x: hidden; }
  a { color: inherit; text-decoration: none; }
  img { display: block; max-width: 100%; height: auto; }
  svg.i { display: block; flex: none; }
  button { font: inherit; color: inherit; }
  code { font: .92em var(--mono); padding: 1px 5px; border-radius: 5px; background: var(--bg-2); border: 1px solid var(--line); }
  ::selection { background: var(--fg); color: var(--bg); }
  ${langCss}
  .wrap { width: 100%; max-width: 1140px; margin: 0 auto; padding: 0 24px; }
  :focus-visible { outline: 2px solid var(--info); outline-offset: 2px; border-radius: 6px; }
  :is([data-lang="zh"], [data-lang="tw"], [data-lang="ja"], [data-lang="ko"]) :is(h1, h2, h3, .lead, .sub, .detect) { word-break: keep-all; overflow-wrap: anywhere; line-break: strict; }

  /* ── header ── */
  header.top { position: sticky; top: 0; z-index: 40; border-bottom: 1px solid transparent; transition: border-color .2s, background .2s; }
  header.top.scrolled { border-bottom-color: var(--line); background: color-mix(in srgb, var(--bg) 78%, transparent); backdrop-filter: saturate(180%) blur(12px); -webkit-backdrop-filter: saturate(180%) blur(12px); }
  .bar { height: var(--hdr); display: flex; align-items: center; gap: 4px; }
  .brand { display: flex; align-items: center; gap: 10px; font-weight: 600; letter-spacing: -.015em; line-height: 1; margin-right: 8px; white-space: nowrap; }
  .brand img { width: 26px; height: 26px; border-radius: 7px; box-shadow: 0 0 0 1px var(--line-2); }
  .ver { display: inline-flex; align-items: center; height: 22px; font: 12px/1 var(--mono); color: var(--fg-2); border: 1px solid var(--line-2); border-radius: 999px; padding: 0 8px; }
  nav.links { display: flex; align-items: center; gap: 2px; margin-left: 12px; }
  nav.links a { display: inline-flex; align-items: center; height: 32px; font-size: 14px; line-height: 1; color: var(--fg-2); padding: 0 10px; border-radius: 8px; transition: color .15s, background .15s; }
  nav.links a:hover { color: var(--fg); background: var(--bg-2); }
  .grow-x { flex: 1; }
  .tool { display: inline-flex; align-items: center; justify-content: center; gap: 6px; height: 34px; min-width: 34px; padding: 0 8px; border-radius: 8px; border: 0; background: none; color: var(--fg-2); cursor: pointer; font-size: 13px; line-height: 1; transition: color .15s, background .15s; }
  .tool:hover, .tool[aria-expanded="true"] { color: var(--fg); background: var(--bg-2); }
  .tool .ic { display: grid; place-items: center; }
  .tool .chev { opacity: .6; margin-left: -2px; }
  .dd { position: relative; display: flex; }
  .menu { position: absolute; right: 0; top: calc(100% + 8px); z-index: 60; min-width: 200px; padding: 6px; border-radius: 12px; border: 1px solid var(--line-2); background: var(--menu);
    box-shadow: 0 16px 40px -12px rgba(0,0,0,.45), 0 4px 12px -4px rgba(0,0,0,.2); transform-origin: top right; animation: pop .14s var(--ease); }
  .menu[hidden] { display: none; }
  @keyframes pop { from { opacity: 0; transform: scale(.96) translateY(-4px); } }
  .menu .mi { width: 100%; display: flex; align-items: center; gap: 10px; height: 36px; padding: 0 10px; border: 0; border-radius: 8px; background: none; color: var(--fg-2); font-size: 14px; line-height: 1; text-align: left; cursor: pointer; }
  .menu .mi:hover, .menu .mi:focus-visible { background: var(--bg-2); color: var(--fg); outline: none; }
  .menu .mi .sp { width: 16px; flex: none; }
  .menu .mi .ck { margin-left: auto; opacity: 0; color: var(--fg); }
  .menu .mi[aria-checked="true"] { color: var(--fg); }
  .menu .mi[aria-checked="true"] .ck { opacity: 1; }
  .menu .sep { height: 1px; margin: 6px 4px; background: var(--line); }
  .menu .hint { font: 11px/1 var(--mono); color: var(--fg-3); margin-left: auto; }
  .menu .hint + .ck { margin-left: 8px; }
  .menu .mi[aria-checked="true"] .hint { display: none; }
  .menu .mi[aria-checked="true"] .hint + .ck { margin-left: auto; }

  /* ── buttons ── */
  .btn { display: inline-flex; align-items: center; justify-content: center; gap: 8px; height: 42px; padding: 0 18px; border-radius: 10px; font-weight: 500; font-size: 14px; line-height: 1; white-space: nowrap;
    border: 1px solid var(--line-2); background: var(--bg); color: var(--fg); cursor: pointer; transition: background .15s, border-color .15s, transform .15s var(--ease); }
  .btn:hover { background: var(--bg-2); border-color: var(--line-3); }
  .btn:active { transform: scale(.98); }
  .btn.primary { background: var(--inv); color: var(--inv-fg); border-color: var(--inv); }
  .btn.primary:hover { background: color-mix(in srgb, var(--inv) 86%, var(--bg)); }
  .btn.lg { height: 48px; padding: 0 22px; font-size: 15px; border-radius: 12px; }
  .btn.sm { height: 36px; padding: 0 14px; font-size: 13px; border-radius: 9px; gap: 6px; }
  .btn-hdr { height: 34px; padding: 0 12px; font-size: 13px; margin-left: 6px; }
  .btn .size { font: 12px/1 var(--mono); opacity: .62; }
  .btn .size:empty { display: none; }

  /* ── hero ── */
  .hero { position: relative; isolation: isolate; padding: 72px 0 0; overflow-x: clip; }
  .hero::before { content: ""; position: absolute; inset: calc(var(--hdr) * -1) 0 0; z-index: -2; pointer-events: none;
    background-image: linear-gradient(var(--grid) 1px, transparent 1px), linear-gradient(90deg, var(--grid) 1px, transparent 1px);
    background-size: 64px 64px; background-position: center -1px;
    -webkit-mask-image: radial-gradient(ellipse 60% 50% at 50% 18%, #000 20%, transparent 72%); mask-image: radial-gradient(ellipse 60% 50% at 50% 18%, #000 20%, transparent 72%); }
  .hero::after { content: ""; position: absolute; z-index: -1; left: 50%; top: 300px; width: min(1100px, 100%); height: 520px; transform: translateX(-50%); pointer-events: none;
    background: radial-gradient(closest-side, var(--glow), transparent); filter: blur(20px); }
  .hero-txt { text-align: center; }
  .badge-link { display: inline-flex; align-items: center; gap: 10px; height: 32px; padding: 0 6px 0 12px; border-radius: 999px; border: 1px solid var(--line-2); background: color-mix(in srgb, var(--bg) 70%, transparent);
    font-size: 13px; line-height: 1; color: var(--fg-2); transition: border-color .15s, color .15s; }
  .badge-link:hover { border-color: var(--line-3); color: var(--fg); }
  .badge-link .pill { font: 12px/1 var(--mono); color: var(--fg); background: var(--bg-2); border-radius: 999px; padding: 5px 8px; display: inline-flex; gap: 4px; align-items: center; }
  h1 { margin: 26px auto 0; max-width: 14em; font-size: clamp(40px, 7vw, 72px); line-height: 1.02; font-weight: 650; letter-spacing: -.05em; text-wrap: balance;
    background: linear-gradient(180deg, var(--fg) 30%, color-mix(in srgb, var(--fg) 62%, var(--bg))); -webkit-background-clip: text; background-clip: text; color: transparent; padding-bottom: .06em; }
  :is([data-lang="zh"], [data-lang="tw"], [data-lang="ja"], [data-lang="ko"]) h1 { letter-spacing: -.03em; line-height: 1.1; }
  .lead { margin: 22px auto 0; max-width: 36em; color: var(--fg-2); font-size: 18px; line-height: 1.6; text-wrap: pretty; }
  .cta { margin-top: 34px; display: flex; gap: 12px; justify-content: center; flex-wrap: wrap; }
  .cta .btn.primary .meta { font: 12px/1 var(--mono); opacity: .6; padding-left: 10px; margin-left: 2px; border-left: 1px solid color-mix(in srgb, var(--inv-fg) 22%, transparent); }
  .cta .btn.primary .meta:empty { display: none; }
  .detect { margin: 16px auto 0; min-height: 22px; font-size: 13px; color: var(--fg-3); display: flex; gap: 8px; justify-content: center; align-items: center; flex-wrap: wrap; }
  .detect a { text-decoration: underline; text-underline-offset: 3px; color: var(--fg-2); }
  .dot { width: 7px; height: 7px; border-radius: 50%; background: var(--fg-3); flex: none; }
  .dot.ok { background: var(--ok); box-shadow: 0 0 0 3px color-mix(in srgb, var(--ok) 22%, transparent); }
  .os-strip { margin: 22px auto 0; display: flex; gap: 6px; justify-content: center; flex-wrap: wrap; color: var(--fg-3); }
  .os-strip a { display: inline-flex; align-items: center; gap: 6px; height: 28px; padding: 0 10px; border-radius: 999px; font-size: 12.5px; line-height: 1; border: 1px solid transparent; transition: color .15s, border-color .15s, background .15s; }
  .os-strip a:hover { color: var(--fg); border-color: var(--line-2); }
  .os-strip a.is-you, .os-strip a.is-pick { color: var(--fg); border-color: var(--line-2); background: var(--bg-1); }

  .shot { position: relative; margin: 56px auto 0; max-width: 1060px; border-radius: 14px; padding: 6px; background: color-mix(in srgb, var(--bg-1) 80%, transparent); box-shadow: var(--shadow); border: 1px solid var(--line); }
  .shot img { border-radius: 9px; width: 100%; }
  .shot .q { position: absolute; right: -28px; bottom: -36px; width: 38%; border-radius: 12px; padding: 5px; background: var(--bg-1); border: 1px solid var(--line-2); box-shadow: var(--shadow); }
  .shot .q img { border-radius: 8px; }

  /* ── sections ── */
  section.block { padding: 120px 0 0; }
  .eyebrow { display: inline-flex; align-items: center; gap: 8px; font: 12px/1 var(--mono); color: var(--fg-3); text-transform: uppercase; letter-spacing: .1em; }
  .eyebrow::before { content: ""; width: 14px; height: 1px; background: var(--fg-3); }
  h2 { margin: 14px 0 0; font-size: clamp(28px, 4vw, 40px); line-height: 1.12; font-weight: 650; letter-spacing: -.04em; text-wrap: balance; }
  :is([data-lang="zh"], [data-lang="tw"], [data-lang="ja"], [data-lang="ko"]) h2 { letter-spacing: -.02em; }
  .sub { margin: 12px 0 0; color: var(--fg-2); font-size: 16px; max-width: 40em; text-wrap: pretty; }
  .sub a { text-decoration: underline; text-underline-offset: 3px; }
  .spot { isolation: isolate; position: relative; }
  .spot::before { content: ""; position: absolute; inset: 0; z-index: -1; opacity: 0; transition: opacity .3s; pointer-events: none; border-radius: inherit;
    background: radial-gradient(420px circle at var(--mx, 50%) var(--my, 0%), var(--spot), transparent 60%); }
  @media (hover: hover) { .spot:hover::before { opacity: 1; } }
  .tag { font: 500 11px/1 var(--mono); font-style: normal; letter-spacing: 0; padding: 4px 7px; border-radius: 999px; white-space: nowrap; }

  /* download */
  .rel-meta { margin-top: 14px; display: flex; gap: 8px 16px; flex-wrap: wrap; font: 12.5px/1.4 var(--mono); color: var(--fg-3); }
  .rel-meta a { color: var(--fg-2); display: inline-flex; gap: 5px; align-items: center; }
  .rel-meta a:hover { color: var(--fg); }
  .plats { margin-top: 36px; display: grid; grid-template-columns: repeat(3, 1fr); gap: 12px; }
  .plat { display: flex; flex-direction: column; gap: 16px; padding: 20px; border-radius: 14px; border: 1px solid var(--line); background: var(--bg-1); transition: border-color .2s, box-shadow .2s; }
  .plat:hover { border-color: var(--line-2); }
  .plat.is-you { order: -1; border-color: color-mix(in srgb, var(--ac) 55%, var(--line-2)); box-shadow: 0 0 0 1px color-mix(in srgb, var(--ac) 40%, transparent), 0 20px 60px -30px var(--glow); background: linear-gradient(180deg, var(--ac-soft), var(--bg-1) 60%); }
  .pf-hd { display: flex; gap: 12px; align-items: center; }
  .pf-ic { width: 40px; height: 40px; flex: none; display: grid; place-items: center; border-radius: 10px; border: 1px solid var(--line-2); background: var(--bg); }
  .plat.is-you .pf-ic { color: var(--ac); }
  /* 链接点名的平台（#pf-xxx，比如从 GitHub Release 的下载表点过来）：聚光移到它身上，检测到的那张只留「你的设备」标签 */
  .plat.is-pick { border-color: color-mix(in srgb, var(--ac) 55%, var(--line-2)); box-shadow: 0 0 0 1px color-mix(in srgb, var(--ac) 40%, transparent), 0 20px 60px -30px var(--glow); background: linear-gradient(180deg, var(--ac-soft), var(--bg-1) 60%); animation: pick .9s var(--ease) 1; }
  .plat.is-pick .pf-ic { color: var(--ac); }
  .plats:has(.is-pick) .plat.is-you:not(.is-pick) { border-color: var(--line); box-shadow: none; background: var(--bg-1); }
  .plats:has(.is-pick) .plat.is-you:not(.is-pick) .pf-ic { color: inherit; }
  @keyframes pick { 0% { box-shadow: 0 0 0 6px color-mix(in srgb, var(--ac) 35%, transparent), 0 20px 60px -30px var(--glow); } }
  .pf-hd h3 { margin: 0; font-size: 16px; font-weight: 600; letter-spacing: -.015em; line-height: 1.3; display: flex; align-items: center; gap: 8px; flex-wrap: wrap; }
  .pf-hd small { display: block; font: 12px/1.4 var(--mono); color: var(--fg-3); margin-top: 2px; }
  .you-tag { display: none; color: var(--ac); background: var(--ac-soft); }
  .plat.is-you .you-tag { display: inline-block; }
  .pf-main { display: flex; }
  .pf-main .btn { width: 100%; justify-content: flex-start; }
  .pf-main .btn .size { margin-left: auto; }
  .plat:not(.is-you):not(.is-pick) .pf-main .btn.primary, .plats:has(.is-pick) .plat.is-you:not(.is-pick) .pf-main .btn.primary { background: var(--bg); color: var(--fg); border-color: var(--line-2); }
  .plat:not(.is-you):not(.is-pick) .pf-main .btn.primary:hover, .plats:has(.is-pick) .plat.is-you:not(.is-pick) .pf-main .btn.primary:hover { background: var(--bg-2); border-color: var(--line-3); }
  .pf-note { margin: -4px 0 0; font-size: 13px; color: var(--fg-2); }
  .pf-note[hidden] { display: none; }
  details > summary { list-style: none; cursor: pointer; }
  details > summary::-webkit-details-marker { display: none; }
  .abis { margin-top: -6px; }
  .abis summary, .tip summary { display: inline-flex; align-items: center; gap: 6px; font-size: 13px; color: var(--fg-2); padding: 2px 0; }
  .abis summary:hover, .tip summary:hover { color: var(--fg); }
  .abis summary svg, .tip summary .chev { transition: transform .2s var(--ease); opacity: .7; }
  .abis[open] summary svg, .tip[open] summary .chev { transform: rotate(180deg); }
  .abis ul { list-style: none; margin: 10px 0 0; padding: 0; border: 1px solid var(--line); border-radius: 10px; overflow: hidden; background: var(--bg); }
  .abis li + li { border-top: 1px solid var(--line); }
  .abis a { display: grid; grid-template-columns: 1fr auto auto; grid-template-rows: auto auto; column-gap: 10px; align-items: center; padding: 9px 12px; transition: background .15s; }
  .abis a:hover { background: var(--bg-2); }
  .abis b { font: 500 13px/1.3 var(--mono); display: flex; gap: 6px; align-items: center; }
  .abis small { grid-column: 1; font-size: 12px; color: var(--fg-3); }
  .abis .size { grid-row: 1 / span 2; grid-column: 2; font: 12px var(--mono); color: var(--fg-3); }
  .abis svg { grid-row: 1 / span 2; grid-column: 3; color: var(--fg-3); }
  .rec-tag { display: none; color: var(--ac); background: var(--ac-soft); }
  .abis li.is-rec .rec-tag { display: inline-block; }
  .tip { margin-top: auto; border-top: 1px dashed var(--line-2); padding-top: 12px; }
  .tip summary { width: 100%; }
  .tip summary .chev { margin-left: auto; }
  .tip p { margin: 8px 0 0; font-size: 13px; color: var(--fg-2); line-height: 1.65; }
  .plat.is-you .tip:not([open]) summary, .plat.is-pick .tip:not([open]) summary { color: var(--fg); }

  /* features */
  .feats { margin-top: 40px; display: grid; grid-template-columns: repeat(2, 1fr); gap: 12px; }
  .feat { display: flex; flex-direction: column; border-radius: 16px; border: 1px solid var(--line); background: var(--bg-1); overflow: hidden; }
  .ft-txt { padding: 24px 26px 18px; }
  .gl { width: 34px; height: 34px; display: grid; place-items: center; border-radius: 9px; border: 1px solid var(--line-2); background: var(--bg); color: var(--fg); }
  .feat h3, .cell h3 { margin: 16px 0 0; font-size: 17px; font-weight: 600; letter-spacing: -.015em; }
  .feat p, .cell p { margin: 6px 0 0; font-size: 14px; color: var(--fg-2); text-wrap: pretty; }
  .ft-img { margin: auto 0 0 26px; border-top-left-radius: 10px; overflow: hidden; border: 1px solid var(--line-2); border-right: 0; border-bottom: 0; max-height: 300px; }
  .ft-img img { width: 100%; object-fit: cover; object-position: left top; }
  .feat.dark .ft-img { margin-left: 0; border-radius: 0; border: 0; border-top: 1px solid var(--line); max-height: 330px; }
  .feat.dark .ft-img img { object-position: 70% 60%; }
  .bento { margin-top: 12px; display: grid; grid-template-columns: repeat(3, 1fr); border: 1px solid var(--line); border-radius: var(--r); overflow: hidden; background: var(--line); gap: 1px; }
  .cell { position: relative; background: var(--bg); padding: 24px 26px; }
  .cell h3 { font-size: 15.5px; }

  /* enhanced */
  .enh { margin-top: 0; display: grid; grid-template-columns: auto 1fr auto; gap: 18px 22px; align-items: center; padding: 26px 28px; border-radius: 16px; border: 1px solid var(--line); background: var(--bg-1); }
  .enh .gl { width: 44px; height: 44px; border-radius: 11px; }
  .enh h3 { margin: 0; font-size: 18px; font-weight: 600; letter-spacing: -.02em; }
  .enh p { margin: 6px 0 0; color: var(--fg-2); font-size: 14px; max-width: 52em; text-wrap: pretty; }
  .enh .acts { display: flex; gap: 8px; }

  /* faq */
  .faq-grid { display: grid; grid-template-columns: .8fr 1.2fr; gap: 48px; align-items: start; }
  @media (min-width: 1024px) { .faq-grid > div:first-child { position: sticky; top: calc(var(--hdr) + 40px); } }
  .faq { border-top: 1px solid var(--line); }
  .faq details { border-bottom: 1px solid var(--line); }
  .faq summary { display: flex; align-items: center; justify-content: space-between; gap: 16px; padding: 20px 4px; font-size: 16px; font-weight: 500; letter-spacing: -.01em; }
  .faq summary svg { color: var(--fg-3); transition: transform .25s var(--ease); }
  .faq details[open] summary svg { transform: rotate(180deg); }
  .faq .a { padding: 0 4px 22px; color: var(--fg-2); max-width: 46em; }

  footer { margin-top: 120px; border-top: 1px solid var(--line); padding: 32px 0 calc(40px + env(safe-area-inset-bottom)); color: var(--fg-3); font-size: 13px; }
  footer .wrap { display: flex; gap: 12px 24px; justify-content: space-between; align-items: center; flex-wrap: wrap; }
  footer .row { display: flex; gap: 10px; align-items: center; flex-wrap: wrap; }
  footer img { width: 20px; height: 20px; border-radius: 5px; }
  footer a { display: inline-flex; gap: 6px; align-items: center; }
  footer a:hover { color: var(--fg); }

  .dock { display: none; }
  .js .rv { opacity: 0; transform: translateY(14px); transition: opacity .7s var(--ease), transform .7s var(--ease); }
  .js .rv.in { opacity: 1; transform: none; }

  @media (max-width: 1023px) {
    nav.links { display: none; }
    .plats { grid-template-columns: repeat(2, 1fr); }
    .bento { grid-template-columns: repeat(2, 1fr); }
    .faq-grid { grid-template-columns: 1fr; gap: 0; }
    .shot .q { right: -8px; }
  }
  @media (max-width: 640px) {
    :root { --hdr: 56px; }
    .wrap { padding: 0 16px; }
    .ver, .tool .lbl, .btn-hdr, .tool .chev { display: none; }
    .brand { margin-right: 0; }
    .hero { padding-top: 44px; }
    h1 { font-size: clamp(34px, 10.5vw, 46px); }
    .lead { font-size: 16px; margin-top: 18px; }
    .cta { margin-top: 28px; flex-direction: column; align-items: stretch; }
    .cta .btn { height: 52px; }
    .shot { margin-top: 40px; padding: 4px; border-radius: 12px; }
    .shot .q { width: 52%; right: -6px; bottom: -28px; }
    section.block { padding-top: 88px; }
    .plats, .feats, .bento { grid-template-columns: 1fr; }
    .plat { padding: 16px; }
    .pf-main .btn { height: 46px; }
    .ft-txt { padding: 20px 20px 16px; }
    .ft-img { margin-left: 20px; }
    .cell { padding: 18px 18px 20px; display: grid; grid-template-columns: auto 1fr; column-gap: 14px; }
    .cell .gl { grid-row: span 2; }
    .cell h3 { margin: 4px 0 0; }
    .enh { grid-template-columns: 1fr; padding: 20px; }
    .enh .acts { flex-direction: column; }
    .enh .acts .btn { height: 44px; }
    .faq summary { padding: 18px 2px; font-size: 15px; min-height: 56px; }
    .menu { position: fixed; left: auto; right: 12px; top: calc(var(--hdr) + 6px); }
    footer { margin-top: 88px; padding-bottom: calc(96px + env(safe-area-inset-bottom)); }
    footer .wrap { flex-direction: column; align-items: flex-start; }
    .dock { display: flex; position: fixed; z-index: 50; left: 12px; right: 12px; bottom: calc(12px + env(safe-area-inset-bottom)); padding: 8px; border-radius: 16px;
      border: 1px solid var(--line-2); background: color-mix(in srgb, var(--bg-1) 85%, transparent); backdrop-filter: saturate(180%) blur(16px); -webkit-backdrop-filter: saturate(180%) blur(16px);
      box-shadow: 0 10px 40px -10px rgba(0,0,0,.5); transform: translateY(140%); transition: transform .35s var(--ease); }
    .dock.show { transform: none; }
    .dock .btn { flex: 1; height: 46px; }
  }
  @media (prefers-reduced-motion: reduce) {
    html { scroll-behavior: auto; }
    *, *::before, *::after { transition: none !important; animation: none !important; }
    .js .rv { opacity: 1; transform: none; }
  }
  .menu .mi-scroll { max-height: min(60vh, 440px); overflow: auto; }`;

const RT = {
  cta: tr('下载 {name} 版', 'Download for {name}', '{name} 版をダウンロード'),
  detect: tr('检测到 {name}。不是这台设备？', '{name} detected. Not this device?', '{name} を検出しました。別の端末？'),
  pick: tr('选别的平台', 'Pick another platform', 'ほかを選ぶ'),
};

const shell = ({ page, title, pageTitle, extraCss = '', main, tail = '', js = '' }) => {
  const home = page === 'index' ? '' : 'index.html';
  return `<!doctype html>
<html lang="zh-CN" data-lang="zh">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="robots" content="noindex, nofollow, noarchive, nosnippet, noimageindex">
<meta name="googlebot" content="noindex, nofollow">
<meta name="referrer" content="no-referrer">
<meta name="color-scheme" content="dark light">
<meta name="theme-color" content="#000000" media="(prefers-color-scheme: dark)">
<meta name="theme-color" content="#ffffff" media="(prefers-color-scheme: light)">
<title>Love Iwara${title ? ' — ' + title : ''}</title>
<link rel="icon" type="image/png" href="favicon.png">
<link rel="apple-touch-icon" href="icon.png">
<link rel="preload" href="Geist-Variable.woff2" as="font" type="font/woff2" crossorigin>
<script>
  (function () {
    ${langPickJs}
    var d = document.documentElement, t = null, l = null;
    try { t = localStorage.getItem('li-theme'); l = localStorage.getItem('li-lang'); } catch (e) {}
    if (t === 'light' || t === 'dark') d.dataset.theme = t;
    if (LC.indexOf(l) < 0) l = liPickLang();
    d.dataset.lang = l; d.lang = liLangTag(l); d.classList.add('js');
  })();
</script>
<style>
${CSS}
${extraCss}
</style>
</head>
<body>
<header class="top" id="hdr">
  <div class="wrap bar">
    <a class="brand" href="${home}#top" aria-label="Love Iwara"><img src="icon.png" alt="" width="26" height="26">Love Iwara</a>
    <span class="ver" data-ver>v${esc(rel.tag)}</span>
    <nav class="links" aria-label="Sections">
      <a href="${home}#download">${L('下载', 'Download', 'ダウンロード')}</a>
      <a href="${home}#features">${L('功能', 'Features', '機能')}</a>
      <a href="releases.html"${page === 'releases' ? ' aria-current="page"' : ''}>${L('更新日志', 'Release notes', '更新履歴')}</a>
      <a href="${home}#faq">${L('常见问题', 'FAQ', 'よくある質問')}</a>
    </nav>
    <span class="grow-x"></span>
    <div class="dd" id="dd-lang">
      <button class="tool" type="button" aria-haspopup="menu" aria-expanded="false" aria-label="Language">${ico('globe', 17)}<span class="lbl" id="lang-lbl">简体中文</span>${ico('chev', 13, 1.8, 'chev')}</button>
      <div class="menu" role="menu" hidden>
        <button class="mi" type="button" role="menuitemradio" data-val="auto" aria-checked="false">${ico('auto', 16)}${L('自动', 'Automatic', '自動')}<span class="hint">${L('跟随浏览器', 'browser', 'ブラウザ')}</span>${check}</button>
        <div class="sep" role="separator"></div>
        <div class="mi-scroll">${LANGS.map((x) => `<button class="mi" type="button" role="menuitemradio" data-val="${x.c}" aria-checked="false" lang="${x.tag}"><span class="sp"></span>${x.name}${check}</button>`).join('')}</div>
      </div>
    </div>
    <div class="dd" id="dd-theme">
      <button class="tool" type="button" aria-haspopup="menu" aria-expanded="false" aria-label="Theme"><span class="ic" id="theme-ic">${ico('monitor', 17)}</span>${ico('chev', 13, 1.8, 'chev')}</button>
      <div class="menu" role="menu" hidden>
        <button class="mi" type="button" role="menuitemradio" data-val="system" aria-checked="false">${ico('monitor', 16)}${L('跟随系统', 'System', 'システム')}${check}</button>
        <button class="mi" type="button" role="menuitemradio" data-val="light" aria-checked="false">${ico('sun', 16)}${L('浅色', 'Light', 'ライト')}${check}</button>
        <button class="mi" type="button" role="menuitemradio" data-val="dark" aria-checked="false">${ico('moon', 16)}${L('深色', 'Dark', 'ダーク')}${check}</button>
      </div>
    </div>
    <a class="tool" href="${REPO_URL}" rel="noopener" aria-label="GitHub">${ico('github', 17)}</a>
    <a class="btn primary btn-hdr" href="${home}#download">${L('下载', 'Download', 'ダウンロード')}</a>
  </div>
</header>

${main}

<footer>
  <div class="wrap">
    <div class="row"><img src="icon.png" alt="" width="20" height="20"><span>Love Iwara <span data-ver>v${esc(rel.tag)}</span> · MIT</span></div>
    <div class="row">
      <span>${L('非官方项目，与 Iwara 无关联', 'Unofficial, not affiliated with Iwara', '非公式・Iwara とは無関係')}</span>
      <span aria-hidden="true">·</span>
      <span>${L('本页无 Cookie、无统计', 'No cookies, no analytics', 'Cookie・解析なし')}</span>
      <span aria-hidden="true">·</span>
      <a href="${REPO_URL}" rel="noopener">${ico('github', 14)}GitHub</a>
      <a href="${TELEGRAM}" rel="noopener">${ico('tg', 14)}Telegram</a>
    </div>
  </div>
</footer>
${tail}
<script>
(() => {
  const PAGE_TITLE = ${JSON.stringify(pageTitle)};
  const d = document.documentElement, $ = (s, r) => (r || document).querySelector(s), $$ = (s, r) => [...(r || document).querySelectorAll(s)];
  const store = (k, v) => { try { v == null ? localStorage.removeItem(k) : localStorage.setItem(k, v); } catch (e) {} };
  const read = (k) => { try { return localStorage.getItem(k); } catch (e) { return null; } };
  const reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;
  // 运行时拼出来的多语言文字：{name} 之类的占位符先填好，内容相同的语言合并成一个 span
  const LC = ${JSON.stringify(CODES)};
  const span = (o, v) => {
    const g = new Map();
    for (const c of LC) { let t = o[c] || o.en; for (const k in v || {}) t = t.split('{' + k + '}').join(v[k]); if (!g.has(t)) g.set(t, []); g.get(t).push(c); }
    return [...g].map(([t, cs]) => '<span data-l="' + cs.join(' ') + '">' + t + '</span>').join('');
  };

  // ── 下拉菜单 ──
  const menus = [];
  const dropdown = (root, onPick) => {
    const btn = $('button.tool', root), menu = $('.menu', root), items = $$('.mi', menu);
    const close = (focus) => { if (menu.hidden) return; menu.hidden = true; btn.setAttribute('aria-expanded', 'false'); if (focus) btn.focus(); };
    const open = () => { menus.forEach((c) => c !== close && c()); menu.hidden = false; btn.setAttribute('aria-expanded', 'true'); (items.find((i) => i.getAttribute('aria-checked') === 'true') || items[0]).focus(); };
    menus.push(close);
    btn.addEventListener('click', (e) => { e.stopPropagation(); menu.hidden ? open() : close(); });
    btn.addEventListener('keydown', (e) => { if (e.key === 'ArrowDown' && menu.hidden) { e.preventDefault(); open(); } });
    menu.addEventListener('click', (e) => e.stopPropagation());
    items.forEach((it, i) => {
      it.addEventListener('click', () => { onPick(it.dataset.val); close(true); });
      it.addEventListener('keydown', (e) => {
        const k = { ArrowDown: 1, ArrowUp: -1 }[e.key];
        if (k) { e.preventDefault(); items[(i + k + items.length) % items.length].focus(); }
        else if (e.key === 'Home') { e.preventDefault(); items[0].focus(); }
        else if (e.key === 'End') { e.preventDefault(); items[items.length - 1].focus(); }
        else if (e.key === 'Tab') close();
      });
    });
    return items;
  };
  document.addEventListener('click', () => menus.forEach((c) => c()));
  document.addEventListener('keydown', (e) => { if (e.key === 'Escape') menus.forEach((c) => c(true)); });

  // ── 语言 ──
  const NAMES = ${JSON.stringify(Object.fromEntries(LANGS.map((x) => [x.c, x.name])))};
  let applyLang = () => {};
  const langItems = dropdown($('#dd-lang'), (val) => { store('li-lang', val === 'auto' ? null : val); applyLang(); });
  applyLang = () => {
    const saved = read('li-lang'), manual = !!NAMES[saved], l = manual ? saved : liPickLang();
    d.dataset.lang = l; d.lang = liLangTag(l); document.title = 'Love Iwara — ' + (PAGE_TITLE[l] || PAGE_TITLE.en);
    $('#lang-lbl').textContent = NAMES[l];
    langItems.forEach((it) => it.setAttribute('aria-checked', String(manual ? it.dataset.val === saved : it.dataset.val === 'auto')));
  };
  applyLang();
  addEventListener('languagechange', applyLang);

  // ── 主题 ──
  const ICONS = { system: ${JSON.stringify(ico('monitor', 17))}, light: ${JSON.stringify(ico('sun', 17))}, dark: ${JSON.stringify(ico('moon', 17))} };
  let applyTheme = () => {};
  const themeItems = dropdown($('#dd-theme'), (val) => { store('li-theme', val === 'system' ? null : val); applyTheme(); });
  applyTheme = () => {
    const t = read('li-theme'), cur = t === 'light' || t === 'dark' ? t : 'system';
    if (cur === 'system') delete d.dataset.theme; else d.dataset.theme = cur;
    $('#theme-ic').innerHTML = ICONS[cur];
    themeItems.forEach((it) => it.setAttribute('aria-checked', String(it.dataset.val === cur)));
  };
  applyTheme();

  const hdr = $('#hdr');
  const onScroll = () => hdr.classList.toggle('scrolled', scrollY > 8);
  addEventListener('scroll', onScroll, { passive: true }); onScroll();

${js}

  const rio = new IntersectionObserver((es) => es.forEach((e) => { if (e.isIntersecting) { e.target.classList.add('in'); rio.unobserve(e.target); } }), { rootMargin: '0px 0px -8% 0px' });
  $$('.rv').forEach((el) => rio.observe(el));
  if (matchMedia('(hover: hover) and (pointer: fine)').matches) {
    $$('.spot').forEach((el) => el.addEventListener('pointermove', (e) => {
      const r = el.getBoundingClientRect();
      el.style.setProperty('--mx', (e.clientX - r.left) + 'px'); el.style.setProperty('--my', (e.clientY - r.top) + 'px');
    }));
  }
  if (reduce) $$('.rv').forEach((el) => el.classList.add('in'));
})();
</script>
</body>
</html>
`;
};

const indexMain = `<main id="top">
  <section class="hero">
    <div class="wrap">
      <div class="hero-txt">
        <a class="badge-link rv" href="${esc(rel.url)}" rel="noopener" data-rel-url><span>${L('最新版本', 'Latest release', '最新バージョン')}</span><span class="pill"><span data-ver>v${esc(rel.tag)}</span>${ico('arrow', 12, 2)}</span></a>
        <h1 class="rv">${L('Iwara 第三方客户端<br>全平台都能用', 'The third-party Iwara client, everywhere', 'どの端末でも使える<br>Iwara クライアント')}</h1>
        <p class="lead rv">${L(
          '用 Flutter 写成，同一套代码跑在 Android、Meta Quest、iPhone、Mac、Windows 和 Linux 上。播放更顺、筛选更细，能下载、能本地收藏，在 Quest 里还能把视频放上一块幕布。',
          'Built with Flutter, one codebase runs on Android, Meta Quest, iPhone, Mac, Windows and Linux. A smoother player, finer filters, downloads and local favorites — and on Quest, a screen you can place in your room.',
          'Flutter 製。ひとつのコードで Android・Meta Quest・iPhone・Mac・Windows・Linux に対応。なめらかな再生、細かな絞り込み、ダウンロードとローカルお気に入り。Quest では動画を好きな場所のスクリーンで。')}</p>
        <div class="cta rv">
          <a class="btn primary lg" href="#download" id="hero-cta">${ico('down', 17)}<span id="cta-label">${L('下载', 'Download', 'ダウンロード')}</span><span class="meta" id="cta-meta"></span></a>
          <a class="btn lg" href="#download" id="cta-all">${L('全部平台', 'All platforms', 'すべてのプラットフォーム')}</a>
        </div>
        <p class="detect rv" id="detect" aria-live="polite"></p>
        <nav class="os-strip rv" aria-label="Platforms">${PLATS.map((x) => `<a href="#pf-${x.p}" data-os="${x.p}">${ico(x.icon, 14)}${x.name}</a>`).join('')}</nav>
      </div>
      <figure class="shot rv" style="margin-bottom:0">
        <img src="home_screen.jpg" alt="" width="1600" height="983" fetchpriority="high">
        <div class="q"><img src="gallery_quest.jpg" alt="" width="1280" height="720" loading="lazy"></div>
      </figure>
    </div>
  </section>

  <section class="block" id="download">
    <div class="wrap">
      <div class="eyebrow rv">Download</div>
      <h2 class="rv">${L('下载安装', 'Download', 'ダウンロード')}</h2>
      <p class="sub rv">${L('安装包都来自 GitHub Release，下面的按钮始终指向最新的正式版。已按你的设备排好，排在最前面的就是推荐的那个。',
        'Every package comes from GitHub Releases, and these buttons always point at the latest stable version. The one for your device is listed first.',
        'パッケージはすべて GitHub Release から。ボタンは常に最新の正式版を指します。お使いの端末向けを先頭に並べています。')}</p>
      <div class="rel-meta rv">
        <span><span data-ver>v${esc(rel.tag)}</span> · <span data-date>${esc(rel.date)}</span></span>
        <a href="releases.html#v${esc(rel.tag)}">${L('更新日志', 'Release notes', '更新履歴')}${ico('arrow', 13)}</a>
        <a href="${REPO_URL}/releases" rel="noopener">${L('历史版本', 'Older versions', '過去のバージョン')}${ico('ext', 13)}</a>
      </div>
      <div class="plats">${platCards}
      </div>
    </div>
  </section>

  <section class="block" id="features">
    <div class="wrap">
      <div class="eyebrow rv">Features</div>
      <h2 class="rv">${L('能做的事', 'What it does', 'できること')}</h2>
      <p class="sub rv">${L('浏览、观看、讨论、收藏，Iwara 上常用的事情都能在应用里做完。', 'Browse, watch, discuss and collect — everything you do on Iwara, in an app.', '閲覧・視聴・交流・お気に入り。Iwara でいつもすることをアプリで。')}</p>
      <div class="feats">${featCards}
      </div>
      <div class="bento rv">${MORE.map(([ic, h, p]) => `<div class="cell spot"><span class="gl">${ico(ic, 17)}</span><h3>${h}</h3><p>${p}</p></div>`).join('')}</div>
    </div>
  </section>

  <section class="block" id="enhanced">
    <div class="wrap">
      <div class="enh spot rv">
        <span class="gl">${ico('spark', 20)}</span>
        <div>
          <h3>${L('还是习惯用网页？试试 Iwara Enhanced', 'Prefer the website? Try Iwara Enhanced', 'ウェブ派なら Iwara Enhanced を')}</h3>
          <p>${L('我们的浏览器插件。给创作者做了内容管理系统（分步发布、草稿、模板、多语言标签、作品管理墙），还有搜索、筛选、翻译、卡片预览等一批网页优化，原来的用法一点不变。',
            'Our browser add-on. It gives creators a content studio (step-by-step publishing, drafts, templates, multilingual tags, a works wall), plus search, filters, translation, card previews and more — without changing how the site works.',
            '私たちのブラウザー拡張。クリエイター向けの管理機能（段階的な投稿、下書き、テンプレート、多言語タグ、作品一覧）に加え、検索・フィルター・翻訳・カードプレビューなど。サイトの使い方はそのまま。')}</p>
        </div>
        <div class="acts">
          <a class="btn" href="${ENHANCED_URL}" rel="noopener">${L('下载与安装', 'Get it', '入手する')}${ico('arrow', 15)}</a>
          <a class="btn" href="${ENHANCED_REPO}" rel="noopener" aria-label="Iwara Enhanced on GitHub">${ico('github', 16)}</a>
        </div>
      </div>
    </div>
  </section>

  <section class="block" id="faq">
    <div class="wrap faq-grid">
      <div>
        <div class="eyebrow rv">FAQ</div>
        <h2 class="rv">${L('常见问题', 'Questions', 'よくある質問')}</h2>
        <p class="sub rv">${L(`没找到答案？到 <a href="${REPO_URL}/issues" rel="noopener">GitHub</a> 提问，或加入 <a href="${TELEGRAM}" rel="noopener">Telegram 群</a>。`,
          `Not answered here? Ask on <a href="${REPO_URL}/issues" rel="noopener">GitHub</a> or join the <a href="${TELEGRAM}" rel="noopener">Telegram group</a>.`,
          `見つからなければ <a href="${REPO_URL}/issues" rel="noopener">GitHub</a> か <a href="${TELEGRAM}" rel="noopener">Telegram グループ</a>へ。`)}</p>
      </div>
      <div class="faq rv">
        ${FAQ.map(([q, a], i) => `<details${i === 0 ? ' open' : ''}><summary>${q}${ico('chev', 18)}</summary><div class="a">${a}</div></details>`).join('')}
      </div>
    </div>
  </section>
</main>`;

const indexHtml = shell({
  page: 'index',
  title: '',
  pageTitle: tr('Iwara 第三方客户端', 'The third-party Iwara client', 'Iwara クライアント'),
  main: indexMain,
  tail: `<div class="dock" id="dock" aria-hidden="true">
  <a class="btn primary" id="dock-main" href="#download" tabindex="-1">${ico('down', 16)}<span id="dock-label">${L('下载', 'Download', 'ダウンロード')}</span></a>
</div>

<script type="application/json" id="rel-data">${JSON.stringify(rel).replace(/</g, '\\u003c')}</script>`,
  js: `  const RT = ${JSON.stringify(RT)};
  // ── 访客环境 → 推荐哪个安装包 ──
  const ua = navigator.userAgent, uad = navigator.userAgentData;
  const iPadOS = /Macintosh/.test(ua) && navigator.maxTouchPoints > 1;
  const quest = /OculusBrowser|Quest/i.test(ua);
  const plat = quest ? 'quest' : /Android/i.test(ua) ? 'android' : (/iPhone|iPad|iPod/.test(ua) || iPadOS) ? 'ios'
    : /Windows/i.test(ua) ? 'windows' : /Macintosh|Mac OS X/.test(ua) ? 'macos' : /Linux|X11|CrOS/i.test(ua) ? 'linux' : '';
  // Android：armv7l / armv8l 是 32 位用户态（armv8l = 64 位 CPU 跑 32 位系统），x86 是模拟器
  let abi = /x86_64|i686|x86|amd64/i.test(ua) ? 'x64' : /armv7l|armv8l|armeabi/i.test(ua) ? 'v7a' : 'arm64';
  const PNAME = { android: 'Android', quest: 'Meta Quest', ios: iPadOS || /iPad/.test(ua) ? 'iPad' : 'iPhone', macos: 'macOS', windows: 'Windows', linux: 'Linux' };
  const FILE_FOR = { quest: 'quest', ios: 'ipa', macos: 'dmg', windows: 'exe', linux: 'linux' };
  const fileKey = () => (plat === 'android' ? abi : FILE_FOR[plat]);
  const ABI_NAME = { arm64: 'arm64-v8a', v7a: 'armeabi-v7a', x64: 'x86_64', universal: 'Universal' };
  d.dataset.plat = plat || 'other';

  // ── 发布数据：先用构建时的快照，再向 GitHub 取最新的 ──
  const RULES = ${RULES_JS}.map(([k, re]) => [k, new RegExp(re, 'i')]);
  const classify = (assets) => { const out = {}; for (const a of assets || []) for (const [k, re] of RULES) if (!out[k] && re.test(a.name)) { out[k] = a; break; } return out; };
  const mb = (n) => (n ? (n / 1048576).toFixed(1) + ' MB' : '');
  let rel = JSON.parse($('#rel-data').textContent), files = classify(rel.assets);

  const paint = () => {
    $$('[data-ver]').forEach((el) => { el.textContent = 'v' + rel.tag; });
    $$('[data-date]').forEach((el) => { el.textContent = rel.date; });
    $$('[data-rel-url]').forEach((el) => { el.href = rel.url; });
    $$('[data-file]').forEach((a) => { const f = files[a.dataset.file]; a.href = f ? f.url : rel.url; });
    $$('[data-size]').forEach((s) => { const el = s, f = files[el.dataset.size]; el.textContent = f ? mb(f.size) : ''; });
    // Android 主按钮跟着推荐的架构走
    const am = $('#and-main');
    if (am) {
      const k = plat === 'android' ? abi : 'arm64', f = files[k];
      am.dataset.file = k; am.href = f ? f.url : rel.url;
      $('[data-abi-label]', am).textContent = ABI_NAME[k];
      $('.size', am).dataset.size = k; $('.size', am).textContent = f ? mb(f.size) : '';
      $$('.abis li').forEach((li) => li.classList.toggle('is-rec', li.dataset.abi === k));
    }
    // 首屏主按钮
    const cta = $('#hero-cta'), dock = $('#dock-main'), k = fileKey(), f = k && files[k];
    if (plat) {
      const name = PNAME[plat];
      const label = span(RT.cta, { name });
      $('#cta-label').innerHTML = label; $('#dock-label').innerHTML = label;
      $('#cta-meta').textContent = 'v' + rel.tag + (f ? ' · ' + mb(f.size) : '');
      cta.href = dock.href = f ? f.url : rel.url;
      if (!f) cta.rel = dock.rel = 'noopener';
    }
  };

  if (plat) {
    $('#pf-' + plat).classList.add('is-you');
    const osA = $('.os-strip a[data-os="' + plat + '"]'); if (osA) osA.classList.add('is-you');
    const extra = plat === 'android' ? ' · ' + ABI_NAME[abi] : '';
    $('#detect').innerHTML = '<i class="dot ok"></i>' + span(RT.detect, { name: PNAME[plat] + extra }) +
      '<a href="#download">' + span(RT.pick) + '</a>';
  }
  paint();

  // 链接点名了平台（#pf-android 之类）：那张卡接过聚光。is-you 会把检测到的卡挪到第一位，
  // 浏览器按锚点滚动发生在挪位之前，所以首次进来要再对一次位置。
  const pickFromHash = (first) => {
    const h = location.hash, id = h.indexOf('#pf-') === 0 ? h.slice(1) : '';
    const el = id && document.getElementById(id);
    $$('.plat.is-pick').forEach((x) => { if (x !== el) x.classList.toggle('is-pick', false); });
    $$('.os-strip a.is-pick').forEach((x) => x.classList.toggle('is-pick', false));
    if (!el || !el.classList.contains('plat')) return;
    el.classList.toggle('is-pick', false); void el.offsetWidth; el.classList.add('is-pick');
    const osP = $('.os-strip a[href="' + h + '"]'); if (osP) osP.classList.add('is-pick');
    if (first) requestAnimationFrame(() => el.scrollIntoView({ block: 'start', behavior: 'instant' }));
  };
  pickFromHash(true);
  addEventListener('hashchange', () => pickFromHash(false));
  // 再点同一个平台链接不会触发 hashchange，手动补一次
  $$('a[href^="#pf-"]').forEach((a) => a.addEventListener('click', () => { if (a.getAttribute('href') === location.hash) pickFromHash(false); }));

  // 高熵 UA：Android 上 bitness=32 → armeabi-v7a；Windows on ARM 提示走仿真
  if (uad && uad.getHighEntropyValues) {
    uad.getHighEntropyValues(['architecture', 'bitness']).then((h) => {
      if (plat === 'android' && h.bitness === '32' && abi === 'arm64') { abi = 'v7a'; paint(); }
      if (plat === 'windows' && h.architecture === 'arm') { const n = $('.for-winarm'); if (n) n.hidden = false; }
    }).catch(() => {});
  }

  // 向 GitHub 取最新正式版（不带 Cookie；本次会话内 10 分钟缓存，避免撞匿名限额）
  const fresh = (r) => r && r.tag && Array.isArray(r.assets) && r.assets.length;
  const apply = (r) => { if (!fresh(r)) return; rel = r; files = classify(r.assets); paint(); };
  let cached = null; try { cached = JSON.parse(sessionStorage.getItem('li-rel') || 'null'); } catch (e) {}
  if (cached && Date.now() - cached.t < 600000) apply(cached.r);
  else fetch('https://api.github.com/repos/${REPO}/releases/latest', { credentials: 'omit', referrerPolicy: 'no-referrer', headers: { Accept: 'application/vnd.github+json' } })
    .then((res) => (res.ok ? res.json() : null))
    .then((j) => {
      // 查不到（多半是同一出口 IP 撞了 GitHub 匿名限额）：记下来，10 分钟内不再重试，继续用快照
      if (!j || !j.tag_name) { try { sessionStorage.setItem('li-rel', JSON.stringify({ t: Date.now(), r: null })); } catch (e) {} return; }
      const r = { tag: j.tag_name, name: j.name || j.tag_name, date: String(j.published_at || '').slice(0, 10), url: j.html_url,
        assets: (j.assets || []).map((a) => ({ name: a.name, size: a.size, url: a.browser_download_url })) };
      if (!/^https:\\/\\/github\\.com\\//.test(r.url) || r.assets.some((a) => !/^https:\\/\\/github\\.com\\//.test(a.url))) return;
      try { sessionStorage.setItem('li-rel', JSON.stringify({ t: Date.now(), r })); } catch (e) {}
      apply(r);
    })
    .catch(() => {});

  // ── 手机底部下载栏：首屏按钮滚出后出现，到了下载区收起 ──
  const dock = $('#dock'), dockBtn = $('#dock-main'), seen = { hero: true, dl: false };
  const paintDock = () => { const on = !seen.hero && !seen.dl; dock.classList.toggle('show', on); dock.setAttribute('aria-hidden', String(!on)); dockBtn.tabIndex = on ? 0 : -1; };
  new IntersectionObserver(([e]) => { seen.hero = e.isIntersecting; paintDock(); }).observe($('#hero-cta'));
  new IntersectionObserver(([e]) => { seen.dl = e.isIntersecting; paintDock(); }, { rootMargin: '0px 0px -30% 0px' }).observe($('#download'));

  // 点平台标签：展开该卡片的安装说明
  $$('.os-strip a').forEach((a) => a.addEventListener('click', () => { const t = $('#pf-' + a.dataset.os + ' .tip'); if (t) t.open = true; }));`,
});

const entries = parseUpdateLogs(path.join(here, '..', '..', 'update_logs.yaml'));
// 某个版本有 stories/v<版本>.mjs 时，更新日志页用它画这一版（富内容）；没有就是普通清单
const stories = {};
for (const e of entries) {
  const f = path.join(here, 'stories', `v${e.version}.mjs`);
  if (fs.existsSync(f)) stories[e.version] = (await import(pathToFileURL(f).href)).default;
}
const relOut = { css: [], js: [] };
const releasesBody = releasesMain({ entries, tags, latestTag: rel.tag, CODES, EXTRA, tr, spans, L, esc, ico, REPO_URL, stories, withUnreleased: process.argv.includes('--with-unreleased'), out: relOut });
const releasesHtml = shell({
  page: 'releases',
  title: 'Release notes',
  pageTitle: tr('更新日志', 'Release notes', '更新履歴'),
  extraCss: RELEASES_CSS + GROUPS_CSS + relOut.css.join('\n'),
  main: releasesBody,
  js: RELEASES_JS + relOut.js.join('\n'),
});

// ── 输出 ──
fs.rmSync(DIST, { recursive: true, force: true });
fs.mkdirSync(DIST, { recursive: true });
for (const f of fs.readdirSync(ASSETS)) fs.copyFileSync(path.join(ASSETS, f), path.join(DIST, f));
fs.writeFileSync(path.join(DIST, 'index.html'), indexHtml);
fs.writeFileSync(path.join(DIST, 'releases.html'), releasesHtml);
fs.writeFileSync(path.join(DIST, 'release.json'), JSON.stringify(rel, null, 2) + '\n');
fs.writeFileSync(path.join(DIST, 'releases.json'), JSON.stringify(tags, null, 2) + '\n');
fs.writeFileSync(path.join(DIST, 'robots.txt'), 'User-agent: *\nDisallow: /\n');
fs.writeFileSync(path.join(DIST, '.nojekyll'), '');

const missing = RULES.map(([k]) => k).filter((k) => !files[k]);
const shownVersions = entries.filter((e, i) => tags[e.version] || (process.argv.includes('--with-unreleased') && i === 0)).length;
console.log(`dist/ 已生成：${rel.tag}（${rel.date}），归类 ${Object.keys(files).length}/${RULES.length} 个安装包${missing.length ? '，缺 ' + missing.join(', ') + '（按钮回退到 Release 页）' : ''}；更新日志 ${shownVersions} 个版本`);
const rep = i18nReport();
console.log(`界面文案 ${rep.total} 条（原文清单见 i18n/_source.json）` + (rep.lines.length ? '\n' + rep.lines.join('\n') : '，各语言译文齐全'));
