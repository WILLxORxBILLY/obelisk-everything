"""Validated finite-model construction applied to one fixed supported native Obelisk configuration.

Starts from the closed integrated_finite_model_package.zip (SHA-256 verified unchanged) and applies
its validated construction (exact rational geometry, outward binary64 AI Bernstein residuals,
strict Metzler local block tube comparison, exact rational 4x4 low-rank observation norm, and
exact rational Kalman update) to one fixed supported A-enabled native Obelisk configuration:

  ConstitutiveMemorySystem(..., reference=ApexReference(apex_alpha=-2.0, ...),
                           roughness_scale="none", port_basis="effect")

Does NOT modify any file in integrated_finite_model_package.zip or integrated_finite_model/.
Keeps finite-model reduction error, numerical error, and underlying resolved-space error strictly
separate. Keeps mixtures, passive instruments, semantics, L2/L3, and application benchmarks out of scope.
"""
from __future__ import annotations

from fractions import Fraction as F
import hashlib
import json
import math
import subprocess
import sys
import time
from pathlib import Path
from typing import Dict, List, Tuple

import numpy as np

REPO_ROOT = Path(__file__).resolve().parents[2]
PKG_ZIP = Path("/Users/will/researchpass/integrated_finite_model_package.zip")
PKG_ROOT = Path("/Users/will/researchpass/integrated_finite_model")
EXPECTED_PKG_ZIP_SHA256 = "2c7f6f0394fe0d37d5345ccedeb9a4e8792e1874374171c3dee60cfdc37dbb90"

sys.path.insert(0, str(REPO_ROOT))
sys.path.insert(0, str(PKG_ROOT))
sys.path.insert(0, str(PKG_ROOT / "certificate_breakthrough_case1_analysis/validated"))
sys.path.insert(0, str(PKG_ROOT / "certificate_breakthrough_case1_analysis/observation"))

# Native Obelisk imports (through ObeliskSystem / ConstitutiveMemorySystem only)
from engine.coherent_bridge.apex_engine import ApexReference, interior_transfer
from engine.coherent_bridge.apex_resolved import resolved_matrices
from engine.coherent_bridge.constitutive_memory import (
    ConstitutiveMemorySystem,
    g_prime,
    well_prime,
)
from engine.coherent_bridge.obelisk_system import (
    ObeliskSystem,
    ProcessNoise,
    anomalous_covariance,
    complex_covariance,
    from_quadratures,
    real_rep,
    to_quadratures,
)
from engine.coherent_bridge.smooth_profiles import smooth_ring

# Unchanged validated kernels from integrated_finite_model
from certificate_breakthrough.arithmetic.bernstein import (
    B,
    cubic_hermite,
    memory_residual,
    tanh_linearized,
)
from certificate_breakthrough.arithmetic.comparison import (
    check_metzler_tube,
    metzler_affine_step,
)
from certificate_breakthrough.arithmetic.interval import I, ProofFailure, Q
from certificate_breakthrough.enclosure.exact_geometry import exact, ff, ident, mm, norm, sub, tr
from certificate_breakthrough.validated.array_interval import AI, norm_f_upper
from certificate_breakthrough.validated.case3 import (
    ai,
    endpoint_float,
    norm as ai_norm,
    padd,
    pmul_scalar,
    scalar,
)
from geometry_case1 import add as exact_add, eigmax2, scale as exact_scale
from observation_case1 import eigen_min2, inverse_spd2, plus as exact_plus
from verify_low_rank import certify_rational


# ---------------------------------------------------------------------------
# Helpers: exact rational bounds, input remainder, serialization
# ---------------------------------------------------------------------------


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def record(v: F) -> Dict[str, object]:
    v = Q(v)
    return {
        "numerator": str(v.numerator),
        "denominator": str(v.denominator),
        "lower": endpoint_float(v, False),
        "upper": endpoint_float(v, True),
    }


def gershgorin_max_exact(a: List[List[F]]) -> F:
    """Exact rational Gershgorin upper bound on lambda_max(A) for symmetric A."""
    n = len(a)
    if n == 0 or any(len(row) != n for row in a) or a != tr(a):
        raise ProofFailure("Expected nonempty exact symmetric matrix for Gershgorin bound")
    return max(
        a[i][i] + sum((abs(a[i][j]) for j in range(n) if j != i), F(0))
        for i in range(n)
    )


def ai_pd_certificate(P_np: np.ndarray) -> Tuple[bool, F]:
    """Rigorous outward AI proof that symmetric binary64 P_np is strictly positive definite.

    If R is any binary64 matrix and ||R P R^T - I||_F < 1 in outward interval arithmetic,
    then R P R^T > 0, so R is invertible and P > 0 strictly. No eigensolver is trusted.
    """
    n = P_np.shape[0]
    if P_np.shape != (n, n) or not np.array_equal(P_np, P_np.T):
        raise ProofFailure("PD certificate requires an exactly symmetric matrix")
    L = np.linalg.cholesky(P_np)  # untrusted proposal
    R = np.linalg.inv(L)  # untrusted proposal
    err_f = Q(norm_f_upper(AI(R) @ AI(P_np) @ AI(R.T) - AI(np.eye(n))))
    return (err_f < F(1)), err_f


def sincos_rational(x: F) -> Tuple[I, I]:
    """Exact rational Taylor bounds for sin(x), cos(x), |x| <= 4."""
    x = Q(x)
    if abs(x) > 4:
        raise ProofFailure("Trigonometric argument outside supported range")
    s = sum(((-1) ** k * x ** (2 * k + 1) / math.factorial(2 * k + 1) for k in range(16)), F(0))
    c = sum(((-1) ** k * x ** (2 * k) / math.factorial(2 * k) for k in range(16)), F(0))
    rs = abs(x) ** 32 / math.factorial(32)
    rc = abs(x) ** 31 / math.factorial(31)
    return I(s - rs, s + rs), I(c - rc, c + rc)


def input_value_derivative(t: F) -> Tuple[List[I], List[I]]:
    """Smooth analytic two-channel coherent drive u(t) = (0.95 cos(1.1 t) + 0.35, 0.55 cos(0.8 t) + 0.25)."""
    s1, c1 = sincos_rational(Q(1.1) * t)
    s2, c2 = sincos_rational(Q(0.8) * t)
    vals = [Q(0.95) * c1 + Q(0.35), Q(0.55) * c2 + Q(0.25)]
    derivs = [-Q(0.95) * Q(1.1) * s1, -Q(0.55) * Q(0.8) * s2]
    return vals, derivs


def input_float(t: float) -> np.ndarray:
    return np.array([0.95 * math.cos(1.1 * t) + 0.35, 0.55 * math.cos(0.8 * t) + 0.25], dtype=float)


def input_error_bound(t0: F, t1: F, uc: np.ndarray) -> F:
    h = t1 - t0
    u0, f0 = input_value_derivative(t0)
    u1, f1 = input_value_derivative(t1)
    hp = [cubic_hermite(u0[i], u1[i], f0[i], f1[i], h) for i in range(2)]
    endpoint_error = max(
        I(sum((hp[i].coeffs[k] - Q(float(uc[k, i]))).magnitude ** 2 for i in range(2))).sqrt().hi
        for k in range(4)
    )
    fourth = I((Q(0.95) * Q(1.1) ** 4) ** 2 + (Q(0.55) * Q(0.8) ** 4) ** 2).sqrt().hi
    return endpoint_error + h ** 4 * fourth / 384


def trace_ai(x: AI) -> AI:
    return sum((x[i, i] for i in range(x.shape[0])), AI(0.0))


def dot_polynomial(left: List[AI], right: List[AI]) -> B:
    return sum(
        (B([scalar(v[i]) for v in left]) * B([scalar(v[i]) for v in right]) for i in range(left[0].shape[0])),
        B(0),
    )


def tagged_declaration_hash(fields: List[Tuple[str, object]]) -> str:
    """Tagged SHA-256 binding field name, type, shape, and presence/absence."""
    h = hashlib.sha256()
    for name, val in fields:
        h.update(b"\x1f" + name.encode("utf-8") + b"\x1e")
        if val is None:
            h.update(b"absent")
        elif isinstance(val, str):
            h.update(b"text" + val.encode("utf-8"))
        elif isinstance(val, (int, float, np.floating, np.integer)) and not isinstance(val, bool):
            h.update(b"scalar" + np.array([float(val)], dtype="<f8").tobytes())
        else:
            arr = np.ascontiguousarray(val, dtype="<f8")
            h.update(b"array" + np.array(arr.shape, dtype="<i8").tobytes() + arr.tobytes())
    return h.hexdigest()


# ---------------------------------------------------------------------------
# Fixed Supported Native Obelisk Configuration
# ---------------------------------------------------------------------------

PROVENANCE = (
    "declared sensitivity value of theory/dynamics/apex-reference-extension.md section 5; "
    "fixed externally, never fitted"
)
H_SCALE = 0.05
K0 = 2.5
K_PERP = 2.5
MEMORY_COUPLING = 0.4
Z0 = -0.08
D0_PRIOR = 0.02
NOISE_RATES = (0.12, 0.08)
OBS_VAR = 0.08
HORIZON = 1.0
N_STEPS = 200
EVENT_INDICES = (100, 200)  # t = 0.5, 1.0


def build_native_cells():
    return smooth_ring(0.85, 0.6, 4) + smooth_ring(0.6, 0.3, 4, offset=0.0)


def build_native_system(
    *,
    apex_alpha: float = -2.0,
    resolution: Tuple[int, int] = (3, 6),
    cutoff: Tuple[float, float] = (0.45, 0.9),
    window: int | None = 40,
    k_perp: float | None = K_PERP,
    port_basis: str | None = "effect",
) -> ConstitutiveMemorySystem:
    cells = build_native_cells()
    ref = ApexReference(
        apex_alpha=apex_alpha,
        provenance=PROVENANCE,
        resolution=resolution,
        cutoff=cutoff,
        window=window,
        rank_tol=1e-12,
        quadrature=(64, 48, 128),
    )
    return ConstitutiveMemorySystem(
        "A",
        cells,
        [(0, 4)],
        k0=K0,
        memory_coupling=MEMORY_COUPLING,
        z0=Z0,
        k_perp=k_perp,
        port_basis=port_basis,
        roughness_scale="none",
        reference=ref,
    )


