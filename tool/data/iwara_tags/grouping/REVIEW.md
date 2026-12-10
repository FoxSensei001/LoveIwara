# 共识条目复查（按 v2 边界规则）

`in/batchN.json` 里每条是两个模型**意见一致**、已采纳的分组：`id` / 站点 `type` / 机翻 `zh` `en` `ja`（可参考，可能错）/ 当前 `g` `sub` `p` `alias`。
SPEC.md 后来补了「边界规则（v2）」12 条，这些条目当时还没有这些规则。你的任务：逐条看，**找出按 v2 规则或明显事实错误需要改的**，其余不动。

重点盯：
- 规则 1–3：体液 / 行为 / 身体特征 vs 晃动展示 的归属；
- 规则 4：镜头视角（pov、*_focus、*_cam、close_up、x_ray、cross_section）→ format/camera；
- 规则 5：着装状态 → outfit/exposure；
- 规则 6：画风 → genre/animation；
- 规则 7：场景、地点、节日、季节（beach、classroom、bathroom、bed、office、christmas、summer……）→ genre/setting —— 当前多半在 other；
- 规则 8：人数与性别构成 → appearance/other；
- 规则 10：平台、下载、分级 → other；
- 规则 11：**同一个名字在多部作品里都有角色、站上又没有压倒性主流**的，改成 character/other、p=null（例：himeko 崩3/星铁、kaga 舰C/碧蓝、atago、takao、prinz_eugen、bronya……）。确有压倒性主流的（如 raiden_shogun）不要动。若存在带作品后缀的专属标签（如 nahida_(genshin_impact)），保留通名的 p 也可以，自己判断；
- 规则 12：明显不是「同一个东西」的 alias 去掉；明显漏掉的同一个东西（拼写变体、语序互换）补上。
- 明显的事实错误（作品挂错、角色当成歌曲等）也改。

拿不准就不改。**宁可少改，不要乱改**：这批是两个模型独立得出的一致结论。

## 输出

写 `out/batchN.json`：**只列需要改的条目**（数组，可为空），每项写出改后的完整四个字段：
```json
{"id":"beach","g":"genre","sub":"setting","p":null,"alias":null,"rule":"7","why":"地点"}
```
`rule` 写命中的规则编号，事实错误写 `fact`；`why` ≤30 字。

## 验收（在本目录跑，把 N 换成编号）
```bash
python3 -I check.py N
```
