"""Rebuild the old table and its possible one-point extensions with integer bitsets."""
from pathlib import Path
from collections import Counter
import sys

sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'balance'))
from audit import all_tables, twisted, weight

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

def parity(x):
    return weight(x)%2

def read(R,mask):
    v=0
    while mask:
        i=mask & -mask
        v^=R[i.bit_length()-1]
        mask^=i
    return v

def span(R):
    recipes={0:0}
    for i,x in enumerate(R):
        if x not in recipes:
            recipes.update({v^x:s|(1<<i) for v,s in recipes.items()})
    return recipes

def rank(rows):
    pivots={}
    for w in rows:
        while w:
            j=w.bit_length()
            if j not in pivots:
                pivots[j]=w
                break
            w^=pivots[j]
    return len(pivots)

def append(R,u):
    n=len(R)
    return [r|((u>>i&1)<<n) for i,r in enumerate(R)]+[u]

def check(R):
    n=len(R)
    assert all(not (r>>i&1) for i,r in enumerate(R))
    assert all((r>>j&1)==(R[j]>>i&1) for i,r in enumerate(R) for j in range(i))

def small():
    graphs=trials=protected=0
    for n in range(1,6):
        for R in all_tables(n):
            graphs+=1
            V=span(R)
            masks=range(1<<n)
            silent=[s for s in masks if not read(R,s)]
            edges=[(i,j) for i,r in enumerate(R) for j in range(i) if r>>j&1]
            for i,j in edges:
                E=append(R,1<<i)
                assert (E[i]^E[j]) not in E
            tally=Counter()
            for u in masks:
                trials+=1
                E=append(R,u)
                safe=all(not parity(u&s) for s in silent)
                assert (u in V)==safe
                assert rank(E)==rank(R)+(0 if safe else 2)
                if safe:
                    protected+=1
                    assert read(E,V[u])==u
                for s in masks:
                    v=read(R,s)
                    if v not in R: continue
                    match=read(E,s) in E
                    assert match==any((u>>a&1)==parity(s&u) for a,r in enumerate(R) if r==v)
                    if match: tally[s]+=1
            if len(R)==len(set(R)):
                for s in masks:
                    if read(R,s) in R:
                        assert tally[s]==1<<(n if weight(s)==1 else n-1)
    print('All labeled comparisons, orders 1 through 5',graphs)
    print('Single-probe extensions',trials,'preserving old equations',protected)

def main():
    R=[sum(twisted(divmod(i,8),divmod(j,8))<<j for j in range(64)) for i in range(64)]
    check(R)
    V=span(R)
    assert rank(R)==10 and len(V)==1024 and len(set(R))==64
    assert min(weight(v) for v in V if v)==16
    print('Binary rank',rank(R),'profiles',len(V),'missing',len(V)-len(R))
    print('Profile weights',sorted(Counter(map(weight,V)).items()))
    F=R[4]^R[39]
    G=R[4]^R[15]^R[48]
    assert F not in R and G not in R
    assert weight(F)==weight(G)==32
    assert [i for i in range(64) if (F^G)>>i&1]==[i for i in range(64) if i%8 in (2,3)]
    print('F and G, least significant bit is probe 0',hex(F),hex(G))
    print('Old probes on which F and G agree',64-weight(F^G))
    for x in (F,G):
        E=append(R,x)
        check(E)
        assert len(set(E))==65 and rank(E)==10
        assert (E[4]^E[39] in E)==(x==F)
    assert append(R,F)[4]==append(R,G)[4] and append(R,F)[39]==append(R,G)[39]
    labels=R+[v for v in V if v not in R]
    # All 1024 profiles as objects, including the original 64 first.
    whole=[sum(parity(V[x]&y)<<i for i,y in enumerate(labels)) for x in labels]
    check(whole)
    assert len(set(whole))==1024 and rank(whole)==10
    assert [w&((1<<64)-1) for w in whole]==labels
    assert all(read(whole,V[v])==w for v,w in zip(labels,whole))
    for y in labels[64:]:
        E=append(R,y)
        assert rank(E)==10 and read(E,V[y])==y and len(set(E))==65
    print('All 960 individual extensions and the simultaneous 1024 by 1024 extension passed.')
    probes=[5,8,16,21,4,39,1,2,6,12]
    options=labels
    print('Probe  target  possibilities  original  G_still_possible')
    for k,i in enumerate(probes,1):
        options=[v for v in options if not ((v^F)>>i&1)]
        assert len(options)==1<<(10-k)
        assert sum(v in R for v in options)==(64>>k if k<=3 else 0)
        print(i,F>>i&1,len(options),sum(v in R for v in options),G in options)
    assert options==[F]
    # One new probe per nonbasis object makes all old masks distinguishable.
    E=R[:]
    for i in sorted(set(range(64))-set(probes)):
        E=append(E,1<<i)
    assert len(E)==118 and rank(E)==118
    check(E)
    print('Complementary extension, 54 independent new probes, full rank',rank(E))

if __name__=='__main__':
    main()
    small()