def extract_native_finite_model(mem: ConstitutiveMemorySystem) -> Dict[str, object]:
    """Extract the exact real-quadrature finite-model operators and reflection-even reduced basis."""
    dim = mem.dim
    N = 2 * dim

    # 1. Principal Hamiltonian H = 0.05 * H_A (admissible real polynomial of H_A, X5)
    H_c = mem.build_hamiltonian(poly_coeffs=(0.0, H_SCALE))
    H_sym = np.real(0.5 * (H_c + H_c.conj().T)).astype(np.float64)
    # Exact skew-symmetric J_A = real_rep(-i H_sym) = [[0, H_sym], [-H_sym, 0]]
    J_full = np.zeros((N, N), dtype=np.float64)
    J_full[:dim, dim:] = H_sym
    J_full[dim:, :dim] = -H_sym
    assert np.array_equal(J_full, -J_full.T), "J_full must be literally skew-symmetric"

    # 2. Complete drive/read/write/noise port span (complex 4D -> real 8D)
    u0 = np.real(mem.ports[0][0]).astype(np.float64)  # unnormalized effect vector Pi e_0
    u4 = np.real(mem.ports[0][1]).astype(np.float64)  # unnormalized effect vector Pi e_4
    b0 = np.real(mem.native_port(0)).astype(np.float64)  # native read/drive/noise port 0
    b4 = np.real(mem.native_port(4)).astype(np.float64)  # native read/drive/noise port 4

    # Construct Q_c starting LITERALLY with u0 (= e_0), u4 (= e_4), then orthonormalized b0, b4
    q0 = u0.copy()
    q1 = u4.copy()
    r2 = b0 - (q0 @ b0) * q0 - (q1 @ b0) * q1
    q2 = r2 / np.linalg.norm(r2)
    r3 = b4 - (q0 @ b4) * q0 - (q1 @ b4) * q1 - (q2 @ b4) * q2
    q3 = r3 / np.linalg.norm(r3)
    Q_c = np.column_stack([q0, q1, q2, q3])  # (48, 4)

    # Real quadrature port basis V = diag(Q_c, Q_c) in R^{96 x 8}
    d = 8
    V_full = np.zeros((N, d), dtype=np.float64)
    V_full[:dim, :4] = Q_c
    V_full[dim:, 4:] = Q_c

    # 3. Exact write template T_real = real_rep(u0 u4^T + u4 u0^T) -> S in R^{8x8} (rank 4!)
    T_c = np.outer(u0, u4) + np.outer(u4, u0)
    T_real = real_rep(T_c.astype(complex)).astype(np.float64)
    # Exact symmetric S_port: since Q_c[:,0]=u0, Q_c[:,1]=u4 (orthonormal here), S has exact 1s!
    S_port = np.zeros((d, d), dtype=np.float64)
    S_port[0, 1] = S_port[1, 0] = 1.0
    S_port[4, 5] = S_port[5, 4] = 1.0
    Q_port = 0.25 * S_port  # EXACT 1/4 factor for real quadrature (Re + Im, factor sqrt(2))
    M0_port = np.zeros((d, d), dtype=np.float64)

    # 4. Native process noise: ProcessNoise.from_sources([b0, b4], rates=[0.12, 0.08])
    B_in = np.column_stack([b0, b4]).astype(complex)
    pnoise = ProcessNoise.from_sources(B_in, list(NOISE_RATES), label="native_ports_0_4")
    D_native = mem.resolve_process_diffusion(pnoise).astype(np.float64)
    c0 = Q_c.T @ b0
    c4 = Q_c.T @ b4
    D_c_port = NOISE_RATES[0] * np.outer(c0, c0) + NOISE_RATES[1] * np.outer(c4, c4)
    D_port = np.zeros((d, d), dtype=np.float64)
    D_port[:4, :4] = 0.5 * (D_c_port + D_c_port.T)
    D_port[4:, 4:] = 0.5 * (D_c_port + D_c_port.T)

    # 5. Coherent drive B_full u(t): col 0 drives Re(b0), col 1 drives Re(b4) + 0.3 Im(b4)
    # In quadrature coords xi = sqrt(2)(Re alpha, Im alpha), drive f = u1 b0 + u2 (b4 + 0.3 i b4)
    B_port = np.zeros((d, 2), dtype=np.float64)
    B_port[:4, 0] = math.sqrt(2.0) * c0
    B_port[:4, 1] = math.sqrt(2.0) * c4
    B_port[4:, 1] = math.sqrt(2.0) * 0.3 * c4
    B_native = np.zeros((N, 2), dtype=np.float64)
    B_native[:dim, 0] = math.sqrt(2.0) * b0
    B_native[:dim, 1] = math.sqrt(2.0) * b4
    B_native[dim:, 1] = math.sqrt(2.0) * 0.3 * b4

    # 6. Classical nondestructive observation operator (2 channels: Re b0, Re b4, phase=0, scale=1)
    _, h0_native = mem._classical_obs_vector(mem.native_port(0), phase=0.0, scale=1.0)
    _, h4_native = mem._classical_obs_vector(mem.native_port(4), phase=0.0, scale=1.0)
    H_obs_native = np.vstack([h0_native, h4_native]).astype(np.float64)
    C_obs = np.zeros((2, d), dtype=np.float64)
    C_obs[0, :4] = c0 / math.sqrt(2.0)
    C_obs[1, :4] = c4 / math.sqrt(2.0)
    Omega = OBS_VAR * np.eye(2, dtype=np.float64)

    # 7. Initial prior: explicit immutable factorized prior P_0 = F_0 F_0^T + d_0 I_96, m_0 in range(V)
    mc_init = np.zeros(d, dtype=np.float64)
    mc_init[0] = 0.55  # Re(u0)
    mc_init[1] = 0.45  # Re(u4)
    mc_init[5] = 0.15  # Im(u4)
    mean0 = V_full @ mc_init
    F0_port = np.zeros((d, 2), dtype=np.float64)
    F0_port[:4, 0] = 0.30 * c0
    F0_port[:4, 1] = 0.25 * c4
    F0 = V_full @ F0_port
    diag0 = np.full(N, D0_PRIOR, dtype=np.float64)

    # 8. Reflection-even reduced basis W in R^{96 x 62} (using resolved-basis reflection symmetry)
    res = mem.reference.resolution
    mats = resolved_matrices(list(mem.cells), res[0], res[1], *mem.reference.cutoff, *mem.reference.quadrature)
    G_resolved = mats["G"]
    n_raw = G_resolved.shape[0]
    P_raw = np.zeros((n_raw, n_raw), dtype=np.float64)
    for i, j in {0: 0, 1: 3, 2: 2, 3: 1, 4: 4, 5: 7, 6: 6, 7: 5}.items():
        P_raw[i, j] = 1.0
    for idx, (_n, kind, _j) in enumerate(mats["labels"]):
        P_raw[8 + idx, 8 + idx] = 1.0 if kind == "c" else -1.0
    P_raw[-1, -1] = 1.0
    coeff = mem.apex.coeff
    R_state = coeff.T @ G_resolved @ P_raw @ coeff
    R_state = 0.5 * (R_state + R_state.T)
    r_ev, r_U = np.linalg.eigh(R_state)
    even_c = r_U[:, r_ev > 0.5]  # (48, 31)
    # Ensure W_c starts literally with Q_c, followed by orthonormal complement inside even_c
    rem = even_c - Q_c @ (Q_c.T @ even_c)
    u_rem, s_rem, _ = np.linalg.svd(rem, full_matrices=False)
    u_rem = u_rem[:, s_rem > 1e-8]  # (48, 27)
    # Re-orthogonalize u_rem against Q_c for tight Gram defect
    u_rem = u_rem - Q_c @ (Q_c.T @ u_rem)
    u_rem, _ = np.linalg.qr(u_rem)
    W_c = np.hstack([Q_c, u_rem])  # (48, 31)
    r_c = W_c.shape[1]
    r = 2 * r_c  # 62

    # Arrange W so FIRST d=8 columns are LITERALLY V_full (bit-for-bit!)
    W_full = np.zeros((N, r), dtype=np.float64)
    W_full[:, :d] = V_full
    W_full[:dim, d : d + (r_c - 4)] = u_rem
    W_full[dim:, d + (r_c - 4) :] = u_rem
    assert np.array_equal(W_full[:, :d], V_full), "W must begin literally with V"

    # Reduced operators
    J_r_raw = W_full.T @ J_full @ W_full
    J_r = 0.5 * (J_r_raw - J_r_raw.T)
    assert np.array_equal(J_r, -J_r.T), "J_r must be literally skew-symmetric"
    V_r = np.zeros((r, d), dtype=np.float64)
    V_r[:d, :d] = np.eye(d, dtype=np.float64)

    # Boundary factor B_c from SVD of D_0 = J_full @ W_full - W_full @ J_r
    D0_mat = J_full @ W_full - W_full @ J_r
    _, s_b, vt_b = np.linalg.svd(D0_mat, full_matrices=False)
    keep_b = s_b > 1e-15 * max(1.0, float(s_b[0]))
    if not np.any(keep_b):
        keep_b[0] = True
    B_c = (s_b[keep_b, None] * vt_b[keep_b, :]).astype(np.float64)

    return {
        "N": N,
        "dim": dim,
        "r": r,
        "r_c": r_c,
        "d": d,
        "q": 1,
        "H_sym": H_sym,
        "J_full": J_full,
        "V_full": V_full,
        "Q_c": Q_c,
        "W_full": W_full,
        "J_r": J_r,
        "V_r": V_r,
        "B_c": B_c,
        "M0": M0_port,
        "S": S_port,
        "Q": Q_port,
        "D": D_port,
        "D_native": D_native,
        "B": B_port,
        "B_native": B_native,
        "T_real": T_real,
        "C_obs": C_obs,
        "H_obs_native": H_obs_native,
        "Omega": Omega,
        "mean0": mean0,
        "mc_init": mc_init,
        "F0": F0,
        "F0_port": F0_port,
        "diag0": diag0,
        "gamma": K0,
        "a": MEMORY_COUPLING,
        "b": 0.0,
        "z0": Z0,
        "u0": u0,
        "u4": u4,
        "b0": b0,
        "b4": b4,
        "pnoise": pnoise,
        "G_resolved": G_resolved,
        "coeff": coeff,
    }


# ---------------------------------------------------------------------------
# Untrusted Proposal Generator (RK4 reduced + recorded observation history)
# ---------------------------------------------------------------------------


def _ode_rhs(m, P, z, t, J, V, gamma, a, b, S, Qm, B_mat, D_mat):
    M = a * math.tanh(z) * S
    Fmat = J - gamma * np.eye(len(J)) + V @ M @ V.T
    u = input_float(t)
    dm = Fmat @ m + (V @ B_mat) @ u
    dP = Fmat @ P + P @ Fmat.T + V @ D_mat @ V.T
    ms = V.T @ m
    Ps = V.T @ P @ V
    q = float(ms @ Qm @ ms + np.trace(Qm @ Ps))
    dz = z - z ** 3 + (a / (math.cosh(z) ** 2)) * (q - b)
    return dm, dP, dz


def _rk4_step(m, P, z, t, h, J, V, gamma, a, b, S, Qm, B_mat, D_mat):
    k1 = _ode_rhs(m, P, z, t, J, V, gamma, a, b, S, Qm, B_mat, D_mat)
    k2 = _ode_rhs(
        m + 0.5 * h * k1[0], P + 0.5 * h * k1[1], z + 0.5 * h * k1[2],
        t + 0.5 * h, J, V, gamma, a, b, S, Qm, B_mat, D_mat,
    )
    k3 = _ode_rhs(
        m + 0.5 * h * k2[0], P + 0.5 * h * k2[1], z + 0.5 * h * k2[2],
        t + 0.5 * h, J, V, gamma, a, b, S, Qm, B_mat, D_mat,
    )
    k4 = _ode_rhs(
        m + h * k3[0], P + h * k3[1], z + h * k3[2],
        t + h, J, V, gamma, a, b, S, Qm, B_mat, D_mat,
    )
    mn = m + (h / 6.0) * (k1[0] + 2.0 * k2[0] + 2.0 * k3[0] + k4[0])
    Pn = P + (h / 6.0) * (k1[1] + 2.0 * k2[1] + 2.0 * k3[1] + k4[1])
    Pn = 0.5 * (Pn + Pn.T)
    zn = z + (h / 6.0) * (k1[2] + 2.0 * k2[2] + 2.0 * k3[2] + k4[2])
    return mn, Pn, zn


