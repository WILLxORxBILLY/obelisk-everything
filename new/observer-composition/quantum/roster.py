"""No coordinates of an externally chosen Hilbert space. Multiply the 256 actual signed grades."""
from itertools import combinations,product
from functools import reduce
from operator import xor
from pathlib import Path
import json
rows=json.loads(Path('native/pins/Return8.obl').read_text().splitlines()[2].split('=')[1])
assert [sum(v<<i for i,v in enumerate(r))for r in rows]==[22,41,73,134,97,146,148,104]
def coc(x,y):
 return sum((x>>i&1)*(y>>j&1)*(rows[i][j]or i==j)for i in range(8)for j in range(i+1))%2
def q(i):return coc(i,i)
def B(i,j):return coc(i,j)^coc(j,i)
def word(v,n=1):return {v:n}
def combine(*a):
 d={}
 for p in a:
  for i,v in p.items():d[i]=d.get(i,0)+v
 return {i:v for i,v in d.items()if v}
def mul(*a):
 c={0:1}
 for p in a:c=combine(*(word(i^j,v*w*(-1)**coc(i,j))for i,v in c.items()for j,w in p.items()))
 return c
def adj(p):return {i:k*(-1)**q(i)for i,k in p.items()}
def neg(p):return {i:-k for i,k in p.items()}
def commute(a,b):return mul(a,b)==mul(b,a)
def span(a):
 return sorted({reduce(xor,(v*b for v,b in zip(a,choices)),0)for choices in product([0,1],repeat=len(a))})
def main():
 H=[96,132,164,131,195];A=[55,86,105,231,239]
 w,n=map(span,(H,A))
 for V,axes in [(w,H),(n,A)]:
  assert len(V)==16 and [v for v in V if v and not q(v)]==sorted(axes)
  assert all(B(i,j)for i,j in combinations(axes,2))
 assert all(not B(i,j)for i in w for j in n)
 assert len({i^j for i in w for j in n})==256
 assert sum(1-q(j) for j in range(256))==136
 assert sum(q(x)*q(y) for x,y in product(w,n))==100
 # Align the volumes of the two frames by a sign. This is a reference choice.
 g,h=[list(map(word,d))for d in [H,A]]
 raw=mul(*g,*h)[0]
 h[-1]=mul(h[-1],word(0,raw))
 J=[mul(i,j)for i,j in zip(g,h)]
 assert mul(*J)==word(0)
 assert all(mul(i,i)==word(0) and adj(i)==i for i in J)
 assert all(commute(i,j)for i,j in combinations(J,2))
 C=combine(*J)
 # 16 times each projector, no denominators.
 spectra=[];summands=[]
 for sig in product([1,-1],repeat=5):
  v=mul(*(combine(word(0),mul(word(0,s),a))for s,a in zip(sig[:4],J)))
  assert mul(v,v)==mul(word(0,16),v) and v[0]==1
  if mul(J[4],v)!=mul(word(0,sig[4]),v):continue
  assert mul(C,v)==mul(word(0,sum(sig)),v)
  spectra.append([sig,sum(sig)])
  summands.append(v)
 assert len(spectra)==16 and combine(*summands)==word(0,16)
 assert sorted(k for _,k in spectra)==[-3]*5+[1]*10+[5]
 # No positive extension with independent inversion above 3/5.
 assert mul(combine(word(0,3),C),summands[0])==mul(word(0,8),summands[0])
 # Internal phase token. Exactly two fixed coordinate axes over Q.
 c=combine(mul(h[0],h[1]),mul(h[0],h[2]))
 assert adj(c)==neg(c) and mul(c,c)==word(0,-2)
 assert [commute(c,a)for a in h]==[False,False,False,True,True]
 assert all(commute(c,a)for a in g)
 # All ten mixers represented doubled, exact quarter-turn orientations.
 for x,y in combinations(g,2):
  m=mul(c,combine(x,y))
  assert mul(m,m)==word(0,-4) and mul(m,adj(m))==word(0,4)
  assert mul(m,x,adj(m))==mul(word(0,4),y)
 for k in range(6):
  for fixed in combinations(A,k):
   assert len([v for v in n if q(v)and all(not B(i,v) for i in fixed)])==(5-k)*(4-k)//2
 # Diagonal E8 trits and pre-star count below, independent of any probabilities.
 print('W and N: 16 by 16, 36 local products, 100 further self-adjoint words. Raw volume pairing',raw)
 print('16 joint character projections: 5 x (-3), 10 x 1, 1 x 5. Positive test formed from actual axes.')
 print('Rational phase token',c,'unused original axes',A[3:],'10 doubled mixer lifts checked.')
 Path('roster.json').write_text(json.dumps(dict(W=H,N=A,sign=raw,token=c,joint=spectra),indent=1)+'\n')
if __name__=='__main__':main()
