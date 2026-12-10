import json,sys
N=sys.argv[1]
A={t['id'] for t in json.load(open('all_tags.json'))}
I={x['id']:x for x in json.load(open(f'in/batch{N}.json'))}
o=json.load(open(f'out/batch{N}.json'))
S={'work':{'game','anime_manga','vtuber','vocal_synth','film_tv','other'},'character':{'game','anime_manga','vtuber','vocal_synth','film_tv','original','other'},'music':{'song','artist'},'appearance':{'hair_eyes','body','species','other'},'outfit':{'swimwear','underwear','uniform','traditional','costume','accessory','exposure','other'},'act':{'sex','oral','anal','masturbation','toy','group','position','other'},'fetish':{'relationship','domination','body','fluid','monster','other'},'genre':{'dance','story','music_video','animation','parody','setting','other'},'format':{'quality','orientation','vr','tool','camera','other'},'category':{None},'creator':{None},'other':{None}}
bad=[x.get('id') for x in o if x.get('id') not in I or x['g'] not in S or x.get('sub') not in S[x['g']] or (x.get('p') and x['p'] not in A) or (x.get('alias') and (x['alias'] not in A or x['alias']==x['id'])) or not x.get('rule')]
noop=[x['id'] for x in o if x['id'] in I and all((x.get(f) or None)==(I[x['id']].get(f) or None) for f in ('g','sub','p','alias'))]
dup=len(o)-len({x['id'] for x in o})
print('bad',bad[:10],'noop',noop[:10],'dup',dup); assert not bad and not noop and not dup
print('OK',N,'changes',len(o),'of',len(I))
