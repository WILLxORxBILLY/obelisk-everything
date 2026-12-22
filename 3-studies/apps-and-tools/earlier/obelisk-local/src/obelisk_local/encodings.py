"""Exact source encodings of recursive comparisons and rational Gram records."""

from fractions import Fraction

from . import algebra, charges
from .boundary import Invalid
from .orthogonal import array
from .snapshot import schema


def recursive(data):
    comparison = data["comparison"]
    basis = charges.charges({"comparison": comparison})
    form = list(map(charges._row, comparison))
    generators = charges.coordinates(form, basis["cell_pairs"])
    masks = []
    profiles = []
    for i, node in enumerate(data["terms"]):
        if "atom" in node:
            j = node["atom"]
            if j >= len(form):
                raise Invalid("Term atom is outside the comparison table.")
            mask = 1 << j
            profile = form[j]
        else:
            a, b = node["other"]
            if max(a, b) >= i:
                raise Invalid("Otherness terms may reference earlier terms only.")
            mask = masks[a] ^ masks[b]
            profile = profiles[a] ^ profiles[b]
        algebra.require(profile == charges._sum(mask, form))
        masks.append(mask)
        profiles.append(profile)
    n = len(masks)
    probes = data.get("probes", list(range(n)))
    if any(p >= n for p in probes):
        raise Invalid("Probe index is outside the terms.")
    readings = []
    for mask, profile in zip(masks, profiles):
        x, z = 0, 0
        for i, (u, v, _) in enumerate(generators):
            if mask >> i & 1:
                x ^= u
                z ^= v
        row = []
        for p in probes:
            bit = (profile & masks[p]).bit_count() % 2
            # Verify the signed crossing in the other slot as well.
            a, b = 0, 0
            for i, (u, v, _) in enumerate(generators):
                if masks[p] >> i & 1:
                    a ^= u
                    b ^= v
            direct = algebra.mul((x, z, 0), (a, b, 0))[2]
            reverse = algebra.mul((a, b, 0), (x, z, 0))[2]
            algebra.require((direct - reverse) % 4 == 2 * bit)
            row.append(str(bit))
        readings.append("".join(row))
    return {
        "term_masks": [charges._word(m, len(form)) for m in masks],
        "records": readings,
        "probes": probes,
        "rank": basis["charge_dimension"],
        "scope": "Symmetric bilinear extension of the supplied comparison. Signs in ordered products use core_algebra.",
    }


def number(value):
    if isinstance(value, int):
        return Fraction(value)
    try:
        return Fraction(value)
    except (ZeroDivisionError, ValueError):
        raise Invalid("Use an exact rational with a nonzero denominator.") from None


def counts(bits):
    return (
        Fraction((-1 if bits[0] == "1" else 1) * bits[1:].count("0"), bits[1:].count("1") + 1)
        if bits
        else Fraction(0)
    )


def four(values):
    return tuple(number(value) for value in values)


def read_gram(columns, reader):
    a = b = c = d = Fraction(0)
    for column in columns:
        u, v, x, y = (reader(value) for value in column)
        a += u * u + v * v
        b += u * x + v * y
        c += u * y - v * x
        d += x * x + y * y
    return a, b, c, d


def psd(matrix):
    a, b, c, d = matrix
    return a >= 0 and d >= 0 and a * d >= b * b + c * c


def factor(matrix):
    a, b, c, d = matrix
    result = []
    if a:
        result.append((1 / a, (a, Fraction(0), b, c)))
        d -= (b * b + c * c) / a
    if d:
        result.append((d, (Fraction(0), Fraction(0), Fraction(1), Fraction(0))))
    for i, value in enumerate(matrix):
        algebra.require(value == sum(weight * read_gram([col], lambda p: p)[i] for weight, col in result))
    return [{"weight": str(weight), "column": list(map(str, col))} for weight, col in result]


def gram(data):
    h = number(data.get("share", 0))
    if not 0 <= h <= 1:
        raise Invalid("Use an invariant share between zero and one.")
    effects = list(map(four, data.get("effects", [])))
    for a, b, c, d in effects:
        if not psd((a, b, c, d)) or not psd((1 - a, -b, -c, 1 - d)):
            raise Invalid("Effects must lie between zero and identity.")
    out = []
    for state in data["states"]:
        if "words" in state:
            matrix = read_gram(state["words"], counts)
        elif "columns" in state:
            matrix = read_gram(state["columns"], number)
        else:
            matrix = four(state["entries"])
        if not psd(matrix):
            raise Invalid("A Gram record must be positive semidefinite.")
        a, b, c, d = matrix
        trace = a + d
        if trace == 0:
            if h or effects:
                raise Invalid("Normalizing a zero record is undefined.")
            out.append({"entries": list(map(str, matrix)), "trace": "0", "factor": []})
            continue
        x_mask, z_mask, phase = algebra.pauli_product(state.get("transport", []))
        a, d = (d, a) if x_mask else (a, d)
        b *= (-1) ** z_mask
        c *= (-1) ** (x_mask ^ z_mask)
        rho = tuple(value / trace for value in (a, b, c, d))
        a, b, c, d = rho
        remainder = (a - h / 2, b, c, d - h / 2)
        determinant = remainder[0] * remainder[3] - b * b - c * c
        reads = [a * u + 2 * b * v + 2 * c * w + d * z for u, v, w, z in effects]
        algebra.require(all(0 <= r <= 1 for r in reads))
        out.append(
            {
                "entries": list(map(str, rho)),
                "trace": str(trace),
                "bloch": [str(2 * b), str(2 * c), str(a - d)],
                "operator": {"x": str(x_mask), "z": str(z_mask), "p": phase},
                "factor": factor(rho),
                "removal": {
                    "psd": psd(remainder),
                    "determinant": str(determinant),
                    "region": "apex"
                    if remainder == (0, 0, 0, 0)
                    else (
                        "exterior" if not psd(remainder) else "boundary" if determinant == 0 else "interior"
                    ),
                },
                "record": list(map(str, reads)),
            }
        )
    return {
        "states": out,
        "records": [state.get("record", []) for state in out],
        "scope": "Exact rational two-component Gram records. Measurements use the supplied effect and trace rule. Scalar phase is retained in the operator.",
    }


