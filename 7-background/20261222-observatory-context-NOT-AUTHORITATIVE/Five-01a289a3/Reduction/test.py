from itertools import product,combinations
from fractions import Fraction as Q
from native import run
def rank(a,p=0):
 b={}
 for row in a:
  v=list(map(Q,row))
  for j in range(len(v)):
   x=v[j]
   if p:x=int(x)%p
   if not x:continue
   if j not in b:
    b[j]=[y/x for y in v] if not p else [int(y)*pow(x,-1,p)%p for y in v]
    break
   v=[y-x*z for y,z in zip(v,b[j])]
 return len(b)
def edges(n):return list(combinations(range(n),2))
def cut(z):return tuple(z[i]^z[j] for i,j in edges(len(z)))
def incidence(n,i,j):return [int(v==i)-int(v==j) for v in range(1,n)]
for k in range(2,8):
 a=[cut(z+(0,)) for z in product(range(2),repeat=k-1)]
 assert rank(a)==len(edges(k)) and rank(a,2)==k-1
print('field ranks 2..7 OK')
def rows(n,labels,lam):
 return [[c*t**j*x for c,t in zip(mask,lam) for x in incidence(n,u,v)] for (u,v),mask in zip(edges(n),labels) for j in range(len(set(lam)))]
a=[cut(z+(0,)) for z in product(range(2),repeat=2)][1:]
from collections import Counter
for lam in [(1,1,1),(1,2,3),(1,1,2)]:
 h=Counter(rank(rows(3,z,lam)) for z in product(a,repeat=3));print(lam,h)
 assert max(h)=={(1,1,1):3,(1,2,3):6,(1,1,2):5}[lam]
# Six vertices. Round-robin decomposition into three edge-disjoint Hamilton paths.
n=6
L={}
for j in range(3):
 path=[(j+x)%6 for x in [0,-1,1,-2,2,-3]]
 for u,v in zip(path,path[1:]):L[tuple(sorted((u,v)))]=a[j]
m=rows(n,[L[e] for e in edges(n)],(1,1,1))
print('six sites',rank(m),rank(m,2))
assert (rank(m),rank(m,2))==(15,10)
def protocol(s):
 words=[w+(sum(w)%2,0) for w in product(range(2),repeat=s-2)]
 masks=[cut(tuple(w[i]^w[j] for w in words)) for i,j in edges(s)]
 ds=[min(sum(a*b[e] for a,b in zip(cut(x+(0,)),masks)) for x in product(range(2),repeat=s-1) if any(x)) for e in range(len(masks[0]))]
 assert min(ds)==2
 return masks
for s in [4,6,8]:print('robust',s,len(protocol(s)[0]))
masks=[[m[i] for i in (0,1,3)] for m in protocol(4)]
z=list(product(range(8),repeat=3))
def reply(x):
 x=(0,)+x
 return [(x[i]^x[j]) & sum(v<<b for b,v in enumerate(m)) for (i,j),m in zip(edges(4),masks)]
rec=[reply(x) for x in z]
dist=Counter(sum(t!=0 for t in r) for r in rec)
assert min(d for d in dist if d)==2 and dist[0]==1
print('weights',dist)
samples=[list(e) for d in range(3) for e in combinations(range(6),d)]
A=[[[v for j,v in enumerate(r) if j not in e] for r in rec] for e in samples]
for i in range(0,len(A),4):
 R=run('loss'+str(i),[('finite',dict(records=b,targets=list(range(len(b))),actions=[list(range(len(b)))])) for b in A[i:i+4]])
 for j,q in enumerate(R):assert q['memory']['states']==len(set(map(tuple,A[i+j])))
print('states by erased meetings',[(e,len(set(map(tuple,b)))) for e,b in zip(samples,A)])