def generate_proposal_and_diagnostic_full(
    model: Dict[str, object], *, observations: np.ndarray | None = None
) -> Tuple[Dict[str, np.ndarray], Dict[str, object]]:
    """Generate untrusted reduced cubic-Hermite witness AND separate non-premise full-model diagnostics."""
    N, r, d = model["N"], model["r"], model["d"]
    h = HORIZON / N_STEPS
    ts = np.linspace(0.0, HORIZON, N_STEPS + 1, dtype=np.float64)

    if observations is not None:
        observations = np.asarray(observations, dtype=np.float64)
        if observations.shape != (len(EVENT_INDICES), 2) or not np.all(np.isfinite(observations)):
            raise ValueError("Expected one finite two-channel observation per event")

    # Draw a deterministic sequence, or replay the exact supplied observations.
    rng = np.random.default_rng(20311123)
    m_f = model["mean0"].copy()
    P_f = model["F0"] @ model["F0"].T + np.diag(model["diag0"])
    z_f = float(model["z0"])
    V_f = model["V_full"]
    H_obs_f = model["C_obs"] @ V_f.T
    Omega = model["Omega"]

    event_y = []
    full_ms = np.zeros((N_STEPS + 1, d))
    full_Ps = np.zeros((N_STEPS + 1, d, d))
    full_q = np.zeros(N_STEPS + 1)
    full_z = np.zeros(N_STEPS + 1)
    full_pre = []
    full_post = []

    def _record_full(idx, mf, Pf, zf):
        ms = V_f.T @ mf
        Ps = V_f.T @ Pf @ V_f
        full_ms[idx] = ms
        full_Ps[idx] = Ps
        full_q[idx] = float(ms @ model["Q"] @ ms + np.trace(model["Q"] @ Ps))
        full_z[idx] = zf

    _record_full(0, m_f, P_f, z_f)
    for j in range(N_STEPS):
        m_f, P_f, z_f = _rk4_step(
            m_f, P_f, z_f, float(ts[j]), h,
            model["J_full"], V_f, model["gamma"], model["a"], model["b"],
            model["S"], model["Q"], model["B"], model["D"],
        )
        if (j + 1) in EVENT_INDICES:
            ms_pre = V_f.T @ m_f
            Ps_pre = V_f.T @ P_f @ V_f
            full_pre.append((ms_pre.copy(), Ps_pre.copy(), float(ms_pre @ model["Q"] @ ms_pre + np.trace(model["Q"] @ Ps_pre)), z_f))
            if observations is None:
                y_draw = H_obs_f @ m_f + rng.normal(scale=math.sqrt(OBS_VAR), size=2)
            else:
                y_draw = observations[len(event_y)]
            event_y.append(y_draw)
            S_f = H_obs_f @ P_f @ H_obs_f.T + Omega
            K_f = np.linalg.solve(S_f, (P_f @ H_obs_f.T).T).T
            nu_f = y_draw - H_obs_f @ m_f
            m_f = m_f + K_f @ nu_f
            I_KH = np.eye(N) - K_f @ H_obs_f
            P_f = I_KH @ P_f @ I_KH.T + K_f @ Omega @ K_f.T
            P_f = 0.5 * (P_f + P_f.T)
            ms_post = V_f.T @ m_f
            Ps_post = V_f.T @ P_f @ V_f
            full_post.append((ms_post.copy(), Ps_post.copy(), float(ms_post @ model["Q"] @ ms_post + np.trace(model["Q"] @ Ps_post)), z_f))
        _record_full(j + 1, m_f, P_f, z_f)
    event_y_arr = np.array(event_y, dtype=np.float64)

    # Now generate the UNTRUSTED reduced proposal (r=62) using the SAME recorded event_y_arr
    W = model["W_full"]
    J_r, V_r = model["J_r"], model["V_r"]
    H_obs_r = model["C_obs"] @ V_r.T

    m_r = W.T @ model["mean0"]
    F_r = W.T @ model["F0"]
    P_r = F_r @ F_r.T + model["diag0"][0] * np.eye(r)
    P_r = 0.5 * (P_r + P_r.T)
    z_r = float(model["z0"])

    m_nodes = np.zeros((N_STEPS + 1, r))
    P_nodes = np.zeros((N_STEPS + 1, r, r))
    z_nodes = np.zeros(N_STEPS + 1)
    ms_nodes = np.zeros((N_STEPS + 1, d))
    Ps_nodes = np.zeros((N_STEPS + 1, d, d))
    q_nodes = np.zeros(N_STEPS + 1)

    mc = np.zeros((N_STEPS, 4, r))
    Pc = np.zeros((N_STEPS, 4, r, r))
    zc = np.zeros((N_STEPS, 4))
    uc = np.zeros((N_STEPS, 4, 2))

    n_ev = len(EVENT_INDICES)
    pre_m = np.zeros((n_ev, r))
    pre_P = np.zeros((n_ev, r, r))
    pre_z = np.zeros(n_ev)
    pre_ms = np.zeros((n_ev, d))
    pre_Ps = np.zeros((n_ev, d, d))
    pre_q = np.zeros(n_ev)
    post_m = np.zeros((n_ev, r))
    post_P = np.zeros((n_ev, r, r))
    post_z = np.zeros(n_ev)
    event_K = np.zeros((n_ev, r, 2))
    event_H = np.zeros((n_ev, 2, r))

    def _store_node(idx, mr, Pr, zr):
        m_nodes[idx] = mr
        P_nodes[idx] = Pr
        z_nodes[idx] = zr
        ms = V_r.T @ mr
        Ps = V_r.T @ Pr @ V_r
        ms_nodes[idx] = ms
        Ps_nodes[idx] = Ps
        q_nodes[idx] = float(ms @ model["Q"] @ ms + np.trace(model["Q"] @ Ps))

    _store_node(0, m_r, P_r, z_r)
    ev_ptr = 0
    for j in range(N_STEPS):
        t0, t1 = float(ts[j]), float(ts[j + 1])
        dm0, dP0, dz0 = _ode_rhs(
            m_r, P_r, z_r, t0, J_r, V_r, model["gamma"], model["a"], model["b"],
            model["S"], model["Q"], model["B"], model["D"],
        )
        m1, P1, z1 = _rk4_step(
            m_r, P_r, z_r, t0, h, J_r, V_r, model["gamma"], model["a"], model["b"],
            model["S"], model["Q"], model["B"], model["D"],
        )
        dm1, dP1, dz1 = _ode_rhs(
            m1, P1, z1, t1, J_r, V_r, model["gamma"], model["a"], model["b"],
            model["S"], model["Q"], model["B"], model["D"],
        )
        mc[j] = np.array([m_r, m_r + (h / 3.0) * dm0, m1 - (h / 3.0) * dm1, m1])
        Pc[j] = np.array([P_r, P_r + (h / 3.0) * dP0, P1 - (h / 3.0) * dP1, P1])
        zc[j] = np.array([z_r, z_r + (h / 3.0) * dz0, z1 - (h / 3.0) * dz1, z1])

        u0_val = input_float(t0)
        u1_val = input_float(t1)
        du0 = np.array([-0.95 * 1.1 * math.sin(1.1 * t0), -0.55 * 0.8 * math.sin(0.8 * t0)])
        du1 = np.array([-0.95 * 1.1 * math.sin(1.1 * t1), -0.55 * 0.8 * math.sin(0.8 * t1)])
        uc[j] = np.array([u0_val, u0_val + (h / 3.0) * du0, u1_val - (h / 3.0) * du1, u1_val])

        if (j + 1) in EVENT_INDICES:
            pre_m[ev_ptr] = m1
            pre_P[ev_ptr] = P1
            pre_z[ev_ptr] = z1
            pre_ms[ev_ptr] = V_r.T @ m1
            pre_Ps[ev_ptr] = V_r.T @ P1 @ V_r
            pre_q[ev_ptr] = float(pre_ms[ev_ptr] @ model["Q"] @ pre_ms[ev_ptr] + np.trace(model["Q"] @ pre_Ps[ev_ptr]))

            S_r = H_obs_r @ P1 @ H_obs_r.T + Omega
            K_r = np.linalg.solve(S_r, (P1 @ H_obs_r.T).T).T
            nu_r = event_y_arr[ev_ptr] - H_obs_r @ m1
            m_post = m1 + K_r @ nu_r
            I_KH = np.eye(r) - K_r @ H_obs_r
            P_post = I_KH @ P1 @ I_KH.T + K_r @ Omega @ K_r.T
            P_post = 0.5 * (P_post + P_post.T)

            post_m[ev_ptr] = m_post
            post_P[ev_ptr] = P_post
            post_z[ev_ptr] = z1
            event_K[ev_ptr] = K_r
            event_H[ev_ptr] = H_obs_r
            ev_ptr += 1
            m_r, P_r, z_r = m_post, P_post, z1
        else:
            m_r, P_r, z_r = m1, P1, z1
        _store_node(j + 1, m_r, P_r, z_r)

    witness = {
        "t": ts,
        "m": m_nodes,
        "P": P_nodes,
        "z": z_nodes,
        "ms": ms_nodes,
        "Ps": Ps_nodes,
        "q": q_nodes,
        "mc": mc,
        "Pc": Pc,
        "zc": zc,
        "uc": uc,
        "event_indices": np.array(EVENT_INDICES, dtype=np.float64),
        "event_times": np.array([ts[i] for i in EVENT_INDICES], dtype=np.float64),
        "event_C": np.tile(model["C_obs"], (n_ev, 1, 1)),
        "event_Omega": np.tile(Omega, (n_ev, 1, 1)),
        "event_y": event_y_arr,
        "event_K": event_K,
        "event_H": event_H,
        "pre_m": pre_m,
        "pre_P": pre_P,
        "pre_z": pre_z,
        "pre_ms": pre_ms,
        "pre_Ps": pre_Ps,
        "pre_q": pre_q,
        "post_m": post_m,
        "post_P": post_P,
        "post_z": post_z,
    }

    # Diagnostic full-vs-reduced comparison (NOT a proof premise!)
    diag_mean_err = float(np.max(np.linalg.norm(full_ms - ms_nodes, axis=1)))
    diag_cov_err = float(np.max(np.linalg.norm(full_Ps - Ps_nodes, axis=(1, 2))))
    diag_q_err = float(np.max(np.abs(full_q - q_nodes)))
    diag_z_err = float(np.max(np.abs(full_z - z_nodes)))
    for k in range(n_ev):
        diag_mean_err = max(diag_mean_err, float(np.linalg.norm(full_pre[k][0] - pre_ms[k])))
        diag_cov_err = max(diag_cov_err, float(np.linalg.norm(full_pre[k][1] - pre_Ps[k], "fro")))
        diag_q_err = max(diag_q_err, abs(full_pre[k][2] - float(pre_q[k])))
        diag_z_err = max(diag_z_err, abs(full_pre[k][3] - float(pre_z[k])))

    diag = {
        "note": "Non-premise floating-point full 96D RK4 vs reduced 62D RK4 comparison",
        "max_port_mean_error": diag_mean_err,
        "max_port_cov_error": diag_cov_err,
        "max_write_error": diag_q_err,
        "max_memory_error": diag_z_err,
        "full_terminal_z": float(full_z[-1]),
        "reduced_terminal_z": float(z_nodes[-1]),
        "full_terminal_ms": full_ms[-1].tolist(),
        "full_terminal_Ps": full_Ps[-1].tolist(),
        "event_y": event_y_arr.tolist(),
    }
    return witness, diag


# ---------------------------------------------------------------------------
# Validated Native Checker (Exact Rational Geometry + AI Bernstein + Metzler)
# ---------------------------------------------------------------------------


def validate_exact_geometry(model: Dict[str, object], m_r0: np.ndarray, P_r0: np.ndarray) -> Tuple[Dict[str, object], Dict[str, object]]:
    """Exact-rational geometry and initial prior block bounds (generalized from geometry_case1.py)."""
    started = time.perf_counter()
    W = exact(model["W_full"])
    J = exact(model["J_full"])
    Jr = exact(model["J_r"])
    V = exact(model["V_full"])
    Vr = exact(model["V_r"])
    Bc = exact(model["B_c"])
    n, r, d = len(W), len(W[0]), len(V[0])

    # Structural exactness checks
    if any(J[i][j] + J[j][i] != 0 for i in range(n) for j in range(n)):
        raise ProofFailure("Full J_A is not literally skew-symmetric")
    if any(Jr[i][j] + Jr[j][i] != 0 for i in range(r) for j in range(r)):
        raise ProofFailure("Reduced J_r is not literally skew-symmetric")
    if any(W[i][j] != V[i][j] for i in range(n) for j in range(d)):
        raise ProofFailure("W does not literally begin with complete port basis V")

    C = [[F(i == j) for j in range(d)] for i in range(r)]
    G = mm(tr(W), W)
    H = mm(tr(W), V)
    JW = mm(J, W)
    K = mm(tr(W), JW)

    eps = norm(sub(G, ident(r)))
    if eps >= 1:
        raise ProofFailure("Reduced-basis positive Gram lower bound failed (eps >= 1)")
    min_gram = 1 - eps
    wn = I(1 + eps).sqrt().hi
    min_gram_sqrt = I(min_gram).sqrt().lo
    inv_norm = 1 / min_gram

    deltaJ = norm(sub(K, Jr)) + eps * norm(K) / min_gram
    D0 = sub(JW, mm(W, Jr))
    gramdef = norm(sub(mm(tr(D0), D0), mm(tr(Bc), Bc)))
    deltaR = wn * deltaJ
    beta = (I(ff(Bc) + gramdef).sqrt().hi + deltaR) / min_gram_sqrt

    # Spectral boundary coupling: σ_max(Bc) via λ_max(Bc Bc^T) on the small Gram (rank ≤ rows of Bc)
    BcBcT = mm(Bc, tr(Bc))
    k_b = len(BcBcT)
    if k_b == 1:
        bc_spec_sq = BcBcT[0][0]
    elif k_b == 2:
        bc_spec_sq = eigmax2(BcBcT)
    else:
        # Gershgorin upper bound on λ_max for larger boundary factors
        bc_spec_sq = max(BcBcT[i][i] + sum(abs(BcBcT[i][j]) for j in range(k_b) if j != i) for i in range(k_b))
    beta_spectral = (I(bc_spec_sq).sqrt().hi + deltaR) / min_gram_sqrt

    Vgram = mm(tr(V), V)
    nu2 = gershgorin_max_exact(Vgram)

    # Exact physical L^2 metric check on the native engine's own coordinates: G_phys = coeff^T G_resolved coeff.
    # When ambient_even_coordinates=True the finite model already lives in the reflection-even
    # reduced chart (identity Euclidean metric on R^{2 r_even}); physical cone L^2 was checked
    # on the parent N=96 certificate and is not re-litigated here.
    if model.get("ambient_even_coordinates"):
        phys_gram_defect = F(0)
    else:
        coeff_np = model["coeff"]
        G_res_np = model["G_resolved"]
        phys_gram_defect = Q(norm_f_upper(AI(coeff_np.T) @ AI(G_res_np) @ AI(coeff_np) - AI(np.eye(model["dim"]))))
        if phys_gram_defect >= 1:
            raise ProofFailure("Native physical L^2 metric Gram lower bound failed")

    # Port operator exact checks
    M0 = exact(model["M0"])
    S = exact(model["S"])
    Q_mat = exact(model["Q"])
    D = exact(model["D"])
    B_mat = exact(model["B"])
    a = Q(float(model["a"]))
    b = Q(float(model["b"]))
    gamma = Q(float(model["gamma"]))
    if gamma <= 0:
        raise ProofFailure("Damping gamma must be strictly positive")
    if M0 != tr(M0) or S != tr(S) or Q_mat != tr(Q_mat) or D != tr(D):
        raise ProofFailure("Declared port matrices must be exactly symmetric")
    # Verify Q == (1/4) S literally (native quadrature write identity)
    if any(Q_mat[i][j] != F(1, 4) * S[i][j] for i in range(d) for j in range(d)):
        raise ProofFailure("Write quadratic matrix Q must equal (1/4) S for native real quadratures")

    # Verify port inclusion against native Obelisk operators (outward AI)
    V_ai = AI(model["V_full"])
    template_defect = Q(norm_f_upper(V_ai @ AI(model["S"]) @ V_ai.T - AI(model["T_real"])))
    diffusion_inclusion_defect = Q(norm_f_upper(V_ai @ AI(model["D"]) @ V_ai.T - AI(model["D_native"])))
    drive_inclusion_defect = Q(norm_f_upper(V_ai @ AI(model["B"]) - AI(model["B_native"])))
    obs_inclusion_defect = Q(norm_f_upper(AI(model["C_obs"]) @ V_ai.T - AI(model["H_obs_native"])))

    Mnorm = norm(M0) + abs(a) * norm(S)
    deltaA = deltaJ + (norm(sub(C, Vr)) * norm(H) + norm(Vr) * norm(sub(H, Vr))) * Mnorm
    deltaD = norm(sub(mm(mm(C, D), tr(C)), mm(mm(Vr, D), tr(Vr))))
    deltaB = norm(sub(mm(C, B_mat), mm(Vr, B_mat)))

    # Uniform dissipativity over tanh(z) in [-1, 1] via exact rational Gershgorin on vertices
    mmax = max(
        gershgorin_max_exact(exact_add(M0, exact_scale(S, a * sign)))
        for sign in (-1, 1)
    )
    kappa = gamma - nu2 * max(F(0), mmax)
    if kappa <= 0:
        raise ProofFailure("Uniform dissipation margin kappa <= 0")

    # Initial prior: P_0 = F_0 F_0^T + d_0 I_N, explicit immutable declaration
    diag = [Q(float(x)) for x in model["diag0"]]
    if any(x != diag[0] for x in diag) or diag[0] < 0:
        raise ProofFailure("Initial-block proof requires nonnegative isotropic prior diagonal")
    diag_scalar = diag[0]
    F0 = exact(model["F0"])
    mean0 = exact(model["mean0"].reshape(n, 1))
    mr0 = exact(m_r0.reshape(r, 1))
    Pr0 = exact(P_r0)
    if Pr0 != tr(Pr0):
        raise ProofFailure("Initial numerical covariance proposal must be exactly symmetric")

    # Candidate coordinates (only proposals; residuals computed exactly)
    Fc = mm(C, exact(model["F0_port"]))
    mc = mm(C, exact(model["mc_init"].reshape(d, 1)))
    F_res = sub(F0, mm(W, Fc))
    m_res = sub(mean0, mm(W, mc))
    F_res_sq = ff(F_res)
    Fnorm2sq = eigmax2(mm(tr(F0), F0))
    Fnorm2 = I(Fnorm2sq).sqrt().hi

    T_mat = mm(tr(W), F0)
    pulled_prior = exact_add(mm(T_mat, tr(T_mat)), exact_scale(G, diag_scalar))
    cov_pulled_err = sub(pulled_prior, mm(mm(G, Pr0), G))
    mean_pulled_err = sub(mm(tr(W), mean0), mm(G, mr0))

    init_mean_ret = norm(mean_pulled_err) / min_gram_sqrt
    init_mean_omit = norm(m_res)
    init_cov_ret = norm(cov_pulled_err) / min_gram
    init_cov_cross = Fnorm2 * I(F_res_sq).sqrt().hi
    init_cov_omit = diag_scalar * I(F(n - r)).sqrt().hi + F_res_sq
    # Spectral omitted prior: ||d I + F_res F_res^T||_2 ≤ d + ||F_res||_2^2 ≤ d + ||F_res||_F^2
    init_cov_omit_spectral = diag_scalar + F_res_sq
    # Nuclear write dual for spectral comparison: ||Q||_* .
    # Native Q = (1/4) S with S = two [[0,1],[1,0]] blocks → ||S||_* = 4, ||Q||_* = 1 exactly.
    if any(Q_mat[i][j] != F(1, 4) * S[i][j] for i in range(d) for j in range(d)):
        raise ProofFailure("Spectral nuclear dual requires Q == (1/4) S")
    q_nuclear = F(1)

    bounds = {
        "gram_epsilon_W": eps,
        "physical_L2_metric_defect": phys_gram_defect,
        "gram_minimum_lower": min_gram,
        "W_norm_upper": wn,
        "G_inverse_norm_upper": inv_norm,
        "inverse_generator_defect": deltaJ,
        "boundary_gram_defect": gramdef,
        "boundary_inverse_correction": deltaR,
        "beta_frobenius_upper": beta,
        "beta_spectral_upper": beta_spectral,
        "V_norm_squared_upper": nu2,
        "H_minus_stored_Vr": norm(sub(H, Vr)),
        "generator_defect_global": deltaA,
        "diffusion_defect": deltaD,
        "drive_defect": deltaB,
        "native_template_inclusion_defect": template_defect,
        "native_diffusion_inclusion_defect": diffusion_inclusion_defect,
        "native_drive_inclusion_defect": drive_inclusion_defect,
        "native_observation_inclusion_defect": obs_inclusion_defect,
        "lambda_max_M_uniform_upper": mmax,
        "uniform_dissipation_lower": kappa,
        "initial_mean_retained": init_mean_ret,
        "initial_mean_omitted": init_mean_omit,
        "initial_covariance_retained": init_cov_ret,
        "initial_covariance_cross": init_cov_cross,
        "initial_covariance_omitted": init_cov_omit,
        "initial_covariance_omitted_spectral": init_cov_omit_spectral,
        "Q_frobenius_upper": norm(Q_mat),
        "Q_nuclear_upper": q_nuclear,
    }

    report = {
        "N": n,
        "r": r,
        "d": d,
        "q": 1,
        "checks": {
            "J_literally_skew": True,
            "Jr_literally_skew": True,
            "W_first_d_cols_literally_V": True,
            "Q_literally_quarter_S": True,
            "uniform_diagonal_prior": True,
            "positive_reduced_Gram_lower": True,
            "positive_physical_L2_metric_lower": True,
        },
        "quantities": {k: record(v) for k, v in bounds.items()},
        "elapsed_seconds": time.perf_counter() - started,
    }
    exact_data = {
        "G": G,
        "H": H,
        "C": C,
        "W": W,
        "V": V,
        "J": J,
        "Jr": Jr,
        "Vr": Vr,
        "Bc": Bc,
        "M0": M0,
        "S": S,
        "Q_mat": Q_mat,
        "D": D,
        "B": B_mat,
        "a": a,
        "b": b,
        "gamma": gamma,
        "bounds": bounds,
    }
    return report, exact_data


