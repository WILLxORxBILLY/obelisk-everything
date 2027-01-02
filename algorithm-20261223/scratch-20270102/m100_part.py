# midnight G00734/G00732 (02-current/Midnight-foundation-excerpts-sprint30.md, lines 273 to 458)
PATH = [(0, 1), (1, 2), (2, 3)]       # A-B-C-D, positive comparisons along the path
def Bpth(x, y): return sum(((x >> i & 1) & (y >> j & 1)) ^ ((x >> j & 1) & (y >> i & 1)) for i, j in PATH) % 2
def Tpth(a, x): return x ^ a if Bpth(a, x) else x
def fst(actors, obs):
    cls = {x: obs(x) for x in range(16)}
    while True:
        new = {x: (cls[x],) + tuple(cls[Tpth(a, x)] for a in actors) for x in range(16)}
        ids = {v: i for i, v in enumerate(sorted(set(new.values()), key=str))}
        new = {x: ids[new[x]] for x in range(16)}
        if len(set(new.values())) == len(set(cls.values())): return len(set(new.values()))
        cls = new
qA, qB, qC, qD = 1, 2, 4, 8
mem = [fst(acts, lambda x: Bpth(qA, x)) for acts in ([], [qB], [qB, qC], [qB, qC, qD])]
law = all(Bpth(p, Tpth(a, x)) == Bpth(p, x) ^ (Bpth(p, a) & Bpth(a, x)) for p in range(16) for a in range(16) for x in range(16))
report("midnight 1:00 AM: on the path A-B-C-D, with A observing its comparison, the observable-future states are 2, 4, 8, 16 as B, then C, then D may act; and b_p(T_a x) = b_p(x) + beta(p,a) b_a(x) for all p, a, x",
       mem == [2, 4, 8, 16] and law)
# the recovered junctions: six readings, four junctions, each reading in two: K4 with readings as edges
junc = [{"A", "C", "D"}, {"A", "E", "F"}, {"B", "C", "E"}, {"B", "D", "F"}]
edge = {r: frozenset(j for j, S in enumerate(junc) if r in S) for r in "ABCDEF"}
apps = [(r, s) for r in "ABCDEF" for s in "ABCDEF" if r < s and len(edge[r] & edge[s]) == 1]
prof = {r: tuple(len(edge[r] & edge[s]) % 2 for s in "ABCDEF") for r in "ABCDEF"}
report("midnight 1:00 AM: the four change-sets make each reading lie in exactly two junctions (K4, readings as edges), there are exactly 12 pairs that meet at one junction (the proof applications), and the six readings have only 3 distinct comparison profiles",
       all(len(edge[r]) == 2 for r in "ABCDEF") and len(set(edge.values())) == 6 and len(apps) == 12 and len(set(prof.values())) == 3)
# the fermionic realization with four Majorana generators
I2 = np.eye(2); Xp = np.array([[0, 1], [1, 0]]); Zp = np.array([[1, 0], [0, -1]]); Yp = np.array([[0, -1j], [1j, 0]])
gam = [np.kron(Xp, I2), np.kron(Yp, I2), np.kron(Zp, Xp), np.kron(Zp, Yp)]
I4 = np.eye(4)
cliff = all(np.allclose(gam[i] @ gam[j] + gam[j] @ gam[i], 2 * I4 * (i == j)) for i in range(4) for j in range(4))
E_ = {(i, j): gam[i] @ gam[j] for i in range(4) for j in range(4) if i != j}
rel = all(np.allclose(E_[(i, j)] @ E_[(i, j)], -I4) for (i, j) in E_) and \
      all(np.allclose(E_[(i, j)] @ E_[(j, k)], E_[(i, k)]) and np.allclose((E_[(i, j)] @ E_[(j, k)] - E_[(j, k)] @ E_[(i, j)]) / 2, E_[(i, k)])
          for i in range(4) for j in range(4) for k in range(4) if len({i, j, k}) == 3)
pairs6 = [(i, j) for i in range(4) for j in range(i + 1, 4)]
def act(i, j, k, l):
    U = (I4 + E_[(i, j)]) / np.sqrt(2)
    M = U @ E_[(k, l)] @ U.conj().T
    sw = {i: j, j: i}
    k2, l2 = sw.get(k, k), sw.get(l, l)
    tgt = E_[(min(k2, l2), max(k2, l2))]
    return np.allclose(M, tgt) or np.allclose(M, -tgt) or ((k, l) == (i, j) and np.allclose(M, E_[(k, l)]))
acts = [act(i, j, k, l) for (i, j) in pairs6 for (k, l) in pairs6]
report("midnight 1:00 AM: with four Majorana generators, E_ij = g_i g_j has E^2 = -I, E_ij E_jk = E_ik and (1/2)[E_ij, E_jk] = E_ik, and conjugating each of the 6 pair operators by each U_ij = (I + E_ij)/sqrt 2 gives, up to sign, the pair with i and j exchanged: all 36 contact actions",
       cliff and rel and len(acts) == 36 and all(acts))
