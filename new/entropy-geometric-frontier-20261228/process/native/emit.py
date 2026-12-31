"""Generate finite .obl controls for the supplied phase walk and the separate census."""
from pathlib import Path
import json
import sys

if not __debug__:
    raise RuntimeError("Use assertions")
HERE = Path(__file__).resolve().parent
STUDY = HERE.parent.parent
B = [36, 20, 11, 4, 2, 1]
D = [32, 16, 8, 52, 10, 9]
TAPS = [0, 4, 2, 8, 6, 10]


def array(xs):
    return '[' + ','.join(map(str, xs)) + ']'


def fold(xs, op='other'):
    if len(xs) == 1:
        return xs[0]
    k = len(xs) // 2
    return f'{op}({fold(xs[:k], op)},{fold(xs[k:], op)})'


def vec(x):
    return fold([f'p{i}' for i in range(x.bit_length()) if x >> i & 1]) if x else 'other(p0,p0)'


def begin(name, form, heading):
    n = len(form)
    return ['# ' + heading, 'model ' + name + ' {',
            ' port ' + array(f'p{i}' for i in range(n)),
            ' compare = ' + array(array(u >> i & 1 for i in range(n)) for u in form), '}']


def colour(labels, bit, prefix):
    # Subset inversion compiles the installed function, independently of its action.
    v = [(c >> bit) & 1 for c in labels]
    for j in range(6):
        for i in range(64):
            if i >> j & 1:
                v[i] ^= v[i ^ (1 << j)]
    assert not v[0]
    return fold([fold([f'{prefix}{j}' for j in range(6) if i >> j & 1], 'change')
                 for i in range(1, 64) if v[i]])


def step():
    trace = list(map(int, (STUDY / 'cycle/winner.txt').read_text().strip()))
    labels = json.loads((STUDY / 'marked/descent.json').read_text())['records'][9]['labels']
    word = json.loads((STUDY / 'marked/data.json').read_text())['word']
    n = len(trace)
    assert n == 512 and len(word) == 13
    form = B + [128, 64, 512, 256]
    out = begin('Step', form, 'F18 calibration, one projected cycle step, and supplied dwell controls.')
    # Each of the 64 possible ingress profiles is calibrated once.
    for actor in sorted(word):
        out.append(f'a{actor} = {vec(actor)}')
    for i in range(64):
        out.append(f'v{i} = {vec(i)}')
        val = f'v{i}'
        for a in word:
            val = f'turn(a{a},{val})'
        out.append(f'w{i} = {val}')
    x = [sum(trace[(i+k) % n] << j for j, k in enumerate(TAPS)) for i in range(n)]
    for prefix, case in [('v', 'ingress'), ('w', 'lifted')]:
        out.append(f'case {case} = ' + array(prefix + str(t) for t in x))

    def read(key, expr):
        out.append(f'read {key} = {expr}')

    goals, tests = [], []

    def equal(a, b):
        tests.append(f'other({a},{b})')

    def verify_batch(key):
        # Read the OR of disagreements. No two failures can cancel.
        err = 'zero'
        for t in tests:
            err = f'branch({t},one,{err})'
        read(key, err)
        tests.clear()
        goals.append(f'prove force(zero,0,{key},0)')

    out.append('# Twelve current differences J. The next ones are computed, never supplied.')
    column = trace
    for j in range(12):
        read(f'j{j}', array(column))
        column = [u ^ v for u, v in zip(column, column[1:] + column[:1])]
    read('zero', 'other(j0,j0)')
    read('one', array([1]*n))
    for i in range(11):
        read(f'k{i}', f'other(j{i},j{i+1})')
    out.append('# Invert the Pascal transform on the two cuts. Test every wired ingress bit.')
    for j, lag in enumerate(TAPS):
        for bank, prefix in [('j', 'x'), ('k', 'next')]:
            read(f'{prefix}{j}', fold([f'{bank}{i}' for i in range(lag+1) if i & lag == i]))
        read(f'wire{j}', f'compare({vec(D[j])},ingress)')
        read(f'd{j}', f'compare({vec(D[j])},lifted)')
        equal(f'x{j}', f'wire{j}')
        # Cross-check the new tap by the original state's translated probe.
        offset = lag + 1
        equal(f'next{j}', fold([f'j{i}' for i in range(offset+1) if i & offset == i]))
    verify_batch('wiringError')
    out.append('# The same two polynomial outputs and the mask 51 parity on all three inputs.')
    for prefix, colour_name, sign_name in [('x', 'c', 'h'), ('next', 'n', 'nh'), ('d', 'r', 'rh')]:
        for j in range(2):
            read(f'{colour_name}{j}', colour(labels, j, prefix))
        read(sign_name, fold([f'{prefix}{j}' for j in (0, 1, 4, 5)]))
    read('baseContact', 'compare(v15,lifted)')
    read('liftContact', 'compare(w63,lifted)')
    read('guard', 'compare(v63,ingress)')
    read('tag', 'compare(p7,lifted)')
    equal('c0', 'r1')
    equal('c1', 'r0')
    equal('h', 'rh')
    verify_batch('calibrationError')
    equal('h', 'other(baseContact,liftContact)')
    equal('guard', 'liftContact')
    equal('tag', 'other(x0,x1)')
    verify_batch('contactError')
    goals += ['refute covers([c0,c1],h)',
              'refute covers([c0,c1],[n0,n1])',
              'refute covers([x0,x1,x2,x3,x4,x5],[n0,n1])',
              'refute covers([x0,x1,x2,x3,x4,x5],nh)',
              'refute covers([c0,c1,n0,n1],h)',
              'refute covers([c0,c1,n0,n1],nh)',
              'refute force(zero,0,other(h,nh),0)']
    out.append('# One tick after entry. The extra tick, when present, ends at the next cut.')
    for mode, wait in [('tagTick', 'tag'), ('signTick', 'h')]:
        for key, q, future in [('0', 'c0', 'n0'), ('1', 'c1', 'n1'), ('h', 'h', 'nh')]:
            read(mode + key, f'branch({wait},{q},{future})')
            read(mode + 'end' + key, f'branch({wait},{future},{mode}{key})')
            equal(mode + 'end' + key, future)
        verify_batch(mode + 'Error')
        goals.append(f'refute covers([c0,c1],[{mode}0,{mode}1])')
    assert not tests
    return out + goals