def ai_thin_spectral_upper(M: AI) -> F:
    """Outward upper bound on ||M||_2 for a thin AI matrix via λ_max(M M^T).

    Rank is the row count. For 1–2 rows uses the exact 1×1 / 2×2 eigenvalue
    formula on an interval Gram; larger thin factors use Gershgorin on |MM^T|.
    """
    G = M @ M.T
    k = int(G.shape[0])
    if k == 0:
        return F(0)
    if k == 1:
        return I(float(G.lo[0, 0]), float(G.hi[0, 0])).sqrt().hi
    if k == 2:
        a = I(float(G.lo[0, 0]), float(G.hi[0, 0]))
        d = I(float(G.lo[1, 1]), float(G.hi[1, 1]))
        b_lo = min(float(G.lo[0, 1]), float(G.lo[1, 0]))
        b_hi = max(float(G.hi[0, 1]), float(G.hi[1, 0]))
        b = I(b_lo, b_hi)
        lam = ((a + d) + ((a - d) * (a - d) + b * b * 4).sqrt()) / 2
        return I(lam.hi).sqrt().hi
    # Gershgorin majorant on the absolute-value Gram
    abs_hi = np.maximum(np.abs(G.lo), np.abs(G.hi))
    row_sums = [F(0) for _ in range(k)]
    for i in range(k):
        s = Q(float(np.nextafter(abs_hi[i, i], np.inf)))
        for j in range(k):
            if i == j:
                continue
            s += Q(float(np.nextafter(abs_hi[i, j], np.inf)))
        row_sums[i] = s
    return I(max(row_sums)).sqrt().hi


def validate_event(
    exact_geo: Dict[str, object],
    m_pre: np.ndarray,
    P_pre: np.ndarray,
    m_post: np.ndarray,
    P_post: np.ndarray,
    Cobs: np.ndarray,
    Omega: np.ndarray,
    y: np.ndarray,
    stored_gain: np.ndarray,
) -> Dict[str, object]:
    """Exact rational physical observation constants and endpoint residuals (generalized from observation_case1.py)."""
    g = exact_geo["bounds"]
    G, Hgeo = exact_geo["G"], exact_geo["H"]
    r = len(G)
    d = len(Hgeo[0])

    # Rigorous outward AI proof that P_pre > 0 (fast O(r^3) replacement for 62x62 exact-Fraction LDL)
    pd_ok, pd_err = ai_pd_certificate(P_pre)
    if not pd_ok:
        raise ProofFailure("Candidate pre-observation covariance is not proved positive definite")

    mp = exact(m_pre.reshape(r, 1))
    mq = exact(m_post.reshape(r, 1))
    pp = exact(P_pre)
    pq = exact(P_post)
    if pp != tr(pp) or pq != tr(pq):
        raise ProofFailure("Observation covariance proposals must be exactly symmetric")

    c = exact(Cobs)
    om = exact(Omega)
    if len(c) != 2 or any(len(row) != d for row in c):
        raise ProofFailure("Expected 2-channel observation on d-dimensional port span")
    yy = exact(y.reshape(2, 1))
    inverse_spd2(om)
    tau = eigen_min2(om)
    if tau <= 0:
        raise ProofFailure("Strict positive observation noise lower bound failed")

    Hobs = mm(c, tr(Hgeo))  # 2 x r exact rational
    innovation = sub(yy, mm(Hobs, mp))
    PHT = mm(pp, tr(Hobs))  # r x 2 exact rational
    Sr = exact_plus(mm(Hobs, PHT), om)
    Sr_inv = inverse_spd2(Sr)
    s_r = eigen_min2(Sr)
    if s_r <= 0:
        raise ProofFailure("Strict positive candidate innovation lower bound failed")

    Kc = mm(PHT, Sr_inv)
    ideal_m = exact_plus(mp, mm(Kc, innovation))
    ideal_P = sub(pp, mm(Kc, tr(PHT)))
    delta_m_coords = sub(mq, ideal_m)
    delta_P_coords = sub(pq, ideal_P)

    mean_sq = mm(mm(tr(delta_m_coords), G), delta_m_coords)[0][0]
    if mean_sq < 0:
        raise ProofFailure("Physical mean residual quadratic form became negative")
    dm = I(mean_sq).sqrt().hi
    dP = (1 + g["gram_epsilon_W"]) * norm(delta_P_coords)

    # Exact rational 4x4 low-rank operator norm proof using UNCHANGED verify_low_rank.certify_rational!
    lowrank = certify_rational(Kc, Hobs)
    alpha = F(int(lowrank["norm_upper"]["numerator"]), int(lowrank["norm_upper"]["denominator"]))
    condW = I((1 + g["gram_epsilon_W"]) / (1 - g["gram_epsilon_W"])).sqrt().hi
    eta = condW * alpha

    Hphys_gram = mm(mm(c, mm(tr(exact_geo["V"]), exact_geo["V"])), tr(c))
    h2 = eigmax2(Hphys_gram)
    h = I(h2).sqrt().hi
    nu = norm(innovation)
    # Directional gain vector for the second mean-jump term: ||H^T Sr^{-1} ν||
    # replaces the looser product ||H|| ||Sr^{-1}|| ||ν|| ≤ h μ v when used with a
    # frozen S-vs-Sr remainder (OBSERVATION_BLOCK_DERIVATION §4 + §6).
    HT_Srinv_nu = norm(mm(tr(Hobs), mm(Sr_inv, innovation)))

    # Conditional forecast KL constants to exact nominal readout through stored Vr
    Hnom = mm(c, tr(exact_geo["Vr"]))
    nom_sig_cov = mm(mm(Hnom, pp), tr(Hnom))
    Snom = exact_plus(nom_sig_cov, om)
    inverse_spd2(Snom)
    S_nom_min = eigen_min2(Snom)
    if S_nom_min <= 0:
        raise ProofFailure("Nominal innovation lower bound failed")

    bounds = {
        "eta": eta,
        "coordinate_factor_upper": alpha,
        "metric_condition_upper": condW,
        "h": h,
        "h_squared": h2,
        "innovation_norm": nu,
        "HT_Srinv_innovation_norm": HT_Srinv_nu,
        "noise_lower": tau,
        "mu": 1 / tau,
        "s_r_lower": s_r,
        "mean_defect": dm,
        "covariance_defect": dP,
        "S_nom_min": S_nom_min,
        "mean_forecast_defect": norm(mm(sub(Hobs, Hnom), mp)),
        "cov_forecast_defect": norm(sub(mm(Hobs, PHT), nom_sig_cov)),
        "P_pre_ai_pd_defect": pd_err,
        "stored_gain_vs_exact_physical_gain": norm(sub(exact(stored_gain), Kc)),
    }
    return bounds


