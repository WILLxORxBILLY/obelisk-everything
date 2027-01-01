"""Build Common_11_PairFold.obl: the contact-order criterion on the actual rank-six and rank-eight PairFold fixtures.
Fixtures: the comparison rows C of the handoff's marked-geometry-check.mjs (pin 20f037ea): rank 6 C = [36,20,11,4,2,1],
rank 8 C = [22,41,73,134,97,146,148,104]; B(a,b) = parity(C·a AND b).  Each grade v is given a Hermitian charge word P_v
with P_v^2 = 1 and P_u P_v = (-1)^B(u,v) P_v P_u (Pauli matrices on a symplectic basis; checked for every pair of grades).
Parents: x, y other (B = 1) and z, w other.  Contacts U = a P_x + b P_y, V = c P_z + d P_w (lift signs a, b, c, d = +-1).
Two orders UV and VU have one signed action iff UV (VU)^-1 = UVUV/4 is central; the form is full, so central = scalar.
Writes Common_11_PairFold.obl and replay.json into the folder it is run from.  One model."""
import numpy as np, itertools, json
FIX = {6: [36, 20, 11, 4, 2, 1], 8: [22, 41, 73, 134, 97, 146, 148, 104]}
par = lambda n: bin(n).count('1') & 1
def app(C, x):
    s = 0
    for i, v in enumerate(C):
        if x >> i & 1: s ^= v
    return s
_T = {}
def B(C, a, b):
    k = tuple(C)
    if k not in _T: _T[k] = [[par(app(C, u) & v) for v in range(1 << len(C))] for u in range(1 << len(C))]
    return _T[k][a][b]
def rank(vs):
    b = []
    for x in vs:
        for y in b: x = min(x, x ^ y)
        if x: b.append(x); b.sort(reverse=True)
    return len(b)
def symplectic_basis(C, r):
    V = [1 << i for i in range(r)]; P = []
    while V:
        e = V[0]; f = next(y for y in V if B(C, e, y)); P.append((e, f))
        W = [v ^ (f if B(C, v, e) else 0) ^ (e if B(C, v, f) else 0) for v in V]; V = []
        for v in W:
            if v and rank(V + [v]) > len(V): V.append(v)
    return P
