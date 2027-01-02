from pathlib import Path
from reduce import run,ids
from collections import Counter
import json,csv
m=json.load(open('data/manifest.json'))
families={
'ground':('Otherness and the existence of a third','O013-025 O030-041 J027-030 J047-055 J060-065 P009-017 P031-033 C007-011 X003-004 B013'),
'phase':('Pairing, signs and coherent comparison','O026-047 O049-055 J001-005 J015-022 P001-014 P031-033 C001-034 X003-024 B006-014'),
'join':('One carrier under many requirements','O008-014 O022-031 O039-060 J001-005 J019-022 J038-043 J055-065 P001-015 P026-036 C005-034 X003-038 B001-014'),
'future':('Substitution and permitted futures','O013-019 O024-048 O054-060 J001-005 J019-037 J043-065 P006-033 P036 C001-006 C013-031 X003-017 X025-038 B001-014'),
'past':('A history versus its endpoint','J025-065 O018-025 O030-031 O042-048 P015-033 P036 C007-032 X003-004 X011-014 B001-014'),
'law':('Probability and distinguishability','J001-005 J023-026 J033-037 J043-045 O008-012 O017-022 P018-030 P036 C007-009 C014-016 X003-004 X020-024 B001-014'),
'cost':('Rank, dimension, entropy and precision','J001-005 J019-026 J031-036 J045 J054 J058-065 O008-019 O024-031 O039-047 O055-060 P001-010 P017-019 P026-033 P036 C001-006 C013-031 X003-038 B001-014'),
'access':('Which queries can actually be made','J016-026 J031-048 J055-065 O008-014 O020-031 O039-060 P006-017 P031-033 C005-031 X003-017 X025-038 B003-014'),
'control':('Control, order, reset and reversibility','C001-034 J009-013 J019-065 O013-024 O029-048 P006-019 P026-036 B001-014 X008-014 X025-038'),
'physical':('Physical reconstruction and scale','J001-026 J031-035 J056-065 C001-016 C028-034 P001-005 P012-019 P036 O008-012 O020-022 O040-048 X003-024 B001-014'),
'audit':('Provenance, criticism and retractions','O001-012 O016-017 O037-038 O050-060 J001-005 J009-015 J046 J061 P001-005 P033-036 X001-002 X006-007 X020-024 X029-038 B007-014 C001-004 C025 C030-034')}
def expand(s):
 for it in s.split():
  a=it[0];b=it[1:].split('-')
  for i in range(int(b[0]),int(b[-1])+1):yield a+str(i).zfill(3)
F={k:set(expand(s)) for k,(t,s) in families.items()}
sup={'J065':['Can a law erase its trigger and remain usable?','Complete many-to-one updates and intact binary cuts','Last change, three-phase lift, triangle audits, and response classes','Self-repair admits erasure. Activity recovery iff no last change. Five sites give 16 templates and 11 histories each.'],
'B014':['What does tomorrow’s discrimination require today?','Two preparations and adaptive instrument trees','Weighted positive-part tests and branch likelihood ratios','Present separation dominates every decision curve. A rare branch costs probability times conditional contrast when its weights agree.'],
'C034':['Transport the exchange square through an actual balanced product','Mixed decorated graph junctions with a fixed twist','Sites, exchange lines, rebracketing and representative changes','Rank-one balanced products, twisted exchange square, 4 identity checks with fixed exchange. Broader check unfinished at interruption.'],
'O060':['Separate local ambiguity, common coding and permitted probes','The square with partial menu access and the full E decoder','Common bit, fixed and adaptive literal tests, small obstruction','Adaptive literal depth 4. A message before one literal needs 3 symbols, reverse order 4. Interrupted during verification.']}
d=[];old={r['id']:r for r in csv.DictReader(open('../Ledger.tsv'),delimiter='\t')}
for k,s in m['threads'].items():
 ts=json.load(open('data/'+k+'.json'))
 for i,t in enumerate(ts,1):
  code=k+str(i).zfill(3);fields=['question','record','test','result']
  x={f:old[code][f] for f in fields} if code in old else dict(zip(fields,sup[code]))
  if code=='O059':x['result']='Panel bit 1, common bits 2, local literal probes 2–3 and common literal probes 4. Later developments in O060.'
  if code=='C033':x['result']='Six C4 intersections and twisted exchange squares. Equal object multiplicities leave coherence open at this stage. See C034.'
  d.append(dict(id=code,**x,topics=[a for a in F if code in F[a]],time=t[0]['time'],status=s['runs'][t[-1]['turn']],bodies=len(t)))
assert all(x['topics'] for x in d)
n=len(d);titles={k:v[0] for k,v in families.items()}
masks=[sum(1<<i for i,k in enumerate(F) if k in r['topics']) for r in d]
# Observation is membership in declared mathematical questions. Audit is retained too.
succ=[i+1 if i+1<n and d[i+1]['id'][0]==r['id'][0] else i for i,r in enumerate(d)]
rev=[int(r['id']=='X038') for r in d]
q=[ids(list(zip(masks,rev)))]
while True:
 p=ids([(q[-1][i],q[-1][s]) for i,s in enumerate(succ)])
 if p==q[-1]:break
 q.append(p)
v,w=run('pass',[('finite',dict(records=list(map(list,zip(masks,rev))),actions=[succ],targets=q[-1])),('apply',dict(program=dict(ref=0,path=['memory','actions',0]),ids=dict(ref=0,path=['memory','ids'])))])
assert v['memory']['ids']==q[-1] and w['outputs']==[q[-1][s] for s in succ]
steps=[]
for i,x in enumerate(d):
 same=[j for j in range(n) if q[0][i]==q[0][j]];candidates=[j for j in same if q[-1][i]!=q[-1][j]]
 depth=next(a for a,Q in enumerate(q) if all(Q[i]!=Q[j] for j in candidates))
 x['depth']=depth;x['class']=q[-1][i];x['present']=q[0][i];x['same']=len(same)
 x['witness']=next((d[j]['id'] for j in candidates if q[depth-1][j]==q[depth-1][i]),'')
 steps.append(('finite',dict(records=[0]*len(same),targets=[int(q[-1][j]==q[-1][i]) for j in same],probes=[[q[depth][j] for j in same]])))
for i in range(0,n,48):
 name='pass-'+str(i);res=run(name,steps[i:i+48])
 for j,r in enumerate(res):
  x=d[i+j];assert r['repair']['minimum']==int(x['depth']>0)
  x['receipt']=name;x['step']=j
print(n,sum(x['bodies'] for x in d),sum(len(s['runs']) for s in m['threads'].values()),[max(z)+1 for z in q],Counter(x['depth'] for x in d))
print('mergers',[[r['id'] for r in d if r['class']==i] for i in set(q[-1]) if q[-1].count(i)>1])
Path('data/ledger.json').write_text(json.dumps(dict(titles=titles,rows=d),ensure_ascii=False))
with open('Turns.tsv','w') as f:
 w=csv.DictWriter(f,fieldnames=d[0].keys(),delimiter='\t');w.writeheader();w.writerows(d)
