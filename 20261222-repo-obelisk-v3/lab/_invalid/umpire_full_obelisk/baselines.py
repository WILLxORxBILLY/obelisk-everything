"""Non-Obelisk baselines, copied unchanged from lab/umpire_zone_field/zone_model.py (zone_baselines_copy.py),
so the bar is the same one that benchmark used. Each = league logistic per face x side x count (fit on
2023) plus, for the online readers, one per-umpire log-odds term."""
from __future__ import annotations

import math

import numpy as np

import zone_baselines_copy as zm

_LEAGUE = {}


def _base(d):
    if "beta" not in _LEAGUE:
        _LEAGUE["beta"] = zm.fit_league(zm.load_season("/private/tmp/obelisk-umpire-zone-field/calls_2023.npz"))
    dz = zm.load_season(_path(d))
    return dz, zm.league_logit(dz, _LEAGUE["beta"])


def _path(d):
    yr = int(str(int(d["date"][0]))[:4])
    return f"/private/tmp/obelisk-umpire-zone-field/calls_{yr}.npz"


def league(d, prm):
    dz, base = _base(d)
    return 1 / (1 + np.exp(-base))


def kernel(d, prm):
    dz, base = _base(d)
    return zm.run_kernel_reader(dz, zm.umpire_sequences(dz), base, prm)


def face_shift(d, prm):
    dz, base = _base(d)
    return zm.run_face_shift(dz, zm.umpire_sequences(dz), base, prm)


BASELINES = {"league_logistic": league, "kernel_reader": kernel, "face_shift_kalman": face_shift}


def _logu(rng, lo, hi):
    return float(math.exp(rng.uniform(math.log(lo), math.log(hi))))


def sample(name, rng, n):
    if name == "league_logistic":
        return [{}]
    if name == "kernel_reader":
        return [{"eta": _logu(rng, 0.005, 0.5), "sig_p": float(rng.uniform(0.3, 6.0)),
                 "sig_b": float(rng.uniform(0.3, 3.0)), "ret_pitch": float(rng.uniform(0.99, 1.0)),
                 "ret_day": float(rng.uniform(0.9, 1.0))} for _ in range(n)]
    return [{"p0": _logu(rng, 0.01, 1.0), "q_day": _logu(rng, 1e-5, 1e-2), "q_pitch": _logu(rng, 1e-6, 1e-3)}
            for _ in range(n)]