def census():
    out = begin('Census', B, 'F18 total production on each unordered pair of distinct six-bit types.')
    for i in range(64):
        out.append(f'v{i} = {vec(i)}')
    out.append('# All 63 nonzero types. Guard and sign are different linear probes.')
    out.append('case types = ' + array(f'v{i}' for i in range(1, 64)))
    out += ['read guard = compare(v63,types)', 'read sign = compare(v51,types)']
    out += ['# B(63,D^j X) on the original types, pulled back to current probes.',
            'read g1 = compare(v15,types)', 'read g2 = compare(v12,types)',
            'read g3 = compare(v60,types)', 'read noType = other(sign,sign)',
            'read two = change(guard,g1)', 'read three = change(two,g2)']
    out.append('# Group by nonzero XOR w. Scan x in increasing order with x < x XOR w.')
    out.append('read allRows = ' + array([1]*32))
    out.append('read zero = other(allRows,allRows)')
    errors = ['zero'] * 6
    for w in range(1, 64):
        group = [i for i in range(64) if i < i ^ w]
        assert len(group) == 32
        out.append(f'case left{w} = ' + array(f'v{i}' for i in group))
        out.append(f'case child{w} = ' + array(f'produce(v{i},v{i ^ w})' for i in group))
        # Alternation gives B(x,y) = B(w,x) for w=x XOR y.
        out.append(f'read hit{w} = compare(v{w},left{w})')
        for j in range(6):
            key = f'z{w}b{j}'
            out.append(f'read {key} = compare({vec(D[j])},child{w})')
            residual = f'other({key},hit{w})' if w >> j & 1 else key
            err = f'bad{w}b{j}'
            out.append(f'read {err} = branch({residual},allRows,{errors[j]})')
            errors[j] = err
    for err in errors:
        out.append(f'prove force(allRows,1,{err},0)')
    out += ['refute covers(guard,sign)', 'refute covers(sign,guard)',
            'prove force(noType,0,other(sign,other(guard,g2)),0)',
            'prove force(noType,0,other(sign,other(g1,g3)),0)',
            'refute force(two,1,sign,0)', 'prove force(three,1,sign,0)']
    return out


if __name__ == '__main__':
    for name, builder in [('Step', step), ('Census', census)]:
        data = ('\n'.join(builder()) + '\n').encode()
        path = HERE / (name + '.obl')
        if '--build' in sys.argv:
            path.write_bytes(data)
        assert path.read_bytes() == data
        print(path.name, len(data), 'bytes,', data.count(b'turn('), 'turns,',
              data.count(b'produce('), 'productions,', data.count(b'change('), 'products,',
              data.count(b'branch('), 'branches')
