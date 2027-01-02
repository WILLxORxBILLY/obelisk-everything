"""Generate native turn-only schedules and check their signed and amplitude lifts."""
from collections import Counter
from hashlib import sha256
from itertools import product
import json
import re
import subprocess
import sys

from bank import B, V, actors, axes, eta, here, q, settings, span
from native import lst


def file(exe, name):
    path = here / name
    blob = json.loads(subprocess.check_output([exe, 'run', path]))
    payload = blob['payload']
    packed = json.dumps(payload, sort_keys=True, separators=(',', ':'), ensure_ascii=False)
    assert blob['sha256'] == sha256(packed.encode()).hexdigest()
    assert payload['input']['source_sha256'] == sha256(path.read_bytes()).hexdigest()
    result = payload['result']
    assert result['all_satisfied'] and all(j['satisfied'] for j in result['judgments'])
    print(name, len(result['judgments']), 'native judgments', payload['input']['source_sha256'])
    return result['values']


# Controls are x,y. z is the third role. Integers designate positive stock.
KITS = {
    'neg': [('z', 4), ('z', 2)],
    'cx': [('z', 3), ('z', 'x'), ('z', 2)],
    'pair': [('x', 2), ('x', 'y'), ('y', 'x'), ('x', 'y'), ('y', 4)],
    'route': [('y', c) for c in (32, 35, 63)]
             + [('z', c) for c in (2, 'y', 1, 'x', 'y', 'x', 3)]
             + [('y', c) for c in (63, 35, 32)],
    'phase': [('z', c) for c in ('x', 'x', 39, 39, 'x', 'x', 39, 39)]
}


def emit():
    src = (here/'native-bank.obl').read_text().split('case bank =')[0].splitlines()
    endings = {name: [] for name in KITS}
    for row, bits in enumerate(product(range(2), repeat=3)):
        for name, instructions in KITS.items():
            roles = {r: f'g{1 ^ (6*b)}' for r, b in zip('xyz', bits)}
            if name == 'phase':
                roles['z'] = 'g4'
            for k, (dst, source) in enumerate(instructions):
                label = f'{name}r{row}p{k}'
                a = roles[source] if isinstance(source, str) else f'g{source}'
                args = f'({a}, {roles[dst]})'
                src += [f'h{label} = compare{args}', f'v{label} = turn{args}']
                roles[dst] = 'v'+label
            endings[name].append(roles)
    for column, r in enumerate('xyz'):
        masks = [1 ^ (6*b[column]) for b in product(range(2), repeat=3)]
        src += [f'case init{r} = ' + lst(f'g{v}' for v in masks),
                f'read in{r} = compare(g39, init{r})']
    for name, r in (('neg','z'),('cx','z'),('pair','x'),('pair','y'),
                    ('route','x'),('route','y'),('route','z')):
        src += [f'case c{name}{r} = ' + lst(item[r] for item in endings[name]),
                f'read {name}{r} = compare(g39, c{name}{r})']
    for k in range(len(KITS['route'])):
        src += [f'read hit{k} = '+lst(f'hrouter{i}p{k}' for i in range(8))]
    src += ['read trace = '+lst(f'hit{k}' for k in range(len(KITS['route']))),
            'read delta = other(routez, inz)',
            'read actual = [routex, routey, routez]',
            'prove covers(trace, iny)', 'prove covers(iny, trace)',
            'refute covers(trace, inx)', 'refute covers(trace, inz)',
            'refute covers([inx, inz], routez)', 'refute covers([iny, inz], routez)',
            'prove covers(actual, [inx, iny, inz])', 'prove perp([routex, routey, routez])',
            'prove force(iny, 0, delta, 0)', 'refute force(iny, 1, delta)',
            'prove derive([inx, iny], delta)', 'refute derive([inx], delta)',
            'refute build([inx, iny, inz], [delta], 0)',
            'prove build([inx, iny, inz], [delta], 1)']
    return '\n'.join(src)+'\n'


def gates(vals):
    traces = {k: set() for k in KITS}
    for row, bits in enumerate(product(range(2), repeat=3)):
        x, y, z = bits
        goals = {'neg': (x,y,z^1), 'cx': (x,y,z^x), 'route': (x,y,z^(x & y)),
                 'pair': (y,x^1,z), 'phase': (x,y,z)}
        for name, instructions in KITS.items():
            roles = dict(zip('xyz', (1^6*b for b in bits)))
            if name == 'phase':
                roles['z'] = 4
            hits = ''
            for k, (dst, source) in enumerate(instructions):
                key = f'{name}r{row}p{k}'
                v = roles[source] if isinstance(source, str) else source
                t = roles[dst]
                h = vals['h'+key]
                assert h == B(v & 255, t & 255)
                if h:
                    t ^= v ^ (eta(v & 255, t & 255) << 8)
                g = vals['v'+key]['coord']
                assert g == t & 255 and g in actors
                roles[dst] = g | (t & 256)
                hits += str(h)
            expected = dict(zip('xyz', (1 ^ 6*b for b in goals[name])))
            if name == 'phase':
                expected['z'] = 4
            assert roles == expected
            traces[name].add(hits)
    for name, logs in traces.items():
        assert len(logs) == (2 if name == 'route' else 1)
        assert all(s.count('1') == (9 if name == 'route' else len(s)) for s in logs)
        print(name, 'turns', len(KITS[name]), 'hit traces', sorted(logs))


def amplitude(seq):
    # Sparse real numerator, common denominator sqrt(2)^length.
    v = {0: 1}
    for a in seq:
        out = Counter(v)
        for g, coefficient in v.items():
            out[g ^ a] += (-1 if eta(a, g) else 1)*coefficient
        v = {g: n for g, n in out.items() if n}
    return v


