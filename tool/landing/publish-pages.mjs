// 把 tool/landing/dist/ 提交到本仓库的 gh-pages 分支（GitHub Pages 从这个分支的根目录发布）。
// 默认只在本地提交，不推送；推送命令最后打印出来，由你自己执行。
// 用法：node tool/landing/build.mjs && node tool/landing/publish-pages.mjs
// --push 只给 CI 用（.github/workflows/landing.yml）：提交后直接推到 origin/gh-pages。
// gh-pages 的工作目录放在 tool/landing/.pages/（git worktree，已在 tool/landing/.gitignore 里忽略）。
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { execFileSync } from 'node:child_process';

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, '..', '..');
const src = path.join(here, 'dist');
const dir = path.join(here, '.pages');
const BRANCH = 'gh-pages';
const git = (args, cwd = root) => execFileSync('git', args, { cwd, encoding: 'utf8' }).trim();
const has = (ref) => { try { git(['rev-parse', '--verify', '--quiet', ref]); return true; } catch { return false; } };

if (!fs.existsSync(path.join(src, 'index.html'))) throw new Error('tool/landing/dist/index.html 不存在：先跑 node tool/landing/build.mjs');
const { tag } = JSON.parse(fs.readFileSync(path.join(src, 'release.json'), 'utf8'));

const PUSH = process.argv.includes('--push');
if (PUSH && has(`origin/${BRANCH}`) && !fs.existsSync(path.join(dir, '.git'))) {
  git(['worktree', 'add', '-B', BRANCH, dir, `origin/${BRANCH}`]); // CI：以远端为准，不用本地可能落后的分支
} else if (!fs.existsSync(path.join(dir, '.git'))) {
  if (has(BRANCH)) git(['worktree', 'add', dir, BRANCH]);
  else if (has(`origin/${BRANCH}`)) git(['worktree', 'add', '-b', BRANCH, dir, `origin/${BRANCH}`]);
  else git(['worktree', 'add', '--orphan', '-b', BRANCH, dir]); // 第一次发布：全新的空分支，和源码历史无关
}
if (git(['symbolic-ref', '--short', 'HEAD'], dir) !== BRANCH) throw new Error(`${path.relative(root, dir)} 不在 ${BRANCH} 分支上`);

// 整个替换成这次构建的内容（落地页没有需要保留的旧文件）
for (const f of fs.readdirSync(dir)) if (f !== '.git') fs.rmSync(path.join(dir, f), { recursive: true, force: true });
for (const f of fs.readdirSync(src)) fs.copyFileSync(path.join(src, f), path.join(dir, f));

git(['add', '-A'], dir);
if (!git(['status', '--porcelain'], dir)) {
  console.log(`${BRANCH} 已经是最新的落地页，没有可提交的改动`);
} else {
  git(['commit', '-q', '-m', `landing page (release ${tag})`], dir);
  console.log(`已提交到本地 ${BRANCH}：landing page (release ${tag})`);
}
if (PUSH) {
  git(['push', 'origin', `${BRANCH}:${BRANCH}`], dir);
  console.log(`已推送到 origin/${BRANCH}`);
} else {
  console.log(`检查无误后推送：git push origin ${BRANCH}`);
  console.log('第一次推送后，在仓库 Settings › Pages 里把来源设为 gh-pages 分支的根目录。');
}
