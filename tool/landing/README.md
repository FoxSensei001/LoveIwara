# LoveIwara 落地页

两页：`index.html`（全平台下载 + 主要功能）和 `releases.html`（更新日志），发布到本仓库的 GitHub Pages（`https://foxsensei001.github.io/LoveIwara/`）。

```sh
node tool/landing/build.mjs              # 用 gh api 取最新正式版，生成 tool/landing/dist/
node tool/landing/build.mjs --offline    # 不联网，用上次的 dist/release.json
node tool/landing/check-i18n.mjs [ko de …] # 检查译文：缺的、多余的、HTML 标签或 {占位符} 对不上的
node tool/landing/publish-pages.mjs      # 把 dist/ 提交到本地 gh-pages 分支（不推送）
```

- 下载按钮都指向 GitHub Release 里的安装包。构建时写进一份快照；页面打开后再向 GitHub API 查一次最新正式版，查不到就用快照，某个安装包缺了就回退到 Release 页。
- 安装包按文件名归类（`build.mjs` 里的 `RULES`），不写死版本号。新增或改名安装包时改这里。
- 按访客环境推荐：Quest → quest 包；Android 按 CPU 选 arm64-v8a / armeabi-v7a / x86_64；iOS → ipa；macOS → dmg；Windows → 安装程序；Linux → tar.gz。
- 不被搜索引擎收录：`noindex` meta + `robots.txt`，不加分享卡片和 sitemap。
- 素材在 `assets/`：截图从 `docs/imgs/` 缩成 1600 宽的 JPEG；字体 Geist（SIL OFL，见 `GEIST-LICENSE.txt`）。
- 视觉和 Iwara Enhanced 的下载页是同一套。
- **12 种语言**（和应用一致）。中文 / English / 日本語写在源码里：`L(zh, en, ja)`；其余 9 种的译文在 `i18n/<code>.json`，以英文原文为键（tw＝繁中，其余是 ISO 代码）。改了或新增了文案后：跑一次 build，`i18n/_source.json` 会更新成最新的原文清单，构建输出会列出每种语言缺几条；补齐后用 `check-i18n.mjs` 验证。缺译文的地方显示英文。
- 运行时拼出来的文字（首屏按钮「下载 {name} 版」、检测提示）在 `build.mjs` 的 `RT` 里，占位符 `{name}` 译文里要保留。
- **更新日志页**的内容直接读仓库根目录的 `update_logs.yaml`（应用里「关于 › 历代更新日志」用的同一份），只列 GitHub 上真的发布过的版本：还没发版的条目不会提前出现。这份文件只有简中 / 英文 / 日文，繁中显示简中、其余语言显示英文，页首有一行说明。发新版时先在 `update_logs.yaml` 写好条目，发布 Release 后重新 build + publish 即可。

## 自动更新（发版后不用回来手动构建）

`.github/workflows/landing.yml`：在 GitHub 上发布 / 编辑 / 撤回 Release，或 master 上 `update_logs.yaml`、`tool/landing/` 有改动时，自动跑 `build.mjs` 并推到 `gh-pages`。

- 更新日志页只列已发布的 Release（草稿不算），所以 `update_logs.yaml` 里可以先写好下一版，发版那一刻才出现；日期用 Release 的发布日。
- 某一版想要富内容（演示、大数字），放 `stories/v<版本>.mjs`，见 `stories/v0.9.0.mjs`；没有就是普通清单。
- 本地预览还没发版的那一版：`node tool/landing/build.mjs --with-unreleased`。
