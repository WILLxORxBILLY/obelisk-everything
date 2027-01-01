"""Independent check of Common_13_Past.  Things as trees of makers; words as quaternion matrices (x = i, y = j); a past is the set
of subtrees.  Every read of every case is recomputed from the trees alone, and the round-3 things are rebuilt from depth."""
import json, numpy as np
Q = {1: np.array([[1j, 0], [0, -1j]]), 2: np.array([[0, 1], [-1, 0]])}; Q[3] = Q[1] @ Q[2]
J = json.load(open('replay.json')); MK = J['makers']
trees = []
for m in MK: trees.append(('x',) if m is None and not trees else ('y',) if m is None else (trees[m[0]], trees[m[1]]))
def mean(t): return 1 if t == ('x',) else 2 if t == ('y',) else mean(t[0]) ^ mean(t[1])
def word(t): return Q[1] if t == ('x',) else Q[2] if t == ('y',) else word(t[0]) @ word(t[1])
def sgn(t): m = mean(t); w = word(t); return 0 if np.allclose(w, Q[m]) else 1 if np.allclose(w, -Q[m]) else None
def depth(t): return 0 if len(t) == 1 else 1 + max(depth(t[0]), depth(t[1]))
def past(t): return {t} if len(t) == 1 else {t} | past(t[0]) | past(t[1])
# rebuild round-3 things from depth, independently
things = {('x',), ('y',)}
for d in range(3):
    old = list(things)
    for a in old:
        for b in old:
            if mean(a) != mean(b) and max(depth(a), depth(b)) == d: things.add((a, b))
r3 = {t for t in things if depth(t) == 3}
bad = int(r3 != {trees[r['T']] for r in J['rows']}) + int(len(r3) != 80)
for r in J['rows']:
    T, u = trees[r['T']], trees[r['u']]; P = past(T)
    cnt = [sum(1 for v in P if mean(v) == m) for m in (1, 2, 3)]
    exp = dict(start=int(len(u) == 1), rd1=int(depth(u) <= 1), mx=mean(u) & 1, my=mean(u) >> 1 & 1, sgn=sgn(u),
               evenT=int(cnt[0] == cnt[1] == cnt[2]), tw2=int(any(len(v) == 2 and (v[1], v[0]) in P for v in P)),
               top=int(u == T), size7=int(len(P) == 7), size5=int(len(P) == 5))
    if len(u) == 2:
        tw = (u[1], u[0]); exp['tw'] = int(tw in P); exp['cross'] = int(mean(u[0]) != mean(u[1]))
        exp['opp'] = int(tw in P and mean(tw) == mean(u) and sgn(tw) != sgn(u))
        same = [v for v in P if v != u and v != tw and mean(v) == mean(u)]
        exp['alt'] = int(bool(same)); exp['altopp'] = int(any(sgn(v) != sgn(u) for v in same))
    else:
        exp.update(tw=0, cross=0, opp=0, alt=0, altopp=0)
    bad += sum(r[k] != v for k, v in exp.items())
print('round-3 things', len(r3), 'cases', len(J['rows']), 'mismatches', bad)
