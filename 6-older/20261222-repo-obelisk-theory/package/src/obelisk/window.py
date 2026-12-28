# SPDX-License-Identifier: MIT
"""ERA: current. Implements what the approved text states today: the State Law and the gap from a supplied
volume, theory/CURRENT-POSITION.md section 4, lines 130 to 191 (as of main 5b0c7141): L3 and V, the
incompatible pairing (line 150), the State Law (lines 166 to 189), zero net change (line 191); section 2 line
77 for the gap. Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing. Citations below to
theory/THEORY.md are to it as it stood when the module was written; the approved text is
theory/CURRENT-POSITION.md. The current model is stated in theory/CURRENT-POSITION.md (theory/current.md opens
with it in plain words); this module's group and evidence are in package/ERAS.json.

One invocation, two endpoint records, and the State Law.

The calculation uses only fields the caller supplies. theory/THEORY.md is the
source. The assumptions below are part of the result.

Rules and sources:

- Section 2: L1 is 0 or 1 relative to a fixed axiom. No axiom means Absent,
  not a measured zero. This core does not detect an axiom or its operativity.
- Section 4: a supplied state-space volume yields gap = volume - pi/3.
  A supplied gap is used as given. When both are supplied they must agree
  within 1e-9. Coordinates do not produce a volume.
- Section 5: known L2 lies in [0, 1]. Missing L2 stays missing.
- Section 6: raw change is the start gap minus the end gap. L3 is a
  caller-selected normalization of that change. It is not divided by time.
- Section 7: contradictory L1/L2 pairings receive no verdict. A reading
  exists only when A is fixed, L1 is 1, L2 is known and positive, and both
  endpoint gaps are readable. Then V = L2 * L3. Absent, Inoperative,
  Unsigned, contradictory data, and a numeric zero stay distinct.
"""
from __future__ import annotations

from dataclasses import dataclass
import math

from obelisk.geometry import cone_volume
from obelisk.normalize import (
    ADMISSIBLE,
    FORMULA,
    FORMULA_STATUS,
    NORMALIZATION_NAME,
    SIGNED_TANH_FORMULA,
    SIGNED_TANH_NAME,
    THEORY_SOURCE,
    library_conditions,
)

FORMULAS = {NORMALIZATION_NAME: FORMULA, SIGNED_TANH_NAME: SIGNED_TANH_FORMULA}


class InputError(ValueError):
    """The explicit input is invalid. This is not a State Law verdict."""

    def __init__(self, errors: list[str]):
        self.errors = list(errors)
        super().__init__("; ".join(self.errors))


@dataclass(frozen=True)
class NormalizationInput:
    scale: float
    scope: str
    assumptions: str
    name: str = NORMALIZATION_NAME


@dataclass(frozen=True)
class EndpointInput:
    gap: float | None
    gap_source: str
    state_volume: float | None


@dataclass(frozen=True)
class Observation:
    synthetic: bool
    invocation_id: str
    axiom_fixed: bool
    axiom_name: str | None
    invocation_start: float
    invocation_end: float
    window_start: float
    window_end: float
    l1: int | None
    l2: float | None
    start: EndpointInput
    end: EndpointInput
    normalization: NormalizationInput | None
    used_state_volume: bool


LIMITS = (
    "Calculation on declared inputs. It is not an empirical validation or a measurement of a system. "
    "Null is not zero. Only a reading carries L3 and V. A contradictory pairing has no State Law verdict."
)


def assess(payload: object) -> dict:
    """Validate one explicit window and return an inspectable result."""
    if not isinstance(payload, dict):
        raise InputError(["The input must be a JSON object."])
    observation = parse_observation(payload)
    pairing = _contradictory_pairing(observation)
    raw = _raw_change(observation)
    l3 = None
    value = None
    numeric_zero = False
    applied = False
    if pairing:
        status = "contradictory"
        verdict = None
    elif not observation.axiom_fixed:
        status = "absent"
        verdict = "absent"
    elif observation.l1 == 0:
        status = "inoperative"
        verdict = "inoperative"
    elif observation.l2 is None or observation.start.gap is None or observation.end.gap is None:
        status = "unsigned"
        verdict = "unsigned"
    elif observation.normalization is None:
        raise InputError([
            "A reading requires a caller-selected normalization. This core does not select one."
        ])
    else:
        l3 = _canon(ADMISSIBLE[observation.normalization.name](raw, observation.normalization.scale))
        value = _canon(observation.l2 * l3)
        numeric_zero = value == 0.0
        applied = True
        status = "reading"
        verdict = "reading"
    return _result(observation, status, verdict, pairing, raw, l3, value, numeric_zero, applied)


