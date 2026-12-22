"""Generate the full sparse product, verify the presentation and GL action over GF(2)."""
from itertools import combinations
from collections import Counter
def wt(x):return bin(x).count("1")
def bits(xs):return sum(1<<x for x in xs)
def inds(x):
 while x:
  y=x&-x;yield y.bit_length()-1;x^=y
def basis(ws):
 piv={}
 for x in ws:
  while x:
   a=x.bit_length()
   if a in piv:x^=piv[a]
   else:piv[a]=x;break
 return piv
def member(x,piv):
 while x:
  a=x.bit_length()
  if a not in piv:return False
  x^=piv[a]
 return True
P=range(1,8)
planes=sorted({tuple(sorted([a,b,a^b])) for a,b in combinations(P,2)})
F=[(a,p) for p in planes for a in p]
Q=[(a,p,i) for i in range(2) for a,p in F]+[(a,(),2) for a in P]
B=[bits([Q.index((a,p,0)),Q.index((a,p,1))]) for a,p in F]+[bits(Q.index((a,p,0)) for a in p) for p in planes]+[bits([Q.index((a,p,1)),Q.index((a,(),2))]) for a,p in F]
C=[bits(j for j,(a,p,i) in enumerate(Q) if wt(a&t)%2) for t in P]
assert len(Q)==len(B)==49 and len(basis(B))==46
assert min(map(wt,C))==28 and not any(wt(x&z)%2 for x in C for z in B)
# split site 0 of Steane with a Z equality, add five Bell pairs
R=[bits(i-1 for i in P if i&j) for j in [1,2,4]]
bell=[3<<(8+2*i) for i in range(5)]
A=[x+(x%2)*128 for x in R]+[bell[0]]+[x^bell[0] for x in bell[1:]]
E=R+[129]+bell
assert len(basis(A))==8 and len(basis(E))==9
def dist(U,V):
 u=basis(U)
 for d in range(1,19):
  for idx in combinations(range(18),d):
   w=bits(idx)
   if not member(w,u) and all(wt(z&w)%2==0 for z in V):return d
print("factor distances",dist(A,E),dist(E,A))
q=len(Q);s=18;r=len(A);n=q*s+r*len(B)
X=[(a<<(s*i))|bits(s*q+r*j+t for j,z in enumerate(B) if z>>i&1) for i in range(q) for t,a in enumerate(A)]
Z=[bits(s*i+u for i in inds(z))|bits(s*q+r*j+t for t,a in enumerate(A) if a>>u&1) for j,z in enumerate(B) for u in range(s)]
for reduced in [False,True]:
 L=Z+[e<<(s*i) for i in range(q) if not reduced or Q[i][2]==0 for e in E]
 assert not any(wt(x&z)%2 for x in X for z in L)
 stats=(len(L),len(basis(X)),len(basis(L)),max(map(wt,X+L)),max(Counter(i for row in X+L for i in inds(row)).values()))
 assert stats==((1071 if reduced else 1323),392,879,8,8 if reduced else 9)
 print(n,'reduced',reduced,'Z rows, X rank, Z rank, weight, degree',stats)
def perm(w,f):return bits(f[i] for i in inds(w))
actions=set()
for i in range(1,8):
 for j in range(1,8):
  for k in range(1,8):
   if len(basis([i,j,k]))!=3:continue
   g=[(i if x&1 else 0)^(j if x&2 else 0)^(k if x&4 else 0) for x in range(8)]
   f=[Q.index((g[a],tuple(sorted(g[x] for x in p)),h)) for a,p,h in Q]
   row=[B.index(perm(w,f)) for w in B]
   assert sorted(f[:21])==list(range(21)) and len(set(row))==49
   actions.add(tuple(C.index(perm(w,f)) for w in C))
assert len(actions)==168
print("actions on seven nonzero classes",len(actions))
