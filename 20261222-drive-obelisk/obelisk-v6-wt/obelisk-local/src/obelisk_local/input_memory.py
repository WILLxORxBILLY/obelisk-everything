"""Boundary memory on supplied data. Exact certificates and numerical proposals stay distinct."""

import hashlib
from fractions import Fraction as F
from functools import partial

import mpmath as mp
import numpy as np
from scipy.optimize import linprog

from . import recovery
from ._native.boundary import arith as c
from ._native.boundary import bounds as bm
from ._native.boundary import branch as v
from ._native.boundary import hadamard as had
from ._native.boundary import proposal as p
from ._native.boundary import sixty as cyclo
from .boundary import Invalid, encode
from .snapshot import schema

ROUTES = {}


def route(ids, family, description, fields, run, sample):
    for name in ids.split():
        ROUTES[name] = (family, description, fields, run, sample)


def integer(a, b):
    return {"type": "integer", "minimum": a, "maximum": b}


def seq(item, low, high=None):
    return {"type": "array", "minItems": low, "maxItems": high or low, "items": item}


def scalar(lo=0, hi=1):
    return {"type": "number", "minimum": lo, "maximum": hi}


def require(ok, text):
    if not ok:
        raise Invalid(text)


def interval(z):
    return v.dec(z).floats()


def exact(x):
    q = F(str(x))
    require(q.denominator.bit_length() <= 90, "Exact inputs require denominators of at most 90 bits.")
    return q


def rational_matrix(x):
    return [[exact(k) for k in row] for row in x]


def show(mat):
    return [[str(x) for x in row] for row in mat]


Q = {
    "anyOf": [
        scalar(-2, 2),
        {"type": "string", "maxLength": 20, "pattern": "^-?[0-9]{1,9}(/[1-9][0-9]{0,8})?$"},
    ]
}
WORD = seq(integer(0, 1), 0, 16)
SIGNS = [[1, 0, -1, -1, -1, -1], [-1, 0, 1, 1, 1, 1], [-1, 1, -1, 1, -1, 1], [1, -1, 1, -1, 1, -1]]
CONTACTS = [f"error:{i}:{j}:{s}" for i, row in enumerate(SIGNS) for j, s in enumerate(row) if s]


