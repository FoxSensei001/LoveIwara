import json, glob, sys, collections
import os
S = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(S, '../../../..'))
d = json.load(open(f'{REPO}/assets/data/iwara_tags.min.json'))['tags']
out = []
for f in sorted(glob.glob(f'{S}/ai_raw/chunk*.json')):
    out += json.load(open(f))
by = {x['id']: x for x in out}
missing = [k for k in d if k not in by]
print('classified', len(by), 'missing', len(missing))

# 第二意见（agy）：rank 两边差 2 档时取中间；其余字段的分歧交给裁决
second = {x['id']: x for f in sorted(glob.glob(f'{S}/ai_raw_agy/chunk*.json')) for x in json.load(open(f))}
for k, x in by.items():
    y = second.get(k)
    if y and abs(x.get('rank', 1) - y.get('rank', 1)) == 2: x['rank'] = 2
# 裁决结果（两模型分歧条目的最终答案）覆盖 g / sub / p / alias
arb = [x for f in sorted(glob.glob(f'{S}/arbitration/batch*.json')) for x in json.load(open(f))]
for x in arb:
    if x['id'] in by:
        by[x['id']].update({k: x.get(k) for k in ('g', 'sub', 'p', 'alias')})
print('arbitrated', len(arb), collections.Counter(x.get('pick') for x in arb))
# 共识复查（v2 规则补上之后，回头复查两模型一致的条目）：只含需要改的条目
rev = [x for f in sorted(glob.glob(f'{S}/review/batch*.json')) for x in json.load(open(f))]
for x in rev:
    if x['id'] in by:
        by[x['id']].update({k: x.get(k) for k in ('g', 'sub', 'p', 'alias')})
# 裁决或复查明确判为「不是同一个东西」的（alias 留空），后面的自动同义不许再并回去
arb_in = {y['id']: y for f in glob.glob(f'{S}/arbitration/in/batch*.json') for y in json.load(open(f))}
rev_in = {y['id']: y for f in glob.glob(f'{S}/review/in/batch*.json') for y in json.load(open(f))}
no_auto = {x['id'] for x in arb if not x.get('alias') and any(arb_in.get(x['id'], {}).get(s_, {}).get('alias') for s_ in 'AB')} \
        | {x['id'] for x in rev if not x.get('alias') and rev_in.get(x['id'], {}).get('alias')}
print('explicitly not alias', sorted(no_auto))
print('reviewed changes', len(rev), collections.Counter(x.get('rule') for x in rev).most_common())

# 官方 category 以站点为准
for k, v in d.items():
    if v['y'] == 'category' and k in by:
        by[k].update(g='category', sub=None, p=None)

# 人工修正：跨批次不一致、子代理自报的误判
FIX = {
    'goddess_of_victory_nikke': {'alias': None},  # 裁决定它为规范 id，NIKKE 角色都挂它
    'nikke': {'alias': 'goddess_of_victory_nikke'},
    'hanabi': {'alias': None},            # 花火(星铁)/日向花火/烟花，不是 sparkle 的同义
    'virtual_youtuber': {'g': 'genre', 'sub': 'other'},
    'vtuber': {'g': 'genre', 'sub': 'other'},
    'umemarou': {'g': 'other', 'sub': None, 'p': None},  # 复查推测为梅麻吕，无证据（词库只是读音转写），退回
}
for k, v in FIX.items():
    if k in by: by[k].update(v)
# 不进浏览与推荐（未成年性题材 / 真实受害者）；仍保留在数据里，搜索行为不变
HIDE = {'loli', 'shota', 'js', 'jk', 'junko_furuta', 'lolidom', 'oppai_loli', 'poke_kid'}
for k in HIDE:
    if k in by: by[k].update(hide=1, rank=1)

# 跨批次漏掉的同义：同组 + 同父级 + 简中名相同 → 并到一个规范 id（排除只是近义的）
NOT_SAME = [{'hanabi', 'sparkle'}, {'big_breasts', 'huge_breasts', 'large_breasts'}, {'dress', 'sundress'},
            {'bodysuit', 'leotard', 'skinsuit'}, {'deepthroat', 'irrumatio'}]
bucket = collections.defaultdict(list)
for k, x in by.items():
    if x.get('alias') or x.get('hide') or k not in d or k in no_auto: continue
    bucket[(x['g'], x.get('p'), d[k]['n']['zh-CN'].lower())].append(k)
kids = collections.Counter(x['p'] for x in by.values() if x.get('p'))
auto = 0
for ids in bucket.values():
    if len(ids) < 2 or any(set(ids) <= s for s in NOT_SAME): continue
    c = sorted(ids, key=lambda k: (-by[k].get('rank', 1), -kids[k], len(k), k))[0]
    for k in ids:
        if k != c: by[k]['alias'] = c; auto += 1
print('auto alias', auto)

# alias 链压平、自指与环清掉
def root(a, seen=()):
    x = by.get(a)
    if not x or not x.get('alias') or a in seen: return a
    return root(x['alias'], seen + (a,))
for x in by.values():
    if x.get('alias'):
        r = root(x['alias'], (x['id'],))
        x['alias'] = None if r == x['id'] else r
# 父级指向 alias 的改指规范 id；父级环断开
for x in by.values():
    if x.get('p'):
        x['p'] = root(x['p'])
        if x['p'] == x['id']: x['p'] = None
for x in by.values():
    seen = {x['id']}; p = x.get('p')
    while p:
        if p in seen: x['p'] = None; print('cycle', x['id']); break
        seen.add(p); p = by.get(p, {}).get('p')

g = collections.Counter(x['g'] for x in by.values())
print(g)
chars = [x for x in by.values() if x['g'] == 'character' and not x['alias']]
print('characters', len(chars), 'without parent', sum(1 for x in chars if not x['p']))
print('aliases', sum(1 for x in by.values() if x['alias']))
pg = collections.Counter(by[x['p']]['g'] for x in by.values() if x.get('p') and x['p'] in by)
print('parent groups', pg)

# 持久产物：按 id 的分组表（与词库同目录）
groups = {k: {kk: vv for kk, vv in (('g', x['g']), ('sub', x.get('sub')), ('p', x.get('p')), ('rank', x.get('rank', 1)), ('alias', x.get('alias')), ('hide', x.get('hide'))) if vv is not None}
          for k, x in sorted(by.items())}
json.dump({'version': 1, 'source': 'iwara_tags.min.json', 'count': len(groups), 'groups': groups},
          open(f'{REPO}/tool/data/iwara_tags/iwara_tag_groups.json', 'w'), ensure_ascii=False, indent=1)

# 原型数据
tags = []
for k, v in d.items():
    x = by.get(k, {'g': 'other', 'rank': 1})
    tags.append({'id': k, 'n': v['n'], 's': v['s'], 'g': x['g'], 'sub': x.get('sub'), 'p': x.get('p'), 'rank': x.get('rank', 1), 'alias': x.get('alias'), 'hide': x.get('hide', 0)})
js = 'window.TAG_DATA=' + json.dumps({'tags': tags}, ensure_ascii=False) + ';'
M = f'{REPO}/docs/mockups'
if os.path.isdir(M):
    open(f'{M}/tag_explorer_data.js', 'w').write(js)
    src = f'{M}/tag_explorer.src.html'
    if os.path.exists(src):  # 原型内联成单文件（静态快照打不开外链脚本）
        html = open(src).read().replace('<script src="tag_explorer_data.js"></script>', '<script>' + js.replace('</', '<\\/') + '</script>')
        open(f'{M}/tag_explorer.html', 'w').write(html)
print('written')
