// 更新日志页：内容来自仓库根目录的 update_logs.yaml（应用内「更新日志」用的同一份），
// 只列出在 GitHub 上真的发布过的版本（还没发版的条目不会提前出现）。
// update_logs.yaml 只有简中 / 英文 / 日文（个别老版本有繁中）：繁中缺了用简中，其余语言用英文，并在页首说明。
import fs from 'node:fs';

// 只认这个文件自己的结构，不引入 YAML 依赖
export function parseUpdateLogs(file) {
  const out = [];
  let cur = null, lang = null;
  for (const line of fs.readFileSync(file, 'utf8').split('\n')) {
    let m;
    if ((m = line.match(/^ {2}- version: "(.+)"\s*$/))) { cur = { version: m[1], date: '', changes: {} }; out.push(cur); lang = null; }
    else if (!cur) continue;
    else if ((m = line.match(/^ {4}date: "(.+)"\s*$/))) cur.date = m[1];
    else if ((m = line.match(/^ {6}([\w-]+):\s*$/))) { lang = m[1]; cur.changes[lang] = []; }
    else if (lang && (m = line.match(/^ {8}- (".*")\s*$/))) {
      let s; try { s = JSON.parse(m[1]); } catch { s = m[1].slice(1, -1); }
      cur.changes[lang].push(s);
    }
  }
  return out;
}

const SRC = { zh: ['zh-CN'], tw: ['zh-TW', 'zh-CN'], en: ['en'], ja: ['ja', 'en'] };

