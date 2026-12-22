from fractions import Fraction
from subspace import family,join
from reduce import run
def rank(rows):
 b={}
 for u in rows:
  w=list(map(Fraction,u))
  while True:
   j=next((j for j,a in enumerate(w) if a),None)
   if j is None:break
   if j not in b:
    b[j]=[a/w[j] for a in w];break
   w=[a-w[j]*c for a,c in zip(w,b[j])]
 return len(b)
# index g = x+2y+4p+8e denotes (-1)^e i^x j^y with independent parity p
def mul(a,b):
 x=a&1;y=a>>1&1;u=b&1;v=b>>1&1
 return a^b^(((x*u+y*v+y*u)&1)<<3)
G=list(range(16));V=family(3)
assert all(mul(mul(a,b),c)==mul(a,mul(b,c)) for a in G for b in G for c in G)
H=[{0,i,8,i+8} for i in (1,2,3,5,6,7)]+[{0}]
A=[[int(len(join(s,t))==8) for t in V] for s in V]
assert rank(A)==16
states=[(s,g) for s in V for g in G]
actions=[[16*V.index(join(s,[0,a]))+g for s,g in states] for a in [1,2,3,4,5,6,7]]
actions+=[[16*V.index(s)+mul(a,g) for s,g in states] for a in [1,2,4]]
steps=[]
for i,expected,classes in [(1,4,64),(2,6,128),(6,8,128),(7,16,256)]:
 B=[[int(mul(a,g) in h) for h in H[:i] for a in G] for g in G]
 assert rank(B)==expected
 groups=len({(tuple(A[V.index(s)]),tuple(B[g])) for s,g in states})
 print(i,'chart rank',rank(B),'product rank',16*rank(B),'classes',groups)
 assert groups==classes
 steps.append(('finite',dict(records=[[int(len(s)==8)]+[int(g in h) for h in H[:i]] for s,g in states],targets=list(range(256)),actions=actions)))
res=run('products',steps)
assert [r['memory']['states'] for r in res]==[64,128,128,256]
