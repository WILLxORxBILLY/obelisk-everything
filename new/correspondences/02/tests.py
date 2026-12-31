"""Standard library exact checks, independent of native interpreter and Lean."""
from itertools import combinations, permutations, product
from fractions import Fraction as F
from operator import xor
from functools import reduce
from math import comb
from collections import Counter
import hashlib,json,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
import native as n
assert __debug__
def parity(x):return x.bit_count()&1
def charge(x):
    return parity(x)^ (sum(n.B(i,j) for i,j in combinations([1<<k for k in n.bits(x)],2))%2)
def close(frame):
    old=set(frame)
    while True:
        new=old|{x^y for x,y in combinations(old,2) if n.B(x,y)}
        if old==new:return old
        old=new
bank={x for x in range(256) if charge(x)}
assert len(bank)==120 and close(n.E)==close(n.U)==bank
assert all(n.op(n.E,x)==n.op(n.U,x) for x in range(256))
assert all(n.op(n.E,n.op(n.E,x))==x for x in range(256))
print('cube and twin edges',*[sum(n.B(x,y) for x,y in combinations(f,2)) for f in [n.E,n.U]],'closure 120, identical on 256')
def orthogonal(n):
    def visit(chosen,remain):
        if len(chosen)==n:
            yield tuple(chosen)
        else:
            for i,x in enumerate(remain):
                yield from visit(chosen+[x],[y for y in remain[i+1:] if not parity(x&y)])
    return list(visit([], [x for x in range(1<<n) if parity(x)]))
def moment(frame,x,y):
    return reduce(xor,(z for z in frame if parity(x&z) and parity(y&z)),0)
def recognize(d):
    I=range(d)
    triples=list(combinations(I,3))
    vec=[1<<i for i in I]
    good=set()
    for code in range(1<<len(triples)):
        basis=[[x if x==y else 0 for y in vec] for x in vec]
        for k,t in enumerate(triples):
            if code>>k&1:
                for a,b,c in permutations(t):basis[a][b]^=1<<c
        def mul(a,y):return reduce(xor,(v for j,v in enumerate(basis[a]) if y>>j&1),0)
        if all(mul(a,basis[b][c])==mul(b,basis[a][c]) for a,b,c in product(I,repeat=3)):good.add(code)
    frames=orthogonal(d)
    codes={sum(parity(moment(f,1<<i,1<<j)&(1<<k))<<a for a,(i,j,k) in enumerate(triples)) for f in frames}
    assert len(frames)==len(good) and codes==good
    # All possible nontrivial probe weights realizable from a fixed vector.
    for x in range(1,(1<<d)-1):
        seen={sum(parity(x&v) for v in f) for f in frames}
        assert seen=={i for i in range(1,d) if i%2==parity(x)}
    print('associative perturbations',d,len(good),'of',1<<len(triples))
for d in range(3,7):recognize(d)

def basis(words):
    piv={}
    for x in words:
        while x and x.bit_length() in piv:x^=piv[x.bit_length()]
        if x:piv[x.bit_length()]=x
    return list(piv.values())
def span(xs):
    s=[0]
    for x in xs:s += [x^y for y in s]
    return frozenset(s)
def subs(n):
    levels={frozenset([0])}
    for i in range(n):
        levels |= {frozenset(a|{x^y for y in a}) for a in levels for x in range(1<<n) if x not in a}
    return sorted(levels,key=lambda v:(len(v),sorted(v)))
def dim(s):return len(s).bit_length()-1
def test_flux():
    n=4
    subs4=subs(n)
    q=[x for x in range(1,16) if x.bit_count()<=3]
    diag=[sum(int(x&t==t)<<i for i,t in enumerate(q)) for x in range(16)]
    slots=list(combinations([1,2,4,8],2))
    flux=[[reduce(xor,(diag[u] for u in (x,y,z,x^y,y^z,z^x,x^y^z))) for y,z in slots] for x in range(16)]
    for U in subs4:
        P=basis([v for x in U for v in flux[x]])
        for H in subs4:
            h=dim(H)
            cost=len(basis(P+[diag[x] for x in H]))-len(P)
            assert cost==h+comb(h,2)+comb(h-dim(H&U),3)
    print('targeted flux kernels',len(subs4)**2,'subspace pairs')
test_flux()
for m in range(2,10):
    valid={x|(parity(x)<<m) for x in range(1<<m)}
    for i in range(m+1):
        assert {x&~(1<<i) for x in valid}=={x&~(1<<i) for x in range(1<<(m+1))}
    assert len(valid)+1>2**m
print('plane circuits lengths 3 through 10, every deletion onto')
# For n=3 all exact masks satisfying union closure, independently enumerate all edge graphs.
P=list(permutations(range(3)))
edges=[sum(1<<(3*i+j) for i,j in enumerate(p)) for p in P]
real={sum((e&g==e)<<j for j,e in enumerate(edges)) for g in range(512)}
pred=set()
for mask in range(64):
    union=reduce(int.__or__,(e for i,e in enumerate(edges) if mask>>i&1),0)
    if all(mask>>i&1 or (e&union)!=e for i,e in enumerate(edges)):pred.add(mask)
assert real==pred
print('matching support',len(real),'of 64 realizable by edge masks')

def spin(k):
    # Pauli words encoded by (X mask, Z mask). Phases cancel in conjugations.
    m=k//2
    axes=[(1<<i,(1<<i)-1+(j<<i)) for i in range(m) for j in (0,1)]+[(0,(1<<m)-1)]
    def anti(u,v):return parity((u[0]&v[1])^(u[1]&v[0]))
    assert all(anti(u,v)==int(u!=v) for u,v in product(axes,repeat=2))
    signs={sum((anti(u,v)^(i==k-1))<<i for i,u in enumerate(axes)) for v in product(range(1<<m),repeat=2)}
    assert signs=={v for v in range(1<<k) if parity(v)}
    # Check the summed trace-norm dual on every transfer corner and a rational grid.
    radii=[F(1,i+1) for i in range(k)]
    S=sum(1/t for t in radii)
    for i,j in combinations(range(9),2):
        p,q=F(i,8),F(j,8)
        e=(q-p)/S
        weights=[1/(t*S) for t in radii]
        assert sum(weights)==1 and all((q-p)*t*w==e for t,w in zip(radii,weights))
        for a,b in product(range(i+1),range(9-i)):
            r=F(a+b,8)
            # a is retained plus mass in eighths, b is transferred minus mass.
            u=q-r
            assert S*abs(u)+k*u+2*F(b,8)>=2*(q-p)
    print('spin',k,'axes',len(signs),'cross signs', 'one-flip options',sum(x.bit_count()==1 for x in signs))
for k in [3,5,7,9]:spin(k)
print('coherence checks passed')
