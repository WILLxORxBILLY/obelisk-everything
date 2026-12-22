from recipient import adj,step
from collections import defaultdict
import json,itertools
from pathlib import Path
def columns(ws):
 return tuple(sum(((v>>b)&1)<<j for j,v in enumerate(ws))for b in range(10))
pair=[sum(1<<j for j,(x,y)in enumerate(itertools.combinations(range(4),2))if (p>>x^p>>y)&1)for p in range(16)]
def layers(X,depth,rev):
 costs=defaultdict(dict)
 q={(X,0)}
 for n in range(depth+1):
  new=set()
  for c,flags in q:
   if flags in costs[c]:continue
   costs[c][flags]=n
   if n==depth:continue
   for j,e in enumerate(adj):
    y=step(c,j)
    new.add((step(y,j)if rev else y,flags|pair[c[e]]))
  q=new
 return costs
def check(row):
 x=columns(row['received']);y=columns(row['worlds']);n=len(row['word'])
 f=layers(x,n//2,False);r=layers(y,n-n//2,True)
 best=min(a+b for v in f.keys()&r.keys()for u,a in f[v].items()for t,b in r[v].items()if u|t==63)
 assert best==n
 return [best,len(f),len(r)]
out=[check(x)for x in json.load(open('diagnostics.json'))]
Path('diagnostic-audit.json').write_text(json.dumps(out));print(out)
