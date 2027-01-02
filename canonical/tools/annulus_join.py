"""Join native E-chart observations to the exact signed annulus calculation."""

from copy import deepcopy
from fractions import Fraction
from itertools import product

REQUIRED_FIXTURES = (
    'C76-E-characters.obl', 'phase.obl', 'nappe.obl', 'spin-projective.obl',
    'odd-crossing.obl', 'twist-unsigned.obl', 'twist-minus.obl', 'interferometer.obl',
)
LABELS = range(16)
ARROWS = range(8)
E_ROWS = (22, 41, 73, 134, 97, 146, 148, 104)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def polar(a, b):
    return sum((row & b).bit_count() for i, row in enumerate(E_ROWS) if a >> i & 1) % 2


def native_actions():
    """Evaluate the archived CXII words on every grade."""
    t = (252, 250, 238, 64, 32, 23, 8, 1)
    s = (148, 146, 134, 84, 39, 27, 2, 1)
    g = s + t
    v = t[::-1] + g + t
    words = []
    for label in LABELS:
        words.append(
            (v if label & 2 else ()) + (g if label & 1 else ())
            + (g + g if label & 4 else ()) + ((64,) if label & 8 else ())
        )

    def enact(word, state):
        for actor in word:
            if polar(actor, state):
                state ^= actor
        return state

    return tuple(tuple(enact(word, state) for state in range(256)) for word in words)


def orbit_and_phase(records):
    bank = records['C76-E-characters.obl']
    phase = records['phase.obl']
    nappe = records['nappe.obl']
    actions = native_actions()
    probes = tuple(action[4] for action in actions)
    require(len(set(probes)) == 16, 'native grade-four orbit')
    for label, probe in enumerate(probes):
        key = 'g' + str(label)
        entry = bank[key]
        require(entry == phase[key] == nappe[key], 'native orbit changed across fixtures')
        if entry['kind'] == 'port':
            require(probe == 1 << entry['id'], 'native seed grade')
        else:
            require(entry['answers'] == [polar(1 << i, probe) for i in ARROWS], 'native orbit grade')

    calibrated = []
    for name, reader in [('x', 1), ('y', 3), ('z', 143), ('a', 128)]:
        raw = bank['raw_' + name]
        require(raw == [polar(reader, probe) for probe in probes], 'native reader ' + name)
        bits = [value ^ raw[0] for value in raw]
        require(bits == bank['label_' + name], 'native offset ' + name)
        calibrated.append(bits)
    labels = tuple(zip(*calibrated, strict=True))

    def mark(operands):
        g, h, k, l = (labels[i] for i in operands)
        return g[0] & h[0] & k[1] & l[3]

    operands = [tuple((i + shift) % 16 for shift in (0, 2, 1, 8)) for i in LABELS]
    columns = []
    for position, (target, source) in enumerate(zip(('xg', 'xh', 'yk', 'al'), ('x', 'x', 'y', 'a'))):
        column = [bank['raw_' + source][indices[position]] for indices in operands]
        require(phase[target] == column, 'shifted phase operand ' + target)
        columns.append(column)
    require(phase['F'] == [a & b & c & d for a, b, c, d in zip(*columns)], 'shifted raw phase')
    require(nappe['nappe_before'] == calibrated[3], 'annulus nappe character')
    require(nappe['nappe_crossed'] == [1 ^ a for a in calibrated[3]], 'native p6 nappe output')
    require(nappe['nappe_kept'] == calibrated[3], 'native p7 nappe output')

    # Correlated operands come from the fixture. The calibrated exponent and
    # the raw native conjunction are both meaningful with distinct offsets.
    return actions, labels, [mark(indices) for indices in operands]


# An integer signed permutation stores the image of basis arrow j as
# ±(i+1). Dense vectors are used only when amplitudes occupy two arrows.
IDENTITY = tuple(i + 1 for i in ARROWS)


def neg(operator):
    return tuple(-image for image in operator)


def compose(left, right):
    return tuple(left[abs(i) - 1] if i > 0 else -left[abs(i) - 1] for i in right)


def inverse(operator):
    out = [0] * len(operator)
    for i, image in enumerate(operator, start=1):
        out[abs(image) - 1] = i if image > 0 else -i
    return tuple(out)


def power(operator, exponent):
    result = IDENTITY
    for _ in range(exponent):
        result = compose(operator, result)
    return result


def chain(*operators):
    result = IDENTITY
    for operator in operators:
        result = compose(result, operator)
    return result


def apply(operator, vector):
    out = [0] * 8
    for image, amplitude in zip(operator, vector, strict=True):
        out[abs(image) - 1] = amplitude if image > 0 else -amplitude
    return tuple(out)


