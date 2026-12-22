"""Reviewed numerical encodings from the original JavaScript and C++ studies."""

from math import cos, isqrt, pi, sin, sqrt

from . import recovery
from .boundary import Invalid
from .orthogonal import array
from .snapshot import schema

I = {"type": "integer", "minimum": -(2**53 - 1), "maximum": 2**53 - 1}
N = {"type": "integer", "minimum": 0, "maximum": 255}


def grid(data):
    grids = []
    rows, cols = data["rows"], data["columns"]
    for flat in data["labels"]:
        if len(flat) != rows + cols:
            raise Invalid("Give one label for each row and column endpoint.")
        labels = recovery.group(flat)
        mismatch = [[int(a != b) for b in labels[rows:]] for a in labels[:rows]]
        parity = [sum(row) % 2 for row in mismatch]
        parity.extend(sum(col) % 2 for col in zip(*mismatch))
        grids.append(("".join(str(b) for r in mismatch for b in r), "".join(map(str, parity))))
    words, records = map(list, zip(*grids))
    return {
        "records": records,
        "mismatch": words,
        "recovery": recovery.recover({"records": records, "targets": words}),
        "scope": "Rectangular endpoint mismatch and parity checks. Recovery is evaluated on the supplied cases.",
    }


def turn(data):
    out = []
    for theta, probe in data["cases"]:
        angle = theta * pi / 180
        time = probe * pi / 180
        present = 1 + cos(angle)
        earlier = 1 + cos(3 * pi / 2 - angle)
        bit = (1 if earlier < 1 else -1) if data.get("keep", True) else None
        x = present - 1
        y = 0 if bit is None else bit * sqrt(max(0, 1 - x * x))
        predicted = 1 + x * cos(time) + y * sin(time)
        out.append(
            {
                "present": present,
                "earlier": earlier,
                "bit": bit,
                "predicted": predicted,
                "actual": 1 + cos(time - angle),
            }
        )
    return {
        "cases": out,
        "scope": "Original cosine illumination and delayed readout. Angles in degrees. Binary sign retention is optional.",
    }


def beta(data):
    masks = data["accepting_masks"]
    n = len(masks)
    universe = data["universe_mask"]
    if universe <= 0 or any(mask < 0 or mask & ~universe for mask in masks):
        raise Invalid("Candidate masks must be subsets of a nonempty universe.")
    menus = data["menus"]
    for menu in menus:
        if menu.bit_length() > n or menu < 0:
            raise Invalid("A menu mask selects an unavailable move.")
    maximal = data.get("maximal_feasible", [])
    minimal = data.get("minimal_infeasible", [])
    for menu in maximal + minimal:
        if menu.bit_length() > n or menu < 0:
            raise Invalid("A witness mask selects an unavailable move.")

    def meet(menu):
        remaining = universe
        for i, mask in enumerate(masks):
            if menu >> i & 1:
                remaining &= mask
        return remaining

    if any(not meet(menu) for menu in maximal) or any(meet(menu) for menu in minimal):
        raise Invalid("A supplied feasibility witness fails its own menu.")
    out = []
    for menu in menus:
        remaining = meet(menu)
        feasible = any(menu & ~q == 0 for q in maximal)
        impossible = any(q & ~menu == 0 for q in minimal)
        out.append(
            {
                "admissible_witnesses": remaining,
                "feasible": bool(remaining),
                "downward_closure": feasible,
                "upward_closure": impossible,
            }
        )
    return {
        "records": out,
        "scope": "Menu intersection with supplied lower and upper witnesses. Closures are compared on supplied menus.",
    }


def prime(p):
    if p < 2 or any(p % d == 0 for d in range(2, isqrt(p) + 1)):
        raise Invalid("The modulus must be prime.")


def pair_readout(size, p, ring):
    # Pair::Pair in the original C++ study. Preserve its block and site order.
    sites = [
        (side, i, j)
        for side in range(2)
        for i in range(size)
        for j in range(size)
        if (i <= j if side else j <= i)
    ]
    indices = {site: i for i, site in enumerate(sites)}
    generator = [[0] * len(sites) for _ in sites]
    sensors = [[0] * len(sites) for _ in range(size)]
    for col, (side, i, j) in enumerate(sites):
        sensors[i][col] += 1
        sensors[j][col] += 1
        if ring and (2 * i + 1) % p == 0:
            raise Invalid("Ring rates require all denominators to be units.")
        rate = pow(2 * i + 1, -1, p) if ring else 1
        for x, y, w in (
            (i + 1, j, 2 * (i + 1) * rate if ring else 1),
            (i - 1, j, 2 * i * rate if ring else 1),
            (i, j + 1, 1),
            (i, j - 1, 1),
        ):
            row = indices.get((side, x, y))
            if row is None:
                continue
            weight = w * (2 if i == j else 1)
            generator[row][col] += weight
            generator[col][col] -= weight
    return generator, sensors


