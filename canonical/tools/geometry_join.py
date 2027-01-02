"""Replay the join from native port incidence through the pointed boundary tower."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations, product
from math import exp, gcd, isclose, log
from pathlib import Path
import re


INPUTS = ('cone.obl', 'interior.obl', 'wall-lift.obl')
FIXTURES = Path(__file__).resolve().parents[1] / 'fixture'
IDENTITY = ((1, 0), (0, 1))
QUARTER = ((0, -1), (1, 0))


def require(condition, message):
    if not condition:
        raise ValueError(message)


def bracket(p, q):
    return p[0] * q[1] - p[1] * q[0]


def matrix_product(a, b):
    return tuple(tuple(sum(x*y for x, y in zip(row, col)) for col in zip(*b)) for row in a)


def act(matrix, vector):
    return tuple(sum(x*y for x, y in zip(row, vector)) for row in matrix)


def scale(matrix, coefficient):
    return tuple(tuple(coefficient*x for x in row) for row in matrix)


def subtract(a, b):
    return tuple(tuple(x-y for x, y in zip(r, s)) for r, s in zip(a, b))


def line_form(p, q):
    x, y = p
    u, v = q
    return -(x*v+y*u), 2*x*u, -2*y*v


def commutator(a, b):
    x, y, z = a
    u, v, w = b
    return y*w-z*v, 2*(x*v-y*u), 2*(z*u-x*w)


def square(a):
    x, y, z = a
    return x*x+y*z


def transport(x, s, y):
    """Preserve the marked shared vector and determinant bracket."""
    denominator = bracket(x, s)
    ratio = Fraction(denominator, bracket(y, s))
    columns = [
        tuple((bracket(v, s)*ratio*a + bracket(x, v)*b)/denominator for a, b in zip(y, s))
        for v in IDENTITY
    ]
    return tuple(zip(*columns))


def native_geometry(name, record):
    """Bind the fixture declarations to the engine's line and judgment records."""
    source = (FIXTURES / name).read_text()
    declaration = re.search(r'port \[([^\n]+)\]', source)[1]
    point_rows = re.findall(r'(\w+) = \[(-?\d+), (-?\d+)\]', declaration)
    points = {p: (int(x), int(y)) for p, x, y in point_rows}
    ids = {p: i for i, p in enumerate(points)}
    for p, x, y in re.findall(r'^port (\w+) = port\((-?\d+), (-?\d+)\)', source, re.M):
        item = record['values'][p]
        require(item['kind'] == 'port' and item['name'] == p and item['id'] == len(ids),
                f'{name}: explicit port identity')
        points[p] = tuple(map(int, item['coords']))
        require(points[p] == (int(x), int(y)), f'{name}: explicit port coordinates')
        ids[p] = item['id']

    forms = {}
    endpoints = {}
    for label, item in record['values'].items():
        if item['kind'] != 'line':
            continue
        p, q = item['ends']
        require(item['port_ids'] == [ids[p], ids[q]], f'{name}: line endpoint IDs')
        require(label == f'e_{p}{q}', f'{name}: line label')
        forms[label] = line_form(points[p], points[q])
        endpoints[label] = (p, q)
        require(square(forms[label]) == bracket(points[p], points[q])**2 == int(item['sq']) > 0,
                f'{name}: line square')
    require(set(endpoints.values()) == set(permutations(points, 2)), f'{name}: ordered line census')

    accepted = set()
    disjoint = {}
    source_judgments = re.findall(r'^(prove|refute) (compose|witness)\(([^\n]+)\)$', source, re.M)
    for (mode, operation, arguments), judgment in zip(source_judgments, record['judgments'], strict=True):
        require(judgment['satisfied'] and (judgment['mode'], judgment['head']) == (mode, operation),
                f'{name}: judgment identity')
        evidence = judgment['evidence']
        names = arguments.split(', ')
        p, q = endpoints[names[-2]]
        r, s = endpoints[names[-1]]
        if operation == 'compose':
            require(evidence['left_ports'] == [ids[p], ids[q]] and
                    evidence['right_ports'] == [ids[r], ids[s]],
                    f'{name}: composition endpoints')
            if mode == 'prove':
                require(q == r and len({p, q, s}) == 3 and
                        evidence['status'] == 'quadratic_shared_port_elimination',
                        f'{name}: admissible star')
                accepted.add((p, q, s))
            else:
                require(q != r or p == s, f'{name}: composition rejection')
        else:
            n = commutator(forms[names[1]], forms[names[2]])
            a, b, c = forms[names[0]]
            d, e, f = n
            omega = 2*a*d+b*f+c*e
            expected = square(commutator((a, b, c), n))
            require((int(evidence['omega']), int(evidence['sq']), evidence['on_shared_port']) ==
                    (omega, expected, expected == 0) and (expected == 0) == (mode == 'prove'),
                    f'{name}: witness values')
            if not {p, q}.intersection((r, s)):
                disjoint.setdefault((names[1], names[2]), []).append((square(n), expected))

    return points, accepted, disjoint


