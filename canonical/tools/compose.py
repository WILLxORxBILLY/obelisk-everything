"""Run one finite computation from native orbit to compiled delivery and sector readout."""
from copy import deepcopy
import hashlib
from itertools import product
import json
from pathlib import Path
import tempfile

import annulus_join as spin
import execution_join
import geometry_join as geo
from guarded import Receiver
import replay

FIXTURES = replay.BASE / 'fixture'
CASES = range(32)


def require(ok, label):
    if not ok:
        raise ValueError('composition: ' + label)


def domain(name, expressions):
    return 'case ' + name + ' = [' + ','.join(expressions) + ']'


def operands(i):
    # Each position traverses the group. The four selected characters vary
    # independently, while the full group elements remain correlated.
    j = i % 16
    rotate = (j >> 1) | ((j & 1) << 3)
    return j, rotate, rotate, j


def prefix():
    orbit = (FIXTURES / 'phase.obl').read_text().split('case G =', 1)[0]
    require('g15=' in orbit.replace(' ', '') and 'read ' not in orbit, 'orbit prefix')
    lines = [orbit.rstrip(), '# Four calibrated characters and two preparation signs.',
             'flipped = turn(p6,g0)', 'ry = other(p0,p1)']
    for pos, name in enumerate(('argG', 'argH', 'argK', 'argL')):
        lines.append(domain(name, ('g'+str(operands(i)[pos]) for i in CASES)))
    lines.append(domain('originCases', ['g0'] * 32))
    lines.append(domain('preparations', ['g0'] * 16 + ['flipped'] * 16))
    return '\n'.join(lines) + '''
read rx0 = compare(p0,originCases)
read ry0 = compare(ry,originCases)
read ra0 = compare(p7,originCases)
read rg = compare(p0,argG)
read rh = compare(p0,argH)
read rk = compare(ry,argK)
read rl = compare(p7,argL)
read cg = other(rg,rx0)
read ch = other(rh,rx0)
read ck = other(rk,ry0)
read cl = other(rl,ra0)
read leftPair = change(cg,ch)
read rightPair = change(ck,cl)
read exponent = change(leftPair,rightPair)
read prep = compare(p7,preparations)
read sector = other(exponent,prep)
read decoded = other(sector,prep)
prove derive([cg,ch,ck,cl],exponent)
refute covers([cg,ch,ck],exponent)
refute covers(sector,exponent)
prove covers([sector,prep],exponent)
prove covers(decoded,exponent)
'''


def lift(first, mapping):
    # The host selects grades from pass one. Fundamental's compile takes
    # an explicit domain and compiles the continuation on pass two.
    names = ('zero', 'p0', 'p1', 'p01')
    chosen = [names[mapping[2*h+k]] for h, k in zip(first['leftPair'], first['rightPair'], strict=True)]
    return '\nzero = other(p0,p0)\np01 = other(p0,p1)\n' + domain('lifted', chosen) + '''
read request = compare(p0,lifted)
read prior = compare(p1,lifted)
read restored = other(request,prior)
read response = change(request,restored)
prove covers(response,exponent)
prove covers(exponent,response)
refute reuse(lifted,response,[turn(p0)])
machine = compile(lifted,response,[turn(p0)])
prove reuse(lifted,machine,[turn(p0)])
prove reversible(lifted,machine,response,[turn(p0)])
'''


def compile_program(mapping):
    with tempfile.TemporaryDirectory(dir=replay.WORK) as tmp:
        path = Path(tmp)/'composition.obl'
        source = prefix()
        path.write_text(source)
        first = replay.result(path)['values']
        source += lift(first, mapping)
        path.write_text(source)
        final = replay.result(path)
        require(all(final['values'][k] == v for k, v in first.items()), 'first-pass operands changed')
        return source, final, replay.invert(path, final)


