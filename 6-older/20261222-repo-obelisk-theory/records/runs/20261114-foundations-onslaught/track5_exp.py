"""track5_exp.py -- the P2 and P3 experiments (shared by track5_verify.py and track5_sweeps.py).
Candidate mathematics; facts about the records' trunk (an instrument fixture); adopts nothing.
The forecasters here are Tikhonov least-squares fits and Monte Carlo conditional means inside a
numerical check on simulated data from a declared model.
Final copy of OUT/work/t5/t5_exp.py, revised after independent review: imports from its own
folder; the disagreement D is one function, disagreement(), used by p3_setting and checked
against an exact-rational reimplementation; make_spec's start margin can be set from a run."""
import math, os, sys, time
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import track5_lib as L  # noqa: E402
tm = L.tm


def disagreement(preds, y, lead_idx, Wn):
    """D(t) of three (or k) forecasts.  preds (k, T): each description's forecast, made at t, of
    y[t + lead_idx].  Weights at t: w_i proportional to 1/(mean squared error of forecaster i over
    the forecasts whose outcomes are known by t, i.e. input indices j in [max(0, hi - Wn), hi],
    hi = t - lead_idx), equal weights while hi < 1.  p_hat = sum w_i p_i(t); D(t) = sum w_i
    (p_i(t) - p_hat)^2.  Returns D (T,) and the weights (k, T)."""
    k, T = preds.shape
    err = np.full((k, T), np.nan)
    err[:, :T - lead_idx] = (preds[:, :T - lead_idx] - y[None, lead_idx:]) ** 2
    cs = np.concatenate([np.zeros((k, 1)), np.cumsum(np.nan_to_num(err), axis=1)], axis=1)
    D = np.full(T, np.nan); wts = np.full((k, T), 1.0 / k)
    for t in range(T):
        hi = t - lead_idx                     # errors whose outcome is known by time t
        if hi >= 1:
            lo = max(0, hi - Wn)
            mse = (cs[:, hi + 1] - cs[:, lo]) / (hi + 1 - lo)
            w = 1.0 / (mse + 1e-12); wts[:, t] = w / w.sum()
        ph = (wts[:, t] * preds[:, t]).sum()
        D[t] = (wts[:, t] * (preds[:, t] - ph) ** 2).sum()
    return D, wts


def middle_rest(S, gamma, d=0.0):
    """the unstable (middle) resting state at exactly this gain, by continuation from the top
    then Newton at fixed gain."""
    key = (id(S), round(gamma, 12), d)
    if key in _MID:
        return _MID[key]
    g0 = max(gamma, 4.0) + 1.0
    A = g0 * S.feed.copy()
    for _ in range(4000):
        A = g0 * S.G(A, d)
    br = L.continue_branch(S, d, A, g0, -1, 0.5, g0 + 0.01, ds=0.05, max_steps=6000, amp_min=1e-4)
    cand = [b for b in br if b[2] > 1.0]
    k = min(range(len(cand)), key=lambda k: abs(cand[k][0] - gamma))
    A = cand[k][1].copy()
    for _ in range(50):
        F = gamma * S.G(A, d) - A
        J = gamma * S.jacG(A, d) - np.eye(S.n)
        dA = np.linalg.solve(J, -F); A = A + dA
        if np.max(np.abs(dA)) < 1e-14:
            break
    _MID[key] = (A, S.rest_e(A, gamma, d), S.rest_sigma(A))
    return _MID[key]


_MID = {}


def lit_rest(S, gamma, d=0.0):
    A = gamma * S.feed.copy()
    for _ in range(20000):
        An = gamma * S.G(A, d)
        if np.max(np.abs(An - A)) < 1e-14:
            A = An; break
        A = An
    return A, S.rest_e(A, gamma, d), S.rest_sigma(A)


def low_rest(S, gamma, d):
    A = np.zeros(S.n)
    for _ in range(20000):
        An = gamma * S.G(A, d)
        if np.max(np.abs(An - A)) < 1e-15:
            A = An; break
        A = An
    return A, S.rest_e(A, gamma, d), S.rest_sigma(A)


