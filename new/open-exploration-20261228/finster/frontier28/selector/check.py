"""Exact signed frame interaction matrix and sharp cap test."""
from fractions import Fraction as F
import itertools as it
from pathlib import Path
import sympy as s
import sys
assert __debug__
frames=[]
C=[[0,1,1,1],[-1,0,1,-1],[-1,-1,0,1],[-1,1,-1,0]]
for v in it.product([1,-1],repeat=3):
 sign=(1,)+v
 U=[tuple(a*b for a,b in zip(w,sign))+(0,) for w in C]+[(0,0,0,0,1)]
 frames.append([tuple(e*a for a in u) for e in [1,-1] for u in U])
def price(u,v):
 r=sum(a*b for a,b in zip(u,v))
 m=F(r,1 if u[-1] or v[-1] else 3)
 return F(7,50)+max(0,4*m*(1+m))
def loss(i,j):
 d=(i^j).bit_count()
 return F(4,75)*d*(4-d)
for i,j in it.product(range(8),repeat=2):
 assert sum(price(u,v)for u in frames[i] for v in frames[j])/100==F(47,50)+loss(i,j)
assert sum(loss(i,j)for i,j in it.product(range(8),repeat=2))/64==F(4,25)
x,y,z=F(3,8),F(-1,8),F(5,8)
def scores(l,r):
 return [F(16,75)*F(5,6)*(1-r)-F(2,75)*(2*k*(1-l)/3-k*k*(1-2*l+r)/9)for k in (2,3,4)]
out='counts,probabilities,bias,second,switch,loss2,loss3,loss4\n'
for I in it.combinations(range(6),3):
 A=s.Matrix([[x**i for i in I],[y**i for i in I],[1,1,1]])
 assert A.det()
 p=list(map(F,A.inv()*s.Matrix([s.Rational(3,28),s.Rational(1,28),1])))
 if min(p)<0:continue
 l=sum(w*z**i for w,i in zip(p,I))
 r=sum(w*z**(2*i)for w,i in zip(p,I))
 sw=8*l-7*r-1
 if max(I)<=4:assert sw>0
 if I==(0,1,5):assert sw<0 and scores(l,r)[1]<scores(l,r)[2]
 if I==(0,2,3):assert scores(l,l*l)[2]==F(568,4225)
 out+=','.join([' '.join(map(str,I)),' '.join(map(str,p))]+list(map(str,[l,r,sw]+scores(l,r))))+'\n'
if sys.argv[1:]==['--write']:Path('selectors.csv').write_text(out)
assert Path('selectors.csv').read_text()==out
assert '0 1 5,'in out and '0 2 3,'in out
print("6400 site prices, uniform excess 4/25, minimum cap 5, iid minimum 568/4225")