def krylov(data):
    p = data["prime"]
    prime(p)
    if "pair_size" in data:
        generator, sensors = pair_readout(data["pair_size"], p, data.get("ring", True))
    else:
        generator, sensors = data["generator"], data["sensors"]
    n = len(generator)
    if any(len(r) != n for r in generator + sensors):
        raise Invalid("Generator and sensors must use the same site count.")
    if data["powers"] * n * n * len(sensors) > 3_000_000:
        raise Invalid("Krylov work exceeds the bounded product budget.")
    pivots = {}
    det = 1
    index = 0
    ranks = []
    current = [[x % p for x in row] for row in sensors]
    for power in range(data["powers"] + 1):
        for raw in current:
            row = raw.copy()
            for col, x in enumerate(row):
                if not x:
                    continue
                if col in pivots:
                    old, _ = pivots[col]
                    row[col:] = [(a - x * b) % p for a, b in zip(row[col:], old[col:])]
                else:
                    # This is the diagonal of the ordered raw minor before normalization.
                    det = det * x % p
                    inverse = pow(x, -1, p)
                    pivots[col] = ([(inverse * a) % p for a in row], index)
                    break
            index += 1
        ranks.append(len(pivots))
        if len(pivots) == n or power == data["powers"]:
            break
        current = [[sum(x * r[j] for x, r in zip(row, generator)) % p for j in range(n)] for row in current]
    cols = sorted(pivots)
    return {
        "ranks": ranks,
        "rows": [pivots[j][1] for j in cols],
        "columns": cols,
        "minor_mod_prime": det,
        "scope": "Ordered raw minor of the pooled row Krylov sequence in the supplied prime field.",
    }


def fibonacci(data):
    p, z = data["prime"], data["root"]
    prime(p)
    if not 1 < z < p or pow(z, 5, p) != 1:
        raise Invalid("Choose a nonidentity fifth root of unity in the field.")
    inverse = pow(z, -1, p)
    psi = (z + inverse) % p

    def step(vector, g, root, root_inverse):
        if not 1 <= abs(g) <= 5:
            raise Invalid("The six-strand study uses signed generators 1 through 5.")
        r = -root_inverse if g > 0 else -root
        scales, mixes = (
            ((0, 1), ()),
            ((), ((0, 3), (1, 4))),
            ((0,), ((2, 4),)),
            ((), ((0, 1), (3, 4))),
            ((0, 3), ()),
        )[abs(g) - 1]
        for i in scales:
            vector[i] = vector[i] * r % p
        for i, j in mixes:
            t = (psi * vector[i] + vector[j]) * psi * (r - 1) % p
            vector[i] = (vector[i] + t) % p
            vector[j] = (vector[j] + t) % p
        pivot = next((x for x in vector if x), None)
        if pivot is None:
            raise Invalid("The normalized modular state vanished.")
        return [x * pow(pivot, -1, p) % p for x in vector]

    seed = [x % p for x in data.get("vector", [0, 0, 1, 0, 0])]
    functional = [x % p for x in data.get("functional", [0, 0, 1, 0, -1])]
    if not any(seed):
        raise Invalid("Choose a nonzero modular state.")
    results = []
    for word in data["words"]:
        values = []
        for a, b in ((z, inverse), (inverse, z)):
            state = seed.copy()
            for g in word:
                state = step(state, g, a, b)
            values.append(sum(x * y for x, y in zip(state, functional)) % p)
        results.append({"residues": values, "nonvanishing_witness": any(values)})
    return {
        "words": results,
        "scope": "Original projective finite-field evaluations of the six-strand generators. Two zero residues leave exact vanishing unresolved.",
    }


MASK = {"type": "integer", "minimum": 0, "maximum": 2**48 - 1}
MOD = {"type": "integer", "minimum": 2, "maximum": 10_000_000}
ANGLE = {"type": "number", "minimum": -(10**6), "maximum": 10**6}
TOOLS = {
    "core_grid": (
        "Rectangular mismatch and parity records on supplied endpoint labels. Recovers the original otherness grid when each side has three endpoints.",
        schema(
            {
                "rows": {"type": "integer", "minimum": 1, "maximum": 32},
                "columns": {"type": "integer", "minimum": 1, "maximum": 32},
                "labels": array(array({}, 64, 2), 256, 1),
            },
            "rows",
            "columns",
            "labels",
        ),
        grid,
    ),
    "core_turn": (
        "Run the original two-read cosine dynamics on supplied bearing and probe angles, with optional sign retention.",
        schema({"cases": array(array(ANGLE, 2, 2), 256, 1), "keep": {"type": "boolean"}}, "cases"),
        turn,
    ),
    "core_beta_menu": (
        "Evaluate the original menu intersection and monotone feasibility closures with caller-supplied masks.",
        schema(
            {
                "accepting_masks": array(MASK, 48, 1),
                "universe_mask": MASK,
                "menus": array(MASK, 512, 1),
                "maximal_feasible": array(MASK, 512),
                "minimal_infeasible": array(MASK, 512),
            },
            "accepting_masks",
            "universe_mask",
            "menus",
        ),
        beta,
    ),
    "core_krylov": (
        "Compute the archived finite-field Krylov rank and ordered minor. Supply a generator and sensors or the original ring-pair size.",
        {
            **schema(
                {
                    "prime": MOD,
                    "generator": array(array(I, 64, 1), 64, 1),
                    "sensors": array(array(I, 64, 1), 32, 1),
                    "pair_size": {"type": "integer", "minimum": 2, "maximum": 7},
                    "ring": {"type": "boolean"},
                    "powers": {"type": "integer", "minimum": 0, "maximum": 64},
                },
                "prime",
                "powers",
            ),
            "oneOf": [
                {
                    "required": ["generator", "sensors"],
                    "not": {"anyOf": [{"required": ["pair_size"]}, {"required": ["ring"]}]},
                },
                {
                    "required": ["pair_size"],
                    "not": {"anyOf": [{"required": ["generator"]}, {"required": ["sensors"]}]},
                },
            ],
        },
        krylov,
    ),
    "core_fibonacci": (
        "Evaluate arbitrary signed braid words in the original six-strand representation, with caller-supplied prime and fifth root.",
        schema(
            {
                "prime": MOD,
                "root": MOD,
                "words": array(array({"type": "integer", "minimum": -5, "maximum": 5}, 128), 128, 1),
                "vector": array(I, 5, 5),
                "functional": array(I, 5, 5),
            },
            "prime",
            "root",
            "words",
        ),
        fibonacci,
    ),
}
