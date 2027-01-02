from itertools import product
from collections import Counter
V=list(product(range(4),repeat=4));O=(0,0,0,0)
def add(a,b):return tuple((x+y)%4 for x,y in zip(a,b))
def mul(n,a):return tuple(n*x%4 for x in a)
def q(a):return (a[0]*a[2]+a[1]*a[3])%4
def B(a,b):return (q(add(a,b))-q(a)-q(b))%4
def span(*generators):
 U={O}
 for a in generators:U={add(u,mul(k,a)) for u in U for k in range(4)}
 return U
L=span((1,1,1,1),(0,0,2,2),(0,2,0,2))
M=span((0,0,1,1),(1,3,0,2))
K=L&M;S={add(a,b) for a in L for b in M}
x=(0,0,1,1);z=(0,2,0,2)
assert len(K)==8 and len(S)==32 and S=={v for v in V if all(not B(v,k) for k in K)}
assert all(q(u)%2==0 for u in S)
def f(v):
 assert B(v,z)%2==B(v,x)%2==0
 return B(v,z)//2,B(v,x)//2
def Q(v):
 a,b=f(v);return a*b
def spin(v):return q(v)//2 ^ Q(v)
assert {v for v in S if f(v)==(0,0)}==K and Counter(map(f,S))=={i:8 for i in product(range(2),repeat=2)}
assert f(x)==(1,0) and f(z)==(0,1)
for a,b in product(S,repeat=2):
 fa,fb=f(a),f(b)
 assert f(add(a,b))==tuple(i^j for i,j in zip(fa,fb))
 assert B(a,b)//2==fa[0]*fb[1]^fa[1]*fb[0]
 assert spin(add(a,b))==spin(a)^spin(b)
assert spin(x)==spin(z)==0
assert any(q(k)!=0 for k in K)
print("L,M,K,S sizes",len(L),len(M),len(K),len(S))
print("common nontrivial spin words",[k for k in sorted(K) if q(k)==2])
for a,b in product(range(2),repeat=2):
 c=lambda v:spin(v)^a*f(v)[0]^b*f(v)[1]
 vals={(f(v),q(v)//2^c(v)) for v in S}
 assert len(vals)==4
 arf=(dict(vals)[(1,0)]*dict(vals)[(0,1)])
 print("section",a,b,"q values",sorted(vals),"Arf",arf)
# A constructive annulus representation using K ≅ Z4 × Z2. 
h=(1,3,1,3);t=(0,0,2,2)
assert len(span(h,t))==8
labels={add(mul(i,h),mul(j,t)):(i,j) for i in range(4) for j in range(2)}
assert set(labels)==K
def X(k):
 i,j=labels[k];return add(mul(i,h),mul(j^1,t)),1
def Z(k):return k,(-1)**labels[k][1]
for k in K:
 a,s=X(k);b,r=Z(a);c,t0=Z(k);d,u=X(c)
 assert b==d and s*r==-t0*u and X(a)[0]==k
print("annulus model: 8 states = 4 spectator × 2 signed junction states; exact 8 basis checks")
assert sum(mul(2,v)==O for v in L)==8
assert sum(mul(2,v)==O for v in M)==4
print("torsion obstruction: L[2]=8 M[2]=4; cannot exchange full boundaries by any group automorphism")