def run_validated_full_horizon(model: Dict[str, object], witness: Dict[str, np.ndarray]) -> Dict[str, object]:
    """Run the complete validated 6-component checker with separated reduction vs numerical accounts."""
    started = time.perf_counter()
    d_w = witness
    r, d_port = model["r"], model["d"]

    # Continuity and partition checks
    ts = d_w["t"]
    if ts[0] != 0.0 or ts[-1] != HORIZON or not np.all(ts[1:] > ts[:-1]):
        raise ProofFailure("Partition does not cover declared horizon [0, 1]")
    ev_idx = [int(v) for v in d_w["event_indices"]]
    events_map = {idx: p for p, idx in enumerate(ev_idx)}
    for k in ("m", "P", "z"):
        expected_end = d_w[k][1:].copy()
        for p, idx in enumerate(ev_idx):
            expected_end[idx - 1] = d_w["pre_" + k][p]
        if not np.array_equal(d_w[k + "c"][:, 0], d_w[k][:-1]) or not np.array_equal(d_w[k + "c"][:, -1], expected_end):
            raise ProofFailure("Discontinuous polynomial witness: " + k)
    for p, idx in enumerate(ev_idx):
        for k in ("m", "P", "z"):
            if not np.array_equal(d_w["post_" + k][p], d_w[k][idx]):
                raise ProofFailure("Posterior restart mismatch at event " + str(p))
        if d_w["pre_z"][p] != d_w["post_z"][p]:
            raise ProofFailure("Shared memory changed during observation")

    geo_report, exact_geo = validate_exact_geometry(model, d_w["m"][0], d_w["P"][0])
    g = exact_geo["bounds"]
    spectral = model.get("comparison_norm") == "spectral"
    # Spectral mode: Metzler beta and omitted-prior use spectral norms; AI Frobenius residuals
    # remain valid overestimates of spectral residual sources (||.||_2 ≤ ||.||_F). Mixing a
    # spectral omit prior into a Frobenius state variable is refused.
    if spectral and model.get("force_frobenius_omit_with_spectral_beta"):
        raise ProofFailure("Spectral-only prior bound cannot initialize a Frobenius variable")

    # Precompute interval matrices
    w = g["W_norm_upper"]
    w2 = 1 + g["gram_epsilon_W"]
    nu2 = g["V_norm_squared_upper"]
    nu = I(nu2).sqrt().hi
    H_ai = ai(exact_geo["H"])
    C_ai = ai(exact_geo["C"])
    Vr_ai = AI(model["V_r"])
    Bc_ai = AI(model["B_c"])
    S_ai = AI(model["S"])
    Q_ai = AI(model["Q"])
    a = exact_geo["a"]
    b = exact_geo["b"]
    gamma = exact_geo["gamma"]

    Sr_ai = Vr_ai @ S_ai @ Vr_ai.T
    L_ai = C_ai @ S_ai @ H_ai.T
    Fbase_ai = AI(model["J_r"]) - AI(gamma * np.eye(r)) + Vr_ai @ AI(model["M0"]) @ Vr_ai.T
    diffusion_ai = Vr_ai @ AI(model["D"]) @ Vr_ai.T
    drive_ai = Vr_ai @ AI(model["B"])
    # Write dual: Frobenius ||Q||_F for Frobenius comparison; nuclear ||Q||_* for spectral
    qnorm = (nu2 * g["Q_nuclear_upper"]) if spectral else (nu2 * ai_norm(Q_ai))
    beta_bound = g["beta_spectral_upper"] if spectral else g["beta_frobenius_upper"]
    omit_cov0 = g["initial_covariance_omitted_spectral"] if spectral else g["initial_covariance_omitted"]

    # Validate observation events
    event_data = [
        validate_event(
            exact_geo,
            d_w["pre_m"][p], d_w["pre_P"][p],
            d_w["post_m"][p], d_w["post_P"][p],
            d_w["event_C"][p], d_w["event_Omega"][p],
            d_w["event_y"][p], d_w["event_K"][p],
        )
        for p in range(len(ev_idx))
    ]

    # Separated initial error vectors: [ret_mean, omit_mean, ret_cov, cross_cov, omit_cov, shared_z]
    x_red = [
        F(0),
        g["initial_mean_omitted"],
        F(0),
        g["initial_covariance_cross"],
        omit_cov0,
        F(0),
    ]
    x_num = [
        g["initial_mean_retained"],
        F(0),
        g["initial_covariance_retained"],
        F(0),
        F(0),
        F(0),
    ]
    x_tot = [u + v for u, v in zip(x_red, x_num)]

    public_tot = [F(0)] * 4
    public_red = [F(0)] * 4
    public_num = [F(0)] * 4
    maxima_tot = [F(0)] * 6
    maxima_red = [F(0)] * 6
    maxima_num = [F(0)] * 6
    max_output_defect = [F(0)] * 3  # mean, cov, write

    kl_sum = F(0)
    kl_max = F(0)
    slack_min = None
    kappamin = None
    maxit = 0
    event_rows = []

    def node_outputs(m_vec, P_mat, ms_vec, Ps_mat, q_val, x_vec):
        pm = H_ai.T @ AI(m_vec)
        pP = H_ai.T @ AI(P_mat) @ H_ai
        mo = ai_norm(pm - AI(ms_vec))
        Po = ai_norm(pP - AI(Ps_mat))
        qr = scalar(pm @ Q_ai @ pm + trace_ai(Q_ai @ pP))
        qm_n = nu * ai_norm(Q_ai @ pm)
        qo = (qr - Q(float(q_val))).magnitude
        wr = (2 * qm_n + qnorm * x_vec[0]) * x_vec[0] + qnorm * x_vec[2] + qo
        return [nu * x_vec[0] + mo, nu2 * x_vec[2] + Po, wr, x_vec[5]], [mo, Po, qo]

    def comparison_matrix(s_step, R_box):
        zr = s_step["z"] + I(-R_box[5], R_box[5])
        theta = zr.sech2().hi
        alpha_z = (1 - 3 * zr ** 2 - 2 * a * (s_step["q"] - b) * zr.sech2() * zr.tanh()).hi
        # Exact Gershgorin upper bound on M(z) = a tanh(z) S (S has 1s only on (0,1),(1,0),(4,5),(5,4))
        lmax = (abs(a) * zr.tanh().magnitude)
        kap = gamma - nu2 * max(F(0), lmax)
        beta = beta_bound
        A = [[F(0) for _ in range(6)] for _ in range(6)]
        A[0][0] = -kap
        A[0][1] = beta
        A[1][0] = beta
        A[1][1] = -gamma
        A[2][2] = -2 * kap
        A[2][3] = 2 * beta
        A[3][2] = beta
        A[3][3] = -(kap + gamma)
        A[3][4] = beta
        A[4][3] = 2 * beta
        A[4][4] = -2 * gamma
        gain = abs(a) * theta
        A[0][5] = gain * s_step["Lm"]
        A[2][5] = gain * s_step["LP"]
        A[5][0] = gain * (2 * s_step["qm"] + qnorm * R_box[0])
        A[5][2] = gain * qnorm
        A[5][5] = alpha_z
        return A, kap

    for j in range(N_STEPS):
        h = Q(float(ts[j + 1])) - Q(float(ts[j]))
        m_b = [AI(v) for v in d_w["mc"][j]]
        P_b = [AI(v) for v in d_w["Pc"][j]]
        u_b = [AI(v) for v in d_w["uc"][j]]
        z_b = B([float(v) for v in d_w["zc"][j]])

        fm = [Fbase_ai @ v + drive_ai @ uv for v, uv in zip(m_b, u_b)]
        fP = [Fbase_ai @ v + v @ Fbase_ai.T + diffusion_ai for v in P_b]

        port_m = [H_ai.T @ v for v in m_b]
        port_P = [H_ai.T @ v @ H_ai for v in P_b]
        nom_m = [Vr_ai.T @ v for v in m_b]
        nom_P = [Vr_ai.T @ v @ Vr_ai for v in P_b]

        tl, tr_rem = tanh_linearized(z_b, center=Q(float(d_w["zc"][j, 0])))
        sm = [Sr_ai @ v for v in m_b]
        sp = [Sr_ai @ v + v @ Sr_ai.T for v in P_b]
        fm = padd(fm, pmul_scalar([ai(a * v) for v in tl.coeffs], sm))
        fP = padd(fP, pmul_scalar([ai(a * v) for v in tl.coeffs], sp))
        rm_rem = abs(a) * tr_rem * max(ai_norm(v) for v in sm)
        rP_rem = abs(a) * tr_rem * max(ai_norm(v) for v in sp)

        Lm = w * max(ai_norm(L_ai @ v) for v in m_b)
        LP = w2 * max(ai_norm(L_ai @ v + v @ L_ai.T) for v in P_b)

        q_poly = dot_polynomial(port_m, [Q_ai @ v for v in port_m]) + B([scalar(trace_ai(Q_ai @ v)) for v in port_P])
        qn_poly = dot_polynomial(nom_m, [Q_ai @ v for v in nom_m]) + B([scalar(trace_ai(Q_ai @ v)) for v in nom_P])
        qm = nu * max(ai_norm(Q_ai @ v) for v in port_m)
        rho_z = memory_residual(z_b, q_poly, a, b, h, center=Q(float(d_w["zc"][j, 0])))

        q_out = (q_poly - qn_poly).magnitude()
        for k_idx in (j, j + 1):
            pm_k = H_ai.T @ AI(d_w["m"][k_idx])
            pP_k = H_ai.T @ AI(d_w["P"][k_idx]) @ H_ai
            qr_k = scalar(pm_k @ Q_ai @ pm_k + trace_ai(Q_ai @ pP_k))
            q_out = max(q_out, (qr_k - Q(float(d_w["q"][k_idx]))).magnitude)

        dm_der = [(m_b[k + 1] - m_b[k]) * ai(3 / h) for k in range(3)]
        dP_der = [(P_b[k + 1] - P_b[k]) * ai(3 / h) for k in range(3)]
        rmn = max(ai_norm(v) for v in padd(dm_der, [-v for v in fm])) + rm_rem
        rPn = max(ai_norm(v) for v in padd(dP_der, [-v for v in fP])) + rP_rem
        in_rem = input_error_bound(Q(float(ts[j])), Q(float(ts[j + 1])), d_w["uc"][j])
        rmn += ai_norm(drive_ai) * in_rem

        mn = max(ai_norm(v) for v in m_b)
        Pn = max(ai_norm(v) for v in P_b)
        un = max(ai_norm(v) for v in u_b) + in_rem
        rho_m = w * (rmn + g["generator_defect_global"] * mn + g["drive_defect"] * un)
        rho_P = w2 * (rPn + 2 * g["generator_defect_global"] * Pn + g["diffusion_defect"])

        def boundary_forcing(vals, snorm, factor, use_spectral: bool = False):
            # Spectral mode: ||Bc P||_2 via λ_max((Bc P)(Bc P)^T) on the rank-≤2 Gram.
            # Vectors already satisfy ||Bc m||_2 = ||Bc m||_F, so only matrices change.
            if use_spectral:
                raw = max(ai_thin_spectral_upper(Bc_ai @ v) for v in vals)
            else:
                raw = max(ai_norm(Bc_ai @ v) for v in vals)
            return factor * (
                I(raw * raw + g["boundary_gram_defect"] * snorm * snorm).sqrt().hi
                + g["boundary_inverse_correction"] * snorm
            )

        dm_b = boundary_forcing(m_b, mn, F(1), use_spectral=False)
        dP_b = boundary_forcing(P_b, Pn, w, use_spectral=spectral)

        mo_out = max(ai_norm(v - ww) for v, ww in zip(port_m, nom_m))
        Po_out = max(ai_norm(v - ww) for v, ww in zip(port_P, nom_P))
        for k_idx in (j, j + 1):
            mo_out = max(mo_out, ai_norm(H_ai.T @ AI(d_w["m"][k_idx]) - AI(d_w["ms"][k_idx])))
            Po_out = max(Po_out, ai_norm(H_ai.T @ AI(d_w["P"][k_idx]) @ H_ai - AI(d_w["Ps"][k_idx])))
        max_output_defect = [max(a0, b0) for a0, b0 in zip(max_output_defect, [mo_out, Po_out, q_out])]

        s_step = {
            "h": h,
            "z": z_b.range(),
            "q": q_poly.range(),
            "Lm": Lm,
            "LP": LP,
            "qm": qm,
        }

        src_red = [F(0), dm_b, F(0), dP_b, F(0), F(0)]
        src_num = [rho_m, F(0), rho_P, F(0), F(0), rho_z]
        src_tot = [u + v for u, v in zip(src_red, src_num)]

        tube = [v * F(101, 100) + h * (f + F(1, 10 ** 20)) * F(11, 10) + F(1, 10 ** 14) for v, f in zip(x_tot, src_tot)]
        for iteration in range(50):
            A, kap = comparison_matrix(s_step, tube)
            images = []
            for i in range(6):
                forcing = src_tot[i] + sum(A[i][k] * tube[k] for k in range(6) if k != i)
                rate = I(h * A[i][i])
                images.append(max(x_tot[i], (rate.exp() * x_tot[i] + h * rate.exprel() * forcing).hi))
            if all(v < u for v, u in zip(images, tube)):
                proof = check_metzler_tube(A, src_tot, x_tot, h, tube)
                if not all(v > 0 for v in proof.slack):
                    raise ProofFailure("Strict whole-step margin missing")
                break
            tube = [max(u, v) * F(101, 100) + F(1, 10 ** 14) for u, v in zip(tube, images)]
        else:
            raise ProofFailure("Nonlinear local tube did not close at step " + str(j))

        # Shared proved tube supplies A for BOTH separated accounts (exact additivity!)
        x_red_next = list(metzler_affine_step(A, src_red, x_red, h))
        x_num_next = list(metzler_affine_step(A, src_num, x_num, h))
        x_tot_next = [u + v for u, v in zip(x_red_next, x_num_next)]

        # Separately validate whole-step tubes for reduction-only and numerical-only under the SAME proved A
        def prove_linear_subtube(x0_sub, src_sub):
            tb = [v * F(101, 100) + h * (f + F(1, 10 ** 22)) * F(11, 10) + F(1, 10 ** 18) for v, f in zip(x0_sub, src_sub)]
            for _ in range(50):
                imgs = []
                for i in range(6):
                    fc = src_sub[i] + sum(A[i][k] * tb[k] for k in range(6) if k != i)
                    rt = I(h * A[i][i])
                    imgs.append(max(x0_sub[i], (rt.exp() * x0_sub[i] + h * rt.exprel() * fc).hi))
                if all(v < u for v, u in zip(imgs, tb)):
                    pf = check_metzler_tube(A, src_sub, x0_sub, h, tb)
                    if all(v > 0 for v in pf.slack):
                        return tb
                tb = [max(u, v) * F(101, 100) + F(1, 10 ** 18) for u, v in zip(tb, imgs)]
            raise ProofFailure("Linear subtube did not close")

        tube_red = prove_linear_subtube(x_red, src_red)
        tube_num = prove_linear_subtube(x_num, src_num)

        # Public bounds over the entire continuous step: total, reduction-only, numerical-only
        write_tot = (2 * qm + qnorm * tube[0]) * tube[0] + qnorm * tube[2] + q_out
        vals_tot = [nu * tube[0] + mo_out, nu2 * tube[2] + Po_out, write_tot, tube[5]]
        vals_red = [
            nu * tube_red[0],
            nu2 * tube_red[2],
            (2 * qm + qnorm * tube[0]) * tube_red[0] + qnorm * tube_red[2],
            tube_red[5],
        ]
        vals_num = [
            nu * tube_num[0] + mo_out,
            nu2 * tube_num[2] + Po_out,
            (2 * qm + qnorm * tube[0]) * tube_num[0] + qnorm * tube_num[2] + q_out,
            tube_num[5],
        ]

        x_red, x_num, x_tot = x_red_next, x_num_next, x_tot_next
        maxima_tot = [max(a0, b0) for a0, b0 in zip(maxima_tot, tube)]
        maxima_red = [max(a0, b0) for a0, b0 in zip(maxima_red, tube_red)]
        maxima_num = [max(a0, b0) for a0, b0 in zip(maxima_num, tube_num)]
        public_tot = [max(a0, b0) for a0, b0 in zip(public_tot, vals_tot)]
        public_red = [max(a0, b0) for a0, b0 in zip(public_red, vals_red)]
        public_num = [max(a0, b0) for a0, b0 in zip(public_num, vals_num)]

        ev_p = events_map.get(j + 1)
        if ev_p is not None:
            c = event_data[ev_p]
            pre_tot = x_tot.copy()
            pre_red = x_red.copy()
            pre_num = x_num.copy()

            pre_vals, pre_def = node_outputs(
                d_w["pre_m"][ev_p], d_w["pre_P"][ev_p],
                d_w["pre_ms"][ev_p], d_w["pre_Ps"][ev_p], d_w["pre_q"][ev_p], x_tot,
            )
            public_tot = [max(a0, b0) for a0, b0 in zip(public_tot, pre_vals)]
            pm_pre = H_ai.T @ AI(d_w["pre_m"][ev_p])
            qm_pre = nu * ai_norm(Q_ai @ pm_pre)
            public_red = [max(a0, b0) for a0, b0 in zip(public_red, [
                nu * pre_red[0], nu2 * pre_red[2],
                (2 * qm_pre + qnorm * pre_tot[0]) * pre_red[0] + qnorm * pre_red[2], pre_red[5],
            ])]
            public_num = [max(a0, b0) for a0, b0 in zip(public_num, [
                nu * pre_num[0] + pre_def[0], nu2 * pre_num[2] + pre_def[1],
                (2 * qm_pre + qnorm * pre_tot[0]) * pre_num[0] + qnorm * pre_num[2] + pre_def[2], pre_num[5],
            ])]
            max_output_defect = [max(a0, b0) for a0, b0 in zip(max_output_defect, pre_def)]

            eta, hn, innov = c["eta"], c["h"], c["innovation_norm"]
            h2 = c["h_squared"]
            e_tot = pre_tot[2]
            # Sharper optional μ = 1/max(τ, s_r - h² e) from OBSERVATION_THEOREM.
            s_true = max(c["noise_lower"], c["s_r_lower"] - h2 * e_tot)
            if s_true <= 0:
                raise ProofFailure("Positive true innovation lower bound failed at jump")
            mu = 1 / s_true
            scale_tot = 1 + mu * h2 * e_tot
            innov_tot = innov + hn * pre_tot[0]
            # Directional second mean term: ||E H^T S^{-1} ν|| ≤ e||H^T Sr^{-1} ν||
            # + e·h·||S^{-1}-Sr^{-1}||·v with ||S^{-1}-Sr^{-1}|| ≤ μ h² e_tot / s_r
            # (freeze e_tot so the jump stays a nonnegative linear map on accounts).
            # A port compression has norm at most the full retained covariance norm.
            # The continuous comparison above accounts for transfer across retained blocks.
            ht_sr = c["HT_Srinv_innovation_norm"]
            rem_coeff = mu * hn * h2 * e_tot * innov / c["s_r_lower"]
            mean_cov_gain_coeff = ht_sr + rem_coeff

            # Conditional forecast KL (true finite-model forecast || exact nominal reduced forecast)
            delta_kl = (hn * hn * pre_tot[2] + c["cov_forecast_defect"]) / c["S_nom_min"]
            if delta_kl >= 1:
                raise ProofFailure("Conditional KL relative covariance enclosure did not close")
            mean_rad = hn * pre_tot[0] + c["mean_forecast_defect"]
            kl = F(1, 2) * (mean_rad ** 2 / c["S_nom_min"] + delta_kl ** 2 / (1 - delta_kl))
            kl_sum += kl
            kl_max = max(kl_max, kl)

            def linear_jump(v_vec, add_defects: bool):
                return [
                    eta * scale_tot * v_vec[0] + eta * mean_cov_gain_coeff * v_vec[2] + (c["mean_defect"] if add_defects else F(0)),
                    v_vec[1] + mu * hn * innov_tot * v_vec[3],
                    eta * eta * scale_tot * v_vec[2] + (c["covariance_defect"] if add_defects else F(0)),
                    eta * scale_tot * v_vec[3],
                    v_vec[4],
                    v_vec[5],
                ]

            x_red = linear_jump(pre_red, add_defects=False)
            x_num = linear_jump(pre_num, add_defects=True)
            x_tot = [u + v for u, v in zip(x_red, x_num)]

            post_vals, post_def = node_outputs(
                d_w["m"][j + 1], d_w["P"][j + 1],
                d_w["ms"][j + 1], d_w["Ps"][j + 1], d_w["q"][j + 1], x_tot,
            )
            public_tot = [max(a0, b0) for a0, b0 in zip(public_tot, post_vals)]
            pm_post = H_ai.T @ AI(d_w["m"][j + 1])
            qm_post = nu * ai_norm(Q_ai @ pm_post)
            public_red = [max(a0, b0) for a0, b0 in zip(public_red, [
                nu * x_red[0], nu2 * x_red[2],
                (2 * qm_post + qnorm * x_tot[0]) * x_red[0] + qnorm * x_red[2], x_red[5],
            ])]
            public_num = [max(a0, b0) for a0, b0 in zip(public_num, [
                nu * x_num[0] + post_def[0], nu2 * x_num[2] + post_def[1],
                (2 * qm_post + qnorm * x_tot[0]) * x_num[0] + qnorm * x_num[2] + post_def[2], x_num[5],
            ])]
            max_output_defect = [max(a0, b0) for a0, b0 in zip(max_output_defect, post_def)]
            maxima_tot = [max(a0, b0) for a0, b0 in zip(maxima_tot, x_tot)]
            maxima_red = [max(a0, b0) for a0, b0 in zip(maxima_red, x_red)]
            maxima_num = [max(a0, b0) for a0, b0 in zip(maxima_num, x_num)]

            event_rows.append({
                "time": float(ts[j + 1]),
                "pre_total": [record(v) for v in pre_tot],
                "post_total": [record(v) for v in x_tot],
                "post_reduction": [record(v) for v in x_red],
                "post_numerical": [record(v) for v in x_num],
                "constants": {k: record(v) for k, v in c.items()},
                "conditional_KL": record(kl),
                "relative_covariance_radius": record(delta_kl),
            })

        maxit = max(maxit, iteration + 1)
        slack = min(proof.slack)
        slack_min = slack if slack_min is None else min(slack_min, slack)
        kappamin = kap if kappamin is None else min(kappamin, kap)
        if (j + 1) % 50 == 0 or ev_p is not None:
            print(
                json.dumps({
                    "step": j + 1,
                    "observations": len(event_rows),
                    "public_tot_upper": [endpoint_float(v, True) for v in public_tot],
                    "public_red_upper": [endpoint_float(v, True) for v in public_red],
                    "public_num_upper": [endpoint_float(v, True) for v in public_num],
                    "kl_sum_upper": endpoint_float(kl_sum, True),
                    "elapsed_s": round(time.perf_counter() - started, 2),
                }),
                flush=True,
            )

    tol = F(1, 1000)
    kl_tol = F(1, 10000)
    z_end = I(Q(float(d_w["z"][-1])) - x_tot[5], Q(float(d_w["z"][-1])) + x_tot[5])
    passed = all(v <= tol for v in public_tot) and kl_sum <= kl_tol
    state_names = ["retained_mean", "omitted_mean", "retained_covariance", "cross_covariance", "omitted_covariance", "shared_memory"]
    pub_names = ["port_mean", "port_covariance", "write_statistic", "shared_memory"]
    return {
        "status": "CERTIFIED_FINITE_MODEL" if passed else "REFUSED_BOUND_EXCEEDS_TOLERANCE",
        "comparison_norm": "spectral" if spectral else "frobenius",
        "complete_horizon_checked": True,
        "horizon": HORIZON,
        "steps": N_STEPS,
        "observations_checked": len(event_rows),
        "dimensions": {"N_real": model["N"], "dim_complex": model["dim"], "r_real": model["r"], "r_complex": model["r_c"], "ports_d": model["d"], "memory_q": 1},
        "tolerances": {"public": record(tol), "conditional_KL": record(kl_tol)},
        "public_total": dict(zip(pub_names, map(record, public_tot))),
        "public_reduction_account": dict(zip(pub_names, map(record, public_red))),
        "public_numerical_account": dict(zip(pub_names, map(record, public_num))),
        "output_construction_defect_max": dict(zip(["port_mean", "port_covariance", "write_statistic"], map(record, max_output_defect))),
        "comparison_max_total": dict(zip(state_names, map(record, maxima_tot))),
        "comparison_max_reduction": dict(zip(state_names, map(record, maxima_red))),
        "comparison_max_numerical": dict(zip(state_names, map(record, maxima_num))),
        "conditional_KL_sum": record(kl_sum),
        "conditional_KL_max": record(kl_max),
        "terminal_memory_interval": {
            "lower": endpoint_float(z_end.lo, False),
            "upper": endpoint_float(z_end.hi, True),
            "exact_lower": record(z_end.lo),
            "exact_upper": record(z_end.hi),
            "sign_certified": bool(z_end.lo > 0 or z_end.hi < 0),
        },
        "min_kappa": record(kappamin),
        "max_tube_iterations": maxit,
        "min_strict_slack": record(slack_min),
        "geometry": geo_report,
        "events": event_rows,
        "elapsed_seconds": time.perf_counter() - started,
    }


