"""Constructive recovery for every chord across at most one silent gap.
The solver only receives the adjacent list and a reply callback.
"""
from itertools import product,combinations
import json
from pathlib import Path
def recover(edges,ask):
 def run(a,b,e):
  if len(e)==1:return e[0]
  if not e[0]:return run(b,a,e[::-1])
  u=1 if a<b else -1
  def rotate(t):
   for _ in range(t if u>0 else 2*t):
    assert ask(min(a,a+u))==1
  rotate(1)
  j=min(a+u,a+2*u)
  y=ask(j)
  if y:
   assert ask(j)==ask(j)==1
  if y or all(e[2:]):
   r=run(a+u,b,[y]+e[2:])
   rotate(2)
   return r
  assert e[1]
  rotate(1)
  r=run(a+u,b,[1]+e[2:])
  rotate(1)
  return r^run(a+u,b,e[1:])
 assert edges and edges.count(0)<=1
 return run(0,len(edges),edges)
def check(n):
 pairs=list(combinations(range(n),2))
 records=[]
 for w in range(1<<len(pairs)):
  def pair(x,y):return sum((((x>>i)&(y>>j))^((y>>i)&(x>>j)))&(w>>k)&1 for k,(i,j) in enumerate(pairs))%2
  slots=[1<<i for i in range(n)];initial=slots.copy();trace=[]
  e=[pair(x,y) for x,y in zip(slots,slots[1:])]
  if e.count(0)>1:continue
  def ask(i):
   x,y=slots[i:i+2];b=pair(x,y)
   if b:slots[i:i+2]=[x^y,x]
   trace.append((i,b));return b
  assert recover(e,ask)==(w>>(n-2))&1 and slots==initial
  records.append(len(trace))
 return dict(sites=n,cases=len(records),maximum_requests=max(records))
if __name__=='__main__':
 result=[check(n) for n in range(2,7)]
 print(result)
 Path(__file__).with_suffix('.json').write_text(json.dumps(result,indent=1)+'\n')

