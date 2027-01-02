"""Data-only calculations for v6 studies. This never imports an experimental script."""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, pairwise, product
from math import log2, prod

import numpy as np

from . import dynamics, geometry, quantum, science
from . import input_science_boundaries as boundaries
from . import input_science_code as code
from . import input_science_dyn as dyn
from . import input_science_games as gm
from . import input_science_loops as lp
from ._native.seam import tunnelling_controls as tunnel
from .boundary import Invalid
from .science import _MAT2 as mat2
from .science import _PAIR as pair
from .science import _RATIONAL as rat
from .science import _TRIPLE as triple
from .science import _array as arr
from .science import _fixed as fixed
from .science import _frac as frac
from .science import _int as integer
from .science import _object as obj
from .science import _show as show
from .science import _vec as vec

ROUTES = {}


def add(names, family, description, schema, func, example):
    for job in names.split():
        if job in ROUTES:
            raise RuntimeError("Duplicate research operation")
        ROUTES[job] = (family, description, schema, func, example)


def use(jobs, tool, example):
    for module in [dynamics, geometry, quantum, science]:
        if tool in module.TOOLS:
            description, schema, func = module.TOOLS[tool]
            add(jobs, tool, description, schema, func, example)
            return
    raise RuntimeError("Unknown packaged calculation")


use(
    "dynamics_divider",
    "dynamics",
    {
        "transition": [[1, 0, 0], [0, 0, 1], [0, 1, 0]],
        "read": [[1, 0, "1/2"], [0, 1, "1/2"]],
        "lift": [[1, 0], [0, 1], [0, 0]],
        "initial": [0, 1, 0],
        "s": 1,
        "t": 2,
    },
)
use(
    "dynamics_fusion_shadow",
    "science_fusion",
    {"characters": [[[1, 0], [1, 0]], [[1, 0], [-1, 0]]], "word": [1, 1, 1]},
)
use(
    "dynamics_cell_holonomy",
    "science_transport",
    {"ports": [[[1, 0], [0, 0]], [[0, 0], [1, 0]], [[1, 0], [1, 0]]], "cells": [[0, 1], [1, 2], [2, 0]]},
)
use(
    "games_chsh",
    "science_xor",
    {
        "masks": ["1010", "1001", "0110", "0101"],
        "targets": "0001",
        "bell_axes": [[1, 0], [0, 1], [1, 1], [1, -1]],
    },
)
use("games_port_graph", "science_ports", {"edges": [[0, 1], [1, 2], [2, 0], [2, 3]]})
use(
    "games_three_strategy",
    "science_replicator",
    {"payoffs": [[0, -1, 1], [1, 0, -1], [-1, 1, 0]], "mix": ["1/2", "1/4", "1/4"]},
)
use("games_two_port_ess", "two_port_game", {"payoffs": [1, 2, 2, 1]})
use(
    "games_two_port_gluing",
    "science_gluing",
    {"edges": [[0, 1], [1, 2]], "weights": ["1/2", "1/3"], "ports": [0, 2], "other": "1/2"},
)
use("information_memory_vs_action", "science_pencil", {"a": [[1, 0], [0, -1]], "b": [[0, 1], [1, 0]]})
use("emergence_tomography", "science_tomography", {"field": "real", "probes": ["IX", "ZZ", "YY"]})
use(
    "sandwich_code_boundaries",
    "science_boundary",
    {"generators": [[1, 0, 2, 0], [0, 1, 0, 0]], "other": [[0, 1, 0, 2], [1, 0, 0, 0]]},
)
use("sandwich_ising_pairing_gram", "science_pairing", {"endpoints": 8})
use(
    "lightcone",
    "quantum_wave",
    {
        "boundary_u": [0, 0, 0, 0, 0],
        "boundary_v": [0, 0.25, 0.8, 0.25, 0],
        "du": 0.1,
        "dv": 0.1,
        "mass_squared": 1,
        "coupling": 0.5,
    },
)
use(
    "unitary_example_apex_resolved",
    "quantum_apex",
    {
        "alpha": -2,
        "cells": [[0.92, 0.8, 0], [0.8, 0.55, 0.39269908169872414]],
        "prepare": 0,
        "times": [0, 0.1, 0.2, 0.3, 0.4],
    },
)
use(
    "unitary_wilczek_zee_holonomy",
    "quantum_holonomy",
    {"loop": [[[1, 0], [0, 0]], [[0.5, 0.5], [0.5, 0.5]], [[0.5, [0, -0.5]], [[0, 0.5], 0.5]]]},
)

use(
    "games_magic_square",
    "science_xor",
    {
        "masks": ["111000000", "000111000", "000000111", "100100100", "010010010", "001001001"],
        "targets": "000001",
        "paulis": ["XI", "IX", "XX", "IZ", "ZI", "ZZ", "XZ", "ZX", "YY"],
    },
)


def ghz(data):
    out = science.xor_game(data)
    words = data["observables"]
    if (
        len(words) != len(data["targets"])
        or len({len(w) for w in words}) != 1
        or any(set(w) - set("IXYZ") for w in words)
    ):
        raise Invalid("Supply one equally wide Pauli word per equation.")
    # Signed commuting generators have a common +1 eigenspace iff -I is absent.
    if any(not science._commute(a, b) for a, b in combinations(words, 2)):
        raise Invalid("Joint GHZ observables must commute.")
    basis = {}
    for i, (word, sign) in enumerate(zip(words, data["targets"])):
        x, z, phase = science._pauli_product([word])
        phase = (phase + 2 * int(sign)) % 4
        subset = 1 << i
        while x or z:
            pivot = (x | (z << 32)).bit_length()
            if pivot not in basis:
                basis[pivot] = (x, z, phase, subset)
                break
            u, v, t, sel = basis[pivot]
            phase = (phase + t + 2 * (z & u).bit_count()) % 4
            x ^= u
            z ^= v
            subset ^= sel
        else:
            if phase != 0:
                return {
                    **out,
                    "joint_eigenspace_dimension": 0,
                    "incompatible_rows": [j for j in range(i + 1) if subset >> j & 1],
                }
    return {
        **out,
        "joint_eigenspace_dimension": 1 << (len(words[0]) - len(basis)),
        "scope": "The supplied observables define the joint eigenvalue test. Check their correspondence to the classical local questions separately.",
    }


add(
    "games_ghz",
    "pauli_parity",
    "Compare XOR masks on local answers with a signed commuting family of supplied Pauli observables.",
    obj(
        {
            "masks": arr(science._bits(14), 32),
            "targets": science._bits(32),
            "observables": arr(science._PAULI, 32),
        },
        "masks",
        "targets",
        "observables",
    ),
    ghz,
    {
        "masks": ["101010", "100101", "011001", "010110"],
        "targets": "0111",
        "observables": ["XXX", "XZZ", "ZXZ", "ZZX"],
    },
)