def parse_observation(payload: dict) -> Observation:
    """Parse a JSON object into one observation, or reject it as invalid."""
    errors: list[str] = []
    _reject_unknown(payload, {
        "synthetic", "invocation", "window", "l1", "l2", "endpoints", "normalization",
    }, "", errors)
    synthetic = payload.get("synthetic")
    if synthetic is not True and synthetic is not False:
        errors.append("Field 'synthetic' must be a boolean.")
        synthetic = False
    invocation = _parse_invocation(payload.get("invocation"), errors)
    window = _parse_window(payload.get("window"), errors)
    if invocation and window:
        _check_bounds(invocation, window, errors)
    axiom_fixed = invocation["axiom_fixed"] if invocation else None
    l1 = _parse_l1(payload, axiom_fixed, errors)
    l2 = _parse_l2(payload, errors)
    start, end = _parse_endpoints(payload.get("endpoints"), errors)
    normalization = _parse_normalization(payload, errors)
    if errors or invocation is None or window is None or start is None or end is None:
        raise InputError(errors or ["The input must be a JSON object."])
    return Observation(
        synthetic=bool(synthetic),
        invocation_id=invocation["id"],
        axiom_fixed=invocation["axiom_fixed"],
        axiom_name=invocation["axiom_name"],
        invocation_start=invocation["moment_start"],
        invocation_end=invocation["moment_end"],
        window_start=window["start"],
        window_end=window["end"],
        l1=l1,
        l2=l2,
        start=start,
        end=end,
        normalization=normalization,
        used_state_volume=start.state_volume is not None or end.state_volume is not None,
    )


def _parse_invocation(value: object, errors: list[str]) -> dict | None:
    body = _expect_object(value, "invocation", errors)
    if body is None:
        return None
    _reject_unknown(body, {"id", "axiom", "moment_start", "moment_end"}, "invocation", errors)
    identifier = body.get("id")
    if not isinstance(identifier, str) or not identifier.strip():
        errors.append("Invocation id must be a non-empty string.")
        identifier = ""
    axiom = _parse_axiom(body.get("axiom"), errors)
    moment_start = _finite_real(body.get("moment_start"), "Invocation start", errors)
    moment_end = _finite_real(body.get("moment_end"), "Invocation end", errors)
    if moment_start is not None and moment_end is not None and not moment_start < moment_end:
        errors.append("Invocation end must be greater than invocation start.")
    if axiom is None or moment_start is None or moment_end is None:
        return None
    return {
        "id": identifier.strip(),
        "axiom_fixed": axiom[0],
        "axiom_name": axiom[1],
        "moment_start": moment_start,
        "moment_end": moment_end,
    }


def _parse_axiom(value: object, errors: list[str]) -> tuple[bool, str | None] | None:
    body = _expect_object(value, "invocation.axiom", errors)
    if body is None:
        return None
    _reject_unknown(body, {"fixed", "name"}, "invocation.axiom", errors)
    fixed = body.get("fixed")
    if fixed is not True and fixed is not False:
        errors.append("Field 'axiom.fixed' must be a boolean.")
        return None
    name = body.get("name") if "name" in body else None
    if name is not None:
        if not isinstance(name, str) or not name.strip():
            errors.append(
                "A fixed axiom requires a non-empty name."
                if fixed else "An unfixed axiom must not carry a name."
            )
            return None
        if not fixed:
            errors.append("An unfixed axiom must not carry a name.")
            return None
        return True, name.strip()
    if fixed:
        errors.append("A fixed axiom requires a non-empty name.")
        return None
    return False, None


def _parse_window(value: object, errors: list[str]) -> dict | None:
    body = _expect_object(value, "window", errors)
    if body is None:
        return None
    _reject_unknown(body, {"start", "end", "within_invocation", "l1_constant"}, "window", errors)
    start = _finite_real(body.get("start"), "Window start", errors)
    end = _finite_real(body.get("end"), "Window end", errors)
    if start is not None and end is not None and not start < end:
        errors.append("Window end must be greater than window start.")
    if body.get("within_invocation") is not True:
        errors.append("The window must be declared to lie within one invocation.")
    if body.get("l1_constant") is not True:
        errors.append("The window must be cut so that L1 is constant.")
    if start is None or end is None or not start < end:
        return None
    return {"start": start, "end": end}


def _check_bounds(invocation: dict, window: dict, errors: list[str]) -> None:
    if invocation["moment_start"] < invocation["moment_end"] and (
        window["start"] < invocation["moment_start"] or window["end"] > invocation["moment_end"]
    ):
        errors.append("The window must lie inside the invocation interval.")


