"""Decode an unordered panel using only its equality relations. Python 3.9+."""
from itertools import combinations
from collections import Counter
from math import gcd
import json
from random import Random
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")
N = 33
D = (3**N - 1)//2
SITES = range(N)
ROOT = Path(__file__).resolve().parent

def wire(x,den):
    a = 2*x
    return tuple((v % (2*den))*9//(2*den) for v in (a,a+den,-a,den-a))

def anon(seq):
    names = {}
    return tuple(names.setdefault(x,len(names)) for x in seq)

def make():
    # Direct four-wire simulation in the old gain-nine protocol. Both axes
    # scrambled. No position labels or shared report alphabet in 'screens'.
    rng = Random(321471)
    j = (D+1)//2
    starts = [j * pow(9,k,D) % D for k in SITES]
    rng.shuffle(starts)
    tests = list(SITES)
    rng.shuffle(tests)
    assert len(set(starts))==N and j*9**N % D == j
    screens = []
    for t in tests:
        words = [wire(x*9**t % D,D) for x in starts]
        assert anon(words)==anon([18*(x*9**t % D)//D for x in starts])
        assert sorted(Counter(words).values())==[1,1,31]
        perm = [0,1,2]
        rng.shuffle(perm)
        screens.append([perm[v] for v in anon(words)])
    return dict(screens=screens, order=[tests.index(i) for i in SITES], numerators=starts)

def failure_oracle(screens):
    # No grid, coordinate, label, shift or adjacency information.
    m = len(screens[0])
    for dropped in combinations(range(len(screens)),3):
        retained = [col for t,col in enumerate(screens) if t not in dropped]
        distinct = len(set(zip(*retained)))
        if distinct < m:
            assert distinct == m-1
            yield dropped

def walk(n,edges,cyclic):
    adj = [set() for _ in range(n)]
    for a,b in edges:
        adj[a].add(b)
        adj[b].add(a)
    assert sorted(map(len,adj)) == ([2]*n if cyclic else [1,1]+[2]*(n-2))
    start = min(range(n),key=lambda v:len(adj[v]))
    result = [start]
    while len(result)<n:
        unused = sorted(adj[result[-1]] - set(result))
        assert unused
        result.append(unused[0])
    assert (result[0] in adj[result[-1]]) == cyclic
    return result

def decode(n,failures):
    counts = Counter(p for group in failures for p in combinations(sorted(group),2))
    return walk(n,[e for e,value in counts.items() if value==2],True)

def equivalent(a,b):
    return any(a == b[k:]+b[:k] for b in (b,b[::-1]) for k in range(len(a)))

def check(data):
    panels = data["screens"]
    failures = list(failure_oracle(panels))
    recovered = decode(len(panels),failures)
    # Only now unseal generator coordinates.
    order = data["order"]
    fine = [order[17*i % N] for i in SITES]
    assert equivalent(recovered,fine)
    assert len(failures)==33
    assert {tuple(sorted(fine[(k+s)%N] for s in range(3))) for k in SITES}==set(failures)
    assert equivalent([recovered[2*k%N] for k in SITES],order)
    rows = list(zip(*[panels[p] for p in fine]))
    # Independently certify the all-subsets criterion via the distinguishing
    # set of every row pair. No enumeration of 2^33 sets is needed.
    differences = Counter(frozenset(k for k in SITES if a[k]!=b[k])
                          for a,b in combinations(rows,2))
    expected = Counter(frozenset((i,(i-1)%N,j,(j-1)%N)) for i,j in combinations(SITES,2))
    assert differences==expected
    assert Counter(len(s) for s in differences.elements())=={3:33,4:495}
    print("Single orbit: 33 distinct starts and 33 tests, 528 pair separation sets.")
    print("Triple erasures: 5456 tested, 33 failed, 5423 succeeded.")
    print("Recovered finer cycle (arbitrary origin and orientation):",*recovered)
    # Enumerate all independent 16-sets in the finer cycle by recursion.
    def match(start,chosen):
        if len(chosen)==16:
            if chosen[-1]-chosen[0]<32:
                yield tuple(chosen)
            return
        for i in range(start,N-2*(15-len(chosen))):
            yield from match(i+2,chosen+[i])
    best = list(match(0,[]))
    assert len(best)==len(set(best))==33
    for group in best:
        assert len({tuple(row[p] for p in group) for row in rows})==33
    occ = Counter(p for group in best for p in combinations(group,2))
    assert max(occ.values())==15
    assert equivalent(walk(N,[p for p in occ if occ[p]==15],True),
                      [2*k%N for k in SITES])
    print("Optimal panels: 33. Maximal pair co-occurrence 15 recovers the gain-nine cycle.")
    results = []
    for s in range(1,N):
        observed = []
        length = None
        for l in range(1,N+1):
            observed.append((l-1)*s%N)
            if len({tuple(r[i] for i in observed) for r in rows})==N:
                length=l
                break
        if gcd(s,N)==1:
            h=pow(s,-1,N)
            assert length==32-min(h,N-h)
            for phase in SITES:
                for m in (length-1,length):
                    cols=[(phase+i*s)%N for i in range(m)]
                    assert (len({tuple(r[i] for i in cols) for r in rows})==N)==(m==length)
            if s<17:
                results.append((s,length))
        else:
            assert length is None
    assert [s for s,l in results if l==16]==[2]
    print("Ternary stride up to sign / shortest identifying prefix:",results)
    return dict(failures=failures, fine=recovered, lengths=results)

def small():
    # Check reversal on all rows. Check all subsets on both banks through length 9, then on the orbit at 11.
    for n in (3,5,7,9,11):
        den = (3**n-1)//2
        assert gcd(den,18)==1
        witnesses = [((den+1)//2)*3**t % den for t in range(n)]
        profiles = []
        for j in range(1,den):
            r = tuple(18*(j*3**t % den)//den for t in range(n))
            b,A = divmod(4*j,2*den)
            assert 0<A<2*den and (2*b+A)%4==0
            rev = sum(((A//(3**t))%3)*3**(n-1-t) for t in range(n))
            j2 = (2*den*b+rev)//4
            assert j2*4==2*den*b+rev and 1<=j2<den
            for t,i in enumerate(r):
                x,v = divmod(i,9)
                d,e = divmod(v,3)
                assert 18*(j2*pow(3,(-t-2)%n,den)%den)//den==9*((x+d+e)%2)+3*e+d
            profiles.append(r)
        for mask in range(2**n):
            group = [i for i in range(n) if mask>>i&1]
            goal = len(set(group)|{(i+1)%n for i in group})>=n-1
            def identifies(bank):
                seen = set()
                for w in bank:
                    key = tuple(w[i] for i in group)
                    if key in seen:
                        return False
                    seen.add(key)
                return True
            assert identifies([profiles[j-1] for j in witnesses])==goal
            if n<=9:
                assert identifies(profiles)==goal
        print("Length",n,"mirror on",den-1,"rows; all subsets checked on",
              "both tables" if n<=9 else "the single orbit")

if __name__=='__main__':
    data = make()
    derived = check(data)
    file = ROOT/'orbit.json'
    packed = json.dumps(dict(**data,**derived),separators=(",",":"))+"\n"
    if sys.argv[1:]==["--write"]:
        file.write_text(packed)
    assert file.read_text()==packed
    small()