def ordered(data):
    ms = vec(data["points"])
    if ms[0] < 0 or any(a >= b for a, b in pairwise(ms)):
        raise Invalid("Use strictly increasing nonnegative conic parameters.")
    return ms


def flow(A, m):
    a, b, c = A
    d = 1 - (a * a + b * c) * m * m
    if d <= 0:
        raise Invalid("Point leaves the flow chart. Require (a²+bc)m² < 1.")
    p, q = 2 / d - 1, 2 * m / d
    return [[p + q * a, q * b], [q * c, p - q * a]]


def divisibility(matrices):
    shadows = [dyn.shadow(M) for M in matrices]
    worst = None
    bad = []
    for j in range(len(shadows)):
        for i in range(j):
            x = dyn.min_divider(shadows[i], shadows[j])
            if x is None:
                # A collapsed input has identical columns. Its output must too.
                if shadows[j][0][0] != shadows[j][0][1]:
                    bad.append([i, j])
            else:
                worst = x if worst is None else min(x, worst)
                if x < 0:
                    bad.append([i, j])
    return {
        "divisible": not bad,
        "indivisible_pairs": len(bad),
        "first_fail": bad[0] if bad else None,
        "minimum_nonsingular_entry": None if worst is None else str(worst),
        "first_rows": [show(row[0]) for row in shadows],
    }


def flow_reading(data):
    B = list(map(vec, data.get("basis", [[1, 0], [0, 1]])))
    if dyn.bracket(*B) == 0:
        raise Invalid("The reading basis must be invertible.")
    A = dyn.in_reading(vec(data["generator"]), B)
    _, b, c = A
    out = divisibility([flow(A, m) for m in ordered(data)])
    return {
        **out,
        "in_basis": show(A),
        "fixed_product": str(-b * c),
        "collapse_q_squared": str(-1 / (2 * b * c)) if b * c < 0 else None,
    }


def shared(data):
    a, b = vec(data["left"])
    c, d = vec(data["right"])
    mats = [dyn.mm(flow((a, b, 0), m), flow((c, d, 0), m)) for m in ordered(data)]
    out = divisibility(mats)
    x = [fracrow[0][1] for fracrow in map(dyn.shadow, mats)]
    return {**out, "x": show(x), "x_nondecreasing": x == sorted(x)}


def unitary(data):
    w, x, y = vec(data["axis"])
    if w * w + x * x + y * y != 1:
        raise Invalid("Use a rational unit axis [w, Re z, Im z].")
    mus = [dyn.mu((1 - m * m) / (1 + m * m), 2 * m / (1 + m * m), w) for m in ordered(data)]
    bad = [[i, j] for j in range(len(mus)) for i in range(j) if not dyn.divides(mus[i], mus[j])]
    return {
        "mu": show(mus),
        "divisible": not bad,
        "first_fail": bad[0] if bad else None,
        "chi": None if w == -1 else str(-(1 - w) / (1 + w)),
    }


_points = arr(rat, 48, 2)
add(
    "dynamics_flow_shadow dynamics_reading_shadow",
    "flow_reading",
    "Supply a traceless generator [a,b,c] = [[a,b],[c,-a]], optional basis by columns and increasing stereographic parameters. Check all shadow dividers exactly.",
    obj({"generator": triple, "points": _points, "basis": mat2}, "generator", "points"),
    flow_reading,
    {"generator": [0, -1, 1], "basis": [[1, 0], [0, 1]], "points": [0, "1/4", "1/2", 1]},
)
add(
    "dynamics_shared_port_shadow",
    "shared_shadow",
    "Two upper-triangular traceless generators [diagonal,off_diagonal] at supplied common conic parameters.",
    obj({"left": pair, "right": pair, "points": _points}, "left", "right", "points"),
    shared,
    {"left": [1, 1], "right": ["1/2", -1], "points": [0, "1/4", "1/2"]},
)
add(
    "dynamics_unitary_shadow",
    "unitary_circle",
    "Supply [w, Re z, Im z] on the rational unit sphere and increasing circle parameters. Exact symmetric shadow tests.",
    obj({"axis": triple, "points": _points}, "axis", "points"),
    unitary,
    {"axis": ["1/3", "2/3", "2/3"], "points": [0, "1/2", 1, 2]},
)


def consolidation(data):
    n = data["size"]
    states = list(product(range(4), repeat=n))
    ops = []
    for k in ("braids", "twists"):
        for i, j in data.get(k, []):
            if i == j or max(i, j) >= n:
                raise Invalid("Choose two different in-range positions.")
            ops.append((dyn.braid if k == "braids" else dyn.twist)(i, j))
    marks = list(map(vec, data.get("marks", [[1, 0], [0, 0], [0, 1], [1, 1]])))

    def obs(t):
        return tuple(sum(marks[x][k] for x in t) for k in range(2))

    return {
        "state_count": len(states),
        "raw_observations": len(set(map(obs, states))),
        "stable_classes": dyn.coarsest(states, obs, ops),
    }


_moves = arr(fixed(integer(0, 5), 2), 15, 0)
add(
    "dynamics_consolidation",
    "braided_rails",
    "Coarsest refinement of two additive rails under your ordered braid and twist generators. Four optional custom mark pairs.",
    obj({"size": integer(2, 6), "braids": _moves, "twists": _moves, "marks": fixed(pair, 4)}, "size"),
    consolidation,
    {"size": 3, "braids": [[1, 2]], "twists": [[0, 1]]},
)


def memory(data):
    lam, r = frac(data["contrast"]), frac(data["turn"])
    triangle = [vec(p) for p in data["triangle"]]
    if not (0 <= lam <= 1 and 0 <= r <= 1) or any(abs(c) > 1 for p in triangle for c in p):
        raise Invalid(
            "Contrasts belong in [0,1], triangle vertices in the unit square centered at 0 with bounds ±1."
        )
    a, b, c = triangle
    if (a[0] - b[0]) * (a[1] - c[1]) == (a[1] - b[1]) * (a[0] - c[0]):
        raise Invalid("Choose a nondegenerate triangle.")
    ps = [vec(p) for p in data["points"]] if "points" in data else dyn.diamond(lam)
    return {
        "contains": [dyn.in_triangle(p, *triangle) for p in ps],
        "carries_supplied_turn": all(dyn.in_triangle((-r * z, r * x), *triangle) for x, z in triangle),
        "four_cycle_tests": list(dyn.quarter_turn_chain(r)),
        "reference_triangle_turn": dyn.three_state_turn(r),
        "wide_turn": dyn.wide_turn(r) if r else None,
        "three_state_spectral_bound": 3 * r * r <= 1,
        "diamond_grid_triangle_count": dyn.triangles_holding(lam, data["grid"]) if "grid" in data else None,
    }


