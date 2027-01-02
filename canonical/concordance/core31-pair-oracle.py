from itertools import combinations
from random import Random
def p(x):return x.bit_count()&1
def mv(rows,x):return sum(p(r&x)<<i for i,r in enumerate(rows))
def bil(rows,x,y):return p(mv(rows,x)&y)
def pivots(rows,n):
 out={}
 for r in rows:
  while r:
   i=r.bit_length()-1
   if i in out:r^=out[i]
   else:out[i]=r;break
 return out
def null(rows,n):
 piv=pivots(rows,n);out=[]
 for j in range(n):
  if j in piv:continue
  x=1<<j
  for i in sorted(piv):
   if p(piv[i]&x):x^=1<<i
  assert all(not p(x&r) for r in rows)
  out.append(x)
 return out
def extend(a,b,n):
 a=a[:]
 for x in b:
  if len(pivots(a+[x],n))>len(a):a.append(x)
 return a
def lin(xs,w):
 v=0
 for i,x in enumerate(xs):
  if w>>i&1:v^=x
 return v
def restrict(rows,basis):
 return [sum(bil(rows,x,y)<<j for j,y in enumerate(basis)) for x in basis]
def solve(rows,y,n):
 # unique solution via row elimination including RHS bit
 a=[r|((y>>i&1)<<n) for i,r in enumerate(rows)]
 piv=pivots([r&((1<<n)-1) for r in a],n)
 assert len(piv)==n
 for i in range(n):
  j=next(j for j in range(i,n) if a[j]>>i&1)
  a[i],a[j]=a[j],a[i]
  for j in range(n):
   if j!=i and a[j]>>i&1:a[j]^=a[i]
 return sum((r>>n&1)<<i for i,r in enumerate(a))
def common(A,B):
 n=len(A)
 if not n:return []
 rad=null(A,n)
 if rad:
  L=[rad[0]];perp=null([mv(B,L[0])],n)
 else:
  L=[];x=1
  while len(pivots(L+[x],n))>len(L):
   L.append(x);x=solve(A,mv(B,x),n)
  perp=null([mv(A,x) for x in L],n)
 base=extend(L,perp,n); assert len(base)==len(perp)
 assert all(not bil(R,x,y) for R in (A,B) for x in L for y in base)
 tail=base[len(L):]
 sub=common(restrict(A,tail),restrict(B,tail))
 out=L+[lin(tail,y) for y in sub]
 assert len(out)>=(n+1)//2
 assert all(not bil(R,x,y) for R in (A,B) for x in out for y in out)
 return out[:(n+1)//2]
def alt(n,k):
 rows=[0]*n
 for h,(i,j) in enumerate(combinations(range(n),2)):
  if k>>h&1:rows[i]|=1<<j;rows[j]|=1<<i
 return rows
def dual_decompose(A,B,n):
 L=common(A,B);X=null(L,n);basis=extend(X,[1<<i for i in range(n)],n)
 dual=[1<<i for i in range(n)]
 # transform bivector coefficients to basis X via inverse rows; dual basis satisfies dot products
 dual=[solve(basis,1<<i,n) for i in range(n)]
 def ylist(rows):
  T=restrict(rows,dual)
  assert all(not T[i]>>j&1 for i in range(len(X),n) for j in range(len(X),n))
  Y=[lin(basis,sum((T[i]>>j&1)<<j for j in range(i+1,n))) for i in range(len(X))]
  reconstructed=[0]*n
  for x,y in zip(X,Y):
   for i in range(n):
    if x>>i&1:reconstructed[i]^=y
    if y>>i&1:reconstructed[i]^=x
  assert reconstructed==rows
  return Y
 return X,ylist(A),ylist(B)
def main():
 for n in (2,4):
  N=1<<(n*(n-1)//2)
  for a in range(N):
   for b in range(N):
    if n%2==0:dual_decompose(alt(n,a),alt(n,b),n)
  print('exhaustive',n,N*N)
 rng=Random(20270102)
 for n in (6,8,16):
  for k in range(256):dual_decompose(alt(n,rng.getrandbits(n*(n-1)//2)),alt(n,rng.getrandbits(n*(n-1)//2)),n)
  print('seeded',n,256)
 # A and A+J invertible, with 8x8 cross block repeated [[0,1],[1,1]]
 n=16;A=[0]*n;J=[0]*n
 for i in range(8):
  J[i]=1<<(i+8);J[i+8]=1<<i
  cols=[i+1] if i%2==0 else [i-1,i]
  for j in cols:A[i]|=1<<(j+8);A[j+8]|=1<<i
 assert len(pivots(A,n))==len(pivots([a^j for a,j in zip(A,J)],n))==16
 print('both coset representatives rank 16',A,[a^j for a,j in zip(A,J)])
if __name__=='__main__':main()
