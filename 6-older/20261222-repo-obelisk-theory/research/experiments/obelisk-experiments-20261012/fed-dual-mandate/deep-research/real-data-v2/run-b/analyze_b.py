"""Run B analysis: cutpoints, direction and gates G0-G3 (PLACEMENT-DESIGN §5.3-§5.5, §7). No request.
Runs in real-data-v1/.venv after `close`. Reads run-b/execution, KEY-B1/KEY-B2, the D106 selection, labels and
the freeze (TOPUP-LIST.json). Writes run-b/ANALYSIS-B.json.

Executor defaults (declared 2026-10-16, before any B1 answer was read):
 A1 G0 ideal order: every ideal of a lower layer below every ideal of a higher layer on fitted height
    (O<R<S<P); a violation is any reversed cross-layer pair. Per-family fits use calibration, bridge, locating and
    top-up rows of that family (§5.5); "finite maximum" from the same gate as the pooled fit.
 A2 Cutpoints: ordered logit of the role labels (O<R<S<P; insufficient excluded) on fitted height with family
    intercepts summing to zero; reported with the D40 closure and the h of every item; out-of-domain items listed.
 A3 G1: Spearman per family pair per axis over the 180 items from the separate-family fits (calibration items from
    the family's calibration fit; held-out located with that family's parameters); undefined fails.
 A4 G2 per axis on test pairs: locked probabilities from the pooled B1 fit (calibration fixed, held-out located);
    recalibration logit z_k = a_k + slope * log(p_k / p_tie), k in {first, second}, tie the reference, fitted by
    ML; class bias = mean(observed - predicted) with a cluster-robust SE by D103 group of the held-out item, TOST
    at 90% within +-0.05; Brier skill = 1 - Brier/Brier_baseline, baseline = the family's class frequencies on
    calibration answers; coverage = scoreable share per family. Classes with fewer than 30 observations are
    reported, not gated (S5 provisional).
 A5 G3: direction unresolved = 95% joint region contains the origin, by the fit_b.topup_list bootstrap with the
    top-up rows added to the calibration fit (seed 20261018); missing fit counts as unresolved; layer M is
    reported but not gated per layer; the before-top-up count is the freeze's TOPUP-LIST.json.
 Note: fit_b.py, build_packets.py and the other sealed files are not edited after the seal; this file is not sealed
 (post-run analysis) and is declared before any answer is read.
"""
import csv, json, sys
from collections import defaultdict
from pathlib import Path
import numpy as np
from scipy.optimize import minimize
from scipy.special import softmax, expit
from scipy.stats import spearmanr, pearsonr, norm

HERE = Path(__file__).resolve().parent; V2 = HERE.parent
sys.path.insert(0, str(HERE))
import fit_b  # noqa: E402

AXES = ["height", "global_local", "output_input"]
ORDER = {"O": 0, "R": 1, "S": 2, "P": 3}


def keys(paths=None):
    k = {}
    for p in paths or [HERE / "b1/private/KEY-B1.json", HERE / "b2/private/KEY-B2.json"]:
        p = Path(p)
        if p.exists(): k.update(json.loads(p.read_text()))
    return k


