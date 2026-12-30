"""Exact measured vs coherent controls for Capacity.md, standard library only."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb, lcm, prod
from pathlib import Path
import csv
import hashlib
import json
import sys

if not __debug__:
    raise RuntimeError("Run with assertions.")
root = Path(__file__).resolve().parent
N = 16


def load(H, use_old):
    path = root / "../signed/atlas" / f"partition{H}.csv"
    print(path.name, hashlib.sha256(path.read_bytes()).hexdigest())
    names, raw = {}, Counter()
    with path.open() as source:
        for row in csv.DictReader(source):
            key = row['name'] if use_old else row['new_record']
            sign, count = int(row['sign']), int(row['count'])
            names.setdefault(key, Counter())[sign] += count
            raw[int(row['name']), int(row['rank']), sign] += count
    assert len(raw) == 4382 and all(w == H*(512 if i < 286 else 1)
                                    for (i,j,s), w in raw.items())
    bins = Counter()
    for row in names.values():
        size = sum(row.values())
        bins[Q(row[1]-row[-1], size)] += Q(size, H*150528)
    assert sum(bins.values()) == 1
    return dict(sorted(bins.items()))


def solve(matrix, rhs):
    rows = [list(v) + [y] for v,y in zip(matrix,rhs)]
    for i in range(len(rows)):
        k = next((k for k in range(i,len(rows)) if rows[k][i]), None)
        if k is None:
            raise ValueError("singular")
        rows[i], rows[k] = rows[k], rows[i]
        rows[i] = [v/rows[i][i] for v in rows[i]]
        for j,row in enumerate(rows):
            if j != i:
                rows[j] = [x-y*row[i] for x,y in zip(row,rows[i])]
    return [row[-1] for row in rows]


def invert(G, F, bins):
    roots = sorted({2*m*m-1 for m in bins})
    k = len(roots)
    def hankel(s):
        return [[G[i+j] for j in range(s)] for i in range(s)]
    coefs = solve(hankel(k), [-g for g in G[k:2*k]]) + [Q(1)]
    assert all(sum(c*x**j for j,c in enumerate(coefs)) == 0 for x in roots)
    try:
        solve(hankel(k+1), G[:k+1])
    except ValueError:
        pass
    else:
        raise AssertionError("rank too high")
    V = [[x**j for x in roots] for j in range(k)]
    out = {}
    for x,w,h in zip(roots,solve(V,G),solve(V,F)):
        a = next(abs(m) for m in bins if 2*m*m-1==x)
        if not a:
            assert h == 0
            out[a] = w
        else:
            for s in [1,-1]:
                if w+s*h/a:
                    out[s*a] = (w+s*h/a)/2
    assert out == bins
    return dict(rank=k, coefficientsAscending=coefs)


def chebyshev(x):
    v = [Q(1),x]
    for _ in range(2*N):
        v.append(2*x*v[-1]-v[-2])
    return v


def clock(lam):
    # Uniform mixture of prime cycles. Verify rational error at every stop.
    primes = [p for p in range(43,87) if all(p%d for d in range(2,p))]
    T = 1024
    estimates = [sum(lam**(n%p) for p in primes)/len(primes)
                 for n in range(T+1)]
    errs = [(y-lam**n)/2 for n,y in enumerate(estimates)]
    assert min(errs) == 0 and max(errs) < Q(1,8)
    assert (1-lam**primes[0])/2 > Q(1,4)  # one cycle fails
    n = errs.index(max(errs))
    return dict(T=T,primes=primes,dimension=2*sum(primes),
                worstStop=n,worstTV=errs[n])


def branch(m):
    q = m.denominator
    a = m.numerator**2
    b = q*q-a
    delta = 1-m*m
    lam = 1-2*delta
    assert q%2 and 0 < lam < 1
    read = [1-c*c for c in chebyshev(m)[:N+1]]
    assert all(p.denominator == q**(2*t) for t,p in enumerate(read))
    # Same transition, different per-letter reversibility.
    def toggle(s,r):
        return s ^ int(r < b)
    def reset(s,r):
        return int(r < (b if s==0 else a))
    for f,radix in [(toggle,1),(reset,2)]:
        incoming = [Counter(f(s,r) for s in (0,1)) for r in range(q*q)]
        assert max(max(c.values()) for c in incoming) == radix
        assert sum(len(c)==1 for c in incoming) == (0 if radix==1 else 2*b)
        assert all(sum(f(s,r)!=s for r in range(q*q)) == b for s in (0,1))
    # An adaptive two-step preparation needs one split.
    w = [a*a,a*b,b*a,b*b]
    z = 4*a*b
    assert read[2] == Q(z,q**4)
    assert z not in {sum(u*x for u,x in zip(mask,w))
                     for mask in product([0,1],repeat=4)}
    j = next(i for i in range(4) if sum(w[:i+1])>z)
    part = z-sum(w[:j])
    split = w[:j]+[part,w[j]-part]+w[j+1:]
    assert min(split)>0 and sum(split)==q**4 and sum(split[:j+1])==z
    return dict(m=m,delta=delta,lam=lam,gapFlip=read,
                uniformPerTick=q*q,resetLetters=2*b,
                twoTickWeights=w,twoTickSplit=split,splitIndex=j,
                gap2Cut=j+1,clock=clock(lam))


def check(label, bins):
    def avg(f):
        return sum(w*f(m) for m,w in bins.items())
    C = [avg(lambda m:chebyshev(m)[2*n+1]) for n in range(N+1)]
    F = [avg(lambda m:m*(2*m*m-1)**n) for n in range(N+1)]
    G = [avg(lambda m:(2*m*m-1)**n) for n in range(N+1)]
    for n in range(N+1):
        assert sum(comb(n,j)*C[(abs(1+2*(n-2*j))-1)//2]
                   for j in range(n+1)) == 2**n*F[n]
    assert F[0]==Q(6,7) and (1-G[1])/2==Q(4,147)
    witness = (F[1]-C[1])/2
    assert witness == avg(lambda m:m*(1-m*m))
    assert witness == (0 if label=="original" else Q(8,343))
    if label != "original":
        d, U = F[0], (1-G[1])/2
        deficit = 1-4*d*d*U-G[2]
        assert deficit == 4*avg(lambda m:(m-d)**2*(1-m*m))
        assert deficit == (0 if label=="H13" else Q(16,204085))
        if not deficit:
            assert bins == {-1:Q(5,78),d:Q(4,39),1:Q(5,6)}
    recovered = invert(G,F,bins)
    controls = [branch(m) for m in bins if 0<abs(m)<1]
    q = lcm(*(m.denominator for m in bins))
    print(label, "biases", [str(m) for m in bins], "rank", recovered["rank"])
    print("C1",C[1],"F1",F[1],"G1",G[1],"oriented difference",witness)
    print("uniform adaptive seed base",q*q, "two-step split controls",len(controls))
    return dict(bins=[dict(m=m,mass=w) for m,w in bins.items()], C=C,F=F,G=G,
                orientedTV=witness,hankel=recovered,controls=controls,
                commonUniformPerTick=q*q)


if '--git' in sys.argv:
    import re
    import subprocess
    peers = set()
    for pin,path in re.findall(r'/blob/([a-f0-9]{40})/([^#)]+)',(root/"Capacity.md").read_text()):
        buf = subprocess.check_output(["git","show",pin+":"+path],cwd=root)
        peers.add(hashlib.sha256(buf).hexdigest())
    assert peers == {
        "719033b8d0ecbeba614600dc48a77cf213f81bc1cf93f7db92cf3a3bc06007ef",
        "7d13215a7358aa3ed1c68eed958415b809c3d19e07b677ae096edc457ba3366b",
        "224941662d4b3f690155d24d9a422092efb3ba75256edf22501da736d529fa0e",
        "1f18eab433598b95a5caaa59050c8ee82e96e896c501baa1649cc8662e810a6b",
        "5177bdae1114fe7279c44d32f0c092b3ca95461f25a4cfb1090b67c409fc4934",
        "84449e40d8f090fb606b8bf973d6950b5dc6ca142c6142d034e0c4927f7721e3",
    }

doc = {key:check(key,load(h,old)) for key,h,old in
       [('original',1,True),('H1',1,False),('H13',13,False)]}
assert doc['H1']['F'][:2]==doc['H13']['F'][:2]
assert doc['H1']['F'][2]!=doc['H13']['F'][2]
print("Second moments separate the two repairs.")
(root/'capacity.json').write_text(json.dumps(doc, indent=2, default=str)+'\n')
print("PASS")
