"""Independent binary enumeration. No runner, proof modules or repository code needed."""
from itertools import combinations
import json

if not __debug__:
    raise RuntimeError('Run without -O')

def check(n):
    v = range(1 << n)
    pos = range(1, 1 << n)
    def dot(x, y):
        return sum((((x >> i) & 1) & ((y >> (i ^ 1)) & 1)) for i in range(n)) % 2
    B = [[dot(x, y) for y in v] for x in v]
    T = [[y ^ (x * B[x][y]) for y in v] for x in v]
    P = [[(x ^ y) * B[x][y] for y in v] for x in v]
    def substitute(x,y):
        return y ^ P[y][P[y][x]]
    assert all(substitute(x,y)==T[x][y] for x in v for y in v)
    counts = dict(silent=0,positive=0,matrix_entries=0,decodings=0,
                  assignments=0,bit_retained=0,silent_injective=0)
    for z in pos:
        A = tuple(T[z])
        maps = []
        positive = []
        for x in pos:
            y = x ^ z
            if x >= y:
                continue
            C = tuple(T[y][T[x][w]] for w in v)
            def term(x,y,w):
                return T[P[y][P[x][y]]][T[y][T[x][w]]]
            M = tuple(term(x,y,w) for w in v)
            assert M == tuple(term(y,x,w) for w in v)
            assert M == (A if B[x][y] else C)
            assert all(B[w][M[w]]==B[z][w] for w in v)
            assert all(B[M[t]][M[w]]==B[t][w] for t in v for w in v)
            if B[x][y]:
                counts['positive'] += 1
                assert B[z][C[z]] == 1
                positive.append(M)
                continue
            counts['silent'] += 1
            assert C != A
            maps.append(C)
            assert all(C[w]==substitute(y,substitute(x,w)) for w in v)
            for w in v:
                if B[z][w]:
                    hit = w ^ C[w]
                    assert {hit,hit^z}=={x,y} and B[hit][w] and not B[hit^z][w]
                    assert C[w] == P[hit][w] and hit != z
                    counts['decodings'] += 1
                for t in v:
                    minor = (B[x][t] & B[y][w]) ^ (B[y][t] & B[x][w])
                    assert (B[t][A[w]] ^ B[t][C[w]])==minor
                    counts['matrix_entries'] += 1
        m = (1 << (n-2)) - 1
        assert len(maps)==m and len(positive)==m+1 and set(positive)=={A}
        assert len(set(maps+[A]))==m+1
        # Each silent pair independently gets A or its own C. 1 chooses A.
        # This intentionally includes nonuniform assignments.
        kept = injective = 0
        for mask in range(1 << m):
            chosen = {A if mask & (1 << i) else C for i,C in enumerate(maps)}
            kept += A not in chosen
            injective += len(chosen)==m
        assert kept==1 and injective==m+1
        counts['assignments'] += 1 << m
        counts['bit_retained'] += kept
        counts['silent_injective'] += injective
    assert counts['positive']+counts['silent']==len(list(combinations(pos,2)))
    return {'n':n, 'profiles':len(v), 'sums':len(pos), **counts}

print(json.dumps([check(n) for n in [2,4,6]],indent=2))
