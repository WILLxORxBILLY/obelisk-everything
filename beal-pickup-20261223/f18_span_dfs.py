"""Section 53 driver for f18_span_dfs.c: no exact selector with at most m counts of span at most m + j.
For each m it builds N and V_k = A x^-k mod N modulo a valid prime (same setup as f18_nearwindow.py), writes the
columns V_k, N, xN, ..., x^(j-1)N on positions 0..m+j for k = 0..m-j, and runs the C search.  With no zero mod the first
valid prime the conclusion is exact.  Any zero is retested with the other primes and reported.
Control: j = 1 and j = 2 must reproduce section 51 (no coincidence for 2 <= m <= 200 and 2 <= m <= 60).
Usage: f18_span_dfs.py j M1 M2 [STEP OFFSET]   (STEP/OFFSET: only m with m % STEP == OFFSET, to split across cores)"""
import sys, os, subprocess, math, json
from f18_nearwindow import setup, PR
HERE = os.path.dirname(os.path.abspath(__file__))
def columns(m, j, p):
    st = setup(m, p)
    if st is None: return None
    N, Vs = st; R = m + j + 1
    cols = []
    for k in range(m - j + 1):
        V = Vs[k] + [0] * (R - (m + 1))
        shifts = [[0] * i + N + [0] * (R - (m + 2) - i) for i in range(j)]
        cols.append([[V[z]] + [sh[z] for sh in shifts] for z in range(R)])
    return cols
def run(m, j):
    res = []
    for p in PR:
        cols = columns(m, j, p)
        if cols is None: continue
        inp = f"/tmp/f18span_m{m}_j{j}.txt"
        with open(inp, "w") as fh:
            fh.write(f"{m} {j} {p} {len(cols)}\n")
            for M in cols: fh.write("\n".join(" ".join(map(str, row)) for row in M) + "\n")
        out = subprocess.run([os.path.join(HERE, "f18_span_dfs_bin"), inp], capture_output=True, text=True).stdout
        cands = [l for l in out.splitlines() if l.startswith("CAND")]
        leaves = int([l for l in out.splitlines() if l.startswith("DONE")][0].split()[1])
        res.append((p, leaves, cands))
        if not cands: break                       # exact: every determinant non-zero mod a valid prime
    return res
if __name__ == "__main__":
    j, M1, M2 = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]); summary = {}
    STEP = int(sys.argv[4]) if len(sys.argv) > 4 else 1; OFF = int(sys.argv[5]) if len(sys.argv) > 5 else 0
    for m in [mm for mm in range(M1, M2 + 1) if mm % STEP == OFF % STEP]:
        res = run(m, j); p, leaves, cands = res[-1]
        expect = (m - j + 1) * math.comb(m + j + 1, j + 1)
        common = set(res[0][2])
        for r in res[1:]: common &= set(r[2])
        summary[m] = {"leaves": leaves, "expected": expect, "primes tried": len(res), "zeros mod every prime tried": sorted(common)}
        if m % 10 == 0 or m < 5 or STEP > 1 or common or leaves != expect:
            print(f"j={j} m={m}: (j+1)-sets x windows = {leaves} (expected {expect}); primes tried {len(res)}; "
                  f"zeros mod every prime tried: {sorted(common)[:3]}", flush=True)
    bad = [m for m, v in summary.items() if v["zeros mod every prime tried"] or v["leaves"] != v["expected"]]
    print(f"j={j}, m = {M1}..{M2}: lengths with a zero or a count mismatch: {bad}")
    json.dump({str(k): v for k, v in summary.items()}, open(os.path.join(HERE, f"f18_span_dfs_j{j}_{M1}_{M2}" + (f"_s{STEP}o{OFF}" if STEP > 1 else "") + ".json"), "w"), indent=0)
