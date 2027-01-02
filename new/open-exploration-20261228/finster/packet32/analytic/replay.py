"""Independent grid interpolation + exact Bernstein restriction. No Sympy."""
from fractions import Fraction as F
from itertools import permutations,product
from math import comb
import csv,json
from pathlib import Path
assert __debug__
G=json.loads(Path('grams.json').read_text())
for H in G:
 assert [[H[j][i] for j in range(4)] for i in range(4)]==H
 for j in range(1,5):
  d=0
  for p in permutations(range(j)):
   v=(-1)**sum(x>y for i,x in enumerate(p) for y in p[i+1:])
   for i in range(j):v*=H[i][p[i]]
   d+=v
  assert d>0
def val(x,y,t):
 m=2*t-1
 w=[1,m,(3*m*m-1)/2,(5*m*m*m-3*m)/2,(35*m**4-30*m**2+3)/8]
 f=F(7,50)*(1-x*x)*(1-y*y)-F(13,10)*x*x*y*y-F(9,10)*x*y*m-F(1,125)
 for h,a in zip(G,w):
  f-=a*sum(h[i][j]*(2*x-1)**i*(2*y-1)**j for i in range(4) for j in range(4))/10**6
 return f,f+(x*y+m)**2-(1-x*x)*(1-y*y)
D=(3,3,4)
T=list(product(*(range(d+1) for d in D)))
def matrix(d):
 A=[[comb(d,j)*i**j*(d-i)**(d-j) for j in range(d+1)]+[int(i==j)*d**d for j in range(d+1)] for i in range(d+1)]
 for j in range(d+1):
  Q=[F(x,A[j][j]) for x in A[j]]
  for i in range(d+1):
   if i!=j:A[i]=[x-A[i][j]*y for x,y in zip(A[i],Q)]
  A[j]=Q
 return [a[d+1:] for a in A]
def transform(z,j,M):
 return {u:sum(w*z[u[:j]+(i,)+u[j+1:]] for i,w in enumerate(M[u[j]])) for u in T}
V={u:val(*(F(i,d) for i,d in zip(u,D))) for u in T}
def interpolate(which):
 z={u:v[which]*18_000_000 for u,v in V.items()}
 for j,d in enumerate(D):z=transform(z,j,matrix(d))
 assert all(q.denominator==1 for q in z.values())
 return {u:int(v) for u,v in z.items()}
A=interpolate(0);B=interpolate(1)
def restrict(g,j,side):
 # blossom rows for [0,1/2] or [1/2,1]
 d=D[j]
 M=[[0]*(d+1) for i in range(d+1)]
 for i in range(d+1):
  p=i if side==0 else d-i
  off=0 if side==0 else i
  for n in range(p+1):M[i][n+off]=comb(p,n)*2**(d-p)
 return {u:w//(2**d) for u,w in transform(g,j,M).items()}
with open('cells.csv') as f:entries=list(csv.DictReader(f))
def test(table):
 if len(table)!=len(entries):return False
 stack=[('',A,B)]
 for row in table:
  path=row['binary_path'];n=int(row['weight_1024'])
  if not (0<=n<=1024 and stack):return False
  word,a,b=stack.pop()
  if not path.startswith(word):return False
  while word!=path:
   j=len(word)%3
   stack.append((word+'1',restrict(a,j,1),restrict(b,j,1)))
   word+='0'
   if not path.startswith(word):return False
   a,b=restrict(a,j,0),restrict(b,j,0)
  v=min((1024-n)*a[u]+n*b[u] for u in T)
  if v<0 or v!=int(row['numerator']):return False
 return not stack
assert test(entries)
for key,change in [('weight_1024',1025),('binary_path','01'),('numerator',-1)]:
 bad=[{**entries[0],key:change}]+entries[1:]
 assert not test(bad)
assert not test(entries[:-1])
print('exact interpolation, full closed coverage and signed controls PASS',len(entries))
# Price extension algebra.
assert F(2)*F('.9')-F('.9')**2/2==F('1.395')
assert 6*F('1.3')*F('1.75')>F('2.79')**2
assert 1/F('.002')+1/F('.00125')<1/F('.00075')
assert F(2)*F('1.3')<F('2.79')
assert F('.14')*(1+0)**2<F('1.3')
assert F(8)*F('1.58')*56<708
assert 2*708**2<1002**2
print('sector transfer, both moment gains and perturbation constants PASS')