# ------------------------------------------------------------------ P2
def p2_ensemble(S, gamma, M, seed, eta=0.6):
    """initial states scattered around the middle resting state: visible AND hidden parts random."""
    Am, em, sm = middle_rest(S, gamma)
    rng = np.random.default_rng(seed)
    c = rng.uniform(0.5, 1.5, size=(M, 1))
    e0 = em[None, :] * c * np.exp(eta * rng.standard_normal((M, S.P)) - eta ** 2 / 2)
    s0 = np.clip(sm[None, :] * np.exp(0.3 * rng.standard_normal((M, S.n))) * c, 0, 0.99)
    return e0, s0, Am


def p2_tikhonov(S, gamma, noise, tau, Lead, M_tr, M_te, seed, dt=0.02):
    """Predict Y = total sending at time Lead (and the indicator Y > middle-state total) from
    Z(0) = (A/feed, sigma) and from the full state (e, sigma); same Tikhonov family for both."""
    e0, s0, Am = p2_ensemble(S, gamma, M_tr + M_te, 1000 + seed)
    out = L.em_batch(S, e0, s0, lambda t: gamma, Lead, dt, tau, 0.0, noise, 2000 + seed,
                     stride=int(round(Lead / dt)), record=False)
    Y = out["A"][-1].sum(axis=1)
    ind = (Y > Am.sum()).astype(float)
    A0 = (e0 * S.a) @ S.K
    XZ = np.hstack([A0 / S.feed, s0])
    XF = np.hstack([e0, s0])
    res = {}
    tr, te = slice(0, M_tr), slice(M_tr, M_tr + M_te)
    for name, X in (("Z", XZ), ("full", XF)):
        mY = L.tikhonov_build(X[tr], Y[tr]); pY = L.tikhonov_apply(mY, X[te])
        r2 = 1 - np.mean((pY - Y[te]) ** 2) / np.var(Y[te])
        mI = L.tikhonov_build(X[tr], ind[tr]); pI = np.clip(L.tikhonov_apply(mI, X[te]), 0, 1)
        brier = np.mean((pI - ind[te]) ** 2)
        res[name] = (r2, brier)
    res["lit_frac"] = float(ind.mean())
    return res


def p2_replica(S, gamma, noise, tau, Lead, N0, R, seed, dt=0.02):
    """Monte Carlo conditional means, no fitting.  For each of N0 full states X_i:
      f_full(X_i) = mean of Y(Lead) over R noise replicas started at X_i;
      f_Z(Z_i)    = mean over R replicas started at states with the SAME Z_i but the hidden part
                    of R other ensemble members (the hidden part is unknown given Z).
    Returns the bias-free split-half estimate of E[(f_full - f_Z)^2] (the information the hidden
    part adds about Y beyond Z), the same for the lit indicator, and their Monte Carlo errors."""
    e0, s0, Am = p2_ensemble(S, gamma, N0 + R, 3000 + seed)
    rng = np.random.default_rng(4000 + seed)
    hid = (e0 * S.a) @ S.N                     # hidden coefficients of every member
    starts_e, starts_s = [], []
    for i in range(N0):
        u_i = e0[i] * S.a
        starts_e.append(np.repeat(e0[i][None, :], R, axis=0))     # same full state
        js = rng.choice(np.delete(np.arange(N0 + R), i), size=R, replace=False)
        u_sw = u_i[None, :] + (hid[js] - hid[i][None, :]) @ S.N.T   # same Z, other hidden part
        starts_e.append(u_sw / S.a)
        starts_s.append(np.repeat(s0[i][None, :], 2 * R, axis=0))
    E = np.vstack(starts_e); Sg = np.vstack(starts_s)
    out = L.em_batch(S, E, Sg, lambda t: gamma, Lead, dt, tau, 0.0, noise, 5000 + seed,
                     stride=int(round(Lead / dt)), record=False)
    Y = out["A"][-1].sum(axis=1).reshape(N0, 2, R)
    ind = (Y > Am.sum()).astype(float)
    res = {}
    for name, V in (("Y", Y), ("lit", ind)):
        h = R // 2
        d1 = V[:, 0, :h].mean(1) - V[:, 1, :h].mean(1)
        d2 = V[:, 0, h:].mean(1) - V[:, 1, h:].mean(1)
        prod = d1 * d2
        res[name] = (float(prod.mean()), float(prod.std() / math.sqrt(N0)),
                     float(V[:, 0, :].var(axis=1).mean()), float(V.var()))
    return res


