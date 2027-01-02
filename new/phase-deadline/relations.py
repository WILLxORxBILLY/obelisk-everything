"""Exact relation tables. The kernel routine follows 26/nine.py at 813ebe5."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from multiprocessing import Pool
import sys

N = 10
SIZE = 1 << N

def kernel(r):
    groups = defaultdict(list)
    for h in range(SIZE):
        groups[(h.bit_count(), (h & r).bit_count())].append(h)
    rows = []
    for words in groups.values():
        if len(words) == 1:
            continue
        pivots = {}
        for w in words:
            # Transposed word, path from index zero. Four bits per exponent.
            paths = [(0, 0)]
            for j in range(N):
                base = 16 * (((w >> j) & 1) + 2 * ((r >> j) & 1))
                paths = [(b, key + (1 << (base + 4*a + 8*b)))
                         for a, key in paths
                         for b in ((0, 1) if base else (a,))]
            col = Counter(key for _, key in paths)
            rel = {w: 1}
            while col:
                p = min(col)
                if p not in pivots:
                    pivots[p] = col, rel
                    break
                ref, vec = pivots[p]
                s = col[p] // ref[p] if col[p] % ref[p] == 0 else F(col[p], ref[p])
                for dest, src in ((col, ref), (rel, vec)):
                    for j, b in src.items():
                        v = dest.get(j, 0) - s*b
                        if v:
                            dest[j] = v
                        else:
                            dest.pop(j, None)
            else:
                rows.append(rel)
    return rows

def prune(rows):
    # Congruence support screen. Always check systematic coordinates first.
    if len(rows) > 55:
        return rows
    while rows and all(x.denominator == 1 for y in rows for x in y.values()):
        counts = Counter(j for y in rows for j in y)
        assert all(any(counts[j] == 1 and x == 1 for j,x in y.items()) for y in rows)
        labels = [0]*SIZE
        for i, y in enumerate(rows):
            for j, x in y.items():
                labels[j] |= (int(x) % 2) << i
        blocks = defaultdict(list)
        for j, label in enumerate(labels):
            if label:
                blocks[label].append(j)
        zeros = []
        for H in blocks.values():
            span = {H[0]}
            for j in H[1:]:
                span |= {x ^ H[0] ^ j for x in span}
            if any(not labels[x] for x in span):
                zeros.append(H[0])
        if not zeros:
            break
        for j in zeros:
            k = next((k for k in rows if j in k), None)
            if k is None:
                continue
            new = []
            for v in rows:
                if v is k:
                    continue
                if j in v:
                    s = F(v[j], k[j])
                    v = {a: w for a in v.keys() | k.keys()
                         if (w := v.get(a, 0) - s*k.get(a, 0))}
                new.append(v)
            rows = new
    return rows

def classes(rows):
    # Exact interning of tuples of Walsh values, keeping both orientations.
    pos, neg = [0]*SIZE, [0]*SIZE
    for y in rows:
        X = [0]*SIZE
        for j, b in y.items():
            X[j] = int(b) if b.denominator == 1 else b
        d = 1
        while d < SIZE:
            for j in range(0, SIZE, 2*d):
                for a in range(j, j+d):
                    u, v = X[a], X[a+d]
                    X[a], X[a+d] = u+v, u-v
            d *= 2
        codes = {}
        pos = [codes.setdefault((u,b), len(codes)) for u,b in zip(pos,X)]
        neg = [codes.setdefault((u,-b), len(codes)) for u,b in zip(neg,X)]
        assert pos[0] == neg[0] == 0
    return [min(x,y) for x,y in zip(pos,neg)]

def generate(i):
    rows = kernel(i)
    cut = prune(rows)
    return i, len(rows), len(cut), classes(cut)

if __name__ == '__main__':
    with Pool(int(sys.argv[1]) if len(sys.argv)>1 else 3) as pool:
        for i, before, after, codes in pool.imap(generate,range(SIZE//2)):
            print(i,before,after,*codes,flush=True)