add(
    "dynamics_memory",
    "triangle_turn",
    "Test arbitrary preparations or a contrast diamond against a triangle, noisy rotation and spectral constraints. Optional square-edge grid search.",
    obj(
        {
            "contrast": rat,
            "turn": rat,
            "triangle": fixed(pair, 3),
            "points": arr(pair, 128),
            "grid": integer(1, 8),
        },
        "contrast",
        "turn",
        "triangle",
    ),
    memory,
    {"contrast": "2/3", "turn": "1/2", "triangle": [[-1, -1], [1, "-1/3"], ["-1/3", 1]]},
)


def parity(data):
    n = data["agents"]
    bias = frac(data["bias"])
    if abs(bias) > 1:
        raise Invalid("Use a bias in [-1,1].")
    N = 1 << n
    state = data.get("state", 0)
    if state >= N:
        raise Invalid("Current sign word is out of range.")
    masks = data.get("coalitions", list(range(1, N)))
    if any(mask >= N for mask in masks):
        raise Invalid("Invalid coalition mask.")

    def sign(i):
        return (-1) ** i.bit_count()

    prob = [(1 + bias * sign(i ^ state)) / N for i in range(N)]
    failed = []
    for mask in masks:
        joint = Counter()
        for i, p in enumerate(prob):
            joint[(i & mask, sign(i))] += p
        if any(v != (1 + bias * sign(state) * s) / (2 << mask.bit_count()) for (_, s), v in joint.items()):
            failed.append(mask)
    return {
        "law": show(prob),
        "entropy_bits": -sum(float(x) * log2(float(x)) for x in prob if x),
        "predictive_classes": 2 if bias else 1,
        "parity_kept": str((1 + bias) / 2),
        "nonuniform_given_parity": failed,
        "scope": "Each bit encodes a negative sign. Tests joint uniformity times parity law on selected coalitions.",
    }


add(
    "dynamics_parity games_shared_parity",
    "parity_transition",
    "Exact conditional law and coalition factorization from any current sign word and parity bias.",
    obj(
        {
            "agents": integer(2, 8),
            "bias": rat,
            "state": integer(0, 255),
            "coalitions": arr(integer(1, 255), 255),
        },
        "agents",
        "bias",
    ),
    parity,
    {"agents": 3, "bias": "-1/3", "state": 3},
)


def port_loop(data):
    pauli = {"X": lp.X, "Y": lp.Y, "Z": lp.Z, "I": lp.I2}
    selected = lp.kron(lp.P0, lp.I2)
    branches = [selected]
    for item in data["steps"]:
        word = item["observable"]
        if len(word) != 2 or set(word) - pauli.keys():
            raise Invalid("Use two Pauli letters.")
        obs = lp.kron(pauli[word[0]], pauli[word[1]])
        selected = lp.mm(lp.proj(obs, item["outcome"]), selected)
        branches = [lp.mm(lp.proj(obs, v), p) for p in branches for v in (1, -1)]
    channel = lp.internal_channel([selected])
    complete = lp.scal(lp.c(0), lp.eye(4))
    for K in branches:
        complete = lp.madd(complete, lp.mm(lp.dag(K), K))
    return {
        "selected_channel": channel,
        "unrecorded_channel": lp.internal_channel(branches),
        "complete": lp.eq(complete, lp.kron(lp.P0, lp.I2)),
        "selected_probability_mixed": channel["I"]["I"],
    }


_step = obj(
    {
        "observable": {"type": "string", "pattern": "^[IXYZ]{2}$", "maxLength": 2},
        "outcome": {"type": "integer", "enum": [-1, 1]},
    },
    "observable",
    "outcome",
)
add(
    "dynamics_port_loops",
    "sharp_port_loop",
    "Prepare the first qubit in |0>. Apply Pauli projectors in order. Report the selected and unrecorded internal channels over Gaussian rationals.",
    obj({"steps": arr(_step, 6)}, "steps"),
    port_loop,
    {"steps": [{"observable": w, "outcome": 1} for w in ("XI", "YZ", "ZI")]},
)


def hypergraph(data):
    edges = data["edges"]
    if any(len(set(e)) != len(e) for e in edges) or prod(map(len, edges)) > 32768:
        raise Invalid("Use distinct ports per edge and at most 32,768 pure profiles.")
    w = Counter()
    for e in edges:
        for v in e:
            w[v] += F(1, len(e))
    best = None
    minima = rests = moves = 0
    for state in product(*edges):
        load = Counter(state)
        value = sum(n * n for n in load.values())
        if best is None or value < best:
            best = value
            minima = 0
            witness = list(state)
        minima += value == best
        stable = True
        for i, e in enumerate(edges):
            for v in e:
                if state[i] == v:
                    continue
                moves += 1
                if load[v] + 1 < load[state[i]]:
                    stable = False
        rests += stable
    return {
        "minimum_sum_squared_loads": best,
        "one_minimizer": witness,
        "minimizers": minima,
        "pure_rests": rests,
        "moves_checked": moves,
        "weighted_degrees": [[v, str(w[v])] for v in sorted(w)],
        "uniform_rest": all(len({w[v] for v in e}) == 1 for e in edges),
    }


add(
    "games_hypergraph",
    "hypergraph",
    "Enumerate congestion equilibria and potential minima for arbitrary agents with 2–6 ports each.",
    obj({"edges": arr(arr(integer(0, 63), 6, 2), 15)}, "edges"),
    hypergraph,
    {"edges": [[0, 1, 2], [2, 3], [0, 2, 3]]},
)


def agent_graph(data):
    dirs = list(map(vec, data["directions"]))
    edges = data["edges"]
    if any(not gm.br(a, b) for a, b in combinations(dirs, 2)) or any(not any(p) for p in dirs):
        raise Invalid("Use distinct nonzero projective directions.")
    if any(max(e) >= len(dirs) or e[0] == e[1] for e in edges) or len(set(map(frozenset, edges))) != len(
        edges
    ):
        raise Invalid("Supply simple edges over existing port indices.")
    A = [gm.element(dirs[x], dirs[y]) for x, y in edges]
    m = len(A)
    T = [[F(0)] * m for _ in A]
    counts = Counter()
    for i, j in combinations(range(m), 2):
        r = prod(gm.br(dirs[a], dirs[b]) for a in edges[i] for b in edges[j])
        counts["linked" if r < 0 else "unlinked" if r > 0 else "shared"] += 1
    for i, j, k in combinations(range(m), 3):
        e, f, g = (set(edges[x]) for x in [i, j, k])
        if e & f and f & g and g & e:
            counts["stars" if e & f & g else "triangles"] += 1
            t = gm.tr(gm.mul(A[i], gm.comm(A[j], A[k])))
            for x, y in [(i, j), (j, k), (k, i)]:
                T[x][y] += t
                T[y][x] -= t
    bad = next(([i, j, k] for i, j, k in combinations(range(m), 3) if T[i][j] + T[j][k] + T[k][i]), None)
    return {
        "counts": dict(counts),
        "population_game": list(map(show, T)),
        "coboundary": bad is None,
        "nonzero_cycle": bad,
        **science.ports({"edges": edges}),
    }


