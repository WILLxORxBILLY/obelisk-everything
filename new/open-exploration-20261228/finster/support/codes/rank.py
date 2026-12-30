"""Exact directional-rank bound on every dyadic box in the ledger."""
from fractions import Fraction as F
from itertools import product
from math import comb, lcm
from pathlib import Path
from collections import Counter
import sys

if not __debug__: raise SystemExit("run with assertions")
root = Path(__file__).resolve().parent
table = root / "rank.csv"
shape = (3,3,4)
indices = list(product(*(range(n+1) for n in shape)))
p = ((1,), (0,1), (F(-1,3),0,F(4,3)), (0,-1,0,2), (F(1,5),0,F(-12,5),0,F(16,5)))
# numerator / 10000, angular degree, radial polynomial in the power basis
features = [(12085,1,(0,0,1)), (8164,1,(0,0,-2,1)),
            (35860,2,(0,0,F(-3,2),1)), (70177,2,(0,0,-1,1)),
            (169140,3,(0,0,-1,1)), (1622,4,(F(-3,4),0,0,1)),
            (10328,4,(0,F(-3,4),0,1))]

def polar(n, i, poly, angular=False):
    # Blossom at n-i lower endpoints and i upper endpoints.
    def monomial(d):
        if not angular: return F(comb(i,d),comb(n,d))
        return F(sum((-1)**(d-j)*comb(n-i,d-j)*comb(i,j) for j in range(d+1)),comb(n,d))
    return sum(v*monomial(d) for d,v in enumerate(poly))

def initial(i,j,k):
    X=lambda f: polar(3,i,f)
    Y=lambda f: polar(3,j,f)
    C=lambda f: polar(4,k,f,True)
    K=sum(F(r,10000)*X(f)*Y(f)*C(p[d]) for r,d,f in features)
    x,y=X((0,1)),Y((0,1))
    a,b=X((0,0,1)),Y((0,0,1))
    A=F(7,50)*(1-a)*(1-b)-a*b-K-F(1,400)
    H=a+b-1+2*x*y*C((0,1))+C((0,0,1))
    return A,H

def split_matrix(axis):
    n=shape[axis]
    left=[]
    right=[]
    for idx in indices:
        i=idx[axis]
        def address(t): return indices.index(idx[:axis]+(t,)+idx[axis+1:])
        left.append([(address(t),comb(i,t)*2**(n-i)) for t in range(i+1)])
        right.append([(address(t+i),comb(n-i,t)*2**i) for t in range(n-i+1)])
    return left,right
splitters=list(map(split_matrix,range(3)))

def find(A,H):
    u,v,w,z=0,1,1,1
    for a,h in zip(A,H,strict=True):
        if h>0 and -a*v>h*u: u,v=-a,h
        if h<0 and a*z<-h*w: w,z=a,-h
        if (not h and a<0) or u*z>w*v: return None
    # The mediant is always between the bounds.
    return F(u+w,v+z)

def check():
    generate=sys.argv[1:]==['--generate']
    if not generate: assert not sys.argv[1:]
    A,H=zip(*(initial(*idx) for idx in indices))
    N=lcm(*(v.denominator for v in A+H))
    scale=lambda x: [int(v*N) for v in x]
    rows=[]
    ledger={} if generate else {s:F(r) for s,r in (v.split(',') for v in table.read_text().splitlines())}
    def walk(address,A,H):
        if generate:
            t=find(A,H)
        else:
            t=ledger.pop(address,None)
        if t is not None:
            assert 0<=t<=1
            assert all(t.denominator*a+t.numerator*h>=0 for a,h in zip(A,H,strict=True))
            rows.append(f'{address},{t}\n')
            return
        assert len(address)<36,address
        for digit,M in enumerate(splitters[len(address)%3]):
            def split(V):return [sum(V[i]*k for i,k in row) for row in M]
            walk(address+str(digit),split(A),split(H))
    walk("",scale(A),scale(H))
    assert not ledger
    if generate:table.write_text(''.join(rows))
    else:assert table.read_text()==''.join(rows)
    print('rank-four proof leaves',len(rows),'initial scale',N,'control pairs',80*len(rows))
    print('depth counts',sorted(Counter(len(s.split(',')[0]) for s in rows).items()))
if __name__=='__main__':check()
