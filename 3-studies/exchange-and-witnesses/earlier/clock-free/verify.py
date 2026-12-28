"""Independent graph checks on the released certificates. No design code used."""
from itertools import combinations, product
from collections import Counter
from fractions import Fraction
from math import gcd, factorial
from orbit import ROOT, SITES, D, walk, equivalent, anon, wire
import json

if not __debug__:
    raise RuntimeError("Enable assertions")

def groups(x,y):
    # Components computed by BFS on rows. A move stays within a single block.
    left=set(range(len(x)))
    count=0
    while left:
        count+=1
        todo=[left.pop()]
        while todo:
            i=todo.pop()
            add=[j for j in left if x[i]==x[j] or y[i]==y[j]]
            left.difference_update(add)
            todo.extend(add)
    return count

def decode(screens):
    edges = {}
    assert all(len(set(col))==18 for col in screens)
    for i,j in combinations(range(len(screens)),2):
        c = groups(screens[i], screens[j])
        edges.setdefault(c,[]).append((i,j))
    largest = edges[max(edges)]
    return walk(len(screens),largest,len(largest)==len(screens)),edges

def exact(row,cyclic):
    # Derive a rational initial state from the given open itinerary.
    i=row[0]
    if cyclic:
        acc=0
        for j in row[1:]+[i]:
            acc=9*acc+j%9
        residual=Fraction(acc,9**33-1)
    else:
        residual=Fraction(1,2)
        for j in row[:0:-1]:
            residual=(j%9+residual)/9
    return (i+residual)/18

def verify(kind):
    record=json.loads((ROOT/(kind+'.json')).read_text())
    screens=record['screens']
    rec,edges=decode(screens)
    # All comparisons above used only synchronized within-test equality.
    actual=record['order']
    cycle=kind!='path'
    if kind=='grid':
        finer=[actual[17*i%33] for i in SITES]
        assert equivalent(rec,finer)
        assert equivalent([rec[(2*i)%33] for i in SITES],actual)
        assert {c:len(v) for c,v in edges.items()}=={6:33,2:33,1:462}
        assert {frozenset(e) for e in edges[2]}=={frozenset((rec[i],rec[(i+2)%33])) for i in SITES}
        states=[Fraction(x,D) for x in record['numerators']]
        assert len(states)==53
    else:
        assert {c:len(v) for c,v in edges.items()}==({1:495,2:33} if cycle else {1:496,2:32})
        assert equivalent(rec,actual) if cycle else rec in [actual,actual[::-1]]
        rows=record['witness']
        for t in SITES:
            for b in range(3):
                assert sorted(r[t] for r in rows[18*b:18*(b+1)])==list(range(18))
        states=[exact(rows[i],cycle) for i in record['row_order']]
        assert len(states)==54
        for t in SITES:
            assert [int(18*(9**t*x%1)) for x in states]==[rows[i][t] for i in record['row_order']]
    assert len(set(states))==len(states)
    for t in SITES:
        actual_wire=[wire(x.numerator*9**t,x.denominator) for x in states]
        assert anon(actual_wire)==anon(screens[actual[t]])
    for x in states:
        assert all((18*9**t*x)%1 for t in SITES)
        if cycle:
            assert len({9**t*x%1 for t in SITES})==33 and 9**33*x%1==x
    print(kind,len(states),"starts, 528 pairs. Components / pairs:",sorted((k,len(v)) for k,v in edges.items()))