def frame_operators(frame):
    m, odd = spin.annulus()
    for key, axis, sign in [('A','Z',1), ('B','Z',-1), ('C','X',1), ('S','X',-1)]:
        matrix = geo.signed_comparison(frame[key])
        for arrow in spin.ARROWS:
            expected = tuple(sign*t for t in spin.apply(m[axis], spin.basis(arrow)))
            found = tuple(matrix[j//4][arrow//4] if j%4 == arrow%4 else 0 for j in spin.ARROWS)
            require(found == expected, 'port to spin ' + key)
    return m, odd[0]


def read_sector(frame, m, odd, sign, exponent):
    # Use the geometric X eigenline. Two quarter normalizations give a
    # common denominator of two, so the numerators remain integral.
    u, v = frame['S' if sign else 'C']
    state = (u, 0, 0, 0, v, 0, 0, 0)
    require(spin.sector(m['C'], state) == 0, 'source sector')
    y = spin.combine(state, spin.apply(odd, state))
    xy = spin.apply(m['X'], y)
    returned = tuple((-1)**exponent*y[i] if i & 2 else xy[i] for i in spin.ARROWS)
    z = spin.combine(returned, spin.apply(odd, returned), -1)
    require(sum(i*i for i in z) == 4*sum(i*i for i in state), 'return norm')
    return spin.sector(m['C'], z)


def verify(records, values, execution, geometry, annulus, loops):
    bank = records['C76-E-characters.obl']['values']
    four = records['closure.obl']['values']
    guard = records['guarded.obl']['values']
    for j in range(16):
        require(values['g'+str(j)] == bank['g'+str(j)], 'orbit address')
    machine = values['machine']
    require(machine['is_reversible'] and machine['num_classes'] == 3, 'machine')
    frame = geometry['frame']
    m, odd = frame_operators(frame)
    rows, transport = [], {}
    patterns = set()
    for i in CASES:
        chars = tuple(bank['label_'+s][j] for s, j in zip('xxya', operands(i), strict=True))
        require(chars == tuple(values[k][i] for k in ('cg','ch','ck','cl')), 'calibration')
        h, k = values['leftPair'][i], values['rightPair'][i]
        require((h,k) == (chars[0] & chars[1], chars[2] & chars[3]), 'pair factorization')
        idx = 2*h+k
        grade = execution['embedding'][idx]
        require((values['request'][i], values['prior'][i], values['restored'][i]) ==
                (guard['hit'][grade], guard['paid'][grade], guard['post'][grade]) == (h,h^k,k),
                'wrong pre/post comparison')
        bit = values['exponent'][i]
        require(bit == four['v_both'][idx] == values['response'][i] == guard['write'][grade],
                'target or polarity')
        prep = values['prep'][i]
        require(prep == i//16, 'preparation sign')
        patterns.add(chars+(prep,))
        cls = machine['class_of'][i]
        c0 = four['q_turn_a']['class_of'][idx]
        require(transport.setdefault(cls, c0) == c0, 'inconsistent class transport')
        receiver = Receiver(i, grade, guard)
        offer = receiver.offer()
        require(receiver.deliver(offer) and not receiver.deliver(offer), 'delivery protocol')
        require(receiver.writes == ([(0, offer.after, bit)] if h else []), 'guarded output')
        expected_next = execution['embedding'][2*h+(h^k)]
        lifted = geo.act(loops['lower'], (h, h^k))
        require(2*(lifted[0]%2)+lifted[1]%2 == expected_next, 'closed loop to receiver')
        require(receiver.grade == expected_next, 'successor grade')
        sector = read_sector(frame, m, odd, prep, offer.value)
        require(sector == values['sector'][i] == annulus['odd_sector'][2*prep+bit], 'returned sector')
        require((sector ^ prep) == values['decoded'][i] == bit, 'calibrated output')
        rows.append(dict(case=i, characters=list(chars), profile=idx, grade=grade, quotient=cls,
                         next_grade=receiver.grade, reads=receiver.reads, wrote=bool(receiver.writes),
                         phase=bit, preparation=prep, sector=sector, decoded=sector^prep))
    require(patterns == set(product(range(2), repeat=5)), 'operand coverage')
    require(set(transport) == set(transport.values()) == {0,1,2}, 'class bijection')
    for cls, q in transport.items():
        require(transport[machine['transitions'][0][cls]] == four['q_turn_a']['transitions'][0][q],
                'successor map')
    return rows, transport


def closed_turn(frame):
    """CXXV on the actual ABC vectors. Reduce only the integral composite."""
    from fractions import Fraction as Q
    mul = geo.matrix_product
    a, b, c = (tuple(frame[k]) for k in 'ABC')
    shear = geo.transport(b, a, c)
    require(shear == ((1, 1), (0, 1)), 'marked address generator')
    paths = []
    def loop(vertices):
        result = geo.IDENTITY
        for j, p in enumerate(vertices):
            result = mul(geo.transport(p, vertices[(j+1) % len(vertices)],
                                       vertices[(j+2) % len(vertices)]), result)
        return result

    def square(context, scale):
        # Chart columns are actual lines of the same frame. Each auxiliary
        # ray is generated as a primitive address, including its orientation.
        u, v = {'AB': (a,b), 'AC': (a,c), 'BC': (c,b)}[context]
        require(geo.bracket(u, v) == 1, 'common frame')
        r = 1-scale
        def address(x, y):
            target = tuple(x*i+y*j for i,j in zip(u, v))
            found, word = geo.word_address(target, shear)
            return found, word
        p, w = address(1, 1)
        q, z = address(r.numerator, r.denominator)
        paths.append(dict(context=context, scale=str(scale), auxiliary=[p,q], words=[w,z]))
        m = loop([u, v, p, q])
        require(geo.act(m, u) == tuple(scale*i for i in u) and
                geo.act(m, v) == tuple(i/scale for i in v), 'historical loop orientation')
        return m

    def inverse(m):
        ((u,v),(w,x)) = m
        require(u*x-v*w == 1, 'determinant')
        return ((x,-v),(-w,u))

    def difference(context, t):
        return mul(square(context,t), square('AB',1/t))

    def generated(context, s, t):
        return mul(difference(context,t), inverse(difference(context,s)))

    # s²−t² = 1. The first route uses three even contexts. The
    # second route needs an odd AB triangle and just two contexts.
    s, t = Q(5,4), Q(-3,4)
    lower = generated('BC', 1/s, 1/t)
    upper = generated('AC', s, t)
    quarter = loop([a,b,c])
    require(quarter == geo.QUARTER and upper == shear, 'two-context generators')
    require(lower == mul(mul(quarter, inverse(upper)), inverse(quarter)) ==
            ((1,0),(1,1)), 'even and odd loop composition')
    matrix = [[int(x) for x in row] for row in lower]
    require(mul(matrix, matrix) == ((1,0),(2,1)), 'unreduced square')
    return dict(lower=matrix, paths=paths, odd_triangle=geo.QUARTER,
                scope='Common-frame closed transports. Reduce the final integral matrix only.')


def quaternion_loops(frame, loops, matrices):
    """CXXVII. Gaussian coordinates are integer pairs, with unit denominators."""
    def mul(a, b):
        x, y = a
        u, v = b
        return (x*u-y*v, x*v+y*u)

    def sub(a, b):
        return (a[0]-b[0], a[1]-b[1])

    def det(a, b):
        return sub(mul(a[0], b[1]), mul(a[1], b[0]))

    def div(a, b):
        x, y = b
        require(x*x+y*y == 1, 'nonunit path bracket')
        return mul(a, (x,-y))

    def step(p, shared, q, v):
        # The shared-vector rule in geometry_join.transport over Z[i].
        x = div(det(v, shared), det(q, shared))
        y = div(det(v, p), det(p, shared))
        return tuple(sub(mul(x, a), mul(y, b)) for a,b in zip(q, shared))

    a,b,c = [tuple((x,0) for x in frame[label]) for label in 'ABC']
    d = ((1,-1),(1,0))
    path = (a,b,c,d,a,b)
    def square(v):
        for p, shared, q in zip(path, path[1:], path[2:]):
            v = step(p, shared, q, v)
        return v
    require(square(a) == ((0,1),(0,0)) and square(b) == ((0,0),(0,-1)), 'D(i) square')

    # In each sector use the basis e, J e, D(i) e, J D(i) e. Build its
    # signed images from the same annulus generators as the native orbit.
    images = []
    for root in (0,2):
        e = spin.basis(root)
        v = spin.apply(matrices['V'], e)
        images.extend([e, spin.apply(matrices['G'], e), v, spin.apply(matrices['G'], v)])
    def arrow(vector):
        require(sum(abs(i) for i in vector) == 1, 'signed basis')
        return sum((i+1)*x for i,x in enumerate(vector))
    basis = tuple(arrow(e) for e in images)
    require(set(map(abs, basis)) == set(range(1,9)), 'intertwiner')
    def realify(v):
        return (v[0][0],v[1][0],v[0][1],v[1][1])
    for j in spin.ARROWS:
        x,y,u,v = spin.basis(j)[4*(j//4):4*(j//4)+4]
        turn = loops['odd_triangle']
        first = geo.act(turn,(x,y)) + geo.act(turn,(u,v))
        second = realify(square(((x,u),(y,v))))
        for name, block in [('G',first),('V',second)]:
            lifted = (0,)*4 + block if j >= 4 else block + (0,)*4
            require(spin.apply(basis, lifted) == spin.apply(matrices[name],images[j]),
                    'loop intertwiner ' + name)
        require(spin.sector(matrices['C'],images[j]) == j//4, 'independent nappe')
        require(spin.apply(matrices['W'],images[j]) == images[j^4], 'exchange')
    return dict(signed_basis=basis, fourth_port=d, square_columns=[square(a),square(b)],
                scope='D(i) uses a Gaussian port. C and W require an independent second copy.')


def sector_rank(quaternion):
    """S1 and CXXX in the real coordinates of the signed intertwiner."""
    from fractions import Fraction as Q
    basis = tuple(quaternion['signed_basis'])
    # e and Je are the two real unit columns in each complex sector.
    # Their sum on opposite sides represents sqrt(2) times a Bell ket.
    first, second = spin.basis(0), spin.basis(5)
    state = spin.apply(basis, spin.combine(first, second))
    m, _ = spin.annulus()
    plus = spin.apply(basis, first)
    minus = spin.apply(basis, second)
    require(spin.sector(m['C'], plus) == 0 and spin.sector(m['C'], minus) == 1,
            'Bell state sector assignment')
    require(minus == spin.apply(m['W'], spin.apply(m['G'], plus)), 'Bell state phase')
    restored = spin.apply(spin.inverse(basis), state)
    # Each row is a nappe sector. These coefficients are real, so no
    # imaginary entries survive in the represented reduced density.
    require(not any(restored[i] for i in (2,3,6,7)), 'complex purification convention')
    rows = (restored[:2], restored[4:6])
    twice_reduced = geo.matrix_product(tuple(zip(*rows)), rows)
    require(twice_reduced == geo.IDENTITY, 'hidden sector partial trace')
    # A uniform visible-sector target of dimension 2^n is worst case.
    # One rank below the cap must miss more than epsilon mass.
    tests = []
    tensor = ((1,),)
    for n in range(1, 9):
        tensor = tuple(tuple(a*b for a in row for b in single)
                       for row in tensor for single in rows)
        if n not in (1,2,4,8):
            continue
        size = 2**n
        # The partial trace is the Gram of the amplitude columns. Use
        # sparse integer products to retain the normalization exactly.
        gram = {}
        for row in tensor:
            occupied = [(i,x) for i,x in enumerate(row) if x]
            for (i,x),(j,y) in product(occupied, repeat=2):
                gram[i,j] = gram.get((i,j),0) + x*y
        require(gram == {(i,i):1 for i in range(size)}, 'tensor purification')
        for eps in (Q(0),Q(1,10),Q(1,2)):
            r = next(j for j in range(1,size+1) if Q(size-j,size) <= eps)
            require(Q(size-r+1,size) > eps, 'visible sector lower bound')
            tests.append(dict(uses=n, error=str(eps), hidden_rank=1, visible_rank=r))
    return dict(unnormalized_bell=state, twice_reduced=twice_reduced, uniform_targets=tests,
                scope='Supplied conditional expectations. Simulation input rank differs from capacity.')


def nappe_turns():
    probes = [action[4] for action in spin.native_actions()]
    flips = {}
    for actor in range(1, 256):
        shifts = {tuple(spin.polar(reader, actor * spin.polar(actor, p))
                        for reader in (1, 3, 143, 128)) for p in probes}
        if all(shift[3] for shift in shifts):
            require(len(shifts) == 1, 'nonuniform flip')
            flips[str(actor)] = list(shifts.pop())
    require(flips == {'64': [0,0,0,1], '84': [0,0,1,1]}, 'center collision')
    return flips


def spectral_records(rows):
    """Add a specified spectral reading to the native case table (CXXI)."""
    # A uniform superposition on orthogonal case vectors, projectors grouped
    # by the specified record. Signed expectations are normalized by 32.
    def number(bits):
        return sum(bit << j for j, bit in enumerate(bits))

    def resolve(labels, rank):
        size = 1 << rank
        counts = [labels.count(j) for j in range(size)]
        require(sum(counts) == len(rows) == 32, 'spectral labels')
        signs = [sum((-1)**((a & j).bit_count()) for j in labels) for a in range(size)]
        losses = [1024 - s*s for s in signs]
        mass = sum(w*w for w in counts)
        require(sum(losses) == size*(1024 - mass), 'mean signed defect')
        return dict(weights_over_32=counts, signs_over_32=signs,
                    mean_defect_over_1024=1024-mass)

    def partition(field):
        return [r[field] for r in rows]

    chars = [number(r['characters']) for r in rows]
    prepared = [c + 16*r['preparation'] for c, r in zip(chars, rows, strict=True)]
    full = resolve(prepared, 5)
    bare = resolve(chars, 4)
    pairs = resolve(partition('profile'), 2)
    # Three classes have no full binary character chart. Compute pinching
    # loss directly on the three spectral blocks, without inventing a fourth.
    classes = [partition('quotient').count(i) for i in range(3)]
    require(full['weights_over_32'] == [1]*32 and bare['weights_over_32'] == [2]*16,
            'uniform signed records')
    require(pairs['weights_over_32'] == [18,6,6,2] and classes == [24,6,2], 'coarsening')
    return dict(prepared=full, characters=bare, pairs=pairs, quotient_weights_over_32=classes,
                quotient_loss_over_1024=1024-sum(c*c for c in classes),
                scope='Assume coherent uniform cases. The chosen generator resolves exactly the named blocks.')


def observation_laws(rows, guard):
    """CXXXI–III on the same 32 preparations, with distinct added laws."""
    from collections import Counter

    # CXXXII. Failures of the pair tests activate the top and bottom.
    ideals, sizes, grades = {}, Counter(), Counter()
    fixed, redraw = Counter(), Counter()
    for r in rows:
        h, k = divmod(r['profile'], 2)
        ideal = (1 - (h & k), 1 - h)
        require(ideals.setdefault(ideal, r['quotient']) == r['quotient'], 'ideal class')
        sizes[ideal] += 1
        grades[r['grade']] += 1
        fixed[r['next_grade']] += 1
    require(len(set(ideals.values())) == 3 and sizes == {(1,1):24, (1,0):6, (0,0):2},
            'failure law')
    # CXXXIII. Use native p0 and p1 comparison columns. The sum actor
    # has the XOR comparison by bilinearity on this four-grade plane.
    def step(actor, target):
        hit = ((actor & 1) & guard['hit'][target]) ^ ((actor >> 1) & guard['paid'][target])
        return target ^ (actor if hit else 0)

    require(all(step(1,r['grade']) == r['next_grade'] for r in rows), 'fixed actor')
    for a, x in product(grades, repeat=2):
        redraw[step(a,x)] += grades[a] * grades[x]
    def counts(table):
        return [table[x] for x in range(4)]
    require(counts(grades) == [18,6,2,6] and counts(fixed) == [18,6,6,2]
            and counts(redraw) == [576,168,112,168], 'redraw weights')
    # CXXXI. Four noisy public characters and one unreported input bit.
    # Store integer amplitudes with one common denominator 25 sqrt(2).
    labels = [sum(b << j for j,b in enumerate(r['characters'])) + 16*r['preparation']
              for r in rows]
    require(sorted(labels) == list(CASES), 'flag coordinates')
    def sign(a,x):
        return (-1)**((a & x).bit_count() % 2)

    columns = {}
    for x in labels:
        amplitudes = [1 << (4 - ((x ^ g) & 15).bit_count()) for g in CASES]
        columns[x] = [sign(g,x)*amplitudes[g] for g in CASES]
        for g in range(16):
            weight = columns[x][g]**2 + columns[x][g+16]**2
            require(weight == 2*4**(4 - ((x ^ g) & 15).bit_count()), 'report calibration')
    for x,y in product(labels, repeat=2):
        products = [a*b for a,b in zip(columns[x], columns[y], strict=True)]
        require(sum(products) == 1250 * (x == y), 'flag completeness')
        shift = x ^ y
        score = sum(sign(g,shift)*v for g,v in enumerate(products))
        d = (shift & 15).bit_count()
        require(score == sum(map(abs,products)) == 2*4**d*5**(4-d), 'flag affinity')
        if shift == 16:
            # With the private bit erased, each report cancels separately.
            require(all(products[g]+products[g+16] == 0 for g in range(16)), 'forgotten flag')
    return dict(ideal_counts={str(a)+str(b):sizes[a,b] for a,b in sorted(sizes)},
                initial_over_32=counts(grades), fixed_over_32=counts(fixed),
                redraw_over_1024=counts(redraw), public_reports=16, private_symbols=2,
                checked_column_pairs=len(columns)**2, hidden_shift_score=[1,0],
                scope='Uniform cases. Redraw and calibrated measurement are separate supplied experiments.')


def compute(records):
    execution = execution_join.run(records)
    geometry = geo.run(records)
    annulus = spin.run(records)
    loops = closed_turn(geometry['frame'])
    loops['quaternion'] = quaternion_loops(geometry['frame'], loops, spin.annulus()[0])
    loops['sector_rank'] = sector_rank(loops['quaternion'])
    controls = spin.negative_controls(records)
    source, result, flips = compile_program(execution['embedding'])
    v = result['values']
    rows, mapping = verify(records, v, execution, geometry, annulus, loops)
    rejected = []
    for name in ('cg','restored','response','prep','sector','decoded','machine'):
        altered = deepcopy(v)
        if name == 'machine':
            altered[name]['transitions'][0] = [0,1,2]
        else:
            altered[name][0] ^= 1
        try:
            verify(records, altered, execution, geometry, annulus, loops)
        except ValueError as exc:
            rejected.append([name, str(exc)])
        else:
            raise ValueError('accepted damaged ' + name)
    try:
        verify(records, v, execution, geometry, annulus, {'lower': [[1,1],[0,1]]})
    except ValueError as exc:
        require(str(exc) == 'composition: closed loop to receiver', 'unexpected loop rejection')
        rejected.append(['transposed shear', str(exc)])
    else:
        raise ValueError('accepted wrong loop orientation')
    receipt = dict(schema=1, laws=observation_laws(rows, records['guarded.obl']['values']),
                   loops=loops, nappe_shifts=nappe_turns(), spectral=spectral_records(rows), execution=execution, geometry=geometry, annulus=annulus,
                   cases=rows, quotient_map=mapping, compiler=result['values']['machine'],
                   judgments=result['judgments'], reversals=flips, corruptions=rejected,
                   annulus_controls=controls, native_program_sha256=hashlib.sha256(source.encode()).hexdigest(),
                   interpreter='Fundamental Rust with stand-in Space and receipt',
                   scope='Host case lift. The return is supplied and driven by a test bit. No physical source is inferred.')
    return source, receipt


def run(records, output=None):
    source, receipt = compute(records)
    rows, flips = receipt['cases'], receipt['reversals']
    saved = replay.BASE / 'composition'
    require((saved/'composition.obl').read_text() == source, 'generated source drift')
    expected = json.loads((saved/'receipt.json').read_text())
    require(json.loads(json.dumps(receipt, allow_nan=False)) == expected, 'receipt drift')
    if output:
        output.mkdir(parents=True, exist_ok=False)
        (output/'composition.obl').write_text(source)
        (output/'receipt.json').write_text(json.dumps(receipt, indent=2, ensure_ascii=False, allow_nan=False)+'\n')
    print('PASS composition across', len(rows), 'cases,', sum(r['wrote'] for r in rows), 'guarded writes,',
          sum(r['reads'] for r in rows), 'receiver reads and', flips, 'rejected reversals')
    return receipt