I2 = np.eye(2); X = np.array([[0, 1], [1, 0]]); Zm = np.array([[1, 0], [0, -1]])
def rep(C, r):
    P = symplectic_basis(C, r); R = {}
    for v in range(1 << r):
        M = np.array([[1]], dtype=complex)
        for e, f in P:
            a, b = B(C, v, f), B(C, v, e); m = I2.astype(complex)
            if a: m = m @ X
            if b: m = m @ Zm
            if a and b: m = 1j * m
            M = np.kron(M, m)
        R[v] = M
    d = 2 ** (r // 2)
    for u in range(1, 1 << r):
        assert np.allclose(R[u] @ R[u], np.eye(d))
    for i in range(r):
        for j in range(r):
            assert np.allclose(R[1 << i] @ R[1 << j], (-1) ** B(C, 1 << i, 1 << j) * R[1 << j] @ R[1 << i])
    return R, d
def scal(A, d):
    c = A[0, 0]; return complex(round(c.real), round(c.imag)) if np.allclose(A, c * np.eye(d)) else None
def measure(R, d, C, x, y, z, w, s):
    L = [s[0] * R[x], s[1] * R[y], s[2] * R[z], s[3] * R[w]]; U = L[0] + L[1]; V = L[2] + L[3]; Q = U @ V
    c = scal(Q @ Q / 4, d); h = scal(L[0] @ L[1] @ L[2] @ L[3], d) if x ^ y ^ z ^ w == 0 else None
    M = ''.join(str(B(C, a, b)) for a, b in ((x, z), (x, w), (y, z), (y, w)))
    assert c in (None, 1, -1) and h in (None, 1, -1)
    return dict(M=M, ind=int(rank([x, y, z, w]) == 4), zsum=int(x ^ y ^ z ^ w == 0), lp=int(np.prod(s) < 0),
                hneg=int(h == -1), same=int(c is not None), neg=int(c == -1), grades=[x, y, z, w], signs=list(s))
rows = []; names = []
for r, C in FIX.items():
    R, d = rep(C, r); N = 1 << r
    pairs = [(x, y) for x in range(1, N) for y in range(x + 1, N) if B(C, x, y)]
    first = {}; hfirst = {}
    T = _T[tuple(C)] if tuple(C) in _T else (B(C, 1, 1), _T[tuple(C)])[1]
    for (x, y) in pairs:
        if len(first) >= 31 and len(hfirst) >= 2: break
        for (z, w) in pairs:
            M = f'{T[x][z]}{T[x][w]}{T[y][z]}{T[y][w]}'; zs = int(x ^ y ^ z ^ w == 0)
            if (M, 4, 0) in first and (M, 3, zs) in first and (M, 2, zs) in first and not zs: continue
            k = (M, rank([x, y, z, w]), zs)
            if k not in first: first[k] = (x, y, z, w)
            if k[2] and k not in hfirst:
                m0 = measure(R, d, C, *first[k], (1, 1, 1, 1)); m1 = measure(R, d, C, x, y, z, w, (1, 1, 1, 1))
                if m1['hneg'] != m0['hneg']: hfirst[k] = (x, y, z, w)
    for k in sorted(first, key=lambda k: (k[2], k[1] != 4, k[0], k[1])):
        M, rk, zs = k; g = first[k]
        if rk == 4: tag = 'i' + M; variants = [(g, (1, 1, 1, 1), '')]
        elif not zs: tag = 'd' + M + 'r' + str(rk); variants = [(g, (1, 1, 1, 1), '')]
        else:
            tag = 'z' + M + 'r' + str(rk); variants = [(g, (1, 1, 1, 1), 'a'), (g, (-1, 1, 1, 1), 'a_s')]
            if k in hfirst: variants.append((hfirst[k], (1, 1, 1, 1), 'b'))
        for gg, s, suf in variants:
            m = measure(R, d, C, *gg, s); m['f8'] = int(r == 8); names.append(f'f{r}_{tag}{suf}'); rows.append(m)
# the law, on the cases and (see check_indep.py) beyond them
for m in rows:
    cst = m['M'] in ('0000', '1111'); tw = m['M'] in ('0110', '1001')
    assert m['same'] == int(cst or (tw and m['zsum'])), m
    if m['zsum']: assert tw and m['neg'] == m['hneg'] ^ (1 - int(m['M'][0]))
    if cst: assert m['neg'] == int(m['M'][0])
def col(k): return [m[k] for m in rows]
R_ = {'one': [1] * len(rows), 'f8': col('f8')}
for b, nm in enumerate(('m11', 'm12', 'm21', 'm22')): R_[nm] = [int(m['M'][b]) for m in rows]
for k in ('ind', 'zsum', 'hneg', 'same', 'neg'): R_[k] = col(k)
MM = 'm11, m12, m21, m22'
CST = 'change(change(other(one, other(m11, m12)), other(one, other(m11, m21))), other(one, other(m11, m22)))'
TW = 'change(change(other(m11, m12), other(m11, m21)), other(one, other(m11, m22)))'
J = ['# Part 1.  Which pairs of orders have one signed action.  The comparisons alone do not say; with "the four grades add up to nothing" they do.',
     f'refute covers([{MM}], same)',
     f'prove covers([{MM}, zsum], same)',
     '# On independent grades the handoff criterion is exact: one signed action just when M is constant.  Not in general.',
     f'prove force(ind, 1, other(same, {CST}), 0)',
     f'refute force(one, 1, other(same, {CST}), 0)',
     '# Four grades that add up to nothing force the twist (M = 0110 or 1001), and then the two orders have one signed action.',
     f'prove force(zsum, 1, {TW}, 1)',
     'prove force(zsum, 1, same, 1)',
     '# Dependent grades that do not add up to nothing, with M not constant: never one signed action.',
     f'prove force(change(other(one, zsum), other(one, {CST})), 1, same, 0)',
     '# Part 2.  The sign of the order (neg: UV = -VU).  Constant M: the comparisons fix it (all other: -1).',
     f'prove force({CST}, 1, other(neg, m11), 0)',
     '# Four grades that add up to nothing: the comparisons and the dependence do not fix it (one lift flipped flips it).',
     f'refute covers([{MM}, zsum, ind], neg)',
     '# The sign of the ordered product of the four lifts (hneg: it is -1) fixes it, with m11: neg = hneg xor (not m11).',
     f'prove covers([{MM}, zsum, hneg], neg)',
     'prove force(zsum, 1, other(neg, other(hneg, other(one, m11))), 0)',
     '# hneg alone does not fix it: m11 is needed too.',
     'refute force(change(zsum, other(one, hneg)), 1, neg, 0)',
     '# Part 3.  The two fixtures agree: the rank is not needed for any of this.',
     f'refute covers([f8, {MM}], same)',
     f'prove covers([{MM}, zsum, hneg], same)']
def bits_line(k): return f'read {k} = [' + ','.join(map(str, R_[k])) + ']'
hdr = ['# The contact-order criterion on the actual PairFold fixtures, rank six and rank eight.  Agent-written, 2027-01-01.  Generated by gen13.py.',
       '# Eight words only.  One model.  Fixtures: comparison rows of the handoff marked-geometry-check.mjs (pin 20f037ea); each form is full.',
       '# Parents: x, y other; z, w other.  M = (m11, m12, m21, m22) = comparisons x|z, x|w, y|z, y|w.  Contacts U = a x + b y, V = c z + d w.',
       '# same = UV and VU have one signed action.  neg = then UV = -VU.  ind = the four grades are independent.  zsum = they add up to nothing.',
       '# hneg = the ordered product of the four literal lifts (a x)(b y)(c z)(d w) is -1 (only when zsum).  How each grade\'s own sign is chosen',
       '#   changes single values of neg and hneg together; the judgments below hold in every such choice (check_indep.py uses another one).',
       '# Cases f<rank>_i<M>: independent grades.  _d<M>r<k>: grades of rank k, not adding up to nothing.  _z<M>r<k>a, a_s (one lift flipped), b: adding up to nothing.']
txt = '\n'.join(hdr + ['model PairFold { case [' + ', '.join(names) + '] }'] + [bits_line(k) for k in R_] + J) + '\n'
open('Common_11_PairFold.obl', 'w').write(txt)
json.dump({'cases': names, 'rows': rows}, open('replay.json', 'w'), indent=0, default=int)
print(len(names), 'cases', sum(1 for j in J if not j.startswith('#')), 'judgments')
