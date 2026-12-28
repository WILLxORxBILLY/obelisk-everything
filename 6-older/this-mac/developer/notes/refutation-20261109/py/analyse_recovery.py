"""Tabulate runs/recovery-2.jsonl (REFUTATION.md E5, second table) and check that arms A to C reproduce
runs/recovery-1.jsonl row for row. Agent-written 2026-11-09 about 18:57 CST."""
import json
import statistics as st
import sys

old = [json.loads(l) for l in open(sys.argv[1] if len(sys.argv) > 1 else "../runs/recovery-1.jsonl")]
new = [json.loads(l) for l in open(sys.argv[2] if len(sys.argv) > 2 else "../runs/recovery-2.jsonl")]
key = lambda r: (r["idx"], r["kind"], r["W"])
N = {key(r): r for r in new}
print("recovery-1 rows", len(old), "reproduced exactly in recovery-2:", sum(all(N[key(r)][f] == r[f] for f in r) for r in old))
print("arm W  n  ended1  moments_in_gap(med)  repeat/first: median [quartiles]  >=0.9  >=0.5  <0.1  repeat_reach4  "
      "wave_frozen  fatigue_kept(med)  e1(med)")
for kind, W in (("A", 400), ("B", 40), ("B", 400), ("C", 40), ("C", 400), ("D", 40), ("D", 400), ("E", 40), ("E", 400),
                ("F", 40), ("F", 400)):
    rs = [r for r in new if r["kind"] == kind and r["W"] == W]
    sel = [r for r in rs if r.get("ended1", True)]
    x = [r["e2"] / r["e1"] for r in sel]
    q = [round(v, 3) for v in st.quantiles(x, n=4)]
    fz = f"{sum(r['wave_frozen'] for r in sel)}/{len(sel)}" if kind in "DEF" else "-"
    fk = f"{st.median(r['F_kept'] for r in sel if r['F_kept'] is not None):.3f}" if kind in "DEF" else "-"
    print(f"{kind} {W:3d} {len(rs)} {len(sel):4d} {st.median(r['moments'] for r in sel):6.1f} {st.median(x):7.3f} {q} "
          f"{sum(v >= 0.9 for v in x):4d} {sum(v >= 0.5 for v in x):4d} {sum(v < 0.1 for v in x):4d} "
          f"{sum(r['reach2'] == 4 for r in sel):4d} {fz:>8s} {fk:>6s} {st.median(r['e1'] for r in sel):7.1f}")
