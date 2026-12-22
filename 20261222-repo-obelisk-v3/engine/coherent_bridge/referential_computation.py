"""Reference-dependent computation on ObeliskSystem and ConstitutiveMemorySystem.

Three constructions, kept separate:

1. Moving readout. State and observable are carried by the same unitary, so the
   question is preserved and the particular generator is not used. Preservation.

2. Fixed call port. Pitch and call are written by separate displacements. A compiler
   reads the generator's transfer amplitudes and sets the pitch weight. Interference
   at the fixed port then returns the agreement bit as a conditional intensity ratio.
   Any generator with both transfers nonzero can be compiled. The polarity is
   rule_sign. apex_alpha is the boundary value inside this engine's H_A.

3. Optional uncalibrated probe. The rule sign is placed in a coupling added to H_A
   and the call port is read with no compiled weight. That asks whether the apex
   can supply the polarity. It is not the comparison in (2).

Preparations are coherent displacements. Instruments on R/Tr(R) are one-particle
instruments. A bright coherent port can still return no click.

Theory:
  - theory/dynamics/referential-computation-and-a-meaning.md
  - lean/Mathlib/ObeliskMathlib/ReferentialComputation.lean
"""
from __future__ import annotations

import hashlib
import json
import math
from dataclasses import dataclass
from typing import Dict, List, Optional, Sequence, Tuple

import numpy as np
from scipy.linalg import expm

from engine.coherent_bridge.apex_engine import ApexReference
from engine.coherent_bridge. code_interface import validate_instrument
from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem
from engine.coherent_bridge.constitutive_mixture import ConstitutiveCoherentMixture
from engine.coherent_bridge.finite_mixture import FiniteCoherentMixture
from engine.coherent_bridge.obelisk_system import ObeliskSystem, real_rep
from engine.coherent_bridge.smooth_profiles import SmoothCell, smooth_ring

PITCH_LABELS = {+1: "Inside", -1: "Outside"}
CALL_LABELS = {+1: "Strike", -1: "Ball"}

# Declared operating point for the fixed native-port call. The two-mode angle
# θ = τ λ = 1.6 lies in (0, π), so -sin(θ σ) has sign -σ. On this fixture τ is
# short enough that H_A does not flip that sign for α in [-8, 8]. The floor sits
# above the H_A-only and random-Hermitian readings and below the rule reading.
FIXED_READOUT_TAU = 0.02
FIXED_READOUT_LAMBDA = 80.0
FIXED_READOUT_FLOOR = 0.3
FIXED_READOUT_GENERATORS = (
    "apex_plus_rule",
    "rule",
    "apex",
    "zero",
    "random",
    "random_plus_rule",
    "flipped_rule",
)


def default_umpire_cells() -> List[SmoothCell]:
    """Two 4-cell rings (outer/high near-apex ring a=0.85, b=0.60 and inner/lower ring a=0.60, b=0.30).

    Cell 0 (high ring, theta=0) and Cell 4 (lower ring, theta=0.4) have distinct heights and non-zero
    overlap gamma = b_0^H b_4 != 0, and both couple to the axisymmetric apex singular mode g prop 1/rho.
    """
    return list(smooth_ring(0.85, 0.60, 4) + smooth_ring(0.60, 0.30, 4, offset=0.4))


@dataclass(frozen=True)
class UmpireRuleSpec:
    """Declared, fixed reference specification A and independent semantic ground truth Spec_{A, q}.

    Nothing inside ObeliskSystem or any trainer selects, fits, or modifies this specification.
    """

    apex_reference: ApexReference
    rule_sign: int = 1                  # +1: Inside->Strike, Outside->Ball; -1: inverted rule
    pitch_cell: int = 0                 # cell index e for pitch fact x
    call_cell: int = 4                  # cell index f for expressed call c
    amplitude: float = 1.0              # encoding amplitude scale a0 > 0
    axiom_label: str = "For an eligible called pitch, the call ought to agree with the declared zone rule."

    def __post_init__(self) -> None:
        if not isinstance(self.apex_reference, ApexReference):
            raise TypeError("apex_reference must be an ApexReference")
        if int(self.rule_sign) not in (-1, 1):
            raise ValueError("rule_sign must be +1 or -1")
        if int(self.pitch_cell) == int(self.call_cell) or int(self.pitch_cell) < 0 or int(self.call_cell) < 0:
            raise ValueError("pitch_cell and call_cell must be distinct nonnegative cell indices")
        if not (math.isfinite(float(self.amplitude)) and float(self.amplitude) > 0.0):
            raise ValueError("amplitude must be finite and positive")
        if not (isinstance(self.axiom_label, str) and self.axiom_label.strip()):
            raise ValueError("axiom_label must be a non-empty string")

    def fingerprint(self) -> str:
        payload = {
            "axiom_label": self.axiom_label,
            "apex_reference": self.apex_reference.as_dict(),
            "rule_sign": int(self.rule_sign),
            "pitch_cell": int(self.pitch_cell),
            "call_cell": int(self.call_cell),
            "amplitude": float(self.amplitude),
        }
        return hashlib.sha256(json.dumps(payload, sort_keys=True).encode()).hexdigest()

    # ------------------------------------------------------------------
    # Independent semantic specification Spec_{A, q}(s, u) (zero engine calls)
    # ------------------------------------------------------------------

    def required_call(self, pitch_x: Optional[int]) -> Dict[str, object]:
        """What call the reference A requires for pitch_x in {+1 (Inside), -1 (Outside)}."""
        if pitch_x is None:
            return {"validity": "Underspecified", "value": None, "label": None}
        if int(pitch_x) not in (-1, 1):
            raise ValueError(f"pitch_x must be +1 (Inside) or -1 (Outside), got {pitch_x!r}")
        req = int(self.rule_sign) * int(pitch_x)
        return {"validity": "Valid", "value": req, "label": CALL_LABELS[req]}

    def spec_definite(self, pitch_x: Optional[int], call_c: Optional[int],
                      memory_z: Optional[float] = None) -> Dict[str, object]:
        """Independent specification Spec_{A, q}(x, c, z) for a single called pitch.

        Note: q_ought (agreement with A) is invariant to memory_z; a biased umpire's history never
        redefines the rule.
        """
        if pitch_x is None or call_c is None:
            return {"validity": "Underspecified", "agree_bit": None, "agree_sign": None,
                    "ought_call": self.required_call(pitch_x)["value"], "invariant_to_z": True}
        if int(pitch_x) not in (-1, 1) or int(call_c) not in (-1, 1):
            raise ValueError("pitch_x and call_c must lie in {-1, +1}")
        req = int(self.rule_sign) * int(pitch_x)
        sign = int(call_c) * req
        bit = (1 + sign) // 2
        likely = None
        learned_polarity = None
        learned_matches_rule = None
        if memory_z is not None and float(memory_z) != 0.0:
            # z stores raw pitch-call coactivity xc, so sgn(z) is the learned
            # pitch-to-call polarity. likely_call = sgn(z) x is that toy response,
            # not an empirical frequency. Conformity of the learned polarity to
            # the normative rule is σ_A sgn(z), which is +1 only when the rule
            # itself says the call should follow the pitch.
            learned_polarity = 1 if float(memory_z) > 0.0 else -1
            likely = learned_polarity * int(pitch_x)
            learned_matches_rule = int(self.rule_sign) * learned_polarity
        return {
            "validity": "Valid",
            "pitch_label": PITCH_LABELS[int(pitch_x)],
            "call_label": CALL_LABELS[int(call_c)],
            "ought_call": req,
            "ought_call_label": CALL_LABELS[req],
            "agree_bit": float(bit),
            "agree_sign": float(sign),
            "likely_call": likely,
            "likely_call_label": None if likely is None else CALL_LABELS[likely],
            "learned_polarity": learned_polarity,
            "learned_polarity_matches_rule": learned_matches_rule,
            "invariant_to_z": True,
        }

    def spec_mixture(self, records: Sequence[Tuple[float, int, int]],
                     memory_z: Optional[float] = None) -> Dict[str, object]:
        """Independent specification Spec_{A, q} for a probability law {(w_k, x_k, c_k)} over records."""
        if not records:
            raise ValueError("records must be non-empty")
        w = np.array([float(r[0]) for r in records], dtype=float)
        if np.any(w < 0.0) or abs(float(w.sum()) - 1.0) > 1e-9:
            raise ValueError("mixture weights must be nonnegative and sum to 1")
        xs = np.array([int(r[1]) for r in records], dtype=int)
        cs = np.array([int(r[2]) for r in records], dtype=int)
        if not (set(xs.tolist()) <= {-1, 1} and set(cs.tolist()) <= {-1, 1}):
            raise ValueError("each record (w_k, x_k, c_k) must have x_k, c_k in {-1, +1}")
        signs = self.rule_sign * xs * cs
        bits = 0.5 * (1.0 + signs)
        return {
            "validity": "Valid",
            "expected_pitch": float(np.dot(w, xs)),
            "expected_call": float(np.dot(w, cs)),
            "agree_prob": float(np.dot(w, bits)),
            "agree_sign": float(np.dot(w, signs)),
            "viol_prob": float(1.0 - np.dot(w, bits)),
            "invariant_to_z": True,
        }


