"""Exact finite research instruments; witness choices, never corpus scoring.

Legacy Adoption/adoption identifiers store bounded participant activation scores;
scalar() also exposes auxiliary statistics that need not qualify as system L2.
report() enforces the current operative boundary, without selecting an aggregator.
"""

from dataclasses import dataclass
from fractions import Fraction as Q
from typing import Literal


@dataclass(frozen=True)
class Participant:
    identity: str
    adoption: Q | None
    weight: Q
    beliefs: frozenset[str]
    group: str


@dataclass(frozen=True)
class Adoption:
    participants: tuple[Participant, ...]
    links: frozenset[tuple[str, str]]

    def __post_init__(self) -> None:
        ids = [p.identity for p in self.participants]
        if len(set(ids)) != len(ids):
            raise ValueError("participant identities must be unique")
        if any(p.weight <= 0 for p in self.participants):
            raise ValueError("weights must be positive")
        if any(p.adoption is not None and not 0 <= p.adoption <= 1 for p in self.participants):
            raise ValueError("adoption outside declared scale")
        if any(a not in ids or b not in ids for a, b in self.links):
            raise ValueError("unknown network participant")

    def scalar(self, choice: Literal["mean", "median"]) -> Q | None:
        # Complete-case observation is a chosen witness policy, not author-ratified.
        if not self.participants or any(p.adoption is None for p in self.participants):
            return None
        pairs = [(p.adoption, p.weight) for p in self.participants if p.adoption is not None]
        if choice == "mean":
            return sum((a * w for a, w in pairs), Q(0)) / sum((w for _, w in pairs), Q(0))
        if choice == "median":
            # Explicit lower weighted median, including its tie convention.
            total = sum((w for _, w in pairs), Q(0))
            cumulative = Q(0)
            for value, weight in sorted(pairs):
                cumulative += weight
                if 2 * cumulative >= total:
                    return value
        raise ValueError("undeclared scalar readout")


@dataclass(frozen=True)
class Invocation:
    axiom: str
    receptor_tenets: frozenset[str]

    @property
    def l1(self) -> bool:
        # Tenet flags supplied as evidence; this does not detect consciousness.
        return bool(self.receptor_tenets)


@dataclass(frozen=True)
class Report:
    state: Literal["absent", "inoperative", "unsigned", "measured"]
    axiom: str | None
    value: Q | None
    reasons: tuple[str, ...]


def report(invocation: Invocation | None, l2: Q | None, l3: Q | None) -> Report:
    if invocation is None:
        return Report("absent", None, None, ("no_selected_axiom",))
    if l2 is not None:
        if not 0 <= l2 <= 1:
            raise ValueError("activation outside declared bounds")
        if invocation.l1 != (l2 > 0):
            raise ValueError("incompatible operativity and system activation readout")
    if l3 is not None and not -1 <= l3 <= 1:
        raise ValueError("dynamics outside declared bounds")
    if not invocation.l1:
        return Report("inoperative", invocation.axiom, None, ("no_tenet_observation",))
    if l2 is None or l3 is None:
        reasons = tuple(
            x
            for x, missing in [
                ("activation_missing", l2 is None),
                ("dynamics_unsigned", l3 is None),
            ]
            if missing
        )
        return Report("unsigned", invocation.axiom, None, reasons)
    causes = ("l3_zero",) if l3 == 0 else ()
    return Report("measured", invocation.axiom, l2 * l3, causes)


def normalized_growth(gap_rate: Q, reference_rate: Q) -> Q:
    if reference_rate <= 0:
        raise ValueError("positive reference rate with matching units required")
    return -gap_rate / (reference_rate + abs(gap_rate))


def cone_gap_factor(q: Q) -> Q:
    """Gap volume divided by fixed positive cone volume for homothety1+q."""
    if q <= 0:
        raise ValueError("finite material state requires strictly positive gap")
    return (1 + q) ** 3 - 1


def permitted(region: frozenset[int]) -> bool:
    return bool(region)


def entailed(region: frozenset[int], worlds: frozenset[int]) -> bool:
    if not worlds or not region <= worlds:
        raise ValueError("inhabited semantic universe required")
    return region == worlds