def combine(a, b, sign=1):
    return tuple(x + sign * y for x, y in zip(a, b, strict=True))


def sector(c, vector):
    require(any(vector), 'zero vector has no measured sector')
    image = apply(c, vector)
    if image == vector:
        return 0
    if image == neg(vector):
        return 1
    return None


def annulus():
    """Signed arrow basis of the original compatible spin label group."""
    x = tuple((i ^ 4) + 1 for i in ARROWS)
    z = tuple((i + 1) * (-1 if i & 4 else 1) for i in ARROWS)
    c = tuple((i + 1) * (-1 if i & 2 else 1) for i in ARROWS)
    h = tuple(((i ^ 1) + 1) * (-1 if i & 1 else 1) for i in ARROWS)
    r = tuple(h[i] if i & 2 else i + 1 for i in ARROWS)
    a = compose(x, r)
    g = compose(h, x)
    v = compose(h, z)
    w = tuple((i ^ 2) + 1 for i in ARROWS)
    e4 = chain(g, v, w)
    odd = (compose(c, w), neg(compose(v, e4)), neg(compose(g, e4)), e4)

    require(all(compose(e, e) == neg(IDENTITY) for e in odd), 'Clifford square')
    require(all(compose(e, f) == neg(compose(f, e)) for e, f in product(odd, repeat=2) if e != f),
            'Clifford anticommutation')
    require(chain(*odd) == c and compose(odd[2], odd[3]) == g and compose(odd[1], odd[3]) == v,
            'marked Clifford embedding')
    return dict(H=h, C=c, A=a, B=z, X=x, Z=z, G=g, V=v, W=w), odd


