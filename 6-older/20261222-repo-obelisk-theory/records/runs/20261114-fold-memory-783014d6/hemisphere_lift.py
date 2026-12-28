"""Checks for the hemisphere lift (agent-written, 2026-11-14, session 783014d6; scratch, not filed).

Conventions. Complex 2x2 table J(S0; x, y, z) = (S0*1 + x*sx + y*sy + z*sz)/2.
Drawn cone (C-082 encoding): real tables, y = 0; depth below A = S0 = D; drawn horizontal
coordinates (z, x); distance from the centre line r = sqrt(z^2 + x^2); q = r / D.
Each check prints PASS/FAIL; planted errors must FAIL.
"""
import numpy as np

rng = np.random.default_rng(20261114)
sx = np.array([[0, 1], [1, 0]], complex)
sy = np.array([[0, -1j], [1j, 0]])
sz = np.array([[1, 0], [0, -1]], complex)
I2 = np.eye(2)
ok_all = True


def J(S0, x, y, z):
    return 0.5 * (S0 * I2 + x * sx + y * sy + z * sz)


def h2(p):
    p = np.clip(p, 1e-300, 1)
    q = np.clip(1 - p, 1e-300, 1)
    return -(p * np.log2(p) + q * np.log2(q))


def vn(M):
    w = np.linalg.eigvalsh(M / np.trace(M).real)
    w = w[w > 1e-15]
    return float(-(w * np.log2(w)).sum())


def report(name, ok, detail=""):
    global ok_all
    ok_all &= ok
    print(("PASS " if ok else "FAIL ") + name + (" | " + detail if detail else ""))


def drawn_sample(n):
    D = rng.uniform(0.05, 1, n)
    q = rng.uniform(0, 1, n)
    th = rng.uniform(0, 2 * np.pi, n)
    return D, q * D, th


# L1: the two lifts are pure and their even mix is the drawn table; drawn cone = slice = shadow
def check_L1(lift_sign=1.0, height=lambda D, r: np.sqrt(D * D - r * r)):
    worst = 0.0
    D, r, th = drawn_sample(3000)
    for Di, ri, ti in zip(D, r, th):
        z, x = ri * np.cos(ti), ri * np.sin(ti)
        y = height(Di, ri)
        Pp, Pm = J(Di, x, lift_sign * y, z), J(Di, x, -y, z)
        R = J(Di, x, 0, z)
        worst = max(worst, abs(np.linalg.det(Pp)), abs(np.linalg.det(Pm)),
                    np.abs((Pp + Pm) / 2 - R).max(), np.abs(Pp.real - R.real).max(),
                    abs(np.linalg.eigvalsh(Pp).min()) if np.linalg.eigvalsh(Pp).min() < 0 else 0)
    return worst


w = check_L1()
report("L1 two pure lifts, mix = drawn table, real part = drawn table", w < 1e-12, f"worst {w:.1e}")
w = check_L1(height=lambda D, r: np.sqrt(D * D - r * r) * 1.02)
report("L1 planted (height 2% off) must fail", not (w < 1e-12), f"worst {w:.1e}")
# any valid complex table over a drawn point has y^2 <= D^2 - r^2, with equality only for pure
viol = 0
for _ in range(20000):
    D = rng.uniform(0, 1); z, x, y = rng.uniform(-1, 1, 3)
    M = J(D, x, y, z)
    if np.linalg.eigvalsh(M).min() >= -1e-12 and y * y > D * D - z * z - x * x + 1e-9:
        viol += 1
report("L1b shadow of the complex cone is exactly the drawn cone", viol == 0, f"violations {viol}")

# L2: overlap q^2, drawn entropy = Holevo bound on which-half, best guess (1+height)/2
worst = 0.0
for q in np.linspace(0, 0.999, 200):
    y = np.sqrt(1 - q * q)
    Pp, Pm = J(1, q, y, 0), J(1, q, -y, 0)
    vp = np.linalg.eigh(Pp)[1][:, 1]; vm = np.linalg.eigh(Pm)[1][:, 1]
    ov = abs(np.vdot(vp, vm)) ** 2
    mix = (Pp + Pm) / 2
    holevo = vn(mix) - 0.5 * (vn(Pp) + vn(Pm))
    tdist = 0.5 * np.abs(np.linalg.eigvalsh(Pp - Pm)).sum()
    worst = max(worst, abs(ov - q * q), abs(holevo - h2((1 + q) / 2)), abs(tdist - y))
report("L2 overlap = q^2; Holevo bound = drawn entropy; distinguishability = hidden height", worst < 1e-9,
       f"worst {worst:.1e}")
print("     drawn entropy at q = 0, 0.3, 0.6, 0.9:", [round(float(h2((1 + q) / 2)), 3) for q in (0, .3, .6, .9)],
      "best guess of the half:", [round((1 + np.sqrt(1 - q * q)) / 2, 3) for q in (0, .3, .6, .9)])

