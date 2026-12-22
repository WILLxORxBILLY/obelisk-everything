"""4D H_2(C) Mapping A <-> B bridge, 1-bit setpoint ledger, 45-deg Bell, Order-3 holonomy."""
from __future__ import annotations

import math
from dataclasses import dataclass
from typing import Dict, Sequence, Tuple


@dataclass(frozen=True)
class BlochState:
    x: float
    y: float
    z: float

    @property
    def radius(self) -> float:
        return math.sqrt(self.x * self.x + self.y * self.y + self.z * self.z)

    @property
    def transverse_sq(self) -> float:
        """4 * |rho_01|^2 = x^2 + y^2."""
        return self.x * self.x + self.y * self.y

    @property
    def purity(self) -> float:
        """Tr(rho^2) = (1 + r^2) / 2."""
        return 0.5 * (1.0 + self.x * self.x + self.y * self.y + self.z * self.z)


def hermitian_2x2(t: float, x: float, y: float, z: float) -> Tuple[Tuple[complex, complex], Tuple[complex, complex]]:
    """Construct M = t*I + x*sigma_x + y*sigma_y + z*sigma_z in H_2(C)."""
    return (
        (complex(t + z, 0.0), complex(x, -y)),
        (complex(x, y), complex(t - z, 0.0)),
    )


def det_hermitian(t: float, x: float, y: float, z: float) -> float:
    """Lorentz-signature determinant det(M) = t^2 - (x^2 + y^2 + z^2)."""
    m = hermitian_2x2(t, x, y, z)
    return (m[0][0] * m[1][1] - m[0][1] * m[1][0]).real


def cell_to_bloch(r: float, theta: float, h: float) -> BlochState:
    """Mapping A: map admissible canonical cell (r, theta, h) to Bloch vector (x, y, z).

    Uses D = 1 - h = z and x^2 + y^2 = r^2 - D^2 = 4|rho_01|^2 = d*(r + D).
    """
    if not (0.0 <= h < 1.0):
        raise ValueError(f"Height h must lie in [0, 1); got {h}")
    d_apex = 1.0 - h
    if not (d_apex - 1e-12 <= r <= 1.0 + 1e-12):
        raise ValueError(f"Radius r must satisfy 1 - h <= r <= 1; got r={r}, h={h}")
    trans_sq = max(0.0, r * r - d_apex * d_apex)
    rho_perp = math.sqrt(trans_sq)
    return BlochState(
        x=rho_perp * math.cos(theta),
        y=rho_perp * math.sin(theta),
        z=d_apex,
    )


def mapping_a_to_b(state: BlochState, angle: float = math.pi / 4.0) -> BlochState:
    """Rotate in the XZ-plane by angle (default pi/4 = 45 degrees), bridging Mapping A and Mapping B."""
    c = math.cos(angle)
    s = math.sin(angle)
    return BlochState(
        x=c * state.x - s * state.z,
        y=state.y,
        z=s * state.x + c * state.z,
    )


def binary_entropy(p: float) -> float:
    """Binary Shannon entropy H_2(p) in bits."""
    if p <= 0.0 or p >= 1.0:
        return 0.0
    return -(p * math.log2(p) + (1.0 - p) * math.log2(1.0 - p))


def scale_delta_s(r: float, h: float) -> float:
    """Scale-coordinate separation Delta_s = s(a) - s(b) = -log((1 - h) / r) = -log(J_3D)."""
    if not (0.0 <= h < 1.0) or r <= 0.0:
        raise ValueError(f"Invalid cell coordinates r={r}, h={h}")
    j_3d = (1.0 - h) / r
    return -math.log(j_3d)


def coherence_ledger(r: float, h: float) -> Dict[str, float]:
    """1-bit setpoint information-return / coherence-loss ledger for cell (r, theta, h)."""
    d_apex = 1.0 - h
    if not (0.0 <= h < 1.0) or not (d_apex - 1e-12 <= r <= 1.0 + 1e-12):
        raise ValueError(f"Cell out of admissible domain: r={r}, h={h}")
    r_clamped = min(1.0, max(d_apex, r))
    i_total = 1.0 - binary_entropy(0.5 * (1.0 + r_clamped))
    i_ret = 1.0 - binary_entropy(0.5 * (1.0 + d_apex))
    i_lost = max(0.0, i_total - i_ret)
    return {
        "departure": r_clamped - d_apex,
        "delta_s": scale_delta_s(r_clamped, h),
        "j_3d": d_apex / r_clamped,
        "coherence_sq": max(0.0, r_clamped * r_clamped - d_apex * d_apex),
        "i_total_bits": i_total,
        "i_returned_bits": i_ret,
        "i_lost_bits": i_lost,
    }


def orthogonal_reflection_chsh() -> Dict[str, float]:
    """Verify the 45-degree orthogonal-reflection Bell/CHSH optimal partner-pair geometry.

    Alice measures Z (0) and X (pi/2) on Bloch circle; Bob measures at +pi/4 and -pi/4
    (45-degree bisectors of Alice's axes). On |Phi+>, E(alpha, beta) = cos(alpha - beta).
    The orthogonal-complement share of Bob's reflection pair vanishes (other_share1 == 0).
    """
    a0, a1 = 0.0, math.pi / 2.0
    b0, b1 = math.pi / 4.0, -math.pi / 4.0

    def corr(alpha: float, beta: float) -> float:
        return math.cos(alpha - beta)

    s_chsh = abs(corr(a0, b0) + corr(a0, b1) + corr(a1, b0) - corr(a1, b1))
    # Orthogonal complement share between Bob's two partner axes b0 and b1 (separated by pi/2)
    other_share1 = abs(math.cos(b0 - b1))
    return {
        "s_chsh": s_chsh,
        "tsirelson_bound": 2.0 * math.sqrt(2.0),
        "other_share1": other_share1,
    }


def frustration_holonomy(edge_signs: Sequence[int]) -> int:
    """Compute Z_2 cycle holonomy chi = prod(s_e) in {+1, -1} (Order-3 frustration witness)."""
    if len(edge_signs) < 3:
        raise ValueError("Cycle holonomy requires at least 3 edges (Order >= 3).")
    chi = 1
    for s in edge_signs:
        if s not in (-1, 1):
            raise ValueError(f"Edge signs must be in {{-1, +1}}, got {s}")
        chi *= s
    return chi
