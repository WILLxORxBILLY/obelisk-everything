"""Constructive store and release. Recompute minima from observed partitions, without calling adjacent programs."""
from encode_lib import *
import ast,re
data=json.loads((D/'privacy.json').read_bytes())['studies']
adjacent=json.loads((D/'../../ActiveObservatory/store.json').read_bytes())
book=[]
for v,s,u in zip(data,json.loads((D/'cards.json').read_bytes()),adjacent):
 i=v['study'];n=s['n'];g=v['groups'];rows=range(n)
 if i==61:g[0]['label']=[0,1,0,0]
 def vec(t):
  expr=ast.parse(t,mode='eval')
  names=[r.id for r in ast.walk(expr) if isinstance(r,ast.Name)]
  return list(zip(*(c for k in names for c in s['values'][k])))
 ds=[(vec(a),vec(b))for a,b in v['demands']]
 for z in g:
  for j in z['readers']:
   a,b=ds[j]
   for x,y in itertools.combinations(rows,2):
    if a[x]==a[y]:assert (b[x]==b[y])==(z['label'][x]==z['label'][y])
 def collapse(v):
  seen={};return [seen.setdefault(x,len(seen)) for x in v]
 w=collapse(zip(*(z['label'] for z in g)));k=len(set(w))
 assert k==u['fixed']==u['split']
 pairs=list(itertools.combinations(rows,2))
 conflict={(x,y) for x,y in pairs if any(a[x]==a[y] and b[x]!=b[y] for a,b in ds)}
 # For unrestricted recovery, give a lower certificate and check all clique edges.
 old=json.loads((D/'../../BlindSpots62/joint.json').read_bytes())[i-1]
 clique=sorted(old['clique'])
 assert len(set(clique))==v['any'] and all(p in conflict for p in itertools.combinations(clique,2))
 # Pin clique labels. Refute every proper (k-1)-colouring via a single demand.
 reasons=[]
 def attempt(vv):
  if len(vv)==n:
   for d,(a,b) in enumerate(ds):
    # equal W connects row pairs, equal (view, answer) also connects them
    groups=[vv[x] for x in rows]
    for x,y in pairs:
     if (a[x],b[x])==(a[y],b[y]):
      l,h=groups[x],groups[y]
      groups=[l if f==h else f for f in groups]
    for x,y in pairs:
     if a[x]==a[y] and b[x]!=b[y] and groups[x]==groups[y]:
      reasons.append([list(vv[j]for j in rows),d,x,y]);return
   raise AssertionError('improvable')
  x=next(j for j in rows if j not in vv)
  for c in range(min(k-1,max(vv.values())+2)):
   if all(vv[y]!=c or tuple(sorted((x,y))) not in conflict for y in vv):attempt({**vv,x:c})
 if k>len(clique):attempt(dict(zip(clique,range(len(clique)))))
 assert all((w[x]!=w[y]) for x,y in conflict)
 info,claims,code=gen(s,v,w)
 info.update(firstLine=1+len(bank),store=w,count=k,release=g,clique=clique,smallerRejected=reasons)
 book.append(info);bank.extend(code)
 echo.extend('#print axioms '+q for q in claims)
(D/'Storage.lean').write_text('\n'.join(bank)+'\n')
p=subprocess.run([L,'-j1','-DwarningAsError=true','--stdin'],input=('\n'.join(bank+echo)+'\n').encode(),capture_output=True,env=dict(os.environ,LEAN_PATH=str(D)),cwd=D)
if p.returncode:raise ValueError(p.stdout[:500],p.stderr[:300])
assert len(p.stdout.splitlines())==len(echo)
(D/'storage.log').write_bytes(p.stdout)
(D/'storage.json').write_text(json.dumps(book,indent=1))
print(len(echo),collections.Counter(x['count'] for x in book),math.prod(x['count']for x in book),sum(len(x['jointMinimum']) for x in book),sum(x['muxes'] for x in book),[(x['study'],len(x['smallerRejected']))for x in book if x['smallerRejected']])
