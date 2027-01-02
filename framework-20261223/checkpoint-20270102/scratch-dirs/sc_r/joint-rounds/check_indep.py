"""Independent check of Common_12_Rounds.  Words as 2x2 complex matrices: x = i, y = j of the quaternions (xy = -yx, x^2 = y^2 = -1).
Round ends built straight from depth (no queue): round d + 1 adds every ordered pair of things of different meanings, at most d deep,
not yet made.  Things are compared as trees of makers.  Step 58's counts are recomputed by the recursion
c'_m = c_m + 2 (c_a c_b - c0_a c0_b), {a, b} the two other meanings, c0 the counts one round end earlier."""
import json, numpy as np
Q = {1: np.array([[1j, 0], [0, -1j]]), 2: np.array([[0, 1], [-1, 0]])}
Q[3] = Q[1] @ Q[2]
E = np.eye(2)
def sign_of(Mw, m):                      # Mw = +-Q[m]
    return 1 if np.allclose(Mw, Q[m]) else (-1 if np.allclose(Mw, -Q[m]) else None)
things = [('x',), ('y',)]; mean = {('x',): 1, ('y',): 2}; word = {('x',): Q[1], ('y',): Q[2]}; depth = {('x',): 0, ('y',): 0}
ends = {0: list(things)}
for d in range(3):
    old = list(things); made = set(things)
    for a in old:
        for b in old:
            if mean[a] != mean[b]:
                t = (a, b)
                if t not in made:
                    things.append(t); made.add(t); mean[t] = mean[a] ^ mean[b]; word[t] = word[a] @ word[b]; depth[t] = d + 1
    ends[d + 1] = list(things)
sizes = [len(ends[d]) for d in (1, 2, 3)]
cnt = {d: [sum(1 for t in ends[d] if mean[t] == m) for m in (1, 2, 3)] for d in (0, 1, 2, 3)}
# recursion for the counts
c0 = [0, 0, 0]; c = [1, 1, 0]; rec = {}
for d in (1, 2, 3):
    other = {0: (1, 2), 1: (0, 2), 2: (0, 1)}
    nc = [c[m] + 2 * (c[other[m][0]] * c[other[m][1]] - c0[other[m][0]] * c0[other[m][1]]) for m in range(3)]
    c0, c = c, nc; rec[d] = c
J = json.load(open('replay.json')); rows = J['rows']; bad = 0
tree = []
for r in rows:
    tree.append(('x',) if r['makers'] is None and len(tree) == 0 else ('y',) if r['makers'] is None else (tree[r['makers'][0]], tree[r['makers'][1]]))
bad += [len(ends[d]) for d in (1, 2, 3)] != [4, 12, 92]
bad += set(tree) != set(ends[3])
for d, size in ((1, 4), (2, 12)): bad += set(tree[:size]) != set(ends[d])
bad += [cnt[d] for d in (1, 2, 3)] != [[1, 1, 2], [5, 5, 2], [21, 21, 50]] or [rec[d] for d in (1, 2, 3)] != [cnt[d] for d in (1, 2, 3)]
for t, r in zip(tree, rows):
    m = mean[t]; s = sign_of(word[t], m)
    bad += s is None or r['sgn'] != int(s < 0) or r['mx'] != (m & 1) or r['my'] != (m >> 1 & 1)
    bad += r['rd1'] != int(depth[t] <= 1) or r['rd2'] != int(depth[t] <= 2) or r['start'] != int(depth[t] == 0)
    if len(t) == 2:
        a, b = t; tw = (b, a)
        bad += r['tw'] != int(tw in mean and mean[tw] == m and sign_of(word[tw], m) == -s)
        bad += r['fs'] != int(sign_of(word[a], mean[a]) < 0) or r['ss'] != int(sign_of(word[b], mean[b]) < 0)
print('round-end sizes', sizes, 'counts', [cnt[d] for d in (1, 2, 3)], 'recursion', [rec[d] for d in (1, 2, 3)])
print('case rows', len(rows), 'mismatches', bad)
# sign counts at each round end (for the record)
for d in (1, 2, 3):
    print(f'round end {d}: things of each meaning with sign -1:', [sum(1 for t in ends[d] if mean[t] == mm and sign_of(word[t], mm) < 0) for mm in (1, 2, 3)])
# Rival order, rebuilt here on trees: last come, first served, acts whose makers are at most 2 deep.
rt = [('x',), ('y',)]; done = set()
while True:
    rdy = [(i, j) for i in range(len(rt)) for j in range(len(rt)) if mean[rt[i]] != mean[rt[j]] and (i, j) not in done and max(depth[rt[i]], depth[rt[j]]) <= 2]
    if not rdy: break
    i, j = max(rdy, key=lambda p: (max(p), min(p), p[0] != min(p))); done.add((i, j)); rt.append((rt[i], rt[j]))
ridx = {t: k for k, t in enumerate(rt)}; b2 = 0
b2 += set(rt) != set(ends[3])
for t, r in zip(tree, rows):
    k = ridx[t]; b2 += any(r[f'g{q}'] != (k >> q & 1) for q in range(7)) or r['gsame'] != 1
    k0 = [i for i, tt in enumerate(tree) if tt == t][0]; b2 += any(r[f'p{q}'] != (k0 >> q & 1) for q in range(7))
print('rival order: same things', set(rt) == set(ends[3]), '; its first 12 are round end 2:', set(rt[:12]) == set(ends[2]), '; first 4 are round end 1:', set(rt[:4]) == set(ends[1]), '; mismatches', b2)