def g3(exe, key, cal, held, items, layer_of, boot=200, seed=20261018):
    """A5: unresolved after the top-up, as fit_b.topup_list but with top-up rows in the calibration fit."""
    rng = np.random.default_rng(seed); est, draws = {}, {}
    for axis in ("global_local", "output_input"):
        rc = fit_b.rows_from(exe, key, axis, {"calibration", "bridge", "topup"}); rl = fit_b.rows_from(exe, key, axis, {"locating"})
        est[axis] = fit_b.located(exe, key, axis, cal, held, rc, rl)
        cl = sorted({r[4] for r in rc + rl}); byc = defaultdict(list)
        for r in rc: byc[r[4]].append(("c", r))
        for r in rl: byc[r[4]].append(("l", r))
        D = []
        for _ in range(boot):
            pick = rng.choice(len(cl), len(cl), replace=True); bc, bl = [], []
            for k, c in enumerate(pick):
                for t, r in byc[cl[c]]: (bc if t == "c" else bl).append(r[:4] + (k,))
            try: D.append([fit_b.located(exe, key, axis, cal, held, bc, bl).get(i, np.nan) for i in items])
            except Exception: pass
        draws[axis] = np.array(D)
    q = 5.991464547107979; unres = []
    for k, i in enumerate(items):
        g, o = est["global_local"].get(i, np.nan), est["output_input"].get(i, np.nan)
        vg, vo = np.nanvar(draws["global_local"][:, k], ddof=1), np.nanvar(draws["output_input"][:, k], ddof=1)
        st = g * g / vg + o * o / vo if vg > 0 and vo > 0 else np.nan
        if np.isnan(st) or st <= q: unres.append(i)
    per = defaultdict(lambda: [0, 0])
    for i in items: per[layer_of[i]][1] += 1; per[layer_of[i]][0] += i in unres
    share = {l: a / b for l, (a, b) in per.items()}
    return {"unresolved": len(unres), "of": len(items), "share": len(unres) / len(items), "by_layer": share,
            "pass": len(unres) / len(items) <= 0.10 and all(v <= 0.20 for l, v in share.items() if l != "M"),
            "angle_deg": {i: float(np.degrees(np.arctan2(est["output_input"][i], est["global_local"][i])) % 360) for i in items if i not in unres}}


def family_rows(exe, key, axis, fam, kinds):
    return [r for r in fit_b.rows_from(exe, key, axis, kinds) if r[2] == fam]


def fit_scores(rows_cal, rows_loc, axis, held):
    if axis == "height":
        free = sorted({x for r in rows_cal for x in r[:2]} - {"O-G"}); m = fit_b.Davidson(rows_cal, {"O-G": 0.0}, free, beta_free=False)
    else:
        fx = fit_b.pole_fixed(axis); free = sorted({x for r in rows_cal for x in r[:2]} - set(fx)); m = fit_b.Davidson(rows_cal, fx, free)
    st = fit_b.gate(m)
    if st != "finite_maximum": return st, None, None
    s = m.scores(); beta, bias = m.beta(), float(m.x[m.n + 1]); tau = {f: float(m.x[m.n + 2 + k]) for k, f in enumerate(m.families)}
    if axis == "height":
        mu = np.mean([s[i] for i in fit_b.IDEALS]); s = {k: v - mu for k, v in s.items()}
    for h in held:
        rr = [r for r in rows_loc if h in r[:2]]
        if not rr: s[h] = float("nan"); continue
        A = np.array([[1.0 if r[0] == h else -1.0, (s[r[1]] if r[0] == h else s[r[0]]), r[3], tau.get(r[2], 0.0)] for r in rr])
        f = lambda z: -np.log(np.maximum(softmax(np.c_[(beta * A[:, 0] * (z[0] - A[:, 1]) + bias) / 2, -(beta * A[:, 0] * (z[0] - A[:, 1]) + bias) / 2, A[:, 3]], axis=1)[np.arange(len(A)), A[:, 2].astype(int)], 1e-300)).sum()
        s[h] = float(minimize(f, [0.0], method="L-BFGS-B").x[0])
    return st, s, {"beta": beta, "bias": bias, "tau": tau}