add(
    "games_triangle_graph",
    "port_triangles",
    "Rational homogeneous directions and distinct undirected edges. Compute linking, triples, cycle defect and congestion.",
    obj({"directions": arr(pair, 16, 2), "edges": arr(fixed(integer(0, 15), 2), 12)}, "directions", "edges"),
    agent_graph,
    {"directions": [[0, 1], [1, 1], [2, 1]], "edges": [[0, 1], [1, 2], [0, 2]]},
)


def cubic(data):
    a, b, c, d = vec(data["payoffs"])
    s = frac(data["share"])
    if not 0 <= s <= 1:
        raise Invalid("Choose a share in [0,1].")
    p, q = a - c, b - d
    point = q / (q - p) if q != p else None
    interior = point is not None and 0 < point < 1
    return {
        **geometry._game((a, b, c, d)),
        "payoff_differences": show([p, q]),
        "replicator_rate": str(s * (1 - s) * (p * s + q * (1 - s))),
        "discriminant": str((p * q) ** 2),
        "every_point_rests": not (p or q),
        "interior_rest": str(point) if interior else None,
        "interior_attracting": p < q if interior else None,
        "cross_ratio": str(p / q) if q else None,
        "projective_commutator_realisable": p == q,
        "hessian_discriminant": str(-3 * (p * q) ** 2),
    }


add(
    "games_cubic",
    "replicator_cubic",
    "Exact cubic, ESS and projective stability for a row-major symmetric two-strategy game and share.",
    obj({"payoffs": fixed(rat, 4), "share": rat}, "payoffs", "share"),
    cubic,
    {"payoffs": [1, 4, 2, 0], "share": "3/4"},
)


def response(data):
    atoms = vec(data["responses"])
    weights = vec(data["weights"])
    if (
        not all(atoms)
        or len(set(atoms)) != len(atoms)
        or len(weights) != len(atoms)
        or min(weights) < 0
        or sum(weights) != 1
    ):
        raise Invalid("Use distinct nonzero responses with matching probability weights.")
    w = dict(zip(atoms, weights))
    top = [x for x in w if w[x] == max(weights)]
    symmetric = all(w.get(1 / x, 0) == w[x] for x in w)
    result = {
        "symmetric_under_inversion": symmetric,
        "maximizers": show(top),
        "strict_harmonic": top == [-1],
        "collision": str(sum(v * v for v in weights)),
    }
    if "population" in data:
        s = vec(data["population"])
        if len(s) != len(atoms) or min(s) < 0 or sum(s) != 1:
            raise Invalid("Supply an initial population probability vector.")
        raw = [x * y ** data.get("steps", 1) for x, y in zip(s, weights)]
        if not sum(raw):
            raise Invalid("Mean response payoff vanishes.")
        result["final_population"] = show(x / sum(raw) for x in raw)
    return result


add(
    "games_response_game",
    "response_law",
    "Test arbitrary rational multiplier laws and iterate payoff-weighted selection.",
    obj(
        {
            "responses": arr(rat, 16),
            "weights": arr(rat, 16),
            "population": arr(rat, 16),
            "steps": integer(1, 12),
        },
        "responses",
        "weights",
    ),
    response,
    {
        "responses": [1, -1, 2, "1/2"],
        "weights": ["1/8", "5/8", "1/8", "1/8"],
        "population": ["1/2", "1/2", 0, 0],
        "steps": 2,
    },
)


def complex_ports(data):
    z = [gm.G(*vec(x)) for x in data["points"]]
    if len(set(z)) < 4:
        raise Invalid("Four distinct complex points are required.")
    pts = [(x, gm.G(1)) for x in z]
    n, d = gm.num(*pts), gm.den(*pts)
    r = n / d

    def display(t):
        return show([t.re, t.im])

    result = {
        "cross_ratio": display(r),
        "tau": display(((n + d) / (n - d)) * ((n + d) / (n - d))),
        "circle_or_line": gm.concyclic_det(z),
        "linked": r.im == 0 and r.re < 0,
    }
    if "change" in data:
        A = [gm.G(*vec(x)) for x in data["change"]]
        if not gm.det(A).n2():
            raise Invalid("Projective change must be invertible.")
        moved = [gm.app(A, p) for p in pts]
        result["invariant"] = gm.num(*moved) / gm.den(*moved) == r
    return result


add(
    "games_complex_ports",
    "complex_cross_ratio",
    "Four distinct affine complex points [real,imag], optional row-major complex projective transform. Gaussian rational invariants.",
    obj({"points": fixed(pair, 4), "change": fixed(pair, 4)}, "points"),
    complex_ports,
    {"points": [[1, 0], [-1, 0], [0, 1], [0, -1]], "change": [[1, 0], [0, 1], [0, 0], [1, 0]]},
)


def commutator(data):
    A = [(a, b, c, -a) for a, b, c in map(vec, data["agents"])]
    S = tuple(map(sum, zip(*A)))
    h = frac(data["step"])
    pos, neg = gm.add(gm.I, gm.sc(h / 2, S)), gm.sub(gm.I, gm.sc(h / 2, S))
    if not gm.det(neg):
        raise Invalid("Cayley transform at a pole.")
    M = gm.mul(gm.inv(neg), pos)
    C = gm.I
    for _ in range(data.get("steps", 1)):
        C = gm.mul(M, C)
    inv = gm.inv(C)
    B = [gm.mul(gm.mul(C, x), inv) for x in A]

    def pairs(X):
        return [gm.tr(gm.mul(u, v)) for u, v in combinations(X, 2)]

    def triples(X):
        return [gm.tr(gm.mul(u, gm.comm(v, w))) for u, v, w in combinations(X, 3)]

    return {
        "evolved": [show(b[:3]) for b in B],
        "transform": show(C),
        "sum_preserved": tuple(map(sum, zip(*B))) == S,
        "squares_preserved": list(map(gm.sq, A)) == list(map(gm.sq, B)),
        "pair_traces_preserved": pairs(A) == pairs(B),
        "triple_traces_preserved": triples(A) == triples(B),
        "euler_changes_square": any(gm.sq(gm.add(x, gm.sc(h, gm.comm(x, S)))) != gm.sq(x) for x in A),
    }


add(
    "games_commutator",
    "cayley_population",
    "Conjugate traceless generators [a,b,c] by the Cayley transform of their sum. Compare Euler's step.",
    obj({"agents": arr(triple, 8, 2), "step": rat, "steps": integer(1, 6)}, "agents", "step"),
    commutator,
    {"agents": [[1, 0, 0], [0, 1, 1], [0, -1, 1]], "step": "1/5", "steps": 3},
)


