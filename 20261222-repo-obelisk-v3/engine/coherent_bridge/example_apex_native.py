"""Reproducible native example: two external alpha values, one native preparation, one native readout.

Run from the repo root: .venv/bin/python -m engine.coherent_bridge.example_apex_native

Same physical preparation (native port of cell (a, b, theta) = (0.92, 0.80, 0)), same native readout port
(cell (0.80, 0.55, pi/8)), same damping gamma = 0.5 on the whole enriched support, same distributed native
noise q = 0.05 and same bounded internal term V = 0.3 sum_j |phi_j><phi_j| over the 32 base cells. Only alpha
differs (-2 vs +2). Principal operator: H_alpha (canon units, L_scale = 1). Resolution: native cells plus
axisymmetric interior modes of degree N plus the apex mode. Theory: theory/dynamics/apex-reference-extension.md.
"""
from __future__ import annotations

import math

import numpy as np

from engine.coherent_bridge.apex_native import EnrichedApexSystem
from engine.coherent_bridge.apex_reference import apex_channel
from engine.coherent_bridge.obelisk_system import ObeliskSystem
from engine.coherent_bridge.smooth_profiles import smooth_ring

TAU = 2.0 * math.pi
BASE = [(0.92, 0.80, 0.0), (0.80, 0.55, 0.5), (0.60, 0.30, 0.0), (0.40, 0.15, 0.5)]
EXTRA = [(0.96, 0.90, 0.5), (0.88, 0.70, 0.0), (0.70, 0.42, 0.5)]


def layout(rings):
    cells = []
    for a, b, o in rings:
        cells += smooth_ring(a, b, 8, offset=o * TAU / 8)
    return ObeliskSystem("A: declared example reference", cells, placement_source="declared")


def trajectory(S, alpha, N, r1, r0, steps=8, dt=0.05):
    idx = {(c.a, c.b, round(c.theta, 6)): i for i, c in enumerate(S.cells)}
    prep, read = idx[(0.92, 0.80, 0.0)], idx[(0.80, 0.55, round(0.5 * TAU / 8, 6))]
    core = [idx[(c.a, c.b, round(c.theta, 6))] for c in layout(BASE).cells]
    E = EnrichedApexSystem(S, alpha, apex_channel(S, r1=r1, r0=r0), resolution_degree=N)
    gen = E.generator(0.5, V=E.lift_native_operator(0.3 * np.eye(len(core)), core), V_bound=10.0)
    noise = E.native_noise(0.05, core)
    E.prepare_native(prep)
    rows = []
    for _ in range(steps):
        E.evolve(dt, gen, noise)
        re, im = (E.predict_port_reading(read, phase=p) for p in (0.0, math.pi / 2))
        led = E.intensity_ledger()
        rows.append((re["y_pred"], im["y_pred"], re["predictive_var"], led["non_cell_intensity"],
                     led["closure_defect"]))
    return np.array(rows), E


def main():
    print("layout     N  cutoff      E_A(-2)   E_A(+2)  | alpha-difference of the native mean reading, t = 0.1..0.4"
          " (Re; Im)")
    for name, rings in (("base32", BASE), ("refined56", BASE + EXTRA)):
        S = layout(rings)
        for N in (10, 12):
            for r1, r0 in ((0.45, 0.9), (0.2, 0.6)):
                a, Ea = trajectory(S, -2.0, N, r1, r0)
                b, Eb = trajectory(S, 2.0, N, r1, r0)
                d = a - b
                ea, eb = np.linalg.eigvalsh(Ea.H_alpha)[0], np.linalg.eigvalsh(Eb.H_alpha)[0]
                print(f"{name:10s} {N:2d} ({r1},{r0})  {ea:8.3f} {eb:8.3f}  | Re {np.round(d[1::2, 0], 4)}"
                      f"  Im {np.round(d[1::2, 1], 4)}  noncell(-2)={a[-1, 3]:.3f}  closure<{max(a[:, 4].max(), b[:, 4].max()):.0e}")


if __name__ == "__main__":
    main()
