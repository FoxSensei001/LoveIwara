# Iwara 标签分组规格

目标：给 iwara.tv（MMD / 3D 动画视频站，大量成人内容）的每个标签打上分组，供 App 做「按组浏览标签」界面。

输入：`in/chunkN.json`，每行 `{id, type, en, zh, ja}`。`type` 是站点自带字段，几乎全是 general，**不可信**（只有 category 可信）。
全量标签表：`all_tags.json`（找父级时查它）。

## 输出

写 `out/chunkN.json`：一个 JSON 数组，**与输入一一对应、同顺序、同条数**，每项：

```json
{"id":"nahida_(genshin_impact)","g":"character","sub":"game","p":"genshin_impact","rank":3,"alias":null}
```

- `id`：原样照抄。
- `g`：一级组，只能取下表的 key。
- `sub`：二级组，只能取该组列出的 key；该组没有列出二级组时填 null。
- `p`：父级标签 id。**必须是 all_tags.json 里真实存在的 id**，否则填 null。
  - 角色 → 所属作品/企划（`raiden_shogun` → `genshin_impact`；hololive 成员 → `hololive` 或分部如 `hololive_en`）。
  - 作品的分支/续作/分部 → 主系列（`hololive_en` → `hololive`，`arknights_endfield` → `arknights`，`honkai_star_rail` → `honkai` 这类同厂系列可以不挂，只挂明确的同系列）。
  - 歌曲 → 演唱者/组合（若该组合标签存在）。
  - 其余一般 null。
- `rank`：知名度/常用度 1–3。3 = 大热（原神、hololive、热门角色、常见题材如 dance / swimsuit），2 = 有一定知名度，1 = 冷门、拼写变体、个人向。
- `alias`：若该标签与另一个已存在标签**是同一个东西**（拼写变体、缩写、繁简），填那个更规范的 id，例：`honkai_impact_3rd` → `honkai_impact_3`，`star_rail` → `honkai_star_rail`，`fgo` → `fate_grand_order`。否则 null。不要把「上下位」当成 alias。

## 一级组 `g` 与二级组 `sub`

| g | 含义 | sub 可选值 |
|---|---|---|
| `category` | 站点官方分类（仅输入 type=category 的 9 个） | null |
| `work` | 作品 / IP / 企划 / 厂商系列：游戏、动画漫画、VTuber 事务所与团体、Vocaloid 等 | `game` `anime_manga` `vtuber` `vocal_synth` `film_tv` `other` |
| `character` | 具体角色、具体 VTuber 个人、虚拟歌手个体（初音未来属于这里，p=vocaloid） | `game` `anime_manga` `vtuber` `vocal_synth` `film_tv` `original` `other`（按其出处） |
| `music` | 歌曲名、舞蹈曲、真人歌手/偶像组合（TWICE、Bboom Bboom、Poker Face） | `song` `artist` |
| `creator` | MMD 模型/动作作者、画师、知名投稿者、制作组 | null |
| `appearance` | 外貌与身体：发色发型、瞳色、体型、胸臀、种族（精灵/兽耳/机娘）、年龄外观 | `hair_eyes` `body` `species` `other` |
| `outfit` | 服装、配饰、着装状态（无上装、不穿内裤） | `swimwear` `underwear` `uniform` `traditional` `costume` `accessory` `exposure` `other` |
| `act` | 性行为与体位、玩具 | `sex` `oral` `anal` `masturbation` `toy` `group` `position` `other` |
| `fetish` | 癖好与题材：NTR、怀孕、触手、催眠、BDSM、体液、挠痒等 | `relationship` `domination` `body` `fluid` `monster` `other` |
| `genre` | 内容形式与类型：舞蹈、剧情、MMD 舞蹈动作、动画短片、AMV/PMV/HMV、恶搞、恐怖；以及场景与节日 | `dance` `story` `music_video` `animation` `parody` `setting` `other` |
| `format` | 技术规格与制作工具：分辨率、帧率、竖屏、VR、GIF、Unity、PMXEditor、物理演算；以及镜头与视角 | `quality` `orientation` `vr` `tool` `camera` `other` |
| `other` | 实在放不进上面任何一组（随手词、无法判断含义） | null |

判断原则：
- 同一个词有多重含义时，按 **iwara 这个站上的用法** 判。例：`sparkle`=星铁角色花火，`firefly`=星铁流萤，`gold` 多半是外观颜色，`portal` 可能是游戏 Portal。
- 中文译名 `zh` 是先前 AI 翻的，可作参考，但可能错；以你自己的知识为准。
- 拿不准的放 `other`，`rank` 给 1，不要硬编。

## 边界规则（v2，2026-12-10 两模型对比后补）

两个模型在下面这些边界上各判各的，统一按这里执行：

1. **体液一律 `fetish/fluid`**：射精、内射、颜射、口内射精、吞精、精液交换、母乳、潮吹、尿、唾液。即使字面是一个动作，也归体液，不归 `act`。
2. **`act` 只收「怎么做」**：性交方式、口交、肛交、体位、道具使用、多人构成。破处、隐秘性交这类「情境」归 `fetish/other`。
3. **静态身体特征 → `appearance/body`**：胸臀大小、体型、腋下、肚脐、孕肚、肤色、体毛。**身体部位的晃动与展示**（乳摇、摇臀、掰开）→ `fetish/body`。
4. **镜头与视角 → `format/camera`**：POV、特写（xx_focus / xx_cam / close-up）、剖面图（cross_section）、X 光。
5. **着装状态 → `outfit/exposure`**：赤脚、裸腿、无上装、不穿内裤、男穿女裸、可脱（cast_off）。
6. **画风 → `genre/animation`**：2D、动漫风格、像素、低多边形。
7. **场景、地点、节日、季节 → `genre/setting`**：海滩、教室、浴室、圣诞、万圣节、夏天。
8. **人数与性别构成**（1_girl、2_girls、1_boy）→ `appearance/other`。
9. **歌曲名 → `music/song`；「翻唱 / 舞蹈翻跳」这类形式词 → `genre/music_video`**。
10. **平台、网站、下载、委托、分级（bilibili、dl、commission、r18）→ `other`**。
11. **挂角色要说得出出处**：只有能明确说出「是哪部作品的谁」才判 `character` 并挂 `p`；一个名字在多部作品里都有、且站上没有明显主流时，判 `character/other`、`p=null`，不要按印象挑一个。
12. **同义（alias）只认「同一个东西」**：拼写变体、语序互换、缩写、罗马字与英文名。近义（巨乳 vs 爆乳、深喉 vs 强制口交）、上下位、同名不同人都不算。

## 验收（自己跑，必须通过）

```bash
python3 -I -c "import json,sys;i=json.load(open('in/chunkN.json'));o=json.load(open('out/chunkN.json'));A={t['id'] for t in json.load(open('all_tags.json'))};assert [x['id'] for x in i]==[x['id'] for x in o];G={'category','work','character','music','creator','appearance','outfit','act','fetish','genre','format','other'};assert all(x['g'] in G for x in o);bad=[x for x in o if (x['p'] and x['p'] not in A) or (x['alias'] and x['alias'] not in A)];print('bad refs',bad[:5]);assert not bad;print('OK',len(o))"
```
（在本目录下跑，把 N 换成你的编号）
