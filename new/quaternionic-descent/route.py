"""Ten-wire bracket experiment. Emit OpenQASM 2 and check it in exact arithmetic."""
import argparse
from fractions import Fraction
from pathlib import Path
from random import Random, SystemRandom
import re
from bank import actors, here
from bracket import B10, q10, trial
from calibration import X, Z, J, theta

assert __debug__
SLOTS = ('ideal', 'wrong', 'omit', 'dephase', 'early', 'feedback')
FIXTURES = here / 'route-fixtures'
HEADER = ['OPENQASM 2.0;', 'include "qelib1.inc";', 'qreg q[10];', 'creg result[10];']
TAG = 'measure q[4] -> record[0];'
RESULT = 'measure q -> result;'


def masks(g):
    assert 0 <= g < 1024
    return X[g & 255] | (g >> 8 & 1) << 4, Z[g & 255] | (g >> 9) << 4


def grade(g):
    # The overall scalar of a stand-alone mask is unobserved.
    x, z = masks(g)
    return [(name, j) for name, bits in [('z', z), ('x', x)]
            for j in range(5) if bits >> j & 1]


def pulse(g, controlled=False):
    assert q10(g) and (not controlled or g in actors)
    x, z = masks(g)
    j = next(i for i in range(5) if (x & z) >> i & 1)
    L = [(name, j, i) for name, bits in [('cx', x), ('cz', z)]
         for i in range(5) if i != j and bits >> i & 1]
    p, m = ('-', '') if theta(g & 255) else ('', '-')
    if controlled:
        core = [(f'ry({p}pi/4)', j), ('cx', 4, j), (f'ry({m}pi/4)', j), ('cx', 4, j)]
    else:
        core = [(f'ry({p}pi/2)', j)]
    return L[::-1] + core + L


def target(a, s):
    assert s in (0, 1)
    if a is None:
        assert s == 1
        return grade(512)
    return pulse(a, True) + (grade(512) if s else [])


def update(x, word):
    for a in word:
        if B10(a, x):
            x ^= a
    return x


def program(a, s, gaps, mode='ideal'):
    """The first register has three replaceable sites. The second is trusted."""
    assert mode in SLOTS and len(gaps) == 2
    lines = HEADER.copy()
    if mode == 'dephase':
        lines += ['creg record[1];']
    lines.append(f'// actor={a if a is not None else "central"} sign={s} model={mode}')

    def gates(seq, offset=0):
        for name, *ids in seq:
            if name == 'record':
                lines.append(TAG)
            else:
                lines.append(name + ' ' + ','.join(f'q[{i+offset}]' for i in ids) + ';')

    def block(label, seq, offset=0):
        lines.append('barrier q; // BEGIN ' + label)
        gates(seq, offset)
        lines.append('barrier q; // END ' + label)

    bell = [('h', i) for i in range(5)] + [('cx', i, i+5) for i in range(5)]
    block('trusted Bell preparation', bell)
    G = target(a, s)
    sites = [[], G.copy(), []]
    if mode == 'wrong':
        sites[1] += grade(512)
    elif mode == 'omit':
        sites[1] = []
    elif mode == 'dephase':
        sites[1] += [('record',)]
    elif mode in ('early', 'feedback'):
        sites[0] = grade(512)
        g = 512 if mode == 'early' else update(512, gaps[0][1])
        sites[1] = grade(g) + G

    for i, seq in enumerate(sites):
        block('SITE ' + str(i+1), seq)
        if i < 2:
            c, w = gaps[i]
            assert len(w) in (8, 9)
            lines.append(f'// c={c} word=' + ' '.join(map(str, w)))
            block(f'trusted gap {i+1}', grade(c) + sum(map(pulse, w), []))
    ref = []
    for i, (c, w) in enumerate(gaps):
        if i:
            ref += G
        ref += grade(c) + sum(map(pulse, w), [])
    block('trusted reference', ref, 5)
    block('trusted Bell analysis', bell[::-1])
    lines.append(RESULT)
    return '\n'.join(lines) + '\n'


def parse(code):
    """Read the emitted subset. Validate boundaries independently of the simulator."""
    lines = code.splitlines()
    assert lines[:4] == HEADER and lines[-1] == RESULT
    assert lines.count('creg record[1];') == lines.count(TAG) <= 1
    labels = ['trusted Bell preparation', 'SITE 1', 'trusted gap 1', 'SITE 2',
              'trusted gap 2', 'SITE 3', 'trusted reference', 'trusted Bell analysis']
    active = None
    for line in lines[4:-1]:
        if line.startswith('//') or line == 'creg record[1];':
            continue
        if line.startswith('barrier q; // '):
            if active is None:
                active = labels.pop(0)
                assert line == 'barrier q; // BEGIN ' + active
            else:
                assert line == 'barrier q; // END ' + active
                active = None
            yield ('barrier', active)
            continue
        assert active
        if line == TAG:
            assert active == 'SITE 2'
            yield ('record',)
            continue
        m = re.fullmatch(r'(x|z|h|ry\(-?pi/[24]\)|cx|cz) q\[([0-9])\](?:,q\[([0-9])\])?;', line)
        assert m, line
        op = m[1]
        ids = [int(i) for i in m.groups()[1:] if i]
        assert len(ids) == len(set(ids)) == 1 + op.startswith('c')
        if active == 'trusted reference':
            assert min(ids) >= 5
        elif 'Bell' not in active:
            assert max(ids) < 5
        yield (op, *ids)
    assert not labels and active is None


