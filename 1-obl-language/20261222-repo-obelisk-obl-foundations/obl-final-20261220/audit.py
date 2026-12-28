"""Direct pairwise check of supplied W and release witnesses and old labels for every erasure radius."""
from sources import *
from itertools import combinations
from collections import Counter
from math import prod
def rank(x):
 d={};return [d.setdefault(k,len(d)) for k in x]
studies=get('loss.json');results=[]
for s,x,p,m in zip(studies,get(R/'proof/cards.json'),get(R/'proof/privacy.json')['studies'],get(D.parent/'ActiveObservatory/store.json')):
 i=s['i'];n=s['n'];assert x['n']==n
 lab=[json.loads(z)for z in re.findall(r'read fixedOutput\d+ = (\[[^\n]+\])',(D.parent/'ActiveObservatory/store'/f'{i}.obl').read_text())]
 for j,(r,q) in enumerate(p['demands']):
  def vec(e):return list(zip(*(c for a in re.findall(r'\w+',e)for c in x['values'][a])))
  a=vec(r);b=vec(q);assert rank(b)==s['answers'][j]
  out=next(lab[k]for k,g in enumerate(m['groups']) if j in g)
  release=s['release'][j];w=s['oneStore'];rad=[20,20]
  for u,v in combinations(range(n),2):
   dist=sum(t!=z for t,z in zip(a[u],a[v]))
   if w[u]==w[v]:assert release[u]==release[v]
   if dist<=1:assert (release[u]==release[v])==(b[u]==b[v])
   if (b[u]==b[v])!=(out[u]==out[v]):
    idx=int(b[u]==b[v]);rad[idx]=min(rad[idx],dist)
  assert [d>1 for d in rad]==s['audit'][j]['one']
  assert [d==20 for d in rad]==s['audit'][j]['empty']
  results.append(dict(i=i,demand=j,firstLoss=[d if d<20 else None for d in rad]))
for k in range(7):print(k,Counter(tuple(v==None or v>k for v in a['firstLoss'])for a in results))
save('radius.json',results)
def cs(p):return Counter((x['path_digest'],x['file_sha256'])for x in csv.DictReader(open(p),delimiter='\t')if x['source']=='local-code')
assert cs('code-sessions.tsv')==cs(R/'claude/code-sessions.tsv')
assert all((R/'joined'/n).read_bytes()==Path(n).read_bytes()for n in ['providers.tsv','discovery.tsv','mirrors.tsv'])
s=Path.home()/'ArkenOS/qntm-oblsk/obelisk/spec'
register={}
for row in csv.DictReader((R/'joined/exports.tsv').open(),delimiter='\t'):
 p=Path.home()/row['file']
 if s in p.parents and p.name=='text.md':register[p.parent.name]=dict(sha=sha(p.read_bytes()),snapshot=row['digest'])
print('register',len(register),[k for k,d in register.items() if d['sha']!=d['snapshot']])
save('register.json',register)
print('total',sum(1 for p in Path('.').glob('*.lean') for t in p.read_text().splitlines()if t.startswith('theorem j')))
print('scope',sum(z['chords'] for z in get('locality.json')),sum(z['models'] for z in get('trees.json')))
print('frontiers',Counter(v['minimum']for v in get('exposure.json')))
print('programs',len(list(Path('.').rglob('*.obl'))))
print('old',[(t[0],t[1],len(t[2])) for t in verify()])
