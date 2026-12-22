from itertools import permutations
from fractions import Fraction as F
from native import run
def plus(i,a,y):return y if i==a else 1-y
def likelihood(x):
 return [3**(e-min(x)) for e in x]
def raw(L,j,r):return (r+2)*L[j]-sum(L)
def test(N):
 r=2*3**N-1;P={(0,0,0)};count=0
 for t in range(N+1):
  Q=set()
  for x in P:
   L=likelihood(x)
   b=[raw(L,j,r) for j in range(3)]
   assert min(b)>=0 and (t==N or min(b)>0)
   assert [sum((r if i==j else 1)*b[j] for j in range(3)) for i in range(3)]==[(r+2)*(r-1)*p for p in L]
   count+=1
   if t==N:continue
   for a in range(3):
    c=[[L[i]*3**plus(i,a,y) for i in range(3)] for y in [0,1]]
    for j in range(3):
     vals=[raw(v,j,r) for v in c]
     assert min(vals)>=0 and sum(vals)==4*b[j]
    for y in [0,1]:
     v=[x[i]+plus(i,a,y) for i in range(3)]
     Q.add(tuple(u-min(v) for u in v))
  P=Q
 print(N,3**N,r,3*(2*N+1)**2,count)
def permtest(n):
 m=2*n+1
 states=[(j,u,v) for j in range(3) for u in range(m) for v in range(m)]
 for a in range(3):
  for y in [0,1]:
   for p in permutations(range(3)):
    U=set()
    for j,u,v in states:
     q=[0]*3
     for i,e in enumerate((u,v,0)):q[p[i]]=e+plus(i,a,y)
     U.add((p[j],(q[0]-q[2])%m,(q[1]-q[2])%m))
    assert len(U)==len(states)
 print('permutations',n,len(states),36)
def materialize(n):
 # Sum actual paths on all latent registers for all adaptive-prefix nodes.
 r=2*3**n-1;seen=0
 def step(d,L,J):
  nonlocal seen
  seen+=1
  assert [sum(J[i]) for i in range(3)]==L
  if d==n:return
  for a in range(3):
   for y in [0,1]:
    H=[L[i]*F(3**plus(i,a,y),4) for i in range(3)]
    w=[raw(H,j,r)/raw(L,j,r) for j in range(3)]
    step(d+1,H,[[v*w[j] for j,v in enumerate(row)] for row in J])
 step(0,[F(1)]*3,[[F(r if i==j else 1,r+2) for j in range(3)] for i in range(3)])
 print('word prefixes',n,seen)
if __name__=='__main__':
 for n in [1,2,3,4,5,6,7,10,16,20]:test(n)
 permtest(7)
 materialize(5)
