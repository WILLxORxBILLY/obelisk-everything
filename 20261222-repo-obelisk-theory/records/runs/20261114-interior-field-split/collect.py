"""Collect the onset table from the sweep files. Scratch."""
import os
def load(fn):
    rows = {}
    if not os.path.exists(fn): return rows
    for line in open(fn):
        if not line.startswith("gam="): continue
        d = dict(p.split("=") for p in line.split())
        rows[round(float(d["gam"]), 3)] = {k: (v if k == "status" else float(v)) for k, v in d.items()}
    return rows
lit = lambda r: r["status"] == "moving" or r["outside_total"] > 1e-6
def ends(setting, law, n=24):
    up, dn = load(f"sw3/{setting}_n{n}_law{law}_up.txt"), load(f"sw3/{setting}_n{n}_law{law}_down.txt")
    up_on = next((g for g in sorted(up) if lit(up[g])), None); dn_low = min((g for g in dn if lit(dn[g])), default=None)
    return up_on, dn_low, len(up), len(dn)
LABEL = {"main": "all absorbed fed in, reach 0.2", "r01": "all fed in, reach 0.1", "r05": "all fed in, reach 0.5", "fed03": "30% fed in, reach 0.2", "fed3": "3x fed in, reach 0.2",
         "match": "ring-matched feed (28%), reach 0.2", "ring": "ring stores (old surface stores)", "slow": "main, outside 10x slower", "fast": "main, outside 10x faster", "qslow": "main, inside 10x slower"}
for n in (24, 12):
    for setting in ("main", "r01", "r05", "fed03", "fed3", "match", "ring", "slow", "fast", "qslow"):
        row = []
        for law, nm in ((2, "sharpening"), (3, "softening"), (0, "store rule"), (1, "store rule mirrored")):
            u, d, nu, nd = ends(setting, law, n)
            if nu or nd: row.append(f"{nm}: dark gives way going up at {u}, lit lasts going down to {d} ({nu}/{nd} gains)")
        if row: print(f"n={n} [{LABEL[setting]}] " + " | ".join(row))