def two_cells(data):
    rho = list(map(vec, data["joint"]))
    A, B = [list(map(vec, data[k])) for k in ("left", "right")]
    if any(list(map(list, zip(*m))) != m for m in (rho, A, B)):
        raise Invalid("Use symmetric rational matrices.")
    J = [[0, -1], [1, 0]]
    X = [[0, 1], [1, 0]]
    Q = gm.kron(J, J)
    R = gm.kron(J, X)
    c, s = vec(data["circle"])
    if c * c + s * s != 1:
        raise Invalid("Choose a rational unit circle point.")
    P = gm.kron(A, B)
    U = [[c * (i == j) + s * R[i][j] for j in range(4)] for i in range(4)]

    def tr(m):
        return sum(m[i][i] for i in range(4))

    def read(m):
        return tr(dyn4(m, P))

    def dyn4(m, n):
        return [[sum(x * y for x, y in zip(a, b)) for b in zip(*n)] for a in m]

    def evolve(m):
        return dyn4(dyn4(U, m), list(zip(*U)))

    joint = evolve(rho)
    return {
        "initial_reading": str(read(rho)),
        "coupled_reading": str(read(joint)),
        "hidden_sensitivity_before": str(read(Q)),
        "hidden_sensitivity_after": str(read(evolve(Q))),
        "coupled_diagonal": show(joint[k][k] for k in range(4)),
        "scope": "Exact real symmetric forms. No state positivity or effect bounds inferred.",
    }


add(
    "games_two_cells",
    "real_joint_probe",
    "Joint 4x4 real symmetric form, two local symmetric probes and a rational point [c,s] for U=cI+s(J⊗X).",
    obj(
        {"joint": fixed(fixed(rat, 4), 4), "left": mat2, "right": mat2, "circle": pair},
        "joint",
        "left",
        "right",
        "circle",
    ),
    two_cells,
    {
        "joint": [["1/2", 0, 0, "1/2"], [0, 0, 0, 0], [0, 0, 0, 0], ["1/2", 0, 0, "1/2"]],
        "left": [[1, 0], [0, 1]],
        "right": [[1, 0], [0, -1]],
        "circle": ["3/5", "4/5"],
    },
)


def form(data):
    t, x, z = vec(data["form"])
    ports = [vec(p) for p in data["directions"]]
    if any(not any(p) for p in ports):
        raise Invalid("Directions must be nonzero.")
    values = [gm.val(t, x, z, *p) for p in ports]
    d = t * t - x * x - z * z
    return {
        "determinant": str(d),
        "type": "degenerate" if not d else "definite" if d > 0 else "indefinite",
        "values": show(values),
        "null_indices": [i for i, v in enumerate(values) if not v],
        "contact_xz": [show(gm.contact(t, *p)) for p in ports],
        "brackets": [show(gm.br(p, q) for q in ports) for p in ports],
    }


add(
    "emergence",
    "binary_form",
    "Evaluate rational signed geometry, zero directions, contact and brackets of a binary form [t,x,z] on arbitrary directions [u,v].",
    obj({"form": triple, "directions": arr(pair, 16)}, "form", "directions"),
    form,
    {"form": [1, 0, 1], "directions": [[0, 1], [1, 0], [1, -1]]},
)


def code_orbit(data):
    gens = list(map(tuple, data["generators"]))
    # Closure is bounded by 4^8, the full ambient module.
    words = {(0,) * 8}
    for g in gens:
        if g in words:
            continue
        twice = code.add4(g, g)
        words |= {code.add4(w, v) for w in words for v in (g, twice, code.add4(g, twice))}
    residue = code.span2([sum((x % 2) << i for i, x in enumerate(g)) for g in gens])
    singular = all(code.bq(u) == 0 for u in residue)
    orth = all(code.beta4(x, y) == 0 for x in gens for y in gens)
    # Every action is bijective, so inclusion of the generators suffices.
    stabilizer = sum(all(code.act_word(g, x) in words for x in gens) for g in code.group())
    out = {
        "order": len(words),
        "residue_rank": code.rank(residue),
        "totally_singular_residue": singular,
        "self_orthogonal": orth,
        "self_dual": orth and len(words) == 256,
        "even": all(code.q4(w) == 0 for w in words),
        "group_order": 6144,
        "stabilizer": stabilizer,
        "orbit_size": 6144 // stabilizer,
    }
    if singular:
        _, total, even = code.lifts_of(residue)
        out["lifts"] = {"total": total, "even": even, "odd": total - even}
    return out


add(
    "sandwich_four_block sandwich_four_block_orbits",
    "four_block_code",
    "Generators in (Z/4)^8 as [a1,…,a4,b1,…,b4]. Compute the code orbit, stabilizer, exact residue lifts, parity and self-duality.",
    obj({"generators": arr(fixed(integer(0, 3), 8), 12)}, "generators"),
    code_orbit,
    {"generators": [[1, 0, 0, 0, 2, 0, 0, 0], [0, 2, 0, 0, 0, 0, 0, 0]]},
)


def kw(data):
    from ._native.unitary import stochastic_kw

    out = quantum.shadow(data["flow"])
    n = data["sites"]
    H = quantum.ising({"sites": n})
    if "couplings" in data:
        vals = data["couplings"]
        if len(vals) != n:
            raise Invalid("Supply one pair [bond,field] per site.")
        X = [stochastic_kw.site_op(stochastic_kw.SX, k, n) for k in range(n)]
        Z = [stochastic_kw.site_op(stochastic_kw.SZ, k, n) for k in range(n)]
        custom = -sum(a * (Z[k] @ Z[(k + 1) % n]) + b * X[k] for k, (a, b) in enumerate(vals))
        D = stochastic_kw.kramers_wannier(n)
        H["custom_hamiltonian_commutator_error"] = float(np.max(abs(D @ custom - custom @ D)))
    return {"unitary_flow": out, "periodic_chain": H}


add(
    "stochastic",
    "stochastic_kw",
    "Custom Hamiltonian shadow over two times, plus Kramers-Wannier duality on a periodic ring with optional per-site [bond,field] couplings.",
    obj(
        {
            "flow": quantum.TOOLS["quantum_shadow"][1],
            "sites": integer(2, 6),
            "couplings": arr(fixed(quantum._number(-100, 100), 2), 6, 2),
        },
        "flow",
        "sites",
    ),
    kw,
    {
        "flow": {"hamiltonian": [[0, 1], [1, 0]], "start": 0.7, "end": 0.9},
        "sites": 3,
        "couplings": [[1, 1], [1, 0.5], [1, 1]],
    },
)


