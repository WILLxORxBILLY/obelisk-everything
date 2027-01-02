"""Section 53 driver: every m-set of counts has det[tau | P_S] != 0, by the depth-first search in f18_dfs_support.c.
Builds tau and the integer count columns exactly (same chain as f18_process.laws_int), reduces them mod p, runs
NW workers, rechecks every candidate exactly in rationals, and checks that the number of leaves is C(T+1, m).
Usage: f18_dfs_support.py M1 M2 [T_extra] [NW]"""
import sys, os, math, subprocess, time, json
from fractions import Fraction as Fr
from f18_process import laws_int
from f18_min_support import exact_det
P_MOD = 2147483629
HERE = os.path.dirname(os.path.abspath(__file__))
def build(m, Textra):
    T = 2 * m + Textra
    L = laws_int(m, T)
    tau = [math.prod(2 ** i - 1 for i in range(j + 1, m + 1)) for j in range(m + 1)]
    return T, tau, L
def exact_rank(vecs):
    M = [[Fr(x) for x in v] for v in vecs]; r = 0; ncol = len(M[0])
    for c in range(ncol):
        piv = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c] / M[r][c]; M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        r += 1
    return r
def run(m, Textra=0, NW=4):
    T, tau, L = build(m, Textra)
    inp = f"/tmp/f18dfs_m{m}_T{T}.txt"
    with open(inp, "w") as fh:
        fh.write(f"{m} {T} {P_MOD}\n" + " ".join(str(x % P_MOD) for x in tau) + "\n")
        for t in range(T + 1): fh.write(" ".join(str(x % P_MOD) for x in L[t]) + "\n")
    exe = os.path.join(HERE, "f18_dfs_support_bin")
    t0 = time.time()
    procs = [subprocess.Popen([exe, inp, str(w), str(NW)], stdout=subprocess.PIPE, text=True) for w in range(NW)]
    outs = [p.communicate()[0] for p in procs]
    leaves = 0; cands = []
    for o in outs:
        for line in o.splitlines():
            if line.startswith("DONE"): leaves += int(line.split()[2])
            elif line.startswith("CAND"):
                kind, *ts = line.split()[1:]; cands.append((kind, tuple(int(x) for x in ts)))
    true = []
    for kind, ts in cands:
        if kind == "leaf":
            M = [[tau[j]] + [L[t][j] for t in ts] for j in range(m + 1)]
            if exact_det(M) == 0: true.append((kind, ts))
        else:                                   # prefix already dependent mod p: check the rank exactly
            if exact_rank([tau] + [L[t] for t in ts]) < len(ts) + 1: true.append((kind, ts))
    expect = math.comb(T + 1, m)
    span_cands = [c for c in cands if c[0] == "span"]
    return {"m": m, "T": T, "sets": expect, "leaves": leaves, "candidates mod p": len(cands),
            "span prefixes mod p": len(span_cands), "exact zeros": true, "seconds": round(time.time() - t0, 1)}
if __name__ == "__main__":
    M1, M2 = int(sys.argv[1]), int(sys.argv[2])
    Tx = int(sys.argv[3]) if len(sys.argv) > 3 else 0
    NW = int(sys.argv[4]) if len(sys.argv) > 4 else 4
    allres = {}
    for m in range(M1, M2 + 1):
        r = run(m, Tx, NW); allres[m] = r
        ok = "ALL NON-ZERO" if (not r["exact zeros"] and (r["leaves"] == r["sets"] or r["span prefixes mod p"])) else "SEE ZEROS"
        print(f"m={m}: counts 0..{r['T']}: {r['sets']} sets, {r['leaves']} leaves; candidates mod p {r['candidates mod p']} "
              f"(span prefixes {r['span prefixes mod p']}); exact zeros {len(r['exact zeros'])} {r['exact zeros'][:4]}; "
              f"{r['seconds']} s  {ok}", flush=True)
    json.dump({str(k): v for k, v in allres.items()}, open(os.path.join(HERE, f"f18_dfs_support_T{Tx}_{M1}_{M2}.json"), "w"), indent=1)
