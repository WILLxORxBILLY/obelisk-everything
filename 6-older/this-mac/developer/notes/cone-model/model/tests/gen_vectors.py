"""Write tests/vectors.json: reference values from ../../py/cone_model.py and ../../py/wave_facet.py
for the page's model.js. Standard library only. Deterministic (seeded). Agent-written 2026-11-07; version 3 groups
(polar, ray rule; verdicts through polar with H = 2 kappa) and version 4 groups (verdict_v4, expressions, band
areas, rooms, slice profile, H_min) agent-written 2026-11-08. The version 3 H_max, floor-ratio and per-moment
S9-bound groups were dropped in version 4: the page no longer uses them (py/test_cone_model.py still tests them).
The version 5 room-ring group (room_rings and room_layer) agent-written 2026-11-08. Version 6 (2026-11-08): every
radius goes through the chart (chart_radius, model_radius, polar_v6); the hyperbolic-distance, hyperbolic-circle,
count-law and version 2 verdict groups are dropped because the page no longer draws or reads radii that way, and a
chart group is added. Version 7 (2026-11-08): the version 5 room-ring group is removed with the room layer, and
expression-wave snapshots from py/slice_wave.py are added; version 8 adds their accord and quadrant shares. Version 9 adds the level values, version 10 the walk, the order-only picture and the family.

Run from anywhere:  python3 -E -s gen_vectors.py
It only evaluates the reference functions on seeded random inputs; nothing is learned from data.
"""
import json
import math
import random
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1] / "py"))

import cone_model as cm  # noqa: E402
import slice_wave as sw  # noqa: E402
import wave_facet as wf  # noqa: E402

rng = random.Random(20261107)
EXAMPLES = HERE.parents[1] / "examples"


def disc_point(rmax=0.95):
    r = rmax * math.sqrt(rng.random())
    t = rng.uniform(0, 2 * math.pi)
    return (r * math.cos(t), r * math.sin(t))


def num(v):
    return None if (isinstance(v, float) and math.isinf(v)) else v


def polar_record(f, apex, H):
    P = cm.polar_v6(tuple(f), apex, H)
    return {"f": list(f), "apex": list(apex), "H": H, "d": P["d"], "D": P["D"], "theta": P["theta"],
            "rho": num(P["rho"]), "delta": num(P["delta"]), "status": P["status"]}


def make_polar():
    """Version 6 radial coordinates (polar_v6): random apexes and H; every fifth point placed on the cone by
    from_polar_v6 with delta = 0, every fifth outside by a known departure."""
    out = []
    for i in range(40):
        apex = disc_point(0.85)
        H = rng.uniform(0.1, 12.0)
        y = rng.uniform(-1, 1)
        if i % 5 == 4:
            w = cm.from_polar_v6(y, rng.uniform(-180, 180), 0.0, apex, min(H, 3.0))
            H = min(H, 3.0)
        elif i % 5 == 3:     # a point outside by a known departure, recovered by from_polar
            w = cm.from_polar_v6(y, rng.uniform(-180, 180), rng.uniform(0.01, 1.5), apex, min(H, 2.0))
            H = min(H, 2.0)
        else:
            w = disc_point(0.97)
        rec = polar_record((w[0], y, w[1]), apex, H)
        if i % 5 == 4:
            assert rec["status"] == "on", rec
        back = cm.from_polar_v6(y, rec["theta"], rec["delta"], apex, H)
        rec["back"] = list(back)
        out.append(rec)
    return out


def make_arcs():
    out = [{"t": [], "arc": None}, {"t": [42.0], "arc": 0.0}, {"t": [170.0, -170.0], "arc": cm.smallest_arc_deg([170.0, -170.0])}]
    for _ in range(9):
        t = [rng.uniform(-180, 180) for _ in range(rng.randint(2, 7))]
        if rng.random() < 0.5:
            c = rng.uniform(-180, 180)
            t = [c + rng.uniform(-40, 40) for _ in range(len(t))]
        out.append({"t": t, "arc": cm.smallest_arc_deg(t)})
    return out


def blm_series():
    return json.loads((EXAMPLES / "blm-density.json").read_text())["series"]


def v4_record(f, apex, H):
    V = cm.verdict_v4(f, apex, H)
    return {"f": list(f), "apex": list(apex), "H": H, "d": V["d"], "D": V["D"], "theta": V["theta"],
            "rho": num(V["rho"]), "delta": num(V["delta"]), "status": V["status"]}