def pulses(banks):
    for x, p in product(actors, repeat=2):
        h = banks[f'b{p}'][x]
        assert amplitude([x,x,p,p,x,x,p,p]) == {0: 16*(-1)**h}
        assert amplitude([x,x,p,p,p,x,x,p]) == {p if h else 0: 16}
    print('exact scalar and grade-unit responses', len(actors)**2, 'pairs each')


SING = [x for x in V if x and not q(x)]
LOCAL = [6,33,36,37,9,18,115,143]


def frame_controller(banks):
    rows = banks['whole']['transitions']
    actions = dict(zip(actors, rows, strict=True))
    schedules = {}
    for a in actors:
        # Direct each transposition from the coordinate whose sign changes.
        pairs = [(v, actions[a][v]) for v in SING if banks[f'd{a}'][v]]
        assert len(pairs) == 36
        sched = []
        cols = {v: 1 << v for v in SING}  # bit zero is a constant
        for v,w in pairs:
            for dst, src in KITS['pair']:
                sched.append([v if dst=='x' else w,
                              v if src=='x' else w if src=='y' else -src])
            cols[v], cols[w] = cols[w], cols[v] ^ 1
        for v in SING:
            assert cols[actions[a][v]] == (1 << v) ^ (B(a,v)*eta(a,v))
        schedules[a] = sched
    print('all 120 frame schedules on 135 independent bits',
          sha256(json.dumps(schedules, sort_keys=True).encode()).hexdigest())

    def act(a, f):
        return sum((((f >> v) & 1) ^ banks[f'd{a}'][v]) << actions[a][v] for v in SING)

    chars = [sum(B(d,x) << x for x in SING) for d in V]
    local_mask = sum(1 << x for x in LOCAL)
    inv = {c & local_mask: d for d,c in enumerate(chars)}
    assert len(inv)==256

    def coordinate(f):
        return inv[f & local_mask]

    def split(f):
        r = coordinate(f)
        return f ^ chars[r], r

    seed = int(re.search(r'(?m)^    ([a-f0-9]{64})$', (here/'COMMON.md').read_text())[1],16)
    reps = [split(seed)[0]]
    visited = set(reps)
    for f in reps:
        for a in settings:
            g = split(act(a,f))[0]
            if g not in visited:
                visited.add(g)
                reps.append(g)
    assert len(reps)==240
    assert len({f^c for f in reps for c in chars})==61440

    # For fixed inputs, compile the mixed phase into selected affine
    # coordinates. Rightward translation chi_g acts by XOR of chars[g].
    def selector(b,c):
        # F(r,b,c) = eta(c,r AND b) with linear r=coordinate(f).
        return sum(eta(c,coordinate(1<<v) & b) << v for v in LOCAL)

    def parity(v):
        return v.bit_count() & 1

    def evaluate(e,g,b,c):
        # One exchanging letter e. Lambda_e(chi_g x; b,c).
        left = selector(b,c)
        right = selector(actions[e][b], actions[e][c])
        key = right ^ sum(1 << actions[e][v] for v in LOCAL if left >> v & 1)
        const = parity(key & chars[g])
        const ^= sum(banks[f'd{e}'][v] for v in LOCAL if left >> v & 1) & 1
        return key, const

    for e in actors:
        for f in reps:
            assert split(act(e,f))[0] in visited
        # Inverse sign at v uses the forward increment at v.
        for b,c in product(axes, repeat=2):
            g = b ^ c
            key,const = evaluate(e,g,b,c)
            assert key.bit_count() <= 16
            for x in (0, *(1 << v for v in SING)):
                f = x ^ chars[g]
                back = sum((((f >> actions[e][v]) & 1) ^ banks[f'd{e}'][v]) << v
                           for v in LOCAL)
                expect = eta(c, coordinate(back) & b)
                expect ^= eta(actions[e][c],coordinate(f) & actions[e][b])
                assert parity(x & key) ^ const == expect
    print('K-orbits', len(reps), 'all mixed selector affine tests',
          len(actors)*64*(len(SING)+1))
    return schedules


def pairs():
    # Ordered pairs under the actual stock action. No simple-group oracle.
    for hot in (0,1):
        allpairs = {(a,b) for a in actors for b in actors if a!=b and B(a,b)==hot}
        todo = [min(allpairs)]
        seen = set(todo)
        for a,b in todo:
            for c in axes:
                p = (a ^ B(c,a)*c, b ^ B(c,b)*c)
                if p not in seen:
                    todo.append(p)
                    seen.add(p)
        assert allpairs == seen
        print('ordered distinct pairs, comparison', hot, 'orbit', len(seen))
        assert all(any(B(a,c)==B(b,c)==1-hot and c!=a and c!=b for c in actors)
                   for a,b in seen)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    exe = sys.argv[1]
    assert (here/'enact.obl').read_text() == emit()
    plane = (here/'native-plane.obl').read_text()
    vocab = {row['token'] for row in json.loads(subprocess.check_output(
        [exe, 'dict']))['payload']['result']['entries']}
    assert len(vocab)==32 and vocab.issubset(re.findall(r'\b[a-z_]+\b', re.sub(r'#.*','',plane)))
    file(exe, 'native-plane.obl')
    banks = file(exe, 'native-bank.obl')
    from enact_search import search
    search(banks, KITS)
    gates(file(exe, 'enact.obl'))
    pairs()
    pulses(banks)
    prog = frame_controller(banks)
    if len(sys.argv) > 2:
        with open(sys.argv[2], 'x') as out:
            json.dump(prog, out, sort_keys=True)