def word_address(target, shear):
    """Find and evaluate the reverse Euclidean word, up to projective sign."""
    u, v = target
    operations = []
    require(gcd(u, v) == 1, 'nonprimitive target')
    while v:
        quotient, remainder = divmod(u, v)
        operations.extend((('T', quotient), ('J', -1)))
        u, v = -v, remainder
    exponent = int(shear[0][1])
    image = (1, 0)
    word = ([('J', 1), ('J', 1)] if u == -1 else []) + list(reversed(operations))
    for operation, power in word:
        matrix = ((1, power*exponent), (0, 1)) if operation == 'T' else scale(QUARTER, power)
        image = act(matrix, image)
    require(image == target, 'rational port word failed')
    return image, word


def cone_remainder(p):
    # Depth one in the declared positive chart. The resulting matrix kills p.
    x, y = p
    weight = Fraction(2, x*x+y*y)
    remainder = scale(((y*y, -x*y), (-x*y, x*x)), weight)
    require(bracket(*remainder) == 0 and act(remainder, p) == (0, 0), 'rank-one remainder')
    return remainder, weight


def signed_comparison(p):
    x, y = p
    norm = x*x+y*y
    return scale(((x*x-y*y, 2*x*y), (2*x*y, y*y-x*x)), Fraction(1, norm))


def defect(p, q):
    cone_p, weight_p = cone_remainder(p)
    cone_q, weight_q = cone_remainder(q)
    cone_sum = subtract(cone_p, scale(cone_q, -1))
    det = bracket(*cone_sum)
    a, b = signed_comparison(p), signed_comparison(q)
    require(a == subtract(IDENTITY, cone_p) and b == subtract(IDENTITY, cone_q),
            'remainder and signed comparison chart')
    projection = scale(subtract(IDENTITY, scale(a, -1)), Fraction(1, 2))
    ap_b = matrix_product(a, b)
    bias = Fraction(ap_b[0][0] + ap_b[1][1], 2)
    dot = sum(x*y for x, y in zip(p, q))
    signed_bracket = bracket(p, q)
    require(det == weight_p*weight_q*signed_bracket**2, 'two-port cone determinant')
    require(bias == Fraction(dot*dot-signed_bracket*signed_bracket, dot*dot+signed_bracket*signed_bracket),
            'signed comparison bias')
    compression = matrix_product(matrix_product(projection, b), projection)
    require(compression == scale(projection, bias), 'F09 compressed comparison')
    loss_operator = matrix_product(matrix_product(subtract(IDENTITY, projection), b), projection)
    adjoint = tuple(zip(*loss_operator))
    loss = 1-bias*bias
    require(matrix_product(adjoint, loss_operator) == scale(projection, loss), 'F09 return defect')
    comm = subtract(ap_b, matrix_product(b, a))
    require(matrix_product(comm, comm) == scale(IDENTITY, -4*loss), 'signed causal commutator square')
    probabilities = [(1+bias)/2, (1-bias)/2]
    require(bias != 0 or signed_bracket % 2 == 1, 'entropy orthogonality and dyadic transversality')
    return {'bias': str(bias), 'loss': str(loss), 'born': list(map(str, probabilities)),
            'uniform': bias == 0, 'signed_bracket': signed_bracket,
            'cone_sum_determinant': str(det)}


def boundary(p, modulus):
    x, y = p
    return {((i*x)%modulus, (i*y)%modulus, (-j*y)%modulus, (j*x)%modulus)
            for i, j in product(range(modulus), repeat=2)}