def make_verdict_v4():
    """Random apexes and H; mixes inside, on, outside, ceiling off the axis, beyond and above."""
    out = []
    for i in range(40):
        apex = disc_point(0.85)
        H = rng.uniform(0.1, 12.0)
        kind = i % 8
        if kind == 0:      # on the cone
            y = rng.uniform(-1, 0.95)
            w = cm.from_polar_v6(y, rng.uniform(-180, 180), 0.0, apex, min(H, 3.0))
            H = min(H, 3.0)
        elif kind == 1:    # at the ceiling off the axis
            y, w = 1.0, disc_point(0.9)
        elif kind == 2:    # beyond
            t = rng.uniform(0, 2 * math.pi)
            r = rng.uniform(1.0, 1.3)
            y, w = rng.uniform(-1, 1), (r * math.cos(t), r * math.sin(t))
        elif kind == 3:    # above the ceiling
            y, w = rng.uniform(1.01, 1.2), disc_point(0.9)
        elif kind == 4:    # inside by construction
            y = rng.uniform(-1, 0.9)
            Dm = cm.cone_depth(H, 1 - y)
            w = cm.from_polar_v6(y, rng.uniform(-180, 180), -rng.uniform(0.05, 0.95) * Dm, apex, H)
        elif kind == 5:    # the apex itself: on the cone
            y, w = 1.0, apex
        else:
            y, w = rng.uniform(-1, 1), disc_point(0.97)
        rec = v4_record((w[0], y, w[1]), apex, H)
        want = {0: "on", 1: "ceiling", 2: "beyond", 3: "above", 4: "inside", 5: "on"}.get(kind)
        if want:
            assert rec["status"] == want, (kind, rec)
        out.append(rec)
    return out


def make_expressions():
    out = []
    while len(out) < 24:
        apex = disc_point(0.85)
        H = rng.uniform(0.1, 12.0)
        y = rng.uniform(-1, 0.98)
        Dm = cm.cone_depth(H, 1 - y)
        w = cm.from_polar_v6(y, rng.uniform(-180, 180), -rng.uniform(0.0, 1.0) * Dm, apex, H)
        c = 1.0 if len(out) % 6 == 0 else rng.uniform(0.02, 0.99)
        f = (w[0], y, w[1])
        E = cm.expression(f, c, apex, H)
        if E is None:
            continue
        out.append({"f": list(f), "c": c, "apex": list(apex), "H": H, "D": E["D"], "theta": E["theta"],
                    "deltaE": E["delta_e"], "rhoE": E["rho_e"], "chart": list(E["chart"]), "model": list(E["model"])})
    # the acceptance fact of SPEC Version 4 item 10, and an excluded fact (no expression)
    E = cm.expression((0.1, 0.2, 0.1), 0.5, (0.0, 0.0), 8.0)
    out.append({"f": [0.1, 0.2, 0.1], "c": 0.5, "apex": [0.0, 0.0], "H": 8.0, "D": E["D"], "theta": E["theta"],
                "deltaE": E["delta_e"], "rhoE": E["rho_e"], "chart": list(E["chart"]), "model": list(E["model"])})
    out.append({"f": [0.5, 1.0, 0.0], "c": 0.5, "apex": [0.0, 0.0], "H": 8.0, "none": True})
    return out


def make_bands():
    out = []
    for i in range(12):
        D, delta = rng.uniform(0, 6), rng.uniform(0, 6)
        if i == 0:
            D, delta = 3.0, 0.5
        out.append({"D": D, "delta": delta, "band": cm.outside_band_area(D, delta), "area": cm.cone_area(D),
                    "vol": cm.cone_volume_flat(D)})
    return out


def make_rooms():
    out = []
    for i in range(12):
        D, c = rng.uniform(0, 6), rng.uniform(0.01, 1.0)
        if i < 3:
            c = (0.9, 0.5, 0.1)[i]
        r = cm.room_at_compatibility(D, c)
        assert abs(r - cm.outside_band_area(D, -math.log(c))) <= 1e-9 * max(1.0, r)
        out.append({"D": D, "c": c, "room": r})
    return out


def make_profiles():
    out = []
    for _ in range(12):
        D, rho = rng.uniform(0, 5), rng.uniform(0, 9)
        out.append({"D": D, "rho": rho, "f": cm.slice_profile(D, rho)})
    return out


