"""Small independent consistency checks. No imports from the research projects."""
from itertools import combinations_with_replacement,combinations
from collections import Counter
import re
from pathlib import Path
def read(x):
 def T(a,b,c,d):return a,c,b,-d
 def U(a,b,c,d):return a,-b,d,c
 def z(a,b,c,d):return a*a-b*b+c*c-d*d+2*(a*d+b*c)
 return [z(*y) for y in (x,T(*x),U(*x),U(*T(*x)),T(*U(*x)),T(*U(*T(*x))))]
def norm(x):return sum(t*t for t in x)
def test(v,w):
 a,b,c,d=v;i,j,k,l=w
 D=norm([x-y for x,y in zip(v,w)])*norm([x+y for x,y in zip(v,w)])
 h=[x-y for x,y in zip(read(v),read(w))]
 S=norm(h)+norm([h[t]-h[5-t] for t in range(3)])
 p,q,r=a*j-b*i-c*l+d*k,a*k-c*i-d*j+b*l,a*l-d*i-b*k+c*j
 assert S-3*D==3*(norm(v)-norm(w))**2+4*(p-q+r)**2
 assert 6*D-S==4*norm([p+q,q+r,p-r])
 return S,D
# On degree <=4 polynomials in 8 variables, products of binomial(x_i,k_i)
# for sum(k_i)<=4 are a basis. Evaluating on the same integer simplex
# ordered by total degree gives a triangular matrix with diagonal 1.
n=0
for t in combinations_with_replacement(range(9),4):
 v=[t.count(i) for i in range(8)]
 test(v[:4],v[4:]);n+=1
assert n==495
for w,c in [([1,2,2,0],3),([0,0,0,0],6)]:
 S,D=test([3,0,0,0],w);assert D>0 and S==c*D
print('D18 · 495 unisolvent evaluations of two quartic identities and both sharp witnesses passed.')
# Independently realize the binary linear functionals on the nine labels.
labels=[1,2,3,8,4,12,9,6,15]
R={}
for n in range(10):
 for a in combinations(labels,n):
  R[a]=frozenset(y for y in range(16) if all(bin(x&y).count('1')%2 for x in a))
obs=Counter(len(k) for k,v in R.items() if not v and all(R[k[:i]+k[i+1:]] for i in range(len(k))))
sizes=Counter(map(len,set(R.values())))
assert obs=={3:6,5:9} and sizes=={16:1,8:9,4:36,2:51,1:15,0:1}
assert len({tuple(bool(a&b) for b in set(R.values())) for a in set(R.values())})==113
print('D20 · 512 subsets, 6 minimal triples, 9 minimal five-sets and 113 distinct future profiles passed.')
# Interpret the affine gate rows as square-free binary polynomials.
# A monomial is its variable support. XOR is symmetric difference, and
# multiplying monomials takes set union since x^2=x on binary inputs.
src=Path('../../obelisk-frontier/lanes/hcfour/HC4Fourteen.lean').read_text()
Y=[]
def form(s):
 z=set()
 for term in s.split(' + '):
  t,j=term.split();assert t in ('x','y')
  z^=({1<<int(j)} if t=='x' else Y[int(j)])
 return z
for i,u,v in re.findall(r'\| ⟨(\d+), _⟩\s*=> \(([xy +\d]+), ([xy +\d]+)\)',src):
 assert len(Y)==int(i)
 z=set()
 for a in form(u):
  for b in form(v):z^={a|b}
 Y.append(z)
assert len(Y)==14
out=set()
for name,f in [('pVec',lambda i:{1<<i}),('bVec',lambda i:Y[i])]:
 s=re.search('private def '+name+r'.*?!\[(.*?)\]',src)[1]
 for i,x in enumerate(map(int,s.split(','))):
  if x:out^=f(i)
target=(Path.home()/'ArkenOS/obelisk-v7-ship/palomar/hc4-nine/Challenge.lean').read_text()
ref=set(map(int,re.search(r'def cycles .*?\[(.*?)\]',target)[1].split(',')))
assert len(ref)==6 and out==ref
print('X02 · Independent symbolic expansion of the 14 gate rows gives exactly the six target monomials.',sorted(out))
