"""Edge cases of the cast (arms not landing on the slanted surface) and what candidate
conventions would imply. Enumerates; adopts no convention (brief rule 8).

Run:  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python edge_cases.py
"""
import numpy as np

OUT = []
def say(*a):
    s = " ".join(str(x) for x in a); print(s); OUT.append(s)

def lit_heights(r, h, conv):
    """Heights (on the slanted surface) lit by the right-angle wedge of the place (r, h),
    under a convention for rays that do not reach the slanted surface piece 0<=h<=1.
    Brute force over 2001 wedge rays; returns (lo, hi, fraction of rays landing)."""
    d = r + h - 1
    psi = np.linspace(0, np.pi / 2, 2001)
    t = d / (np.sin(psi) + np.cos(psi))         # where each ray meets the slant LINE r+h=1
    hh = h - t * np.cos(psi); rr = r - t * np.sin(psi)
    on = (hh >= -1e-12) & (hh <= 1 + 1e-12) & (rr >= -1e-12)
    if conv == "nothing":          # rays off the piece land on nothing
        H = hh[on]
    elif conv == "extend-line":    # virtual landing on the continued slant line (off the fixed cone)
        H = hh
    elif conv == "clamp":          # off-piece rays reassigned to the nearest end (rim or apex)
        H = np.clip(hh, 0, 1)
    elif conv == "law-only":       # a place whose two arms do not both land casts nothing
        H = hh if (r <= 1 and 0 <= h <= 1) else hh[:0]
    if len(H) == 0:
        return None, None, 0.0
    return H.min(), H.max(), on.mean()

say("== Edge places: lit heights [lo, hi] and fraction of wedge rays that reach the slanted surface ==")
places = [("inside range", 0.7, 0.6), ("r>1, 0<=h<=1", 1.4, 0.5), ("r>1, h=0", 1.3, 0.0),
          ("h>1, r<=1", 0.5, 1.2), ("h=1, r<=1", 0.6, 1.0), ("r>1, h>1", 1.3, 1.2),
          ("r>1, h<0", 1.5, -0.2), ("on axis above A", 0.0, 1.3), ("on surface", 0.4, 0.6)]
for name, r, h in places:
    row = [f"{name:16s} (r={r}, h={h}, d={r+h-1:+.2f}):"]
    for conv in ["nothing", "extend-line", "clamp", "law-only"]:
        lo, hi, fr = lit_heights(r, h, conv)
        row.append(f"{conv}=" + ("none" if lo is None else f"[{lo:.2f},{hi:.2f}]"))
    lo, hi, fr = lit_heights(r, h, "nothing")
    row.append(f"landing fraction={fr:.3f}")
    say(" ".join(row))

say("\n== Receiving set of a surface point s=(rho, 1-rho): area of senders in the meridian half-plane ==")
say("law-only: senders r in [rho,1], h in [1-rho,1] -> area rho(1-rho); partial landing ('nothing'):")
say("senders r >= rho, h in [1-rho, 1], unbounded in r: area grows with the outer edge R of the domain.")
for rho in [0.05, 0.25, 0.5, 0.75, 0.95]:
    # brute-force count on a grid (step 0.002) for law-only, and for 'nothing' with R = 2 and R = 4
    g = np.arange(0, 4.0, 0.002)
    G = np.arange(0, 1.0001, 0.002)
    Rr, Hh = np.meshgrid(g, G, indexing="ij")
    quad = (Rr >= rho) & (Hh >= 1 - rho)
    a_law = (quad & (Rr <= 1)).sum() * 0.002**2
    a2 = (quad & (Rr <= 2)).sum() * 0.002**2
    a4 = (quad & (Rr <= 4)).sum() * 0.002**2
    say(f"rho={rho:.2f} (height {1-rho:.2f}): law-only area={a_law:.4f} (rho(1-rho)={rho*(1-rho):.4f});"
        f" partial landing, R=2: {a2:.4f} (rho(2-rho)={rho*(2-rho):.4f}); R=4: {a4:.4f} (rho(4-rho)={rho*(4-rho):.4f})")

with open("edge_cases.out", "w") as f:
    f.write("\n".join(OUT) + "\n")
