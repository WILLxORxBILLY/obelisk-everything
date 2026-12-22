# The six-vertex graph K5 + isolated vertex (missing from the release list):
# every (full set f, partial set p) either has an explicit rank-6 (8-dim)
# Pauli construction, or is excluded by the closure/wheel/oct/switch/faces
# tools (re-implemented in my_six.py), or has no signed core matrix at all.
import numpy as np
import my_six as M
g = 5871
S, pairs, part, basis = M.forms(g)
for s, (r, v) in S.items():
    assert M.realize_construction(g, s, 0, M.pack_merged(pairs, v), r) == 'ok'
print("constructions (selected sets, rank):", sorted((s, r) for s, (r, v) in S.items()))
A = M.autos(g); seen = set(); stats = {'reps': 0, 'no_signed': 0, 'excl_checked': 0}
labels = {}
for f in range(1 << 15):
    if f & ~g or f in seen: continue
    seen |= {M.img(f, t) for t in A}; stats['reps'] += 1
    if M.signed_space(g, f)[1] is None: stats['no_signed'] += 1; continue
    rest = M.el(g & ~f); n = len(rest); pos = {k: i for i, k in enumerate(rest)}
    light = [M.to_local(s & ~f, pos) for s in S if s & f == f]
    U = M.up_closure(n, light); free = ~U; idx = np.arange(1 << n)
    maximal = free.copy()
    for i in range(n):
        b = 1 << i; sel = (idx & b) == 0
        maximal[idx[sel]] &= ~free[idx[sel] | b]
    for ql in np.nonzero(maximal)[0]:
        q = sum(1 << rest[i] for i in range(n) if ql >> i & 1)
        w = M.why(g, f, q); stats['excl_checked'] += 1
        assert w is not None, ('uncovered', f, q)
        labels[w] = labels.get(w, 0) + 1
print(stats, labels)
print("K5+K1: every case is an 8-dimensional Pauli construction or excluded; max dimension 8")
