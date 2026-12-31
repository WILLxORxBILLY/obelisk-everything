"""Independent reader of the exported class certificates. Python standard library only.
Run with the path to the extracted obelisk-causal directory.
"""
import sys,json
from collections import Counter
from itertools import combinations
from functools import lru_cache
from pathlib import Path
root=Path(sys.argv[1])/'new/observer-composition/causal'
report=json.loads((root/'compatible.json').read_text())
P=lambda i:i.bit_count()&1
def subset(v):
    while v:
        t=v&-v;yield t.bit_length()-1;v^=t
def setof(test):return sum(1<<q for q in range(64) if test(q))
def plus(q):
    return sum(P(q&i)^P(i&(i>>1)&21) for i in range(64))==28
U=setof(plus);assert U.bit_count()==36
cols=[setof(lambda x:P(x&a)) for a in range(64)]
# Given any subset, one test works iff the demanded labels on that
# subset extend to an affine Boolean function. Solve the seven columns.
def affine(C,Y):
    basis=[0]*8
    for q in subset(C):
        v=(((64+q)<<1)|((Y>>q)&1))
        while v>1:
            i=v.bit_length()-1
            if not basis[i]:
                basis[i]=v;v=0
            else:v^=basis[i]
        if v:return False
    return True
def lower(d,Y):
    @lru_cache(None)
    def cheap(C,k):
        if k==1:return affine(C,Y)
        return any(cheap(C&L,k-1) and cheap(C&~L,k-1) for L in cols[1:])
    return not cheap(U,d-1)
counts=Counter()
for Y,m,d,tree,F in report['classes']:
    assert d in (2,3,4) and d<=len(F)<=4 and Y&U==Y
    def check(C,t):
        assert C
        if isinstance(t,int):
            assert t in [0,1] and C&Y==C*t
            return 0
        j,l,r=t
        return 1+max(check(C&~cols[j],l),check(C&cols[j],r))
    assert check(U,tree)==d and lower(d,Y)
    diffs={i^j for i in subset(Y) for j in subset(U^Y)}
    D=sum(1<<v for v in diffs)
    def misses(L):
        x=D
        for i in L:x&=~cols[i]
        return x
    assert not misses(F)
    if len(F)>d:
        assert all(misses(A) for A in combinations(range(1,64),len(F)-1))
    counts[d,len(F)]+=m
assert sum(counts.values())==50592 and len(report['classes'])==52
assert [(i,j,n) for (i,j),n in sorted(counts.items())]==list(map(tuple,report['counts']))
print('Affine interpolation and direct smaller-panel tests passed',sorted(counts.items()))
# Check the reduced physical tree in the report, including the exact
# three-dimensional obstruction and the fixed panel of three original roles.
axes=[1<<i for i in range(6)]
def Q(q,x):
    return P(q&x)^(sum((656>>j&1) for j,(a,b) in enumerate(combinations(axes,2)) if x&a and x&b)%2)
charts=[q for q in range(64) if sum(Q(q,x) for x in range(64))==28]
yes=report['example']['yes'];seen={}
for q in charts:
    b=(not Q(q,10)) if not Q(q,1) else not (Q(q,34) or Q(q,40))
    record=tuple(Q(q,i) for i in [2,21,8])
    assert seen.setdefault(record,b)==b==(q in yes)
S=[0,1,2,3,8,9,10,11]
assert set(S)<=set(charts) and sum((q in yes)<<i for i,q in enumerate(S))==67
print('Original chart panel and reduced tree pass on all 36 charts. Cube weight 3, mask 67.')
# Directly enumerate the comparison answers for the independent private-bit demand.
from fractions import Fraction
for n,D in json.loads((root/'recheck.json').read_text()).items():
    k=int(n);pairs=list(combinations([1<<i for i in range(k)],2))
    i=pairs.index((2,1<<(k-2)))
    a=sum((h>>i)&1 for h,*_ in D['trace']);b=len(D['trace'])-a
    loss=Fraction(4*a*b,(a+b)**2)
    assert (a,b,loss) in [(10,6,Fraction(15,16)),(232,192,Fraction(2784,2809))]
    print('Private request at rank',k,'hits',a,'misses',b,'conditional sign loss',loss)