def make_hmin():
    out = []
    for i in range(12):
        apex = disc_point(0.8)
        pts = []
        for _ in range(rng.randint(1, 10)):
            u = rng.random()
            if u < 0.15:
                t = rng.uniform(0, 2 * math.pi)
                pts.append([1.05 * math.cos(t), rng.uniform(-1, 1), 1.05 * math.sin(t)])
            elif u < 0.25:
                w = disc_point(0.9)
                pts.append([w[0], 1.0, w[1]])
            else:
                w = disc_point(0.97)
                pts.append([w[0], rng.uniform(-1, 0.98), w[1]])
        if i == 11:
            pts = [[0.3, 1.0, 0.0], [1.2, 0.0, 0.0], [0.0, 1.3, 0.0]]
        H = rng.uniform(0.1, 40.0)
        h, k = cm.h_min(pts, apex, H)
        fill = cm.cone_fill(pts, apex)
        rec = {"pts": pts, "apex": list(apex), "H": H, "h": h, "never": k, "fill": fill,
               "outside": cm.count_status_v4(pts, apex, H, "outside")}
        if h is not None:   # version 6: H >= H_min iff the fill is at most 1 iff nothing is outside
            assert (h <= H + 1e-9) == (fill <= 1 + 1e-12) == (rec["outside"] == 0)
        out.append(rec)
    return out


def make_blm_hmin():
    """Result 11.8 per moment under the version 6 chart, apex at the centre, H = 8: H_min, the cone fill and the
    never-inside count over that moment's component means (positive weight), and how many are outside."""
    series = blm_series()
    out, total_never = [], 0
    for tk in series["times"]:
        pts = []
        for F in series["facts"]:
            for C in F["components"]:
                m = C["m"].get(tk)
                w = C.get("w", 1.0)
                w = w.get(tk, 0.0) if isinstance(w, dict) else w
                if m is not None and w > 0:
                    pts.append(m)
        h, k = cm.h_min(pts, (0.0, 0.0), 8.0)
        total_never += k
        out.append({"time": tk, "h": h, "never": k, "fill": cm.cone_fill(pts, (0.0, 0.0)),
                    "outside8": cm.count_status_v4(pts, (0.0, 0.0), 8.0, "outside")})
    assert total_never == 31
    assert abs(max(r["h"] for r in out if r["h"] is not None) - 133.599) < 1e-3
    return out