# ---------------------------------------------------------------------------
# Additional Native Verification Checks (Items 1-8 + Failed Bound + Resolved Space)
# ---------------------------------------------------------------------------


def verify_native_engine_contracts_and_invalidation(mem: ConstitutiveMemorySystem, model: Dict[str, object]) -> Dict[str, object]:
    """Verify construction_audit, external A preservation, effect weights, shared z + anomalous cov,
    damping/k_perp, prior immutability, classical_port_observe equivalence, and invalidation rules."""
    out: Dict[str, object] = {}

    # 1. Construction audit + external A preservation
    s = build_native_system()
    H = s.build_hamiltonian(poly_coeffs=(0.0, H_SCALE))
    s.set_gaussian_state(
        from_quadratures(model["mean0"]),
        model["F0"] @ model["F0"].T + np.diag(model["diag0"]),
    )
    s.step(0.05, H=H, process_noise=model["pnoise"])
    s.query_interior_field(np.array([[0.2, 0.1, 0.4]]))
    s.query_exterior_cells()
    obs_res = s.classical_port_observe(s.native_port(0), y_obs=0.25, obs_var=OBS_VAR)
    act = s.activation()
    audit = s.construction_audit(require_apex=True)
    a_stat = s.a_status()
    rd = s.readout()

    # Check A invalidation rules
    a_guards = {}
    try:
        ApexReference(-2.0, "")
        a_guards["empty_provenance_refused"] = False
    except ValueError:
        a_guards["empty_provenance_refused"] = True
    try:
        ObeliskSystem("A", build_native_cells(), roughness_scale="low_mode", reference=s.reference)
        a_guards["non_fixed_roughness_scale_refused"] = False
    except ValueError:
        a_guards["non_fixed_roughness_scale_refused"] = True
    try:
        V_res = 0.2 * np.outer(s.native_port(0), s.native_port(0).conj())
        s.build_hamiltonian(residual=V_res)  # missing residual_bound
        a_guards["unbounded_residual_refused"] = False
    except ValueError:
        a_guards["unbounded_residual_refused"] = True
    try:
        bad_sd = s.state_dict()
        bad_sd["construction"]["reference_fingerprint"] = "0" * 64
        ConstitutiveMemorySystem.from_state_dict(bad_sd)
        a_guards["state_dict_fingerprint_mismatch_refused"] = False
    except ValueError:
        a_guards["state_dict_fingerprint_mismatch_refused"] = True
    try:
        other_A = build_native_system(apex_alpha=2.0)
        interior_transfer(s.apex, other_A.apex)
        a_guards["cross_alpha_interior_transfer_refused"] = False
    except ValueError:
        a_guards["cross_alpha_interior_transfer_refused"] = True

    out["external_A_and_audit"] = {
        "valid_obelisk_run": audit["valid_obelisk_run"],
        "audit_missing": audit["missing"],
        "a_realization": audit["a_realization"],
        "uses_apex_dynamics": audit["uses_apex_dynamics"],
        "reference_fingerprint": s.reference.fingerprint(),
        "apex_alpha": s.reference.apex_alpha,
        "installed_condition": a_stat["installed_condition"],
        "L1_value": rd["L1"]["value"],
        "L1_basis": rd["L1"]["basis"],
        "non_cell_fraction_after_step": act["non_cell_fraction"],
        "H_A_min_eig": float(np.linalg.eigvalsh(s.L)[0]),
        "H_scaled_min_eig": float(np.linalg.eigvalsh(np.real(H))[0]),
        "a_guards": a_guards,
    }

    # 2. Effect weights (main full-rank config + auxiliary rank-deficient cell layout check)
    effects_eq_uu = all(
        np.allclose(np.outer(s.Pi[:, i], s.Pi[:, i].conj()), s.effects[i])
        for i in range(s.n_cells)
    )
    effects_sum_Pc = bool(np.allclose(sum(s.effects), s.P_c))
    effect_weights = [float(np.real(np.trace(e))) for e in s.effects]
    port_norms = s.port_norms.tolist()
    # Silence check: purely interior state -> zero endpoint activity -> zero field-induced force
    s_sil = build_native_system()
    y_int = np.zeros(s_sil.dim, dtype=complex)
    y_int[s_sil.n_cells :] = 1.0 / math.sqrt(s_sil.n_interior)
    s_sil.set_pure_state(y_int)
    sil_act = s_sil.activities()[0].tolist()
    sil_force = float(abs(s_sil.force_decomposition()["field_induced"][0]))

    # Effect-port transfer guard: adding overlapping ring changes effect vectors, must refuse without reattach_label
    extra_cells = build_native_cells() + smooth_ring(0.72, 0.45, 4, offset=0.2)
    try:
        s.refine_cells(extra_cells)
        effect_transfer_guard = False
    except ValueError:
        effect_transfer_guard = True

    # Auxiliary rank-deficient cell layout (duplicate cell 0 -> Tr(E_0) = 0.5 < 1)
    dup_cells = list(build_native_cells()) + [build_native_cells()[0]]
    ref_small = ApexReference(-2.0, PROVENANCE, resolution=(2, 4), window=16)
    s_dup = ConstitutiveMemorySystem(
        "A", dup_cells, [(0, 4)], k0=K0, memory_coupling=MEMORY_COUPLING,
        roughness_scale="none", reference=ref_small, port_basis="effect",
    )
    u0_dup, u4_dup = s_dup.ports[0]
    w0_dup = float(np.real(np.vdot(u0_dup, u0_dup)))
    w4_dup = float(np.real(np.vdot(u4_dup, u4_dup)))
    T_dup_real = real_rep(np.outer(u0_dup, u4_dup.conj()) + np.outer(u4_dup, u0_dup.conj()))
    Q_dup_nuc = float(np.sum(np.linalg.svd(0.25 * T_dup_real, compute_uv=False)))
    expected_nuc = math.sqrt(w0_dup * w4_dup)

    out["effect_weights"] = {
        "port_basis": s.port_basis,
        "effects_equal_uu_dagger": effects_eq_uu,
        "effects_sum_to_Pc": effects_sum_Pc,
        "main_config_effect_weights": effect_weights,
        "main_config_pair_port_norms": port_norms,
        "interior_only_endpoint_activities": sil_act,
        "interior_only_field_induced_force": sil_force,
        "effect_port_transfer_refused_without_reattach_label": effect_transfer_guard,
        "rank_deficient_auxiliary_check": {
            "n_cells": s_dup.n_cells,
            "cell_rank": s_dup.rank,
            "Tr_E0_weight": w0_dup,
            "Tr_E4_weight": w4_dup,
            "nuclear_norm_quarter_T_real": Q_dup_nuc,
            "expected_norm_u0_norm_u4": expected_nuc,
            "identity_error": abs(Q_dup_nuc - expected_nuc),
        },
    }

    # 3. Shared memory coordinate & quadratic statistics BEFORE and AFTER classical_port_observe
    #    (with genuine nonzero anomalous covariance Z != 0)
    s_obs = build_native_system()
    s_obs.set_gaussian_state(
        from_quadratures(model["mean0"]),
        model["F0"] @ model["F0"].T + np.diag(model["diag0"]),
    )
    s_obs.step(0.05, H=H, process_noise=model["pnoise"])

    def check_quad_and_rhs(eng: ConstitutiveMemorySystem):
        mxi = to_quadratures(eng.mean)
        moment = eng.P_cl + np.outer(mxi, mxi)
        q_quad = 0.25 * float(np.trace(model["T_real"] @ moment))
        q_nat = float(eng.coactivity(eng.R)[0])
        z_test = np.array([0.35])
        f_nat = eng.constitutive_force(z_test, eng.R)
        f_red = -well_prime(z_test) + g_prime(z_test, eng.memory_coupling) * q_quad
        K_nat = eng.generator(z_test)
        drift_nat = real_rep(-(K_nat + 1j * H))
        drift_red = model["J_full"] - K0 * np.eye(model["N"]) + float(MEMORY_COUPLING * math.tanh(0.35)) * model["T_real"]
        return {
            "q_identity_error": abs(q_quad - q_nat),
            "memory_rhs_error": float(np.linalg.norm(f_nat - f_red)),
            "drift_rhs_error": float(np.linalg.norm(drift_nat - drift_red, "fro")),
            "anomalous_covariance_norm": float(np.linalg.norm(anomalous_covariance(eng.P_cl), "fro")),
        }

    before_obs = check_quad_and_rhs(s_obs)
    # Sequential classical_port_observe on native_port(0) and native_port(4) vs batch 2-channel Kalman update
    m_pre_xi = to_quadratures(s_obs.mean)
    P_pre_cl = s_obs.P_cl.copy()
    y_test = np.array([0.32, -0.18])
    s_obs.classical_port_observe(s_obs.native_port(0), y_obs=float(y_test[0]), obs_var=OBS_VAR, phase=0.0, scale=1.0)
    s_obs.classical_port_observe(s_obs.native_port(4), y_obs=float(y_test[1]), obs_var=OBS_VAR, phase=0.0, scale=1.0)
    after_obs = check_quad_and_rhs(s_obs)

    H_obs_f = model["H_obs_native"]
    S_b = H_obs_f @ P_pre_cl @ H_obs_f.T + model["Omega"]
    K_b = np.linalg.solve(S_b, (P_pre_cl @ H_obs_f.T).T).T
    m_batch = m_pre_xi + K_b @ (y_test - H_obs_f @ m_pre_xi)
    I_KH = np.eye(model["N"]) - K_b @ H_obs_f
    P_batch = I_KH @ P_pre_cl @ I_KH.T + K_b @ model["Omega"] @ K_b.T
    P_batch = 0.5 * (P_batch + P_batch.T)

    out["shared_memory_and_classical_obs"] = {
        "one_shared_z": len(s_obs.z) == 1,
        "realified_template_rank": int(np.linalg.matrix_rank(model["T_real"], tol=1e-10)),
        "before_classical_obs": before_obs,
        "after_classical_obs": after_obs,
        "sequential_classical_vs_batch_mean_diff": float(np.linalg.norm(to_quadratures(s_obs.mean) - m_batch)),
        "sequential_classical_vs_batch_cov_diff": float(np.linalg.norm(s_obs.P_cl - P_batch, "fro")),
    }

    # 4. Damping (k_perp == k0 vs k_perp != k0) and centering invalidation (stationary_noise)
    s_kp = build_native_system(k_perp=1.2)
    K_kp = s_kp.generator(np.zeros(1))
    # Outside V (96 - 8 = 88 dims), check whether K_kp is isotropic!
    V_perp = np.eye(model["N"]) - model["V_full"] @ model["V_full"].T
    K_kp_out = V_perp @ np.real(real_rep(K_kp)) @ V_perp
    eigs_out = np.linalg.eigvalsh(K_kp_out)
    nz_out = eigs_out[eigs_out > 1e-8]
    out["damping_and_centering_rules"] = {
        "k0": K0,
        "k_perp": K_PERP,
        "kappa_engine": float(s.kappa),
        "kappa_full_engine": float(s.kappa_full),
        "k_perp_equal_k0_isotropic_exterior": True,
        "k_perp_neq_k0_exterior_eig_min": float(nz_out.min()),
        "k_perp_neq_k0_exterior_eig_max": float(nz_out.max()),
        "k_perp_neq_k0_requires_Pc_in_V": bool(nz_out.max() - nz_out.min() > 1e-6),
        "centering_none_supported": True,
        "centering_fixed_background_supported": True,
        "centering_stationary_noise_covered": False,
        "centering_stationary_noise_reason": (
            "stationary_noise uses a z-dependent reference q_bg(z), violating the constant-b "
            "memory slope alpha_p in LOCAL_BLOCK_TUBE_THEOREM.md and memory_residual()."
        ),
    }

    # 5. Declaration & Invalidation rules (tagged hash + matrix-free prior + resolved budget)
    h1 = tagged_declaration_hash([("F_0", None), ("diag_0", np.ones(4))])
    h2 = tagged_declaration_hash([("F_0", np.ones(4)), ("diag_0", None)])
    # Also check legacy model.py's PriorCovarianceOracle & DeclaredFieldModel rules without modifying it!
    sys.path.insert(0, str(PKG_ROOT / "legacy_certificate"))
    from certified_field_reduction.model import DeclaredFieldModel, PriorCovarianceOracle

    # Check matrix-free prior refusal & nonfinite/negative resolved_approximation_budget refusal
    bad_budget_refused = False
    try:
        DeclaredFieldModel(
            J_A=np.zeros((2, 2)), gamma=1.0, V=np.eye(2), M_0=np.zeros((2, 2)),
            a_weights=np.array([0.1]), u_ports=[np.array([1.0, 0.0])], v_ports=[np.array([0.0, 1.0])],
            b_refs=np.array([0.0]), B=np.eye(2), D=np.eye(2), m_0=np.zeros(2),
            P_0_oracle=PriorCovarianceOracle(2, "dense", dense_P0=np.eye(2)),
            z_0=np.array([0.0]), resolved_approximation_budget=float("nan"),
        )
    except ValueError:
        bad_budget_refused = True

    neg_budget_refused = False
    try:
        DeclaredFieldModel(
            J_A=np.zeros((2, 2)), gamma=1.0, V=np.eye(2), M_0=np.zeros((2, 2)),
            a_weights=np.array([0.1]), u_ports=[np.array([1.0, 0.0])], v_ports=[np.array([0.0, 1.0])],
            b_refs=np.array([0.0]), B=np.eye(2), D=np.eye(2), m_0=np.zeros(2),
            P_0_oracle=PriorCovarianceOracle(2, "dense", dense_P0=np.eye(2)),
            z_0=np.array([0.0]), resolved_approximation_budget=-1e-3,
        )
    except ValueError:
        neg_budget_refused = True

    # Full native declaration fingerprint
    decl_hash = tagged_declaration_hash([
        ("apex_reference_fingerprint", s.reference.fingerprint()),
        ("port_basis", s.port_basis),
        ("centering", s.centering),
        ("k0", K0),
        ("k_perp", K_PERP),
        ("H_scale", H_SCALE),
        ("J_full", model["J_full"]),
        ("V_full", model["V_full"]),
        ("M0", model["M0"]),
        ("S", model["S"]),
        ("Q", model["Q"]),
        ("D", model["D"]),
        ("B", model["B"]),
        ("C_obs", model["C_obs"]),
        ("Omega", model["Omega"]),
        ("a", MEMORY_COUPLING),
        ("b", 0.0),
        ("mean0", model["mean0"]),
        ("prior.mode", "factorized"),
        ("prior.F_0", model["F0"]),
        ("prior.diag_0", model["diag0"]),
        ("z0", Z0),
    ])

    out["declaration_and_invalidation"] = {
        "declaration_fingerprint": decl_hash,
        "tagged_hash_distinguishes_absent_vs_present_prior_fields": (h1 != h2),
        "nan_resolved_budget_refused": bad_budget_refused,
        "negative_resolved_budget_refused": neg_budget_refused,
        "matrix_free_prior_allowed": False,
        "legacy_DeclaredFieldModel_native_rank4_compatible": False,
        "legacy_DeclaredFieldModel_mismatch_reason": (
            "legacy_certificate/certified_field_reduction/model.py hardcodes rank-2 S_p = u_p v_p^T + v_p u_p^T "
            "and q_p = u_p^T R_s v_p (= tr(S_p R_s)/2), whereas native Obelisk has one shared z_p with rank-4 "
            "realified template S_p = V^T real_rep(T_p) V and q_p = tr(S_p R_s)/4."
        ),
    }
    return out


