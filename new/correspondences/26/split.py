"""Exact finite cross-check of the split-opening theorem."""
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from contract import mul,norm,Random,O
from itertools import product
R=Random(2602)
# Integer pairs from a rational parametrization of S^3.
def generate():
    a,b,c,d=[R.randrange(2,2000) for _ in range(4)]
    n=norm((a,b,c,d))
    return (2*a*a-n,2*a*b,2*a*c,2*a*d),n
def scaled():
    v=[generate()for _ in range(4)]
    ans=[]
    for i,(p,n)in enumerate(v):
        for j,(_,m) in enumerate(v):
            if j!=i:p=tuple(x*m for x in p)
        ans.append(p)
    assert len(set(map(norm,ans)))==1
    return ans
def evaluate(H,M):
    out=[]
    for i in range(4):
        q=O
        for s,b in H:q=mul(M[2*s+((b>>i)&1)],q)
        out.append(q)
    return out
def full(v):
    for u in range(4):
        if not any(sum((-1)**((u&i).bit_count())*t[i]for i in range(4))for t in zip(*v)):return False
    return True
x,y=12,10
M=scaled()
letters=list(product(range(2),range(16)))
base=[(0,x),(1,y)]
n=0
for l in range(4):
    for tail in product(letters,repeat=l):
        assert full(evaluate(base+list(tail),M))
        n+=1
print(n,'split words on one rational quaternion device, all four Walsh values invertible')
for i in range(1,65):
    P=[(0,x)]+[(0,R.choice([0,15,x,15-x]))for _ in range(i)]
    assert full(evaluate(P+[(1,y)]+[R.choice(letters)for _ in range(i)],M))
print('64 long words through length 130 with nontrivial prefixes')
for r in (0,1):
    h=[(0,x),(0,15-x),(r,y),(r,15-y),(0,15-x),(0,x)]
    assert full(evaluate(h,M))==bool(r)
print('PASS tied opening has missing sign, crossed opening has none missing')