def scattering(data):
    P = list(map(vec, data["transfer"]))
    c, s = vec(data["lead"])
    n = data["copies"]
    if dyn.bracket(*P) != 1 or c * c + s * s != 1 or not s:
        raise Invalid("Require determinant one and a unit [cos,sin] pair with nonzero sine.")
    pn = tunnel.mat_pow_frac(P, n)
    x = tunnel.excess_frac(c, s, pn)
    q = (F(1), -c, F(0))
    cosh = tunnel.lor_frac(q, tunnel.pull_frac(pn, q)) / (s * s)
    transmission = 4 * s * s / (4 * s * s + x)
    u = tunnel.cheb_frac((P[0][0] + P[1][1]) / 2, n)
    out = {
        "powered_transfer": list(map(show, pn)),
        "transmission": str(transmission),
        "chebyshev_identity": u * u * tunnel.excess_frac(c, s, P) == x,
        "cosh_distance": str(cosh),
        "lorentz_identity": (1 + cosh) * transmission == 2,
    }
    if "complex_wave" in data:
        out["invariant_hermitian_dimension_numeric"] = tunnel.invariant_hermitian_dim(
            quantum._matrix(data["complex_wave"], 2)
        )
    if "barrier" in data:
        info = data["barrier"]
        phi = np.asarray(info["phases"])
        sites = len(phi) - 2
        k = np.arctan2(float(s), float(c))
        if abs(float(s)) < 1e-5:
            raise Invalid("Gauge check too near a band edge.")

        def value(phases):
            transfer = tunnel.gauge_transform_barrier(k, info["potential"], sites, phases)
            if np.linalg.cond(transfer) > 1e10:
                raise Invalid("Gauge control is ill-conditioned.")
            W = tunnel.transfer_to_wave_W(transfer, k)
            return float(1 / abs(W[0, 0]) ** 2)

        base = value(np.zeros_like(phi))
        gauge = value(phi)
        out.update(barrier_transmission=base, gauged_transmission=gauge, gauge_error=abs(base - gauge))
    return out


add(
    "tunnelling",
    "transfer_chain",
    "Exact transmission of an SL(2,Q) chain on a rational lead. Optional numerical complex holonomy and independent barrier gauge controls. Phases include both outer sites.",
    obj(
        {
            "transfer": mat2,
            "lead": pair,
            "copies": integer(1, 24),
            "complex_wave": fixed(fixed(quantum._ENTRY, 2), 2),
            "barrier": obj(
                {"potential": quantum._number(-5, 5), "phases": arr(quantum._number(-20, 20), 10, 3)},
                "potential",
                "phases",
            ),
        },
        "transfer",
        "lead",
        "copies",
    ),
    scattering,
    {
        "transfer": [[1, 1], [0, 1]],
        "lead": ["3/5", "4/5"],
        "copies": 3,
        "barrier": {"potential": 1.5, "phases": [0, 0.1, -0.2, 0]},
    },
)


def fermion(data):
    tp, tl, tr = data["bond"], data["left_temperature"], data["right_temperature"]
    sizes = data["intervals"]
    if sorted(set(sizes)) != sizes:
        raise Invalid("Interval lengths must increase strictly.")
    n = data.get("modes", 2048)
    if n < 4 * max(sizes):
        raise Invalid("Provide at least four modes per interval site.")
    k = (np.arange(n) + 0.5) * np.pi / n
    eps = -2 * np.cos(k)
    f = 1 / (1 + np.exp(eps / tl))
    g = 1 / (1 + np.exp(eps / tr))
    z = np.exp(2j * k)
    t = tp * (1 - z) / (1 - tp * tp * z)
    r = z * (tp * t - 1)
    x = np.arange(1 - max(sizes), 1 + max(sizes))
    dim = len(x)
    C = np.zeros((dim, dim), complex)
    ident = np.zeros_like(C)
    for index in range(0, n, 128):
        sl = slice(index, index + 128)
        for points, weights in [(x, f), (1 - x, g)]:
            phase = np.exp(1j * k[sl, None] * points)
            wave = np.where(points <= 0, phase + r[sl, None] * phase.conj(), t[sl, None] * phase)
            C += (wave.conj().T @ (wave * weights[sl, None])) / (2 * n)
            ident += (wave.conj().T @ wave) / (2 * n)

    def entropy(vals):
        p = np.clip(vals, 1e-300, 1 - 1e-16)
        return -p * np.log(p) - (1 - p) * np.log1p(-p)

    def S(mask):
        return float(entropy(np.linalg.eigvalsh(C[np.ix_(mask, mask)])).sum())

    mutual = []
    for size in sizes:
        left = (x <= 0) & (x > -size)
        right = (x >= 1) & (x <= size)
        mutual.append(S(left) + S(right) - S(left | right))
    T = abs(t) ** 2
    mixing = entropy(T * f + (1 - T) * g) + entropy(T * g + (1 - T) * f) - entropy(f) - entropy(g)
    start = min(2, len(sizes) - 2)
    centered = np.array(sizes[start:]) - np.mean(sizes[start:])
    return {
        **quantum.seam(data),
        "completeness_error": float(np.max(abs(ident - np.eye(dim)))),
        "intervals": sizes,
        "mutual_information_nats": mutual,
        "predicted_slope": float(mixing.mean() / 2),
        "fitted_slope": float(centered @ mutual[start:] / (centered @ centered)),
    }


_fermion_props = {
    **quantum.TOOLS["quantum_seam"][1]["properties"],
    "intervals": arr(integer(1, 120), 12, 2),
    "modes": integer(128, 4096),
}
add(
    "seam_seam_fermion",
    "fermion_intervals",
    "Weak-bond scattering and site correlations. Numerical mutual information on supplied paired interval lengths.",
    obj(_fermion_props, "bond", "left_temperature", "right_temperature", "intervals"),
    fermion,
    {"bond": 0.6, "left_temperature": 2, "right_temperature": 0.5, "intervals": [4, 8, 16, 24]},
)


