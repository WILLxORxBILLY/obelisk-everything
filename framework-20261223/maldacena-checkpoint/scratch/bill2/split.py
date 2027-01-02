import json, sys, itertools
import xag
def least(N, tt, cap, budget=20000):
    """least k <= cap with a circuit found (budgeted); returns (k, circuit) or (None, None)"""
    best = None
    for k in range(0, cap + 1):
        r = xag.synth(N, tt, k, budget=budget)
        if r not in (None, "unknown"): return k, r
    return None, None
def split_var(N, tt, j):
    # f = y_j * g + h with g = f(y_j=1) + f(y_j=0), h = f(y_j=0), both on the other N-1 answers
    rest = [i for i in range(N) if i != j]; g = h = 0
    for r in range(1 << (N - 1)):
        y0 = sum(((r >> a) & 1) << i for a, i in enumerate(rest)); y1 = y0 | (1 << j)
        f0, f1 = (tt >> y0) & 1, (tt >> y1) & 1
        h |= f0 << r; g |= (f0 ^ f1) << r
    return g, h, rest
seed = int(sys.argv[1]); d = json.load(open(f"stuck_{seed}.json")); N, tt, T = d["N"], d["tt"], d["turns"]
best = None
for j in range(N):
    g, h, rest = split_var(N, tt, j)
    kg, cg = least(N - 1, g, 7); kh, ch = least(N - 1, h, 7)
    if kg is None or kh is None: print("answer", j, ": a part not settled within the budget", flush=True); continue
    tot = kg + kh + 1; print(f"answer {j}: MC(g) <= {kg}, MC(h) <= {kh}, so f <= {tot}", flush=True)
    if best is None or tot < best[0]: best = (tot, j, cg, ch, rest)
if best and best[0] <= T:
    tot, j, cg, ch, rest = best
    # assemble one circuit on N inputs: the g gates, the h gates, then y_j * g, output h + that
    def remap(L, off):        # an affine function of the N-1 answers and earlier gates -> of the N answers and earlier gates
        return [L[0], [rest[a] for a in L[1]], [k + off for k in L[2]]]
    circ = []
    for A, Bq in cg[0]: circ.append([remap(A, 0), remap(Bq, 0)])
    ng = len(circ)
    for A, Bq in ch[0]: circ.append([remap(A, ng), remap(Bq, ng)])
    nh = len(circ) - ng
    gout, hout = remap(cg[1], 0), remap(ch[1], ng)
    circ.append([[0, [j], []], gout])              # y_j * g
    out = [hout[0], hout[1], hout[2] + [len(circ) - 1]]
    circ = [[[int(A[0]), A[1], A[2]], [int(Bq[0]), Bq[1], Bq[2]]] for A, Bq in circ]; out = [int(out[0]), out[1], out[2]]
    for r in range(1 << N):           # verify
        gv = []
        val = lambda L: (L[0] + sum((r >> a) & 1 for a in L[1]) + sum(gv[k] for k in L[2])) & 1
        for A, Bq in circ: gv.append(val(A) & val(Bq))
        assert val(out) == (tt >> r) & 1
    json.dump({"seed": seed, "circuit": circ, "out": out, "ands": len(circ)}, open(f"split_{seed}.json", "w"))
    print(f"CERTIFIED: {len(circ)} products <= {T} turns")
else: print("no split at most the turns:", best and best[0])
