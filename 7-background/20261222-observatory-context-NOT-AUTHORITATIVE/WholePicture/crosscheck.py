"""Two checks at the fork. These use the finite definitions directly, not tables of expected outcomes."""
from itertools import combinations,product
from pathlib import Path
import sys,json
sys.path.insert(0,'../house-29203/network/sovereign')
from expression import Expression,initial,extend
from kernel import run
out=Path('case')
def q(a):return (bin((a>>2)&a).count('1')%2)
def form(a,b):return q(a^b)^q(a)^q(b)
def mask(a):return {w for w in range(16) if q(a)^form(a,w)}
def visit(x,y):
 pre=range(16) if x is None else mask(x)
 end=set(range(16)) if y is None else mask(y)
 return [sorted({w^(5 if flag and form(w,5) else 0)for w in pre}&mask(8)&end)for flag in [False,True]]
def differs(row):return bool(row[0])!=bool(row[1])
A=[a for a in range(1,16) if not q(a)]
tbl=[dict(prepare=f'{a:04b}',test=f'{b:04b}',result=visit(a,b)) for a,b in product(A,A)]
assert visit(None,None)==[[2,3,6,7,10,11,14,15]]*2
assert sum(differs(z['result']) for z in tbl)==8 and visit(4,12)==[[],[6,14]]
assert not any(differs(visit(a,None))or differs(visit(None,a)) for a in A)
# Each bit in a six-position state is the comparison of a pair. Apply the crossing to the table.
edges=list(combinations(range(6),2))
def step(x,i):
 a,b=i,i+1
 read=lambda j,k:(x>>edges.index(tuple(sorted([j,k]))))&1
 if not read(a,b):return -1
 y=x
 for j in range(6):
  if j in (a,b):continue
  u,v=read(a,j),read(b,j)
  for k,val in [(a,u^v),(b,u)]:
   if val!=read(k,j):y^=1<<edges.index(tuple(sorted([j,k])))
 return y
trans=[[step(s,i)for i in range(5)] for s in range(32768)]
def refine(old):
 d={};res=[]
 for row in trans:
  signature=tuple(-1 if x==-1 else old[x] for x in row)
  res.append(d.setdefault(signature,len(d)))
 return res
parts=[0]*32768
counts=[1]
while True:
 new=refine(parts)
 if new==parts:break
 counts.append(max(new)+1)
 assert (new[712]==new[728])==(len(counts)<=15)
 parts=new
assert counts[-1]==26282 and len(counts)==16
word='332344332212345'
live=dict(enumerate(range(32768)))
trace=[]
for c in word:
 live={k:trans[x][int(c)-1] for k,x in live.items() if trans[x][int(c)-1]>=0}
 trace.append(dict(request=c,left=live.get(712),right=live.get(728),n=len(live)))
 if len(trace)==14:prefix=sorted(live)
assert len(prefix)==32 and 712 in prefix and 728 in prefix and 712 not in live and 728 in live
assert [j for j in range(15) if all((x in live)==(y in live)for x,y in product(prefix,prefix) if (x^y)&(1<<j)==0)]==[4]
assert sorted(live)==[x for x in prefix if x&16]
v,_=run(Path('../concordance-full-29078/Fibre.obl').read_text(),out)
assert v['w'+word]==[(s>>4)&1 for s in prefix]
# All partial tables, using existing source and evaluator. No contact with live rooms.
num=closed=0
for row in product([0,1,None],repeat=4):
 src=initial()
 for k,b in enumerate(row):
  if b is not None:src=extend(src,'observe',k,b)
 a=Expression(src,out)
 assert tuple(a.at(i) for i in range(4))==row
 r=a.publication(out)
 if None not in row:
  derived,compact=r
  assert tuple(run(derived['source'],out)[0]['evaluation'])==tuple(run(compact['source'],out)[0]['result'])==row
  closed+=1
 else:assert r is None
 num+=1
data=dict(blank=visit(None,None),receiver=tbl,classes=counts,requests=word,trace=trace,prefix=prefix,partial=num,complete=closed)
(out/'crosscheck.json').write_text(json.dumps(data,indent=1))
print(counts,num,closed,trace[-1])
