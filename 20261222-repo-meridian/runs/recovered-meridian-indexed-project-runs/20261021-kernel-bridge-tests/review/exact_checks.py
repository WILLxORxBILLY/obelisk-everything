"""Independent review checks for the kernel bridge probes.
Exact rational arithmetic where possible; float only for exp() with large margins.
Expected before running: all identities hold; contact-step results depend on tie convention.
"""
from fractions import Fraction as F
import json, math
from pathlib import Path

U = [F(-1), F(-1, 2), F(0), F(1, 2), F(1)]
PAT = {
    "center": [0, 0, 1, 0, 0], "ends": [F(1, 2), 0, 0, 0, F(1, 2)],
    "uniform": [F(1, 5)] * 5, "near_side": [1, 0, 0, 0, 0], "far_side": [0, 0, 0, 0, 1],
    "skew": [F(2, 5), F(3, 10), F(1, 5), F(1, 10), 0],
    "outer": [F(1, 8), 0, F(3, 4), 0, F(1, 8)], "inner": [0, F(1, 2), 0, F(1, 2), 0],
}
E0 = F(2)
out = {"checks": []}

def rec(name, ok, detail=None):
    assert ok, name
    out["checks"].append({"check": name, "passed": True, "detail": detail})

def moments(x, e):
    E = sum(e); mu = sum(a * b for a, b in zip(x, e)) / E
    c = lambda k: sum(b * (a - mu) ** k for a, b in zip(x, e)) / E
    return E, mu, c(2), c(3), c(4)

def state(c, R, p):
    return [c + R * u for u in U], [E0 * F(w) for w in p]

g_aff = lambda x: 3 - x;  g_quad = lambda x: 1 + x * x
g_inv = lambda x: 1 / (1 + x)

for c in (F(1, 2), F(1), F(2)):
    for R in (F(1, 40), F(1, 20), F(1, 10), F(1, 5), F(2, 5)):
        for name, p in PAT.items():
            x, e = state(c, R, p)
            E, mu, s2, k3, k4 = moments(x, e)
            P = lambda g: sum(g(a) * b for a, b in zip(x, e))
            assert P(lambda _: F(1)) == E                     # constant null
            assert P(g_aff) == E * g_aff(mu)                   # affine centroid exact
            assert P(g_quad) == E * (g_quad(mu) + 2 * s2 / 2)   # quadratic, g''=2
            # inverse conduction bounds; xmin over support with e>0 (mu is in hull)
            xmin = min(a for a, b in zip(x, e) if b > 0)
            Pc = E * g_inv(mu); P2 = E * (g_inv(mu) + (2 / (1 + mu) ** 3) * s2 / 2)
            m3abs = sum(b * abs(a - mu) ** 3 for a, b in zip(x, e)) / E
            assert 0 <= P(g_inv) - Pc <= E * s2 / (1 + xmin) ** 3   # Jensen: one-sided
            assert abs(P(g_inv) - P2) <= E * m3abs / (1 + xmin) ** 4
            # centroid drift identity at t=0 under de=-g e
            for g in (g_aff, g_quad, g_inv):
                ed = [-g(a) * b for a, b in zip(x, e)]
                Ed = sum(ed)
                mud = (sum(a * b for a, b in zip(x, ed)) - mu * Ed) / E
                cov = sum(b * (a - mu) * (g(a) - sum(g(xx) * ee for xx, ee in zip(x, e)) / E)
                          for a, b in zip(x, e)) / E
                assert Ed == -P(g) and mud == -cov
rec("constant null, affine/quadratic exactness, inverse bounds (one-sided below), "
    "mu_dot=-Cov_e(x,g), E_dot=-P: all 3 centers x 5 radii x 8 patterns", True)

# Matched-moment pair at c=1, R=1/2
x, eo = state(F(1), F(1, 2), PAT["outer"]); _, ei = state(F(1), F(1, 2), PAT["inner"])
mo, mi = moments(x, eo), moments(x, ei)
rec("outer/inner share E, mu, s2, third central moment; fourth differs",
    mo[:4] == mi[:4] and mo[4] != mi[4],
    {"E_mu_s2_k3": [str(v) for v in mo[:4]], "k4_outer": str(mo[4]), "k4_inner": str(mi[4])})
Pinv = lambda e: sum(g_inv(a) * b for a, b in zip(x, e))
rec("inverse coupling distinguishes matched pair", Pinv(eo) != Pinv(ei),
    {"outer": str(Pinv(eo)), "inner": str(Pinv(ei))})

# Contact step: tie convention at a sampled compartment (x=1 is the u=0 compartment when c=1)
def step(ge):
    return (lambda a: F(10) if a >= 1 else F(1)) if ge else (lambda a: F(10) if a > 1 else F(1))
ties = {}
for ge in (True, False):
    g = step(ge); key = "x>=1" if ge else "x>1"; ties[key] = {}
    for name in ("center", "ends", "outer", "inner"):
        for R in (F(1, 40), F(2, 5)):
            xs, e = state(F(1), R, PAT[name]); E, mu, *_ = moments(xs, e)
            P = sum(g(a) * b for a, b in zip(xs, e)); Pc = E * g(mu)
            ties[key][f"{name}_R={R}"] = {"P": str(P), "Pc": str(Pc), "err": str(P - Pc)}
rec("contact-step centroid error for symmetric patterns does not shrink with R; "
    "but exactness/size of error depends on tie convention",
    ties["x>=1"]["center_R=1/40"]["err"] == "0" and ties["x>1"]["center_R=1/40"]["err"] == "0"
    and ties["x>=1"]["ends_R=1/40"]["err"] == ties["x>=1"]["ends_R=2/5"]["err"] != "0"
    and ties["x>=1"]["outer_R=1/40"]["P"] != ties["x>1"]["outer_R=1/40"]["P"], ties)

# Affine: same E, mu (and equal initial power) yet different E(t). Exact structure:
# E(t)=sum e_j exp(-(3-x_j)t) = e^{-3t} * sum e_j e^{x_j t}: the full excitation distribution's MGF.
def Et(e, t): return sum(float(b) * math.exp(-float(g_aff(a)) * t) for a, b in zip(x, e))
_, ec = state(F(1), F(1, 2), PAT["center"]); _, ee = state(F(1), F(1, 2), PAT["ends"])
rows = {t: (Et(ec, t), Et(ee, t)) for t in (0.5, 1, 2, 4)}
rec("affine center vs ends: equal P(0)=4, ends retain more energy for all t>0 (AM-GM)",
    all(b - a > 1e-6 * a for a, b in rows.values()), {str(t): v for t, v in rows.items()})
rows2 = {t: (Et(eo, t), Et(ei, t)) for t in (0.5, 1, 2, 4)}
rec("affine outer vs inner: equal E, mu, s2, k3 still diverge in E(t) (fourth-order in t)",
    all(abs(a - b) > 1e-12 for a, b in rows2.values()), {str(t): v for t, v in rows2.items()})
# Masses/positions: invariant of the declared model, not a finding.
out["note"] = ("Fixed mass and positions are assumptions of the model; asserting them tests the code, "
               "not the world. All passing identities are mathematics, not evidence for Obelisk.")
out["status"] = "PASS"
Path(__file__).with_name("exact-checks.json").write_text(json.dumps(out, indent=2) + "\n")
print("PASS", len(out["checks"]), "check groups")
