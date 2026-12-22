"""Finite cross-checks of the exact proofs. Standard library only."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product
import json
from pathlib import Path
import emit
from records import histories, measure, minimum, reduction, report


def subsets(items):
    xs = list(items)
    for r in range(len(xs)+1):
        yield from combinations(xs, r)


def det(y):
    a,b,p,s = y
    return a*b-p*p-s*s


@lru_cache(None)
def neutral(n, k):
    # Recover the increment on the lower projector via polarization of
    # time and radial columns of the actual table after the quiet ticks.
    time, radial, _, _ = emit.run(emit.table(n), [True]*k + [False, False])
    y = tuple(F(t-r, 2) for t, r in zip(time, radial))
    return det(y)


@lru_cache(None)
def slots(n, k, w):
    assert n >= k >= abs(w) and (k+w)%2 == 0
    arms = ([emit.arms[0]]*((k+w)//2) + [emit.arms[1]]*((k-w)//2)
            + [emit.I]*(n-k))
    fields = [emit.arm(arm, (0,1,0,0)) for arm in arms]
    return det(tuple(F(sum(column), n) for column in zip(*fields)))


def brute(data):
    return {frozenset(h) for h in subsets(data['packets'])
            if Counter(r for j in h for r in data['packets'][j]['hits'])
            == Counter(data['counters'])}


def one():
    data = json.loads(Path('example.json').read_text())
    assert data == reduction(1, [(0,1,2)])
    hs = list(histories(data))
    assert set(hs) == brute(data) and len(hs) == 2
    assert report(data, 'early', 6)['possible_u'] == ['0','2/3']
    assert report(data, 'signed', 12)['possible_u'] == ['2/9','11/36']
    assert report(data, 'neutral', 6)['possible_u'] == ['2/3']
    for h in hs:
        print(' '.join(sorted(h)), 'early=', measure(data,h,'early',6),
              'signed=', measure(data,h,'signed',12), 'final=',measure(data,h,'neutral',6))
    # Unrelated binary choices require two measurements if both affect the total.
    pair = dict(counters=['A','B'],packets={
        c+str(t): dict(early=bool(t), sign=1, hits=[c])
        for c in 'AB' for t in [0,1]}, baseline=['A0','B0'])
    assert len(report(pair,'early',6)['minimum_fixed_inspections']) == 2
    for bad,mode,n in [(dict(data,baseline=[]),'early',6), (data,'signed',3),
                       (data,'early',1)]:
        try:
            report(bad,mode,n)
        except ValueError:
            pass
        else:
            raise AssertionError('Failed to reject invalid input')
    print('Tiny instance: 256 binary histories tried. Two-bit control and 3 rejections passed.')


def families():
    q = 2
    all_triples = list(product(*[range(a,3*q,3) for a in range(3)]))
    counts = Counter()
    for family in subsets(all_triples):
        covers = {frozenset(f'x{j}' for j in sub) for sub in subsets(range(len(family)))
                  if sorted(i for j in sub for i in family[j]) == list(range(3*q))}
        counts['ambiguous' if covers else 'forced'] += 1
        counts['covers'] += len(covers)
        for uniform in [False,True]:
            data = reduction(q, family, uniform)
            actual = list(histories(data))
            expected = {frozenset(data['baseline'])} | {
                frozenset(f'b{i}' for i in range(3*q)) | cover for cover in covers}
            assert len(actual) == len(expected) and set(actual) == expected
            if not uniform:
                vals = {h:measure(data,h,'neutral',6*q) for h in actual}
                assert set(vals.values()) == {F(1,2)} | ({F(2,3)} if covers else set())
                assert all(v == neutral(6*q,len(h)) for h,v in vals.items())
                continue
            for packet in data['packets'].values():
                colors = [(int(r[1:])+{'E':0,'R':1,'S':0,'T':2}[r[0]])%3
                          for r in packet['hits']]
                assert sorted(colors) == [0,1,2]
            e, s = {}, {}
            for h in actual:
                assert len(h) == 4*q
                k = sum(data['packets'][j]['early'] for j in h)
                w = sum(data['packets'][j]['sign'] for j in h)
                assert k == 4*q*int('c0' in h)
                e[h] = measure(data,h,'early',6*q)
                s[h] = measure(data,h,'signed',12*q)
                assert e[h] == neutral(6*q,k) and s[h] == slots(12*q,len(h),w)
            assert set(e.values()) == {F(2,3)} | ({F(0)} if covers else set())
            assert set(s.values()) == {F(11,36)} | ({F(2,9)} if covers else set())
            assert len(minimum(data['packets'], e)) == len(minimum(data['packets'], s)) == int(bool(covers))
            final = neutral(6*q,4*q)
            early = max(e.values())
            late = max(final-v for v in e.values())
            assert early+late-final == max(e.values())-min(e.values())
            assert (early+late == final) == (not covers)
            counts['histories'] += len(actual)
    print('Three groups of two elements, all 256 triple families:',dict(sorted(counts.items())))
    assert counts == dict(forced=81, ambiguous=175, covers=256, histories=512)


@lru_cache(None)
def walks(k):
    """Compose literal congruences on the four coordinate vectors."""
    origin = tuple(int(i==j) for i in range(4) for j in range(4))
    ans = []
    for word in product(emit.arms, repeat=k):
        out = []
        for j in range(4):
            y = origin[4*j:4*j+4]
            z = y
            for arm in word:
                z = emit.arm(arm,z)
            assert det(y) == det(z)
            out.extend(a-b for a,b in zip(z,y))
        ans.append(tuple(out))
    return tuple(ans)


def score(k,x):
    # Unit gain multiplies the lower→upper entry in the stored matrix.
    return F(sum(sum((v-(x if j==4 else 0))**2 for j,v in enumerate(out))
                 for out in walks(k)),len(walks(k)))


def allocation():
    count = 0
    for n in range(2,6):
        for K in range(7):
            x = F(K,n)
            costs = [score(k,x) for k in range(K+1)]
            maximum = F(K*K*(n-1),n) + 2*K*(K-1) + 5*K
            assert costs[K]+(n-1)*costs[0] == maximum
            for ks in product(range(K+1),repeat=n):
                if sum(ks) > K:
                    continue
                assert sum(costs[k] for k in ks) <= maximum
                count += 1
            # Asymmetric alternative. Check exact average excess over all locations.
            guesses = [x+F((-1)**i,i+1) for i in range(n)]
            losses = [sum(score(K if i==j else 0,g) for j,g in enumerate(guesses))
                      for i in range(n)]
            assert sum(losses)/n-maximum == sum((g-x)**2 for g in guesses) > 0
    print('Raw maps: 127 sign paths, 4 basis inputs, n=2..5, K=0..6,',
          count, 'allocations and 28 asymmetric controls.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable Python assertions')
    one()
    families()
    allocation()
    print('All exact checks passed.')