export function releasesMain(ctx) {
  const { entries, tags, latestTag, CODES, EXTRA, tr, spans, L, esc, ico, REPO_URL, stories = {}, withUnreleased = false, out = { css: [], js: [] } } = ctx;
  // 只列发布过的版本；--with-unreleased（本地预览用）时把最上面那条还没发版的也放出来，标「即将发布」
  const shown = entries.map((e) => (tags[e.version]?.date ? { ...e, date: tags[e.version].date } : e)).filter((e, i) => tags[e.version] || (withUnreleased && i === 0));
  const pick = (e, c) => { for (const k of SRC[c] || ['en']) if (e.changes[k]?.length) return e.changes[k]; return e.changes.en || e.changes['zh-CN'] || []; };
  const item = (s) => esc(s).replace(/(^|[^\w&])#(\d+)\b/g, (_, p, n) => `${p}<a href="${REPO_URL}/issues/${n}" rel="noopener">#${n}</a>`);
  // 同一版本里内容相同的语言共用一份列表
  const lists = (e) => {
    const g = new Map();
    for (const c of CODES) { const l = pick(e, c), k = JSON.stringify(l); if (!g.has(k)) g.set(k, { l, cs: [] }); g.get(k).cs.push(c); }
    return [...g.values()];
  };
  const OPEN = 3; // 最近几个版本直接展开，更早的折叠

  // 有「故事」的版本：完整清单按故事给的分组切开（groups：[[标题的各语言版本, 条数], …]，条数加起来必须等于清单条数）
  const grouped = (e, groups) => {
    const total = groups.reduce((a, [, k]) => a + k, 0);
    return `<div class="rn-all">` + lists(e).map(({ l, cs }) => {
      if (l.length !== total) throw new Error(`v${e.version} 的分组条数 ${total} 与 ${cs.join('/')} 的清单条数 ${l.length} 对不上`);
      let at = 0;
      return `<div class="rn-groups" data-l="${cs.join(' ')}">` + groups.map(([title, k], gi) => {
        const part = l.slice(at, at + k), start = at; at += k;
        return `<details class="rn-grp"${gi < 3 ? ' open' : ''}><summary><b>${spans(title)}</b><span class="rn-grp-n">${k}</span>${ico('chev', 14)}</summary><ol class="rn-items" start="${start + 1}">${part.map((s) => `<li>${item(s)}</li>`).join('')}</ol></details>`;
      }).join('') + `</div>`;
    }).join('') + `</div>`;
  };

  const article = (e, i) => {
    const t = tags[e.version] || { upcoming: true }, id = `v${e.version}`;
    const story = stories[e.version]?.({ L, tr, spans, esc, ico, REPO_URL, version: e.version });
    if (story) { if (story.css) out.css.push(story.css); if (story.js) out.js.push(story.js); }
    const ls = lists(e);
    const ul = ls.map(({ l, cs }) => `<ul class="rn-items" data-l="${cs.join(' ')}">${l.map((s) => `<li>${item(s)}</li>`).join('')}</ul>`).join('');
    const count = tr('{n} 项改动', '{n} changes', '{n} 件の変更');
    const n = Object.fromEntries(CODES.map((c) => [c, count[c].replace('{n}', pick(e, c).length)]));
    return `
      <article class="rn${i === 0 ? ' first' : ''}" id="${esc(id)}">
        <header class="rn-hd">
          <h2><a href="#${esc(id)}">v${esc(e.version)}</a></h2>
          ${e.version === latestTag ? `<i class="tag latest-tag">${L('最新', 'Latest', '最新')}</i>` : ''}
          ${t.pre ? `<i class="tag pre-tag">${L('预发布', 'Pre-release', 'プレリリース')}</i>` : ''}
          ${t.upcoming ? `<i class="tag latest-tag">${L('即将发布', 'Coming soon', '近日公開')}</i>` : `<time datetime="${esc(e.date)}">${esc(e.date)}</time>
          <a class="rn-gh" href="${esc(t.url)}" rel="noopener">GitHub${ico('ext', 13)}</a>`}
        </header>
        ${story ? story.html + grouped(e, story.groups) : i < OPEN ? ul : `<details class="rn-fold"><summary>${spans(n)}${ico('chev', 14)}</summary>${ul}</details>`}
      </article>`;
  };

  const fallback = EXTRA.filter((c) => c !== 'tw');
  return `
<main id="top">
  <section class="hero rn-hero">
    <div class="wrap hero-txt">
      <a class="badge-link rv" href="index.html#download"><span>${L('下载最新版', 'Get the latest', '最新版をダウンロード')}</span><span class="pill">v${esc(latestTag)}${ico('arrow', 12, 2)}</span></a>
      <h1 class="rv">${L('更新日志', 'Release notes', '更新履歴')}</h1>
      <p class="lead rv">${L('每个正式版都改了什么。和应用里「关于 › 历代更新日志」是同一份。', 'What changed in every release — the same notes the app shows under About › History Update Logs.', '各リリースの変更点。アプリの「アバウト › 歴代アップデートログ」と同じ内容です。')}</p>
      <p class="rn-note rv" data-l="tw">${ico('info', 15)}${L('更新日志只有简体中文、英文和日文版，这里显示简体中文。', 'Release notes are written in Simplified Chinese, English and Japanese, so they are shown in Simplified Chinese here.', '更新履歴は簡体字中国語・英語・日本語のみのため、ここでは簡体字中国語で表示しています。')}</p>
      <p class="rn-note rv" data-l="${fallback.join(' ')}">${ico('info', 15)}${L('更新日志只有中文、英文和日文版，这里显示英文。', 'Release notes are written in Chinese, English and Japanese, so they are shown in English here.', '更新履歴は中国語・英語・日本語のみのため、ここでは英語で表示しています。')}</p>
    </div>
  </section>
  <section class="block rn-block">
    <div class="wrap rn-grid">
      <nav class="rn-side" aria-label="Versions"><ol>${shown.map((e) => `<li><a href="#v${esc(e.version)}" data-v="v${esc(e.version)}"><b>v${esc(e.version)}</b><small>${tags[e.version] ? esc(e.date.slice(0, 7)) : L('即将发布', 'Coming soon', '近日公開')}</small></a></li>`).join('')}</ol></nav>
      <div class="rn-list">${shown.map(article).join('')}
      </div>
    </div>
  </section>
</main>`;
}

export const RELEASES_CSS = `
  .rn-hero { padding-bottom: 0; }
  .rn-hero h1 { max-width: none; }
  .rn-note { margin: 18px auto 0; display: inline-flex; gap: 8px; align-items: center; font-size: 13px; color: var(--fg-2); padding: 8px 12px; border-radius: 10px; border: 1px solid var(--line-2); background: var(--bg-1); text-align: left; }
  .rn-block { padding-top: 72px; }
  .rn-grid { display: grid; grid-template-columns: 180px minmax(0, 1fr); gap: 56px; align-items: start; }
  .rn-side { position: sticky; top: calc(var(--hdr) + 28px); max-height: calc(100vh - var(--hdr) - 56px); overflow: auto; scrollbar-width: thin; }
  .rn-side ol { list-style: none; margin: 0; padding: 0; border-left: 1px solid var(--line); }
  .rn-side a { display: flex; align-items: baseline; justify-content: space-between; gap: 10px; padding: 6px 12px; margin-left: -1px; border-left: 1px solid transparent; font: 13px/1.3 var(--mono); color: var(--fg-3); transition: color .15s, border-color .15s; }
  .rn-side a:hover { color: var(--fg); }
  .rn-side a.on { color: var(--fg); border-left-color: var(--ac); }
  .rn-side b { font-weight: 500; }
  .rn-side small { font-size: 11px; opacity: .75; }
  .rn { padding: 36px 0; border-top: 1px solid var(--line); scroll-margin-top: calc(var(--hdr) + 16px); }
  .rn.first { padding-top: 0; border-top: 0; }
  .rn-hd { display: flex; align-items: center; gap: 10px; flex-wrap: wrap; }
  .rn-hd h2 { margin: 0; font: 600 26px/1.2 var(--mono); letter-spacing: -.03em; }
  .rn-hd h2 a:hover { color: var(--ac); }
  .rn-hd time { font: 12.5px/1 var(--mono); color: var(--fg-3); }
  .rn-gh { margin-left: auto; display: inline-flex; gap: 5px; align-items: center; font-size: 13px; color: var(--fg-2); }
  .rn-gh:hover { color: var(--fg); }
  .latest-tag { color: var(--ac); background: var(--ac-soft); }
  .pre-tag { color: var(--fg-2); background: var(--bg-2); }
  .rn-items { margin: 18px 0 0; padding: 0; list-style: none; display: grid; gap: 10px; }
  .rn-items li { position: relative; padding-left: 20px; color: var(--fg-2); font-size: 15px; line-height: 1.7; text-wrap: pretty; overflow-wrap: anywhere; }
  .rn-items li::before { content: ""; position: absolute; left: 3px; top: .78em; width: 5px; height: 5px; border-radius: 50%; background: var(--line-3); }
  .rn-items a { color: var(--fg); text-decoration: underline; text-underline-offset: 3px; text-decoration-color: var(--line-3); }
  .rn.first .rn-items li { color: var(--fg); }
  .rn-fold { margin-top: 12px; }
  .rn-fold summary { display: inline-flex; align-items: center; gap: 6px; font-size: 13px; color: var(--fg-2); padding: 4px 0; }
  .rn-fold summary:hover { color: var(--fg); }
  .rn-fold summary svg { transition: transform .2s var(--ease); opacity: .7; }
  .rn-fold[open] summary svg { transform: rotate(180deg); }
  .rn-fold .rn-items { margin-top: 10px; }
  @media (max-width: 1023px) {
    .rn-grid { grid-template-columns: minmax(0, 1fr); }
    .rn-side { display: none; }
  }
  @media (max-width: 640px) {
    .rn-block { padding-top: 48px; }
    .rn { padding: 28px 0; }
    .rn-hd h2 { font-size: 22px; }
    .rn-gh { margin-left: 0; }
    .rn-items li { font-size: 14.5px; }
  }`;

// 更新日志页自己的脚本：左侧版本列表跟着滚动高亮；从别处带着 #v… 跳进来时展开那一版
export const RELEASES_JS = `
  const side = $$('.rn-side a');
  const vis = new Set();
  const mark = () => { const first = $$('.rn').find((el) => vis.has(el.id)); side.forEach((a) => a.classList.toggle('on', !!first && a.dataset.v === first.id)); };
  const io = new IntersectionObserver((es) => { es.forEach((e) => (e.isIntersecting ? vis.add(e.target.id) : vis.delete(e.target.id))); mark(); }, { rootMargin: '-20% 0px -60% 0px' });
  $$('.rn').forEach((el) => io.observe(el));
  const openHash = () => { const el = location.hash && document.getElementById(decodeURIComponent(location.hash.slice(1))); const f = el && $('.rn-fold', el); if (f) f.open = true; };
  openHash(); addEventListener('hashchange', openHash);`;

// 有故事的版本：完整清单的分组
export const GROUPS_CSS = `
  .rn-all { margin-top: 56px; }
  .rn-grp { border-top: 1px solid var(--line); }
  .rn-grp:last-child { border-bottom: 1px solid var(--line); }
  .rn-grp > summary { display: flex; align-items: center; gap: 10px; padding: 16px 2px; font-size: 16px; }
  .rn-grp > summary b { font-weight: 600; letter-spacing: -.01em; }
  .rn-grp-n { font: 12px/1 var(--mono); color: var(--fg-3); }
  .rn-grp > summary svg { margin-left: auto; color: var(--fg-3); transition: transform .2s var(--ease); }
  .rn-grp[open] > summary svg { transform: rotate(180deg); }
  .rn-grp .rn-items { margin: 0 0 20px; }`;
