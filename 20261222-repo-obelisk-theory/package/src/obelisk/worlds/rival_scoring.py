# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: scoring the motion of travelling cells (W-090) against the gap of the archived drawings (W-085, W-086).
Rulings: W-090 (2026-11-10, "a fixed place"); W-085 (2026-11-10, "the tent is dead"); W-086 (2026-11-10,
"archive it. no longer part of the theory"). Agent-written 2026-11-14 (tracker #231); it adopts and retires
nothing. The current model is stated in theory/CURRENT-POSITION.md (theory/current.md opens with it in plain
words); this module's group and evidence are in package/ERAS.json.

Readings, observables, the excess-disagreement estimator, verdicts and checks for the
rival-dynamics loop (tracker #99; protocol tracker #98).

Built against archive/records/runs/20261029-rival-dynamics/PROTOCOL.md v3 (in force for the build at
commit 74dc8d6); section marks (§) are that protocol's. Pure Python, standard library only.
It computes what the protocol declares: every threshold, tolerance, key and headline string of
§5-§9 is a named constant here. Nothing here selects a drawing or adopts a claim; every
dynamic it scores is made up, ours (obelisk.worlds.rivals.STATUS).

Choices the protocol leaves to the builder are marked "BUILD READING" where they are made,
and listed in the run folder's RESULTS.md §Build for the reviewer to pin or reject.
"""
from __future__ import annotations

import math
import random
from typing import Callable, Iterable

from obelisk.regions import drawing_gap
from obelisk.window import assess
from obelisk.worlds.reading import _payload
from obelisk.worlds.rivals import (
    DRAWINGS,
    H_LIMIT,
    L2_WINDOW,
    PREFIX,
    REDUCED_QUADRATURE,
    hk_distance,
    project_for_reading,
    records_places,
    wrap_pi,
)

TRACKER = "tracker #99 (build; protocol tracker #98, PROTOCOL.md v3)"
PAIRS = (("tent", "sector"), ("tent", "sweep"), ("sector", "sweep"))

# ---- §8.1 decision rule -------------------------------------------------------------------------
DELTA_A = 0.02
DELTA_D = 0.05
UNINFORMATIVE_SHARE = 0.8        # F >= 0.8 c
MIN_CLUSTERS = 10                # rule 1
COVERAGE = 0.90                  # rule 1, §10.3
UNRESOLVED_SHARE = 0.10          # rule 1 at sigma = 0
SCORER_FAULT_SHARE = 0.10        # rule 0
BOOT_RESAMPLES = 2000            # §7
BOOT_LO, BOOT_HI = 49, 1950      # 0-based indices of the sorted resampled means (§7)
Z_POWER = 1.96 + 1.28            # N_guide, N_looks (§7)

DIFFER, AGREE, UNINFORMATIVE, SMALL, INCONCLUSIVE, INCOMPLETE = (
    "DIFFER", "AGREE", "UNINFORMATIVE", "SMALL", "INCONCLUSIVE", "INCOMPLETE")
OFFSET, NO_OFFSET = "OFFSET", "NO OFFSET SHOWN"

# §8.2 headlines, verbatim
HEADLINE_DIFFER = "The drawings differ observably at this precision"
HEADLINE_NOT_SETTLED = "Not settled at this precision"
HEADLINE_ONE_LOOK = "Convention for one look at a time"
HEADLINE_NOTHING_SEEN = "Convention at this precision, because nothing is seen"
HEADLINE_CONVENTION = "Convention at this precision"
HEADLINE_STOPPED = "STOPPED (scorer fault)"
# BUILD READING: the protocol gives no headline for a family with no verdict-bearing cell (for
# example every motion observable failing V1) or with every verdict-bearing cell capped by rule 1;
# this string reports that case instead of letting headline rule 5 ("Convention") apply vacuously.
HEADLINE_NONE = "No verdict-bearing, uncapped cell at this precision (no headline)"
HEADLINE_SIGMAS = (0.1, 0.01)

# ---- §6 observables ------------------------------------------------------------------------------
MOTION_OBS = ("M1", "M2", "M3", "M4", "M5", "M7")
MOTION_OBS_BY_DYNAMIC = {"ours": ("M1", "M2", "M3", "M4", "M5"), "reversed": ("M1", "M2", "M4", "M5", "M7")}
OFFSET_OBS = ("M3", "M4", "M5")
READING_OBS = ("R1", "R2", "R3a", "R3b", "R4")
CHANCE = {"M1": 0.5, "M2": 0.5, "M7": 5.0 / 6.0, "M3": None, "M4": None, "M5": None,
          "R1": 0.5, "R2": 0.5, "R3a": 0.5, "R3b": 0.5, "R4": 0.5, "S1": 0.5}
FAMILY = {**{o: "motion" for o in MOTION_OBS}, **{o: "reading" for o in READING_OBS}}
TAU_M1 = 7e-4                    # tie rule at sigma = 0 (§6.1, §9.2)
TAU_M3 = 5e-4
TAU_M4 = 7.1e-4
TAU_M5_NUM = 5e-4                # tau_M5 = 5e-4 / r_bar
CEILING = H_LIMIT                # M7: first record with blurred h >= 0.999 - 2 sigma
UNRESOLVED_GAP = 1e-6            # §5.2


def sign(v: float) -> int:
    return 1 if v > 0.0 else (-1 if v < 0.0 else 0)


# ---- §3.4, §5.2 reading a record --------------------------------------------------------------

def gap_settings(drawing: str, sigma: float) -> dict:
    """§3.4: defaults at sigma = 0 and for the sector at every sigma; {z_sub 2, z_order 6} for the
    tent and the sweep at sigma > 0."""
    return dict(REDUCED_QUADRATURE) if sigma > 0.0 and drawing in ("tent", "sweep") else {}


def record_gaps(records, sigma: float, drawings: Iterable[str] = DRAWINGS) -> dict[str, list[float]]:
    """gap_X of every record (§5.2): each place through rivals.project_for_reading, then
    regions.drawing_gap(places, X, **S) with S of §3.4. ``records`` are Configurations or lists of
    (x, y, h); at sigma = 0 the projection changes noise-free places by round-off at most."""
    places = [[project_for_reading(*p) for p in rec] for rec in records_places(records)]
    return {d: [drawing_gap(rec, d, **gap_settings(d, sigma)) for rec in places] for d in drawings}


def still_windows(records) -> list[bool]:
    """A window is still when its two noise-free records are equal in every coordinate of every cell."""
    pl = records_places(records)
    return [pl[w] == pl[w + 1] for w in range(len(pl) - 1)]


def unresolved_windows(gaps_by_drawing: dict[str, list[float]], still: list[bool]) -> list[bool]:
    """A moving window whose noise-free |delta gap| is below 1e-6 under any drawing (§5.2)."""
    out = []
    for w, st in enumerate(still):
        out.append((not st) and any(abs(g[w] - g[w + 1]) < UNRESOLVED_GAP for g in gaps_by_drawing.values()))
    return out


def delta_gaps(gaps: list[float]) -> list[float]:
    """delta gap_w = gap(record w) - gap(record w + 1): start minus end, as window._raw_change (§5.2)."""
    return [gaps[w] - gaps[w + 1] for w in range(len(gaps) - 1)]


# ---- §6.2 reading observables ----------------------------------------------------------------------

def observables_reading(gaps_by_drawing: dict[str, list[float]], still: list[bool],
                        unresolved: list[bool] | None) -> dict:
    """The reading observables of one world under one look (§6.2). Still windows are excluded from
    R1, R2, R4 at every sigma; ``unresolved`` (pass it at sigma = 0 only, None otherwise) excludes
    those windows too. A window pair is used only if both its windows are used. R3's per-world
    changes are returned for pairing at the stratum level: R3a over window 0, R3b over records 0 -> 5."""
    n_w = len(still)
    excl = [still[w] or bool(unresolved and unresolved[w]) for w in range(n_w)]
    used = [w for w in range(n_w) if not excl[w]]
    dg = {d: delta_gaps(g) for d, g in gaps_by_drawing.items()}
    r1 = {(w,): {d: sign(dg[d][w]) for d in dg} for w in used}
    r2 = {(w, v): {d: sign(dg[d][w] - dg[d][v]) for d in dg} for i, w in enumerate(used) for v in used[i + 1:]}
    r4 = {(w, w + 1): {d: sign(dg[d][w]) != sign(dg[d][w + 1]) for d in dg} for w in used if w + 1 in used}
    r3a = {d: g[0] - g[1] for d, g in gaps_by_drawing.items()}
    r3b = {d: g[0] - g[-1] for d, g in gaps_by_drawing.items()}
    return {"R1": r1, "R2": r2, "R4": r4, "R3a": r3a, "R3b": r3b}


def reading_units(looks: list[dict[str, list[float]]], still: list[bool], unresolved: list[bool] | None,
                  obs: str, cluster, labels: Iterable[str] = DRAWINGS) -> list[tuple]:
    """Units (cluster, unit id, {label: [value per look]}) of R1, R2 or R4 for one world, over its
    looks (one at sigma = 0; draws 0, 1 at sigma > 0)."""
    per_look = [observables_reading(g, still, unresolved)[obs] for g in looks]
    out = []
    for uid in per_look[0]:
        out.append((cluster, uid, {lab: [pl[uid][lab] for pl in per_look] for lab in labels}))
    return out


def r3_units(worlds: list[tuple], obs: str, labels: Iterable[str] = DRAWINGS) -> list[tuple]:
    """R3a/R3b units over disjoint world pairs (2j, 2j + 1) in stratum order (§7); an odd world out is
    unused. ``worlds`` is a list of (world id, looks) with looks as for ``reading_units``; a world
    of None (dropped) drops its pair. The unit's cluster is the pair."""
    out = []
    for j in range(len(worlds) // 2):
        (ida, la), (idb, lb) = worlds[2 * j], worlds[2 * j + 1]
        cluster = f"pair{j}:{ida}+{idb}"
        if la is None or lb is None:
            continue
        vals = {}
        for lab in labels:
            vals[lab] = []
            for ga, gb in zip(la, lb):
                ca = ga[lab][0] - ga[lab][1] if obs == "R3a" else ga[lab][0] - ga[lab][-1]
                cb = gb[lab][0] - gb[lab][1] if obs == "R3a" else gb[lab][0] - gb[lab][-1]
                vals[lab].append(sign(ca - cb))
        out.append((cluster, (j,), vals))
    return out


# ---- §6.1 motion observables --------------------------------------------------------------------------

def motion_values(places_records, sigma: float, labels: tuple[str, ...] = ("c1", "c2")) -> dict:
    """M1-M5, M7 and the S8 per-cell values of one pair world under one look (§6.1).

    BUILD READINGS: a cell's displacement (M1, M2) is the Euclidean distance between its (x, y, h)
    places; at sigma > 0 an exact tie in M1/M2 goes to the first label; r_bar (M5) is the mean of the
    two cells' axis distances in that look, and an M5 comparison of two looks uses the mean of their
    two r_bar values; a cell's departure is hypot(x, y) - (1 - h) from the raw (unprojected) look."""
    rec = records_places(places_records)
    r0, r1, r5 = rec[0], rec[1], rec[-1]

    def first(a, b):
        d = [math.dist(a[i], b[i]) for i in range(len(a))]
        if sigma == 0.0 and abs(d[0] - d[1]) <= TAU_M1:
            return "tie", d
        return labels[0 if d[0] >= d[1] else 1], d

    m1, d01 = first(r0, r1)
    m2, d05 = first(r0, r5)
    hs = [p[2] for p in r5]
    deps = [math.hypot(p[0], p[1]) - (1.0 - p[2]) for p in r5]
    radii = [math.hypot(p[0], p[1]) for p in r5]
    mx = sum(p[0] for p in r5) / len(r5)
    my = sum(p[1] for p in r5) / len(r5)
    m7 = []
    for i in range(len(r0)):
        idx = "never"
        for k in range(1, len(rec)):
            if rec[k][i][2] >= CEILING - 2.0 * sigma:
                idx = k
                break
        m7.append(idx)
    return {"M1": m1, "M2": m2, "M3": sum(hs) / len(hs), "M4": sum(deps) / len(deps),
            "M5": (math.atan2(my, mx), sum(radii) / len(radii)), "M7": m7,
            "disp01": d01, "disp05": d05,
            "S8": {"height": hs, "departure": deps, "distance": math.dist(r5[0], r5[1]) if len(r5) > 1 else 0.0}}


def observables_motion(worlds_by_drawing: dict, blurred: dict | None = None, sigma: float = 0.0) -> dict:
    """motion_values for each drawing's world: the blurred look when ``blurred`` is given, else the
    noise-free records (§6.1)."""
    src = blurred if blurred is not None else worlds_by_drawing
    return {d: motion_values(src[d], sigma) for d in src}


def s_o(obs: str, sigma: float, rbar: float | None = None) -> float:
    """Standard deviation of the difference of two looks (§6.1): M3 sigma; M4 sqrt(2) sigma; M5
    sigma / r_bar."""
    if obs == "M3":
        return sigma
    if obs == "M4":
        return math.sqrt(2.0) * sigma
    if obs == "M5":
        return sigma / rbar
    raise ValueError(obs)


def indicator_for(obs: str, sigma: float) -> Callable[[object, object], int]:
    """Disagreement indicator I (§6.1, §6.2): 'values differ' for categorical observables; for M3-M5
    |difference| above 2 s_O (sigma > 0) or above tau_O (sigma = 0)."""
    if obs in ("M3", "M4"):
        thr = (2.0 * s_o(obs, sigma)) if sigma > 0.0 else (TAU_M3 if obs == "M3" else TAU_M4)
        return lambda a, b: int(abs(a - b) > thr)
    if obs == "M5":
        def ind(a, b):
            rbar = 0.5 * (a[1] + b[1])
            thr = 2.0 * sigma / rbar if sigma > 0.0 else TAU_M5_NUM / rbar
            return int(abs(wrap_pi(a[0] - b[0])) > thr)
        return ind
    return lambda a, b: int(a != b)


def s8_indicator(quantity: str, sigma: float) -> Callable[[float, float], int]:
    """S8 (secondary, no verdict). BUILD READING: two s.d. of the difference of two looks, as §6.1's
    rule: per-cell height 2 sqrt(2) sigma, departure 4 sigma, pair distance 4 sigma; at sigma = 0
    tau = 0.05 x that s.d. at sigma = 0.01."""
    sd = {"height": math.sqrt(2.0), "departure": 2.0, "distance": 2.0}[quantity]
    thr = 2.0 * sd * sigma if sigma > 0.0 else 0.05 * sd * 0.01
    return lambda a, b: int(abs(a - b) > thr)


# ---- §7 estimator ---------------------------------------------------------------------------------------

def excess(units: list[tuple], pair: tuple[str, str], sigma: float,
           indicator: Callable[[object, object], int] | None = None) -> tuple[float, float, float, list]:
    """B, F, E of §7 over units (cluster, unit id, {label: [value per look]}); per_unit is
    [(cluster, B_u, F_u, E_u)]. sigma = 0 (one look): B = I(X, Y), F = 0. sigma > 0: draw pairs
    (2m, 2m + 1), B cross-draw only, F the chance floor."""
    ind = indicator or (lambda a, b: int(a != b))
    x, y = pair
    per = []
    for cluster, _uid, vals in units:
        xs, ys = vals[x], vals[y]
        if sigma == 0.0 or len(xs) == 1:
            b, f = float(ind(xs[0], ys[0])), 0.0
        else:
            m = len(xs) // 2
            bs = fs = 0.0
            for j in range(m):
                a, c = 2 * j, 2 * j + 1
                bs += 0.5 * (ind(xs[a], ys[c]) + ind(xs[c], ys[a]))
                fs += 0.5 * (ind(xs[a], xs[c]) + ind(ys[a], ys[c]))
            b, f = bs / m, fs / m
        per.append((cluster, b, f, b - f))
    if not per:
        return float("nan"), float("nan"), float("nan"), per
    n = len(per)
    return (sum(p[1] for p in per) / n, sum(p[2] for p in per) / n, sum(p[3] for p in per) / n, per)


def same_draw(units: list[tuple], pair: tuple[str, str], indicator=None) -> float:
    """S3: B_same, the same-draw disagreement (X^a against Y^a), mean over units and draws."""
    ind = indicator or (lambda a, b: int(a != b))
    x, y = pair
    vals = [sum(ind(a, b) for a, b in zip(v[x], v[y])) / len(v[x]) for _c, _u, v in units]
    return sum(vals) / len(vals) if vals else float("nan")


def boot_key(obs: str, stratum: str, pair: str, sigma: float, prefix: str = PREFIX) -> str:
    """§7: random.Random("rival98-boot|{obs}|{stratum}|{pair}|{sigma!r}")."""
    return f"{prefix}-boot|{obs}|{stratum}|{pair}|{sigma!r}"


def bootstrap_interval(values: list[float], clusters: list, key: str,
                       resamples: int = BOOT_RESAMPLES) -> tuple[float, float] | None:
    """Cluster bootstrap (§7): clusters in first-appearance order; each resample draws as many
    clusters with replacement as there are, ``rng.randrange(C)`` each (BUILD READING: the draw call),
    and takes the mean over the units of the drawn clusters; the sorted means give [v49, v1950]."""
    sums: dict = {}
    counts: dict = {}
    order = []
    for v, c in zip(values, clusters):
        if c not in sums:
            order.append(c)
            sums[c] = 0.0
            counts[c] = 0
        sums[c] += v
        counts[c] += 1
    n_c = len(order)
    if n_c == 0:
        return None
    s = [sums[c] for c in order]
    k = [counts[c] for c in order]
    rng = random.Random(key)
    means = []
    for _ in range(resamples):
        idx = [rng.randrange(n_c) for _ in range(n_c)]
        means.append(sum(s[i] for i in idx) / sum(k[i] for i in idx))
    means.sort()
    lo_i = BOOT_LO * resamples // BOOT_RESAMPLES
    hi_i = BOOT_HI * resamples // BOOT_RESAMPLES
    return means[lo_i], means[hi_i]


def _sample_variance(xs: list[float]) -> float:
    """BUILD READING: V of N_guide and V_mu is the sample variance (n - 1)."""
    n = len(xs)
    if n < 2:
        return 0.0
    m = sum(xs) / n
    return sum((x - m) ** 2 for x in xs) / (n - 1)


def n_guide(e: float, per_unit_e: list[float]) -> int | None:
    """N_guide = ceil((1.96 + 1.28)^2 V / E^2) for E > 0 (§7), V the per-unit variance of E_u."""
    if not e > 0.0:
        return None
    return math.ceil(Z_POWER ** 2 * _sample_variance(per_unit_e) / e ** 2)


def offset(units_by_label: list[tuple], pair: tuple[str, str], obs: str = "M3") -> tuple[float, list, int | None]:
    """The many-look offset (§7) on the independent-label draws: units (cluster, unit id,
    {label: [value per look]}), each label's looks independent. Returns (mu, per_look, n_looks) with
    per_look [(cluster, O_X^{j,X} - O_Y^{j,Y})] (angles wrapped for M5) and
    N_looks = ceil((1.96 + 1.28)^2 V_mu / mu^2)."""
    x, y = pair
    per = []
    for cluster, _uid, vals in units_by_label:
        for a, b in zip(vals[x], vals[y]):
            per.append((cluster, wrap_pi(a[0] - b[0]) if obs == "M5" else a - b))
    if not per:
        return float("nan"), per, None
    diffs = [p[1] for p in per]
    mu = sum(diffs) / len(diffs)
    n_looks = math.ceil(Z_POWER ** 2 * _sample_variance(diffs) / mu ** 2) if mu != 0.0 else None
    return mu, per, n_looks


def _phi(z: float) -> float:
    return 0.5 * (1.0 + math.erf(z / math.sqrt(2.0)))


def indicator_power(sigma: float, observable: str, delta: float = 0.0, rbar: float | None = None) -> float:
    """P(|delta + N(0, s_O^2)| > threshold) for M3-M5 (§8.1), threshold 2 s_O (tau_O at sigma = 0)."""
    if sigma == 0.0:
        tau = {"M3": TAU_M3, "M4": TAU_M4}.get(observable, TAU_M5_NUM / rbar if rbar else TAU_M5_NUM)
        return 1.0 if abs(delta) > tau else 0.0
    s = s_o(observable, sigma, rbar)
    thr = 2.0 * s
    return _phi((abs(delta) - thr) / s) + _phi((-abs(delta) - thr) / s)


# ---- §8.1 verdicts -----------------------------------------------------------------------------------

def verdict(e: float, interval: tuple[float, float] | None, f: float, chance: float | None,
            n_clusters: int, incomplete: bool = False) -> str:
    """Rules 1-5 of §8.1 for one cell (rule 0 is family-wide: ``scorer_fault``). Fewer than 10
    clusters: rules 2 and 3 are not applied (at most SMALL, or INCONCLUSIVE). A cell with no units
    has no interval and is INCONCLUSIVE."""
    if incomplete:
        return INCOMPLETE
    if interval is None or e != e:
        return INCONCLUSIVE
    lo, hi = interval
    if n_clusters >= MIN_CLUSTERS:
        if e >= DELTA_D and lo >= DELTA_A:
            return DIFFER
        if hi <= DELTA_A:
            return UNINFORMATIVE if chance is not None and f >= UNINFORMATIVE_SHARE * chance else AGREE
    if lo > 0.0:
        return SMALL
    return INCONCLUSIVE


def many_look_verdict(interval: tuple[float, float] | None) -> str | None:
    if interval is None:
        return None
    lo, hi = interval
    return OFFSET if (lo > 0.0 or hi < 0.0) else NO_OFFSET


def score_cell(obs: str, stratum: str, pair: tuple[str, str], sigma: float, units: list[tuple], *,
               indicator=None, chance: float | None = None, dropped: list | None = None,
               dropped_units: int = 1, coverage_ok: bool = True, unresolved_incomplete: bool = False,
               prefix: str = PREFIX, pair_name: str | None = None, planned_clusters: int | None = None) -> dict:
    """One cell (observable, stratum, pair, sigma): B, F, E, sqrt E, interval, verdict, N_guide, with
    the imputation of §10.3 for dropped clusters (``dropped``: their cluster ids, ``dropped_units``
    units each) and rule 1's INCOMPLETE causes. ``capped`` (the headline's set-aside, §8.2 rule 2) is
    decided from ``planned_clusters``, the stratum's clusters in the plan after the ladder, never from
    the survivors (v3.2 §18.7(a)); the verdict-level cap of rules 2 and 3 stays on the survivors.
    Without ``planned_clusters`` (constructed cases) the survivors stand in for the plan."""
    pname = pair_name or f"{pair[0]}-{pair[1]}"
    key = boot_key(obs, stratum, pname, sigma, prefix)
    b, f, e, per = excess(units, pair, sigma, indicator)
    clusters = [p[0] for p in per]
    n_clusters = len(dict.fromkeys(clusters))
    interval = bootstrap_interval([p[3] for p in per], clusters, key)
    base = verdict(e, interval, f, chance, n_clusters)
    cell = {"obs": obs, "stratum": stratum, "pair": pname, "sigma": sigma, "B": b, "F": f, "E": e,
            "sqrtE": math.sqrt(e) if e == e and e > 0.0 else 0.0, "interval": interval,
            "n_units": len(per), "n_clusters": n_clusters,
            "planned_clusters": n_clusters if planned_clusters is None else planned_clusters,
            "capped": (n_clusters if planned_clusters is None else planned_clusters) < MIN_CLUSTERS,
            "verdict_before_rule1": base, "N_guide": n_guide(e, [p[3] for p in per]),
            "upper_below_0": bool(interval is not None and interval[1] < 0.0), "imputed": None}
    reasons = []
    if not coverage_ok:
        reasons.append("coverage below 90%")
    if unresolved_incomplete:
        reasons.append("more than 10% of moving windows unresolved at sigma = 0")
    if dropped:
        imputed = {}
        for name, (bi, fi) in (("all disagreeing", (1.0, 0.0)), ("all agreeing", (0.0, 0.0))):
            extra = [(c, bi, fi, bi - fi) for c in dropped for _ in range(dropped_units)]
            allp = per + extra
            cl = [p[0] for p in allp]
            n = len(allp)
            ei = sum(p[3] for p in allp) / n
            fi_mean = sum(p[2] for p in allp) / n
            iv = bootstrap_interval([p[3] for p in allp], cl, key)
            imputed[name] = {"E": ei, "interval": iv,
                             "verdict": verdict(ei, iv, fi_mean, chance, len(dict.fromkeys(cl)))}
        cell["imputed"] = imputed
        if any(v["verdict"] != base for v in imputed.values()):
            reasons.append("depends on dropped starts")
    cell["incomplete_reasons"] = reasons
    cell["verdict"] = INCOMPLETE if reasons else base
    return cell


def score_offset(obs: str, stratum: str, pair: tuple[str, str], sigma: float, mlook_units: list[tuple],
                 rbar: float | None = None, prefix: str = PREFIX) -> dict:
    """The many-look verdict of an M3-M5 cell (§7, §8.1). BUILD READING: mu's bootstrap uses the same
    key string as the cell's E (so the same resampled clusters); rbar for M5's power is the stratum's
    mean noise-free r_bar."""
    pname = f"{pair[0]}-{pair[1]}"
    mu, per, n_looks = offset(mlook_units, pair, obs)
    iv = bootstrap_interval([p[1] for p in per], [p[0] for p in per], boot_key(obs, stratum, pname, sigma, prefix))
    far = None if iv is None else (iv[0] if abs(iv[0]) >= abs(iv[1]) else iv[1])
    power = None if far is None else indicator_power(sigma, obs, far, rbar)
    return {"mu": mu, "mu_interval": iv, "many_look": many_look_verdict(iv), "N_looks": n_looks,
            "power_at_far_end": power, "far_end": far, "n_looks_used": len(per)}


# ---- §8.1 rule 0, §8.2 aggregation ------------------------------------------------------------------

def scorer_fault(cells: list[dict]) -> bool:
    """Rule 0: more than 10% of a family's primary cells at one sigma > 0 have the interval's upper
    end below 0."""
    return bool(scorer_fault_detail(cells)["faults"])


def scorer_fault_detail(cells: list[dict]) -> dict:
    groups: dict = {}
    for c in cells:
        if c.get("primary", True) and c["sigma"] > 0.0:
            groups.setdefault((c["family"], c["sigma"]), []).append(c)
    out, faults = {}, []
    for (fam, sg), cs in sorted(groups.items()):
        below = sum(1 for c in cs if c.get("upper_below_0") or (c.get("interval") and c["interval"][1] < 0.0))
        share = below / len(cs)
        out[f"{fam}|{sg!r}"] = {"cells": len(cs), "upper_below_0": below, "share": share}
        if share > SCORER_FAULT_SHARE:
            faults.append(f"{fam}|{sg!r}")
    return {"groups": out, "faults": faults}


def _capped(c: dict) -> bool:
    """Set aside from headline rules 2-5 (§8.2 rule 2): capped by design, from the planned clusters
    (v3.2 §18.7(a)); a cell INCOMPLETE for lost starts, coverage or unresolved windows is never set
    aside, so it always counts toward 'Not settled'."""
    if c.get("verdict") == INCOMPLETE:
        return False
    planned = c.get("planned_clusters", c.get("n_clusters", MIN_CLUSTERS))
    return bool(c.get("capped", planned < MIN_CLUSTERS))


def observable_status(verdicts: list[str]) -> str:
    """§8.2: DIFFERS if any cell DIFFER; AGREES if every cell AGREE; UNSEEN if every cell AGREE or
    UNINFORMATIVE and at least one UNINFORMATIVE; UNSETTLED otherwise."""
    if any(v == DIFFER for v in verdicts):
        return "DIFFERS"
    if verdicts and all(v == AGREE for v in verdicts):
        return "AGREES"
    if verdicts and all(v in (AGREE, UNINFORMATIVE) for v in verdicts):
        return "UNSEEN"
    return "UNSETTLED"


def _name(c: dict) -> str:
    return f"{c['obs']} {c['stratum']} {c['pair']} sigma={c['sigma']!r}"


def aggregate(cells: list[dict]) -> dict:
    """§8.2 over cells with keys family, obs, stratum, pair, sigma, verdict, n_clusters or capped,
    interval/upper_below_0, optional verdict_bearing (default True), primary (default True),
    many_look (M3-M5). Returns the observable statuses per sigma, the four headlines with the cells
    they name and the capped cells reported beside them, and rule 0's detail."""
    fault = scorer_fault_detail(cells)
    bearing = [c for c in cells if c.get("verdict_bearing", True) and c.get("primary", True)]
    statuses: dict = {}
    for c in bearing:
        statuses.setdefault(c["family"], {}).setdefault(repr(c["sigma"]), {}).setdefault(c["obs"], []).append(c["verdict"])
    obs_status = {fam: {sg: {o: observable_status(v) for o, v in d.items()} for sg, d in by.items()}
                  for fam, by in statuses.items()}
    headlines = {}
    for fam in ("motion", "reading"):
        for sg in HEADLINE_SIGMAS:
            cs = [c for c in bearing if c["family"] == fam and c["sigma"] == sg]
            capped = [c for c in cs if _capped(c)]
            rest = [c for c in cs if not _capped(c)]
            named: list[str] = []
            if fault["faults"]:
                h = HEADLINE_STOPPED
                named = fault["faults"]
            elif any(c["verdict"] == DIFFER for c in cs):
                h = HEADLINE_DIFFER
                named = [_name(c) for c in cs if c["verdict"] == DIFFER]
            elif not rest:
                # BUILD READING: no verdict-bearing cell, or every one capped by rule 1 (fewer than 10
                # clusters): rules 2-5 have nothing to apply to, so no convention is reported.
                h = HEADLINE_NONE
            elif any(c["verdict"] in (SMALL, INCONCLUSIVE, INCOMPLETE) for c in rest):
                h = HEADLINE_NOT_SETTLED
                named = [_name(c) for c in rest if c["verdict"] in (SMALL, INCONCLUSIVE, INCOMPLETE)]
            elif fam == "motion" and any(c.get("many_look") == OFFSET and c["obs"] in OFFSET_OBS for c in rest):
                h = HEADLINE_ONE_LOOK
                named = [_name(c) for c in rest if c.get("many_look") == OFFSET and c["obs"] in OFFSET_OBS]
            elif any(c["verdict"] == UNINFORMATIVE for c in rest):
                h = HEADLINE_NOTHING_SEEN
                named = [_name(c) for c in rest if c["verdict"] == UNINFORMATIVE]
            else:
                h = HEADLINE_CONVENTION
            headlines[f"{fam}|{sg!r}"] = {"headline": h, "cells": named,
                                          "capped_beside": [(_name(c), c["verdict"]) for c in capped]}
    return {"observables": obs_status, "headlines": headlines, "rule0": fault,
            "stopped": bool(fault["faults"])}


# ---- §9.1 fidelity checks -------------------------------------------------------------------------------

F1_TOL = -1e-8
F1_MOVED = 1e-12
F1_CHATTER_FACTOR = 1.5
F2_TOL = 1e-8
F3_RISE = 1e-6
F3_HK_RISE = 1e-12
F4_DEPARTURE = -1e-9


def bearing_separation(places_records) -> list[float]:
    """alpha_k: the bearing separation |wrap(theta_1 - theta_2)| of a pair at each record."""
    out = []
    for rec in records_places(places_records):
        (x1, y1, _), (x2, y2, _) = rec[0], rec[1]
        out.append(abs(wrap_pi(math.atan2(y1, x1) - math.atan2(y2, x2))))
    return out


def chatter_band(places_records, k: int, max_step: float) -> float:
    """b = 2 m / r_min, r_min the smaller axis distance of the two cells over records k, k + 1."""
    rec = records_places(places_records)
    r_min = min(math.hypot(p[0], p[1]) for p in rec[k] + rec[k + 1])
    return 2.0 * max_step / r_min


def f3_check(places_records, dynamic: str, max_step: float | None = None) -> dict:
    """F3 (§9.1) for one pair world. Under 'ours': FAIL if alpha_{k+1} - alpha_k > 1e-6 and
    alpha_{k+1} > b; a rise ending within b is counted as contact chatter. Under 'reversed': FAIL if
    alpha_k - alpha_{k+1} > 1e-6 and alpha_k > b; smaller cases counted. Under bounded confidence
    (n = 2): FAIL if delta rises by more than 1e-12."""
    rec = records_places(places_records)
    out = {"fail": [], "counted": [], "windows_with_chatter": []}
    if dynamic in ("hk0.3", "hk0.7"):
        def state(p):
            return (p[2], math.atan2(p[1], p[0]), math.hypot(p[0], p[1]) - (1.0 - p[2]))
        deltas = [hk_distance(state(r[0]), state(r[1])) for r in rec]
        for k in range(len(deltas) - 1):
            if deltas[k + 1] - deltas[k] > F3_HK_RISE:
                out["fail"].append({"window": k, "delta": [deltas[k], deltas[k + 1]]})
        out["delta"] = deltas
        return out
    alpha = bearing_separation(rec)
    for k in range(len(alpha) - 1):
        b = chatter_band(rec, k, max_step)
        if dynamic == "ours":
            rise = alpha[k + 1] - alpha[k]
            if rise > F3_RISE:
                if alpha[k + 1] > b:
                    out["fail"].append({"window": k, "rise": rise, "alpha_end": alpha[k + 1], "band": b})
                else:
                    out["counted"].append({"window": k, "rise": rise, "alpha_end": alpha[k + 1], "band": b})
                    out["windows_with_chatter"].append(k)
        elif dynamic == "reversed":
            fall = alpha[k] - alpha[k + 1]
            if fall > F3_RISE:
                rowd = {"window": k, "fall": fall, "alpha_start": alpha[k], "band": b}
                (out["fail"] if alpha[k] > b else out["counted"]).append(rowd)
        else:
            raise ValueError(dynamic)
    out["alpha"] = alpha
    return out


def moved_windows(places_records, tol: float = F1_MOVED) -> list[bool]:
    """Windows in which some cell moved more than ``tol`` (Euclidean, (x, y, h))."""
    rec = records_places(places_records)
    return [any(math.dist(a, b) > tol for a, b in zip(rec[w], rec[w + 1])) for w in range(len(rec) - 1)]


def f1_check(places_records, self_gaps: list[float], f3: dict, max_step: float) -> dict:
    """F1 (§9.1): every D1 window in which some cell moved more than 1e-12 has delta gap_X(world_X)
    >= -1e-8, except where F3 counted contact chatter, where FAIL only if delta < -1.5 b."""
    rec = records_places(places_records)
    moved = moved_windows(rec)
    dg = delta_gaps(self_gaps)
    chat = set(f3.get("windows_with_chatter", []))
    out = {"fail": [], "chatter_windows_used": [], "min_delta": min(dg) if dg else None}
    for w, mv in enumerate(moved):
        if not mv:
            continue
        if w in chat:
            b = chatter_band(rec, w, max_step)
            out["chatter_windows_used"].append({"window": w, "delta": dg[w], "band": b})
            if dg[w] < -F1_CHATTER_FACTOR * b:
                out["fail"].append({"window": w, "delta": dg[w], "band": b})
        elif dg[w] < F1_TOL:
            out["fail"].append({"window": w, "delta": dg[w]})
    return out


def f2_check(self_gaps: list[float]) -> dict:
    """F2 (§9.1): every D2 window delta gap_X(world_X) <= +1e-8."""
    dg = delta_gaps(self_gaps)
    return {"fail": [{"window": w, "delta": d} for w, d in enumerate(dg) if d > F2_TOL], "max_delta": max(dg)}


def f4_check(records, raw: list | None = None) -> dict:
    """F4 (§9.1): every noise-free record 0 <= h <= 0.999 and departure >= -1e-9; checked on the
    records and, when given, on the raw cells (x, y, h, departure) before Cell construction."""
    bad = []
    for k, rec in enumerate(records_places(records)):
        for i, (x, y, h) in enumerate(rec):
            dep = math.hypot(x, y) - (1.0 - h)
            if not (0.0 <= h <= H_LIMIT) or dep < F4_DEPARTURE:
                bad.append({"record": k, "cell": i, "h": h, "departure": dep})
    for k, rec in enumerate(raw or []):
        for i, row in enumerate(rec):
            h, dep = row[2], row[3]
            if not (0.0 <= h <= H_LIMIT) or dep < F4_DEPARTURE:
                bad.append({"raw_record": k, "cell": i, "h": h, "departure": dep})
    return {"fail": bad}


def f6_check(gaps_by_drawing: dict[str, list[float]], label: str = "rival98") -> dict:
    """F6 (§9.1): every noise-free window under every drawing, window.assess with L1 = 1, L2 = 0.5,
    signed_unit_fraction (scale = that drawing's record-0 gap, S4): status 'reading'; sign of V =
    sign of delta gap. The payload is worlds.reading's own (_payload)."""
    bad = []
    for d, g in gaps_by_drawing.items():
        scale = g[0] if g[0] > 0.0 else 1.0
        for w in range(len(g) - 1):
            res = assess(_payload(g[w], g[w + 1], 1, L2_WINDOW, scale, "signed_unit_fraction",
                                  f"{label}-{d}-{w}", "rival98 (made-up world; axiom fixed by construction)",
                                  w, "synthetic rival-dynamics world (tracker #99); made up, ours"))
            if res["status"] != "reading" or res["verdict"] != "reading" or sign(res["v"]) != sign(g[w] - g[w + 1]):
                bad.append({"drawing": d, "window": w, "status": res["status"], "v": res["v"]})
    return {"fail": bad}


# ---- §8.3 adversarial score tables T1-T12 (K4) -----------------------------------------------------------

def _grid() -> list[dict]:
    """A full cell grid of this run's strata (counts of §4.2 with no ladder step), every cell AGREE."""
    strata = []
    for dyn in ("hk0.3", "hk0.7", "null"):
        for n, k in ((2, 60), (3, 60), (5, 24), (6, 10)):
            strata.append((f"{dyn}/n{n}", k))
    for drv in DRAWINGS:
        strata.append((f"ours-records/{drv}/n2", 24))
        strata.append((f"reversed-records/{drv}/n2", 10))
    cells = []
    for sg in (0.0, 0.01, 0.03, 0.1):
        for st, k in strata:
            for o in READING_OBS:
                nc = k // 2 if o in ("R3a", "R3b") else k
                for x, y in PAIRS:
                    cells.append(_agree_cell("reading", o, st, f"{x}-{y}", sg, nc))
        for st, k, obs in (("ours/n2", 24, MOTION_OBS_BY_DYNAMIC["ours"]), ("reversed/n2", 10, MOTION_OBS_BY_DYNAMIC["reversed"])):
            for o in obs:
                for x, y in PAIRS:
                    c = _agree_cell("motion", o, st, f"{x}-{y}", sg, k)
                    if o in OFFSET_OBS:
                        c["mu_interval"] = (-0.01, 0.01)
                    cells.append(c)
    return cells


def _agree_cell(fam, obs, stratum, pair, sigma, n_clusters) -> dict:
    return {"family": fam, "obs": obs, "stratum": stratum, "pair": pair, "sigma": sigma, "E": 0.0,
            "interval": (-0.005, 0.005), "F": 0.1, "n_clusters": n_clusters}


def _decide(cells: list[dict]) -> list[dict]:
    for c in cells:
        if c.get("scored"):   # built through score_cell (T4): its own verdict and counts stand
            continue
        c["chance"] = CHANCE.get(c["obs"])
        c["verdict"] = verdict(c["E"], c["interval"], c["F"], c["chance"], c["n_clusters"], c.get("incomplete", False))
        c["capped"] = c["n_clusters"] < MIN_CLUSTERS
        c["upper_below_0"] = c["interval"][1] < 0.0
        if "mu_interval" in c:
            c["many_look"] = many_look_verdict(c["mu_interval"])
    return cells


def _set(cells, pred, **kw):
    for c in cells:
        if pred(c):
            c.update(kw)
    return cells


def adversarial_tables() -> dict:
    """T1-T12 of §8.3: name -> (cells, check(cells, aggregate) -> list of problems)."""
    out = {}

    def h(agg, fam, sg):
        return agg["headlines"][f"{fam}|{sg!r}"]

    g = _set(_grid(), lambda c: c["stratum"] == "null/n5" and c["pair"] == "sector-sweep" and c["obs"] == "R1",
             E=0.3, interval=(0.2, 0.4))
    out["T1"] = (g, lambda cs, a: [] if (a["observables"]["reading"]["0.1"]["R1"] == "DIFFERS"
                                         and h(a, "reading", 0.1)["headline"] == HEADLINE_DIFFER
                                         and any("R1 null/n5 sector-sweep" in n for n in h(a, "reading", 0.1)["cells"]))
                 else ["T1"])
    g = _set(_grid(), lambda c: c["pair"] in ("tent-sweep", "sector-sweep"), E=0.3, interval=(0.2, 0.4))
    out["T2"] = (g, lambda cs, a: [] if all(c["verdict"] == (DIFFER if c["pair"] != "tent-sector" else AGREE)
                                            for c in cs if not c["capped"])
                 and h(a, "reading", 0.1)["headline"] == HEADLINE_DIFFER else ["T2"])
    g = _set(_grid(), lambda c: c["obs"] == "R2" and c["stratum"] == "hk0.3/n2" and c["pair"] == "tent-sector"
             and c["sigma"] == 0.1, E=0.3, interval=(0.2, 0.4))
    out["T3"] = (g, lambda cs, a: [] if h(a, "reading", 0.1)["headline"] == HEADLINE_DIFFER else ["T3"])
    # T4 through the real counting path (driver review B1): every complete stratum AGREE; null/n6 (10
    # planned worlds) has lost one start, and its R1, R2, R4 cells at the headline sigmas are scored by
    # score_cell from the 9 surviving worlds (agreeing units) with the lost world imputed both ways.
    g = [c for c in _grid() if not (c["stratum"] == "null/n6" and c["obs"] in ("R1", "R2", "R4")
                                    and c["sigma"] in HEADLINE_SIGMAS)]
    for sg in HEADLINE_SIGMAS:
        for o, per_world in (("R1", 5), ("R2", 10), ("R4", 4)):
            units = [(f"w{w}", (w, u), {d: [0] * (1 if sg == 0.0 else 2) for d in DRAWINGS})
                     for w in range(9) for u in range(per_world)]
            for x, y in PAIRS:
                c = score_cell(o, "null/n6", (x, y), sg, units, chance=CHANCE[o], dropped=["w9"],
                               dropped_units=per_world, coverage_ok=True, planned_clusters=10)
                c.update(family="reading", scored=True)
                g.append(c)
    out["T4"] = (g, lambda cs, a: [] if h(a, "reading", 0.1)["headline"] == HEADLINE_NOT_SETTLED
                 and h(a, "reading", 0.01)["headline"] == HEADLINE_NOT_SETTLED
                 and all(c["verdict"] == INCOMPLETE for c in cs if c.get("scored")) else ["T4"])
    g = _set(_grid(), lambda c: c["family"] == "reading", F=0.49, E=0.0, interval=(-0.01, 0.01))
    out["T5"] = (g, lambda cs, a: [] if h(a, "reading", 0.1)["headline"] == HEADLINE_NOTHING_SEEN else ["T5"])
    g = _set(_grid(), lambda c: c["sigma"] == 0.01, E=0.3, interval=(0.2, 0.4))
    out["T6"] = (g, lambda cs, a: [] if h(a, "reading", 0.1)["headline"] == HEADLINE_CONVENTION
                 and h(a, "reading", 0.01)["headline"] == HEADLINE_DIFFER
                 and h(a, "motion", 0.1)["headline"] == HEADLINE_CONVENTION
                 and h(a, "motion", 0.01)["headline"] == HEADLINE_DIFFER else ["T6"])
    g = _set(_grid(), lambda c: c["obs"] == "R1" and c["stratum"] == "null/n2" and c["pair"] == "tent-sector"
             and c["sigma"] == 0.1, E=-0.04, interval=(-0.07, -0.01))
    out["T7"] = (g, lambda cs, a: [] if [c["verdict"] for c in cs if c["E"] == -0.04] == [AGREE]
                 and [c["upper_below_0"] for c in cs if c["E"] == -0.04] == [True]
                 and a["rule0"]["groups"]["reading|0.1"]["upper_below_0"] == 1 and not a["stopped"] else ["T7"])
    g = _set(_grid(), lambda c: c["family"] == "motion", E=0.3, interval=(0.2, 0.4))
    out["T8"] = (g, lambda cs, a: [] if h(a, "motion", 0.1)["headline"] == HEADLINE_DIFFER
                 and h(a, "reading", 0.1)["headline"] == HEADLINE_CONVENTION else ["T8"])
    g = _set(_grid(), lambda c: c["stratum"].startswith("ours-records/"), E=0.3, interval=(0.2, 0.4))
    out["T9"] = (g, lambda cs, a: [] if h(a, "reading", 0.1)["headline"] == HEADLINE_DIFFER else ["T9"])
    g = _set(_grid(), lambda c: c["family"] == "reading" and c["sigma"] == 0.1, E=-0.20, interval=(-0.25, -0.15), F=0.3)
    out["T10"] = (g, lambda cs, a: [] if a["stopped"] and all(v["headline"] == HEADLINE_STOPPED
                                                             for v in a["headlines"].values()) else ["T10"])
    g = _set(_grid(), lambda c: c["obs"] == "M3" and c["sigma"] == 0.1 and c["pair"] == "tent-sweep",
             mu_interval=(0.02, 0.05))
    out["T11"] = (g, lambda cs, a: [] if h(a, "motion", 0.1)["headline"] == HEADLINE_ONE_LOOK
                  and any("M3 ours/n2 tent-sweep" in n for n in h(a, "motion", 0.1)["cells"]) else ["T11"])
    g = [dict(_agree_cell("reading", "R1", "eight/n2", "tent-sector", 0.1, 8), E=0.4, interval=(0.3, 0.5))]
    out["T12"] = (g, lambda cs, a: [] if cs[0]["verdict"] == SMALL else ["T12"])
    return out


def run_adversarial_tables() -> dict:
    """K4: every table through ``verdict`` and ``aggregate``; returns {table: problems}."""
    res = {}
    for name, (cells, check) in adversarial_tables().items():
        cells = _decide(cells)
        res[name] = check(cells, aggregate(cells))
    return res


__all__ = [
    "AGREE", "CHANCE", "DELTA_A", "DELTA_D", "DIFFER", "FAMILY", "HEADLINE_CONVENTION", "HEADLINE_DIFFER",
    "HEADLINE_NONE", "HEADLINE_NOTHING_SEEN", "HEADLINE_NOT_SETTLED", "HEADLINE_ONE_LOOK", "HEADLINE_STOPPED",
    "INCOMPLETE", "INCONCLUSIVE", "MOTION_OBS", "MOTION_OBS_BY_DYNAMIC", "NO_OFFSET", "OFFSET", "OFFSET_OBS",
    "PAIRS", "READING_OBS", "SMALL", "TRACKER", "UNINFORMATIVE", "adversarial_tables", "aggregate",
    "bearing_separation", "boot_key", "bootstrap_interval", "chatter_band", "delta_gaps", "excess",
    "f1_check", "f2_check", "f3_check", "f4_check", "f6_check", "gap_settings", "indicator_for",
    "indicator_power", "many_look_verdict", "motion_values", "moved_windows", "n_guide",
    "observable_status", "observables_motion", "observables_reading", "offset", "r3_units",
    "reading_units", "record_gaps", "run_adversarial_tables", "s8_indicator", "s_o", "same_draw",
    "score_cell", "score_offset", "scorer_fault", "scorer_fault_detail", "sign", "still_windows",
    "unresolved_windows", "verdict",
]
