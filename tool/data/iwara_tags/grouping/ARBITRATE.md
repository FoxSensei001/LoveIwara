# 标签分组裁决

两个模型（A、B，匿名）按同一份 SPEC.md 给 iwara 标签分了组，`in/batchN.json` 是它们**意见不一致**的条目。
每条：`id` / 站点 `type` / 先前机翻的 `zh` `en` `ja`（可参考，可能错）/ `diff`（哪些字段不一致）/ `A` / `B` 两方答案（g, sub, p, alias）。

你的任务：对每条给出**最终答案**。可以选 A、选 B，或两者都不对时给第三种。
判断依据，按优先级：
1. SPEC.md 的「边界规则（v2）」——规则覆盖的情形直接按规则，不论 A/B 选了什么；
2. 你对该标签在 iwara.tv（MMD / 3D 动画站，大量成人内容）上实际含义的知识；
3. 都拿不准：保守（g=other 或 character/other，p=null，alias=null）。不要因为某一方「更具体」就选它——具体但错比保守更糟。

注意：
- `p`、`alias` 只能填 all_tags.json 里真实存在的 id，写之前查证。
- sub 必须在 SPEC 表中该 g 的可选值里（含 v2 新增的 `genre/setting`、`format/camera`）；没有二级组的 g（category/creator/other）sub=null。
- 不要改 `diff` 之外的字段的意思：没有分歧的字段直接沿用（A 和 B 在该字段上相同）。

## 输出

写 `out/batchN.json`：与输入同顺序同条数的数组，每项：
```json
{"id":"baizhi","g":"character","sub":"game","p":"wuthering_waves","alias":null,"pick":"B","why":"白芷是鸣潮角色；原神的是白术"}
```
`pick` ∈ `A` `B` `new`；`why` 一句话（≤40 字），写出关键依据（出处 / 命中的规则编号）。

## 验收（自己跑）
```bash
python3 -I -c "import json;N='N';i=json.load(open(f'in/batch{N}.json'));o=json.load(open(f'out/batch{N}.json'));A={t['id'] for t in json.load(open('all_tags.json'))};assert [x['id'] for x in i]==[x['id'] for x in o];S={'work':{'game','anime_manga','vtuber','vocal_synth','film_tv','other'},'character':{'game','anime_manga','vtuber','vocal_synth','film_tv','original','other'},'music':{'song','artist'},'appearance':{'hair_eyes','body','species','other'},'outfit':{'swimwear','underwear','uniform','traditional','costume','accessory','exposure','other'},'act':{'sex','oral','anal','masturbation','toy','group','position','other'},'fetish':{'relationship','domination','body','fluid','monster','other'},'genre':{'dance','story','music_video','animation','parody','setting','other'},'format':{'quality','orientation','vr','tool','camera','other'},'category':{None},'creator':{None},'other':{None}};bad=[x['id'] for x in o if x['g'] not in S or x.get('sub') not in S[x['g']] or (x.get('p') and x['p'] not in A) or (x.get('alias') and x['alias'] not in A) or x.get('pick') not in ('A','B','new')];print('bad',bad[:10]);assert not bad;print('OK',len(o))"
```
（在本目录跑，把 'N' 换成你的编号）
