// 落地页的多语言：中文 / English / 日本語写在源码里（L(zh, en, ja)），其余语言的译文放在 i18n/<code>.json，
// 以英文原文为键。缺译文时退回英文，构建时会列出缺了哪些。
// 渲染：同一段文字的各语言版本并排输出成 <span data-l="…">，内容相同的语言合并成一个 span；
// 页面按 <html data-lang> 隐藏其他语言（见 langCss），不用脚本也能看到默认语言。
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const DIR = path.join(path.dirname(fileURLToPath(import.meta.url)), 'i18n');

// 顺序就是语言菜单的顺序。c：页面内部代码；tag：<html lang>；name：菜单里显示的名字
export const LANGS = [
  { c: 'zh', tag: 'zh-CN', name: '简体中文' },
  { c: 'tw', tag: 'zh-TW', name: '繁體中文' },
  { c: 'en', tag: 'en', name: 'English' },
  { c: 'ja', tag: 'ja', name: '日本語' },
  { c: 'ko', tag: 'ko', name: '한국어' },
  { c: 'de', tag: 'de', name: 'Deutsch' },
  { c: 'es', tag: 'es', name: 'Español' },
  { c: 'fr', tag: 'fr', name: 'Français' },
  { c: 'id', tag: 'id', name: 'Bahasa Indonesia' },
  { c: 'ru', tag: 'ru', name: 'Русский' },
  { c: 'th', tag: 'th', name: 'ไทย' },
  { c: 'vi', tag: 'vi', name: 'Tiếng Việt' },
];
export const CODES = LANGS.map((l) => l.c);
export const EXTRA = CODES.filter((c) => !['zh', 'en', 'ja'].includes(c));

const dicts = Object.fromEntries(EXTRA.map((c) => {
  const f = path.join(DIR, `${c}.json`);
  return [c, fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : {}];
}));
const used = new Map(); // 英文原文 → { zh, en, ja }，按出现顺序

// 一段文字的全部语言版本：{ zh, tw, en, ja, ko, … }
export function tr(zh, en, ja) {
  if (!used.has(en)) used.set(en, { en, zh, ja });
  const o = { zh, en, ja };
  for (const c of EXTRA) { const t = dicts[c][en]; o[c] = typeof t === 'string' && t ? t : en; }
  return o;
}

// 各语言版本 → HTML；所有语言都一样时直接输出文字
export function spans(o) {
  const g = new Map();
  for (const c of CODES) { const t = o[c] ?? o.en; if (!g.has(t)) g.set(t, []); g.get(t).push(c); }
  if (g.size === 1) return [...g.keys()][0];
  return [...g].map(([t, cs]) => `<span data-l="${cs.join(' ')}">${t}</span>`).join('');
}
export const L = (zh, en, ja) => spans(tr(zh, en, ja));

// 当前语言以外的 data-l 一律隐藏（只隐藏不显示，元素自己的 display 不受影响）
export const langCss = CODES.map((c) => `[data-lang="${c}"] [data-l]:not([data-l~="${c}"])`).join(',\n  ') + ' { display: none !important; }';

// <head> 里最先跑的那段：按保存的选择或浏览器语言定下 data-lang，避免先闪一下默认语言
export const langPickJs = `var LC = ${JSON.stringify(CODES)}, LT = ${JSON.stringify(Object.fromEntries(LANGS.map((l) => [l.c, l.tag])))};
    window.liPickLang = function () {
      var list = navigator.languages && navigator.languages.length ? navigator.languages : [navigator.language || ''];
      for (var i = 0; i < list.length; i++) {
        var x = String(list[i]).toLowerCase();
        if (/^zh-(tw|hk|mo)|^zh-hant/.test(x)) return 'tw';
        if (LC.indexOf(x.slice(0, 2)) >= 0) return x.slice(0, 2);
      }
      return 'en';
    };
    window.liLangTag = function (l) { return LT[l] || l; };`;

// 构建报告：写出要翻译的原文清单 i18n/_source.json，并检查每种语言缺哪些、标签和占位符对不对
export function i18nReport() {
  const src = [...used.values()];
  fs.mkdirSync(DIR, { recursive: true });
  fs.writeFileSync(path.join(DIR, '_source.json'), JSON.stringify(src, null, 2) + '\n');
  const marks = (s) => [...String(s).matchAll(/<\/?[a-z][^>]*>|\{\w+\}/gi)].map((m) => m[0].replace(/\s+href="[^"]*"/, '')).sort().join('|');
  const lines = [];
  for (const c of EXTRA) {
    const d = dicts[c], missing = src.filter((s) => !d[s.en]).length;
    const stale = Object.keys(d).filter((k) => !used.has(k)).length;
    const broken = src.filter((s) => d[s.en] && marks(d[s.en]).replace(/<br>\|?/g, '') !== marks(s.en).replace(/<br>\|?/g, '')).map((s) => s.en);
    if (missing || stale || broken.length) lines.push(`  ${c}: 缺 ${missing} 条${stale ? `，多余 ${stale} 条` : ''}${broken.length ? `，标签/占位符对不上 ${broken.length} 条：${broken.map((e) => JSON.stringify(e.slice(0, 40))).join('、')}` : ''}`);
  }
  return { total: src.length, lines };
}
