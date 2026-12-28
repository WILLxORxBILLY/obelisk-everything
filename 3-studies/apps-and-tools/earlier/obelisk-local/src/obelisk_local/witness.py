"""Finite numerical interfaces to witness observation, scalar and word-code engines."""

from ._native.duality import compiler, observe, scalar
from .boundary import Invalid
from .duality import nat
from .orthogonal import array, BIT
from .snapshot import schema


def common(data):
    try:
        w = scalar.solve(data["rows"], data["d"], data.get("moves", []), data.get("controls", []))
        if isinstance(w, scalar.Obstruction):
            return {"exists": False, "expansions": [list(x) for x in w.expansions]}
        return {"exists": True, "turn": vars(w), "images": [w.apply(x) for x in data.get("vectors", [])]}
    except ValueError:
        raise Invalid("Check the binary space, alternating form and perpendicular gates.") from None


def detector(data):
    table = data["question"]
    a, b = data["left"], data["right"]
    n = len(table)
    if any(len(r) != n for r in table) or len(a) != n or len(b) != n or max(*a, *b, *data["pair"]) >= n:
        raise Invalid("Use a square table and total left and right turns on the same alphabet.")

    def read(x, y):
        return table[x][y]

    t = observe.inspect(read, *data["pair"], a.__getitem__, b.__getitem__)
    bad = observe.obstruction(range(n), read)
    return {
        "baseline": t.baseline,
        "reversed": t.reversed,
        "mixed": t.mixed,
        "first": list(t.first),
        "advanced": list(t.advanced),
        "detects_sign": t.detects_sign,
        "distinguishes": list(t.distinguishes),
        "rectangle": [list(p) for p in bad] if bad else None,
    }


def words(data):
    try:
        codes = compiler.compile_codes(data["gates"], data.get("required", []))
        book = codes[data.get("choice", 0)]
        a = book.encode(data["left"])
        b = book.encode(data["right"])
        c = book.compose(a, b)
        out = {
            "optima": len(codes),
            "transfers": [list(f) for f in book.A],
            "width": c.width,
            "capacity": str(book.count(c.width)),
            "code": str(c.value),
            "representative": list(book.representative(c)),
        }
        if "update" in data:
            u = data["update"]
            if u["position"] >= c.width:
                raise ValueError
            bad = book.conflict(u["gate"])
            if bad:
                out["two_slot_collision"] = [list(row) for row in bad]
            else:
                w = book.update(c, u["position"], u["gate"])
                out["updated"] = str(w.value)
                out["updated_representative"] = list(book.representative(w))
        return out
    except (ValueError, IndexError, ArithmeticError):
        raise Invalid("Check transitivity, required transfers, code choice and letter indices.") from None


LETTER = nat(15)
GATE = array(LETTER, 16, 1)
MASK = nat((1 << 48) - 1)
TOOLS = {
    "witness_scalar": (
        "Find a common binary scalar or a certified obstruction. Symmetric nondegenerate alternating rows and vectors use integer bit masks.",
        schema(
            {
                "rows": array(MASK, 48, 2),
                "d": MASK,
                "moves": array(MASK, 48),
                "controls": array(MASK, 48),
                "vectors": array(MASK, 512),
            },
            "rows",
            "d",
        ),
        common,
    ),
    "witness_observation": (
        "Test a binary detector on a square table with total left and right turn maps. Find a nonzero mixed rectangle.",
        schema(
            {
                "question": array(array(BIT, 96, 1), 96, 1),
                "left": array(nat(95), 96, 1),
                "right": array(nat(95), 96, 1),
                "pair": array(nat(95), 2, 2),
            },
            "question",
            "left",
            "right",
            "pair",
        ),
        detector,
    ),
    "witness_compiler": (
        "Compile optimal associative word codes from transitive gates. Compose words and check updates. Use choice for tied optima.",
        schema(
            {
                "gates": array(GATE, 32, 1),
                "required": array(GATE, 16),
                "choice": nat(65535),
                "left": array(LETTER, 128, 1),
                "right": array(LETTER, 128, 1),
                "update": schema({"gate": GATE, "position": nat(255)}, "gate", "position"),
            },
            "gates",
            "left",
            "right",
        ),
        words,
    ),
}
