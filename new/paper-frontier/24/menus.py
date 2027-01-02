"""Delayed linear-menu frontier. Exact rational panels and a numeric eigencheck."""
from fractions import Fraction as Q
from math import comb
import numpy as np, json
from pathlib import Path
assert __debug__
def read():
 d={}
 for line in Path('../23/counts.txt').read_text().splitlines():
  if line.startswith('row'):
   _,z,j,m,_=line.split(maxsplit=4);d[int(z),int(j)]=Q(int(m),{0:348364800,1:2903040,9:2580480}[int(z)])
 return d
def run():
 d=read()
 delta=1-d[0,5];assert delta==Q(784,348364800) and d[1,5]==d[9,5]==1
 h=256;specs=[]
 # Charged vs singular single bit, optimized individually
 G=[22,41,73,134,97,146,148,104]
 def q(a):return (a.bit_count()+sum((i&(2**j-1)&a).bit_count() for j,i in enumerate(G) if a>>j&1))%2
 for j in range(6):
  s=[d[0 if not a else 1 if q(a) else 9,j] for a in range(h)]
  opt=[max((s[a]+s[a^u])/2 for a in range(h)) for u in [1,9]]
  print('calls',2*j+2,'one bit charged / singular',*opt)
 for r in range(9):
  k=2**r;v=Q(h-1,h);p=1-Q(k-1,k*(h-1))
  # Complete menu family. Average operator has diagonal 1/k and constant off-diagonal.
  b=Q(k-1,k*(h-1))
  tr=(1-delta)/k+p
  det=(1-delta)*(p/k-(h-1)*b*b)
  def lam():return (float(tr)+max(0,float(tr*tr-4*det))**.5)/2
  print('rank',r,'certain grade',p,'tradeoff (numeric)',format(lam(),'.14g'))
  specs.append([r,p.numerator,p.denominator,lam()])
  assert p==Q(1,k)+(h-2)*b and (r!=8 or p==v)
  if r==8:assert abs(lam()-float(1-delta/h))<1e-13
 # Independent fixed representative single-bit translations as permutation matrices.
 # Columns index sign character labels 1..255. Zero is punctured.
 out=[]
 for n in range(1,9):
  m=2**n
  A=np.zeros((m-1,m-1))
  for i in range(1,m):
   for j in range(n):
    x=i^(1<<j)
    if x:A[i-1,x-1]=1
  K=(np.eye(m-1)+A/n)/2
  H=np.zeros((n,n),dtype=np.int64)
  for i in range(n):
   if i:H[i,i-1]=i+1
   if i+1<n:H[i,i+1]=n-i-1
  # Characteristic polynomial det(tI-H), low coefficient first.
  p=[1];a=[0]
  for i in range(n):
   b=[0]+p[:]
   for j,x in enumerate(a):b[j]-=(i+1)*(n-i)*x
   a,p=p,b
  y=np.linalg.eigvalsh(K)[-1]
  z=max(np.linalg.eigvals(H).real)
  assert abs(2*n*y-n-z)<1e-9
  print('basis',n,'polynomial',p,'minimax',round(float(y),12))
  out.append([n,p,round(float(y),12)])
 # Two hyperplanes at n=8. Max vector invariant on three cells
 # reduced to intersection minus 0 (63) and three other cells (64 each).
 # Projection onto cosets of x1=0, x2=0 averaged.
 ix=np.arange(1,256)
 M=sum((ix[:,None]>>i&1)==(ix[None,:]>>i&1) for i in [0,1])/256
 L=np.array([[126,128,0],[63,128,64],[0,128,128]])
 e=float(np.linalg.eigvalsh(M)[-1]);z=max(np.linalg.eigvals(L).real)/256
 assert abs(e-z)<1e-12
 print('two seven-bit panels',round(e,12))
 Path('menus.json').write_text(json.dumps(dict(rank=specs,basis=out,pair=round(e,12)),indent=1)+'\n')
if __name__=='__main__':run()
