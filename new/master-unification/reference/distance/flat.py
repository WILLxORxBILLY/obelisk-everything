"""Independent flat-ray measurement and nearest visible mixture. Uses check.py native matrices."""
from collections import Counter
from itertools import product

def verify(S,C,b,spaces):
    # Derive a hyperbolic chart on the actual grades.
    pairs=[]
    for _ in range(4):
        U=[x for x in S if all(not b(x,z) for t in pairs for z in t)]
        pairs.append(next((x,y) for x in U for y in U if b(x,y)))
    coord={x:sum(b(x,p[j])<<(4*j+i) for i,p in enumerate(pairs) for j in (0,1)) for x in range(256)}
    assert len(set(coord.values()))==256
    def dot(x,y):return ((x&y).bit_count()%2)
    # Work with the real word representative X^u Z^v. Representative signs
    # transport both coefficients and projector eigensigns simultaneously.
    def flip(x,y):return (-1)**dot(coord[x]>>4,coord[y]&15)
    assert all((flip(x,x)==1)==(x in S) for x in range(256))
    assert all((flip(x,y)!=flip(y,x))==b(x,y) for x in S for y in S)
    F={0,1,2,4,8,15}
    r={x:sum((-1)**dot(coord[x]>>4,t) for t in F if (t^(coord[x]&15)) in F) for x in S}
    assert r[0]==6 and all(abs(r[x])==2 for x in S if x)
    tally=Counter();maxima=[];visible=set()
    for space in spaces:
        eigen=[{0:1}]
        for a in space:
            if a in eigen[0]:continue
            eigen=[v|{x^a:c*z*flip(x,a) for x,c in v.items()} for v in eigen for z in (-1,1)]
        assert len(eigen)==16
        for v in eigen:
            u=sum(r[x]*z for x,z in v.items())
            tally[u]+=1
            if u==36:maxima.append(v)
            visible.add(tuple(sorted((x,z) for x,z in v.items() if x in C)))
    assert len(visible)==1080
    assert tally=={0:1575,4:1080,8:1080,16:378,32:135,36:72}
    # Both full and projected closest mixtures, in units of the grade expectations.
    for x in S:
        if not x:continue
        assert sum(v.get(x,0) for v in maxima)*18==r[x]*len(maxima)
    print('flat hyperbolic pairs',pairs,'full and visible mixture, 72 maximizers, 1080 line records')
