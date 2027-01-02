# midnight G00727/G00726 (02-current/Midnight-foundation-excerpts-sprint30.md, lines 459 to 554)
# (a) F(x,z,y,w) = x + y + zw: left knows x, z; right knows y, w
best = 0
for a in range(16):           # left reply as a function of (x, z)
    for b in range(16):       # right reply as a function of (y, w)
        win = sum(((a >> (2 * x + z)) & 1) ^ ((b >> (2 * y + w)) & 1) == (x ^ y ^ (z & w)) for x in (0, 1) for z in (0, 1) for y in (0, 1) for w in (0, 1))
        best = max(best, win)
# quantum: on a maximally entangled pair, the win probability is (1 + avg_{z,w} (-1)^{zw} cos(alpha_z - beta_w)) / 2
qbest = 0.0
for i in range(0, 721):
    for j in range(0, 721):
        a1 = math.pi * i / 720; b0 = math.pi * j / 720
        val = (math.cos(0 - b0) + math.cos(0 - (b0 + math.pi / 2) * 0 - b0 - math.pi / 4 * 0) * 0)  # placeholder, replaced below
qbest = max((1 + (math.cos(0 - b0) + math.cos(0 - b1) + math.cos(a1 - b0) - math.cos(a1 - b1)) / 4) / 2
            for a1 in [math.pi * i / 360 for i in range(361)] for b0 in [math.pi * j / 360 - math.pi / 2 for j in range(361)]
            for b1 in [b0 + math.pi / 2])
one_bit = all((x) ^ (y ^ (z & w)) == x ^ y ^ (z & w) for x in (0, 1) for z in (0, 1) for y in (0, 1) for w in (0, 1))   # left sends z, replies x; right replies y + zw
report("midnight G00726: for F = x + y + zw, deterministic local replies win at most 75%, the best quantum strategy cos^2(pi/8) = 85.3553% (also found by a grid search over angles), and one bit (z) gives 100%",
       best == 12 and abs(math.cos(math.pi / 8)**2 - 0.853553) < 1e-6 and f"{qbest * 100:.4f}" == "85.3553" and one_bit)
# (b) three Boolean decisions with pairwise constraints
pairs = [(0, 1), (0, 2), (1, 2)]
cells = [(u, v) for u in (0, 1) for v in (0, 1)]
unique = 0; pc_exact = True
for R in itertools.product(range(16), repeat=3):
    rel = {p: {cells[i] for i in range(4) if R[k] >> i & 1} for k, p in enumerate(pairs)}
    sols = [s for s in itertools.product((0, 1), repeat=3) if all((s[i], s[j]) in rel[(i, j)] for i, j in pairs)]
    unique += len(sols) == 1
    # path consistency: R_ij <- R_ij n (R_ik o R_kj), with R_ji the converse, to a fixed point
    def get(i, j): return rel[(i, j)] if (i, j) in rel else {(v, u) for (u, v) in rel[(j, i)]}
    changed = True
    while changed:
        changed = False
        for i, j in pairs:
            k = 3 - i - j
            new = {(u, v) for (u, v) in rel[(i, j)] if any((u, t) in get(i, k) and (t, v) in get(k, j) for t in (0, 1))}
            if new != rel[(i, j)]: rel[(i, j)] = new; changed = True
    pc_exact &= all(rel[(i, j)] == {(s[i], s[j]) for s in sols} for i, j in pairs)
report("midnight G00727: of the 16^3 = 4,096 systems of three Boolean decisions with pairwise constraints, 1,296 have exactly one solution, and repeating R_ij <- R_ij n (R_ik o R_kj) leaves exactly the globally possible pairs in every system",
       unique == 1296 and pc_exact)
