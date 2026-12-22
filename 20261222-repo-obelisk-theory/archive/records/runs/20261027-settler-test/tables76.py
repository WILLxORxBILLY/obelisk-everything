# SPDX-License-Identifier: MIT
"""Tables for RESULTS.md (tracker #76), read from results76.json only (no recomputation). Written after the run."""
import json, os
HERE = os.path.dirname(os.path.abspath(__file__))
r = json.load(open(os.path.join(HERE, "results76.json")))
D = ("tent", "sector", "sweep"); FR = (0.0, 0.25, 0.5, 0.75, 1.0)
K = ("chord_to_tent", "chord_to_sector", "chord_to_sweep", "route_to_tent", "route_to_sector", "route_to_sweep",
     "chord_random", "route_random", "decel")
m = r["main"]
def pc(a, b): return f"{100*a/b:.1f}" if b else "-"
print("gate", r["gate"]["pass"], r["gate"]["g1"], r["gate"]["g2"], r["gate"]["g2b"], "cut", r["cut"], "wall", round(r["wall_s"]))
print("\nIn-population rates: movers' settler-like share among decided movers at fraction 0, per N and truth")
for N in (20, 40):
    print(f" N{N}", {x: pc(m[f'N{N}|decel|0.0|{x}']['sl_mover'], m[f'N{N}|decel|0.0|{x}']['used_mover']) for x in D})
print("\nKind's settler-like share among its decided stands, pooled over 25-100%, per N and truth")
for N in (20, 40):
    for k in K:
        print(f" N{N} {k:16s}", {x: pc(sum(m[f'N{N}|{k}|{f}|{x}']['sl_kind'] for f in FR[1:]), sum(m[f'N{N}|{k}|{f}|{x}']['used_kind'] for f in FR[1:])) for x in D})
print("\nR_set flagged % of named, per truth t/s/w, fractions 0..100")
for N in (20, 40):
    for k in K:
        print(f" N{N} {k:16s} " + " | ".join("/".join(pc(m[f'N{N}|{k}|{f}|{x}']['flag_set'], m[f'N{N}|{k}|{f}|{x}']['named']) for x in D) for f in FR))
print("\nseparation"); 
for N in (20, 40):
    for k in K:
        print(f" N{N} {k:16s}", [r["separation"][f"N{N}|{k}|{f}"] for f in FR[1:]], "kind:", r["kind_separated"][f"{k}|N{N}"])
print("overall", r["overall"])
print("\nTimed error % before -> after drop (no answer %), per truth, fractions 25..100")
for N in (20, 40):
    for k in K:
        for x in D:
            row = []
            for f in FR[1:]:
                c = m[f"N{N}|{k}|{f}|{x}"]
                row.append(f"{pc(c['wrong_t'], c['named'])}->{pc(c['drop_wrong'], c['drop_named'])} ({pc(c['drop_none'], c['named'])})")
            print(f" N{N} {k:16s} {x:6s} " + " | ".join(row))
print("\nfraction 0 drop: per N, truth: drop error, none")
for N in (20, 40):
    print(f" N{N}", {x: (pc(m[f'N{N}|decel|0.0|{x}']['drop_wrong'], m[f'N{N}|decel|0.0|{x}']['drop_named']), pc(m[f'N{N}|decel|0.0|{x}']['drop_none'], m[f'N{N}|decel|0.0|{x}']['named'])) for x in D})
print("\nbroke (right -> wrong) % of named, max over cells with fraction <= 50%:")
mx = max((100*c['drop_broke']/c['named'], k) for k, c in m.items() if float(k.split('|')[2]) <= 0.5 and c['named'])
print(" ", mx)
print("all cells broke > 3%:", [(k, c['drop_broke'], c['named']) for k, c in m.items() if c['named'] and c['drop_broke'] > 0.03*c['named']])
print("\nCoverage of wrong named (N20, tent true): wrong, R_set, R_p, either")
for N in (20, 40):
  for x in D:
    for k in K:
        print(f" N{N} {x:6s} {k:16s} " + " | ".join(f"{m[f'N{N}|{k}|{f}|{x}']['wrong_t']}: {m[f'N{N}|{k}|{f}|{x}']['flag_set_wrong']}/{m[f'N{N}|{k}|{f}|{x}']['flag_rp_wrong']}/{m[f'N{N}|{k}|{f}|{x}']['flag_either_wrong']}" for f in FR[1:]))
