from fractions import Fraction as F
from itertools import product
from math import log,exp,isclose
def walsh(p):
 R=len(p);return [sum(((-1)**((a&y).bit_count()%2))*p[y] for y in range(R)) for a in range(R)]
def entropy(p):return -sum(float(x)*log(float(x)) for x in p if x)
n=0;eq=0
for m in range(1,9):
 R=2**m
 weights=[[1]*R,[1]+[0]*(R-1),[y+1 for y in range(R)],[1 if y%3==0 else 0 for y in range(R)]]
 for w in weights:
  p=[F(x,sum(w)) for x in w];g=walsh(p);d=[1-x*x for x in g]
  assert sum(gx*gx for gx in g)==R*sum(x*x for x in p)
  assert sum(d)==R*(1-sum(x*x for x in p))
  M=1-exp(-entropy(p));loss=float(sum(d)/R)
  assert M+1e-12>=loss
  if len(set(x for x in p if x))==1:assert isclose(M,loss,abs_tol=1e-12);eq+=1
  if w==[1]*R:assert d[0]==0 and all(x==1 for x in d[1:])
  n+=1
print('all-size exact Walsh/return test distributions',n,'uniform-support equality controls',eq)
# Exhaustive small arbitrary histograms (not just special families)
n=0
for m in (1,2,3):
 R=2**m
 for w in product(range(3),repeat=R):
  if not any(w):continue
  p=[F(x,sum(w)) for x in w];g=walsh(p);assert sum(x*x for x in g)==R*sum(x*x for x in p)
  n+=1
print('exact exhaustive histogram Parseval controls',n)