def intersection_size(p, q, modulus):
    shared = boundary(p, modulus) & boundary(q, modulus)
    divisor = gcd(modulus, bracket(p, q))
    require(len(shared) == divisor**2, 'boundary intersection')
    return {'common_labels': len(shared), 'simple_defect_dimension': modulus//divisor,
            'return_channels': (modulus//divisor)**2}


def condense(labels, fine, coarse):
    ratio = fine // coarse
    return {(u%coarse, v%coarse, a//ratio%coarse, b//ratio%coarse)
            for u, v, a, b in labels if a % ratio == b % ratio == 0}


def wall(family, fine, coarse):
    boundaries = [boundary(p, fine) for p in family]
    common = condense(set.intersection(*boundaries), fine, coarse)
    pair_images = [condense(a & b, fine, coarse) for a, b in combinations(boundaries, 2)]
    require(common == set.intersection(*pair_images), 'pointed common label gluing')
    coarse_common = set.intersection(*(boundary(p, coarse) for p in family))
    require(common <= coarse_common, 'coarse boundary membership')
    ratio = fine // coarse
    order = gcd(fine, *(bracket(family[0], p) for p in family[1:]))
    expected = gcd(coarse, order) * max(1, order // ratio)
    require(len(common) == expected, 'resolution wall index')
    return common, coarse_common


def entropy_nats(weight):
    return -sum(float(p)*log(float(p)) for p in (weight, 1-weight) if p)


def r046(state, weight, axis, generator, l2, connectivity):
    alignment = Fraction(defect(axis, generator)['bias'])
    contrast = 2*weight-1
    projection = scale(subtract(IDENTITY, scale(signed_comparison(generator), -1)), Fraction(1, 2))
    complement = subtract(IDENTITY, projection)
    same = matrix_product(matrix_product(projection, state), projection)
    other = matrix_product(matrix_product(complement, state), complement)
    dephased = subtract(same, scale(other, -1))
    expected = scale(subtract(IDENTITY, scale(signed_comparison(generator), -contrast*alignment)), Fraction(1, 2))
    require(dephased == expected, 'R046 spectral dephasing')
    entropy = entropy_nats(weight)
    dephased_entropy = entropy_nats((1+contrast*alignment)/2)
    purity = exp(-entropy)
    motion = 1-exp(entropy-dephased_entropy)
    l3 = 1-float(connectivity)*purity*motion
    dynamism = float(l2)*(1-l3)
    require(isclose(dynamism, float(l2*connectivity)*(purity-exp(-dephased_entropy)), abs_tol=1e-14),
            'R046 L2 times one minus L3')
    return {'generator_axis': list(generator), 'alignment': str(alignment),
            'l2': str(l2), 'connectivity': str(connectivity), 'l3': l3, 'dynamism': dynamism}


def thermal_square(points, shear, x):
    a, b, c = (points[key] for key in ('A', 'B', 'C'))
    d = c
    for _ in range(x):
        d = act(shear, d)
    d = tuple(int(y) for y in d)
    address, word = word_address(d, shear)
    require(address == d and gcd(*d) == 1, 'generated fourth port')
    frame = (a, b, c, d)
    holonomy = IDENTITY
    for i in range(4):
        leg = transport(*(frame[(i+j)%4] for j in range(3)))
        holonomy = matrix_product(leg, holonomy)
    m, n = Fraction(holonomy[0][0]), Fraction(holonomy[1][1])
    ratio = Fraction(bracket(a, b)*bracket(c, d), bracket(a, d)*bracket(b, c))
    require(ratio == x and holonomy[0][1] == holonomy[1][0] == 0 and
            sorted((m, n)) == sorted((-ratio, -1/ratio)) and bracket(*holonomy) == 1,
            'historical four-port signed holonomy')
    spectral_sum = abs(m)+abs(n)
    action = (abs(m)-abs(n))**2/2
    state = scale(holonomy, -1/spectral_sum)
    weight = max(state[0][0], state[1][1])
    contrast = 2*weight-1
    require(weight == x*x/Fraction(1+x*x) and action/spectral_sum**2 == contrast**2/2,
            'thermal probabilities and normalized action')

    alignment_axis = a if state[0][0] >= state[1][1] else b
    transverse = r046(state, weight, alignment_axis, c, Fraction(3, 2), Fraction(2, 3))
    parallel = r046(state, weight, alignment_axis, alignment_axis, Fraction(3, 2), Fraction(2, 3))
    require(transverse['alignment'] == '0' and parallel['alignment'] == '1',
            'running-generator controls')
    require(parallel['dynamism'] == 0 and (transverse['dynamism'] > 0) == (x > 1),
            'R046 same-state counterexample')

    determinants = [abs(bracket(p, q)) for p, q in combinations(frame, 2)]
    valuations = [(value & -value).bit_length()-1 for value in determinants]
    fusion = {str(modulus): [intersection_size(p, q, modulus)['common_labels']
                              for p, q in combinations(frame, 2)] for modulus in (2, 4, 8, 16)}
    return {
        'x': x, 'fourth_port': list(d), 'word': [list(op) for op in word],
        'signed_holonomy': [[str(v) for v in row] for row in holonomy],
        'cross_ratio': str(ratio), 'spectrum': [str(m), str(n)],
        'thermal_weights': [str(weight), str(1-weight)], 'beta': 2*log(x),
        'entropy_nats': entropy_nats(weight), 'normalized_action': str(action/spectral_sum**2),
        'residue_frame_mod_8': [[v%8 for v in p] for p in frame],
        'pair_bracket_valuations': valuations, 'fusion_intersection_counts': fusion,
        'r046': {'transverse': transverse, 'parallel': parallel},
    }


def thermal_controls(points, shear):
    harmonic, distorted = (thermal_square(points, shear, x) for x in (1, 9))
    # Equal bracket valuations force equality of all dyadic intersection cardinalities.
    for field in ('residue_frame_mod_8', 'pair_bracket_valuations', 'fusion_intersection_counts'):
        require(harmonic[field] == distorted[field], f'equal-fusion square control: {field}')
    require(harmonic['entropy_nats'] > distorted['entropy_nats'] and
            harmonic['r046']['transverse']['dynamism'] < distorted['r046']['transverse']['dynamism'],
            'same-label entropy and motion control')
    return {'harmonic': harmonic, 'distorted': distorted}

def run(records):
    """Take fresh replay.result outputs for INPUTS and return exact evidence."""
    points, stars, _ = native_geometry('cone.obl', records['cone.obl'])
    interior_points, _, pairs = native_geometry('interior.obl', records['interior.obl'])
    require(points == interior_points and len(stars) == 24, 'native geometry case space')
    require(len(pairs) == 24 and all(len(v) == 12 for v in pairs.values()), 'disjoint witness cases')
    signs = Counter()
    for evidence in pairs.values():
        q = evidence[0][0]
        require(all(n == q for n, _ in evidence), 'constant pair commutator')
        minimum = min(w for _, w in evidence)
        require((q, minimum > 0) in {(-16, True), (32, False)} and minimum != 0,
                'interior and exterior separation')
        signs[q] += 1
    require(signs == {-16: 8, 32: 16}, 'disjoint pair sign census')

    # The native accepted records authorize which incidences enter this exact model.
    shear = transport(*(points[p] for p in ('B', 'A', 'C')))
    require(('B', 'A', 'C') in stars and shear == ((1, 1), (0, 1)), 'historical unit shear')
    for p, common, q in stars:
        t = transport(points[p], points[common], points[q])
        require(bracket(*t) == 1 and act(t, points[common]) == points[common], 'marked star transport')
    for a, b, c in permutations(points, 3):
        require({(a, b, c), (b, c, a), (c, a, b)} <= stars, 'native triangle incidences')
        u = transport(points[a], points[b], points[c])
        v = transport(points[b], points[c], points[a])
        w = transport(points[c], points[a], points[b])
        holonomy = matrix_product(w, matrix_product(v, u))
        require(matrix_product(holonomy, holonomy) == scale(IDENTITY, -1), 'triangle holonomy')

    p = points['A']
    # Common labels can agree even when their signed comparison biases differ.
    targets = (points['C'], (9, 1), (9, 8), (1, 2))
    addresses = [word_address(q, shear) for q in targets]
    comparisons = [defect(p, q) for q, _ in addresses]
    dyadic = [{str(n): intersection_size(p, q, n) for n in (2, 4, 8, 16)} for q, _ in addresses]
    require(dyadic[0] == dyadic[1] and comparisons[0]['uniform'] and not comparisons[1]['uniform'],
            'transverse entropy counterexample')
    require(boundary(p, 8) == boundary(addresses[2][0], 8) and not comparisons[2]['uniform'],
            'coarse entropy counterexample')

    q = addresses[-1][0]
    common, coarse = wall((p, q), 4, 2)
    wall((p, q, addresses[2][0]), 8, 2)
    require(len(common) == 2 and len(coarse) == 4, 'minimal wall deficit')
    lifts = list(product((1, 3), (0, 2)))
    owner_p, owner_q = ([int((*x, 0, 0) in boundary(port, 4)) for x in lifts] for port in (p, q))
    wall_values = records['wall-lift.obl']['values']
    require(records['wall-lift.obl']['judgments'][0]['evidence']['collision'] == [0, 1],
            'native wall collision')
    require(wall_values == {'coarse': [1]*4, 'common': [a*b for a, b in zip(owner_p, owner_q)],
                            'fine_b1': [int(v == 2) for u, v in lifts], 'on_p': owner_p, 'on_q': owner_q},
            'native wall-lift and generated boundary disagree')

    return {
        'frame': {name: list(point) for name, point in points.items()},
        'thermal': thermal_controls(points, shear),
        'native_stars': len(stars),
        'disjoint_pairs': {str(k): signs[k] for k in sorted(signs)},
        'transport': {'shared_vector': list(p), 'shear': [[int(x) for x in row] for row in shear],
                      'triangle_square': [[-1, 0], [0, -1]]},
        'ports': [{'port': list(q), 'word': [list(step) for step in word], 'signed': signed, 'dyadic': tower}
                  for (q, word), signed, tower in zip(addresses, comparisons, dyadic)],
        'wall': {'fine': 4, 'coarse': 2, 'common_image': sorted(map(list, common)),
                 'coarse_common': sorted(map(list, coarse)), 'native_lift_owners': [owner_p, owner_q]},
    }
