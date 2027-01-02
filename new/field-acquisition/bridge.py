"""Exact arithmetic synthesis. Python >=3.10, standard library. Little-endian masks."""
from itertools import combinations, product, count
from fractions import Fraction as F
from math import prod, isqrt
import json

P = (3, 5, 11, 13, 19, 29)
OLD = (1, 2, 4, 8, 16, 32, 27, 45, 14, 48)

def dot(x, y):
    return (x & y).bit_count() % 2

def pack(bits):
    return sum(b << i for i, b in enumerate(bits))

def value(s, p=P):
    return prod(q for i, q in enumerate(p) if s >> i & 1)

def prime(q):
    return q > 1 and all(q % i for i in range(2, isqrt(q)+1))

def signs(q, p):
    return pack(pow(x, q//2, q) == q-1 for x in p)

def eps(p):
    return pack(x % 4 == 3 for x in p)

def price(factors, inverse):
    # Keep the larger product upstairs. Inverse factors are permitted only in this menu.
    m = prod(factors)
    cuts = [1]
    if inverse:
        cuts += [prod(z) for k in range(1, len(factors)) for z in combinations(factors, k)]
    return min((max(x,m//x), min(x,m//x), tuple(sorted(factors))) for x in cuts)

def templates(a, p, odd):
    # counts of visible 1 mod 4, visible 3 mod 4, invisible 3 mod 4
    if a == 0:
        yield (0,0,0)
        return
    for u,v,w in product(range(3), range(3 if odd else 1), range(2 if odd else 1)):
        if u+v > 2:
            continue
        dy = eps(p) if (v+w)%2 else 0
        b = (a if (u+v)%2 else 0) ^ dy
        if dy not in (0,a) or (b and (b != a or b.bit_count()!=1)):
            continue
        if u+v or dy or b:
            yield u,v,w

def menu(p, masks, odd=False, inverse=False):
    assert len(set(p))==len(p) and all(x>2 and prime(x) for x in p)
    shapes = {a:list(templates(a,p,odd)) for a in masks}
    need = {}
    for a, options in shapes.items():
        assert 0 <= a < 1<<len(p)
        for u,v,w in options:
            for key,t in [((a,1),u),((a,3),v),((0,3),w)]:
                if t:
                    need[key] = max(need.get(key,0),t)
    bank = {k:[] for k in need}
    missing, candidates, primes, last = sum(need.values()), 0, 0, 1
    # Simple deterministic scan, deliberately no free prime oracle
    for q in count(3 if odd else 9, 2 if odd else 8):
        if not missing:
            break
        candidates += 1
        last = q
        if q in p or not prime(q):
            continue
        primes += 1
        k = (signs(q,p),q%4)
        if len(bank.get(k,[])) < need.get(k,0):
            bank[k].append(q)
            missing -= 1
    costs = {}
    for a, options in shapes.items():
        costs[a] = min(price(bank.get((a,1),[])[:u]+bank.get((a,3),[])[:v]+
                             bank.get((0,3),[])[:w], inverse) for u,v,w in options)
    return costs, dict(candidates=candidates, primes=primes, last=last)

def basis(rows):
    piv = {}
    for x in rows:
        while x:
            j = x.bit_length()-1
            if j not in piv:
                piv[j] = x
                break
            x ^= piv[j]
    return list(piv.values())

def repair(n, record, targets):
    """Full cube, reliable linear record. Emit original target rows and collision certificates."""
    kept = list(record)
    trace = []
    # Track row operations on the dual basis. Solve R d = 0, a d = 1.
    for a in targets:
        if not 0 <= a < 1<<n:
            raise ValueError(a)
        piv = {}
        for x,y in [(x,0) for x in kept]+[(a,1)]:
            while x:
                j = x.bit_length()-1
                if j not in piv:
                    piv[j] = (x,y)
                    break
                z,b = piv[j]
                x,y = x^z,y^b
        if x:
            d = 0
            for j,(z,b) in sorted(piv.items()):
                d |= (dot(z,d)^b)<<j
            assert all(dot(r,d)==0 for r in kept) and dot(a,d)
            trace.append((a,d))
            kept.append(a)
    return trace

def encode(s, rows):
    return pack(dot(s,r) for r in rows)

def hamming(rows):
    k = len(rows)
    if not k:
        return [],[]
    r = next(i for i in count() if 1<<i >= k+i+1)
    cols = [i for i in range(1,1<<r) if i.bit_count()>1][:k] + [1<<j for j in range(r)]
    checks = [value_xor(a for a,c in zip(rows,cols) if c>>j&1) for j in range(r)]
    return list(rows)+checks,cols

def value_xor(xs):
    v = 0
    for x in xs:
        v ^= x
    return v

def failures(cases, reads, t=0, e=0):
    """cases = (source, reliable record, required answer). Exact distance deficits."""
    for (x,r,y),(z,b,w) in combinations(cases,2):
        if r == b and y != w:
            d = 2*t+e+1-sum(f(x)!=f(z) for f in reads)
            if d>0:
                yield x,z,d

def optimal(costs):
    # m=10,k=6 implies no duplicate or zero rows (see THEOREM).
    order = sorted((costs[a][0],a) for a in costs if a)
    trials = 0
    for j,(h,a) in enumerate(order):
        for part in combinations([i for _,i in order[:j]],9):
            trials += 1
            rows = part+(a,)
            if all(encode(d,rows).bit_count()>=3 for d in range(1,64)):
                return dict(height=h, rows=rows, trials=trials, cheaper=j)
    raise ValueError("unattainable")

def height(h):
    return max(h.numerator,h.denominator)

def metrics(xs):
    depths = sorted(set(F(2*v,u+v) for u,v,_ in xs))
    gap = min(b-a for a,b in zip(depths,depths[1:]))
    bits = next(b for b in count() if F(2,1<<b)<gap)
    return dict(gap=str(gap), absolute_error_bits=bits, min_h=str(min(depths)),
                max_height=max(height(f) for f in depths),
                h_bits=sum(f.numerator.bit_length()+f.denominator.bit_length() for f in depths),
                ratio_bits=sum(u.bit_length()+v.bit_length() for u,v,_ in xs),
                factors=sum(len(fs) for u,v,fs in xs),
                folds=sum(max(len(fs)-1,0) for u,v,fs in xs))

def report():
    out = {}
    for odd,inverse in product((False,True),repeat=2):
        name = ('odd' if odd else 'strict') + ('Fraction' if inverse else 'Integer')
        bank, search = menu(P,range(64),odd,inverse)
        best = optimal(bank)
        best.update(metrics([bank[a] for a in best['rows']]))
        out[name] = dict(bank=bank, search=search, best=best, all=metrics(list(bank.values())),
                         peak=max((u,a) for a,(u,v,_) in bank.items()))
    bank = out['strictInteger']['bank']
    out['original'] = dict(rows=OLD, **metrics([bank[a] for a in OLD]))
    out['data'] = metrics([(value(s),1,()) for s in range(64)])
    out['trace'] = repair(6,[],[1,2,4,8,16,32]+list(OLD))
    out['primes'] = P
    return out

if __name__=='__main__':
    print(json.dumps(report(),indent=2))
