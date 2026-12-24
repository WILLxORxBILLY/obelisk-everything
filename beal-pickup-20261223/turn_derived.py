"""F18 derived, replaying MULTI-CUT-COMPLEXITY-AND-ADMISSION.md section 4 (Drive, 23 Dec) from the
definitions.  V = GF(2)^n, n = 2, 4, nondegenerate alternating B (F2, F8).  For each nonzero actor q,
a deterministic map F_q : V -> V with
  (i)  no new witness: F_q(x) in span(q, x) for every x;
  (ii) positive comparisons preserved: B(x, y) = 1  =>  B(F_q x, F_q y) = 1;
  (iii) neither stays neither: F_q(0) = 0 (F6). Without (iii) there are 4 maps per actor: the two
       below and the same two with 0 sent to q, since zero has no positive comparison to preserve.
Claim: exactly two such maps per q, the identity and the turn x + B(x,q) q.  Then a menu chooses
e(q) in {0,1} per actor; a menu invariant under every comparison-preserving map (Sp(n,2)) is
all-idle or all-turn; one witnessed change (F2 read as witnessed) leaves all-turn."""
from itertools import product
def setup(m):
    n = 2 * m; N = 1 << n
    def B(x, y):
        s = 0
        for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
        return s
    return n, N, B
def maps_for(q, N, B):
    xs = list(range(N)); sols = []
    cand = {x: sorted({0, q, x, x ^ q}) if x else [0] for x in xs}   # (iii) neither stays neither (F6)
    pos = {x: [y for y in xs if B(x, y)] for x in xs}
    F = {}
    def bt(i):
        if i == N: sols.append(dict(F)); return
        x = xs[i]
        for v in cand[x]:
            if all(B(v, F[y]) for y in pos[x] if y in F):
                F[x] = v; bt(i + 1); del F[x]
    bt(0); return sols
for m in (1, 2):
    n, N, B = setup(m)
    ok = True; counts = set()
    for q in range(1, N):
        sols = maps_for(q, N, B); counts.add(len(sols))
        ident = {x: x for x in range(N)}; turn = {x: x ^ (q if B(x, q) else 0) for x in range(N)}
        ok &= len(sols) == 2 and ident in sols and turn in sols
    # symmetry: Sp(n,2) is transitive on nonzero vectors (checked by the orbit of q = 1 under all turns)
    orb = {1}; fr = [1]
    while fr:
        z = fr.pop()
        for a in range(1, N):
            w = z ^ (a if B(a, z) else 0)
            if w not in orb: orb.add(w); fr.append(w)
    print(f"n = {n}: maps per actor {sorted(counts)}; exactly identity and turn for every actor: {ok}; "
          f"menus 2^{N-1} = {2**(N-1)}; the comparison symmetries are transitive on the {N-1} actors: {len(orb) == N-1}, "
          f"so the invariant menus are all-idle and all-turn, and one witnessed change leaves all-turn")
