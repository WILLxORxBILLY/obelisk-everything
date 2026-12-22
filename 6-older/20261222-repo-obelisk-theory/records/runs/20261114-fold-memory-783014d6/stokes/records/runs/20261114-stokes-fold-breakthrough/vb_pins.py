"""Pins: every number quoted in the plain-words part of RESULTS.md, recomputed and compared.

tracker #225. Agent-written, 2026-11-14. A pin fails if the write-up quotes a number the
formulas no longer give. There are no planted errors here: the formulas themselves are tested in
the four stage modules.
"""
from __future__ import annotations

import math
import os
import re

import numpy as np
from scipy.optimize import brentq

import vb_stage1
import vb_stage2
import vb_stage3
import vb_stage4
from vb_common import langevin
from vb_stage1 import pauli_J

SUPPORTS_ONLY = True
MUTANTS = []


def install(F):
    for m in (vb_stage1, vb_stage2, vb_stage3, vb_stage4):
        m.install(F)


def _lean_count(name):
    here = os.path.dirname(os.path.abspath(__file__))
    path = os.path.join(here, "..", "..", "..", "theory", "proofs", "lean", "Obelisk", name)
    with open(path, encoding="utf-8") as fh:
        text = fh.read()
    return len(re.findall(r"^theorem ", text, flags=re.M)), len(re.findall(r"^#print axioms ", text, flags=re.M))


def run(F, rec, only=None):
    def pin(cid, got, quoted, half_unit, what):
        if only is None or cid in only:
            rec.close(cid, got, quoted, half_unit, what)

    # section 2: the place at depth 0.5, distance 0.8
    place = np.linalg.eigvalsh(pauli_J(np.array([0.5, 0.8, 0, 0])))
    mirror = np.linalg.eigvalsh(pauli_J(np.array([0.8, 0.5, 0, 0])))
    half = 0.5 * (pauli_J(np.array([0.5, 0.5, 0, 0])) + pauli_J(np.array([0.8, 0.8, 0, 0])))
    pin("PIN-01", [place[1], place[0], mirror[1], mirror[0], np.linalg.eigvalsh(half)[1], np.linalg.eigvalsh(half)[0], 0.8 - 0.5],
        [0.65, -0.15, 0.65, 0.15, 0.65, 0.0, 0.3], 1e-12, "place (0.5, 0.8): values 0.65, -0.15; mirror 0.65, 0.15; half the landings 0.65; departure 0.3;")
    # section 4: arrow of relative length 0.8 at 60 degrees
    c = 0.8 * math.cos(math.radians(60))
    pin("PIN-02", [F.shadowH(c), F.shadowH(0.8), F.shadowH(c) - F.shadowH(0.8)], [0.881, 0.469, 0.412], 5e-4, "seen 0.881, own 0.469, hidden 0.412 bits;")
    # section 5
    pin("PIN-03", F.exit_time(0.5, 1.0, 0.7), 2.31, 5e-3, "leaves the cone at time 2.31;")
    # section 7
    pin("PIN-04", [F.sigma_pole_lin(1.0), F.sigma_ea(1.0, 1.0)], [0.405, 1 / 6], 5e-4, "level cone on the hemisphere: 0.405 at the pole (linear laying), one sixth (level-to-level laying);")
    # section 8
    pin("PIN-05", [F.lam_of_pe(P) for P in (2, 6, 12, 40)], [0.31, 0.67, 0.83, 0.95], 5e-3, "fold coordinate at pushes 2, 6, 12, 40;")
    Ic, lc = F.steep_threshold()
    pin("PIN-06", [F.fold_threshold(), Ic, lc], [6.0, 13.24, 0.64], 5e-3, "fold from rest at slope 6; sudden fold at 13.24 with 0.64;")
    pin("PIN-07", brentq(lambda lam: lam - langevin(4.0 * lam), 1e-3, 0.99), 0.600, 5e-4, "resting fold 0.600 at gI = 8;")
    # section 9
    tp = F.peak_time(1.0, 2.0)
    pin("PIN-08", [tp, F.delta_two_rate(0.5, 1.0, 2.0, tp)], [math.log(2), 0.25], 1e-12, "paces 1 and 2, half a unit each way: totals part by 0.25 at time ln 2;")
    pin("PIN-09", F.coh_info(math.pi / 2), 0.311, 5e-4, "quarter turn: 0.311 bits;")
    pin("PIN-10", [F.kappa_T(0.0) * 120, (1 / (120 * F.kappa_T(12.0))) / 87, F.lam_of_pe(12.0)], [1.0, 1.0, 0.83], 5.7e-3,
        "leak 1/120 for a level column; 87 times smaller at push 12 (fold 0.83);")
    pin("PIN-11", [F.rot_lean(1.0, 1.0, 0.6, 0.0) / 0.6, F.depol_factor(1.0, 1.0), F.flux_contrast(1.0, 0.0, 0.37), F.flux_contrast(0.6, 0.6, 0.37)],
        [0.5, 0.5, 0.37, 0.2], 1e-12, "section 6: factors 1/2 at equal rates; a fully selective boundary reads the lean, an unselective one does not;")
    pin("PIN-13", [F.rot_lean(1.0, 0.7, 0.6, 0.5), 1.0 ** 2 * 0.6 / (1.0 + 0.7 ** 2)], [0.638, 0.403], 5e-4,
        "the review's counterexample: arrival arrow (0, 0.5, 0.6), k = 1, w = 0.7 gives 0.638; the first form gave 0.403;")
    pin("PIN-14", [F.Phi(4.0) - F.Phi(2.0), F.Phi(12.0) - F.Phi(6.0), (F.Phi(100.0) - F.Phi(50.0)) / math.log(2)], [0.33, 0.68, 1.0], 5e-3,
        "doubling the push costs 0.33 at push 2, 0.68 at push 6, ln 2 in the limit;")
    pin("PIN-15", F.raw_exit_time(0.5, 1.0, 0.15), 1.47, 5e-3, "a raw landing takes an inside that starts at half the even table out of the cone at time 1.47;")
    if only is None or "PIN-12" in only:
        s, f = _lean_count("StokesCone.lean"), _lean_count("FoldClosure.lean")
        rec.check("PIN-12", s == (90, 90) and f == (15, 15), f"Lean files: {s[0]} and {f[0]} theorems, each with its axiom report line ({s[1]}, {f[1]})")
    return rec