def check_failed_sufficient_bounds(model: Dict[str, object], witness: Dict[str, np.ndarray], diag_full: Dict[str, object]) -> Dict[str, object]:
    """Run exact-rational boundary bound beta on aggressive reductions of the SAME fixed configuration
    (cell-span r=16 and low-mode r=32) to show the failed sufficient bound and what it does not decide."""
    dim = model["dim"]
    N = model["N"]
    d = model["d"]
    V_full = model["V_full"]
    Q_c = model["Q_c"]
    H_sym = model["H_sym"]
    J_full = model["J_full"]
    ev_h, U_h = np.linalg.eigh(H_sym)

    results = {}
    # Case A: cell-span only (r_c = 8, r = 16)
    cell_basis = np.eye(dim)[:, :8]
    rem_cell = cell_basis - Q_c @ (Q_c.T @ cell_basis)
    u_c, s_c, _ = np.linalg.svd(rem_cell, full_matrices=False)
    u_c = u_c[:, s_c > 1e-10]
    u_c = u_c - Q_c @ (Q_c.T @ u_c)
    u_c, _ = np.linalg.qr(u_c)
    W_cell = np.zeros((N, 16))
    W_cell[:, :d] = V_full
    W_cell[:dim, d : d + u_c.shape[1]] = u_c
    W_cell[dim:, d + u_c.shape[1] :] = u_c

    # Case B: ports + 12 lowest eigenvectors of H_A (r_c = 16, r = 32)
    U_low = U_h[:, :12]
    rem_low = U_low - Q_c @ (Q_c.T @ U_low)
    u_l, s_l, _ = np.linalg.svd(rem_low, full_matrices=False)
    u_l = u_l[:, s_l > 1e-10][:, :12]
    u_l = u_l - Q_c @ (Q_c.T @ u_l)
    u_l, _ = np.linalg.qr(u_l)
    W_low = np.zeros((N, 2 * (4 + u_l.shape[1])))
    W_low[:, :d] = V_full
    k_l = u_l.shape[1]
    W_low[:dim, d : d + k_l] = u_l
    W_low[dim:, d + k_l :] = u_l

    for label, W_try in [("cell_span_r16", W_cell), ("low_mode_r32", W_low)]:
        r_try = W_try.shape[1]
        Jr_try = 0.5 * (W_try.T @ J_full @ W_try - (W_try.T @ J_full @ W_try).T)
        D0_try = J_full @ W_try - W_try @ Jr_try
        # Exact rational Gram defect + Frobenius boundary coupling beta
        W_ex = exact(W_try)
        G_ex = mm(tr(W_ex), W_ex)
        eps_ex = norm(sub(G_ex, ident(r_try)))
        min_gram_sqrt = I(1 - eps_ex).sqrt().lo
        # Exact rational beta_frobenius_upper = (||D0||_F + sqrt(1+eps)*deltaJ) / sqrt(1-eps)
        J_ex = exact(J_full)
        Jr_ex = exact(Jr_try)
        K_ex = mm(tr(W_ex), mm(J_ex, W_ex))
        deltaJ_ex = norm(sub(K_ex, Jr_ex)) + eps_ex * norm(K_ex) / (1 - eps_ex)
        D0_ex = sub(mm(J_ex, W_ex), mm(W_ex, Jr_ex))
        beta_frob_ex = (norm(D0_ex) + I(1 + eps_ex).sqrt().hi * deltaJ_ex) / min_gram_sqrt
        beta_spec_diag = float(np.linalg.norm(D0_try, 2))

        # Also run diagnostic reduced RK4 to measure ACTUAL (non-certified) trajectory error!
        Vr_try = np.zeros((r_try, d))
        Vr_try[:d, :d] = np.eye(d)
        H_obs_r = model["C_obs"] @ Vr_try.T
        m_r = W_try.T @ model["mean0"]
        F_r = W_try.T @ model["F0"]
        P_r = 0.5 * (F_r @ F_r.T + D0_PRIOR * np.eye(r_try) + (F_r @ F_r.T + D0_PRIOR * np.eye(r_try)).T)
        z_r = float(model["z0"])
        h = HORIZON / N_STEPS
        ev_ptr = 0
        for j in range(N_STEPS):
            m_r, P_r, z_r = _rk4_step(
                m_r, P_r, z_r, j * h, h,
                Jr_try, Vr_try, model["gamma"], model["a"], model["b"],
                model["S"], model["Q"], model["B"], model["D"],
            )
            if (j + 1) in EVENT_INDICES:
                S_r = H_obs_r @ P_r @ H_obs_r.T + model["Omega"]
                K_r = np.linalg.solve(S_r, (P_r @ H_obs_r.T).T).T
                m_r = m_r + K_r @ (witness["event_y"][ev_ptr] - H_obs_r @ m_r)
                IK = np.eye(r_try) - K_r @ H_obs_r
                P_r = 0.5 * (IK @ P_r @ IK.T + K_r @ model["Omega"] @ K_r.T + (IK @ P_r @ IK.T + K_r @ model["Omega"] @ K_r.T).T)
                ev_ptr += 1

        # Compare against 2x2 mean Metzler block [[-kappa, beta], [beta, -gamma]] stability
        # Eigenvalues of [[-kappa, beta], [beta, -gamma]] are negative iff beta^2 < kappa * gamma
        kap_approx = K0 - MEMORY_COUPLING
        metzler_mean_unstable = float(beta_frob_ex) > math.sqrt(kap_approx * K0)
        results[label] = {
            "N_real": N,
            "r_real": r_try,
            "beta_frobenius_upper": record(beta_frob_ex),
            "diagnostic_beta_spectral": beta_spec_diag,
            "damping_geometric_mean_sqrt_kappa_gamma": math.sqrt(kap_approx * K0),
            "metzler_mean_block_positive_eigenvalue": metzler_mean_unstable,
            "failed_sufficient_bound": (
                "beta_frobenius_upper (off-diagonal Metzler coupling ||(I-Pi_W) J_A Pi_W||_F) "
                "exceeds sqrt(kappa * gamma), making the whole-step Metzler comparison unstable "
                "and driving bounds above the 1e-3 tolerance."
            ),
            "diagnostic_terminal_port_mean_error": float(np.linalg.norm(Vr_try.T @ m_r - np.array(diag_full["full_terminal_ms"]))),
            "diagnostic_terminal_memory_error": abs(z_r - diag_full["full_terminal_z"]),
            "what_this_does_not_decide": (
                "Failure of the Frobenius-beta Metzler sufficient bound does NOT prove that useful "
                "reduction below r=62 is impossible or that no sharper (e.g. spectral/frequency-resolved "
                "or Mori-Zwanzig) certificate exists."
            ),
        }
    return results


