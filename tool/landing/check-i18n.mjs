// 检查译文：node tool/landing/check-i18n.mjs ko de …（不带参数＝全部语言）
// 对照 i18n/_source.json（构建时生成）：缺的、多余的、HTML 标签或 {占位符} 对不上的都列出来。不写任何文件。
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const dir = path.join(path.dirname(fileURLToPath(import.meta.url)), 'i18n');
const src = JSON.parse(fs.readFileSync(path.join(dir, '_source.json'), 'utf8'));
const codes = process.argv.slice(2).length ? process.argv.slice(2) : ['tw', 'ko', 'de', 'es', 'fr', 'id', 'ru', 'th', 'vi'];
const marks = (s) => [...String(s).matchAll(/<\/?[a-z][^>]*>|\{\w+\}/gi)].map((m) => m[0]).filter((m) => m !== '<br>').sort().join(' ');
let bad = 0;
for (const c of codes) {
  const f = path.join(dir, `${c}.json`);
  if (!fs.existsSync(f)) { console.log(`${c}: 没有 ${c}.json`); bad++; continue; }
  let d; try { d = JSON.parse(fs.readFileSync(f, 'utf8')); } catch (e) { console.log(`${c}: JSON 解析失败 ${e.message}`); bad++; continue; }
  const keys = new Set(src.map((s) => s.en));
  const missing = src.filter((s) => typeof d[s.en] !== 'string' || !d[s.en].trim()).map((s) => s.en);
  const extra = Object.keys(d).filter((k) => !keys.has(k));
  const broken = src.filter((s) => typeof d[s.en] === 'string' && marks(d[s.en]) !== marks(s.en)).map((s) => `${s.en}\n      原文标记：${marks(s.en)}\n      译文标记：${marks(d[s.en])}`);
  const same = src.filter((s) => d[s.en] === s.en && /[a-z]{4,}\s+[a-z]{3,}/i.test(s.en.replace(/<[^>]+>/g, ''))).map((s) => s.en);
  if (!missing.length && !extra.length && !broken.length) console.log(`${c}: OK（${src.length} 条${same.length ? `；${same.length} 条与英文相同，确认是有意不译：${same.map((x) => JSON.stringify(x.slice(0, 30))).join('、')}` : ''}）`);
  else {
    bad++;
    console.log(`${c}: 缺 ${missing.length}，多余 ${extra.length}，标记不符 ${broken.length}`);
    for (const m of missing) console.log('   缺：' + JSON.stringify(m));
    for (const m of extra) console.log('   多余：' + JSON.stringify(m));
    for (const m of broken) console.log('   标记不符：' + m);
  }
}
process.exit(bad ? 1 : 0);
