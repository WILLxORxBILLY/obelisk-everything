"""Construct exact signed Bernstein certificate over the closed cube."""
import sympy as s
from math import comb,lcm
from itertools import product
from pathlib import Path
from fractions import Fraction as F
from sys import argv
import json
assert __debug__
G=json.loads(Path('grams.json').read_text())
assert len(G)==5
for j,H in enumerate(G):
 H=s.Matrix(H)
 assert H.shape==(4,4) and H==H.T
 d=[H[:i,:i].det() for i in range(1,5)]
 assert min(d)>0
 print('Gram',j,*d)
x,y,t=s.symbols('x y t')
m=2*t-1
u=lambda z:s.Matrix([(2*z-1)**j for j in range(4)])
g=(1-x*x)*(1-y*y)
lower=s.Rational(13,10)*x*x*y*y+s.Rational(9,10)*x*y*m+s.Rational(1,125)
for j,H in enumerate(G):lower+=((u(x).T*s.Matrix(H)*u(y))[0]*s.legendre(j,m))/10**6
raw=s.Rational(7,50)*g-lower
D=(3,3,4)
T=list(product(*(range(k+1) for k in D)))
def coeff(p):
 c=s.Poly(p,x,y,t).as_dict()
 assert set(c)<=set(T)
 w=[sum(v*s.prod(s.Rational(comb(a,i),comb(d,i)) for a,i,d in zip(a0,b,D))
           for b,v in c.items() if all(i<=a for a,i in zip(a0,b))) for a0 in T]
 return w
A=coeff(raw);B=coeff(raw+(x*y+m)**2-g)
L=lcm(*(int(v.q) for v in A+B))
A,B=([int(v*L) for v in arr] for arr in (A,B))
print('scale',L,'bounds',min(A+B),max(A+B))
def kernels(j):
 p=D[j]
 for U in T:
  for side in range(2):
   l,h=(0,U[j]) if side==0 else (U[j],p)
   yield side,[(T.index(U[:j]+(i,)+U[j+1:]),comb(h-l,i-l)*2**(4-h+l)) for i in range(l,h+1)]
coeffs=[list(kernels(j)) for j in range(3)]
def halves(arr,j):
 a,b=[],[]
 for side,L in coeffs[j]:
  (a,b)[side].append(sum(arr[k]*q for k,q in L)//16)
 return a,b
def blend(A,B):
 lo,hi=0,1024
 for a,b in zip(A,B):
  if max(a,b)<0:return None
  if a<0:lo=max(lo,(-1024*a+b-a-1)//(b-a))
  elif b<0:hi=min(hi,1024*a//(a-b))
  if hi<lo:return None
 v=(hi+lo)//2
 if lo==0:v=0
 if hi==1024:v=1024
 margin=min((1024-v)*a+v*b for a,b in zip(A,B))
 assert margin>=0
 return v,margin
cells=[]
def go(A,B,path):
 w=blend(A,B)
 if w is not None:
  cells.append((path,*w));return
 if len(path)>48:
  raise ArithmeticError(path)
 j=len(path)%3
 for i,(a,b) in enumerate(zip(halves(A,j),halves(B,j))):go(a,b,path+str(i))
go(A,B,'')
print('closed leaves',len(cells),'max depth',max(len(i[0]) for i in cells),'least numerator',min(i[-1] for i in cells))
body='binary_path,weight_1024,numerator\n'+''.join(f'{a},{b},{c}\n' for a,b,c in cells)
if argv[1:]==['--build']:Path('cells.csv').write_text(body)
assert Path('cells.csv').read_text()==body
