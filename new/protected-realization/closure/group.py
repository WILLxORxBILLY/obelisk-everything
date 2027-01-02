"""Exact generator certificates. 0 denotes K. Sequences are chronological."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from bank import *
from collections import Counter
from math import factorial
from itertools import product

idx={x:i for i,x in enumerate(A)}
letters=[0,*A]
tri=[0,140,218,227,0,208]*140
split=[0,104,177]*12
shear=[0,4,122,16,0,192,50,2]*6
g=[81,0,5,0,188,42]

def branch(a,x):
    if a: return (a,)
    return (1,7) if joint(x) else ()
def marker(a,x): return ctrl(a,x) if a else K(x)
def move(a,x,y):
    for p in branch(a,x):
        x,y=T(p,x),T(p,y)
    return x,y
def path(w,x,y=0):
    for a in w:x,y=move(a,x,y)
    return x,y
def tags(w,x):
    for a in w:x=marker(a,x)
    return x
def orbit(start,fs):
    L=[start];S=set(L)
    for x in L:
        for f in fs:
            y=f(x)
            if y not in S:S.add(y);L.append(y)
    return S
def table(w):return [path(w,x)[0] for x in A]
def power(w):
    t=table(w);counts=Counter()
    remaining=set(A)
    while remaining:
        x=min(remaining);n=0
        while x in remaining:
            remaining.remove(x)
            n+=1
            x=t[idx[x]]
        counts[n]+=1
    return counts
def checks():
    assert orbit(1,[lambda x,a=a:T(a,x) for a in E])==set(A)
    assert len(orbit(1,[lambda x,a=a:T(a,x) for a in A if a not in (1,7)]))==120
    # Generate all even without the two special marker letters by conjugation on grades.
    for omit in (1,7):
        a=next(z for z in A if z not in (1,7) and B(omit,z) and z^omit not in (1,7))
        assert all(T(a,T(a^omit,T(a,x)))==T(omit,x) for x in V)
    for a in letters:
        assert power([a])[2]==(28 if a else 12)
        orient=dt=ds=0
        for x in A:
            y=x
            for p in branch(a,x): y=P(p,y)
            orient^=y>>8
            dt^=(marker(a,x)>>8)&1
            ds^=(marker(a,x)^marker(a,x|256))>>9
        assert not (orient or dt or ds)
    for w in [tri,split,shear]:assert sum(a!=0 for a in w)%2==0
    cyc=[(x,y) for x,y in zip(A,table(tri)) if x!=y]
    assert cyc==[(53,229),(185,53),(229,185)]
    # A connected hypergraph of 3-cycles generates Alt. Finite connectivity certificate.
    support=frozenset(x for x,_ in cyc)
    reached=set(support)
    triples=[support]
    for triple in triples:
        for a in letters:
            s=frozenset(move(a,x,0)[0] for x in triple)
            if reached&s and s-reached:
                reached.update(s);triples.append(s)
        if len(reached)==120:break
    assert len(reached)==120
    assert table(split)==table(shear)==A
    assert tuple(path(split,1,e)[1] for e in E)==E
    v=tuple(path(split,58,e)[1] for e in E)
    assert v==(1,3,5,8,17,32,64,232)
    s=[x for x in A if (tags(shear,x)^tags(shear,x|256))>>9]
    assert len(s)==12
    assert sum((1-B(1,x))*(1-B(7,x)) for x in A)==32
    print('cycle',cyc,'connected',len(reached),'split at 1 and 58',v,'shear',s)
    print('parity laws checked for 121 generators; order bits', (factorial(120)*1451520**120*2**1437).bit_length())

def module():
    # Pauli grades of conjugates of ordinary squares, vectorized over the addresses
    mats=[[v<<8*idx[y] for x in A for e in E for y,v in [move(a,x,e)]] for a in [0,*E]]
    b=Basis()
    for i in E:b.add(sum(i<<8*k for k in range(120)))
    for v in b.cols:
        for m in mats:
            z=0
            for i in bits(v):z^=m[i]
            b.add(z)
    assert len(b.cols)==959
    for i,x in enumerate(A):
        for y in V:assert bool(b.reduce(y<<(i*8))[0])==bool(B(x,y))
    print('independent Pauli closure 959; 30720 isolated membership tests')
if __name__=='__main__':
    checks()
    module()
