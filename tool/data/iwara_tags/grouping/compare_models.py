import json,collections,sys,os
R=os.path.join(os.path.dirname(os.path.abspath(__file__)),'ai_raw')
A=R+'_agy'
SUB={'work':{'game','anime_manga','vtuber','vocal_synth','film_tv','other'},'character':{'game','anime_manga','vtuber','vocal_synth','film_tv','original','other'},'music':{'song','artist'},'appearance':{'hair_eyes','body','species','other'},'outfit':{'swimwear','underwear','uniform','traditional','costume','accessory','exposure','other'},'act':{'sex','oral','anal','masturbation','toy','group','position','other'},'fetish':{'relationship','domination','body','fluid','monster','other'},'genre':{'dance','story','music_video','animation','parody','other'},'format':{'quality','orientation','vr','tool','other'}}
o={x['id']:x for i in range(6) for x in json.load(open(f'{R}/chunk{i}.json'))}
a={x['id']:x for i in range(6) for x in json.load(open(f'{A}/chunk{i}.json'))}
n=json.load(open('assets/data/iwara_tags.min.json'))['tags']
badsub=[k for k,x in a.items() if x['g'] in SUB and x.get('sub') not in SUB[x['g']]]
print('agy sub 不在白名单', len(badsub), badsub[:8])
# 同义归一：两边 alias 的并集
al={}
for d in (o,a):
  for k,x in d.items():
    if x.get('alias'): al.setdefault(k,x['alias'])
def r(k,seen=()):
  return r(al[k],seen+(k,)) if k in al and k not in seen and al[k]!=k else k
N=len(o); gs=sum(o[k]['g']==a[k]['g'] for k in o)
print(f'一级组一致 {gs}/{N} = {gs/N:.1%}')
same=[k for k in o if o[k]['g']==a[k]['g']]
ss=sum((o[k].get('sub') or None)==(a[k].get('sub') or None) for k in same)
print(f'一级组一致时二级组一致 {ss}/{len(same)} = {ss/len(same):.1%}')
ch=[k for k in o if o[k]['g']=='character' and a[k]['g']=='character']
pr=sum((o[k].get('p') or None)==(a[k].get('p') or None) for k in ch)
pn=sum(r(o[k].get('p') or '-')==r(a[k].get('p') or '-') for k in ch)
print(f'双方都判角色 {len(ch)}：父级原样一致 {pr/len(ch):.1%}，同义归一后一致 {pn/len(ch):.1%}')
both=[k for k in ch if o[k].get('p') and a[k].get('p')]
pb=sum(r(o[k]['p'])==r(a[k]['p']) for k in both)
print(f'  双方都挂了父级 {len(both)}：归一后一致 {pb/len(both):.1%}；只有一方挂了 {sum(bool(o[k].get("p"))!=bool(a[k].get("p")) for k in ch)}')
rk=collections.Counter(abs(o[k].get('rank',1)-a[k].get('rank',1)) for k in o); print('rank 差', dict(rk))
ao={k for k in o if o[k].get('alias')}; aa={k for k in a if a[k].get('alias')}
print('alias Opus',len(ao),'agy',len(aa),'都标了',len(ao&aa),'且指向一致',sum(r(o[k]['alias'])==r(a[k]['alias']) for k in ao&aa))
cm=collections.Counter((o[k]['g'],a[k]['g']) for k in o if o[k]['g']!=a[k]['g'])
print('一级组分歧最多的方向(Opus→agy):'); [print(' ',p,c) for p,c in cm.most_common(14)]
# 高价值分歧：任一方 rank>=2
hv=[k for k in o if (o[k]['g']!=a[k]['g'] or (o[k]['g']=='character'==a[k]['g'] and o[k].get('p') and a[k].get('p') and r(o[k]['p'])!=r(a[k]['p']))) and max(o[k].get('rank',1),a[k].get('rank',1))>=2]
print('高价值分歧（任一方 rank≥2）',len(hv))
json.dump({k:{'zh':n[k]['n']['zh-CN'],'opus':o[k],'agy':a[k]} for k in hv},open('/private/tmp/claude-501/s/161168673833/scratchpad/disagree_hv.json','w'),ensure_ascii=False,indent=0)
for k in hv[:60]:
  print(f"  {k} [{n[k]['n']['zh-CN']}] opus={o[k]['g']}/{o[k].get('sub')}/{o[k].get('p')} agy={a[k]['g']}/{a[k].get('sub')}/{a[k].get('p')}")
