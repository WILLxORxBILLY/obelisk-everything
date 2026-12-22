"""Join 3 at a fixed continuum drift under mesh refinement. Scratch, candidate only.
   c_a, c_d: drift constants (speed per unit g, per unit t) across and down; theta = c/n on the lattice."""
import subprocess, sys, re
def run(n, ca, cd, E0=50.0, scheme=0, outs="0.05,0.25,1,5", R2=20, gam=4.0, kap_t=36.0, lam_t=27.0, mu_t=0.0, extra=""):
    cmd = ["./j3", f"n={n}", f"R2={R2}", "join=3", f"gam={gam}", f"tha={ca/n}", f"thd={cd/n}", f"E0={E0}", f"scheme={scheme}",
           f"kap={kap_t/n**2}", f"lam={lam_t/n**2}", f"mu={mu_t/n**2}", f"outs={outs}", "quiet=1"] + extra.split()
    out = subprocess.run(cmd, capture_output=True, text=True).stdout
    rows = []; cross = {}
    for line in out.splitlines():
        if line.startswith("t="):
            d = dict(kv.split("=") for kv in line.split()); rows.append({k: float(v) for k, v in d.items()})
        elif line.startswith("cross:"):
            for kv in line.split()[1:]:
                k, v = kv.split("="); cross[k] = float(v)
    return rows, cross
if __name__ == "__main__":
    ca = float(sys.argv[1]); cd = float(sys.argv[2]); scheme = int(sys.argv[3]); E0 = float(sys.argv[4]); ns = [int(x) for x in sys.argv[5].split(",")]
    outs = sys.argv[6] if len(sys.argv) > 6 else "0.05,0.25,1,5"
    for n in ns:
        rows, cross = run(n, ca, cd, E0, scheme, outs)
        print(f"n={n:3d} ca={ca:g} cd={cd:g} scheme={scheme} E0={E0:g} | S: " + " ".join(f"{r['S']:.4f}" for r in rows)
              + " | Mc: " + " ".join(f"{r['Mc']:.3f}" for r in rows) + " | PA: " + " ".join(f"{r['PA']:.3f}" for r in rows)
              + f" | t_half={cross.get('t0.5', -1):.4f}", flush=True)