def p2_series(S, gamma, noise, tau, Lead, M_tr, M_te, seeds):
    rows = [p2_tikhonov(S, gamma, noise, tau, Lead, M_tr, M_te, s) for s in seeds]
    dR2 = np.array([r["full"][0] - r["Z"][0] for r in rows])
    dBr = np.array([r["Z"][1] - r["full"][1] for r in rows])     # >0 means full better
    R2Z = np.array([r["Z"][0] for r in rows]); BrZ = np.array([r["Z"][1] for r in rows])
    R2F = np.array([r["full"][0] for r in rows])
    lit = np.array([r["lit_frac"] for r in rows])
    return {"dR2": dR2, "dBrier": dBr, "R2Z": R2Z, "R2F": R2F, "BrierZ": BrZ, "lit": lit}


# ------------------------------------------------------------------ P3
def sweep_sim(S, e0, s0, g_start, rate, t_end, dt, tau, drive, noise, seed, sample, NV,
              stop_fn=None):
    """Batched Euler-Maruyama of the full law with gain g(t) = g_start + rate*t.  Records, every
    `sample` time units: A (n), sigma (n), |h| and the hidden part's coefficients on the columns
    of NV (P x k), plus the gain.  Noise per coordinate, as trunk_model.run."""
    rng = np.random.default_rng(seed)
    e = e0.copy(); s = s0.copy(); M, P = e.shape; n = s.shape[1]
    stride = int(round(sample / dt)); m = int(round(t_end / dt)); sq = math.sqrt(dt)
    rec = {"t": [], "g": [], "A": [], "s": [], "hn": [], "hp": []}
    for k in range(m + 1):
        t = k * dt
        if k % stride == 0:
            u = e * S.a
            A = u @ S.K
            vis = u @ S.R
            hn = np.sqrt(np.maximum((u * u).sum(1) - (vis * vis).sum(1), 0.0))
            rec["t"].append(t); rec["g"].append(g_start + rate * t); rec["A"].append(A)
            rec["s"].append(s.copy()); rec["hn"].append(hn); rec["hp"].append(u @ NV)
            if stop_fn is not None and stop_fn(t, A, s):
                break
        if k == m:
            break
        g = g_start + rate * t
        de, ds = S.full_drift(e, s, g, tau, drive)
        xi = rng.standard_normal((M, P + n))
        e = e + dt * de + noise * sq * xi[:, :P]
        s = s + dt * ds + noise * sq * xi[:, P:]
    return {k: np.array(v) for k, v in rec.items()}


def pilot_pca(S, e0, s0, g_start, rate, t_end, dt, tau, drive, noise, seed, k=5):
    """principal directions of the hidden part along one pilot sweep (coarse samples)."""
    rng = np.random.default_rng(seed)
    e = e0[:1].copy(); s = s0[:1].copy(); P = S.P; n = S.n
    m = int(round(t_end / dt)); stride = max(1, int(round(1.0 / dt))); sq = math.sqrt(dt)
    H = []
    for j in range(m):
        if j % stride == 0:
            H.append(((e * S.a) @ S.N)[0])
        de, ds = S.full_drift(e, s, g_start + rate * j * dt, tau, drive)
        xi = rng.standard_normal((1, P + n))
        e = e + dt * de + noise * sq * xi[:, :P]; s = s + dt * ds + noise * sq * xi[:, P:]
    H = np.array(H); H = H - H.mean(0)
    _, _, Vt = np.linalg.svd(H, full_matrices=False)
    return S.N @ Vt[:k].T            # (P, k): u @ NV gives the coefficients