def test_grid():
    assert gcd(18,D)==1 and 18*3**16<D
    for h in range(1,17):
        q=3**h
        support=set()
        for i in range(18):
            for u in range(min(q,18)):
                # Integer strictly inside the requested cylinder.
                x=(D*(i*q+u))//(18*q)+1
                j=(q*i+u)%18
                assert 18*x//D==i and 18*(q*x%D)//D==j
                support.add((i,j))
        assert len(support)==18*min(q,18)
        assert groups(*zip(*support))=={1:6,2:2}.get(h,1)
    print("Grid pair support: integer witnesses at all shorter ternary lags 1..16.")
    erased = [frozenset(((i-1)%33,i,(j-1)%33,j)) for i,j in combinations(SITES,2)]
    mins = [e for e in erased if not any(f<e for f in erased)]
    assert len(set(mins))==len(mins)==495
    assert Counter(map(len,mins))=={3:33,4:462}
    assert all(sum(i in e for e in mins)==59 for i in SITES)
    def counts(n,maxsize):
        if not n:
            yield 0
        for r in range(1,min(maxsize,n)+1):
            for k in counts(n-r,r):
                yield k+r*(n-r)
    assert [v for v in counts(32,32) if 59<=v<=60]==[60]
    print("Universal lower bound: 495 minimal failures, each test appears 59 times. Only 60 separations possible in [59,60] on 32 rows.")

def test_open():
    for k in range(1,34):
        m=9**k
        for i in range(18):
            bins=Counter({j:m//18 for j in range(18)})
            bins.update((m*i+u)%18 for u in range(m%18))
            assert sum(bins.values())==m
            assert sum(v>0 for v in bins.values())==(9 if k==1 else 18)
            tv=sum(abs(Fraction(v,m)-Fraction(1,18)) for v in bins.values())/2
            assert tv==Fraction(1,2*9**(k-1))
    for m in (9,81,729):
        # 0..17 opens, 18..35 singleton boundaries.
        pairs={(18+i,18+m*i%18) for i in range(18)}
        pairs.update((i,(m*i+u)%18) for i in range(18) for u in range(m))
        pairs.update((i,18+(m*i+u)%18) for i in range(18) for u in range(1,m))
        degrees=[Counter(Counter(p[t] for p in pairs).values()) for t in (0,1)]
        assert len(pairs)==(324 if m==9 else 666) and [v[1] for v in degrees]==[18,0]
        print("Exact cuts, gain",m,len(pairs),"pairs. Source and target degrees:",*[dict(sorted(x.items())) for x in degrees])
    # Five signatures permit a star.
    star=[(1,1,1)]*5+[(0,0,0)]+[tuple(int(k==j) for k in range(3)) for j in range(3) for _ in range(4)]
    rows=[(i,*leaves) for i,bits in enumerate(star)
          for leaves in product(*[range(9*b,9*b+9) for b in bits])]
    cols=list(zip(*rows))
    assert len(rows)==18*9**3
    assert [len(set(zip(cols[i],cols[j]))) for i,j in combinations(range(4),2)]==[162]*3+[324]*3
    print("Static five-signature branch:",len(rows),"records. Distance formula checked for 33 lags.")

def test_direction():
    def matrix(A,b):
        return [{(A*i+b+d)%14 for d in range(9)} for i in range(14)]
    def scores(f):
        r=[{i for i in range(14) if j in f[i]} for j in range(14)]
        both=Counter((len(r[i]&r[j]),len(f[i]&f[j])) for i,j in combinations(range(14),2))
        return [next(b for (a,b) in both if a==8),next(a for (a,b) in both if b==8)]
    active,passive=matrix(81,36),matrix(9,0)
    assert scores(active)==[6,4] and scores(passive)==[4,6]
    tau=lambda j:(3*j+1)%14
    assert len(set(map(tau,range(14))))==14
    for i,k in product(range(14),repeat=2):
        assert (k in active[i])==(tau(i) in passive[tau(k)])
    for rule in (active,passive):
        assert all(set.union(*(rule[j] for j in row))==set(range(14)) for row in rule)
    print("Seven bins: two overlap signatures",scores(active),scores(passive),"and all 196 reversed pairs verified.")

if __name__=='__main__':
    for model in ('grid','path','cycle'):
        verify(model)
    test_grid()
    test_open()
    test_direction()