def fuse(seq):
    # Exact symbolic identity X Ry(-t) X Ry(t) = Ry(2t).
    it = iter(seq)
    for gate in it:
        name, *ids = gate
        if name in ('ry(pi/4)', 'ry(-pi/4)'):
            j, = ids
            c = 4 if j < 5 else 9
            assert c != j
            cx = ('cx', c, j)
            other = 'ry(pi/4)' if '-' in name else 'ry(-pi/4)'
            assert (next(it), next(it), next(it)) == (cx, (other, j), cx)
            yield ('cry', c, j, -1 if '-' in name else 1)
        elif name != 'barrier':
            yield gate


def step(state, gate):
    # Numerators a+b√2. Every real mixing layer adds one √2 to the denominator.
    name = gate[0]
    out = {}
    for k, (a, b) in state.items():
        if name in ('cx', 'cz') and not k >> gate[1] & 1:
            out[k] = a, b
            continue
        if name == 'cry' and not k >> gate[1] & 1:
            out[k] = 2*b, a
            continue
        bit = 1 << (gate[2] if name == 'cry' else gate[-1])
        if name in ('x', 'cx'):
            out[k ^ bit] = a, b
        elif name in ('z', 'cz'):
            out[k] = (-a, -b) if k & bit else (a, b)
        else:
            assert name in ('h', 'ry(pi/2)', 'ry(-pi/2)', 'cry')
            t = gate[-1] if name == 'cry' else (-1 if '-' in name else 1)
            p = -1 if name == 'h' and k & bit else 1
            r = 1 if name == 'h' else -t if k & bit else t
            for i, s in ((k, p), (k ^ bit, r)):
                u, v = out.get(i, (0, 0))
                out[i] = u + s*a, v + s*b
    return {k: v for k, v in out.items() if v != (0, 0)}


def simulate(code, hidden=None):
    # Optional dilation in simulation only. Bit 10 controls the last site's
    # sign, bit 11 escapes immediately. Both private qubits are traced out.
    seed = hidden or (1,)
    branches = [{i << 10: (v, 0) for i, v in enumerate(seed) if v}]
    n = 0

    def sequence():
        for g in parse(code):
            yield g
            if hidden and g in [('barrier', 'SITE 2'), ('barrier', 'SITE 3')]:
                yield ('cz', 10, 4)
                if g[1] == 'SITE 2':
                    yield ('cz', 11, 4)

    for g in fuse(sequence()):
        if g[0] == 'record':
            branches = [{i: v for i, v in st.items() if i >> 4 & 1 == outcome}
                        for st in branches for outcome in (0, 1)]
        else:
            n += g[0] in ('h', 'cry', 'ry(pi/2)', 'ry(-pi/2)')
            branches = [step(st, g) for st in branches]

    def weight(items):
        u = v = 0
        for a, b in items:
            u += a*a + 2*b*b
            v += 2*a*b
        return Fraction(u, denom), Fraction(v, denom)

    denom = sum(i*i for i in seed) << n
    assert weight(x for st in branches for x in st.values()) == (1, 0)
    return weight(x for st in branches for k, x in st.items() if k & 1023 == 0)


def check_bank():
    # Independent column oracle from the calibrated signed bank.
    tot = 0
    for g in range(1024):
        ops = [(grade(g), 'mask')]
        if q10(g):
            ops.append((pulse(g), 'pulse'))
        if g in actors:
            ops += [(target(g, s), s) for s in (0, 1)]
        for seq, kind in ops:
            for k in range(32):
                col = {k: (1, 0)}
                for gate in fuse(seq):
                    col = step(col, gate)
                row, value = J[g & 255][k & 15]
                row |= (k & 16) ^ ((g >> 8 & 1) << 4)
                if (g >> 9) & (k >> 4):
                    value *= -1
                if kind == 'mask':
                    assert col == {row: (value * (-1)**theta(g & 255), 0)}
                elif kind != 'pulse' and k < 16:
                    assert col == {k: (0, 1)}
                else:
                    s = -1 if kind == 1 else 1
                    assert row != k and col == {k: (s, 0), row: (s*value, 0)}
                tot += 1
    assert tot == (1024 + 496 + 240) * 32
    print('checked all 1024 masks, 496 pulses and 240 controlled signed pulses,', tot, 'columns')