def modular(data):
    # firstlaw2.py and modcomm2.py share the same right-hand correlation at unit transmission.
    # Fixed-order split quadrature computes all separations in one pass.
    from mpmath import mp

    with mp.workdps(56):
        tl, tr, tp = [
            mp.mpf(str(v)) for v in (data["left_temperature"], data["right_temperature"], data.get("bond", 1))
        ]
        a, b, c = data["regions"]
        n = a + b + c
        if n > 48:
            raise Invalid("Use at most 48 sites across all three regions.")
        k0 = mp.pi / 2
        cuts = {mp.mpf(0), k0, mp.pi}
        for width in (tl, tr):
            for factor in (2, 14, 48):
                if width * factor < k0:
                    cuts.update([k0 - width * factor, k0 + width * factor])
        if 0 < tp < 1:
            for scale in (1, 12, 140):
                width = scale * (1 - tp)
                if width < k0:
                    cuts.update([width, mp.pi - width])
        nodes, weights = mp.gauss_quadrature(data.get("order", 40), "legendre")
        corr = [mp.mpc(0)] * n
        energy = mp.mpf(0)
        for left, right in zip(sorted(cuts), sorted(cuts)[1:]):
            for node, weight in zip(nodes, weights):
                k = (right + left + (right - left) * node) / 2
                w = weight * (right - left) / (4 * mp.pi)
                eps = -2 * mp.cos(k)
                f = 1 / (1 + mp.exp(eps / tl))
                g = 1 / (1 + mp.exp(eps / tr))
                v = 2 * mp.sin(k)
                T = (tp * v) ** 2 / ((1 - tp**2) ** 2 + (tp * v) ** 2)
                alpha = T * f + (1 - T) * g
                energy += w * v * eps * T * (f - g)
                phase = mp.exp(mp.j * k)
                u = mp.mpc(1)
                for d in range(n):
                    corr[d] += w * (alpha * u + g * u.conjugate())
                    u *= phase
        C = mp.matrix(n, n)
        for i in range(n):
            for j in range(n):
                C[i, j] = corr[j - i] if j >= i else corr[i - j].conjugate()

        def padded(lo, hi):
            vals, V = mp.eigh(C[lo:hi, lo:hi])
            if min(vals) <= 0 or max(vals) >= 1:
                raise Invalid("Insufficient precision for this occupation spectrum.")
            out = mp.zeros(n)
            out[lo:hi, lo:hi] = V * mp.diag([mp.log((1 - x) / x) for x in vals]) * V.H
            return out

        AB = padded(0, a + b)
        BC = padded(a, n)
        comm = AB * BC - BC * AB
        jmod = mp.j * sum(C[i, j] * mp.conj(comm[i, j]) for i in range(n) for j in range(n))

        def eta(t):
            def h(x):
                return mp.sinh(mp.pi * t * x / 2)

            return h(a) * h(c) / (h(a + b) * h(b + c))

        geom = mp.pi**2 * a * b * c * n / (3 * (a + b) * (b + c)) * energy
        return {
            "modular_commutator": float(jmod.real),
            "imaginary_residual": float(jmod.imag),
            "heat_current": float(energy),
            "geometric_current": float(geom),
            "thermal_eta_prediction": float(mp.pi / 3 * (eta(tl) - eta(tr))) if tp == 1 else None,
            "scope": "Numerical split Gauss-Legendre quadrature at 56 decimal working digits. No certified error bound.",
        }


_temperature = quantum._number(0.002, 10)
add(
    "seam_firstlaw2 seam_modcomm2",
    "modular_commutator",
    "Right-side seam modular commutator and energy current. Three lengths total ≤48, omit bond for clean chain. Compare quadrature orders to assess stability.",
    obj(
        {
            "regions": fixed(integer(1, 32), 3),
            "left_temperature": _temperature,
            "right_temperature": _temperature,
            "bond": quantum._number(0, 1),
            "order": integer(24, 56),
        },
        "regions",
        "left_temperature",
        "right_temperature",
    ),
    modular,
    {"left_temperature": 0.3, "right_temperature": 0.15, "regions": [4, 4, 4]},
)


def wyner(data):
    from . import input_science_wyner as w

    estimate = science.parity(data)
    lam = abs(frac(data["bias"]))
    n = data["agents"]
    if lam in (0, 1):
        return {**estimate, "bracket_bits": [str((n - 1) * lam)] * 2}
    stats = {"intervals": 0}
    lower = None
    if n >= 3:
        a, _ = w.tangent_bracket(n)
        z = a**n
        if lam <= z:
            slope = w.rup(n * w.f_bounds(a)[1] / z)
            small = w.rdown(slope * (1 - F(1, 10**9)))
            eps = F(1, 20)
            if w.near_zero_ok(n, small, eps) and w.minorant_ok(n, F(0), small, eps, stats=stats):
                lower, upper = small * lam, slope * lam
    if lower is None:
        lo, hi = F(0), F(1)
        for _ in range(48):
            m = (lo + hi) / 2
            if m**n < lam:
                lo = m
            else:
                hi = m
        slope = w.rdown(w.fp_bounds(lo)[0] / lo ** (n - 1))
        intercept = w.rdown(n * w.f_bounds(lo)[0] - slope * lo**n - F(1, 10**9))
        if w.minorant_ok(n, intercept, slope, stats=stats):
            lower = intercept + slope * lam
            upper = n * w.f_bounds(hi)[1]
    if lower is None:
        return {**estimate, "bracket_bits": None, "scope": "Minorant check inconclusive."}
    flo, fhi = w.f_bounds(lam)
    l2lo, l2hi = w.ln2()
    return {
        **estimate,
        "bracket_bits": show([w.rdown(max(F(0), lower - fhi) / l2hi), w.rup((upper - flo) / l2lo)]),
        "intervals_checked": stats["intervals"],
        "scope": "Rational minorant and feasible upper bound under the noisy parity convex-envelope model.",
    }


add(
    "games_parity_wyner",
    "wyner_envelope",
    "Bracket Wyner information at a rational parity bias by checking a supporting minorant.",
    science.TOOLS["science_parity"][1],
    wyner,
    {"agents": 3, "bias": "1/2"},
)


def cocycle(data):
    full = science.cocycle(data)
    if not full["closed"]:
        return full
    g = data["table"]
    n = len(g)
    groups = []
    for mask in range(1, 1 << n, 2):
        ids = [i for i in range(n) if mask >> i & 1]
        if n % len(ids) or any(g[i][j] not in ids for i in ids for j in ids):
            continue
        sub = [[ids.index(g[i][j]) for j in ids] for i in ids]
        ones = [[ids.index(i) for i in row] for row in data["ones"] if all(i in ids for i in row)]
        check = science.cocycle({"table": sub, "ones": ones, "degree": data["degree"]})
        groups.append({"elements": ids, "trivializes": check["coboundary"]})
    result = {**full, "subgroups": groups, "scope": "Triviality of restrictions over GF(2)."}
    if data["degree"] == 4:
        result.update(boundaries.classify(g, groups, data["ones"]))
        result["scope"] = (
            "Binary cochain and its half-unit lift to Q/Z. Minimal boundaries count "
            "trivializations modulo conjugation, its slant correction and coboundaries."
        )
    return result


add(
    "sandwich_gapped_boundaries",
    "restricted_cocycles",
    "Supply an associative multiplication table with identity 0 and a sparse binary cochain. Check closure, exactness and subgroup restrictions.",
    science.TOOLS["science_cocycle"][1],
    cocycle,
    {"table": [[0, 1], [1, 0]], "degree": 4, "ones": [[1, 1, 1, 1]]},
)


