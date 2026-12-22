"""The XOR completion of a reciprocal comparison table, over GF(2)."""

from .boundary import Invalid


def _row(bits):
    return int(bits[::-1], 2)


def _word(x, n):
    return format(x, f"0{n}b")[::-1] if n else ""


def _sum(mask, vectors):
    out = 0
    while mask:
        bit = mask & -mask
        out ^= vectors[bit.bit_length() - 1]
        mask ^= bit
    return out


def _eliminate(rows):
    """Reduced rows plus combinations of the original rows certifying each pivot."""
    rows = [(r, 1 << i) for i, r in enumerate(rows)]
    pivots = []
    for k in range(max((v.bit_length() for v, _ in rows), default=0)):
        pos = len(pivots)
        index = next((j for j in range(pos, len(rows)) if rows[j][0] >> k & 1), None)
        if index is None:
            continue
        rows[pos], rows[index] = rows[index], rows[pos]
        row, witness = rows[pos]
        for j, (r, w) in enumerate(rows):
            if j != pos and r >> k & 1:
                rows[j] = (r ^ row, w ^ witness)
        pivots.append(k)
    return dict(zip(pivots, rows))


def _kernel(pivots, n):
    for i in range(n):
        if i not in pivots:
            yield (1 << i) | sum(((row >> i) & 1) << j for j, (row, _) in pivots.items())


def _cells(form):
    # Symplectic elimination keeps track of vectors in the original basis.
    def pair(x, y):
        return (_sum(x, form) & y).bit_count() % 2

    remaining = [1 << i for i in range(len(form))]
    while remaining:
        a = remaining.pop(0)
        b = next((v for v in remaining if pair(a, v)), None)
        if b is None:
            continue
        remaining.remove(b)
        yield [_word(a, len(form)), _word(b, len(form))]
        remaining = [x ^ (a if pair(x, b) else 0) ^ (b if pair(x, a) else 0) for x in remaining]


def coordinates(form, cells):
    from .algebra import mul, require

    pairs = [(_row(a), _row(b)) for a, b in cells]

    def lift(profile):
        def bits(side):
            return sum(((profile & pair[side]).bit_count() & 1) << i for i, pair in enumerate(pairs))

        return bits(1), bits(0), 0

    ops = list(map(lift, form))
    # The commutator must reproduce every entry, including the radical.
    for i, a in enumerate(ops):
        for j, b in enumerate(ops):
            require((mul(a, b)[2] - mul(b, a)[2]) % 4 == 2 * ((form[i] >> j) & 1))
    return ops


def charges(data):
    n = len(data["comparison"])

    def words(field, fallback):
        if field not in data:
            return fallback
        if any(len(w) != n or set(w) - {"0", "1"} for w in data[field]):
            raise Invalid("All words must be binary strings with one digit per name.")
        return [_row(w) for w in data[field]]

    form = words("comparison", [])
    unit = [1 << i for i in range(n)]
    if any(
        form[i] & unit[i] or any(((form[i] >> j) ^ (form[j] >> i)) & 1 for j in range(i)) for i in range(n)
    ):
        raise Invalid("Use a symmetric comparison table with zero diagonal.")
    probes = words("probes", unit)
    targets = words("target_probes", unit)
    steps = words("transvections", [])

    def move(x):
        for v in steps:
            if (_sum(v, form) & x).bit_count() & 1:
                x ^= v
        return x

    # Each observed probe acts after transport. Targets concern the initial word.
    moved = [move(x) for x in unit]
    rows = [_sum(v, form) for v in probes]
    read = [sum(((r & x).bit_count() & 1) << i for i, x in enumerate(moved)) for r in rows]
    want = [_sum(v, form) for v in targets]
    pivots = _eliminate(read)
    kernel = list(_kernel(pivots, n))
    hidden = next((x for x in kernel if any((x & t).bit_count() & 1 for t in want)), None)

    def see(x, functions):
        return "".join(str((x & r).bit_count() & 1) for r in functions)

    def example(x):
        return {
            "word": _word(x, n),
            "final_word": _word(move(x), n),
            "record": see(x, read),
            "target": see(x, want),
        }

    full = _eliminate(form)
    result = {
        "domain": "all binary words on the supplied names",
        "charge_dimension": len(full),
        "charge_count": str(2 ** len(full)),
        "radical_basis": [_word(x, n) for x in _kernel(full, n)],
        "cell_pairs": list(_cells(form)),
        "record_rank": len(pivots),
        "silent_basis": [_word(v, n) for v in kernel],
        "missing_bits": len(_eliminate(read + want)) - len(pivots),
        "verdict": "collision" if hidden is not None else "recovers",
        "examples": [example(x) for x in words("words", [])],
    }
    coordinates(form, result["cell_pairs"])
    if hidden is not None:
        result["collision"] = [example(0), example(hidden)]
    else:
        masks = []
        for t in want:
            coeff = 0
            for j, (r, w) in pivots.items():
                if t >> j & 1:
                    coeff ^= w
                    t ^= r
            if t:
                raise ArithmeticError("Inconsistent GF(2) certificate.")
            masks.append(_word(coeff, len(probes)))
        result["decoder_xor_masks"] = masks
    return result


def _words(label, minimum=0):
    return {
        "type": "array",
        "description": label,
        "minItems": minimum,
        "maxItems": 64,
        "items": {"type": "string", "pattern": "^[01]+$", "minLength": 1, "maxLength": 64},
    }


TOOLS = {
    "charges": (
        (
            "Complete a binary comparison under XOR. Compute the radical, paired cells, transvection dynamics and "
            "exact recovery of initial charge readings from final probes over ALL words. Leftmost digit names index 0."
        ),
        {
            "type": "object",
            "required": ["comparison"],
            "additionalProperties": False,
            "properties": {
                "comparison": _words("Symmetric rows, one bit per name, zero diagonal.", 1),
                "probes": _words("Probe words after evolution. Default all names."),
                "target_probes": _words("Initial probes to recover. Default full response profile."),
                "transvections": _words("In order, add each word iff it detects the current word."),
                "words": _words("Optional initial words to evaluate."),
            },
        },
        charges,
    )
}
