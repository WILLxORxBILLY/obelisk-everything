"""Small arithmetic/graph controls. No SAT solver or policy enumeration."""
from pathlib import Path
import json
from collections import defaultdict
from sympy import Poly, ZZ
from spectral import verify, x, lp, rows, Fraction

ROOT = Path(__file__).resolve().parent
DATA = ROOT/'evidence'


def upward(x, d):
    return (x+d-1)//d


def splitter(m, t):
    # Heap numbering 1..D-1, last level emits two wires per node.
    # The external wire is a boundary condition, identical at both copies.
    d = 1 << (m-1).bit_length()
    inputs = defaultdict(list)
    outputs = []
    for i in range(1, d):
        for j in range(2):
            u = 2*i+j
            dest = u if u < d else (1 if u < 2*d-m else None)
            for b in range(2):
                if dest is None:
                    outputs.append((i,b))
                else:
                    inputs[dest,b^j].append((i,b))
    assert len(outputs) == 2*m
    v = {(i,b):1 for i in range(1,d) for b in range(2)}
    for iteration in range(4096):
        nxt = {s:max(1,upward(sum(v[j] for j in inputs[s])+t*(s[0]==1),2)) for s in v}
        if nxt == v:
            break
        assert all(nxt[k]>=v[k] for k in v)
        v = nxt
    else:
        raise AssertionError("test budget")
    assert all(v[s] == upward(t,m) for s in outputs)
    return iteration


def local():
    steps = penalties = losses = 0
    for m in range(3,33):
        for t in range(1,3*m+3):
            steps += splitter(m,t)
            window = [upward(t+j,m) for j in range(m)]
            for h in range(m):
                cost = m*(sum(window)-window[h]+upward(t+h+1,m))
                assert cost == m*(t+m-1+int((t+h)%m==0))
                penalties += 1
    for k in range(1,18):
        b = 1<<k
        for y in range(1,2001):
            loss = y-sum(upward(y,1<<j) for j in range(1,k+1))
            assert y-k*b <= b*loss <= y
            losses += 1
    print("Two-layer feedback m=3..32:",steps,"strict rounds,",penalties,"penalties,",losses,"chain losses")


def rational(g, proof):
    den = int(proof["den"])
    p = list(map(int,proof["prices"]))
    c = list(map(int,proof["numerators"]))
    a = [0]*g["states"]
    assert den > 0 and len(a) == len(c) and min(c) >= den
    for (_,i,s),w in zip(g['rows'],p,strict=True):
        assert w >= 0 and 2*c[i] >= sum(c[j] for j in s)
        a[i] += 2*w
        for j in s:
            a[j] -= w
    assert max(a) <= den and sum(c)-den*len(a) == -sum(a)
    return c,den


def sample():
    example = json.loads((DATA/'example.json').read_text())
    g = example["graph"]
    a = example["allocation"]
    c,d = rational(g,a["evidence"]["lp"])
    lo = [upward(i,d) for i in c]
    slack = a["evidence"]["slack"]
    z,r = rational(slack["graph"],slack["certificate"])
    hi = [i//r for i in z[:len(lo)]]
    assert lo == list(map(int,a["lower"])) and hi == list(map(int,a["upper"]))
    exact = lo[:]
    for _,i,s in g["rows"]:
        exact[i] = max(exact[i],upward(sum(exact[j] for j in s),2))
    assert list(map(sum,[lo,exact,hi])) == [10,11,12]
    print("Two independent LP equalities. Lower, exact, executable = 10, 11, 12 codes. Four bits each.")


def spectra():
    old = {e['name']:e['growth'] for e in map(json.loads,(ROOT.parent/'blueprint-cyclic/evidence/controllers.jsonl').read_text().splitlines())}
    seen = set()
    for line in (DATA/'spectral.jsonl').read_text().splitlines():
        entry = json.loads(line)
        verify(entry)
        c,name = entry["certificate"], entry['name']
        assert name not in seen
        seen.add(name)
        if name in old:
            g = old[name]
            assert (entry['graph'],c['radix']) == (g['graph'],g['radix'])
            regime = 'bounded' if c['d']==0 else 'critical'
            if c['lambda_interval']!=['1','1']:
                regime = 'exponential'
            assert regime == g["regime"],(name,regime,g['regime'])
        if name.startswith('chain.'):
            assert c["d"] == int(name[-1])
        if name.startswith('phi.'):
            k = int(name[-1])
            det = Poly.from_list(c['det'],x,domain=ZZ)
            assert det == Poly(x**2-x-1,x,domain=ZZ)**k and c['d'] == k-1
        if name == 'switch':
            assert lp(rows(entry['graph'],1),Fraction(4))[0] is None
            assert entry['candidates'] > 1 and c['beta']==['4','4']
        if name == 'shift':
            assert c['mult']==2 and min(c['orders'])==1 and c['d']==0
        if name in ('free','sync','sync.spare','diagonal'):
            assert c['d']==int(name=='sync') and c['lambda_interval']==['1','1']
    assert len(seen)==28 and set(old)<=seen
    print("28 policy witnesses rechecked without search. 19 old regimes, degrees through 5, three irrational chains.")


if __name__=='__main__':
    local()
    sample()
    spectra()