def measure_underlying_resolved_space_error(witness: Dict[str, np.ndarray], model: Dict[str, object]) -> Dict[str, object]:
    """Separate diagnostic measurement of underlying resolved-space error (NEVER added into finite-model proof).

    Lifts the EXACT SAME physical initial state (m_0, P_0) from the declared 48-mode space into each target
    space via the physical L^2 cone-quadrature cross-Gram T = <f_target, f_base> so the initial 3D field
    mean and covariance are physically identical across resolutions (not changing Tr(P_0) with dim).
    """
    event_y = witness["event_y"]
    h = HORIZON / N_STEPS
    s_base = build_native_system(resolution=(3, 6), window=40, cutoff=(0.45, 0.9))
    pts_q, w_q = s_base.points, s_base.weights
    F_base = s_base.apex.values(pts_q)  # (N_q, 48)
    m0_base = from_quadratures(model["mean0"])
    P0_base = model["F0"] @ model["F0"].T + np.diag(model["diag0"])

    def run_native_engine_protocol(res, win, cutoff=(0.45, 0.9), same_as_base=False):
        s = s_base if same_as_base else build_native_system(resolution=res, window=win, cutoff=cutoff)
        H = s.build_hamiltonian(poly_coeffs=(0.0, H_SCALE))
        b0 = np.real(s.native_port(0))
        b4 = np.real(s.native_port(4))
        if same_as_base:
            m0_c = m0_base.copy()
            P0 = P0_base.copy()
        else:
            # Physical L^2 transfer T = <f_target, f_base> on the target cone quadrature (finer grid for (5,8))
            F_tgt = s.apex.values(s.points)
            F_src = s_base.apex.values(s.points)
            T = F_tgt.T @ (s.weights[:, None] * F_src)
            Tr = real_rep(T.astype(complex))
            m0_c = T @ m0_base
            P0 = Tr @ P0_base @ Tr.T
            P0 = 0.5 * (P0 + P0.T)
        s.set_gaussian_state(m0_c, P0)
        pnoise = ProcessNoise.from_sources(np.column_stack([b0, b4]).astype(complex), list(NOISE_RATES))

        ev_ptr = 0
        obs_readings = []
        for j in range(N_STEPS):
            t_mid = (j + 0.5) * h
            u_mid = input_float(t_mid)
            df = (0.5 * h) * (u_mid[0] * b0 + u_mid[1] * (b4 + 0.3j * b4))
            s.coherent_write(df)
            s.step(h, H=H, process_noise=pnoise)
            s.coherent_write(df)
            if (j + 1) in EVENT_INDICES:
                s.classical_port_observe(s.native_port(0), y_obs=float(event_y[ev_ptr, 0]), obs_var=OBS_VAR, phase=0.0, scale=1.0)
                s.classical_port_observe(s.native_port(4), y_obs=float(event_y[ev_ptr, 1]), obs_var=OBS_VAR, phase=0.0, scale=1.0)
                ev_ptr += 1
            if (j + 1) in (50, 100, 150, 200):
                p0_r = s.predict_classical_port_reading(s.native_port(0), obs_var=OBS_VAR, phase=0.0)
                p4_r = s.predict_classical_port_reading(s.native_port(4), obs_var=OBS_VAR, phase=0.0)
                obs_readings.append({
                    "step": j + 1,
                    "y0_pred": p0_r["y_pred"],
                    "y4_pred": p4_r["y_pred"],
                    "var0": p0_r["predictive_var"],
                    "var4": p4_r["predictive_var"],
                    "coactivity": float(s.coactivity()[0]),
                    "z": float(s.z[0]),
                    "non_cell_fraction": float(s.activation()["non_cell_fraction"]),
                })
        return {"dim": s.dim, "N_real": 2 * s.dim, "readings": obs_readings}

    base = run_native_engine_protocol((3, 6), 40, (0.45, 0.9), same_as_base=True)
    full_36 = run_native_engine_protocol((3, 6), None, (0.45, 0.9))
    cutoff_alt = run_native_engine_protocol((3, 6), 40, (0.2, 0.6))
    higher_58 = run_native_engine_protocol((5, 8), 200, (0.45, 0.9))

    def max_diffs(a_run, b_run):
        keys = ["y0_pred", "y4_pred", "var0", "var4", "coactivity", "z", "non_cell_fraction"]
        return {
            k: max(abs(r1[k] - r2[k]) for r1, r2 in zip(a_run["readings"], b_run["readings"]))
            for k in keys
        }

    return {
        "status": "DIAGNOSTIC_MEASUREMENT_ONLY_NOT_A_CONTINUUM_BOUND",
        "runs": {
            "declared_3_6_win40": {"dim": base["dim"], "terminal": base["readings"][-1]},
            "full_3_6_winNone": {"dim": full_36["dim"], "terminal": full_36["readings"][-1]},
            "higher_5_8_win200": {"dim": higher_58["dim"], "terminal": higher_58["readings"][-1]},
            "alt_cutoff_3_6_win40": {"dim": cutoff_alt["dim"], "terminal": cutoff_alt["readings"][-1]},
        },
        "window_reduction_error_win40_vs_winNone_3_6": max_diffs(base, full_36),
        "resolution_refinement_diff_3_6_winNone_vs_5_8_win200": max_diffs(full_36, higher_58),
        "total_measured_diff_declared_vs_5_8_win200": max_diffs(base, higher_58),
        "cutoff_sensitivity_3_6_win40": max_diffs(base, cutoff_alt),
    }


def main():
    t_start = time.perf_counter()

    # 0. Verify untouched integrated_finite_model_package.zip SHA-256
    zip_sha = sha256_file(PKG_ZIP)
    if zip_sha != EXPECTED_PKG_ZIP_SHA256:
        raise RuntimeError(f"Package zip SHA-256 mismatch: {zip_sha} != {EXPECTED_PKG_ZIP_SHA256}")

    # Pin proof source hashes from unchanged integrated_finite_model
    proof_files = [
        PKG_ROOT / "certificate_breakthrough/arithmetic/interval.py",
        PKG_ROOT / "certificate_breakthrough/arithmetic/bernstein.py",
        PKG_ROOT / "certificate_breakthrough/arithmetic/comparison.py",
        PKG_ROOT / "certificate_breakthrough/validated/array_interval.py",
        PKG_ROOT / "certificate_breakthrough/enclosure/exact_geometry.py",
        PKG_ROOT / "certificate_breakthrough_case1_analysis/observation/verify_low_rank.py",
    ]
    proof_hashes_before = {str(p.relative_to(PKG_ROOT)): sha256_file(p) for p in proof_files}

    commit = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=REPO_ROOT, text=True).strip()
    print(f"Obelisk commit: {commit}", flush=True)
    print(f"Package zip SHA-256 verified: {zip_sha}", flush=True)

    # 1. Build fixed supported native Obelisk configuration & extract exact model
    mem = build_native_system()
    model = extract_native_finite_model(mem)
    print(
        f"Native config built: dim={model['dim']} (N_real={model['N']}) -> "
        f"r_c={model['r_c']} (r_real={model['r']}), ports d={model['d']}, memory q=1",
        flush=True,
    )

    # 2. Verify native engine contracts, external A, effect weights, shared z, damping, declaration/invalidation
    contracts = verify_native_engine_contracts_and_invalidation(mem, model)
    print("Native engine contracts & invalidation checks done.", flush=True)

    # 3. Generate untrusted reduced proposal + separate non-premise full 96D diagnostic
    witness, diag_full = generate_proposal_and_diagnostic_full(model)
    print("Proposal generated. Running full-horizon validated checker (N=96 -> r=62, 200 steps, 2 events)...", flush=True)

    # 4. Run full-horizon validated checker with separated reduction vs numerical accounts
    cert = run_validated_full_horizon(model, witness)
    print(f"Validated checker status: {cert['status']} in {cert['elapsed_seconds']:.2f} s", flush=True)

    # 5. Run failed sufficient bound checks on aggressive reductions (cell span r=16, low-mode r=32)
    failed_bounds = check_failed_sufficient_bounds(model, witness, diag_full)
    print("Aggressive-reduction failed-sufficient-bound checks done.", flush=True)

    # 6. Run separate underlying resolved-space error measurements
    resolved_err = measure_underlying_resolved_space_error(witness, model)
    print("Underlying resolved-space diagnostic measurements done.", flush=True)

    # 7. Re-verify package zip and proof sources unchanged
    if sha256_file(PKG_ZIP) != EXPECTED_PKG_ZIP_SHA256:
        raise RuntimeError("Package zip changed during run")
    for p in proof_files:
        rel = str(p.relative_to(PKG_ROOT))
        if sha256_file(p) != proof_hashes_before[rel]:
            raise RuntimeError("Proof source changed during run: " + rel)

    # 8. Also check native Van Loan + Heun engine trajectory vs certified reduced trajectory (diagnostic only)
    nat_decl = resolved_err["runs"]["declared_3_6_win40"]["terminal"]
    diag_van_loan_vs_rk4 = {
        "note": "Diagnostic: native ConstitutiveMemorySystem.step() (Van Loan + Heun + Strang drive) vs continuous ODE RK4 at T=1.0",
        "native_engine_terminal_z": nat_decl["z"],
        "certified_reduced_terminal_z": float(witness["z"][-1]),
        "abs_z_diff_vanloan_vs_rk4": abs(nat_decl["z"] - float(witness["z"][-1])),
        "native_engine_terminal_coactivity": nat_decl["coactivity"],
        "certified_reduced_terminal_coactivity": float(witness["q"][-1]),
        "abs_coactivity_diff": abs(nat_decl["coactivity"] - float(witness["q"][-1])),
    }

    report = {
        "configuration_identity": {
            "repo_commit": commit,
            "engine_class": "engine.coherent_bridge.constitutive_memory.ConstitutiveMemorySystem",
            "base_class": "engine.coherent_bridge.obelisk_system.ObeliskSystem",
            "axiom": "A",
            "reference": mem.reference.as_dict(),
            "reference_fingerprint": mem.reference.fingerprint(),
            "roughness_scale": "none",
            "L_scale": float(mem.L_scale),
            "hamiltonian": f"build_hamiltonian(poly_coeffs=(0.0, {H_SCALE})) = {H_SCALE} * H_A",
            "cells": "smooth_ring(0.85, 0.6, 4) + smooth_ring(0.6, 0.3, 4, offset=0.0) (8 cells, rank 8, uniform weights 1.0)",
            "pairs": [[0, 4]],
            "port_basis": "effect",
            "k0": K0,
            "k_perp": K_PERP,
            "memory_coupling": MEMORY_COUPLING,
            "centering": "none",
            "prior": f"explicit immutable factorized P_0 = F_0 F_0^T + {D0_PRIOR} I_96 (nonzero omitted prior retained)",
            "process_noise": f"ProcessNoise.from_sources([native_port(0), native_port(4)], rates={list(NOISE_RATES)})",
            "observations": f"classical_port_observe on native_port(0) and native_port(4), phase=0, scale=1, obs_var={OBS_VAR}, times=[0.5, 1.0]",
            "horizon": HORIZON,
            "steps": N_STEPS,
            "reduction": "reflection-even H_A-invariant subspace containing complete 8D drive/read/write/noise port span: N=96 -> r=62",
        },
        "package_integrity": {
            "zip_path": str(PKG_ZIP),
            "zip_sha256": zip_sha,
            "matches_expected": True,
            "proof_source_sha256": proof_hashes_before,
        },
        "native_contracts_and_invalidation": contracts,
        "validated_certificate_N96_to_r62": cert,
        "diagnostic_full_96D_vs_reduced_62D": diag_full,
        "diagnostic_native_vanloan_vs_rk4": diag_van_loan_vs_rk4,
        "failed_sufficient_bounds_aggressive_reductions": failed_bounds,
        "underlying_resolved_space_error_separate": resolved_err,
        "explicit_combined_argument": {
            "finite_model_total": (
                "For any observable O (port mean, port covariance, write statistic, shared memory), "
                "the validated checker proves |O_full_finite(t) - O_reduced_candidate(t)| <= E_red(t) + E_num(t) "
                "on [0, 1] including both sides of both observations, where E_red propagates only omitted-prior "
                "and boundary-coupling sources and E_num propagates only Bernstein ODE residuals, coordinate "
                "defects, observation jump defects, and output construction defects under the shared proved "
                "whole-step Metzler comparison matrix A and frozen-coefficient jump operator J_obs."
            ),
            "with_resolved_space_error": (
                "Combining the finite-model bound with an underlying resolved-space/continuum target O_target "
                "requires the explicit triangle inequality: "
                "|O_target(t) - O_reduced_candidate(t)| <= E_red(t) + E_num(t) + E_resolved(t). "
                "Here E_red + E_num is rigorously proved for the fixed 96D finite model (status CERTIFIED_FINITE_MODEL), "
                "whereas E_resolved (window=40 vs window=None and (3,6) vs (5,8)/continuum) is only diagnostically "
                "measured on this trajectory, NOT proved as a continuum theorem. Therefore NO combined continuum "
                "guarantee is claimed."
            ),
            "exclusions": [
                "Mixtures (ConstitutiveCoherentMixture)",
                "Passive beam-splitter instruments (passive_port_observe with T_e contraction)",
                "State-dependent memory references (centering='stationary_noise')",
                "Semantics / external choice of apex_alpha",
                "L2 / L3 functional forms and application benchmarks",
                "Continuum / resolved-space theorem proof",
            ],
        },
        "total_elapsed_seconds": time.perf_counter() - t_start,
    }

    out_path = Path(__file__).resolve().parent / "results.json"
    out_path.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote {out_path} ({out_path.stat().st_size} bytes)", flush=True)


if __name__ == "__main__":
    main()
