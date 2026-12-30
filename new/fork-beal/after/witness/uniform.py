"""Small exact controls and scale data. No learned chart or external input."""
from pathlib import Path
from itertools import product, permutations
from math import factorial, prod
from scale.scale import gamma, encode, decode
import json
import sys

root = Path(__file__).resolve().parent


def check_small(v, cs):
    assert v <= 3
    code = encode(v, cs)
    assert decode(code) == (v, cs)
    answers = [''.join(map(str, x)) for x in product(range(2), repeat=v)
               if all(any(x[i] == val for i, val in c) for c in cs)]
    return dict(clauses=cs, bits=code, size=len(code), models=answers)


def guarded():
    out = {}
    for a in (0, 1):
        # G = u AND (u=a), with new prefix x and switch s.
        cs = [[(0, 1)], [(1, 0), (2, 1)], [(1, 0), (2, a)]]
        row = [check_small(3, cs + extra) for extra in ([], [[(1, 0)]], [[(1, 1)]])]
        assert [len(r['models']) for r in row] == [2+a, 2, a]
        out[a] = row
    return out


def shift():
    tests = 0
    rows = []
    for m in range(1, 11):
        for t in range(m+1):
            for s in range(1, 2**(m+1)):
                if (s >> t) & 1:
                    continue
                omitted = [i for i in range(m+1) if (s >> i) & 1]
                u = t+1 if max(omitted) > t else t-1
                assert 0 <= u <= m and (u+t) % 2
                for i in range(m+2):
                    assert (u >= i) == (t >= i+1 or (t >= max(0,i-1) and max(omitted) >= i))
                tests += 1
                if len(omitted) == 1:
                    rows.append([m, t, omitted[0], u])
    return dict(checked=tests, single=rows)


def tagged(p, i, b):
    cs = [[(0, int(a)), (0, 1-int(a))] for a in format(i, '0%db' % p)] + [[(0, b)]]
    r = check_small(2, cs)
    assert r['size'] == 9 + 7*p + len(gamma(p+2))
    assert r['models'] == [str(b)+'0', str(b)+'1']
    return r


def compare(p, i, j):
    h = 0
    for a in range(p):
        x, y = (i >> a) & 1, (j >> a) & 1
        h ^= (x ^ y) & (y ^ h)
    return h


def tags():
    sizes = []
    for p in range(1, 25):
        q = 2**p
        f = tagged(p, 0, 1)
        assert f['size'] == tagged(p, q-1, 0)['size']
        sizes.append(dict(p=p, clauses=p+1, bits=f['size'], rank=q-1,
                          products=p+1, D_width=2*p+1, pair_width=2*p+2))
        if p <= 8:
            assert all(compare(p,i,j) == (i < j) for i in range(q) for j in range(q))
            for i in range(q):
                for b in range(2):
                    tagged(p,i,b)
        if p <= 4:
            # Test every translation direction on D. D ignores only the right answer.
            v = [b * int(i < j) for b,i,j in product(range(2), range(q), range(q))]
            assert not any(all(v[x] == v[x^d] for x in range(len(v))) for d in range(1,len(v)))
    # Every multiset of tags and every answer word for m <= 4 at p=2.
    counts = []
    for m in range(1, 5):
        parts = [{}, {}, {}]
        for a in product(range(4), repeat=m):
            for b in product(range(2), repeat=m):
                d = tuple(b[i] * (a[i] < a[j]) for i,j in product(range(m), repeat=2))
                e = tuple(b[i]^b[j] for i,j in product(range(m), repeat=2))
                for t,k in zip(parts, (d, (d,e), (d,e,b))):
                    t.setdefault(k, set()).add(b)
        mx = [max(map(len,t.values())) for t in parts]
        assert mx == [2**m,2,1]
        counts.append(dict(m=m, records=[len(t) for t in parts], worst=mx))
    return dict(scale=sizes, lists=counts,
                example=[tagged(3,i,b) for i in range(8) for b in range(2)])


def stops():
    out = []
    cases = [[[1,1],[1,1]], [[1,0],[1,0]], [[1,0],[0,1]], [[1,2],[3,4]],
             [[1,1,0],[0,1,1],[1,0,1]], [[1,1,1],[1,1,1],[1,1,1]]]
    for a in cases:
        n = len(a)
        w = [[1] + row for row in a]
        y = ''.join(str((n-j)%2) for j in range(n))
        hits = []
        for t in product(range(n+1), repeat=n):
            if ''.join(str(sum(k > j for k in t)%2) for j in range(n)) == y:
                hits.append([t, prod(w[i][t[i]] for i in range(n))])
        assert len(hits) == factorial(n)
        assert sorted(t for t,z in hits) == list(permutations(range(1,n+1)))
        mass = sum(z for t,z in hits)
        assert mass == sum(prod(a[i][p[i]] for i in range(n)) for p in permutations(range(n)))
        out.append(dict(A=a, hits=hits, word=y, count=len(hits), mass=mass,
                        total_mass=prod(map(sum, w)), total_count=(n+1)**n))
    return out


if __name__ == '__main__':
    data = dict(guard=guarded(), shifts=shift(), tags=tags(), stops=stops())
    path = root / 'controls.json'
    src = json.dumps(data, separators=(',', ':'))+'\n'
    if '--write' in sys.argv:
        path.write_text(src)
    assert path.read_text() == src
    print('PASS 6 guards,', data['shifts']['checked'],'omission sets, 24 tag sizes,',
          '87380 tag comparisons, 4 list lengths, 6 weighted stop fixtures')