def descriptions(rec, S):
    """the three coarse descriptions and Z, as feature arrays (T, M, *)."""
    A = rec["A"]; s = rec["s"]
    dens = A / S.area                                  # (A) arrivals per unit of surface
    hid = np.concatenate([rec["hn"][..., None], rec["hp"]], axis=-1)   # (B) hidden loops
    flux = (1.0 - np.clip(s, 0, 1)) * A                # (C) takes in minus sends back
    Z = np.concatenate([A / S.feed, s], axis=-1)
    return {"A": dens, "B": hid, "C": flux, "Z": Z, "ZB": np.concatenate([Z, hid], axis=-1)}


def lead_pairs(rec, lead_idx):
    """(input index, target index) pairs within a run."""
    T = rec["A"].shape[0]
    return np.arange(T - lead_idx), np.arange(lead_idx, T)


def sliding_stats(y, w):
    """causal sliding window of w samples ending at each index: variance and lag-one
    autocorrelation of the residual after a linear fit in the window (nan before w samples)."""
    T = len(y); var = np.full(T, np.nan); ac = np.full(T, np.nan)
    x = np.arange(w) - (w - 1) / 2.0; xx = (x * x).sum()
    for t in range(w - 1, T):
        seg = y[t - w + 1:t + 1]
        r = seg - seg.mean() - x * ((x * (seg - seg.mean())).sum() / xx)
        v = (r * r).mean(); var[t] = v
        ac[t] = (r[1:] * r[:-1]).mean() / v if v > 0 else np.nan
    return var, ac


def kendall(x):
    x = x[np.isfinite(x)]; m = len(x)
    if m < 20:
        return np.nan
    if m > 400:
        x = x[np.linspace(0, m - 1, 400).astype(int)]; m = 400
    i, j = np.triu_indices(m, 1)
    return float(np.sign(x[j] - x[i]).sum() / (m * (m - 1) / 2))


