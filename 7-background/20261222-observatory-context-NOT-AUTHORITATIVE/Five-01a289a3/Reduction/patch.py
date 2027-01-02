from itertools import combinations
from math import comb
def rank(rows):
 basis={}
 for row in rows:
  a=list(row)
  for j in range(len(a)):
   if not a[j]:continue
   if j not in basis:
    basis[j]=a
    break
   b=basis[j]
   a=[(x*b[j]-y*a[j])%1009 for x,y in zip(a,b)]
 return len(basis)
for n in range(2,9):
 for p in range(2,n+1):
  cols=[i for i in range(1<<n) if 2<=bin(i).count('1')<=p]
  a=[[int(0<(i&j)<j) for j in cols] for i in range(1<<(n-1))]
  r=rank(a)
  assert r==sum(comb(n,t) for t in range(2,p+1,2))
  print(n,p,r,len(cols)-r)
A={7:2,3:1,9:1,10:1}
B={11:2,3:1,5:1,6:1}
def F(d,i):return sum(w for s,w in d.items() if s&i==s)
def L(d,i):return F(d,15)-F(d,i)-F(d,15-i)
for i in range(16):
 assert L(A,i)==L(B,i)
 print(i,F(A,i),F(B,i),L(A,i))
assert F(A,5)==0 and F(B,5)==1
