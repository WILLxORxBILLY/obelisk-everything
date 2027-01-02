"""The adopted realization of A on the supported engine path: reduction error and the central native check.

Run from the repo root: .venv/bin/python -m engine.coherent_bridge.example_apex_engine   (about two minutes)

1. Declared state reduction. ObeliskSystem(reference=ApexReference(-2, ..., resolution=(8, 12), window=K)) on the
   32 base cells runs the native protocol of example_apex_resolved (native preparation, gamma = 0.5, distributed
   native noise q = 0.05, bounded residual 0.3 sum |b_j><b_j|, t = 0.1..0.4) through the engine's own Van Loan
   steps; errors are against the full resolved space (closed-form reference on the same declared reference).
2. Central check. Native preparation -> A-dependent evolution with ACTIVE constitutive memory (effect vectors,
   memory_coupling 1) -> native readout, for two declared apex_alpha values with everything else identical.
"""
from __future__ import annotations

import math

import numpy as np

from engine.coherent_bridge.apex_engine import ApexReference
from engine.coherent_bridge.apex_resolved import ResolvedNativeSystem, resolved_matrices
from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem
from engine.coherent_bridge.example_apex_resolved import BASE, TIMES, cells_of
from engine.coherent_bridge.obelisk_system import ObeliskSystem, ProcessNoise

TAU = 2.0 * math.pi
PROV = "sensitivity value of theory/dynamics/apex-reference-extension.md §5 (not a domain declaration)"


def _indices(cells):
    idx = {(c.a, c.b, round(c.theta, 6)): i for i, c in enumerate(cells)}
    return idx[(0.92, 0.80, 0.0)], idx[(0.80, 0.55, round(0.5 * TAU / 8, 6))]


def engine_protocol(window):
    cells = cells_of(BASE)
    prep, read = _indices(cells)
    s = ObeliskSystem("A", cells, roughness_scale="none",
                      reference=ApexReference(-2.0, PROV, resolution=(8, 12), window=window))
    V = 0.3 * sum(np.outer(s.native_port(j), s.native_port(j).conj()) for j in range(s.n_cells))
    H = s.build_hamiltonian(residual=V, residual_bound=10.0)
    s.set_pure_state(s.native_port(prep))
    rows, t_prev = [], 0.0
    for t in TIMES:
        s.evolve(t - t_prev, H=H, gamma=0.5, process_noise=ProcessNoise.distributed(0.05))
        t_prev = t
        b = s.native_port(read)
        beta = complex(np.vdot(b, s.mean))
        act = s.activation()
        rows.append([beta.real, beta.imag, float(np.real(np.vdot(b, s.R @ b))), act["non_cell_fraction"]])
    return np.array(rows), s.dim


def resolved_protocol():
    cells = cells_of(BASE)
    prep, read = _indices(cells)
    R = ResolvedNativeSystem(resolved_matrices(cells, 8, 12), -2.0)
    states = R.propagate(prep, 0.5, R.operator(range(32), 0.3), R.operator(range(32), 0.05), TIMES)
    rows = []
    for m, C in states:
        b = R.port(read)
        beta = complex(b @ m)
        Rm = np.outer(m, m.conj()) + C
        total = float(np.real(np.trace(Rm)))
        rows.append([beta.real, beta.imag, float(np.real(b @ Rm @ b)),
                     float(np.real(np.trace(Rm) - np.trace(R.P_cell @ Rm))) / total])
    return np.array(rows), R.H.shape[0]


def central_check():
    out = {}
    cells = cells_of(BASE)[:16]  # two rings near the apex, so the check stays quick
    for alpha in (-2.0, 2.0):
        s = ConstitutiveMemorySystem("A", cells, [(0, 8)], k0=2.5, memory_coupling=1.0, roughness_scale="none",
                                     reference=ApexReference(alpha, PROV, resolution=(4, 8), window=80))
        s.set_pure_state(s.J @ (1.2 * (np.eye(16)[0] + np.eye(16)[8])))
        H = 0.05 * s.L
        for _ in range(10):
            s.step(0.05, H=H, process_noise=ProcessNoise.distributed(0.02))
        r = s.predict_port_reading(s.native_port(9), 0.0)
        out[alpha] = {"z": float(s.z[0]), "y_pred": r["y_pred"], "non_cell_fraction": s.activation()["non_cell_fraction"],
                      "port_basis": s.port_basis, "kappa_full": s.kappa_full, "dim": s.dim}
    return out


def main():
    ref, full_dim = resolved_protocol()
    print(f"declared reduction vs full resolved space (dim {full_dim}); max abs error over t = 0.1..0.4")
    for w in (120, 200, 400):
        eng, dim = engine_protocol(w)
        err = np.abs(eng - ref).max(axis=0)
        print(f"  window {w:3d} (state dim {dim:4d}): beta {max(err[0], err[1]):.1e}  I {err[2]:.1e}  "
              f"non-cell fraction {err[3]:.1e}")
    print(f"  reference non-cell fraction (noncell / total): {np.round(ref[:, 3], 3)}")
    print("central check (native prep -> active memory -> native readout), two declared apex_alpha values:")
    for a, r in central_check().items():
        print(f"  apex_alpha = {a:+.0f}: z = {r['z']:.6f}, y_pred = {r['y_pred']:.6f}, "
              f"non-cell fraction = {r['non_cell_fraction']:.3f}, port_basis = {r['port_basis']}, "
              f"kappa_full = {r['kappa_full']:.3f}, dim = {r['dim']}")


if __name__ == "__main__":
    main()
