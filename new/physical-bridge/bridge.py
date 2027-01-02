"""Realize the case algebra on one minimal left ideal. All ranks below are lower bounds over Q."""
from source import *
import numpy as np
import sympy as sp
from collections import deque,Counter
src=json.loads((data/'input.json').read_text())
q=src['q']
rows=src['rows']
B=lambda x,y:p(reduce(xor,[r for a,r in zip(E,rows) if x&a],0)&y)
def cross(a,b):return sum((b&((1<<i)-1)).bit_count() for i in range(10) if a>>i&1)%2
C=[[cross(a,b) for b in M] for a in M]
assert all(C[x][x]==q[x] and all(C[x][y]^C[y][x]==B(x,y) for y in V) for x in V)
D=[m for m in range(1,1023) if all(not p(m&a) for a in M)]
blocks=[[x for x in V if M[x].bit_count()==4 and not M[x]&~d] for d in D]
assert D==[481,542] and list(map(len,blocks))==[5,5]
L=sum(blocks,[])
Z=[x for x in V if x and not q[x]]
seed={0:0}
for a,b in list(zip(*blocks))[:4]:
 x=a^b
 assert not q[x] and all(not B(x,y) for y in seed)
 seed.update({y^x:s^C[y][x] for y,s in seed.items()})
assert len(seed)==16
def canonical(y):return min(y^x for x in seed)
reps=sorted(set(map(canonical,V)))
J=np.zeros((256,16,16),np.int64)
for i,u in enumerate(reps):
 for a in V:
  y=u^a;v=canonical(y)
  J[a,reps.index(v),i]=(-1)**(C[a][u]^C[v][y^v]^seed[y^v])
for a in V:
 assert np.array_equal(J[a]@J,np.array([(-1)**s for s in C[a]])[:,None,None]*J[[a^x for x in V]])
 assert np.array_equal(J[a].T,(-1)**q[a]*J[a])
flat=J.reshape(256,256)
assert np.array_equal(flat@flat.T,16*np.eye(256))
assert not q[255] and all(q[a] and B(255,a) for a in E)
assert sum(not B(255,g) for g in L)==6
I=sp.eye(16)
def bank(group):return sp.Matrix(J[list(group)].sum(0))
def cay(K):
 assert K.T==-K
 return (2*I-K).inv()*(2*I+K)
def plans():
 routes={k:[g for g in it.combinations(E,k) if sum(B(a,b) for a,b in it.combinations(g,2))==1] for k in [2,3]}
 for a in routes[2]:
  for b in routes[3]:
   c=tuple(x for x in E if x not in a+b)
   if c in routes[3]:yield (a,b,c)
def route(plan):
 U=I
 for g in plan:U=cay(bank(g))*U
 assert U.T*U==I
 return U
P=1000003
assert sp.isprime(P)
def modular(U):
 return np.array([[int(x.p)*pow(int(x.q),-1,P)%P for x in row] for row in U.tolist()],np.int64)
def read(U,n=14):
 T=modular(U);W=J[L]
 for j in range(n):
  yield W.reshape(10,256)@flat[Z].T%P*pow(16,-1,P)%P
  W=(T.T@W%P)@T%P
def ranks(arrays):
 piv={}
 for A in arrays:
  for v in A:
   for h,b in piv.items():
    if v[h]:v=(v-v[h]*b)%P
   if v.any():
    h=int(np.flatnonzero(v)[0])
    piv[h]=v*pow(int(v[h]),-1,P)%P
  yield len(piv)
def signed():
 start=tuple(sorted(seed.items()))
 Q=deque([start]);seen={start:0}
 while Q:
  t=Q.popleft()
  for a in E:
   u=tuple(sorted((x^a,s^C[a][x]) if C[a][x]^C[x][a] else (x,s) for x,s in t))
   if u not in seen:seen[u]=len(seen);Q.append(u)
 mat=np.zeros((len(seen),256),np.int64)
 for t,i in seen.items():
  for x,s in t:mat[i,x]=(-1)**s
 assert len(seen)==4320
 return mat[:,Z]
def stats(U):
 A=list(read(U))
 return list(ranks(A)),list(ranks(np.diff(A,axis=0)))