def g2_axis(exe, key, axis, s, par, groups):
    test = fit_b.rows_from(exe, key, axis, {"test"})
    calrows = fit_b.rows_from(exe, key, axis, {"calibration", "bridge"})
    if not test: return {"status": "no test answers"}
    P, Y, F, G = [], [], [], []
    for a, b, f, y, _ in test:
        if np.isnan(s.get(a, np.nan)) or np.isnan(s.get(b, np.nan)): continue
        eta = par["beta"] * (s[a] - s[b]) + par["bias"]
        P.append(softmax([eta / 2, -eta / 2, par["tau"].get(f, 0.0)])); Y.append(y); F.append(f); G.append(groups.get(a if a in groups else b, a))
    P, Y = np.array(P), np.array(Y); lr = np.log(np.maximum(P[:, :2], 1e-12) / np.maximum(P[:, 2:3], 1e-12))
    def nll(t):
        z = np.c_[t[0] + t[2] * lr[:, 0], t[1] + t[2] * lr[:, 1], np.zeros(len(Y))]
        q = softmax(z, axis=1); return -np.log(np.maximum(q[np.arange(len(Y)), Y], 1e-300)).sum()
    slope = float(minimize(nll, [0, 0, 1.0], method="L-BFGS-B").x[2])
    out = {"n": int(len(Y)), "slope": slope, "slope_pass": 0.8 <= slope <= 1.2, "classes": {}}
    O = np.eye(3)[Y]; ok_all = True
    for k, name in enumerate(["first", "second", "tie"]):
        d = O[:, k] - P[:, k]; n = int(O[:, k].sum())
        cl = defaultdict(float)
        for g, v in zip(G, d): cl[g] += v
        se = float(np.sqrt(sum(v * v for v in cl.values())) / len(d))
        lo, hi = float(d.mean() - norm.ppf(0.95) * se), float(d.mean() + norm.ppf(0.95) * se)
        gated = n >= 30; ok = (-0.05 <= lo and hi <= 0.05)
        out["classes"][name] = {"bias": float(d.mean()), "ci90": [lo, hi], "n": n, "gated": gated, "pass": ok}
        if gated and not ok: ok_all = False
    base = {}
    for f in set(F):
        ys = [r[3] for r in calrows if r[2] == f]; base[f] = np.bincount(ys, minlength=3) / max(len(ys), 1)
    B = np.array([base[f] for f in F]); brier = ((P - O) ** 2).sum(1).mean(); bb = ((B - O) ** 2).sum(1).mean()
    out.update(bias_pass=ok_all, brier=float(brier), brier_baseline=float(bb), brier_skill=float(1 - brier / bb), skill_pass=bool(1 - brier / bb >= 0.20))
    out["pass"] = bool(out["slope_pass"] and out["bias_pass"] and out["skill_pass"])
    return out


def coverage(exe, key):
    tot, ok = defaultdict(int), defaultdict(int)
    for vf in Path(exe).glob("*/*/VALID.json"):
        fam = vf.parent.name; res = json.loads(vf.read_text())["result"]
        for pid, a in res.get("pairs", {}).items():
            k = key.get(f"{vf.parent.parent.name}-{pid}")
            if not k: continue
            tot[(k["axis"], fam)] += 1; ok[(k["axis"], fam)] += a["answer"] != "insufficient"
    return {f"{a}/{f}": ok[(a, f)] / tot[(a, f)] for (a, f) in tot}