# L3: level hemisphere -> disc density 1/(2 pi sqrt(1-q^2)); hidden height uniform (Archimedes)
N = 2_000_000
v = rng.normal(size=(N, 3)); v /= np.linalg.norm(v, axis=1)[:, None]
v[:, 2] = np.abs(v[:, 2])  # one hemisphere; third coordinate = hidden height
q = np.hypot(v[:, 0], v[:, 1])
a = np.linspace(0.05, 0.95, 19)
emp = np.array([(q <= ai).mean() for ai in a])
exact = 1 - np.sqrt(1 - a * a)
hh = np.array([(v[:, 2] <= ai).mean() for ai in a])
e1, e2 = np.abs(emp - exact).max(), np.abs(hh - a).max()
report("L3 level hemisphere: P(q<=a) = 1 - sqrt(1-a^2); hidden height uniform", max(e1, e2) < 2e-3,
       f"worst {max(e1, e2):.1e}")
e3 = np.abs(emp - a * a).max()
report("L3 planted (shadow level on the disc) must fail", not (e3 < 2e-3), f"worst {e3:.1e}")
mean_hemi = h2((1 + q) / 2).mean()

# L4: level solid cone (rays through A) -> level normalised disc -> hemisphere density prop. to height
M = 2_000_000
pts = rng.uniform(-1, 1, (M, 3)); pts[:, 2] = rng.uniform(0, 1, M)  # (x, z_h, depth) in a box
inside = np.hypot(pts[:, 0], pts[:, 1]) <= pts[:, 2]
qq = np.hypot(pts[inside, 0], pts[inside, 1]) / pts[inside, 2]
emp2 = np.array([(qq <= ai).mean() for ai in a])
e4 = np.abs(emp2 - a * a).max()
report("L4 level solid cone gives a level normalised disc", e4 < 2e-3, f"worst {e4:.1e}")
yh = np.sqrt(1 - qq * qq)  # lifted height; hemisphere density prop. to height => P(height<=b) = b^2
emp3 = np.array([(yh <= ai).mean() for ai in a])
e5 = np.abs(emp3 - a * a).max()
report("L4b its lift: P(height <= b) = b^2 (density on the hemisphere grows with height)", e5 < 2e-3,
       f"worst {e5:.1e}")
mean_disc = h2((1 + qq) / 2).mean()
print(f"     mean drawn entropy: level hemisphere {mean_hemi:.4f} bits; level cone {mean_disc:.4f} bits")

# L5: the room between cone and cylinder. Advisor's map (Gemini thread, 14 Nov):
#   place (D, r, phi), D <= r <= 1  ->  R = (rho cos phi, rho sin phi, D), rho = sqrt(r^2 - D^2), total 1.
# Flat slice (phi = 0): it equals the pure lift of the place's mirror table, topped up evenly to total 1.
worst = 0.0
for _ in range(3000):
    D = rng.uniform(0, 1); r = rng.uniform(D, 1); rho = np.sqrt(r * r - D * D)
    adv = J(1, rho, 0, D)                      # advisor, phi = 0 (x carries rho, z carries D)
    mirror = J(r, 0, 0, D)                     # mirror point: depth r, drawn component D (on z)
    lift = J(r, rho, 0, D)                     # its pure lift, hidden part placed on x in this slice
    worst = max(worst, abs(np.linalg.det(lift)), np.abs(lift.real - mirror.real - 0.5 * rho * sx).max(),
                np.abs(adv - (lift + 0.5 * (1 - r) * I2)).max())
report("L5 flat slice: advisor's qubit = lift of the mirror table + even top-up (1 - r)", worst < 1e-12,
       f"worst {worst:.1e}")
# round the axis they differ: same sphere of radius r, different circles
D, r = 0.4, 0.8; rho = np.sqrt(r * r - D * D); phis = np.linspace(0, 2 * np.pi, 7)[:-1]
ours = np.array([[D * np.cos(p), D * np.sin(p), rho] for p in phis])      # (z, x, y): turn about hidden y
adv = np.array([[D, rho * np.cos(p), rho * np.sin(p)] for p in phis])     # (z, x, y): turn about z
same_len = np.allclose(np.linalg.norm(ours, axis=1), r) and np.allclose(np.linalg.norm(adv, axis=1), r)
# a single rotation taking one circle to the other must take axis y to axis z and keep heights: rho = D needed
report("L5b round the axis: both circles lie on the sphere of radius r, about different axes",
       same_len and abs(rho - D) > 1e-6, f"heights {rho:.3f} (about y) vs {D:.3f} (about z)")

print("ALL PASS (each planted error was caught)" if ok_all else "SOMETHING FAILED")
