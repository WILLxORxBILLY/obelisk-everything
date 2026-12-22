"""Dynamic check of the three rest states with the time-stepping engine: nudge the middle state up and down, nudge the lit state, come down from the top.
   Scratch, candidate only."""
import struct, subprocess, sys, math
from rest import Rest
def write_state(fn, u, sig):
    with open(fn, "wb") as f: f.write(struct.pack(f"{len(u)}d", *u)); f.write(struct.pack(f"{len(sig)}d", *sig))
def settle(R, gam, fn=None, scale=1.0, E0=None, tend=4000):
    n = R.n
    cmd = ["./j3", f"n={n}", "R2=6", f"join={R.join}", f"gam={gam}", f"mu={R.mu}", f"tau={R.tau}", f"kap={R.kap}", f"lam={R.lam}",
           f"alpha={R.alpha}", f"rscale={R.rsc}", "mode=settle", f"tend={tend}", "quiet=1", "tol=1e-3", "rest=1e-10"]
    if fn: cmd += [f"load={fn}", f"loadscale={scale}"]
    else: cmd += [f"E0={E0}", "everywhere=1", "sig0=1"]
    out = subprocess.run(cmd, capture_output=True, text=True).stdout.splitlines()[0]
    d = dict(kv.split("=") for kv in out.split() if "=" in kv)
    return d["status"], float(d["U"]), float(d["Uc"]), float(d["Mc"])
join = int(sys.argv[1]); n = int(sys.argv[2]); gains = [float(v) for v in sys.argv[3].split(",")]
R = Rest(n, join); pts = R.branch(40.0 if join == 1 else 120.0)
for g in gains:
    st = R.at_gain(pts, g)
    for name in ("lit", "mid"):
        u, arr, r, q, dz = R.state(st[name], g); write_state(f"st_{join}_{name}.bin", u, r)
        m = R.measures(st[name], g)
        print(f"join {join} n={n} gain {g:g} {name} rest state from the rest equations: U={m['U']:.6f} Uc={m['Uc']:.6f} Mc={m['Mc']:.5f}")
    for sc in (1.03, 0.97):
        print(f"   middle state x {sc}: ->", settle(R, g, f"st_{join}_mid.bin", sc))
    for sc in (2.0, 0.6, 1.0):
        print(f"   lit state x {sc}: ->", settle(R, g, f"st_{join}_lit.bin", sc))
    top = g if join == 1 else R.tau*g/R.mu
    print(f"   down from the top state (density {top:g} everywhere, stores full): ->", settle(R, g, None, 1.0, top))
