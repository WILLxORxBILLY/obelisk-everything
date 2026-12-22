"""Summarise a pair of sweeps: where the dark state gives way going up, where the lit state ends going down, any gains that never settle,
   and any gains where up and down end in different states. Scratch."""
import sys, os
NAMES = {0: "A+ (store law)", 1: "A- (its mirror image)", 2: "C+ (contrast, sharpening)", 3: "C- (contrast, softening)", 4: "|c| (size of contrast)", 5: "c^2 (contrast squared)"}
def load(fn):
    rows = []
    if not os.path.exists(fn): return rows
    for line in open(fn):
        if not line.startswith("gam="): continue
        d = dict(p.split("=") for p in line.split())
        rows.append({k: (v if k == "status" else float(v)) for k, v in d.items()})
    return rows
def summarise(setting, law, n=24, verbose=False):
    up = {round(r["gam"], 3): r for r in load(f"sw3/{setting}_n{n}_law{law}_up.txt")}; dn = {round(r["gam"], 3): r for r in load(f"sw3/{setting}_n{n}_law{law}_down.txt")}
    if not up and not dn: return
    gains = sorted(set(up) | set(dn))
    lit = lambda r: r is not None and (r["status"] == "moving" or r["outside_total"] > 1e-6)
    up_on = next((g for g in gains if g in up and lit(up[g])), None); dn_off = min((g for g in gains if g in dn and lit(dn[g])), default=None)
    mov = lambda d: [g for g in gains if g in d and d[g]["status"] == "moving"]
    diff = [g for g in gains if g in up and g in dn and up[g]["status"] != "moving" and dn[g]["status"] != "moving" and abs(up[g]["outside_total"] - dn[g]["outside_total"]) > 1e-4*max(1e-9, dn[g]["outside_total"]) + 1e-7]
    print(f"[{setting}, n={n}] {NAMES[law]}: going up the dark state gives way at {up_on}; going down the lit state lasts to {dn_off}")
    for name, d in (("up", up), ("down", dn)):
        m = mov(d)
        if m:
            print(f"   never settles on the way {name} at gains {m[0]}..{m[-1]} ({len(m)} values): " + "; ".join(f"g={g}: total {d[g]['swing_min']:.3g}..{d[g]['swing_max']:.3g} period {d[g]['swing_period']:.4g}" for g in m[:: max(1, len(m)//5)]))
    if diff: print(f"   up and down end in different resting states at gains {diff[0]}..{diff[-1]} ({len(diff)} values), e.g. g={diff[len(diff)//2]}: up {up[diff[len(diff)//2]]['outside_total']:.4g} down {dn[diff[len(diff)//2]]['outside_total']:.4g}")
    if verbose:
        for g in gains:
            r = dn.get(g) or up.get(g); u = up.get(g)
            print(f"   g={g:5.2f} down: {dn[g]['status'] if g in dn else '-':6s} total {dn[g]['outside_total'] if g in dn else float('nan'):.5g} inside {dn[g]['inside_total'] if g in dn else float('nan'):.5g} R {r['R_0']:.3f}/{r['R_mid']:.3f}/{r['R_rim']:.3f} E {r['E_0']:.3g}/{r['E_mid']:.3g}/{r['E_rim']:.3g} Q {r['Q_0']:.3g}/{r['Q_mid']:.3g}/{r['Q_rim']:.3g} first lit {int(r['first_lit_band'])} | up: {u['status'] if u else '-':6s} total {u['outside_total'] if u else float('nan'):.5g}")
if __name__ == "__main__":
    setting = sys.argv[1]; laws = [int(v) for v in sys.argv[2].split(",")]; n = int(sys.argv[3]) if len(sys.argv) > 3 else 24; verbose = len(sys.argv) > 4
    for law in laws: summarise(setting, law, n, verbose)