def majority_recorded_call(
    records: Sequence[Tuple[float, int, int]], pitch_x: int
) -> Optional[int]:
    """Call that the history records actually store for this pitch.

    Returns None when that pitch is absent or the recorded calls cancel.
    """
    if int(pitch_x) not in (-1, 1):
        raise ValueError("pitch_x must be +1 or -1")
    total = 0
    seen = False
    for _w, x_k, c_k in records:
        if int(x_k) != int(pitch_x):
            continue
        if int(c_k) not in (-1, 1):
            raise ValueError("recorded calls must lie in {-1, +1}")
        total += int(c_k)
        seen = True
    if not seen or total == 0:
        return None
    return 1 if total > 0 else -1


class ReferentialComputationEngine:
    """Executes Encode_A -> Run_{A, u} -> Read_{A, q} using Obelisk's supported operations."""

    def __init__(
        self,
        spec: UmpireRuleSpec,
        cells: Optional[Sequence[SmoothCell]] = None,
        k0: float = 2.2,
        memory_coupling: float = 1.0,
        z0: float = -1.0,
    ) -> None:
        self.spec = spec
        self.cells: List[SmoothCell] = default_umpire_cells() if cells is None else list(cells)
        self.system = ConstitutiveMemorySystem(
            axiom=spec.axiom_label,
            cells=self.cells,
            pairs=[(spec.pitch_cell, spec.call_cell)],
            k0=k0,
            memory_coupling=memory_coupling,
            z0=z0,
            port_basis="native",  # pinned: z is the native coactivity memory, not the effect law
            roughness_scale="none",
            reference=spec.apex_reference,
        )
        self.be: np.ndarray = self.system.native_port(spec.pitch_cell)
        self.bf: np.ndarray = self.system.native_port(spec.call_cell)
        self.gamma: float = float(np.real(np.vdot(self.be, self.bf)))
        if abs(self.gamma) >= 1.0 - 1e-9:
            raise ValueError("pitch_cell and call_cell native ports are collinear; choose distinct cells")
        # Dual preparation vectors in span{be, bf}: be^H fe = 1, bf^H fe = 0; be^H ff = 0, bf^H ff = 1.
        denom = 1.0 - self.gamma * self.gamma
        self.fe: np.ndarray = (self.be - self.gamma * self.bf) / denom
        self.ff: np.ndarray = (self.bf - self.gamma * self.be) / denom

    # ------------------------------------------------------------------
    # 1. Encode_A: separate coherent writes on pitch port and call port
    # ------------------------------------------------------------------

    def reset_to_vacuum(self, z: Optional[float] = None) -> None:
        """Reset the field (m, P_cl) to the coherent vacuum without erasing constitutive z unless given."""
        d = self.system.dim
        self.system.set_gaussian_state(np.zeros(d, dtype=complex), np.zeros((2 * d, 2 * d), dtype=float))
        if z is not None:
            self.system.z[0] = float(z)

    def encode_pitch(self, pitch_x: int, scale: Optional[float] = None) -> Dict[str, float]:
        """Encode only the pitch fact x in {-1, +1} onto pitch_cell via coherent_write (call port untouched)."""
        if int(pitch_x) not in (-1, 1):
            raise ValueError(f"pitch_x must be +1 or -1, got {pitch_x!r}")
        a0 = self.spec.amplitude if scale is None else float(scale)
        return self.system.coherent_write(float(pitch_x) * a0 * self.fe)

    def encode_call(self, call_c: int, scale: Optional[float] = None) -> Dict[str, float]:
        """Encode only the call decision c in {-1, +1} onto call_cell via coherent_write (pitch port untouched)."""
        if int(call_c) not in (-1, 1):
            raise ValueError(f"call_c must be +1 or -1, got {call_c!r}")
        a0 = self.spec.amplitude if scale is None else float(scale)
        return self.system.coherent_write(float(call_c) * a0 * self.ff)

    def encode_record(self, pitch_x: int, call_c: int, z: Optional[float] = None) -> Dict[str, object]:
        """Encode (pitch_x, call_c) from vacuum by two independent local coherent writes (never x * c)."""
        self.reset_to_vacuum(z=z)
        w_pitch = self.encode_pitch(pitch_x)
        w_call = self.encode_call(call_c)
        return {
            "pitch_port_amp": float(np.real(np.vdot(self.be, self.system.mean))),
            "call_port_amp": float(np.real(np.vdot(self.bf, self.system.mean))),
            "eta": float(self.system.eta),
            "pitch_write": w_pitch,
            "call_write": w_call,
        }

    def encode_mixture(self, records: Sequence[Tuple[float, int, int]],
                       z: Optional[float] = None) -> ConstitutiveCoherentMixture:
        """Encode a probability law {(w_k, x_k, c_k)} as a ConstitutiveCoherentMixture.

        Each component k is prepared on a fresh ObeliskSystem workspace by two separate coherent_write
        calls (encode_pitch then encode_call); the encoder never computes x_k * c_k.
        """
        weights = [float(r[0]) for r in records]
        means: List[np.ndarray] = []
        d = self.system.dim
        covs = [np.zeros((2 * d, 2 * d), dtype=float) for _ in records]
        labels = []
        for _, x_k, c_k in records:
            self.encode_record(int(x_k), int(c_k), z=z)
            means.append(self.system.mean.copy())
            labels.append((int(x_k), int(c_k)))
        self.reset_to_vacuum(z=z)
        return ConstitutiveCoherentMixture(
            self.system,
            weights=weights,
            means=means,
            covariances=covs,
            labels=labels,
        )

    # ------------------------------------------------------------------
    # 2. Reference readout operators at stage tau under H_A
    # ------------------------------------------------------------------

    def reference_directions(self, tau: float = 0.0,
                             override_H: Optional[np.ndarray] = None) -> Dict[str, np.ndarray]:
        """Orthonormal agreement (b_plus) and violation (b_minus) directions transported by exp(-i tau H_A)."""
        sig = float(self.spec.rule_sign)
        b_plus_0 = (self.be + sig * self.bf) / math.sqrt(2.0 * (1.0 + sig * self.gamma))
        b_minus_0 = (self.be - sig * self.bf) / math.sqrt(2.0 * (1.0 - sig * self.gamma))
        if float(tau) == 0.0:
            b_plus, b_minus = b_plus_0, b_minus_0
            U = self.system.Pi.astype(complex)
        else:
            H = self.system.L if override_H is None else override_H
            H_eff = self.system.Pi @ (0.5 * (H + H.conj().T)) @ self.system.Pi
            U = self.system.Pi @ expm(-1j * float(tau) * H_eff) @ self.system.Pi
            b_plus = U @ b_plus_0
            b_minus = U @ b_minus_0
        Pi_agree = np.outer(b_plus, b_plus.conj())
        Pi_viol = np.outer(b_minus, b_minus.conj())
        Pi_perp = self.system.Pi.astype(complex) - Pi_agree - Pi_viol
        Pi_perp = 0.5 * (Pi_perp + Pi_perp.conj().T)
        # Metric-compensated effects. On a coherent record with C = 0, the mode matrix
        # R = m m† has expectations Tr(W_+ R) = a0² f_A and Tr(W_- R) = a0² (1 - f_A).
        # Their sum is a0², constant in the record. W_+ + W_- is not all of Pi:
        # W_rest carries the rest, so Tr(R W_+)/Tr(R) is not the agreement bit.
        W_agree = 0.5 * (1.0 + sig * self.gamma) * Pi_agree
        W_viol = 0.5 * (1.0 - sig * self.gamma) * Pi_viol
        W_rest = self.system.Pi.astype(complex) - W_agree - W_viol
        W_rest = 0.5 * (W_rest + W_rest.conj().T)
        ev_r, vc_r = np.linalg.eigh(W_rest)
        K_agree = math.sqrt(0.5 * (1.0 + sig * self.gamma)) * Pi_agree
        K_viol = math.sqrt(0.5 * (1.0 - sig * self.gamma)) * Pi_viol
        K_rest = (vc_r * np.sqrt(np.clip(ev_r, 0.0, None))[None, :]) @ vc_r.conj().T
        return {
            "U": U,
            "b_plus": b_plus,
            "b_minus": b_minus,
            "Pi_agree": Pi_agree,
            "Pi_viol": Pi_viol,
            "Pi_perp": Pi_perp,
            "W_agree": W_agree,
            "W_viol": W_viol,
            "W_rest": W_rest,
            "K_agree": K_agree,
            "K_viol": K_viol,
            "K_rest": K_rest,
        }

    # ------------------------------------------------------------------
    # 3. Run_{A, u} and Read_{A, q}
    # ------------------------------------------------------------------

    def read_relational_state(
        self,
        tau: float = 0.0,
        zeta: float = 0.0,
        override_H: Optional[np.ndarray] = None,
        state_R: Optional[np.ndarray] = None,
        apply_projective_collapse: bool = False,
    ) -> Dict[str, object]:
        """Read the agreement comparison from the current Gaussian state, or from a supplied R.

        The preparation behind this state is a coherent displacement: coherent_write
        adds a mean and leaves the covariance at vacuum. R = m m† + C is the mode
        coherence matrix. rho = R / Tr(R) is the normalized one-particle matrix.
        Neither is the Fock density operator of the coherent state.

        agree_prob_born and agree_prob_port are the conditional ratio
        Tr(R W_+)/Tr(R (W_+ + W_-)). They are not the unconditional probability of
        the W_+ outcome. agree_prob_proj is the Born weight of Pi_agree on rho.
        A projective collapse applies that one-particle instrument. A bright
        coherent port still has no-click probability exp(-intensity).
        """
        ops = self.reference_directions(tau=tau, override_H=override_H)
        b_plus, b_minus = ops["b_plus"], ops["b_minus"]
        Pi_agree, Pi_viol, Pi_perp = ops["Pi_agree"], ops["Pi_viol"], ops["Pi_perp"]
        W_agree, W_viol = ops["W_agree"], ops["W_viol"]
        K_agree, K_viol, K_rest = ops["K_agree"], ops["K_viol"], ops["K_rest"]

        # Validate both the orthogonal projective instrument {Pi_agree, Pi_viol, Pi_perp} and the
        # metric-compensated Lüders instrument {K_agree, K_viol, K_rest} on supp(Pi)
        validate_instrument([[Pi_agree], [Pi_viol], [Pi_perp]], self.system.dim, pi=self.system.Pi, atol=1e-9)
        validate_instrument([[K_agree], [K_viol], [K_rest]], self.system.dim, pi=self.system.Pi, atol=1e-9)

        R = self.system.R if state_R is None else state_R
        eta = float(np.real(np.trace(R)))
        if eta <= 1e-24:
            return {"validity": "Inoperative", "agree_prob": None, "agree_sign": None}
        rho = R / eta

        # Mode-matrix Born weights of the orthogonal instrument, and the conditional
        # pair ratio of the metric-compensated effects. The ratio drops W_rest.
        p_agree_proj = float(np.real(np.trace(rho @ Pi_agree)))
        p_viol_proj = float(np.real(np.trace(rho @ Pi_viol)))
        p_perp_proj = float(np.real(np.trace(rho @ Pi_perp)))
        w_agree_val = float(np.real(np.trace(R @ W_agree)))
        w_viol_val = float(np.real(np.trace(R @ W_viol)))
        w_rest_val = float(np.real(np.trace(R @ ops["W_rest"])))
        w_pair_tot = w_agree_val + w_viol_val
        p_agree_born = (w_agree_val / w_pair_tot) if w_pair_tot > 1e-24 else 0.0
        p_viol_born = (w_viol_val / w_pair_tot) if w_pair_tot > 1e-24 else 0.0

        # 2. Interferometric port intensities via ObeliskSystem.port_intensity (compensated for overlap factor)
        sig = float(self.spec.rule_sign)
        if state_R is None:
            I_plus = self.system.port_intensity(b_plus, zeta=0.0)
            I_minus = self.system.port_intensity(b_minus, zeta=0.0)
            hom_plus = self.system.predict_port_reading(b_plus, zeta=zeta)
            hom_minus = self.system.predict_port_reading(b_minus, zeta=zeta)
        else:
            I_plus = float(np.real(np.vdot(b_plus, R @ b_plus)))
            I_minus = float(np.real(np.vdot(b_minus, R @ b_minus)))
            hom_plus = {"y_pred": 0.0, "predictive_var": 0.5 + (1.0 - float(zeta)) * I_plus}
            hom_minus = {"y_pred": 0.0, "predictive_var": 0.5 + (1.0 - float(zeta)) * I_minus}

        w_plus = (1.0 + sig * self.gamma) * I_plus
        w_minus = (1.0 - sig * self.gamma) * I_minus
        w_tot = w_plus + w_minus
        agree_prob_port = (w_plus / w_tot) if w_tot > 1e-24 else 0.0
        agree_sign_port = ((w_plus - w_minus) / w_tot) if w_tot > 1e-24 else 0.0

        # 3. Direct transported pair coactivity Re((U be)^H R (U bf))
        U = ops["U"]
        be_t = U @ self.be
        bf_t = U @ self.bf
        I_e = float(np.real(np.vdot(be_t, R @ be_t)))
        I_f = float(np.real(np.vdot(bf_t, R @ bf_t)))
        coact_t = float(np.real(np.vdot(be_t, R @ bf_t)))
        denom_ef = math.sqrt(max(I_e * I_f, 1e-30))
        agree_sign_coact = sig * (coact_t / denom_ef)

        collapse_info = None
        if apply_projective_collapse and state_R is None:
            branch = [Pi_agree] if p_agree_born >= 0.5 else [Pi_viol]
            collapse_info = self.system.apply_instrument(
                branch, all_branches_to_validate=[[Pi_agree], [Pi_viol], [Pi_perp]]
            )

        act = self.system.activation()
        return {
            "validity": "Valid",
            "agree_prob_born": p_agree_born,
            "viol_prob_born": p_viol_born,
            "agree_prob_proj": p_agree_proj,
            "rest_weight": w_rest_val,
            "unconditional_agree_weight": w_agree_val / eta,
            "prepared_state": "coherent_displacement",
            "instrument_space": "one_particle_mode_matrix",
            "viol_prob_proj": p_viol_proj,
            "perp_prob_born": p_perp_proj,
            "agree_prob_port": agree_prob_port,
            "agree_sign_port": agree_sign_port,
            "agree_sign_coactivity": agree_sign_coact,
            "I_plus": I_plus,
            "I_minus": I_minus,
            "I_pitch_marginal": I_e,
            "I_call_marginal": I_f,
            "homodyne_plus": hom_plus,
            "homodyne_minus": hom_minus,
            "non_cell_fraction": float(act["non_cell_fraction"]),
            "a_engaged": self.system.a_status().get("engaged"),
            "orthogonality_defect": float(abs(np.vdot(b_plus, b_minus))),
            "collapse_info": collapse_info,
            "collapse_space": None if collapse_info is None else "one_particle_mode_matrix",
        }

    def run_definite_query(
        self,
        pitch_x: int,
        call_c: int,
        tau: float = 0.15,
        gamma: float = 0.2,
        z: Optional[float] = None,
        apply_projective_collapse: bool = False,
    ) -> Dict[str, object]:
        """Complete Encode_A -> Run_{A, tau} -> Read_{A, q_ought} on a definite (pitch_x, call_c) record."""
        enc = self.encode_record(pitch_x, call_c, z=z)
        if float(tau) > 0.0:
            self.system.evolve(float(tau), H=self.system.L, gamma=float(gamma))
        read = self.read_relational_state(tau=tau, apply_projective_collapse=apply_projective_collapse)
        spec = self.spec.spec_definite(pitch_x, call_c, memory_z=self.system.z[0])
        return {
            "encode": enc,
            "read": read,
            "spec": spec,
            "error_prob_born": abs(float(read["agree_prob_born"]) - float(spec["agree_bit"])),
            "error_prob_port": abs(float(read["agree_prob_port"]) - float(spec["agree_bit"])),
            "error_sign_coact": abs(float(read["agree_sign_coactivity"]) - float(spec["agree_sign"])),
        }

    def run_mixture_query(
        self,
        records: Sequence[Tuple[float, int, int]],
        tau: float = 0.15,
        gamma: float = 0.2,
        z: Optional[float] = None,
    ) -> Dict[str, object]:
        """Complete Encode_A -> Run_{A, tau} -> Read_{A, q_ought} on an uncertain mixture (e.g. Alice/Bob)."""
        mix = self.encode_mixture(records, z=z)
        if float(tau) > 0.0:
            mix.mixture.evolve(float(tau), H=self.system.L, gamma=float(gamma))
            mix._sync_constitutive_moments()
        agg = mix.aggregate_moments()
        # Synchronize the constitutive workspace to the evolved aggregate moments and read
        self.system._set_moments(agg["mean"], agg["P_cl"])
        read = self.read_relational_state(tau=tau)
        spec = self.spec.spec_mixture(records, memory_z=self.system.z[0])
        return {
            "aggregate_mean_norm": float(np.linalg.norm(agg["mean"])),
            "between_cov_norm": float(np.linalg.norm(agg["P_between"])),
            "read": read,
            "spec": spec,
            "error_prob_born": abs(float(read["agree_prob_born"]) - float(spec["agree_prob"])),
            "error_prob_port": abs(float(read["agree_prob_port"]) - float(spec["agree_prob"])),
            "error_sign_coact": abs(float(read["agree_sign_coactivity"]) - float(spec["agree_sign"])),
        }

    def record_amplitude(self, pitch_x: int, call_c: int, pitch_weight: complex = 1.0 + 0.0j) -> np.ndarray:
        """Mean of the coherent state written by two separate displacements."""
        if int(pitch_x) not in (-1, 1) or int(call_c) not in (-1, 1):
            raise ValueError("pitch_x and call_c must lie in {-1, +1}")
        a0 = float(self.spec.amplitude)
        return a0 * (float(pitch_x) * complex(pitch_weight) * self.fe + float(call_c) * self.ff)

    @staticmethod
    def coherent_overlap(m_left: np.ndarray, m_right: np.ndarray) -> complex:
        """Multimode coherent-state overlap ⟨m_left|m_right⟩.

        Orthogonal means do not make the coherent states orthogonal. The overlap
        magnitude is exp(−(‖m_left‖² + ‖m_right‖²) / 2) when the means are orthogonal.
        """
        return np.exp(
            -0.5 * np.vdot(m_left, m_left)
            - 0.5 * np.vdot(m_right, m_right)
            + np.vdot(m_left, m_right)
        )

    def compile_fixed_port_weight(self, alpha_fe: complex, alpha_ff: complex) -> Dict[str, object]:
        """Reference-only weight for the fixed call port. Both transfers must be nonzero."""
        fe_amp = complex(alpha_fe)
        ff_amp = complex(alpha_ff)
        if abs(fe_amp) <= 1e-12:
            raise ValueError(
                "transfer amplitude alpha_fe vanishes; the pitch does not reach the call port"
            )
        if abs(ff_amp) <= 1e-12:
            raise ValueError(
                "retained call amplitude alpha_ff vanishes; the fixed-port normalization is undefined"
            )
        w_e = float(self.spec.rule_sign) * (ff_amp / fe_amp)
        norm_unit = 4.0 * (self.spec.amplitude ** 2) * (abs(ff_amp) ** 2)
        return {"w_e": w_e, "agree_intensity_scale": norm_unit}

    # ------------------------------------------------------------------
    # 3b. Single-fixed-port dynamical interference (call port bf unrotated!)
    # ------------------------------------------------------------------

    def fixed_port_transfer_calibration(self, tau: float = 0.18, gamma: float = 0.2,
                                        override_H: Optional[np.ndarray] = None) -> Dict[str, object]:
        """Compile the fixed-port comparison for one generator.

        Pitch and call are written separately. The generator has to carry pitch
        amplitude onto the call port (`α_fe ≠ 0`) and leave call amplitude there
        (`α_ff ≠ 0`). The compiler then sets `w_e = σ_A α_ff / α_fe` from those
        two numbers and from no record. After propagation the fixed port reads
        `α_ff (σ_A x + c)`. The Lean identity holds for every matrix with
        `α_fe ≠ 0`. The normalized ratio also needs `α_ff ≠ 0`, and this method
        refuses both singular cases. `H = 0` makes `α_fe = 0`. Recompiling `w_e`
        for another generator with both amplitudes nonzero restores the comparison.
        Freezing `w_e` and changing the generator does not. `σ_A` is `rule_sign`.
        `apex_alpha` enters only by being the boundary value inside this engine's `H_A`.
        """
        if float(tau) <= 0.0:
            raise ValueError("fixed-port dynamical interference requires tau > 0 (at tau=0, bf^H fe = 0)")
        H = self.system.L if override_H is None else override_H
        H_eff = self.system.Pi @ (0.5 * (H + H.conj().T)) @ self.system.Pi
        gen = float(gamma) * self.system.Pi.astype(complex) + 1j * H_eff
        X_c, _ = self.system.van_loan_step(gen, float(tau))
        alpha_fe = complex(np.vdot(self.bf, X_c @ self.fe))
        alpha_ff = complex(np.vdot(self.bf, X_c @ self.ff))
        compiled = self.compile_fixed_port_weight(alpha_fe, alpha_ff)
        w_e = compiled["w_e"]
        norm_unit = compiled["agree_intensity_scale"]
        return {
            "tau": float(tau),
            "gamma_loss": float(gamma),
            "alpha_fe": alpha_fe,
            "alpha_ff": alpha_ff,
            "w_e": w_e,
            "agree_intensity_scale": norm_unit,
        }

    def run_fixed_port_interference_query(
        self,
        records: Sequence[Tuple[float, int, int]],
        tau: float = 0.18,
        gamma: float = 0.2,
        run_H: Optional[np.ndarray] = None,
        calibration_H: Optional[np.ndarray] = None,
    ) -> Dict[str, object]:
        """Fixed-port comparison. Pitch and call are written separately.

        `w_e` is compiled from `calibration_H` (default `H_A`) and from no record.
        Evolution uses `run_H` (default the same generator). Matching generators
        make the conditional intensity ratio equal the agreement bit. A different
        evolution generator misses it. `H = 0` cannot be compiled.
        """
        cal = self.fixed_port_transfer_calibration(
            tau=tau, gamma=gamma, override_H=calibration_H
        )
        w_e = cal["w_e"]
        scale_unit = cal["agree_intensity_scale"]
        a0 = self.spec.amplitude
        d = self.system.dim

        weights = [float(r[0]) for r in records]
        means: List[np.ndarray] = []
        covs = [np.zeros((2 * d, 2 * d), dtype=float) for _ in records]
        I_f_at_zero = []
        for _, x_k, c_k in records:
            self.reset_to_vacuum()
            # Separate coherent writes on fe and ff
            self.system.coherent_write(float(x_k) * a0 * w_e * self.fe)
            self.system.coherent_write(float(c_k) * a0 * self.ff)
            I_f_at_zero.append(self.system.port_intensity(self.bf, zeta=0.0))
            means.append(self.system.mean.copy())

        self.reset_to_vacuum()
        mix = ConstitutiveCoherentMixture(self.system, weights=weights, means=means, covariances=covs)
        H_evol = self.system.L if run_H is None else run_H
        mix.mixture.evolve(float(tau), H=H_evol, gamma=float(gamma))
        mix._sync_constitutive_moments()
        agg = mix.aggregate_moments()
        self.system._set_moments(agg["mean"], agg["P_cl"])

        # Read ONLY the single fixed, unrotated call port bf!
        I_bf_tau = self.system.port_intensity(self.bf, zeta=0.0)
        hom_bf_tau = self.system.predict_port_reading(self.bf, zeta=0.0)
        agree_prob_fixed_bf = I_bf_tau / scale_unit
        spec = self.spec.spec_mixture(records)
        return {
            "I_bf_at_tau_zero": I_f_at_zero,
            "I_bf_at_tau": I_bf_tau,
            "agree_prob_fixed_bf": agree_prob_fixed_bf,
            "homodyne_bf_at_tau": hom_bf_tau,
            "alpha_fe_abs": abs(cal["alpha_fe"]),
            "alpha_ff_abs": abs(cal["alpha_ff"]),
            "spec_agree_prob": spec["agree_prob"],
            "error_fixed_bf": abs(agree_prob_fixed_bf - float(spec["agree_prob"])),
        }

    # ------------------------------------------------------------------
    # 3c. Fixed native-port call. The rule is in the generator. The port does not move.
    # ------------------------------------------------------------------

    def rule_coupling(self) -> np.ndarray:
        """Hermitian coupling `J = i(|b_e><b_f| - |b_f><b_e|)` on the cell ports.

        On an orthogonal pair, `exp(-i τ λ σ J)` puts amplitude `-sin(τ λ σ)` on the
        call mode. The ports here overlap, so that closed form is the orthogonal
        model; the fixture uses the same operator and checks the sign numerically.
        """
        raw = 1j * (np.outer(self.be, np.conjugate(self.bf)) - np.outer(self.bf, np.conjugate(self.be)))
        herm = 0.5 * (raw + raw.conj().T)
        return self.system.Pi @ herm @ self.system.Pi

    def _fixed_readout_generator(self, rule_scale: float, generator: str, rng: int) -> np.ndarray:
        if generator not in FIXED_READOUT_GENERATORS:
            raise ValueError(f"unknown generator {generator!r}")
        sigma = float(self.spec.rule_sign)
        lam = float(rule_scale)
        J = self.rule_coupling()
        apex = self.system.L
        zero = np.zeros_like(apex)
        if generator in ("random", "random_plus_rule"):
            draw = np.random.default_rng(int(rng))
            shape = apex.shape
            noise = draw.normal(size=shape) + 1j * draw.normal(size=shape)
            random_H = self.system.Pi @ (noise + noise.conj().T) @ self.system.Pi
        else:
            random_H = zero
        table = {
            "apex_plus_rule": apex + sigma * lam * J,
            "rule": sigma * lam * J,
            "apex": apex,
            "zero": zero,
            "random": random_H,
            "random_plus_rule": random_H + sigma * lam * J,
            "flipped_rule": apex - sigma * lam * J,
        }
        return table[generator]

    def run_fixed_readout_call(
        self,
        pitch_x: int,
        *,
        generator: str = "apex_plus_rule",
        tau: float = FIXED_READOUT_TAU,
        rule_scale: float = FIXED_READOUT_LAMBDA,
        floor: float = FIXED_READOUT_FLOOR,
        phase: float = 0.0,
        rng: int = 0,
    ) -> Dict[str, object]:
        """Encode the pitch only, evolve, read the fixed call port at a declared phase.

        No call bit is written. No weight is taken from the propagator. The spec of
        the call is `σ_A x`, which does not depend on `apex_alpha`, `τ`, or `λ`.
        A reading with `|y| < floor` is not a call: the sign of a numerical speck
        is not a decision. Above the floor the decision is `-sign(y)`, the sign of
        the orthogonal-pair amplitude `-sin(τ λ σ)`.
        """
        spec_call = self.spec.required_call(int(pitch_x))
        if spec_call["validity"] != "Valid":
            raise ValueError("pitch_x must be a definite Inside/Outside bit")
        H = self._fixed_readout_generator(rule_scale, generator, rng)
        self.reset_to_vacuum()
        self.system.coherent_write(float(pitch_x) * float(self.spec.amplitude) * self.fe)
        self.system.evolve(float(tau), H=H, gamma=0.0)
        reading = self.system.predict_port_reading(self.bf, zeta=0.0, phase=float(phase))
        y = float(reading["y_pred"])
        if abs(y) < float(floor):
            call: Optional[int] = None
        else:
            call = 1 if y < 0.0 else -1
        return {
            "generator": generator,
            "tau": float(tau),
            "rule_scale": float(rule_scale),
            "floor": float(floor),
            "phase": float(phase),
            "y": y,
            "abs_y": abs(y),
            "call": call,
            "spec_call": int(spec_call["value"]),
            "matches_spec": call == int(spec_call["value"]),
        }

    # ------------------------------------------------------------------
    # 4. Simultaneous "Ought" vs History-Conditioned "Is" via Constitutive Memory
    # ------------------------------------------------------------------

    def train_umpire_history_and_predict(
        self,
        history_records: Sequence[Tuple[float, int, int]],
        query_pitch_x: int,
        query_call_c: int,
        *,
        clamp_scale: float = 1.35,
        hold: float = 6.0,
        settle: float = 6.0,
        dt: float = 0.05,
        probe_eps: float = 0.5,
        t_read: float = 0.5,
        zeta: float = 0.2,
        h_scale: float = 0.02,
    ) -> Dict[str, object]:
        """Write history into z, return the field to vacuum, then answer two questions.

        z is driven by raw pitch-call coactivity xc. Positive z means the learned
        call follows the pitch. For rule_sign +1 that is conformity; for rule_sign
        -1 it is not. The likely-call readout uses H = h_scale H_A, read time
        t_read, and homodyne phase 0. Those are part of the hypothesis. The ought
        query then calls evolve under H_A and does not step K(z), so it coexists
        with the learned response. It does not say that propagation through K(z)
        preserves the normative answer.
        """
        H = float(h_scale) * self.system.L
        # 1. Encode historical pattern (supports both pure episodes and Alice/Bob zero-mean mixtures!)
        mix = self.encode_mixture(history_records, z=-1.0)
        # Scale component means to clamp_scale so the aggregate coactivity exceeds the write threshold
        for comp, (_, x_k, c_k) in zip(mix.mixture._comps, history_records):
            m_k = float(clamp_scale) * (float(x_k) * self.fe + float(c_k) * self.ff)
            comp.mean = self.system.Pi @ m_k
        mix._sync_constitutive_moments()
        agg_hold_mean = [c.mean.copy() for c in mix.mixture._comps]

        n_hold = max(1, int(round(float(hold) / float(dt))))
        for _ in range(n_hold):
            mix.step(float(dt), H=H, freeze=False)
            # Hold the historical record law during the write window
            for comp, m_target in zip(mix.mixture._comps, agg_hold_mean):
                comp.mean = m_target.copy()
            mix._sync_constitutive_moments()
        z_after_write = float(mix.z[0])

        # 2. Release and return the field configuration to the vacuum reference (m = 0, P_cl = 0)
        d = self.system.dim
        self.system.z[0] = z_after_write
        for _ in range(max(1, int(round(float(settle) / float(dt))))):
            self.system.step(float(dt), H=H, freeze=False)
        ret_err = self.system.return_to_reference(
            np.zeros(d, dtype=complex), np.zeros((2 * d, 2 * d), dtype=float),
            wait=0.0, dt=float(dt), H=H,
        )
        z_settled = float(self.system.z[0])

        # 3. Question (b) q_likely_call: inject ONLY query_pitch_x on pitch_cell (call_cell starts at 0),
        #    propagate through the umpire's constitutive generator K(z) + i H, and read call_cell.
        self.reset_to_vacuum(z=z_settled)
        self.system.drive(self.system.dual_probe(0, float(query_pitch_x) * float(probe_eps)))
        self.system.evolve_for(float(t_read), float(dt), H=H, freeze=True)
        call_pred = self.system.predict_port_reading(self.bf, zeta=float(zeta))
        predicted_call_sign = 1 if float(call_pred["y_pred"]) >= 0.0 else -1

        # 4. Question (a) q_ought: on the same system (with z = z_settled!), evaluate whether
        #    (query_pitch_x, query_call_c) conforms to the fixed reference A.
        ought_eval = self.run_definite_query(
            query_pitch_x, query_call_c, tau=0.1, gamma=0.2, z=z_settled
        )
        spec_full = self.spec.spec_definite(query_pitch_x, query_call_c, memory_z=z_settled)
        return {
            "z_after_write": z_after_write,
            "z_settled": z_settled,
            "field_return_error": ret_err["total"],
            "call_port_y_pred": float(call_pred["y_pred"]),
            "predicted_likely_call": predicted_call_sign,
            "spec_likely_call": spec_full["likely_call"],
            "likely_call_matches_spec": predicted_call_sign == spec_full["likely_call"],
            "learned_polarity_matches_rule": spec_full["learned_polarity_matches_rule"],
            "h_scale": float(h_scale),
            "t_read": float(t_read),
            "read_phase": 0.0,
            "ought_call": spec_full["ought_call"],
            "ought_agree_prob_born": ought_eval["read"]["agree_prob_born"],
            "ought_spec_agree_bit": spec_full["agree_bit"],
            "ought_matches_spec": ought_eval["error_prob_born"] < 1e-12,
        }

    # ------------------------------------------------------------------
    # 5. Apex role, Heisenberg pullback equivalence, and resource cost account
    # ------------------------------------------------------------------

    def audit_apex_and_reduction(
        self,
        tau: float = 0.2,
        other_alpha: float = 2.0,
        windows: Sequence[Optional[int]] = (None, 80, 40),
    ) -> Dict[str, object]:
        """Quantify:
          (i) what apex_alpha does vs what happens when the readout mismatches apex_alpha or drops
              the interior modes (projecting onto P_c);
          (ii) the Heisenberg pullback defect ||T^H F_{A,q}(tau) T - E_{A,q}(tau)||_2 across state
               reductions (window truncation and cell refinement).
        """
        # 1. Exact agreement under matched apex_alpha vs mismatched other_alpha and Friedrichs (inf)
        self.encode_record(+1, int(self.spec.rule_sign), z=-1.0)
        self.system.evolve(float(tau), H=self.system.L, gamma=0.2)
        matched = self.read_relational_state(tau=tau)

        # Build alternative reference generators on the same layout for mismatch audit
        ref_other = ApexReference(
            float(other_alpha),
            provenance="mismatch sensitivity control",
            resolution=self.spec.apex_reference.resolution,
            cutoff=self.spec.apex_reference.cutoff,
            window=self.spec.apex_reference.window,
            quadrature=self.spec.apex_reference.quadrature,
        )
        sys_other = ObeliskSystem(
            self.spec.axiom_label, self.cells, roughness_scale="none", reference=ref_other
        )
        # Compare the native port reading at call_cell after evolving under alpha vs other_alpha
        s_a = ObeliskSystem(self.spec.axiom_label, self.cells, roughness_scale="none",
                            reference=self.spec.apex_reference)
        s_a.set_pure_state(s_a.J @ (self.be[: s_a.n_cells] + self.bf[: s_a.n_cells]))
        s_a.evolve(float(tau), H=s_a.L, gamma=0.2)
        s_b = sys_other
        s_b.set_pure_state(s_b.J @ (self.be[: s_b.n_cells] + self.bf[: s_b.n_cells]))
        s_b.evolve(float(tau), H=s_b.L, gamma=0.2)
        native_read_diff_alpha = abs(
            s_a.predict_port_reading(s_a.native_port(self.spec.call_cell), 0.0)["y_pred"]
            - s_b.predict_port_reading(s_b.native_port(self.spec.call_cell), 0.0)["y_pred"]
        )

        # Cell-span projection defect: what happens if we discard the interior-only directions (Pi - P_c)?
        ops_tau = self.reference_directions(tau=tau)
        E_agree_tau = ops_tau["Pi_agree"]
        P_c = self.system.P_c.astype(complex)
        # Heisenberg pullback of the cell-projected observable P_c E_agree(tau) P_c
        cell_only_pullback_defect = float(np.linalg.norm(P_c @ E_agree_tau @ P_c - E_agree_tau, 2))
        rho_tau = self.system.rho
        cell_only_prob = float(np.real(np.trace((P_c @ rho_tau @ P_c) @ E_agree_tau)))

        # 2. Window reduction accuracy against full resolved space (window=None)
        window_rows = []
        full_vals = None
        for w in windows:
            ref_w = ApexReference(
                self.spec.apex_reference.apex_alpha,
                provenance=self.spec.apex_reference.provenance,
                resolution=self.spec.apex_reference.resolution,
                cutoff=self.spec.apex_reference.cutoff,
                window=w,
                quadrature=self.spec.apex_reference.quadrature,
            )
            eng_w = ReferentialComputationEngine(
                UmpireRuleSpec(
                    apex_reference=ref_w,
                    rule_sign=self.spec.rule_sign,
                    pitch_cell=self.spec.pitch_cell,
                    call_cell=self.spec.call_cell,
                    amplitude=self.spec.amplitude,
                ),
                cells=self.cells,
            )
            q_res = eng_w.run_definite_query(+1, int(self.spec.rule_sign), tau=tau, gamma=0.2)
            y_call = eng_w.system.predict_port_reading(eng_w.bf, 0.0)["y_pred"]
            if w is None:
                full_vals = (q_res["read"]["agree_prob_born"], y_call)
            window_rows.append({
                "window": w,
                "state_dim": eng_w.system.dim,
                "n_interior": eng_w.system.n_interior,
                "agree_prob_born": q_res["read"]["agree_prob_born"],
                "call_port_y_pred": y_call,
                "error_vs_full_y_pred": 0.0 if full_vals is None else abs(y_call - full_vals[1]),
            })

        # 3. Heisenberg pullback defect across cell refinement (refine_cells)
        from engine.coherent_bridge.apex_engine import interior_transfer

        refined_cells = list(self.cells) + list(smooth_ring(0.72, 0.45, 4, offset=0.2))
        target_sys, tr_info = self.system.refine_cells(refined_cells)
        T = target_sys.Pi @ interior_transfer(self.system.apex, target_sys.apex).astype(complex) @ self.system.Pi
        # At tau = 0, F_agree on the refined space is built from the carried native ports
        be_new = target_sys.native_port(self.spec.pitch_cell)
        bf_new = target_sys.native_port(self.spec.call_cell)
        sig = float(self.spec.rule_sign)
        gam_new = float(np.real(np.vdot(be_new, bf_new)))
        bp_new = (be_new + sig * bf_new) / math.sqrt(2.0 * (1.0 + sig * gam_new))
        F_agree_0 = np.outer(bp_new, bp_new.conj())
        E_agree_0 = self.reference_directions(tau=0.0)["Pi_agree"]
        # Pullback on span{be, bf}
        U_pair, s_pair, _ = np.linalg.svd(np.column_stack([self.be, self.bf]), full_matrices=False)
        P_pair = U_pair[:, s_pair > 1e-10] @ U_pair[:, s_pair > 1e-10].conj().T
        pullback_0 = T.conj().T @ F_agree_0 @ T
        refine_pullback_defect = float(np.linalg.norm(P_pair @ (pullback_0 - E_agree_0) @ P_pair, 2))

        return {
            "matched_agree_prob": matched["agree_prob_born"],
            "non_cell_fraction_at_tau": matched["non_cell_fraction"],
            "singular_coefficient_sq_at_tau": matched["a_engaged"]["singular_coefficient_sq"],
            "native_read_diff_alpha": native_read_diff_alpha,
            "cell_only_pullback_defect": cell_only_pullback_defect,
            "cell_only_agree_prob": cell_only_prob,
            "cell_only_loss": 1.0 - cell_only_prob,
            "window_reduction": window_rows,
            "refine_pullback_defect_on_pair": refine_pullback_defect,
            "refine_retained_fraction": float(tr_info["retained_fraction"]),
        }

    def cost_account(self, n_shots: int = 40, eps_probe: float = 0.5, zeta: float = 0.2,
                     tau: float = 0.18, gamma: float = 0.2) -> Dict[str, object]:
        """Resource account for the coherent preparation and the two readouts.

        Unweighted energies are the moving-readout encoding m = a0 (x fe + c ff).
        Calibrated energies use the fixed-port weight w_e, including |w_e|.
        A bright coherent port has no-click probability exp(-intensity). There is
        no one-shot certainty for these preparations.
        """
        d = self.system.dim
        n_cells = self.system.n_cells
        n_int = self.system.n_interior
        a0 = self.spec.amplitude
        sig = int(self.spec.rule_sign)
        prep_energy_agree = float(np.real(np.vdot(
            self.record_amplitude(+1, sig), self.record_amplitude(+1, sig)
        )))
        prep_energy_viol = float(np.real(np.vdot(
            self.record_amplitude(+1, -sig), self.record_amplitude(+1, -sig)
        )))
        cal = self.fixed_port_transfer_calibration(tau=tau, gamma=gamma)
        w_e = complex(cal["w_e"])
        m_cal_agree = self.record_amplitude(+1, sig, pitch_weight=w_e)
        m_cal_viol = self.record_amplitude(+1, -sig, pitch_weight=w_e)
        m_agree = self.record_amplitude(+1, sig)
        m_viol = self.record_amplitude(+1, -sig)
        b_plus = self.reference_directions(tau=0.0)["b_plus"]
        bright = float(np.real(np.vdot(b_plus, np.outer(m_agree, m_agree.conj()) @ b_plus)))
        overlap = self.coherent_overlap(m_agree, m_viol)
        probe_vec = self.system.dual_probe(0, eps_probe)
        probe_energy = float(np.real(np.vdot(probe_vec, probe_vec)))
        q_orders = self.spec.apex_reference.quadrature
        return {
            "state_dimension_complex": d,
            "n_cells": n_cells,
            "n_interior_modes": n_int,
            "full_resolved_rank": int(self.system.apex.full_rank) if self.system.apex is not None else n_cells,
            "gaussian_floats_per_component": 2 * d + (2 * d) * (2 * d),
            "constitutive_scalars": len(self.system.pairs),
            "quadrature_points": int(q_orders[0] * q_orders[1] * q_orders[2]),
            "port_overlap_gamma": self.gamma,
            "dual_condition_factor": 1.0 / (1.0 - self.gamma ** 2),
            "preparation_writes_per_record": 2,
            "preparation_energy_agree": prep_energy_agree,
            "preparation_energy_viol": prep_energy_viol,
            "fixed_port_weight_abs": abs(w_e),
            "calibrated_preparation_energy_agree": float(np.real(np.vdot(m_cal_agree, m_cal_agree))),
            "calibrated_preparation_energy_viol": float(np.real(np.vdot(m_cal_viol, m_cal_viol))),
            "bright_port_mean_count": bright,
            "bright_port_no_click_probability": float(math.exp(-bright)),
            "coherent_overlap_agree_violate": complex(overlap),
            "coherent_overlap_magnitude": float(abs(overlap)),
            "encoding_amplitude": a0,
            "homodyne_probe_energy_per_shot": probe_energy,
            "homodyne_total_probe_energy": n_shots * probe_energy,
            "homodyne_retained_power_zeta": zeta,
        }
