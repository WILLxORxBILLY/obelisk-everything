"""Verify shortest policies independently by bounded feasibility on transcript classes."""
from collections import Counter
from itertools import combinations
from functools import lru_cache
from pathlib import Path
import sys,json
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
def load(p):return json.loads(Path(p).read_text())
def check(t,limit,ready=False):
 edges=list(combinations(range(5),2));cols=tuple(sum(((w>>k)&1)<<i for i,w in enumerate(t['menu']))for k in range(10));target=cols[2]
 def at(i,j):return edges.index((min(i,j),max(i,j)))
 def op(c,i):
  z=list(c);j=i+1;s=c[at(i,j)]
  for k in range(5):
   if k in (i,j):continue
   a,b=at(k,i),at(k,j);z[a]^=c[b]&s;z[b]^=(c[a]^c[b])&s
  return tuple(z)
 @lru_cache(None)
 def ok(c,S,d):
  if S&target in (0,S):
   if ready and (S&c[at(1,2)]&c[at(2,3)])==S:return True
   if not ready and all(((x^y)&S)==0 for x,y in zip(c,cols)):return True
  if not d:return False
  for i in range(4):
   v=S&c[at(i,i+1)]
   if not v:continue
   if v!=S and v not in (target&S,(~target)&S):continue
   nxt=op(c,i)
   if ok(nxt,v,d-1) and (v==S or ok(nxt,S^v,d-1)):return True
  return False
 S=(1<<len(t['menu']))-1
 assert not ok(cols,S,limit-1) and ok(cols,S,limit)
 return ok.cache_info().currsize
ans=load('contact.json');tasks=load('../obl-final-20261220/public.json')
n=sum(check(tasks[x['i']],x['minimum']) for x in ans['restore'])+check(tasks[85],3,True)
rows=load('receipts.json')+load('contact-receipts.json')+[load('pack.json')]
assert len(set(x['file']for x in rows))==len(rows)
for x in rows:
 code=Path(x['file']).read_text()
 assert kernel.sha(code.encode())==x['hash'] and kernel.run(code,'.')[1]==x['receipt']
stats=dict(states=n,programs=len(rows),judgments=sum(r['tests'] for r in rows),pin=kernel.PIN)
print(stats);Path('audit.json').write_text(json.dumps(stats,indent=1))
