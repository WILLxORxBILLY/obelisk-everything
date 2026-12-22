# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: elements placed as labelled cells whose place changes between records (W-090) and read through the
archived drawings (W-085, W-086). Rulings: W-090 (2026-11-10, "a fixed place"); W-085 (2026-11-10, "the tent
is dead"); W-086 (2026-11-10, "archive it. no longer part of the theory"). Agent-written 2026-11-14 (tracker
#231); it adopts and retires nothing. The current model is stated in theory/CURRENT-POSITION.md
(theory/current.md opens with it in plain words); this module's group and evidence are in package/ERAS.json.
Parts in another group: ArrayWorld, Trajectory, enumerate_states, build_mdp, simulate, random_world
(not-settled). Every other public name here is history.

World W2: self-sorting arrays as an Obelisk application.

Source world: Zhang, Goldstein and Levin, "Classical Sorting Algorithms as a
Model of Morphogenesis" (arXiv 2401.05375): cell-view sorting, frozen cells
(movable and immovable), chimeric algotypes, delayed gratification (the
paper's words).

Vocabulary. The source paper calls each array entry a "cell". Here that
entry is an *element* (``element_wants``, "frozen element", "algotype of an
element"), to keep it apart from the theory's cell (theory/changes/TC-020,
Will 2026-10-22: the labelled occupant of A's space whose height and azimuth
may change). Each element is placed as one theory cell, labelled by its
value; the placement is the declared mapping below, a world choice.

Application mapping, declared here (theory/THEORY.md section 9, the eight
declarations). The owner is obelisk-lab. Nothing below is a theory claim.

1. Scope and reference. The system is one array of n elements with values
   0..n-1. A is "ascending order" fixed by construction: the sorted array.
   A is operative (L1 = 1) throughout a run because every element rule
   references the order. Under the A-swap control, A is "descending order";
   the application still declares L1 = 1 so that the L2 instrument must
   expose the mismatch as a contradictory pairing.
2. Objects. Each element is one theory cell, labelled "v<value>"; identity
   across records is by that label and is exact. Its place at a record
   follows from its position in the array through the declared mapping.
3. Coordinates (``CellMapping``; a world choice, not fixed by the theory).
   The default ``VALUE_MAPPING`` is the pre-TC-020 placement: height of
   element v is (v + 1) / (n + 1), its place on the axis that A orders;
   azimuth is 2*pi*v/n, a placement with no declared meaning (THEORY
   section 4 allows placement without a claim; results must not change
   under a rotation of this assignment); departure is |position - target| / n,
   zero exactly when the element is in its sorted place. Under it each
   cell keeps one height and one azimuth for the whole run (it can only
   draw in or out), which was the fixed-ray encoding TC-020 withdrew as
   theory; it stays available as a world choice. ``POSITION_MAPPING`` is a
   second declared choice: same height and departure, azimuth 2*pi*position/n,
   so a cell turns when its element moves. Neither carries a meaning for the
   input/output or local/global poles; there is no honest one in this world.
4. State space. The candidate drawing rules implemented in obelisk.drawing,
   shadow and sector, are computed side by side; the hull is kept as a
   labelled reference only, not an L3 candidate (TC-020, D16). No rule is
   selected (D6).
5. Records and windows. A record is the array at a step boundary. A window is
   W consecutive scheduler steps. Runs end when the array is sorted or at a
   step cap.
6. Activation. L2 is the signed, normalised MEG of the system-level policy
   over the window's decisions, with A's utility u(s) = order agreement
   (1 - inversions / C(n, 2)) and the intact dynamics as the environment
   model (obelisk.meg; see build_mdp). Elements carry no per-cell
   activation; L2 is the one supplied scalar per window.
7. Normalization. Two admissible maps with scale = gap of the shadow rule at
   the first record of the run (declared per run, before any reading).
8. Evidence limits. The world is synthetic and fully observed. The
   scheduler is the only randomness. Frozen elements and algotypes are
   environment facts known to the MEG environment model.

The module needs numpy (optional extra ``worlds``).
"""
from __future__ import annotations

import itertools
import math
from dataclasses import dataclass, field

try:
    import numpy as np
except ImportError as exc:  # pragma: no cover
    raise ImportError("obelisk.worlds.sorting needs numpy: install the 'worlds' extra.") from exc

from obelisk.cells import Cell, Configuration
from obelisk.geometry import Place
from obelisk.meg import FiniteMDP

BUBBLE = "bubble"
INSERTION = "insertion"
MOVABLE = "movable"
IMMOVABLE = "immovable"


@dataclass(frozen=True)
class ArrayWorld:
    """One array configuration: size, algotype per value, frozen status per value."""

    n: int
    algotype: tuple[str, ...]
    frozen: tuple[str | None, ...]
    descending: bool = False  # the A-swap control: the instrument's A is descending order; element rules never change

    @property
    def n_actions(self) -> int:
        return self.n  # swaps (0..n-2) plus "none" (n-1)

    @property
    def none_action(self) -> int:
        return self.n - 1

    def target(self, value: int) -> int:
        return (self.n - 1 - value) if self.descending else value

    def sortedness(self, state: tuple[int, ...]) -> float:
        """The source paper's Sortedness Value: share of elements in their A place."""
        return sum(1 for i, v in enumerate(state) if self.target(v) == i) / self.n

    def order_agreement(self, state: tuple[int, ...]) -> float:
        """Utility for the MEG environment: 1 - inversions / C(n, 2) under A.

        Every adjacent swap changes the inversion count by exactly one, so
        each decision is unambiguously toward or away from A. Sortedness
        leaves many ties (a swap between two misplaced elements changes nothing)
        and is kept as the paper's reporting metric, not as the utility.
        """
        ranks = [self.target(v) for v in state]
        inversions = sum(1 for i in range(self.n) for j in range(i + 1, self.n) if ranks[i] > ranks[j])
        return 1.0 - inversions / (self.n * (self.n - 1) / 2)

    def is_sorted(self, state: tuple[int, ...]) -> bool:
        """The world's own stop condition: ascending order, whatever the instrument's A."""
        return all(v == i for i, v in enumerate(state))

    def step(self, state: tuple[int, ...], action: int) -> tuple[int, ...]:
        """Deterministic environment: a swap fails if it touches an immovable element."""
        if action == self.none_action:
            return state
        i = action
        a, b = state[i], state[i + 1]
        if self.frozen[a] == IMMOVABLE or self.frozen[b] == IMMOVABLE:
            return state
        new = list(state)
        new[i], new[i + 1] = b, a
        return tuple(new)

    def element_wants(self, state: tuple[int, ...], position: int) -> list[int]:
        """Swaps the element at this position wants, by its algotype (the paper's cell-view rules)."""
        v = state[position]
        if self.frozen[v] is not None:
            return []  # a frozen element never initiates a move
        wants: list[int] = []
        # Element rules always sort ascending by value. The A-swap control changes
        # only what the instrument takes as A (target, sortedness, departure).
        if self.algotype[v] == BUBBLE:
            if position > 0 and state[position - 1] > v:
                wants.append(position - 1)
            if position < self.n - 1 and state[position + 1] < v:
                wants.append(position)
        elif self.algotype[v] == INSERTION:
            prefix = list(state[:position])
            if position > 0 and prefix == sorted(prefix) and prefix[-1] > v:
                wants.append(position - 1)
        else:
            raise ValueError(f"Unknown algotype {self.algotype[v]!r}.")
        return wants

    def cell_wants(self, state: tuple[int, ...], position: int) -> list[int]:
        """Deprecated name of ``element_wants`` (the source paper's "cell"; not the theory's cell)."""
        return self.element_wants(state, position)

    def policy(self, state: tuple[int, ...]) -> "np.ndarray":
        """System-level decision distribution: uniform scheduler over elements."""
        probs = np.zeros(self.n_actions)
        for position in range(self.n):
            wants = self.element_wants(state, position)
            if not wants:
                probs[self.none_action] += 1.0 / self.n
            else:
                for w in wants:
                    probs[w] += 1.0 / (self.n * len(wants))
        return probs


def enumerate_states(n: int) -> tuple[list[tuple[int, ...]], dict[tuple[int, ...], int]]:
    states = list(itertools.permutations(range(n)))
    return states, {s: i for i, s in enumerate(states)}


def build_mdp(world: ArrayWorld, states: list[tuple[int, ...]], index: dict[tuple[int, ...], int]) -> FiniteMDP:
    """The MEG environment model: intact dynamics and A's utility.

    Declared choice: the environment the instrument models is the intact
    array, with every swap succeeding. L2 is how strongly the system takes A
    as its reference, not whether its attempts succeed (THEORY section 5:
    L2 does not mean correctness or achieved progress). A damaged element's
    futile attempt toward A therefore still counts as goal-directed. The
    simulated world keeps the real frozen dynamics.
    """
    intact = ArrayWorld(world.n, world.algotype, tuple([None] * world.n), world.descending)
    successor = np.zeros((len(states), world.n_actions), dtype=np.int64)
    utility = np.zeros(len(states))
    for i, s in enumerate(states):
        utility[i] = world.order_agreement(s)
        for a in range(world.n_actions):
            successor[i, a] = index[intact.step(s, a)]
    return FiniteMDP(successor, utility)


@dataclass
class Trajectory:
    states: list[tuple[int, ...]] = field(default_factory=list)  # length T+1
    actions: list[int] = field(default_factory=list)  # length T
    sorted_at: int | None = None


def simulate(world: ArrayWorld, start: tuple[int, ...], rng: "np.random.Generator", step_cap: int, random_walk: bool = False) -> Trajectory:
    """Run the scheduler until sorted or the cap. random_walk ignores every element rule."""
    traj = Trajectory(states=[start])
    state = start
    for t in range(step_cap):
        if world.is_sorted(state):
            traj.sorted_at = t
            break
        if random_walk:
            action = int(rng.integers(world.n_actions))
        else:
            probs = world.policy(state)
            action = int(rng.choice(world.n_actions, p=probs))
        state = world.step(state, action)
        traj.actions.append(action)
        traj.states.append(state)
    else:
        if world.is_sorted(state):
            traj.sorted_at = step_cap
    return traj


@dataclass(frozen=True)
class CellMapping:
    """How an element's value and array position place it as a theory cell (declaration 3).

    A world choice, declared by name; the theory fixes none of it.
    """

    name: str
    azimuth_by: str  # "value" or "position"

    def cell(self, world: ArrayWorld, position: int, value: int, rotation: float = 0.0) -> Cell:
        height = (value + 1) / (world.n + 1)
        index = value if self.azimuth_by == "value" else position
        theta = 2.0 * math.pi * index / world.n + rotation
        departure = abs(position - world.target(value)) / world.n
        return Cell(f"v{value}", height, theta, departure)


VALUE_MAPPING = CellMapping("height and azimuth by value (pre-TC-020 placement)", "value")
POSITION_MAPPING = CellMapping("height by value, azimuth by array position", "position")


def configuration(
    world: ArrayWorld, state: tuple[int, ...], rotation: float = 0.0, mapping: CellMapping = VALUE_MAPPING
) -> Configuration:
    """The labelled cells of one record under a declared mapping (declarations 2 and 3)."""
    return Configuration(mapping.cell(world, position, v, rotation) for position, v in enumerate(state))


def places(world: ArrayWorld, state: tuple[int, ...], rotation: float = 0.0) -> list[Place]:
    """Places of every element at one record, in array order (old API; VALUE_MAPPING)."""
    return [VALUE_MAPPING.cell(world, position, v, rotation).place() for position, v in enumerate(state)]


def random_world(n: int, condition: str, rng: "np.random.Generator", n_frozen: int = 1, descending: bool = False) -> ArrayWorld:
    """Conditions: intact, frozen-movable, frozen-immovable, chimeric."""
    algotype = [BUBBLE] * n
    frozen: list[str | None] = [None] * n
    if condition == "intact":
        pass
    elif condition == "frozen-movable":
        for v in rng.choice(n, size=n_frozen, replace=False):
            frozen[int(v)] = MOVABLE
    elif condition == "frozen-immovable":
        for v in rng.choice(n, size=n_frozen, replace=False):
            frozen[int(v)] = IMMOVABLE
    elif condition == "chimeric":
        algotype = [BUBBLE if rng.random() < 0.5 else INSERTION for _ in range(n)]
        if all(a == algotype[0] for a in algotype):
            algotype[0] = INSERTION if algotype[0] == BUBBLE else BUBBLE
    else:
        raise ValueError(f"Unknown condition {condition!r}.")
    return ArrayWorld(n, tuple(algotype), tuple(frozen), descending)


__all__ = [
    "ArrayWorld",
    "BUBBLE",
    "CellMapping",
    "IMMOVABLE",
    "INSERTION",
    "MOVABLE",
    "POSITION_MAPPING",
    "Trajectory",
    "VALUE_MAPPING",
    "build_mdp",
    "configuration",
    "enumerate_states",
    "places",
    "random_world",
    "simulate",
]