INDEX = {"type": "integer", "minimum": 0, "maximum": 127}
COMPARISON = charges.TOOLS["charges"][1]["properties"]["comparison"]
RATIONAL = {
    "oneOf": [{"type": "integer"}, {"type": "string", "pattern": "^-?[0-9]+(/[0-9]+)?$", "maxLength": 80}]
}
VECTOR = array(RATIONAL, 4, 4)
WORD = {"type": "string", "pattern": "^[01]*$", "maxLength": 512}
TRANSPORT = array({"enum": list("IXZJY")}, 64)
TOOLS = {
    "core_terms": (
        "Compile recursive otherness to compact binary terms and read against arbitrary named comparison probes.",
        schema(
            {
                "comparison": COMPARISON,
                "terms": array(
                    {
                        "oneOf": [
                            schema({"atom": INDEX}, "atom"),
                            schema({"other": array(INDEX, 2, 2)}, "other"),
                        ]
                    },
                    128,
                    1,
                ),
                "probes": array(INDEX, 128),
            },
            "comparison",
            "terms",
        ),
        recursive,
    ),
    "core_gram": (
        "Exact signed counts, Gaussian-rational Gram construction, signed-word transport, invariant-share removal and effects. Counts use first bit for sign, then zeros for numerator and ones for denominator minus one.",
        schema(
            {
                "states": array(
                    {
                        "oneOf": [
                            schema({k: v, "transport": TRANSPORT}, k)
                            for k, v in (
                                ("words", array(array(WORD, 4, 4), 64)),
                                ("columns", array(VECTOR, 64)),
                                ("entries", VECTOR),
                            )
                        ]
                    },
                    48,
                    1,
                ),
                "share": RATIONAL,
                "effects": array(VECTOR, 32),
            },
            "states",
        ),
        gram,
    ),
}


def interpolation(data):
    from .core import _line, exchange
    from .corpus import catalogue
    from .source_vm import SourceVM

    def from_slope(value):
        if value is None:
            return (1, 0)
        part = number(value)
        return part.numerator, part.denominator

    def to_slope(value):
        return None if value[1] == 0 else str(Fraction(*value))

    if "table" in data:
        table = [[None if v is None else number(v) for v in row] for row in data["table"]]
        machine = SourceVM(catalogue()["programs"]["1000740"])
        try:
            raw = machine.call(machine.get("compile_map", {}), [table], {})
        except (ValueError, ArithmeticError, IndexError, TypeError) as exc:
            if isinstance(exc, Invalid):
                raise
            raise Invalid("The interpolation requires distinct inputs and distinct outputs.") from None
        code = [[from_slope(a), from_slope(b)] for a, b in raw]
        checks = [(from_slope(a), from_slope(b)) for a, b in table]
    else:
        code = [[from_slope(a), from_slope(b)] for a, b in data["gates"]]
        checks = []

    def apply(port):
        for i, (a, b) in enumerate(code):
            if i < len(code) - 2:
                port = exchange(a, port, b)
            else:
                port = exchange(a, b, port)
            if max(abs(x).bit_length() for x in port) > 8192:
                raise Invalid("An intermediate projective coordinate exceeded the bit limit.")
        return _line(port)

    for start, goal in checks:
        algebra.require(apply(start) == goal)
    return {
        "gates": [list(map(to_slope, pair)) for pair in code],
        "output": [to_slope(apply(from_slope(port))) for port in data.get("ports", [])],
        "checked_table_rows": len(checks),
        "scope": "Rational exchange compiler from exchange-memory/interpolate.py. First gates carry a moving anchor. Last two apply fixed-anchor corrections.",
    }


PORT = {"oneOf": [*RATIONAL["oneOf"], {"type": "null"}]}
PORTS = array(PORT, 128)
TABLE = array(array(PORT, 2, 2), 24, 2)
# Gate coordinates may grow beyond the start coordinate bound. They retain exact decimal digits.
GATE_PORT = {"oneOf": [RATIONAL["oneOf"][0], {**RATIONAL["oneOf"][1], "maxLength": 2048}, {"type": "null"}]}
GATES = array(array(GATE_PORT, 2, 2), 24, 2)
TOOLS["core_interpolation"] = (
    "Compile or replay the original rational-projective exchange interpolator. Null is infinity.",
    {
        **schema({"table": TABLE, "gates": GATES, "ports": PORTS}),
        "oneOf": [
            {"required": ["table"], "not": {"required": ["gates"]}},
            {"required": ["gates", "ports"], "not": {"required": ["table"]}},
        ],
    },
    interpolation,
)