def p3_setting(S, spec, rate, noise, n_tr, n_te, seed, Lead=2.0, dt=0.02, tau=None,
               win_gain=0.05, wwin_leads=10, keep_series=False, gain_inputs=False):
    """One setting of the D(t) experiment.  spec: dict with keys
        start_e, start_s (P,), (n,)  start state; g_start; direction (+1/-1); g_fold;
        g_end; drive; Yc (threshold of total sending marking the jump); upward (bool).
    gain_inputs=True also fits Z+gain and Z+hidden+gain forecasters (the reviewer's test of the
    misfit reading: is the hidden part's 'gain' information about the unseen gain path?); it
    changes nothing else in the output.
    Returns per-test-run timing rows and pooled diagnostics."""
    P, n = S.P, S.n
    tau = np.ones(P) if tau is None else tau
    sgn = spec["direction"]; r = sgn * rate
    t_end = abs(spec["g_end"] - spec["g_start"]) / rate
    sample = 0.1 if rate >= 5e-3 else (0.25 if rate >= 1e-3 else 0.5)
    sample = min(sample, Lead / 4)
    lead_idx = int(round(Lead / sample))
    M = n_tr + n_te
    e0 = np.repeat(spec["start_e"][None, :], M, 0); s0 = np.repeat(spec["start_s"][None, :], M, 0)
    NV = pilot_pca(S, e0, s0, spec["g_start"], r, t_end, dt, tau, spec["drive"], noise, seed + 77)
    t0 = time.time()
    rec = sweep_sim(S, e0, s0, spec["g_start"], r, t_end, dt, tau, spec["drive"], noise, seed,
                    sample, NV)
    simtime = time.time() - t0
    Y = rec["A"].sum(axis=2)                       # (T, M)
    Dsc = descriptions(rec, S)
    keys = ("A", "B", "C", "Z", "ZB")
    if gain_inputs:
        gcol = np.repeat(rec["g"][:, None, None], M, 1)
        Dsc["Zg"] = np.concatenate([Dsc["Z"], gcol], -1)
        Dsc["ZBg"] = np.concatenate([Dsc["ZB"], gcol], -1)
        keys = keys + ("Zg", "ZBg")
    ii, jj = lead_pairs(rec, lead_idx)
    tr = slice(0, n_tr)
    models = {}
    for key in keys:
        X = Dsc[key][ii][:, tr].reshape(-1, Dsc[key].shape[-1])
        y = Y[jj][:, tr].reshape(-1)
        models[key] = L.tikhonov_build(X, y)
    # pooled out-of-sample skill on test runs
    te = slice(n_tr, M)
    skill = {}
    yte = Y[jj][:, te].reshape(-1); vy = np.var(yte)
    for key in models:
        X = Dsc[key][ii][:, te].reshape(-1, Dsc[key].shape[-1])
        p = L.tikhonov_apply(models[key], X)
        skill[key] = 1 - np.mean((p - yte) ** 2) / vy
    # per-test-run D(t) and classical indicators
    T = Y.shape[0]; tt = rec["t"]; gg = rec["g"]
    w_e = max(10, int(round(win_gain / rate / sample)))
    rows = []; series = []
    for m in range(n_tr, M):
        y = Y[:, m]
        # transition time: first crossing of Yc in the jump direction
        if spec["upward"]:
            idx = np.where(y > spec["Yc"])[0]
        else:
            idx = np.where(y < spec["Yc"])[0]
        if len(idx) == 0:
            rows.append(None); continue
        kc = int(idx[0])
        preds = np.stack([L.tikhonov_apply(models[k], Dsc[k][:, m]) for k in ("A", "B", "C")])  # (3,T)
        Wn = int(round(wwin_leads * Lead / sample))
        D, wts = disagreement(preds, y, lead_idx, Wn)
        var, ac = sliding_stats(y, w_e)
        cD = np.concatenate([[0.0], np.cumsum(D)])
        Ds = np.full(T, np.nan)
        Ds[w_e - 1:] = (cD[w_e:] - cD[:T - w_e + 1]) / w_e      # D over the same sliding window
        kb = int(np.argmin(np.abs(gg - spec["g_fold"]))) if (gg.min() <= spec["g_fold"] <= gg.max()) else None
        lo_w = 2 * w_e; hi_w = min(T - 1, kc + 5 * lead_idx)
        row = {"tc": tt[kc], "gc": gg[kc], "tb": (tt[kb] if kb is not None else np.nan)}
        for name, X in (("D", Ds), ("var", var), ("ac1", ac)):
            seg = X[lo_w:hi_w + 1]
            if len(seg) == 0 or np.all(~np.isfinite(seg)):
                row[name] = (np.nan,) * 5; continue
            kp = lo_w + int(np.nanargmax(seg))
            pre = X[lo_w:max(lo_w + 4, kc - lead_idx)]
            base = np.nanmedian(X[lo_w:lo_w + w_e])
            prof = {}
            for oL in PROFILE_OFFSETS:
                k = kc + int(round(oL * lead_idx))
                if lo_w <= k < T:
                    prof[oL] = float(X[k] / base) if base > 0 else np.nan
            # element 5: the largest value sits on the last index searched (the window ends 5 leads
            # after the jump), so "after the jump" there is censored (review F2)
            capped = bool(kp == hi_w and hi_w == kc + 5 * lead_idx)
            row[name] = (tt[kp] - tt[kc], gg[kp] - spec["g_fold"], kendall(pre), tt[kp] - row["tb"], prof,
                         capped)
        # conditional test of the hidden part near the transition: squared errors of the Z and
        # Z+hidden forecasters on inputs within [kc - 10 leads, kc + 2 leads]
        a0 = max(0, kc - 10 * lead_idx); a1 = min(T - lead_idx, kc + 2 * lead_idx)
        if a1 > a0:
            pz = L.tikhonov_apply(models["Z"], Dsc["Z"][a0:a1, m])
            pzb = L.tikhonov_apply(models["ZB"], Dsc["ZB"][a0:a1, m])
            pb = L.tikhonov_apply(models["B"], Dsc["B"][a0:a1, m])
            yt = y[a0 + lead_idx:a1 + lead_idx]
            row["se_Z"] = float(np.mean((pz - yt) ** 2)); row["se_ZB"] = float(np.mean((pzb - yt) ** 2))
            row["se_B"] = float(np.mean((pb - yt) ** 2)); row["var_near"] = float(np.var(yt))
            if gain_inputs:
                row["se_Zg"] = float(np.mean((L.tikhonov_apply(models["Zg"], Dsc["Zg"][a0:a1, m]) - yt) ** 2))
                row["se_ZBg"] = float(np.mean((L.tikhonov_apply(models["ZBg"], Dsc["ZBg"][a0:a1, m]) - yt) ** 2))
        rows.append(row)
        if keep_series:
            series.append({"t": tt, "g": gg, "Y": y, "D": D, "Ds": Ds, "var": var, "ac1": ac,
                           "kc": kc, "preds": preds, "w": wts})
    return {"rows": rows, "skill": skill, "simtime": simtime, "T": T, "sample": sample,
            "w_e": w_e, "series": series, "lead_idx": lead_idx}