def _parse_l1(payload: dict, axiom_fixed: bool | None, errors: list[str]) -> int | None:
    if axiom_fixed is None:
        return None
    present = "l1" in payload and payload["l1"] is not None
    if not axiom_fixed:
        if present:
            errors.append("L1 is defined only relative to a fixed axiom. It is not treated as zero.")
        return None
    if not present:
        errors.append("Operativity L1 is missing. It is not treated as zero.")
        return None
    value = payload["l1"]
    if isinstance(value, bool) or not isinstance(value, int) or value not in (0, 1):
        errors.append("L1 must be the integer 0 or 1.")
        return None
    return value


def _parse_l2(payload: dict, errors: list[str]) -> float | None:
    if "l2" not in payload or payload["l2"] is None:
        return None
    value = payload["l2"]
    if (
        isinstance(value, bool)
        or not isinstance(value, (int, float))
        or not math.isfinite(float(value))
        or not 0.0 <= float(value) <= 1.0
    ):
        errors.append("Known L2 must be finite and lie in [0, 1].")
        return None
    return _canon(float(value))


def _parse_endpoints(value: object, errors: list[str]) -> tuple[EndpointInput | None, EndpointInput | None]:
    body = _expect_object(value, "endpoints", errors)
    if body is None:
        return None, None
    _reject_unknown(body, {"start", "end"}, "endpoints", errors)
    start = _parse_endpoint(body.get("start"), "endpoints.start", errors)
    end = _parse_endpoint(body.get("end"), "endpoints.end", errors)
    return start, end


def _parse_endpoint(value: object, label: str, errors: list[str]) -> EndpointInput | None:
    body = _expect_object(value, label, errors)
    if body is None:
        return None
    _reject_unknown(body, {"gap", "state_volume"}, label, errors)
    gap = _optional_gap(body, errors)
    volume = _optional_state_volume(body, errors)
    gap_was_set = "gap" in body and body["gap"] is not None
    volume_was_set = "state_volume" in body and body["state_volume"] is not None
    if gap_was_set and gap is None:
        return EndpointInput(None, "missing", volume)
    if volume_was_set and volume is None:
        return EndpointInput(gap, "supplied" if gap is not None else "missing", None)
    if gap is not None and volume is not None:
        derived = volume - cone_volume()
        if not math.isclose(gap, derived, rel_tol=0.0, abs_tol=1e-9):
            errors.append("Supplied gap and state volume disagree.")
        return EndpointInput(gap, "supplied", volume)
    if gap is not None:
        return EndpointInput(gap, "supplied", None)
    if volume is not None:
        return EndpointInput(_canon(volume - cone_volume()), "state_volume", volume)
    return EndpointInput(None, "missing", None)


def _optional_gap(body: dict, errors: list[str]) -> float | None:
    if "gap" not in body or body["gap"] is None:
        return None
    value = body["gap"]
    if isinstance(value, bool) or not isinstance(value, (int, float)) or not math.isfinite(float(value)) or float(value) < 0.0:
        errors.append("A gap must be finite and nonnegative.")
        return None
    return _canon(float(value))


def _optional_state_volume(body: dict, errors: list[str]) -> float | None:
    if "state_volume" not in body or body["state_volume"] is None:
        return None
    value = body["state_volume"]
    if isinstance(value, bool) or not isinstance(value, (int, float)) or not math.isfinite(float(value)):
        errors.append("State volume must be finite and at least the reference-cone volume.")
        return None
    volume = float(value)
    if volume < cone_volume():
        errors.append("State volume must be finite and at least the reference-cone volume.")
        return None
    return volume


def _parse_normalization(payload: dict, errors: list[str]) -> NormalizationInput | None:
    if "normalization" not in payload or payload["normalization"] is None:
        return None
    body = _expect_object(payload["normalization"], "normalization", errors)
    if body is None:
        return None
    _reject_unknown(body, {"name", "scale", "scope", "assumptions"}, "normalization", errors)
    name = body.get("name")
    if name not in ADMISSIBLE:
        errors.append(
            f"Unknown normalization {name!r}. This core does not substitute another one."
        )
    scale_value = body.get("scale")
    scale = None
    if (
        isinstance(scale_value, bool)
        or not isinstance(scale_value, (int, float))
        or not math.isfinite(float(scale_value))
        or float(scale_value) <= 0.0
    ):
        errors.append("Normalization scale must be finite and positive.")
    else:
        scale = float(scale_value)
    scope = body.get("scope")
    assumptions = body.get("assumptions")
    if not isinstance(scope, str) or not scope.strip():
        errors.append("Normalization scope must be a non-empty string.")
        scope = ""
    if not isinstance(assumptions, str) or not assumptions.strip():
        errors.append("Normalization assumptions must be a non-empty string.")
        assumptions = ""
    if scale is None or not scope or not assumptions or name not in ADMISSIBLE:
        return None
    return NormalizationInput(scale=scale, scope=scope.strip(), assumptions=assumptions.strip(), name=name)