def compatible_labels(m, observed):
    indices = tuple(product(range(4), range(4), range(2)))
    matrices = {}
    for i, j, k in indices:
        signed = chain(power(m['H'], i), power(m['A'], j), power(m['B'], k))
        coordinate = tuple((i * u + j * v + k * w) % 4 for u, v, w in
                           zip((1, 3, 1, 3), (0, 0, 1, 1), (0, 2, 0, 2), strict=True))
        a, b, c, d = coordinate
        charge = ((a * c + b * d) % 4) // 2
        require(compose(signed, signed) == tuple((-1)**charge * z for z in power(m['C'], j % 2)),
                'signed spin square')
        matrices[i, j, k] = signed
        index = i * 8 + j * 2 + k
        require((observed['i0'][index], observed['i1'][index], observed['j0'][index],
                 observed['j1'][index], observed['k'][index], observed['qs'][index])
                == (i % 2, i // 2, j % 2, j // 2, k, charge), 'projective spin receipt')
        require(compose(signed, m['C']) == compose(m['C'], signed), 'even sector action')

    require(len(set(matrices.values())) == 32, 'faithful compatible labels')
    require(m['W'] not in matrices.values(), 'odd exchange in even group')
    for i, j, k in indices:
        require(matrices[(i + 2) % 4, j, k] == neg(matrices[i, j, k]), 'projective sign pair')
        for u, v, w in indices:
            combined = matrices[(i + u) % 4, (j + v) % 4, (k + w) % 2]
            require(compose(matrices[i, j, k], matrices[u, v, w]) ==
                    (neg(combined) if k * v % 2 else combined), 'compatible label product')
    return tuple(matrices.values())


def signed_group(actions, labels, matrices):
    signed = []
    for x, y, central, nappe in labels:
        signed.append(chain(power(matrices['C'], nappe), power(neg(IDENTITY), central),
                            power(matrices['G'], x), power(matrices['V'], y)))
    require(len(set(signed)) == 16, 'native signed embedding')
    require(all(compose(g, matrices['C']) == compose(matrices['C'], g) for g in signed),
            'native quaternionic operators preserve nappe sectors')

    # Compose actual word actions before looking up the corresponding
    # signed matrices. Faithfulness on the grade-four orbit lets us use
    # the image there for lookup and compare the entire action afterward.
    probes = {action[4]: i for i, action in enumerate(actions)}
    for i, j in product(LABELS, repeat=2):
        f, g = actions[i], actions[j]
        k = probes[f[g[4]]]
        require(tuple(f[state] for state in g) == actions[k], 'native action product')
        require(compose(signed[i], signed[j]) == signed[k], 'native to signed group product')
    return signed


def basis(index):
    return tuple(int(i == index) for i in ARROWS)


def returns(m, observed, signed, labels):
    c = m['C']
    sectors = [sector(c, basis(i)) for i in ARROWS]
    crossing = observed['odd-crossing.obl']
    require(crossing['sector'] == sectors, 'basis ordering')
    for name, matrix in m.items():
        require(crossing['s' + name] == [sector(c, apply(matrix, basis(i))) for i in ARROWS],
                'sector action ' + name)
    central_label = labels.index((0, 0, 0, 1))
    require(signed[central_label] == c, 'native a character to Clifford volume')
    out = tuple(tuple(m['X'][i] if p == 0 else (-1)**twist * (i + 1)
                      for i, p in enumerate(sectors)) for twist in (0, 1))
    def arrow_index(n, exponent):
        return 4 * (n // 2) + 2 * exponent + n % 2

    ranks = []
    for twist, operation in enumerate(out):
        for n, exponent in product(range(4), range(2)):
            target = n if exponent else (n + 2) % 4
            expected = (-1)**(twist * exponent) * (arrow_index(target, exponent) + 1)
            require(operation[arrow_index(n, exponent)] == expected, 'historical free-wire return')
        require(compose(operation, operation) == IDENTITY, 'return involution')
        trace = sum((j == i + 1) - (j == -i - 1) for i, j in enumerate(operation))
        ranks.append((8 + trace) // 2)

    for fixture, minus_only in [('twist-unsigned.obl', False), ('twist-minus.obl', True)]:
        cases = [(b, i) for b in (0, 1) for i, p in enumerate(sectors) if not minus_only or p]
        exp = dict(arrow=[], twist=[], sector=[], sign=[], unsigned=[])
        for b, i in cases:
            image = out[b][i]
            for field, value in (('arrow', i), ('twist', b), ('sector', sectors[i]),
                                 ('sign', int(image < 0)), ('unsigned', abs(image) - 1)):
                exp[field].append(value)
        require(all(observed[fixture][key] == values for key, values in exp.items()), 'return ' + fixture)
    require(ranks == [6, 2], 'historical projector ranks')
    return out, ranks


def interfere(m, odd, compatible, return_operators, observed, marks):
    c = m['C']
    x = m['X']
    result = dict(twist=[], xminus=[], odd_sector=[], raw_sector=[], even_sector=[], one_quarter_eigen=[])
    for xminus, twist in product((0, 1), repeat=2):
        sign = (-1)**xminus
        return_operator = return_operators[twist]
        sectors = set()
        for left in (0, 1):
            r = combine(basis(left), basis(left + 4), sign)
            require(apply(x, r) == tuple(sign * a for a in r) and sector(c, r) == 0, 'prepared X sign')
            require(sector(c, apply(return_operator, r)) == 0, 'raw return')
            for even in compatible:
                image = apply(even, r)
                returned = apply(return_operator, image)
                output = apply(inverse(even), returned)
                require(sector(c, image) == sector(c, output) == 0, 'even control')
            for e in odd:
                crossing = apply(e, r)
                require(sector(c, crossing) == 1, 'odd crossing')
                once = apply(return_operator, combine(r, crossing))
                require(sector(c, once) is None, 'single quarter control')
                # Use unnormalised numerator. The product of the two
                # omitted 1/sqrt(2) factors is 1/2.
                after = combine(once, apply(e, once), -1)
                p = sector(c, after)
                require(p == twist ^ xminus, 'odd quarter output')
                require(sum(a*a for a in after) == 4 * sum(a*a for a in r), 'quarter norm')
                sectors.add(p)
        require(len(sectors) == 1, 'preparation independent sector within X sign')
        for key, value in dict(twist=twist, xminus=xminus, odd_sector=sectors.pop(),
                               raw_sector=0, even_sector=0, one_quarter_eigen=0).items():
            result[key].append(value)
    require(all(observed[key] == column for key, column in result.items()), 'prepared detector cross-check')
    require(result['odd_sector'][0] == result['odd_sector'][3] and result['twist'][0] != result['twist'][3],
            'hidden preparation collision')
    # Drive the model with each compiled mark and recover it using the
    # observed sector and declared preparation sign, including both bits.
    recovered = [result['odd_sector'][2 * x + bit] ^ x for bit in marks for x in (0, 1)]
    require(recovered == [bit for bit in marks for _ in (0, 1)] and set(marks) == {0, 1},
            'compiled phase to detector')
    return result['odd_sector']


def memory_controls(m, odd, return_operators):
    """Evaluate the pure-arm specialization of Master XIII using exact probabilities."""
    c = m['C']
    e = odd[0]
    prepared = combine(basis(0), basis(4))
    crossing = apply(e, prepared)
    plus_tag = (Fraction(1), Fraction(0))
    minus_tags = (
        (Fraction(1), Fraction(0)), (Fraction(0), Fraction(1)),
        (Fraction(3, 5), Fraction(4, 5)), (Fraction(-3, 5), Fraction(4, 5)),
        (Fraction(99, 101), Fraction(20, 101)),
    )

    def square_norm(values):
        return sum(v*v for v in values)

    def probabilities(tags, twist):
        returned = []
        for u, v in zip(plus_tag, tags, strict=True):
            incoming = combine(tuple(x*u for x in prepared), tuple(x*v for x in crossing))
            image = apply(return_operators[twist], incoming)
            returned.append(combine(image, apply(e, image), -1))
        # The prepared arrow sum has norm squared two. Normalizing it and
        # accounting for both quarter factors gives a denominator squared eight.
        plus = sum(square_norm([out[i] for i in ARROWS if c[i] > 0]) for out in returned) / 8
        minus = sum(square_norm([out[i] for i in ARROWS if c[i] < 0]) for out in returned) / 8
        require(plus + minus == 1, 'memory detector normalization')
        return (plus, minus)

    report = []
    for s, t in minus_tags:
        require(s*s + t*t == 1, 'tag normalization')
        missing_record = tuple(probabilities((s, t), b) for b in (0, 1))
        expected = tuple(((1 + (-1)**b*s) / 2, (1 - (-1)**b*s) / 2) for b in (0, 1))
        require(missing_record == expected, 'inaccessible record sector probabilities')
        # With equal priors a sign-adjusted sector read gives the optimum.
        # Its bias equals the trace distance of the reduced states because
        # their difference has two eigenvalues +s and -s in the arm basis.
        score = sum(max(missing_record[0][i], missing_record[1][i]) for i in (0, 1)) / 2
        require(score == (1 + abs(s)) / 2, 'pure-tag fidelity law')
        # A sector-controlled real rotation is possible when the tag is
        # accessible. It sends (s,t) to (1,0), preserving the relative sign.
        corrected_tag = (s*s + t*t, -t*s + s*t)
        require(corrected_tag == plus_tag, 'returned tag rotation')
        full_record = tuple(probabilities(corrected_tag, b) for b in (0, 1))
        require(full_record == ((1, 0), (0, 1)), 'accessible record exact readout')
        report.append({
            'hidden_overlap': str(s), 'best_success_if_hidden': str(score),
            'success_if_returned': '1', 'exact_yield_if_hidden': int(t == 0),
        })
    return report


def run(records):
    """Return an exact cross-fixture comparison from native replay receipts."""
    observed = {}
    for name in REQUIRED_FIXTURES:
        record = records[name]
        require(record['all_satisfied'], 'unsatisfied native receipt ' + name)
        observed[name] = record['values']
    actions, labels, marks = orbit_and_phase(observed)
    m, odd = annulus()
    even = compatible_labels(m, observed['spin-projective.obl'])
    signed = signed_group(actions, labels, m)
    return_operators, ranks = returns(m, observed, signed, labels)
    sector = interfere(m, odd, even, return_operators, observed['interferometer.obl'], marks)
    overlap = len(set(signed) & set(even))
    require(overlap == 8, 'native and compatible group intersection')
    for e, i in product(odd, ARROWS):
        unit = basis(i)
        require(sum(a != 0 for a in combine(unit, apply(e, unit))) == 2, 'odd-quarter support')
    return {
        'native_group_products': 256, 'native_compatible_overlap': overlap, 'compatible_label_products': 1024,
        'compiled_marks': marks, 'vacuum_projector_ranks': ranks, 'odd_sector': sector,
        'hidden_preparation_collision': [0, 3], 'compiled_mark_detection_cases': len(marks) * 2,
        'memory': memory_controls(m, odd, return_operators),
        'scope': 'exact annulus model with supplied coherent quarters and historical return',
    }


def negative_controls(records):
    """Corrupt outputs at different joins and require the corresponding failure."""
    mutations = (
        ('phase.obl', 'xg', 'shifted phase operand'),
        ('nappe.obl', 'nappe_crossed', 'native p6 nappe output'),
        ('spin-projective.obl', 'i1', 'projective spin receipt'),
        ('twist-unsigned.obl', 'sign', 'return twist-unsigned'),
        ('interferometer.obl', 'xminus', 'prepared detector cross-check'),
    )
    for name, field, diagnostic in mutations:
        changed = dict(records)
        changed[name] = deepcopy(records[name])
        changed[name]['values'][field][0] ^= 1
        try:
            run(changed)
        except ValueError as exc:
            require(diagnostic in str(exc), 'unexpected negative-control failure')
        else:
            raise ValueError('corruption escaped in ' + name + ' ' + field)
    return len(mutations)