PROFILE_OFFSETS = (-20, -15, -10, -8, -6, -4, -3, -2, -1, -0.5, 0, 0.5, 1, 2, 3, 5)


def summarize_rows(rows, Lead):
    ok = [r for r in rows if r is not None]
    out = {"n_ok": len(ok), "n": len(rows)}
    if not ok:
        return out
    out["delay_tb_tc"] = float(np.nanmedian([r["tc"] - r["tb"] for r in ok]))
    out["gc"] = float(np.nanmedian([r["gc"] for r in ok]))
    sz = np.array([r.get("se_Z", np.nan) for r in ok]); szb = np.array([r.get("se_ZB", np.nan) for r in ok])
    sb = np.array([r.get("se_B", np.nan) for r in ok]); vn = np.array([r.get("var_near", np.nan) for r in ok])
    out["near_ratio_ZB_Z"] = float(np.nansum(szb) / np.nansum(sz))
    out["near_skill_Z"] = float(1 - np.nansum(sz) / np.nansum(vn))
    out["near_skill_B"] = float(1 - np.nansum(sb) / np.nansum(vn))
    # paired per-run log ratio, for an error bar
    lr = np.log(szb / sz); lr = lr[np.isfinite(lr)]
    out["near_logratio_mean"] = float(lr.mean()) if len(lr) else np.nan
    out["near_logratio_se"] = float(lr.std(ddof=1) / np.sqrt(len(lr))) if len(lr) > 1 else np.nan
    if all("se_Zg" in r for r in ok):
        szg = np.array([r["se_Zg"] for r in ok]); szbg = np.array([r["se_ZBg"] for r in ok])
        for lab, a, b in (("Zg_Z", szg, sz), ("ZBg_Zg", szbg, szg)):
            q = np.log(a / b); q = q[np.isfinite(q)]
            out["near_logratio_" + lab] = (float(q.mean()), float(q.std(ddof=1) / np.sqrt(len(q))))
    for name in ("D", "var", "ac1"):
        lag = np.array([r[name][0] for r in ok]); dg = np.array([r[name][1] for r in ok])
        kt = np.array([r[name][2] for r in ok]); lb = np.array([r[name][3] for r in ok])
        prof = {}
        for oL in PROFILE_OFFSETS:
            v = [r[name][4].get(oL, np.nan) for r in ok if isinstance(r[name][4], dict)]
            v = np.array(v, float)
            prof[oL] = float(np.nanmedian(v)) if np.any(np.isfinite(v)) else np.nan
        po = [o for o in PROFILE_OFFSETS if np.isfinite(prof[o])]
        pk = max(po, key=lambda o: prof[o]) if po else np.nan
        out[name] = {"lag_med": float(np.nanmedian(lag)), "lag_q1": float(np.nanpercentile(lag, 25)),
                     "lag_q3": float(np.nanpercentile(lag, 75)),
                     "lag_over_lead": float(np.nanmedian(lag) / Lead),
                     "lag_tb_med": float(np.nanmedian(lb)),
                     "frac_before": float(np.mean(lag < -0.5 * Lead)),
                     "frac_at": float(np.mean(np.abs(lag) <= 0.5 * Lead)),
                     "frac_after": float(np.mean(lag > 0.5 * Lead)),
                     "dgain_med": float(np.nanmedian(dg)), "kendall_med": float(np.nanmedian(kt)),
                     "profile": prof, "profile_peak_leads": pk,
                     "frac_capped": float(np.mean([bool(len(r[name]) > 5 and r[name][5]) for r in ok]))}
    return out


