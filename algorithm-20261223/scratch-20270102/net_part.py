# Fork midnight report (09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md, lines 9 to 60)
# (a) acquisition on a network: each expression 0, 1 or free; a free expression next to a resolved one may take its value
def terminals(n, adj, start):
    seen = {start}; stack = [start]; term = set()
    while stack:
        s = stack.pop(); moved = False
        for v in range(n):
            if s[v] != 2: continue
            for u in adj[v]:
                if s[u] != 2:
                    t = s[:v] + (s[u],) + s[v + 1:]; moved = True
                    if t not in seen: seen.add(t); stack.append(t)
        if not moved: term.add(s)
    return term
def criterion(n, adj, s):
    # unique terminal result iff no connected region of free expressions is exposed to both 0 and 1
    free = [v for v in range(n) if s[v] == 2]; seen = set()
    for v in free:
        if v in seen: continue
        comp = {v}; st = [v]
        while st:
            x = st.pop()
            for y in adj[x]:
                if s[y] == 2 and y not in comp: comp.add(y); st.append(y)
        seen |= comp
        exposed = {s[y] for x in comp for y in adj[x] if s[y] != 2}
        if exposed == {0, 1}: return False
    return True
net_rows = {}; net_agree = True
for n in range(1, 6):
    E = [(i, j) for i in range(n) for j in range(i + 1, n)]
    conf = uniq = 0
    for gm in range(1 << len(E)):
        adj = [[] for _ in range(n)]
        for k, (i, j) in enumerate(E):
            if gm >> k & 1: adj[i].append(j); adj[j].append(i)
        for s in itertools.product((0, 1, 2), repeat=n):
            conf += 1
            u = len(terminals(n, adj, s)) == 1
            uniq += u; net_agree &= (u == criterion(n, adj, s))
    net_rows[n] = (conf, uniq)
report("Fork midnight G01202: configurations 3, 18, 216, 5,184, 248,832 (3^n graphs-and-states) with 3, 18, 204, 4,224, 158,832 unique terminal results (totals 254,253 and 163,281), by simulating every acquisition order; the boundary criterion agrees in every case",
       [net_rows[n] for n in range(1, 6)] == [(3, 3), (18, 18), (216, 204), (5184, 4224), (248832, 158832)] and net_agree)
# (b) signed incidence H(y,x) = (-1)^(y.Mx) over all 64 labelled four-site graphs
def f2rank_rows(rows):
    basis = []
    for v in rows:
        for b in basis: v = min(v, v ^ b)
        if v: basis.append(v)
    return len(basis)
sig_ok = True
E4 = [(i, j) for i in range(4) for j in range(i + 1, 4)]
for gm in range(64):
    edges = [E4[k] for k in range(6) if gm >> k & 1]
    if not edges: continue
    rows = [(1 << i) | (1 << j) for i, j in edges]            # M: one row per edge, incidence over F2
    r = f2rank_rows(rows)
    Mx = lambda x: tuple(bin(row & x).count('1') % 2 for row in rows)
    H = np.array([[(-1) ** sum(a * b for a, b in zip(y, Mx(x))) for x in range(16)] for y in itertools.product((0, 1), repeat=len(rows))], dtype=float)
    sv = np.linalg.svd(H, compute_uv=False); nz = sv[sv > 1e-9]
    classes = len({Mx(x) for x in range(16)})
    p = nz**2 / np.sum(nz**2); ent = float(-np.sum(p * np.log2(p)))
    sig_ok &= len(nz) == 2**r and np.allclose(nz, nz[0]) and classes == 2**r and abs(ent - r) < 1e-9
report("Fork midnight G01199: for every one of the 63 nonempty labelled graphs on four sites, with rank r of the incidence matrix over F2, the signed matrix has real rank 2^r with equal singular values (entanglement entropy r bits) and the observations fall in 2^r classes",
       sig_ok)
