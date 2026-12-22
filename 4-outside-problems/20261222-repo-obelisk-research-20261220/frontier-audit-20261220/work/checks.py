from itertools import product,combinations
from functools import lru_cache
from math import comb
from collections import Counter
from fractions import Fraction as Q
# A quadratic map on R^4 is determined by evaluations on e_i and e_i+e_j. Compare all Gram entries.
def E(x,y):return sum(a*b for a,b in zip(x,y))
def B(x,y):
 a,b,c,d=x;i,j,k,l=y
 return a*j-b*i-c*l+d*k-(a*k-c*i-d*j+b*l)+(a*l-d*i-b*k+c*j)
def F(v):
 a,b,c,d=v
 def T(v):a,b,c,d=v;return a,c,b,-d
 def U(v):a,b,c,d=v;return a,-b,d,c
 def z(v):a,b,c,d=v;return a*a-b*b+c*c-d*d+2*(a*d+b*c)
 h=[z(w) for w in [v,T(v),U(v),U(T(v)),T(U(v)),T(U(T(v)))]]
 return h+[h[0]-h[5],h[1]-h[4],h[2]-h[3]]
pts=[v for v in product([0,1],repeat=4) if 1<=sum(v)<=2]
basis=[x for x in pts if sum(x)==1]
J=[[B(x,y) for y in basis] for x in basis]
assert all(E(J[i],J[j])==3*(i==j) for i,j in product(range(4),repeat=2))
for x,y in product(pts,repeat=2):assert E(F(x),F(y))==6*E(x,y)**2-2*B(x,y)**2
print('D18 · 100 bilinear Gram comparisons on a quadratic interpolation basis passed. J^t J=3 I before normalization.')
def check(k,qs):
 # values in the odds u; compare policies after translating u to u−1, no interpolation
 n=1<<k;cnt=Counter()
 def shift(v):return tuple(sum(v[i]*comb(i,j) for i in range(j,len(v))) for j in range(len(v)))
 @lru_cache(None)
 def best(s,h):
  if h==0:return (0,)*max(s)+(1,)+(0,)*(6-max(s))
  values=[]
  for q in qs:
   branches=[best(tuple(a+int(bin(j&q).count('1')%2==b) for j,a in enumerate(s)),h-1) for b in (0,1)]
   values.append(tuple(map(sum,zip(*branches))))
  vv=list(map(shift,values));win=tuple(map(max,zip(*vv)))
  assert win in vv;cnt[h]+=1
  return values[vv.index(win)]
 r=[best((0,)*n,i) for i in range(7)]
 print(k,qs,'internal nodes checked',sum(cnt.values()),'six-read success numerator in u-1',shift(r[-1]))
 return r
for k in [2,3]:
 q=[1<<j for j in range(k)]
 a,b=check(k,q),check(k,q+[3])
 assert a[:6]==b[:6]
 diff=tuple(y-x for x,y in zip(a[-1],b[-1]))
 assert diff==((0,)*7 if k==2 else (0,0,0,0,-8,8,0))
print('D63/D64 · through six observations. Three-bit numerator gap exactly 8(u^5−u^4).')
