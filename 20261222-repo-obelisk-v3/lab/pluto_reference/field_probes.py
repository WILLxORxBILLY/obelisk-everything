"""Fixed physical point readings for the Pluto apex-engine replay.

    from lab.pluto_reference.field_probes import make_probe_grid, probe_density

    grid = make_probe_grid()                # once, shared even across different alphas
    probes = {**grid.metadata(), "native": grid.native.tolist(), "xyz": grid.xyz.tolist()}
    Q = grid.basis(system)                  # once per installed basis; (2688, system.dim)
    density = probe_density(Q, system.R)    # each frame; (2688,), in probes.xyz row order
    volume_view = density.reshape(grid.shape)  # [height, radial fraction, azimuth], C order

Rows are strictly interior physical locations, not cells, Hilbert coordinates or
quadrature weights. The observable is the engine intensity of the UNnormalized
second moment R (not rho, |Q mean|², a probability per voxel or an extra field).
It is exact for the installed numerical representation, not a continuum limit:
its profile integration, mode resolution, rank tolerance and window are inherited.

Cache the geometry independently of cells, states and parameters. Reuse Q for
changes to state, drive, observation or evolution in the same state coordinates.
Rebuild Q if points or the installed basis change: ordered cells (including
widths), weights, structural mask/coalescence, numerical support tolerances,
apex alpha, cutoff, quadrature, resolution or window. Same dimension/cells alone
are insufficient. Independently diagonalized systems can use different signs or
rotations; share Q across such branches only with identical ordered profiles,
normalizations/scales and installed basis coefficients. Otherwise evaluate it once
on each system. No engine operation or telemetry counter is triggered by sampling;
use a separate, real query_interior_field call for an engine oracle/audit.
"""
from __future__ import annotations

from dataclasses import dataclass
from typing import ClassVar

import numpy as np

from engine.canon_geom.obelisk_canon import canon_model as canon
from engine.coherent_bridge.obelisk_system import ObeliskSystem


@dataclass(frozen=True, eq=False)
class ProbeGrid:
    """The same row in each read-only (2688, 3) table designates the same point."""

    native: np.ndarray  # (r, theta, h) in the physical cylindrical chart
    xyz: np.ndarray     # (x, y, z=h), as accepted by ApexInterior.values
    shape: ClassVar[tuple[int, int, int]] = (12, 8, 28)

    def metadata(self) -> dict:
        """JSON-ready metadata for the coordinate tables and per-frame flat density."""
        return {
            "shape": list(self.shape), "count": len(self.xyz), "order": "C",
            "axes": ["height", "radial_fraction", "azimuth"],
            "native_columns": ["r", "theta", "h"], "xyz_columns": ["x", "y", "z"],
            "units": "Unit cone height and base radius; theta in radians; z=h.",
            "flat_index": "(i*Nr+j)*Ntheta+k; 0-based, azimuth fastest",
            "formulas": {
                "h": "(i+0.5)/Nh", "u": "(j+0.5)/Nr", "theta": "2*pi*(k+0.5)/Ntheta",
                "r": "(1-h)*u", "xyz": "(r*cos(theta), r*sin(theta), h)",
            },
            "probe_measure": "One unweighted midpoint per equal (h, u=r/(1-h), theta) stratum; not equal volume.",
            "volume_element": "dV = r dr dtheta dh = (1-h)^2 u du dtheta dh; no weights applied.",
            "observable": "diag(Q R Q†) point intensity; not normalized or integrated probability.",
        }

    def basis(self, system: ObeliskSystem) -> np.ndarray:
        """The exact Q used by the apex path of ObeliskSystem.query_interior_field."""
        if system.apex is None:
            raise ValueError("an installed ApexReference is required; the legacy cell span is not an apex basis")
        Q = system.apex.values(self.xyz)  # cell block followed by the installed interior-only directions
        if Q.shape != (len(self.xyz), system.dim) or not np.isfinite(Q).all():
            raise ValueError("invalid shape or non-finite values in installed apex probe basis")
        Q.setflags(write=False)
        return Q


def make_probe_grid() -> ProbeGrid:
    """One midpoint of every chart stratum, ascending base to apex, never on a boundary."""
    nh, nr, nt = ProbeGrid.shape
    native = np.empty((nh * nr * nt, 3), dtype=np.float64)
    xyz = np.empty_like(native)
    for p, (i, j, k) in enumerate(np.ndindex(ProbeGrid.shape)):
        h = (i + 0.5) / nh
        point = canon.Point(canon.D(h) * ((j + 0.5) / nr), canon.TWO_PI * ((k + 0.5) / nt), h)
        native[p] = point.r, point.theta, point.h
        xyz[p] = canon.to_xyz(point)
    native.setflags(write=False)
    xyz.setflags(write=False)
    return ProbeGrid(native, xyz)


def probe_density(Q: np.ndarray, R: np.ndarray) -> np.ndarray:
    """Pointwise diag(Q R Q†); Q: (points, modes), R: (modes, modes), result: (points,).

    R is the physical Hermitian PSD second moment in Q's coordinates. The engine
    owns PSD validation; no per-frame eigensolve. Never form an all-pairs probe
    matrix. As in the engine, a negative roundoff residue is reported as zero.
    """
    Q = np.asarray(Q)
    R = np.asarray(R, dtype=np.complex128)
    if Q.ndim != 2 or min(Q.shape) == 0 or R.shape != (Q.shape[1], Q.shape[1]):
        raise ValueError("need Q[points, modes] and R[modes, modes] in the same installed basis")
    if not np.isfinite(Q).all() or not np.isfinite(R).all():
        raise ValueError("Q and R must be finite")
    if not np.allclose(R, R.conj().T, rtol=1e-12, atol=1e-14):
        raise ValueError("R must be Hermitian")
    intensity = np.sum((Q @ R) * Q.conj(), axis=1).real
    if not np.isfinite(intensity).all():
        raise FloatingPointError("non-finite probe intensity")
    # Do not turn a materially negative physical reading into a plausible zero.
    neg = intensity < 0
    if np.any(neg):
        scale = np.linalg.norm(R, np.inf) * np.sum(np.abs(Q[neg]) ** 2, axis=1)
        if np.any(-intensity[neg] > 8 * R.shape[0] * np.finfo(float).eps * scale):
            raise ValueError("R gives a negative physical intensity beyond roundoff")
    return np.maximum(intensity, 0.0)
