"""Expand the exceptional loop over every residual dimension t >= 4."""
from pathlib import Path
from itertools import combinations, product
import json, sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
from mixing import lib, rank, bits, lin, dot, pack, mat

def check(t):
    w=json.loads((Path(__file__).resolve().parents[1]/'fraction/witness.json').read_text())
    X=w['points']+[1<<j for j in range(4,t)]
    X += [(1<<i)|(1<<j) for j in range(4,t) for i in range(j)]
    P=[x for x in X if x.bit_count()!=1]
    r=t*(t-1)//2
    assert len(P)==r and len(X)==r+t
    U=[(1<<P.index(x) if x in P else pack(j for j,y in enumerate(P)if x&y))for x in X]
    def ev(a):return pack(j for j,x in enumerate(X) if dot(a,x))
    assert all(lin(U,ev(1<<i))==0 for i in range(t))
    def W(a,b):return lin(U,ev(a)&ev(b))
    assert rank(W(1<<i,1<<j) for i,j in combinations(range(t),2))==r
    F=w['F'][:]; h0=F[0]
    assert U[X.index(9)]==h0
    pairs={row['h']:row['forms'] for row in w['rows']if row['forms']}
    E=list(combinations(range(6),2))
    arms=[(1,1,10),(4,2,4)]
    assert rank([a for _,v,z in arms for a in [v,z]])==4
    for i,v,z in arms:assert W(v,z)==F[i]^h0
    for j in range(4,t):
        x=1<<j
        for i,v,z in arms:
            for a,b in [(v,z),(z,v)]:
                k=len(F)
                E.extend([(0,k),(i,k)])
                h=W(a,x)
                F.append(h)
                pairs[h]=(a,x)
                pairs[h^h0^F[i]]=(a,x^b)
        for i in range(4,j):
            E.append((0,len(F)))
            h=W(x,1<<i)
            F.append(h)
            pairs[h]=(x,1<<i)
    assert rank(F)==len(F)==r
    assert len(E)==r+9+4*(t-4)
    assert len(pairs)==len(E)
    path=lib.route([e for e in E for _ in range(3)],3)
    m,ops,cuts=lib.parse(path)
    assert m==3*(len(E)+1) and sum(cuts)==r+1
    # One exact vector-valued exchange through the literal swap/cut tape.
    z=lib.exchange(path,[1<<i for i in range(m)],lambda x,y:x^y)
    raw=[pack(j for j,q in enumerate(z)if q>>i&1) for i in range(m)]
    assert raw==[c for i,j in E+[(0,0)] for c in [1<<(r+1) ^ 1<<i ^ 1<<j]*3]
    assert rank(raw)==r
    T=[Fi^h0 for Fi in F]+[0,h0]
    H=[lin(T,c)for c in raw[::3]]
    assert set(H)==set(pairs)|{h0}
    assert all(W(*pairs[h])==h for h in pairs)
    def gate(h,x):
        if h==h0:
            if x==9:return (4,4)
            y=x&15
            if y==0:return (0,0)
            return next((a,b)for a,b in product(range(1,4),repeat=2)
                        if ((b if a&1 else 0)^(b<<2 if a&2 else 0))==y)
        a,b=pairs[h]
        k=2*dot(a,x)+dot(b,x)
        u=(0,1,2,4)[k]
        return u,u
    checked=0
    for h in H:
        matrices=[mat(*gate(h,x)) for x in X]
        for i in range(9):
            assert lin(U,pack(j for j,c in enumerate(matrices)if c>>i&1))==(h if i%4==0 else 0)
            checked+=1
    singleton=1<<X.index(9)
    masks=[singleton,singleton^ev(3),1<<len(X)]
    assert all(lin(U+[h0],x)==h0 for x in masks)
    assert not any(a&b for a,b in combinations(masks,2))
    assert r-(t-4)*(t-5)//2==4*t-10
    assert r-(t-3)*(t-4)//2==3*t-6
    print(t,r,m,len(path),len(ops),len(H),checked,4*t-10,3*t-6,len(U),len(U)+1)

if __name__=='__main__':
    print('t rank sites route_bits swaps triples coefficients required fan_cap mixed diagonal')
    for t in range(4,13):check(t)