def main(exe=HERE / "execution", out=HERE / "ANALYSIS-B.json", selp=V2 / "run-a1" / "labels" / "SELECTION-D106.json",
         labp=V2 / "run-a1" / "labels" / "LABELS.csv", keyps=None, boot=200):
    key = keys(keyps); sel = json.loads(Path(selp).read_text())["selected"]
    lab = {r["content_id"]: r for r in csv.DictReader(open(labp))}
    items = [x["content_id"] for x in sel]; held = [x["content_id"] for x in sel if x["role"] == "heldout"]
    groups = {x["content_id"]: x["group_id"] for x in sel}
    R = {"G0": {}, "G1": {}, "G2": {}, "coverage": coverage(exe, key)}
    pooled = {}
    for axis in AXES:
        rc = fit_b.rows_from(exe, key, axis, {"calibration", "bridge"}); rl = fit_b.rows_from(exe, key, axis, {"locating"})
        st, s, par = fit_scores(rc, rl, axis, held); pooled[axis] = (st, s, par)
        fam = {}
        for f in fit_b.FAMS:
            fc = [r for r in fit_b.rows_from(exe, key, axis, {"calibration", "bridge", "topup"}) if r[2] == f]
            fl = [r for r in rl if r[2] == f]; fam[f] = fit_scores(fc, fl, axis, held)
        R["G0"][axis] = {"pooled": st, "families": {f: v[0] for f, v in fam.items()}}
        if axis == "height" and s:
            viol = sum(1 for a in fit_b.IDEALS for b in fit_b.IDEALS if ORDER[a[0]] < ORDER[b[0]] and s[a] >= s[b])
            R["G0"]["ideal_order_violations"] = viol
        pairs = {}
        for i, f in enumerate(fit_b.FAMS):
            for g in fit_b.FAMS[i + 1:]:
                if fam[f][1] is None or fam[g][1] is None: pairs[f"{f}-{g}"] = None; continue
                a = [fam[f][1].get(x, np.nan) for x in items]; b = [fam[g][1].get(x, np.nan) for x in items]
                m = ~(np.isnan(a) | np.isnan(b)); rho = spearmanr(np.array(a)[m], np.array(b)[m])[0] if m.sum() > 2 else None
                pairs[f"{f}-{g}"] = {"spearman": None if rho is None or np.isnan(rho) else float(rho),
                                     "pearson": float(pearsonr(np.array(a)[m], np.array(b)[m])[0]) if m.sum() > 2 else None, "n": int(m.sum())}
        R["G1"][axis] = {"pairs": pairs, "pass": all(v and v["spearman"] is not None and v["spearman"] >= 0.80 for v in pairs.values())}
        R["G2"][axis] = g2_axis(exe, key, axis, s, par, groups) if s else {"status": st}
    # cutpoints (A2) from role labels on pooled height
    st, s, _ = pooled["height"]
    if s:
        roles = []
        for vf in Path(exe).glob("ROLE-*/*/VALID.json"):
            for it, v in json.loads(vf.read_text())["result"]["labels"].items():
                k = key.get(f"{vf.parent.parent.name}-{it}")
                if k and v["role"] in ORDER and k["content"] in s: roles.append((s[k["content"]], ORDER[v["role"]], vf.parent.name))
        x = np.array([r[0] for r in roles]); y = np.array([r[1] for r in roles]); fi = np.array([fit_b.FAMS.index(r[2]) for r in roles])
        def nll(t):
            c = np.cumsum(np.r_[t[0], np.exp(t[1:3])]); a = np.r_[t[3:5], -t[3] - t[4]]
            eta = x + a[fi]
            p = np.diff(np.c_[np.zeros(len(x)), 1 - expit(eta[:, None] - c[None, :]), np.ones(len(x))], axis=1)
            return -np.log(np.maximum(p[np.arange(len(x)), y], 1e-300)).sum()
        t = minimize(nll, [np.percentile(x, 25), 0, 0, 0, 0], method="L-BFGS-B").x
        c = np.cumsum(np.r_[t[0], np.exp(t[1:3])]); wR, wS = c[1] - c[0], c[2] - c[1]; lo, hi = c[0] - wR, c[2] + wS
        h = {i: (s[i] - lo) / (hi - lo) for i in items if not np.isnan(s.get(i, np.nan))}
        R["cutpoints"] = {"c": c.tolist(), "theta_lo": float(lo), "theta_hi": float(hi), "n_labels": len(roles),
                          "out_of_domain": [i for i, v in h.items() if v < 0 or v > 1], "h": h}
    R["G0"]["pass"] = all(v["pooled"] == "finite_maximum" and all(x == "finite_maximum" for x in v["families"].values())
                          for a, v in R["G0"].items() if a in AXES) and R["G0"].get("ideal_order_violations", 1) == 0
    R["G2"]["coverage_pass"] = all(v >= 0.90 for v in R["coverage"].values())
    cal = [x["content_id"] for x in sel if x["role"] == "calibration"]
    R["G3"] = g3(exe, key, cal, held, items, {i: lab[i]["layer"] for i in items}, boot=boot)
    Path(out).write_text(json.dumps(R, indent=1, default=float))
    print(json.dumps({"G0": R["G0"]["pass"], "G3": R["G3"]["pass"], "G1": {a: R["G1"][a]["pass"] for a in AXES},
                      "G2": {a: R["G2"][a].get("pass") for a in AXES}, "coverage": R["G2"]["coverage_pass"]}, default=str))


if __name__ == "__main__":
    main()
