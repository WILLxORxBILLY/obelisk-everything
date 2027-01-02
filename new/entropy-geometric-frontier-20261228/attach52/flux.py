"""A current-cut witness. No chronological log is read by the decoder."""
import json
from pathlib import Path
from collections import Counter
from itertools import product
from fractions import Fraction
assert __debug__
D=json.loads(Path('../contact51/wires.json').read_text())
G=D['gates'];pairs=D['pairs']
letters="ABCabc"
def step(i):return int(i%12==0)-int(i%12==3)
def solve(p,root=True):
 q=dict(zip(letters,p));public={}
 for g in G:
  i=g['id'];v=g['value']
  q[i]=(sum(q[x]for x in g['args'])-step(i))%3
  if public.setdefault(v,q[i])!=q[i]:return
  if root and i%6==5 and q[i]:return
 return q
sols=[p for p in product(range(3),repeat=6) if solve(p)]
assert sols==[(2,2,2,a,(a+1)%3,(a+2)%3)for a in range(3)]
q=solve(sols[0])
values=list(dict.fromkeys(g['value']for g in G))
codes=[values.index(g['value'])for g in G]
assert len(values)==30
external=Counter(a for g in G for a in g['args'] if type(a)==str)
assert external==dict(zip(letters,[8]*3+[6]*3))
assert sum(external[a]*q[a] for a in letters)%3==0
print('External roles',dict(external),'solutions',sols)
# Each block lists its 143 internal dependency ideals. Roots remain visible.
def block(off):
 for j in range(4096):
  cut={off+k for k in range(12) if j>>k&1}
  used={v for i in cut for v in G[i]['deps']}
  if not used<=cut:continue
  live=cut-used
  assert len({codes[i]for i in live})==len(live)
  public=sum(1<<codes[i]for i in live)
  paid=Counter(a for i in cut for a in G[i]['args'] if type(a)==str)
  f=sum(q[x]*n for x,n in paid.items())-sum(q[i]for i in live)
  t=sum(i%12 in (3,4)for i in live)
  assert f%3==sum(map(step,cut))%3
  yield public,f,t,int(off in live),sum(i%12 in (0,1)for i in live),int(off in cut),int(off+3 in cut)
blocks=list(map(lambda k:list(block(k)),(0,12,24)))
assert [len(b) for b in blocks]==[143]*3
cnt=Counter();masks={};n_bad=0
for A,B,C in product(*blocks):
 i,j,k=A[0],B[0],C[0]
 if i&j or i&k or j&k:continue
 f,t,l,m,a,b=[x+y+z for x,y,z in zip(A[1:],B[1:],C[1:])]
 r=f%3
 assert a-b==l-t and r==(a-b)%3
 if a<3:assert (t==0 and r==2)==(a==2 and b==0)
 if a==3 and b==0:
  n_bad+=1;continue
 # nonadditive lift using only the observed number of mixed, U and V products
 x=(r+t)%3
 actual=x+3*(x==0 and m==3 and t>0)-t
 assert actual==a-b
 cnt[actual]+=1
 key=i|j|k
 masks[key]=masks.get(key,0)|(1<<(actual+3))
assert sum(cnt.values())==1588775 and n_bad==8000
hist=Counter(m.bit_count()for m in masks.values());assert max(hist)==3
print('Viable by balance',sorted(cnt.items()),'rejected',n_bad)
print('Anonymous inventories by number of possible balances',sorted(hist.items()))
examples=[]
def witness(seq):
 cut=set();paid=Counter();live=set()
 for i in seq:
  assert i not in cut and set(G[i]['deps'])<=live
  cut.add(i);live-=set(G[i]['deps']);live.add(i)
  paid.update(x for x in G[i]['args']if type(x)==str)
  assert len({codes[k]for k in live})==len(live)
 bal=sum(map(step,cut))
 key=sum(1<<codes[k] for k in live)
 r=(sum(q[x]*n for x,n in paid.items())-sum(q[i]for i in live))%3
 assert r==bal%3
 return dict(order=seq,uses=[paid[t]for t in letters],live=sorted(live),visible=key,balance=bal,trit=r)
for seq in ([0],[13],[0,12],[13,12],[13,25],[0,12,24],[1,13,25],[0,1,2,3],[1,2,3,0]):
 examples.append(witness(seq))
assert len({x['visible']for x in examples[2:5]})==1
assert all(examples[5][k]==examples[6][k]for k in ('uses','visible','trit'))
assert examples[-1]['uses']==examples[-2]['uses']
data=dict(letters=letters,uses=[external[t] for t in letters],solutions=sols,codes=codes,
 weights=[q[i] for i in range(36)],byBalance=cnt,hist=hist,rejected=n_bad,examples=examples)
Path('flux.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