def experiment(data):
    # User inputs are stochastic row vectors. A word is applied left to right.
    prep = rational_matrix(data["preparations"])
    n = len(prep[0])
    gates = [rational_matrix(g) for g in data["gates"]]
    require(
        all(len(g) == n for g in gates)
        and all(len(row) == n and min(row) >= 0 and sum(row) == 1 for m in [prep, *gates] for row in m),
        "Require normalized nonnegative preparation and gate rows of a common width.",
    )
    words = data["words"]
    require(all(i < len(gates) for w in words for i in w), "Unknown gate in word.")
    states = []
    for word in words:
        current = prep
        for i in word:
            current = had.mat_mul(current, gates[i])
        states.extend(current)
    targets = rational_matrix(data["targets"])
    m = len(targets[0])
    require(
        len(targets) == len(states)
        and all(len(row) == m and min(row) >= 0 and max(row) <= 1 for row in targets),
        "Supply one probability row per word and preparation, in that order.",
    )
    if "readout" in data:
        read = rational_matrix(data["readout"])
        require(
            len(read) == n and all(len(row) == m and all(abs(z) <= 1 for z in row) for row in read),
            "Readout must have shape states by probes with entries in [-1,1].",
        )
        pred = [[(1 + y) / 2 for y in row] for row in had.mat_mul(states, read)]
        error, i, j = max(
            (abs(y - t), i, j)
            for i, row in enumerate(pred)
            for j, (y, t) in enumerate(zip(row, targets[i], strict=True))
        )
        return {
            "max_error": str(error),
            "matches": error == 0,
            "witness": [i // len(prep), i % len(prep), j],
            "probabilities": show(pred),
            "arithmetic": "exact rationals",
        }
    # Each probe is a separate minimax fit for the given preparations and dynamics.
    A = np.array(states, dtype=float) / 2
    obs = np.array(targets, dtype=float) - 0.5
    fits = []
    for col in obs.T:
        result = linprog(
            [0] * n + [1],
            A_ub=np.c_[np.vstack((A, -A)), -np.ones(2 * len(A))],
            b_ub=np.r_[col, -col],
            bounds=[(-1, 1)] * n + [(0, None)],
            method="highs",
        )
        require(result.success, "Numerical minimax fit failed.")
        fits.append(result.x[:-1])
    readout = np.array(fits).T
    return {
        "readout": readout.tolist(),
        "max_error": float(np.max(np.abs(A @ readout - obs))),
        "arithmetic": "numerical minimax over readouts with supplied preparations and gates fixed",
    }


MATRIX = seq(seq(Q, 1, 8), 1, 12)
route(
    "memory_check",
    "boundary_response",
    "Test or fit signed readouts of arbitrary row-stochastic preparations and gates. Targets are probabilities in word-major then preparation order. Omit readout to fit.",
    schema(
        {
            "preparations": MATRIX,
            "gates": seq(MATRIX, 0, 8),
            "words": seq(seq(integer(0, 7), 0, 12), 1, 12),
            "targets": seq(seq(Q, 1, 8), 1, 144),
            "readout": MATRIX,
        },
        "preparations",
        "gates",
        "words",
        "targets",
    ),
    experiment,
    {
        "preparations": [[1, 0], [0, 1]],
        "gates": [[[0, 1], [1, 0]]],
        "words": [[], [0], [0, 0]],
        "targets": [[1], [0], [0], [1], [1], [0]],
    },
)


def hadamard(data):
    V = rational_matrix(data["vertices"])
    n = len(V)
    lam = exact(data["visibility"])
    require(
        0 <= lam <= 1 and all(len(z) == n - 1 and all(abs(x) <= 1 for x in z) for z in V),
        "Require n vertices in the (n-1)-dimensional unit cube and visibility in [0,1].",
    )
    augmented = [[F(1), *row] for row in V]
    signs = had.sign_matrix(V)
    rank = had.mat_rank(augmented)
    result = {
        "rank": rank,
        "sign_matrix": show(signs),
        "hadamard": had.is_hadamard(signs),
        "rounding_threshold": str(1 - F(1, n * n)),
    }
    if rank < n:
        # Degenerate simplices cannot contain a positive-dimensional diamond.
        if lam == 0:
            fit = linprog(
                [0] * n, A_eq=np.array(augmented, dtype=float).T, b_eq=[1] + [0] * (n - 1), bounds=(0, None)
            )
            return {**result, "contains_diamond_numerical": bool(fit.success)}
        return {**result, "contains_diamond": False}
    inverse = had.mat_inv([list(r) for r in zip(*augmented)])
    weights = [[row[0] + sign * lam * row[k] for row in inverse] for k in range(1, n) for sign in (1, -1)]
    return {
        **result,
        "contains_diamond": all(min(w) >= 0 for w in weights),
        "barycentric_weights": show(weights),
    }


route(
    "memory_four_state_hadamard",
    "diamond_rounding",
    "Check a supplied simplex for exact diamond containment and Hadamard sign rounding. Each of n rows has n-1 coordinates.",
    schema({"vertices": seq(seq(Q, 1, 11), 2, 12), "visibility": Q}, "vertices", "visibility"),
    hadamard,
    {"vertices": [[1, 1, 1], [1, -1, -1], [-1, 1, -1], [-1, -1, 1]], "visibility": "1/3"},
)


def sixty(data):
    a, b, l = [cyclo.Q48(exact(data[k])) for k in ("a", "b", "visibility")]
    W = cyclo.rot_sq_W()
    P = cyclo.rot_sq_P(l)
    T = [cyclo.rot_sq_TA(a), cyclo.rot_sq_TB(b)]
    G = [cyclo.gate_sixty_A(a), cyclo.gate_sixty_B(b)]
    D = cyclo.diamond_mat(l)
    words = []
    for word in data["words"]:
        left = cyclo.mat_mul(W, cyclo.mat_mul(cyclo.word_mat(T, word), P))
        right = cyclo.mat_mul(cyclo.word_mat(G, word), D)
        words.append({"intertwines": cyclo.mat_eq(left, right), "reading": show(left[1:])})
    return {
        "column_stochastic": [cyclo.col_stoch(z) for z in (P, *T)],
        "readout_bounded": cyclo.bounded_readout(W),
        "exact_gate_equations": [
            cyclo.mat_eq(cyclo.mat_mul(W, t), cyclo.mat_mul(g, W)) for g, t in zip(G, T)
        ],
        "words": words,
        "field": "Q[z]/(z^16-z^8+1), z=exp(i*pi/24). Gate products in listed order.",
    }


route(
    "memory_four_state_sixty",
    "rotated_square",
    "Exact rotated-square dynamics, separate retentions and supplied binary words. Inspect stochasticity separately from intertwining.",
    schema(
        {"a": scalar(), "b": scalar(), "visibility": scalar(), "words": seq(WORD, 1, 5)},
        "a",
        "b",
        "visibility",
        "words",
    ),
    sixty,
    {"a": 0.75, "b": 0.6, "visibility": 0.5, "words": [[0, 1], [1, 0]]},
)


def centered(data):
    s, r, h, k = [exact(data[x]) for x in "srhk"]
    t = 1 + r
    L = s - 2 * r
    polynomial = [L * L - 2 * k * k, 2 * k * (L * L - 2 * t * t), L * L * (k * k + 4 * t * t) - 2 * t**4]
    residual = polynomial[0] * h * h + polynomial[1] * h + polynomial[2]
    answer = {
        "numerator_coefficients_h": list(map(str, polynomial)),
        "numerator": str(residual),
        "determinant": str(t * t + h * k),
        "discriminant": str(polynomial[1] ** 2 - 4 * polynomial[0] * polynomial[2]),
    }
    if not t * t + h * k or s == 0:
        return {**answer, "regular": False}
    with np.errstate(all="raise"):
        try:
            value = bm.capacity(*map(float, (s, r, h, k)))
            if any(isinstance(z, complex) for z in value["pi"]):
                return {**answer, "real_model": False}
            for name in ("prep_contact", "read_contact"):
                value[name] = [int(i) for i in value[name]]
            encode(value)
        except (ValueError, ArithmeticError, np.linalg.LinAlgError, TypeError):
            return {**answer, "real_model": False}
    return {
        **answer,
        "capacity_numerical": value,
        "centered_relation": residual == 0,
        "scope": "The capacity test requires the centered support and saturation hypotheses. Check both residuals.",
    }


route(
    "memory_bm009_core_capacity memory_bm009_core_algebra",
    "centered_pencil",
    "Evaluate the exact centered pencil identity and its numerical capacity at supplied s, r, h, k.",
    schema({x: Q for x in "srhk"}, *"srhk"),
    centered,
    {"s": "19/25", "r": "1/50", "h": "17/1000", "k": "1/50"},
)


SEED = {
    "type": "array",
    "minItems": 2,
    "maxItems": 2,
    "items": scalar(1e-8, 1),
    "description": "Initial guess [r,h] for solving the branch equations.",
}


def guess(seed):
    return tuple(mp.mpf(str(x)) for x in (seed or [0.019435, 0.01725]))


def slab(lo, hi, ab=None, seed=None):
    with mp.workdps(70):
        proposal = p.propose(lo, hi, ab, guess(seed))
        result = v.inspect(proposal, ab)
    return proposal, result


def branch(data):
    require(__debug__, "This verifier requires assertions enabled.")
    lo, hi = exact(data["left"]), exact(data["right"])
    require(lo <= hi, "Reversed parameter interval.")
    ab = exact(data["product"]) if "product" in data else None
    require(ab is None or ab <= lo, "The second retention must stay at most one.")
    N = data.get("slabs", 1)
    # The encoded common endpoint must be exact for adjacent slabs.
    step = (hi - lo) / N
    require((step * c.SCALE).denominator == 1, "Choose a slab count whose endpoints fit the 85-decimal grid.")
    rows = []
    joins = []
    last = None
    for i in range(N):
        try:
            _, t = slab(lo + i * step, lo + (i + 1) * step, ab, data.get("seed"))
            if not t["certified"]:
                return {"certified": False, "failed_slab": i, "reason": t["failure"], "preceding": rows}
            if last is not None:

                def fits(a, b):
                    return all(
                        v.dec(y).lo <= v.dec(x).lo <= v.dec(x).hi <= v.dec(y).hi
                        for x, y in zip(a, b, strict=True)
                    )

                joins.append(
                    fits(last["endpoint_root_enclosures"][1], t["root_box"])
                    or fits(t["endpoint_root_enclosures"][0], last["root_box"])
                )
            rows.append(
                {
                    "index": i,
                    "r": interval(t["root_enclosure"][0]),
                    "rpp": interval(t["r_second_derivative"]),
                    "h": interval(t["root_enclosure"][1]),
                }
            )
            last = t
        except (ArithmeticError, ValueError, AssertionError, TypeError, KeyError):
            return {
                "certified": False,
                "failed_slab": i,
                "reason": "No verified feasible branch enclosure.",
                "preceding": rows,
            }
    return {
        "certified": all(joins),
        "slabs": rows,
        "joined": joins,
        "scope": "Exact interval inclusion, admissibility, strict concavity and endpoint joins only. Display endpoints are rounded. No global minimax claim.",
    }


route(
    "memory_bm010_branch_pilot memory_bm010_branch_cover",
    "branch_intervals",
    "Recompute Krawczyk inclusions on an arbitrary interval of gate strength a, with a*b=product (defaults to 1/sqrt(3)).",
    schema(
        {
            "left": scalar(0.58, 1),
            "right": scalar(0.58, 1),
            "slabs": integer(1, 64),
            "product": scalar(0.01, 1),
            "seed": SEED,
        },
        "left",
        "right",
    ),
    branch,
    {"left": 0.7598, "right": 0.7602, "slabs": 2},
)


def stationary(data, ab):
    # Solve F = G = F_a G_h - G_a F_h = 0. The interval code then checks
    # the proposal independently and bounds the second derivative of r.
    def equations(x, r, h):
        fx, gx = (
            mp.diff(lambda t: p.equations(t, r, h, ab)[0], x),
            mp.diff(lambda t: p.equations(t, r, h, ab)[1], x),
        )
        fh, gh = (
            mp.diff(lambda t: p.equations(x, r, t, ab)[0], h),
            mp.diff(lambda t: p.equations(x, r, t, ab)[1], h),
        )
        return (*p.equations(x, r, h, ab), fx * gh - gx * fh)

    with mp.workdps(70):
        start = (mp.mpf(str(data["a"])), *guess(data.get("seed")))
        root = mp.findroot(equations, start, tol=mp.mpf("1e-60"), maxsteps=24)
        trial = {k: mp.nstr(z, 65) for k, z in zip("arh", root, strict=True)}
        a, r, h, pencil, proof = c.root_certificate(trial, True, ab)
        b = pencil["b"]
        if not (0 < a.lo <= a.hi <= c.SCALE and 0 < b.lo <= b.hi <= c.SCALE and h.lo > 0 and (r - h).lo > 0):
            raise ValueError("infeasible")
        *_, slacks = c.reconstruct(pencil)
        return {
            "a_interval": a.encoded(),
            "b_interval": b.encoded(),
            "r_interval": r.encoded(),
            "h_interval": h.encoded(),
            "product": ab,
            "local_certificate": {"active_labels": CONTACTS},
            "stationary_check": {**proof, "feasibility": slacks},
        }


def anchor(a, ab=None, seed=None):
    _, t = slab(a, a, ab, seed)
    if not t["certified"]:
        raise ValueError("inclusion")
    r, h = t["root_enclosure"]
    A = c.Iv(a)
    return {
        "a_interval": A.encoded(),
        "product": ab,
        "b_interval": (1 / (c.Iv(3).sqrt() * A) if ab is None else c.Iv(ab) / A).encoded(),
        "r_interval": r,
        "h_interval": h,
        "local_certificate": {"active_labels": CONTACTS},
    }


def certificate(rec, data, dual, check):
    propose, verify = (bm.dual_propose, bm.dual_verify) if dual else (bm.propose, bm.verify)
    radius = str(exact(data.get("radius", 0.001)))
    candidate = propose(rec, float(exact(radius)))
    if "multipliers" in data:
        y = data["multipliers"]
        candidate["attempt"] = {"multipliers": y, "margin": min(y[:30]), "supplied": True}
        if "columns" in data:
            require(len(set(data["columns"])) == 31, "Repeated column in supplied basis.")
            candidate["selected_columns"] = data["columns"]
    trial = candidate["attempt"]
    result = {
        "dual": dual,
        "radius": radius,
        "basis": candidate["selected_columns"],
        "proposal": {k: val for k, val in trial.items() if k != "message"},
    }
    if not check:
        return result
    if trial.get("margin", 0) <= 0:
        return {**result, "verified": False, "reason": "No positive margin in proposed multipliers."}
    try:
        with mp.workdps(70):
            proof = verify(rec, candidate, radius)
    except (ArithmeticError, AssertionError, ValueError, np.linalg.LinAlgError):
        return {**result, "verified": False, "reason": "Secant, multiplier or orientation check failed."}
    # The complete 31 by 31 preconditioner exceeds the frame. Return its digest.
    digest = hashlib.sha256(encode(proof)).hexdigest()
    return {
        **result,
        "verified": True,
        "witness_sha256": digest,
        "margins": {
            k: proof[k]
            for k in ("lower", "neumann_margin", "correction_margin", "denominator_power", "orientation")
        },
    }


def contract(constants, gate, case, data):
    # Fresh interval boxes are converted outwards to the same exact 10^-15 grid as v6.
    scale = 10**15
    div = c.SCALE // scale
    box = [[v.dec(z).lo // div, -(-v.dec(z).hi // div)] for z in case["coordinate_boxes"]]
    if "box" in data:
        for pair, user in zip(box, data["box"], strict=True):
            lo, hi = map(exact, user)
            require(lo <= hi, "A requested coordinate interval is reversed.")
            pair[0] = max(pair[0], int(lo * scale // 1))
            pair[1] = min(pair[1], -int(-hi * scale // 1))
        if any(x > y for x, y in box):
            return {"empty_intersection": True}
    direction = 1 if case["orientation"] == "original" else -1
    start = data.get("coordinate", 12)
    count = data.get("coordinates", 1)
    changes = []
    proofs = []
    for step in range(data.get("passes", 1)):
        model = bm.relaxation(constants, gate, box, direction)
        prior = [x.copy() for x in box]
        for idx in range(count):
            j = (start + idx) % 30
            for sign in (1, -1):
                cost = np.zeros(len(model.bounds))
                cost[j] = sign
                lp = model.solve(cost)
                if not lp.success:
                    check = model.phase_certificate()
                    return {
                        "phase_excluded": check is not None and int(check["numerator"]) > 0,
                        "phase_certificate": check,
                        "lp_status": int(lp.status),
                    }
                proof = model.certificate(lp, cost)
                bound = int(proof["numerator"]) // (scale * scale)
                if sign > 0:
                    box[j][0] = max(prior[j][0], bound)
                else:
                    box[j][1] = min(prior[j][1], -bound)
                proofs.append(proof)
        changes.append(sum(x != y for x, y in zip(prior, box)))
        if not changes[-1] or any(x > y for x, y in box):
            break
    result = {
        "orientation": case["orientation"],
        "grid": scale,
        "box": box,
        "changed_per_pass": changes,
        "bounds_checked": len(proofs),
        "bound_contradiction": any(x > y for x, y in box),
        "bound_sha256": hashlib.sha256(encode(proofs)).hexdigest(),
    }
    if len(proofs) <= 2:
        result["certificates"] = proofs
    if not result["bound_contradiction"]:
        j = max(range(30), key=lambda j: box[j][1] - box[j][0])
        result["bisect"] = {"coordinate": j, "mid_grid": (box[j][0] + box[j][1]) // 2}
        centers = [v.dec(z) for z in case["center_intervals"]]
        result["within_local_radius"] = all(
            max(vv.hi - l * div, h * div - vv.lo) <= c.Iv(str(exact(data.get("radius", 0.001)))).lo
            for vv, (l, h) in zip(centers, box, strict=True)
        )
    return result


def local(data, mode):
    require(__debug__, "This verifier requires assertions enabled.")
    if "columns" in data and "multipliers" not in data:
        raise Invalid("Supply multipliers with the basis.")
    require(
        data.get("passes", 1) * data.get("coordinates", 1) <= 60, "Use at most 60 coordinates across passes."
    )
    require("b" in data or data["a"] >= 0.58, "Supply b for a below 0.58.")
    stage = "branch inclusion"
    answer = {
        "scope": "Interval and LP checks are conditional on the model's reduction and contact hypotheses. No global optimality conclusion."
    }
    try:
        ab = exact(data["a"]) * exact(data["b"]) if "b" in data else None
        if data.get("stationary"):
            stage = "stationary enclosure"
            rec = stationary(data, ab)
            answer["stationary_check"] = rec["stationary_check"]
        else:
            rec = anchor(str(exact(data["a"])), ab, data.get("seed"))
        answer["epsilon"] = (v.dec(rec["r_interval"]) / 4).encoded()
        answer.update(root={k: rec[k + "_interval"] for k in "abrh"})
        if mode in ("propose", "dual_propose", "original", "dual", "pair", "record", "full"):
            stage = "image certificate"
            duals = [False, True] if mode in ("pair", "record", "full") else [mode.startswith("dual")]
            answer["images"] = [certificate(rec, data, dual, "propose" not in mode) for dual in duals]
            if mode == "record":
                digest = hashlib.sha256(encode(answer["images"])).hexdigest()
                answer["record_sha256"] = digest
                if "expected_sha256" in data:
                    answer["matches"] = data["expected_sha256"] == digest
            if mode != "full":
                return answer
        stage = "contact inequalities"
        constants = bm.contact(rec)
        stage = "gate confinement"
        gate = bm.gates(rec, constants, data.get("iterations", 8))
        answer.update(
            gates=gate,
            contact={
                k: constants[k] for k in ("gate_deficit_budget", "kappa", "trace_A_bound", "trace_B_bound")
            },
        )
        if mode == "gate":
            return answer
        stage = "image confinement"
        cases = bm.images(rec, constants, gate)
        if mode == "image":
            return {
                **answer,
                "coordinates": "P[12], Q[6], UQ[6], VQ[6]",
                "bounds": [
                    {
                        "orientation": z["orientation"],
                        "box": z["coordinate_boxes"],
                        "alpha": z["alpha_interval"],
                    }
                    for z in cases
                ],
            }
        stage = "rational LP bounds"
        answer["contractions"] = [
            contract(constants, gate, z, data)
            for z in cases
            if data.get("orientation", z["orientation"]) == z["orientation"]
        ]
        return answer
    except (AssertionError, ArithmeticError, ValueError, TypeError, np.linalg.LinAlgError) as exc:
        if isinstance(exc, Invalid):
            raise
        return {
            **answer,
            "unresolved": stage,
            "reason": "An interval, feasibility or numerical prerequisite failed. No certificate for this stage.",
        }


BASE = {
    "a": scalar(0.01, 1),
    "b": scalar(0.01, 1),
    "seed": SEED,
    "stationary": {
        "type": "boolean",
        "description": "Solve for a nearby stationary point at fixed product. Supplied a is then an initial guess. Inspect returned root.",
    },
}
RADIUS = {"radius": scalar(1e-8, 0.25)}
PROPOSAL = {"multipliers": seq(scalar(-100, 100), 34), "columns": seq(integer(0, 33), 31)}
GATE = {"iterations": integer(1, 12)}
LP = {
    "coordinate": integer(0, 29),
    "coordinates": integer(1, 30),
    "passes": integer(1, 4),
    "orientation": {"enum": ["original", "dual"]},
    "box": seq(seq(scalar(-1, 1), 2), 30),
}
for jobs, mode, options, description in [
    (
        "memory_bm009_gate_confinement",
        "gate",
        GATE,
        "Recompute interval gate confinement and determinant bounds.",
    ),
    (
        "memory_bm009_image_confinement memory_bm009_replay_localization memory_bm010_image_confinement",
        "image",
        GATE,
        "Recompute gate confinement and both response image enclosures.",
    ),
    (
        "memory_bm009_quadratic_cover memory_bm010_quadratic_cover",
        "contract",
        {**LP, **GATE, **RADIUS},
        "Contract supplied subboxes of the image LP with rational dual certificates. Coordinates wrap from coordinate. Repeat on the two children to subdivide.",
    ),
    ("memory_bm010_propose_image", "propose", RADIUS, "Solve the numerical original image multiplier LP."),
    (
        "memory_bm010_propose_dual_image",
        "dual_propose",
        RADIUS,
        "Solve the numerical dual image multiplier LP.",
    ),
    (
        "memory_bm010_certify_image_box memory_bm010_certify_image_peak",
        "original",
        {**PROPOSAL, **RADIUS},
        "Verify newly computed or supplied multipliers in the original chart at a chosen radius.",
    ),
    (
        "memory_bm010_certify_dual_image_box memory_bm010_certify_dual_image_peak",
        "dual",
        {**PROPOSAL, **RADIUS},
        "Verify newly computed or supplied multipliers in the dual chart at a chosen radius.",
    ),
    (
        "memory_bm010_verify_local_all bm010_anchors",
        "pair",
        RADIUS,
        "Verify the original and dual secant multiplier tests.",
    ),
    (
        "memory_bm010_record_local_replay_data",
        "record",
        {**RADIUS, "expected_sha256": {"type": "string", "pattern": "^[a-f0-9]{64}$"}},
        "Compute both witnesses, hash their records and optionally compare to a previous digest.",
    ),
    (
        "bm009 bm010",
        "full",
        {**LP, **GATE, **RADIUS},
        "Recompute local checks, confinement and a bounded LP contraction. For the general stochastic memory objective use memory_check.",
    ),
]:
    route(
        jobs,
        "boundary_" + mode,
        description
        + " Supply a, the first retention on the BM branch. b defaults to 1/(sqrt(3)*a). Inspect unresolved stages.",
        schema({**BASE, **options}, "a"),
        partial(local, mode=mode),
        {"a": 0.76, **({"radius": 0.00085} if "radius" in options else {})},
    )
route(
    "otherness_trials",
    "otherness_support",
    "Compute the finite recoverability test on new records and targets. For a fresh kernel check pass the same input to lean_check with tool recovery.",
    recovery.SCHEMA,
    recovery.recover,
    {"records": [0, 1, 1], "targets": [0, 0, 1]},
)