# ------------------------------------------------------------------ P0 helpers
def branch_map(S, d, g_hi=5.5, g_lo=0.3, g_max=9.0, ds=0.05, max_steps=30000):
    """continuation from the greatest resting state at g_hi, decreasing gain, around every fold.
    Returns the branch and its stability segments [(stable, g_from, g_to, k_from, k_to)]."""
    A = g_hi * S.feed.copy()
    for _ in range(4000):
        A = g_hi * S.G(A, d)
    br = L.continue_branch(S, d, A, g_hi, -1, g_lo, g_max, ds=ds, max_steps=max_steps,
                           amp_min=(2e-3 if d == 0 else 0.0))
    pr = np.array([b[2] for b in br]); gs = np.array([b[0] for b in br])
    st = pr < 1.0
    segs = []; k0 = 0
    for k in range(1, len(br)):
        if st[k] != st[k0]:
            segs.append((bool(st[k0]), gs[k0], gs[k - 1], k0, k - 1)); k0 = k
    segs.append((bool(st[k0]), gs[k0], gs[-1], k0, len(br) - 1))
    return br, segs


def fold_list(S, d, br, segs):
    """refined folds at every change of stability."""
    out = []
    for a, b in zip(segs[:-1], segs[1:]):
        k = a[4]
        g, A, res = L.refine_fold(S, d, br[k][1], br[k][0])
        out.append({"g": g, "A": A, "res": res, "Y": float(A.sum()), "from_stable": a[0]})
    return out


def make_spec(S, kind_of_transition, folds_, d, margin=0.25, rate=5e-3):
    """transition specs from the fold list.  'down': the first fold met coming down from the
    greatest state (lit-to-dark for Shadow; spread-to-gathered for two points).  'up' (drive>0):
    the fold where the low branch ends.  The sweep runs past the fold by 0.3 + 10 rate^(2/3)
    (slow passage through a fold is delayed by order rate^(2/3))."""
    below = 0.3 + 10.0 * rate ** (2.0 / 3.0)
    if kind_of_transition == "down":
        f = folds_[0]
        g0 = f["g"] + margin
        A, e, s = lit_rest(S, g0, d)
        Aj = f["A"] * 0.98
        for _ in range(20000):
            Aj = f["g"] * S.G(Aj, d)
        Yc = 0.5 * (f["Y"] + Aj.sum())
        return {"start_e": e, "start_s": s, "g_start": g0, "g_end": max(0.5, f["g"] - below),
                "direction": -1, "g_fold": f["g"], "drive": d, "Yc": Yc, "upward": False,
                "Y_after": float(Aj.sum()), "Y_fold": f["Y"]}
    if kind_of_transition == "up":
        f = max(folds_, key=lambda z: z["g"])
        g0 = f["g"] - 0.4
        A, e, s = low_rest(S, g0, d)
        Aj = f["A"] * 1.02
        for _ in range(20000):
            Aj = f["g"] * S.G(Aj, d)
        Yc = 0.5 * (f["Y"] + Aj.sum())
        return {"start_e": e, "start_s": s, "g_start": g0, "g_end": f["g"] + below, "direction": +1,
                "g_fold": f["g"], "drive": d, "Yc": Yc, "upward": True, "Y_after": float(Aj.sum()),
                "Y_fold": f["Y"]}
    raise ValueError(kind_of_transition)


