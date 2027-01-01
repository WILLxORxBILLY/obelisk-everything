"""Independent check of Common_14_Linked.  Words as 4x4 complex matrices: g0 = i X (x) 1, g1 = i Z (x) 1, g2 = 1 (x) i X,
g3 = 1 (x) i Z (squares -1; g0, g1 anticommute, g2, g3 anticommute, the rest commute, as J says); the start thing 5 is g0 g2,
and for the reads opp5, loneopp5, loneall5 it is -g0 g2.
Things as trees of makers (from replay.json's makers list); meanings by xor; pasts as sets of subtrees; round 3 rebuilt from
the rule "makers other" by depth.  Every read of every case is recomputed."""
import json, numpy as np, collections
X = np.array([[0, 1], [1, 0]]); Z = np.array([[1, 0], [0, -1]]); I2 = np.eye(2)
G = [np.kron(1j * X, I2), np.kron(1j * Z, I2), np.kron(I2, 1j * X), np.kron(I2, 1j * Z)]
Jc = [2, 1, 8, 4]
def lab(x): return np.bitwise_xor.reduce([Jc[k] for k in range(4) if x >> k & 1] or [0])
def other(a, b): return bin(int(lab(a)) & b).count('1') & 1
for i in range(4):
    for j in range(4):
        assert np.allclose(G[i] @ G[j], (-1) ** other(1 << i, 1 << j) * G[j] @ G[i])
START = {1: G[0], 2: G[1], 4: G[2], 8: G[3], 5: G[0] @ G[2]}
def base(m):                                          # the reference word of meaning m: rising product of its generators
    M = np.eye(4)
    for k in range(4):
        if m >> k & 1: M = M @ G[k]
    return M
Jr = json.load(open('replay.json')); MK = Jr['makers']; K0 = Jr['meaning']
trees = []
for i, m in enumerate(MK): trees.append(('s', K0[i]) if m is None else (trees[m[0]], trees[m[1]]))
def mean(t): return t[1] if t[0] == 's' else mean(t[0]) ^ mean(t[1])
def word(t, S=None): S = S or START; return S[t[1]] if t[0] == 's' else word(t[0], S) @ word(t[1], S)
START5 = dict(START); START5[5] = -START[5]
def sgn(t, S=None):
    w, b = word(t, S), base(mean(t))
    return 0 if np.allclose(w, b) else 1 if np.allclose(w, -b) else None
def depth(t): return 0 if t[0] == 's' else 1 + max(depth(t[0]), depth(t[1]))
def past(t): return {t} if t[0] == 's' else {t} | past(t[0]) | past(t[1])
# round 3 rebuilt by depth from the rule
things = {('s', m) for m in (1, 2, 4, 8, 5)}
for d in range(3):
    old = list(things)
    for a in old:
        for b in old:
            if a != b and max(depth(a), depth(b)) == d and other(mean(a), mean(b)): things.add((a, b))
r3 = {t for t in things if depth(t) == 3}
bad = int(len(r3) != 3568) + int(r3 != {trees[r['T']] for r in Jr['rows']})
for r in Jr['rows']:
    T = trees[r['T']]; P = past(T)
    made = [u for u in P if u[0] != 's']
    pairs = {frozenset((u, (u[1], u[0]))) for u in made if (u[1], u[0]) in P}
    cnt = collections.Counter(mean(u) for u in P)
    e = dict(tw2=int(bool(pairs)), two=int(len(pairs) >= 2), evenT=int(len(cnt) == 15 and len(set(cnt.values())) == 1))
    if pairs:
        u, v = tuple(next(iter(pairs)))
        e.update(pd1=int(max(depth(u), depth(v)) == 1), opp=int(mean(u) == mean(v) and sgn(u) != sgn(v)), cross=other(mean(u[0]), mean(u[1])))
    else:
        e.update(pd1=0, opp=0, cross=0)
    lone = [u for u in made if depth(u) == 1 and (u[1], u[0]) not in P]
    alts = [(u, v) for u in lone for v in P if v != u and mean(v) == mean(u)]
    e.update(lone1=int(bool(lone)), lonealt=int(bool(alts)), loneopp=int(any(sgn(v) != sgn(u) for u, v in alts)),
             loneall=int(bool(alts) and all(sgn(v) != sgn(u) for u, v in alts)))
    e['opp5'] = int(bool(pairs) and sgn(u, START5) != sgn(v, START5)) if pairs else 0
    e['loneopp5'] = int(any(sgn(v, START5) != sgn(u, START5) for u, v in alts))
    e['loneall5'] = int(bool(alts) and all(sgn(v, START5) != sgn(u, START5) for u, v in alts))
    for k in range(3): e[f's{k}'] = (len(P) - 5) >> k & 1
    for k in range(4): e[f'n{k}'] = len(cnt) >> k & 1
    bad += sum(r[k] != v for k, v in e.items())
print('round-3 things', len(r3), 'cases', len(Jr['rows']), 'mismatches', bad)
