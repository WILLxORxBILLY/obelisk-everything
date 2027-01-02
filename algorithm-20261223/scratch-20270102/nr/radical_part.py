
# ================= degenerate charts: the radical =================
def span_of(vs):
    S = {0}
    for v in vs: S |= {s ^ v for s in S}
    return S
def radical_of(U, B): return [r for r in U if r and all(B(r, s) == 0 for s in U)]
def basis_of(vs):
    out = []; ech = []
    for v in vs:
        w = v
        for e in ech:
            if w ^ e < w: w ^= e
        if w:
            out.append(v); ech.append(w); ech.sort(reverse=True)
    return out
def degenerate_rep(U_basis, B, qfun, sector=1):
    """irreducible representation of the charge algebra of span(U_basis): radical generators act as scalars
    (i^q(r) times the sector sign), a nondegenerate complement by Pauli words; returns g_v for every v in the span, m"""
    U = span_of(U_basis); rad = basis_of(radical_of(U, B))
    # a complement of the radical inside U, reduced to a symplectic basis
    comp = []
    for v in U_basis:
        if len(basis_of(rad + comp + [v])) > len(rad) + len(comp): comp.append(v)
    rest = list(comp); pairs = []
    while rest:
        e = rest.pop(0); f = next(v for v in rest if B(e, v)); rest.remove(f)
        rest = [v ^ (B(v, f) * e) ^ (B(v, e) * f) for v in rest]; rest = [v for v in rest if v and (v not in span_of(rad) or False)]
        rest = [v for v in rest if any(B(v, w) for w in U)]
        pairs.append((e, f))
    m = len(pairs)
    gens = []                                             # (grade, matrix)
    for k, (e, f) in enumerate(pairs):
        for vec, (x, z) in ((e, (1, 0)), (f, (0, 1))):
            a = [0] * m; b_ = [0] * m
            if x: a[k] = 1
            if z: b_[k] = 1
            P = pauli(a, b_)
            gens.append((vec, P if qfun(vec) == 0 else 1j * P))
    for r in rad:
        gens.append((r, (1j if qfun(r) else 1) * sector * np.eye(2 ** m, dtype=complex)))
    # every grade of U as an ordered product of the generators (the generators' grades form a basis of U)
    gb = [gv for gv, _ in gens]; g = {}
    for sel in range(1 << len(gens)):
        v = 0; M = np.eye(2 ** m, dtype=complex)
        for t in range(len(gens)):
            if sel >> t & 1: v ^= gens[t][0]; M = M @ gens[t][1]
        g[v] = M
    return g, m, rad
def degenerate_gates(U_basis, B, qfun, with_S=False, limit=None, seed=0):
    g, m, rad = degenerate_rep(U_basis, B, qfun)
    U = sorted(span_of(U_basis)); d = 2 ** m
    pairs = [(a, b) for i_, a in enumerate(U) for b in U[i_ + 1:] if a and B(a, b) and qfun(a) == qfun(b)]
    if limit and len(pairs) > limit: pairs = random.Random(seed).sample(pairs, limit)
    gates = {'H': QW.from_gauss(np.kron(np.array([[1, 1], [1, -1]]), np.eye(d))).times_inv_sqrt2()}
    P0 = np.kron(np.diag([1, 0]), np.eye(d)); P1 = np.kron(np.diag([0, 1]), np.eye(d)); p0 = np.rint(P0.real).astype(int); z = np.zeros_like(p0)
    for a, b in pairs:
        S_ = g[a] + g[b]
        gates[('u', a, b)] = QW.from_gauss(np.kron(I2, S_)).times_inv_sqrt2()
        gates[('c', a, b)] = QW.from_gauss(P1 @ np.kron(I2, S_)).plus(QW([z, p0, z, -p0], 0)).times_inv_sqrt2()
    if with_S: gates['S'] = QW.from_gauss(np.kron(np.diag([1, 1j]), np.eye(d)))
    return gates, g, m, rad, pairs
def antiunitary_count(g, m):
    """dimension of the space of J with J conj(g_v) = g_v J for all v (0: no antiunitary fixes the lifts)"""
    d = 2 ** m; rows = [np.kron(G.conj().T, np.eye(d)) - np.kron(np.eye(d), G) for G in g.values()]
    s = np.linalg.svd(np.vstack(rows), compute_uv=False); return int((s < 1e-9).sum())