def replay(write):
    check_bank()
    rng = Random(107)
    gaps = [trial(rng), trial(rng)]
    assert update(512, gaps[0][1]) != 512
    print('fixed intervention lengths', [len(w) for c, w in gaps],
          'transformed early sign', update(512, gaps[0][1]))
    cases = [('positive', 1, 0, 'ideal', (1, 0)), ('central', None, 1, 'ideal', (1, 0)),
             ('negative', 1, 1, 'ideal', (1, 0)), ('wrong', 1, 0, 'wrong', (0, 0)),
             ('omit', 1, 0, 'omit', (Fraction(3, 8), Fraction(1, 4))),
             ('dephase', 1, 0, 'dephase', (Fraction(1, 2), 0)),
             ('early', 1, 0, 'early', (0, 0)), ('feedback', 1, 0, 'feedback', (1, 0))]
    if write:
        FIXTURES.mkdir(exist_ok=True)
    for name, a, s, mode, expected in cases:
        file = FIXTURES / (name + '.qasm')
        src = program(a, s, gaps, mode)
        if write:
            file.write_text(src)
        assert file.read_text() == src
        value = simulate(file.read_text())
        assert value == expected, (name, value)
        print(f'{name:9} p = {value[0]} + ({value[1]}) sqrt(2)')
    assert {f.stem for f in FIXTURES.glob('*.qasm')} == {c[0] for c in cases}
    # Independent lucky and ordinary gaps exercise both branches of saturation.
    lucky = trial(Random(543))
    assert update(512, lucky[1]) == 512 and update(512, gaps[1][1]) != 512
    k = Fraction(1, 527)
    for seed in [(1, 1, 0, 0), (4, 3, 0, 0), (1, 0, 1, 0), (2108, 1054, 1054, 1)]:
        h, j, m, n = seed
        N = sum(v*v for v in seed)
        a = Fraction(h*h + n*n, N)
        b = 1 - a
        D2 = 4*a*b
        d = Fraction(2*(h*m + n*j), N)
        assert d*d <= D2 and a >= b and (a-b)**2 == 1-D2
        normal = simulate(program(1, 0, gaps), seed)
        fixed = simulate(program(1, 0, [gaps[0], lucky]), seed)
        assert normal == (Fraction(h*h, N), 0) and fixed == (Fraction(h*h+j*j, N), 0)
        p = (526*normal[0] + fixed[0]) / 527
        C = a + k*b
        assert 2*p >= C and (2*p-C)**2 == C*C - k*d*d
        print('tag', seed, 'D²', D2, 'escaped d', d, 'saturates p', p)
    # A classical m-outcome encoder and decoder recover m designated residuals.
    for charged in (0, 1):
        orbit = [x for x in range(1, 1024) if q10(x) == charged]
        assert len(orbit) == (496 if charged else 527)
        for m in [1, 2, 16, 256, 512, 527]:
            hits = sum(x == orbit[i % m] for i, x in enumerate(orbit))
            assert hits == min(m, len(orbit))
        print('classical leakage saturation m=1,2,16,256,512,527 for orbit', len(orbit))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--write-fixtures', action='store_true')
    parser.add_argument('--draw', type=int)
    parser.add_argument('--out', type=Path)
    parser.add_argument('--actor', type=int, choices=actors)
    parser.add_argument('--sign', type=int, choices=(0, 1))
    parser.add_argument('--central', action='store_true')
    parser.add_argument('--model', choices=SLOTS, default='ideal')
    arg = parser.parse_args()
    if arg.draw is None:
        if arg.out or arg.actor or arg.sign is not None or arg.central or arg.model != 'ideal':
            parser.error('supply --draw N --out NEW_DIRECTORY for fresh circuits')
        replay(arg.write_fixtures)
        return
    if arg.draw < 1 or arg.out is None or arg.write_fixtures:
        parser.error('supply positive --draw and --out, without --write-fixtures')
    if arg.central and (arg.actor or arg.sign is not None):
        parser.error('--central has fixed sign and no actor')
    a, s = (None, 1) if arg.central else (arg.actor or 1, arg.sign or 0)
    arg.out.mkdir(mode=0o700)
    rng = SystemRandom()
    for i in range(arg.draw):
        gaps = [trial(rng), trial(rng)]
        code = program(a, s, gaps, arg.model)
        list(fuse(parse(code)))
        (arg.out / f'{i:06}.qasm').write_text(code)
    print('wrote', arg.draw, 'complete trusted plans to', arg.out, 'for offline use only')


if __name__ == '__main__':
    main()