def information(data):
    out = science.information(data)
    if "stabilizer" in data:
        out["area_law"] = science.area(data["stabilizer"])
    if "squared_dimensions" in data:
        dims = vec(data["squared_dimensions"])
        if min(dims) <= 0:
            raise Invalid("Squared dimensions must be positive.")
        out["exp_entropy"] = show(sum(dims) / x for x in dims)
    if "law" in data:
        law = vec(data["law"])
        if sum(law) != 1 or min(law) < 0 or len(law) & (len(law) - 1):
            raise Invalid("Supply nonnegative binary word masses of length 2^n summing to 1.")
        n = len(law).bit_length() - 1

        def H(start, end):
            if start >= end:
                return 0
            masses = Counter()
            for row, p in enumerate(law):
                masses[(row >> start) % (1 << (end - start))] += p
            return -sum(float(v) * log2(float(v)) for v in masses.values() if v)

        ent = {(i, j): H(i, j) for i in range(n + 1) for j in range(i, n + 1)}
        out["total_correlation_bits"] = sum(ent[i, i + 1] for i in range(n)) - ent[0, n]
        out["interval_information_bits"] = [
            [i, j, ent[i, j] + ent[i + 1, j + 1] - ent[i + 1, j] - ent[i, j + 1]]
            for i, j in combinations(range(n), 2)
        ]
    return out


add(
    "information",
    "information_cells",
    "Joint count table plus optional binary word law (least significant coordinate first), stabilizer cuts and squared dimensions.",
    obj(
        {
            **science.TOOLS["science_information"][1]["properties"],
            "law": arr(rat, 512, 2),
            "stabilizer": science.TOOLS["science_area"][1],
            "squared_dimensions": arr(rat, 16),
        },
        "counts",
    ),
    information,
    {
        "counts": [[3, 1], [1, 3]],
        "law": ["1/4", 0, 0, "1/4", 0, "1/4", "1/4", 0],
        "squared_dimensions": [1, 1, 2],
    },
)


def clifford(data):
    result = quantum.retention(data)
    d = data["d"]
    if "coefficients" in data:
        if d > 12:
            raise Invalid("Use at most 12 generators for explicit coefficient inversion.")
        # Walsh inversion on the sign cube. Bit d-1 denotes the last generator.
        law = [F(0)] * (1 << d)
        law[0] = F(1)
        seen = set()
        for item in data["coefficients"]:
            mask = item["mask"]
            if mask in seen or mask >= len(law) or mask.bit_count() > data["k"]:
                raise Invalid("Unique coefficient masks must fit d and have weight at most k.")
            seen.add(mask)
            law[mask] = frac(item["value"])
        for j in range(d):
            for i in range(len(law)):
                if not i & (1 << j):
                    a, b = law[i], law[i | (1 << j)]
                    law[i], law[i | (1 << j)] = a + b, a - b
        least = min(law)
        result.update(
            nonnegative_sign_law=least >= 0,
            minimum_mass=str(least / (1 << d)),
            minimizer=law.index(least),
            negative_mass=str(sum(-x for x in law if x < 0) / (1 << d)),
        )
    return result


add(
    "information_clifford_retention",
    "clifford_coefficients",
    "Root optimizer alongside optional Walsh inversion of custom subset coefficients. Mask bit i selects generator i. Omitted nonempty subsets have zero coefficient.",
    obj(
        {
            **quantum.TOOLS["quantum_retention"][1]["properties"],
            "coefficients": arr(obj({"mask": integer(1, 4095), "value": rat}, "mask", "value"), 64),
        },
        "d",
        "k",
    ),
    clifford,
    {"d": 2, "k": 1, "coefficients": [{"mask": 1, "value": "3/4"}, {"mask": 2, "value": "3/4"}]},
)


def polarity(data):
    from ._native.unitary import topological_polarity as t

    if "open" not in data:
        if set(data) != {"sectors", "u", "v"}:
            raise Invalid("Use sectors, u and v for the ring or supply the three custom matrices.")
        return quantum.polarity(data)
    if not {"plus", "minus"} <= data.keys() or data.keys() - {"open", "plus", "minus", "channels"}:
        raise Invalid("The custom model accepts open, plus, minus and optional channels.")
    A = quantum._matrix(data["open"])
    B, C = [quantum._matrix(data[k], len(A)) for k in ("plus", "minus")]
    if np.linalg.cond(A + B + C) > 1e10:
        raise Invalid("Singular or ill-conditioned starting bridge.")
    try:
        winding = t.companion_winding_number(A, B, C)
        contour = t.contour_winding_number(A, B, C)
        result = {
            "winding": winding,
            "contour_check": contour,
            "agreement": abs(winding - contour) < 1e-6,
            "scope": "Numerical companion pencil and determinant quadrature.",
        }
        if "channels" in data:
            if 2 * data["channels"] > len(A):
                raise Invalid("Use at most half as many channels as rows.")
            reflection = t.port_reflection_polarity(A, data["channels"])
            result["reflection"] = {
                k: v.tolist() if isinstance(v, np.ndarray) else v for k, v in reflection.items()
            }
        return result
    except (ValueError, np.linalg.LinAlgError) as e:
        raise Invalid("Closed gap or singular numerical scattering problem.") from e


add(
    "polarity",
    "chiral_bridge",
    "Either a ring with sectors,u,v or custom square B(z)=open+z plus+minus/z with optional reflection channels.",
    obj(
        {
            **quantum.TOOLS["quantum_polarity"][1]["properties"],
            "open": quantum._MATRIX,
            "plus": quantum._MATRIX,
            "minus": quantum._MATRIX,
            "channels": integer(1, 8),
        }
    ),
    polarity,
    {"open": [[0.2, 1], [0, 0.2]], "plus": [[0, 0], [1, 0]], "minus": [[0, 0], [0, 0]], "channels": 1},
)


def register_suite(prefix, first, second):
    children = {key: item for key, item in ROUTES.items() if key.startswith(prefix + "_")}
    schemas = {k: v[2] for k, v in children.items()}
    schema = {**obj(schemas), "minProperties": 1, "maxProperties": 3}

    def solve(data):
        if not 1 <= len(data) <= 3 or data.keys() - children.keys():
            raise Invalid("Select one to three computations from this suite.")
        return {job: children[job][3](value) for job, value in data.items()}

    add(
        prefix,
        prefix + "_suite",
        "Run any one to three child computations with separately supplied inputs. Keys are member job IDs. Each input follows that member's problem_schema.",
        schema,
        solve,
        {job: children[job][4] for job in (first, second)},
    )


register_suite("games", "games_chsh", "games_magic_square")
register_suite("sandwich", "sandwich_code_boundaries", "sandwich_ising_pairing_gram")
register_suite("dynamics", "dynamics_divider", "dynamics_flow_shadow")
