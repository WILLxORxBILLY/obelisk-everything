"""Control for section 53: replace tau by an exact integer combination of m chosen count columns; the depth-first
search must report that set (and only sets whose columns really span the planted target)."""
import random, subprocess, os, math
from f18_dfs_support import build, P_MOD, exact_rank
from f18_min_support import exact_det
random.seed(53)
HERE = os.path.dirname(os.path.abspath(__file__))
for m in range(4, 11):
    T, tau, L = build(m, 0)
    S = sorted(random.sample(range(T + 1), m))
    coef = [random.randint(1, 9) for _ in S]
    # scale columns to a common denominator is unnecessary: columns are integers; the planted target is integral
    tgt = [sum(c * L[t][j] for c, t in zip(coef, S)) for j in range(m + 1)]
    if tgt[m] % P_MOD == 0: print("skip", m); continue
    inp = f"/tmp/f18plant_m{m}.txt"
    with open(inp, "w") as fh:
        fh.write(f"{m} {T} {P_MOD}\n" + " ".join(str(x % P_MOD) for x in tgt) + "\n")
        for t in range(T + 1): fh.write(" ".join(str(x % P_MOD) for x in L[t]) + "\n")
    out = subprocess.run([os.path.join(HERE, "f18_dfs_support_bin"), inp, "0", "1"], capture_output=True, text=True).stdout
    found = [tuple(int(x) for x in l.split()[2:]) for l in out.splitlines() if l.startswith("CAND leaf")]
    exact = [F for F in found if exact_det([[tgt[j]] + [L[t][j] for t in F] for j in range(m + 1)]) == 0]
    print(f"m={m}: planted {tuple(S)}; reported {len(found)} sets, exact zeros {exact}; planted found: {tuple(S) in exact}")