# ------------------------------------------------------------------ per-transition statistics
# (added after review F2-F4: every count is printed with its own denominator, per kind of
#  transition, and the censoring of "after the jump" by the end of the search window is counted)
def group_stats(R):
    """R: list of dicts with keys sm (summarize_rows output), Lead, fold.  Returns a dict of
    counts with their denominators, for D, the variance and the lag-one autocorrelation."""
    out = {"n": len(R)}
    for nm in ("D", "var", "ac1"):
        z = {}
        lag = np.array([r["sm"][nm]["lag_med"] for r in R], float)
        Ld = np.array([r["Lead"] for r in R], float)
        fin = np.isfinite(lag)
        z["lag"] = lag
        z["n_fin"] = int(fin.sum())
        z["before_strict"] = int(np.sum(lag[fin] < 0))
        z["before"] = int(np.sum(lag[fin] < -0.5 * Ld[fin]))
        z["at"] = int(np.sum(np.abs(lag[fin]) <= 0.5 * Ld[fin]))
        z["after"] = int(np.sum(lag[fin] > 0.5 * Ld[fin]))
        z["capped"] = int(np.sum(np.abs(lag[fin] - 5 * Ld[fin]) < 1e-9))
        fb = np.array([r["sm"][nm]["frac_before"] for r in R]); fa = np.array([r["sm"][nm]["frac_at"] for r in R])
        ff = np.array([r["sm"][nm]["frac_after"] for r in R])
        z["run_before"], z["run_at"], z["run_after"] = float(fb.mean()), float(fa.mean()), float(ff.mean())
        dg = np.array([r["sm"][nm]["dgain_med"] for r in R], float); dg = dg[np.isfinite(dg)]
        z["dgain"] = dg
        z["dgain_med"] = float(np.median(dg)) if len(dg) else np.nan
        z["absdgain_med"] = float(np.median(np.abs(dg))) if len(dg) else np.nan
        for o in (-4, -2):
            v = np.array([r["sm"][nm]["profile"].get(o, np.nan) for r in R], float)
            f = np.isfinite(v)
            z["rise%d" % o] = (int(np.sum(v[f] > 2.0)), int(f.sum()))
        kt = np.array([r["sm"][nm]["kendall_med"] for r in R], float); f = np.isfinite(kt)
        z["kendall"] = (int(np.sum(kt[f] > 0.3)), int(f.sum()))
        out[nm] = z
    gj = np.array([r["sm"]["gc"] - r["fold"] for r in R], float)
    out["jump_minus_fold"] = gj
    return out


def print_group_stats(label, G):
    print("  [%s] %d settings with a jump" % (label, G["n"]), flush=True)
    gj = G["jump_minus_fold"]
    if len(gj):
        print("    jump minus fold in gain: median %+.3f, range [%+.3f, %+.3f]" % (np.median(gj), gj.min(), gj.max()), flush=True)
    for nm in ("D", "var", "ac1"):
        z = G[nm]
        if z["n_fin"] == 0:
            print("    %-3s no finite values" % nm); continue
        print("    %-3s median largest value vs jump: before (< -L/2) %d, at %d, after (> +L/2) %d of %d (strictly before %d; on the window's end +5 leads %d); per test run before/at/after %.2f/%.2f/%.2f; gain from fold median %+.3f (|.| median %.3f), range [%+.3f, %+.3f]; above 2x baseline at -4 leads %d/%d, at -2 leads %d/%d; Kendall > 0.3 %d/%d" % (
            nm, z["before"], z["at"], z["after"], z["n_fin"], z["before_strict"], z["capped"],
            z["run_before"], z["run_at"], z["run_after"], z["dgain_med"], z["absdgain_med"],
            z["dgain"].min(), z["dgain"].max(), z["rise-4"][0], z["rise-4"][1], z["rise-2"][0], z["rise-2"][1],
            z["kendall"][0], z["kendall"][1]), flush=True)
