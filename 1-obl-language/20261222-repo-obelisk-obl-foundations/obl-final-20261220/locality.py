"""Affine check on every completion, with no sampling of non-adjacent entries.
In a fixed initial adjacent fibre, store each current edge as a bit mask: low bit constant,
then one coefficient per free entry.  Only cross under a constant 1, stopping at first split."""
from itertools import combinations
from collections import Counter,deque
from sources import *
def audit(n,mask):
 edges=list(combinations(range(n),2));adj=[edges.index((i,i+1))for i in range(n-1)]
 def edge(x,y):return edges.index(tuple(sorted((x,y))))
 def run(s,i):
  # dot products of current formal vectors, rotate (x,y) -> (x+y,x).
  t=list(s)
  for j in range(n):
   if j in (i,i+1):continue
   a,b=edge(i,j),edge(i+1,j)
   t[a],t[b]=s[a]^s[b],s[a]
  return tuple(t)
 start=tuple((mask>>i)&1 if j==i+1 else 2<<k for k,(i,j) in enumerate(edges))
 queue=deque([(start,())]);seen={start};answers={}
 while queue:
  s,h=queue.popleft()
  for i,k in enumerate(adj):
   f=s[k]
   if f==1:
    t=run(s,i)
    if t not in seen:seen.add(t);queue.append((t,h+(i,)))
   elif f>1:
    code=f>>1
    if not code&(code-1):
     answers.setdefault(edges[code.bit_length()-1],(h+(i,),f&1))
 census=Counter()
 for i,j in edges:
  if i+1==j:continue
  left=mask>>i&1;right=mask>>(j-1)&1
  expected=None
  if j-i==2:expected=2 if left or right else None
  if j-i==3 and left and right:expected=4
  actual=answers.get((i,j))
  assert (len(actual[0])if actual else None)==expected,(n,mask,i,j,actual)
  if actual:assert actual[1]==0
  census[str(expected)]+=1
 return len(seen),census
if __name__=='__main__':
 rows=[]
 for n in range(3,11):
  total=0;t=Counter()
  for mask in range(2**(n-1)):
   a,c=audit(n,mask);total+=a;t.update(c)
  print(n,total,t,flush=True)
  rows.append(dict(n=n,masks=2**(n-1),states=total,chords=sum(t.values()),outcomes=t))
 save('locality.json',rows)

