import itertools as it
from bridge import write
class GF:
 def __init__(s,n):s.B={};s.n=n
 def add(s,v):
  while v>=2:
   j=v.bit_length()-1
   if j not in s.B:s.B[j]=v;return
   v^=s.B[j]
  if v:raise ValueError
 def free(s):
  d=[1];l=1
  for i in range(1,s.n+1):
   if i in s.B:
    v=s.B[i]^(1<<i);x=0
    while v:
     p=v&-v;x^=d[p.bit_length()-1];v^=p
    d.append(x)
   else:d.append(1<<l);l+=1
  print('free',l-1)
  return d[1:]
def span(vec):
 b=[0]
 for v in vec:b+=[v^a for a in b]
 return b
def solve(X,Y,Z):
 A,B,C=map(span,(X,Y,Z));M=len(A);N=len(B);L=len(C)
 n=M*N*L
 v=GF(n);edges=[];bal=[]
 def bit(p):return 2<<p
 # Set the three coordinate axes to positive by local sign gauges.
 for i in [*range(1,M),*(j*M for j in range(1,N)),*(k*M*N for k in range(1,L)),0]:v.add(bit(i))
 for a,b,c in it.product(range(M),range(N),range(L)):
  if A[a]^B[b]^C[c] or not (a|b|c):continue
  s=[i for i in [a,b*M,c*M*N] if i]
  assert len(s)>1
  group=span(s);t=group[-1]
  for i in range(n):
   if any((i^(d&-d))<i for d in s):continue
   v.add(sum(bit(i^d)for d in group)^int(len(s)==2))
   if len(s)==3:edges.append([(i^d,i^d^t) for d in group[:4]])
  if not c:
   for i in range(M*N):
    if i<i^t:
     row=[(i+k*M*N,(i^t)+k*M*N)for k in range(L)]
     bal.append(row)
     v.add(sum(bit(x)+bit(y) for x,y in row))
 print('eq',n,len(v.B),len(bal),len(edges));d=v.free()
 def clauses(L):
  out=set()
  for e in L:
   z=[d[i]^d[j]for i,j in e];w=tuple(sorted([x^z[0]for x in z]))
   if all(i<2 for i in w):
    assert sum(w)*2==len(w)
   else:out.add(w)
  print('reduced',len(out),{len(set(x))for x in out})
  return out
 return d,clauses(bal),clauses(edges)
class Map:
 def __init__(s):s.m={}
 def assign(s,x):
  d=0
  while x>1:
   i=x.bit_length()
   if i not in s.m:s.m[i]=(x,2<<len(s.m))
   h,v=s.m[i];x^=h;d^=v
  return x^d
 def __call__(s,M):return [[s.assign(v) for v in row] for row in sorted(M)]
import numpy as np
# Bit zero always evaluates to 1. Each new pivot is an independent test.
def inspect(case):
 X,Y,Z=case
 d,b,e=solve(X,Y,Z)
 t=Map()
 W=t(b);n=len(t.m);E=t(e);m=len(t.m)
 rows=sorted([sorted(w,key=int.bit_length) for w in E],key=lambda w:w[-1].bit_length())
 assert all(len(w)==8 for w in W) and all(len(w)==4 for w in E)
 assert n<=22 and m<=60
 vals=1+2*np.arange(1<<n,dtype=np.int64)
 def bit(v):return np.bitwise_count(vals & v)%2
 for w in W:vals=vals[sum(bit(v) for v in w)==4]
 survivors=len(vals);counts=[]
 for k in range(n,m+1):
  if k>n:vals=np.concatenate([vals,vals+(1<<k)])
  for w in rows:
   if max(n,w[-1].bit_length()-1)!=k:continue
   assert w[0]==0 and w[3]==w[1]^w[2]
   vals=vals[sum(bit(v) for v in w)==2]
   if not len(vals):break
  counts.append(len(vals))
  if not len(vals):break
 assert len(vals)==0
 print('PASS',case,'balance',n,survivors,'of rank',m,'cubes',counts)
 return dict(X=X,Y=Y,Z=Z,free=max(d).bit_length()-1,balRank=n,balSurvive=survivors,rank=m,counts=counts,
             balance=len(W),cubes=len(rows))
x=[1,2,4]
cases=[(x,[1,2,8],v)for v in ([1,4,8],x,[1,2,12])]+[(x,x,x)]
write('signs',[inspect(c)for c in cases])