def _contradictory_pairing(observation: Observation) -> str | None:
    if observation.l1 == 1 and observation.l2 == 0.0:
        return "operative_with_known_zero_activation"
    if observation.l1 == 0 and observation.l2 is not None and observation.l2 > 0.0:
        return "inoperative_with_known_positive_activation"
    return None


def _raw_change(observation: Observation) -> float | None:
    if observation.start.gap is None or observation.end.gap is None:
        return None
    return _canon(observation.start.gap - observation.end.gap)


def _result(
    observation: Observation,
    status: str,
    verdict: str | None,
    pairing: str | None,
    raw: float | None,
    l3: float | None,
    value: float | None,
    numeric_zero: bool,
    applied: bool,
) -> dict:
    sources = [
        "theory/THEORY.md §2 The local reference",
        "theory/THEORY.md §5 Activation: L2",
        "theory/THEORY.md §6 Measured change: L3",
        "theory/THEORY.md §7 The State Law",
    ]
    if observation.used_state_volume:
        sources.insert(1, "theory/THEORY.md §4 The reference geometry")
    assumptions = [
        "Missing evidence stays null and is not coerced to zero.",
        "The supplied L1 is constant on the window because the caller declared the window already cut.",
        "The window lies inside the declared invocation interval.",
        "Endpoint gaps are supplied, or they are a supplied state-space volume minus the reference-cone volume. No coordinate drawing rule is applied.",
        "L1, L2, raw change, L3, and V stay distinct. L1 is not a factor in V.",
        "Results use ordinary floating-point arithmetic.",
    ]
    if observation.normalization is not None:
        assumptions.append("The normalization was selected by the caller for the scope declared in this result.")
    return {
        "status": status,
        "verdict": verdict,
        "synthetic": observation.synthetic,
        "invocation": {
            "id": observation.invocation_id,
            "axiom": {"fixed": observation.axiom_fixed, "name": observation.axiom_name},
            "moment_start": observation.invocation_start,
            "moment_end": observation.invocation_end,
        },
        "window": {
            "start": observation.window_start,
            "end": observation.window_end,
            "convention": "(t', t]",
            "within_invocation": True,
            "l1_constant": True,
        },
        "l1": observation.l1,
        "l2": observation.l2,
        "endpoints": {
            "start": _endpoint_dict(observation.start),
            "end": _endpoint_dict(observation.end),
        },
        "raw_change": raw,
        "normalization": _normalization_dict(observation.normalization, applied),
        "l3": l3,
        "v": value,
        "numeric_zero": numeric_zero,
        "contradictory_pairing": pairing,
        "sources": sources,
        "assumptions": assumptions,
        "limits": LIMITS,
    }


def _endpoint_dict(endpoint: EndpointInput) -> dict:
    body = {"gap": endpoint.gap, "gap_source": endpoint.gap_source}
    if endpoint.state_volume is not None:
        body["state_volume"] = endpoint.state_volume
        body["cone_volume"] = cone_volume()
    return body


def _normalization_dict(choice: NormalizationInput | None, applied: bool) -> dict | None:
    if choice is None:
        return None
    return {
        "name": choice.name,
        "scale": choice.scale,
        "formula": FORMULAS[choice.name],
        "formula_status": FORMULA_STATUS,
        "scope": choice.scope,
        "assumptions": choice.assumptions,
        "library_conditions": library_conditions(),
        "applied": applied,
        "source": THEORY_SOURCE,
    }


def _expect_object(value: object, label: str, errors: list[str]) -> dict | None:
    if not isinstance(value, dict):
        errors.append(f"Field {label!r} must be an object.")
        return None
    return value


def _reject_unknown(body: dict, allowed: set[str], prefix: str, errors: list[str]) -> None:
    for key in sorted(set(body) - allowed):
        name = f"{prefix}.{key}" if prefix else key
        errors.append(f"Unknown field {name!r}.")


def _finite_real(value: object, label: str, errors: list[str]) -> float | None:
    if isinstance(value, bool) or not isinstance(value, (int, float)) or not math.isfinite(float(value)):
        errors.append(f"{label} must be finite.")
        return None
    return float(value)


def _canon(number: float) -> float:
    return 0.0 if number == 0.0 else float(number)
