"""Independent check by collecting monomials, then enumerating affine function values."""
from collections import defaultdict,Counter
from itertools import product,combinations
from functools import reduce
from operator import xor
import json
def collect(L):
 n=len(L[0]);R=range(n)
 rows=defaultdict(list);dot=defaultdict(list)
 for a,b,c in product(R,repeat=3):
  r=L[0][a]^L[1][b]^L[2][c]
  rows[r].append((a,b,c))
  dot[r,c].append((a,b,c))
 f=defaultdict(list)
 for g,table in enumerate((rows,dot)):
  for group in table.values():
   for x,y in combinations(group,2):
    key=tuple(tuple(sorted(p))for p in zip(x,y))if not g else tuple(sorted((x[:2],y[:2])))
    f[g,key].append((x,y))
 return list(f.values())
# A C B in the quaternion group. Left and right regular actions give 16 orthogonal matrices.
def s(i,j):return int(i!=0 and j!=0 and (i==j or j!=1+i%3))
def quat(x):
 a,b,c=x
 return s(a,c)^s(a^c,b)
p=collect([range(4)]*3)
assert p and all(sum((-1)**(quat(i)^quat(j)) for i,j in w)==0 for w in p)
assert any(sum((-1)**((quat(i)^(i==(0,0,0)))^(quat(j)^(j==(0,0,0))))for i,j in w)!=0 for w in p)
print('Quaternion instance',len(p),'equations: pass. Single sign reversal: fail.')
def verify(C):
 def space(u):return sorted({reduce(xor,x,0)for x in product(*[(0,i)for i in u])})
 L=list(map(space,(C['X'],C['Y'],C['Z'])))
 tests=collect(L)
 # No input gauge fixing. Eliminate directly on pair XORs.
 def atom(x):return 2<<(64*x[0]+8*x[1]+x[2])
 forms=[[atom(i)|atom(j) for i,j in w]for w in tests]
 piv={}
 def norm(x):
  for i in sorted(piv,reverse=True):
   if x&(1<<i):x^=piv[i]
  return x
 for w in forms:
  v=norm(reduce(xor,w,len(w)//2%2))
  if v:
   assert v>1
   piv[v.bit_length()-1]=v
 # Each row only tests differences up to overall complement.
 uniq=set()
 for w in forms:
  if len(w)==2:continue
  z=[norm(v) for v in w]
  uniq.add(min(tuple(sorted(v^i for i in z))for v in z))
 basis={};live=[1]
 def encode(x):
  v=x&1;x-=v
  while x:
   j=(x&-x)
   if j not in basis:basis[j]=(x,2<<len(basis))
   w,f=basis[j];v^=f;x^=w
  return v
 todo=sorted(uniq,key=lambda w:(-len(w),w))
 for length in [8,4]:
  chk=[w for w in todo if len(w)==length]
  # Order by smallest next increase in test rank, retaining both values for each new pivot.
  while chk:
   def cost(w):
    return sum(1 for v in w if v>=2 and ((v&~1)&-(v&~1)) not in basis)
   w=min(chk,key=cost);chk.remove(w)
   n=len(basis);mask=list(map(encode,w))
   for k in range(n,len(basis)): live+=[x+(2<<k)for x in live]
   live=[x for x in live if sum((x&m).bit_count()%2 for m in mask)==length//2]
   if not live:
    print('Direct monomial replay',C['Z'],Counter(map(len,tests)),'empty at rank',len(basis))
    return
   assert len(live)<400000
  if length==8:assert len(live)==C['balSurvive']
 raise AssertionError
for c in json.load(open('data/signs.json')):verify(c)
