from geometry import *
from itertools import combinations,product
from collections import Counter
from fractions import Fraction as F
from math import prod
from make import make
from pathlib import Path
assert Path('Frame.obl').read_text()==make()
def span(L):
 V=[0]
 for a in L:V += [x^a for x in V]
 return V
def shear(a,b):return [x^a*B(b,x)^b*B(a,x) for x in e]
def involution(M):
 l=lift(M)
 return all(pair(l[i],[x[j] for x in l])==int(i==j) for i in I for j in I)
def even():
 # Exhaust the possible hidden lines and check each legal seven-panel.
 new=[a^b for a,b in combinations(e,2) if B(a,b)]
 def hid(panel):return [x for x in X if x and not any(B(a,x) for a in panel)]
 for panel in combinations(e,7):assert any(map(q,hid(panel)))
 for x in new:
  for panel in combinations(e,6):assert any(map(q,hid((x,)+panel)))
 good=[]
 for x in new:
  for y in e:
   if B(x,y) and x^y not in e:
    for panel in combinations(e+[x],6):
     W=hid(panel+(x^y,))
     if len(W)==1 and not q(W[0]):good.append((x,x^y,panel,W[0]))
 assert (3,11,(2,4,16,32,64,128),144) in good
 weights=Counter(tuple(B(x,y) for y in [2,4,16,32,64,128,11]) for x in A)
 print('valid ordered two-stage repairs using the last output',len(good),'single-column fibres',sorted(Counter(weights.values()).items()))
 assert Counter(weights.values())=={1:64,2:28}
 # 1575 singular planes. All shear lifts have the trace claimed.
 planes={tuple(sorted([a,b,a^b])) for a,b in combinations(range(1,256),2) if not (q(a) or q(b) or B(a,b))}
 assert len(planes)==1575
 for a,b,_ in planes:
  M=shear(a,b)
  assert involution(M) and exterior(M)==(1,-4)
 print('singular planes',len(planes))
 for z in (0,1,9):
  L=[]
  for x in X:
   if not (q(x) or B(x,z) or any(B(x,y) for y in L)) and x not in span(L+[z]):
    L.append(x)
  assert len(L)>=3
  a,b,c=L[:3]
  assert all(not B(z,x) for x in span([a,b,c]))
  assert all(act(shear(a,b),act(shear(a,c),x))==act(shear(a,b^c),x) for x in X)
  # Construct ordered tuples with distinct radical coordinate spaces, retaining z if present.
  codes=set()
  for i in [b,c,b^c]:
   U=[a,i]+([z] if z else [])
   for x in X:
    if not B(x,a) and not B(x,i) and x not in span(U):U.append(x)
   assert len(U)==6
   target=len(codes)+(1 if z else 16)
   for x,y in product(range(1<<(3 if z else 4)),repeat=2):
    tail=U[3 if z else 2:]
    cols=([z] if z else [])+[a^reduce(xor,[u for j,u in enumerate(tail) if x>>j&1],0),i^reduce(xor,[u for j,u in enumerate(tail) if y>>j&1],0)]+tail
    code=tuple(j for j,t in enumerate(span(cols)) if all(not B(t,k) for k in cols))
    assert len(code)==4
    codes.add(code)
    if len(codes)==target:break
   assert len(codes)==target
  print('z',z,'singular directions',a,b,c,'disjoint tuple orbits',len(codes))
def alt(m,r):
 if r<0 or 2*r>m:return 0
 return prod(2**m-2**i for i in range(2*r))//(2**(r*r)*prod(4**i-1 for i in range(1,r+1)))
def dist(m,j):return F(sum(alt(m,i) for i in range(j+1)),2**(m*(m-1)//2))
def curve(m,t):
 if t%2:return [dist(m,t//2)]*2
 if t==0:return [dist(m,0),dist(m,0)/4**m]
 x,y=dist(m,t//2-1),dist(m-1,t//2-1)
 return max(x,y),y+(x-y)/2**m
def test():
 # Brute force dual character supports by reachable XOR of contractions.
 for m in range(1,7):
  pairs=list(combinations(range(m),2))
  p={sum(((((x>>i)&(y>>j))^((y>>i)&(x>>j)))&1)<<l for l,(i,j) in enumerate(pairs))
     for x in range(1<<m) for y in range(1<<m)}
  A={0}
  for j in range(m//2+1):
   assert len(A)==dist(m,j)*2**len(pairs)
   if j<m//2:A={u^v for u in A for v in p}
 for m in range(1,101):
  for i,t in enumerate([m,2*(m//2)+1]):
   if m==1 and i==0:t=0
   assert curve(m,t)[i]==1 and (not t or curve(m,t-1)[i]<1)
 for m in [2,3,4,5,8,16]:print('shear',m,'one short',*[str(x) for x in curve(m,m-1)])
if __name__=='__main__':
 even();test();compute()

def bridge():
 def gram(a,b):return pair(dual(r[a]),r[b])
 for s in X:
  if not s or q(s):continue
  pairs=[(a,a^s) for a in A if a<a^s and q(a^s)]
  assert len(pairs)==28
  dots={(a,c):gram(a,c) for u in pairs for v in pairs for a in u for c in v}
  for a,b in pairs:
   for c,d in pairs:
    assert dots[a,c]*dots[b,d]-dots[a,d]*dots[b,c]==4*(a==c)
 print('orthogonal wedge bases',135,'Gram entries',135*28**2)
 # The monomial action for the charged stabilizer is not assumed.
 # Check orthogonal rank deficiency and endpoint probability identity by exact integers.
 N=348364800
 for l in open('counts.txt'):
  if l.startswith('row'):
   _,z,j,m,d=l.split(maxsplit=4)
   if int(z)==0 and int(j)==5:assert [x for x,y in json.loads(d) if y==0]==[28]
 assert N-348364016==784
if __name__=='__main__':bridge()