def make_wave_level():
    """SPEC Version 7 (revised): snapshots of expression waves from py/slice_wave.py. For a few modes m and grid
    indices j, the radial solution U_|m|(rho_j, s) (before the angular coefficient), the coefficients b_m, the capture,
    the readout, and psi at a few (j, theta)."""
    cases = [  # D, delta0, theta_f (radians), s, M (None = modes_needed)
        (2.4, 0.6, 0.0, 0.5, None), (7.2, 0.6, 0.0, 0.3, None), (3.2, math.log(2), math.pi / 4, 0.5, None),
        (0.0, 0.6, 0.0, 1.0, None), (1e-12, 0.0, 0.0, 1.0, 0), (2.4, 0.6, 2.0, 0.2, 24), (5.0, 2.3, -1.0, 0.1, None),
        (2.4, 0.6, 0.0, 0.0, None), (12.0, 1.0, 0.3, 0.2, None), (1.0, 3.0, -2.5, 0.5, None)]
    out = []
    for k, (D, d0, th, s, M) in enumerate(cases):
        n = 1000 if k < 6 else 200   # the quadrant shares take one FFT per radial cell; a coarser grid keeps this quick
        W = sw.ExpressionWave(D, d0, th, M=M, n=n)
        W.run_to(s)
        R = W.readout()
        ms = sorted({0, min(1, W.M), W.M // 2, W.M})
        js = [0, 1, 50, 100, 150, n - 1] if n < 1000 else [0, 1, 50, 200, 500, 999]
        out.append({"D": D, "delta0": d0, "thetaF": th, "s": s, "Mgiven": M, "n": n, "M": W.M, "capture": W.capture,
                    "b": [W.b[m] for m in ms], "ms": ms, "js": js,
                    "U": [[[W.solvers[m].u[j].real, W.solvers[m].u[j].imag] for j in js] for m in ms],
                    "norm": R["norm"], "meanAccord": R["mean_accord"], "close": R["close"], "middling": R["middling"],
                    "far": R["far"], "quadrants": R["quadrants"], "nearWall": R["near_wall"],
                    "psi": [[j, t, W.psi(j, t).real, W.psi(j, t).imag] for j, t in ((10, th), (60, th + 0.1), (min(300, n - 1), th - 2.0))]})
    return out


def make_levels():
    """SPEC Version 9: level_value and level_offset for the three level kinds, facts inside, on and outside the cone,
    random apexes, H and level depths; and the cap's rim."""
    out = []
    for i in range(24):
        apex = disc_point(0.8)
        H = rng.uniform(0.5, 40.0)
        d0 = rng.uniform(0.05, 2.0)
        y = rng.uniform(-1, 0.99)
        kind = i % 4
        if kind == 0:     # inside
            w = cm.from_polar_v6(y, rng.uniform(-180, 180), -rng.uniform(0.0, 1.0) * cm.cone_depth(H, 1 - y), apex, H)
        elif kind == 1:   # on the cone
            w = cm.from_polar_v6(y, rng.uniform(-180, 180), 0.0, apex, H)
        elif kind == 2:   # outside
            w = cm.from_polar_v6(y, rng.uniform(-180, 180), rng.uniform(0.05, 3.0), apex, H)
        else:             # anywhere, including beyond
            w = disc_point(1.1)
        f = [w[0], y, w[1]]
        rec = {"f": f, "apex": list(apex), "H": H, "d0": d0}
        for k in cm.LEVEL_KINDS:
            rec[k] = [cm.level_value(f, k, apex, H), cm.level_offset(f, k, apex, H, d0)]
        out.append(rec)
    return out


def make_reading():
    """SPEC Version 10: the walk under each level kind, the order-only picture of points, bowls and the cone, and the
    family depths."""
    walks = []
    for kind in cm.LEVEL_KINDS:
        for D0 in (0.4, 2.4, 7.2, 30.0):
            for sw in (0.0, 0.1, 0.37, 0.5, 0.9, 1.0):
                W = cm.walk(kind, D0, sw)
                walks.append({"kind": kind, "D0": D0, "s": sw, "D": W["D"], "rho": W["rho"], "gap": W["gap"],
                              "measure": W["measure"], "walked": W["walked"], "u": W["u"], "v": W["v"]})
    comp = []
    for _ in range(20):
        D = rng.uniform(0, 30)
        rho = D * rng.random()
        d, r = cm.compactify(D, rho)
        comp.append({"D": D, "rho": rho, "d": d, "r": r})
    for D0 in (0.1, 2.4, 10.0):
        for eta in (0.0, 2.0, 8.0, 12.0):
            d, r = cm.compactify_null(D0 * math.exp(-eta), D0 * math.exp(eta))
            comp.append({"u": D0 * math.exp(-eta), "v": D0 * math.exp(eta), "d": d, "r": r})
    fam = [{"kind": k, "D0": D0, "depths": cm.level_family(k, D0)} for k in cm.LEVEL_KINDS for D0 in (1.0, 7.2)]
    return {"walk": walks, "compactify": comp, "family": fam}


def make_chart():
    """Version 6 chart: chart_radius and model_radius at random (rho, d, H), with the surface and the wall."""
    out = []
    for i in range(30):
        d, H = rng.uniform(0.0, 2.0), rng.uniform(0.1, 40.0)
        D = cm.cone_depth(H, d)
        rho = [D, 0.0, D * rng.random(), D + rng.uniform(0, 3), D + rng.uniform(3, 30)][i % 5]
        r = cm.chart_radius(rho, d, H)
        rq = rng.uniform(0, 0.999)
        out.append({"rho": rho, "d": d, "H": H, "r": r, "rq": rq, "rhoq": cm.model_radius(rq, d, H),
                    "Rc": cm.cone_drawn_radius(d)})
    for d in (-0.2, 2.3):   # clamped to the cube
        out.append({"rho": 1.0, "d": d, "H": 8.0, "r": cm.chart_radius(1.0, d, 8.0), "rq": 0.5,
                    "rhoq": cm.model_radius(0.5, d, 8.0), "Rc": cm.cone_drawn_radius(d)})
    return out


def make_ray_rule():
    """Ray rule on examples/blm-density.json, apex at the centre and at one moved apex."""
    series = json.loads((EXAMPLES / "blm-density.json").read_text())["series"]
    out = []
    for apex in ((0.0, 0.0), (-0.3, 0.2)):
        apexes = [apex] * len(series["times"])
        for fi, F in enumerate(series["facts"]):
            R = cm.ray_rule(F, series["times"], apexes)
            out.append({"fact": fi, "label": F.get("label"), "apex": list(apex), "n": R["n"],
                        "heightRange": R["height_range"], "arc": R["arc"]})
    return out


def chart_cell_masses(m, s, apex, d_split):
    """Spec section 6, as corrected in SPEC.md Deviations: the mean goes through the apex chart g; the x and z
    spreads are multiplied by |g'(m)| = (1 - |g(m)|^2) / (1 - |m|^2); the y threshold sits at y = 1 - d_split.
    Then the reference cone_model.component_octant_masses is applied about the chart origin."""
    u = cm.to_apex_chart((m[0], m[2]), apex)
    k = (1 - (u[0] ** 2 + u[1] ** 2)) / (1 - (m[0] ** 2 + m[2] ** 2))
    y0 = 1 - d_split
    return cm.component_octant_masses([u[0], m[1] - y0, u[1]], [s[0] * k, s[1], s[2] * k], (0.0, 0.0))


def make_cells():
    out = []
    for i in range(20):
        if i < 5:
            apex, d_split = (0.0, 0.0), 1.0
        else:
            apex, d_split = disc_point(0.8), rng.uniform(0.2, 1.8)
        mxz = disc_point(0.9)
        m = [mxz[0], rng.uniform(-1, 1), mxz[1]]
        s = [rng.uniform(0.03, 0.4) for _ in range(3)]
        q = chart_cell_masses(m, s, apex, d_split)
        if i < 5:
            q_ref = cm.component_octant_masses(m, s, (0.0, 0.0))
            assert max(abs(a - b) for a, b in zip(q, q_ref)) < 1e-14
        out.append({"m": m, "s": s, "apex": list(apex), "d_split": d_split, "q": q})
    return out


def make_waves():
    out = []
    for i in range(20):
        q = [rng.random() ** 2 for _ in range(8)]
        z = sum(q)
        q = [v / z for v in q]
        params = [rng.uniform(-2, 2) for _ in range(6)] if i else [1, 0, 1, 0, 1, 0]
        s = rng.uniform(0, math.pi)
        psi = wf.matvec(wf.walk_unitary(params, s), wf.amplitude_from_masses(q))
        out.append({"q": q, "params": params, "s": s, "born": wf.predict(q, params, s),
                    "re": [a.real for a in psi], "im": [a.imag for a in psi]})
    return out


def make_hamming():
    out = []
    for _ in range(10):
        cell = rng.randrange(8)
        s = rng.uniform(0, math.pi)
        q0 = [0.0] * 8
        q0[cell] = 1.0
        pred = wf.predict(q0, [1, 0, 1, 0, 1, 0], s)
        by_k = [0.0] * 4
        for j, p in enumerate(pred):
            by_k[bin(j ^ cell).count("1")] += p
        law = wf.hamming_distribution(1.0, s)
        assert max(abs(a - b) for a, b in zip(by_k, law)) < 1e-12
        out.append({"cell": cell, "s": s, "byK": law})
    return out


def main():
    data = {
        "generated": "2026-11-08 by tests/gen_vectors.py from py/cone_model.py, py/wave_facet.py and py/slice_wave.py (version 10)",
        "cellMasses": make_cells(),
        "wave": make_waves(),
        "hamming": make_hamming(),
        "polar": make_polar(),
        "arc": make_arcs(),
        "rayRule": make_ray_rule(),
        "verdictV4": make_verdict_v4(),
        "expression": make_expressions(),
        "band": make_bands(),
        "room": make_rooms(),
        "profile": make_profiles(),
        "hMin": make_hmin(),
        "blmHMin": make_blm_hmin(),
        "waveLevel": make_wave_level(),
        "chart": make_chart(),
        "levels": make_levels(),
        "reading": make_reading(),
        # the record the ray-rule and blmBound vectors read, carried here so test.html needs no second file
        "blmSeries": json.loads((EXAMPLES / "blm-density.json").read_text())["series"],
    }
    (HERE / "vectors.json").write_text(json.dumps(data, indent=1))
    counts = {k: len(v) for k, v in data.items() if isinstance(v, list)}
    print(counts, "total", sum(counts.values()))


if __name__ == "__main__":
    main()
