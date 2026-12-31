"""Replay actual full profiles and check the two finite native tables by direct arithmetic."""
from collections import Counter
from fractions import Fraction as Q
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import csv
import io
import json

if not __debug__:
    raise RuntimeError("Use assertions")
ROOT = Path(__file__).resolve().parents[2]
N = 512
B = [36, 20, 11, 4, 2, 1]
D = [32, 16, 8, 52, 10, 9]


def source(path, digest):
    data = (ROOT / path).read_bytes()
    assert sha256(data).hexdigest() == digest
    return data.decode()


def bit(mask, x):
    return (x & mask).bit_count() % 2


def mat(A, x):
    return sum(bit(row, x) << i for i, row in enumerate(A))


def rotate(a):
    return a[1:] + a[:1]


def replay_carrier():
    # Each preparation persists for an entire lap. Positions are those in Report 23.
    data = json.loads(source('cycle/native/words.json',
                             'd487c75e0bf21b5f06f79de00a30e6721fca28e353a77d16d557e998593ff0d8'))
    packet = list(csv.DictReader(io.StringIO(source('marked/packet.csv',
                      '109816946c239d831c51d0b16342b1e389bd2607bcdd2091d249f1fddd78c034'))))
    assert len(packet) == 4382 and sum(int(row['weight']) for row in packet) == 150528
    assert all((int(row['name']), int(row['weight']), int(row['four_slide']), row['phase']) ==
               (i, 512, 1 if i < 269 else -1, '') for i, row in enumerate(packet[:286]))
    word = data['words'][0]
    d = word['d']
    assert (word['mode'], d, len(word['actors']), len(word['initial'])) == ('alternating', 266, 527, 8)
    leaves = (1 << d) - 1
    s, h, t = [1 << (2*d + i) for i in range(3)]

    def dual(u):
        a = ((u & leaves) << d) ^ ((u >> d) & leaves)
        if u & s:
            a ^= 4095
        if bit(4095, u):
            a ^= s
        if u & h:
            a ^= t
        if u & t:
            a ^= h
        return a

    steps = [(u, dual(u)) for u in map(lambda a: int(a, 16), word['actors'])]
    assert all(not bit(u, v) for u, v in steps)

    def execute(x, action):
        for a, v in action:
            if (v & x).bit_count() & 1:
                x ^= a
        return x

    public = set()
    for address, initial in enumerate(word['initial']):
        y = first = int(initial, 16)
        trace, low = [], []
        for phase in range(N):
            row = packet[286 + N*address + phase]
            x = y & 4095
            public.add(x)
            assert (x ^ (x >> 3) ^ (x >> 6)) & 7 == address
            assert (y & (s | t)) == s | t and not ((y >> d) & leaves)
            q = bit(dual(s), y) + 2*(x & 63) + 128*(x >> 10)
            assert tuple(int(row[k]) for k in ('name','weight','leaves','phase','raw_rank','original')) == (
                286 + address, 1, x, phase, q, (-1)**(q & 1))
            trace.append(q & 1)
            # Recover the public differences directly from the nine-window.
            # The next three are actual private leaf coefficients.
            low.append([bit(sum(1 << k for k in range(j+1) if k & j == k), q)
                        for j in range(9)] + [(y >> i) & 1 for i in (12, 13, 14)])
            z = execute(y, steps)
            assert execute(z, reversed(steps)) == y
            y = z
        assert first == y and trace == list(map(int, data['trace']))
        if address == 0:
            current = low
        assert low == current
    assert len(public) == 4096
    assert all((v[k] ^ v[k+1]) == u[k] for v, u in zip(current, rotate(current)) for k in range(11))
    X = [sum(trace[(i+j) % N] << b for b, j in enumerate((0, 4, 2, 8, 6, 10))) for i in range(N)]
    H = [bit(51, x) for x in X]
    assert set(X) == set(range(64)) and len(set(zip(X, rotate(X)))) == N
    for i, row in enumerate(packet[286:]):
        x = X[i % N]
        assert tuple(int(row[k]) for k in ('X6','four_slide','Fx','Dwire_c','lift_c')) == (
            x, (-1)**H[i % N], mat([3, 4, 8, 48], x), bit(15, x), bit(60, x))
    print('527 chronological turns and their inverse on 4096 active states, 8 closed laps, 286 inert names')
    print('Full support for X, 512 distinct ordered pairs (X, next X), 4382 original rows checked')
    return X, H, current


def columns(v, prefix, a, bits):
    for k in range(bits):
        v[prefix + str(k)] = [(i >> k) & 1 for i in a]


def verify(expected, actual):
    if actual is None:
        return expected
    reads = {k: v for k, v in actual.items() if isinstance(v, list)}
    assert reads.keys() == expected.keys(), reads.keys() ^ expected.keys()
    for key in expected:
        assert reads[key] == expected[key], key
    return reads


def unpack(v, prefix, n):
    return [sum(x << j for j, x in enumerate(row))
            for row in zip(*(v[prefix+str(i)] for i in range(n)), strict=True)]


def step(X, H, current, native):
    records = json.loads(source('marked/descent.json',
                  'f83d2c7885ff9d892e735d729fa19b89cb9805acb35e1d3ea42662a39e0e92b6'))['records']
    assert len(records) == 18
    DX = [mat(D, x) for x in X]
    assert all(mat(B, d) == x for d, x in zip(DX, X))
    mismatch = []
    for r in records:
        f, pi = r['labels'], r['action']
        C = [f[x] for x in X]
        assert [pi[c] for c in C] == [f[y] for y in DX]
        assert all(sum(1-2*b for c, b in zip(C, H) if c == a) == 0 for a in set(C))
        assert len(set(zip(C, rotate(C)))) == len(set(C))**2
        mismatch.append(sum(pi[c] != n for c, n in zip(C, rotate(C))))
    assert mismatch.count(0) == 1
    print('All 18 projected records have full ordered-pair support on the cycle. Update mismatches', mismatch)
    f = records[9]['labels']
    C = [f[x] for x in X]
    R = [f[d] for d in DX]
    assert R == [[0, 2, 1][c] for c in C]
    if native is not None:
        for x in range(64):
            # The declared form is nonsingular, so every axis remains a basis direction.
            assert native[f'w{x}']['coord'] == mat(D,x) + 64*mat([3, 4, 8, 48],x)
    v = dict(zero=[0]*N, one=[1]*N, h=H, nh=rotate(H), rh=[bit(51, d) for d in DX],
             tag=[bit(3, x) for x in X], baseContact=[bit(15, x) for x in X],
             liftContact=[bit(60, x) for x in X], guard=[bit(mat(B, 63), x) for x in X])
    for j in range(12):
        v[f'j{j}'] = [u[j] for u in current]
        if j < 11:
            v[f'k{j}'] = rotate(v[f'j{j}'])
    for name, a in [('x', X), ('wire', X), ('next', rotate(X)), ('d', DX)]:
        columns(v, name, a, 6)
    for name, a in [('c', C), ('r', R), ('n', rotate(C))]:
        columns(v, name, a, 2)
    for key in ['wiring', 'calibration', 'contact', 'tagTick', 'signTick']:
        v[key+'Error'] = [0]*N
    for key, wait in [('tagTick', v['tag']), ('signTick', H)]:
        first = [(i + 1 - b) % N for i, b in enumerate(wait)]
        columns(v, key, [C[i] for i in first], 2)
        columns(v, key+'end', rotate(C), 2)
        v[key+'h'] = [H[i] for i in first]
        v[key+'endh'] = rotate(H)
    reads = verify(v, native)
    print('Step', len(reads), 'read columns of length 512')
    return reads


def exposure(labels, signs):
    cells = Counter(zip(labels, signs, strict=True))
    pairs = [(cells[c, 0], cells[c, 1]) for c in sorted(set(labels))]
    return pairs, sum(Q(4*a*b, (a+b)*len(labels)) for a, b in pairs)


def statistics(v):
    X, DX, Y = [unpack(v, key, 6) for key in ('x', 'd', 'next')]
    C, R, M = [unpack(v, key, 2) for key in ('c', 'r', 'n')]
    H, K = v['h'], v['nh']
    transitions = Counter(zip(C, M))
    table = [[transitions[i,j] for j in range(3)] for i in range(3)]
    assert table == [[32,50,44],[50,67,75],[44,75,75]]
    print('Colour transitions (cycle)', table)
    triples = Counter(zip(C, M, rotate(M)))
    assert triples[0,1,0] == 27 and triples[2,1,0] == 7
    print('Next zero after (0,1) or (2,1)', Q(triples[0,1,0],transitions[0,1]),
          Q(triples[2,1,0],transitions[2,1]))
    errors = [sum(a != b for a, b in zip(u, w)) for u, w in [(DX, Y), (R, M), (v['rh'], K)]]
    assert errors == [506,330,248]
    print('Projected calibration vs cycle, mismatches in X, colour, sign', errors)
    pair = [(i,X[i],C[i],H[i],Y[i],M[i],K[i]) for i in (0,8)]
    assert pair == [(0,36,2,1,50,1,1),(8,36,2,1,12,2,0)]
    print('Shared input, divergent next values (phase,X,C,h,next X,next C,next h)',pair)
    for key, a, b in [('C on current',C,H),('D colour on current',R,H),('C on next',C,K),
                      ('new colour on current',M,H),('pair on current',list(zip(C,M)),H),
                      ('pair on next',list(zip(C,M)),K)]:
        pairs, value = exposure(a, b)
        print(key,pairs,'U/w',value)
    for t in range(1,43):
        runs = [tuple((C+C)[i:i+t]) for i in range(N)]
        k = len(set(runs))
        assert (k == N) == (len(set(zip(runs, H))) == k) == (t == 42)
        if t == 41:
            assert k == N-1 and runs[338] == runs[378] and H[338] != H[378]
            print('Opposite signs in the unique 41-colour collision, starts 338 and 378')
        if t in (41, 42):
            print('Forward colour window',t,'classes',k,'current sign U/w',exposure(runs,H)[1])
    # Expand a complete lap tick by tick. Each extra state remains at this phase.
    for key, hold, target in [('unit',[0]*N,Q(1)), ('tagTick',v['tag'],Q(10323697,10553136)),
                              ('signTick',H,Q(8,9))]:
        states, output = [], []
        first = list(zip(M,K)) if key=='unit' else list(zip(unpack(v,key,2),v[key+'h']))
        end = first if key=='unit' else list(zip(unpack(v,key+'end',2),v[key+'endh']))
        for i in range(N):
            states.append((i,0))
            output.append((C[i],H[i]))
            if hold[i]:
                states.append((i,1))
                output.append(first[i])
        assert len(set(states)) == len(states) == (512 if key=='unit' else 768)
        for j, (i, age) in enumerate(states):
            k = (j+1) % len(states)
            assert states[k] == ((i,1) if not age and hold[i] else ((i+1)%N,0))
            assert output[j] == (C[i],H[i]) and output[k] == (end[i] if age else first[i])
        labels, signs = zip(*output)
        pairs, value = exposure(labels, signs)
        assert value == target
        m = Q(len(output)-2*sum(signs),len(output))
        d = (252+8*m)/294
        U = Q(8,294)*value
        assert (64*U == 3*(d*d+U)**2) == (key=='unit')
        print(key,'ticks',len(output),'signs',list(map(signs.count,[0,1])),'colour',pairs,'U/w',value,'d',d)


def census(X, C, native):
    # Compare grouping by XOR with direct enumeration in lexicographic pair order.
    def hit(x, y):
        return bit(mat(B, x), y)

    counts = Counter(X)
    q = Counter()
    for i, j in combinations(range(64), 2):
        if hit(i,j):
            q[i ^ j] += counts[i]*counts[j]
    assert set(q) == set(range(1,64))
    v = dict(guard=[hit(63,x) for x in range(1,64)], sign=[bit(51,x) for x in range(1,64)],
             allRows=[1]*32, zero=[0]*32)
    probes = list(range(1,64))
    for j in (1,2,3,4):
        probes = [mat(D,x) for x in probes]
        col = [hit(63,x) for x in probes]
        if j < 4:
            v[f'g{j}'] = col
        else:
            assert col == v['guard']
    v['noType'] = [0]*63
    v['two'] = [a*b for a,b in zip(v['guard'],v['g1'])]
    v['three'] = [a*b for a,b in zip(v['two'],v['g2'])]
    batches = {}
    for w in range(1,64):
        batch = [(x, x ^ w) for x in range(64) if x < (x ^ w)]
        batches[w] = batch
        flags = [hit(i,j) for i,j in batch]
        assert len(batch) == 32 and sum(flags) == 16
        v[f'hit{w}'] = flags
        columns(v, f'z{w}b', [w*h for h in flags], 6)
        for j in range(6):
            v[f'bad{w}b{j}'] = [0]*32
    reads = verify(v, native)
    children = Counter()
    for w, batch in batches.items():
        for child, flag, (x,y) in zip(unpack(reads, f'z{w}b',6), reads[f'hit{w}'], batch, strict=True):
            if flag:
                children[child] += counts[x]*counts[y]
    assert q == children and sum(q.values()) == 62216
    print('Census',len(reads),'read columns, 2016 distinct unordered pairs, 1008 hits')
    print('First offspring by type 0..63, total 62216', [children[i] for i in range(64)])
    assert all(2*children[w] == sum(counts[x]*counts[x ^ w] for x in range(64) if hit(w,x))
               for w in range(64))
    by_type = dict(zip(X, C))
    assert [by_type[x] for x in X] == C
    uniform = Counter(range(1,64))

    def colour_counts(mass, mask):
        return [(sum(mass[x] for x in range(64) if by_type[x] == c and
                     not bit(51,x) and (not mask or bit(mask,x))),
                 sum(mass[x] for x in range(64) if by_type[x] == c and
                     bit(51,x) and (not mask or bit(mask,x)))) for c in range(3)]

    good = [7,12,15,55,56,59,60,63]
    for name, masses, expected, balanced in [('ingress', counts, (128,128), []),
                                             ('first offspring',children,(16792,15966), []),
                                             ('uniform nonzero', uniform, (16,16), good)]:
        totals = [masses[0],0]
        guarded = [0,0]
        for i, (guard, sign) in enumerate(zip(reads['guard'], reads['sign']),1):
            totals[sign] += masses[i]
            guarded[sign] += guard*masses[i]
        assert tuple(guarded) == expected
        print(name, 'total sign counts', totals, 'given B(63,X)=1', guarded)
        masks = [m for m in range(1,64) if all(a==b for a,b in colour_counts(masses,m))]
        assert masks == balanced
        print(name, 'colours given B(63,X)=1', colour_counts(masses,60), 'balanced hit masks', masks)
    assert colour_counts(uniform,0) == [(5,8),(13,12),(13,12)]
    prefix = [1]*63
    for key, target in zip(['guard','g1','g2','g3'], [Q(1), Q(17,24), Q(0), Q(0)]):
        fresh = reads[key]
        prefix = [a*b for a,b in zip(prefix,fresh)]
        def selected(flags):
            return exposure([by_type[x] for x,g in enumerate(flags,1) if g],
                            [s for s,g in zip(reads['sign'],flags) if g])
        assert selected(fresh)[1] == 1
        pairs, u = selected(prefix)
        assert u == target
        print('Uniform nonzero through',key,'positive hits',pairs,'conditional mixing',u)


def replay(native=None):
    X, H, current = replay_carrier()
    step_reads = step(X, H, current, native['Step'] if native is not None else None)
    statistics(step_reads)
    census(unpack(step_reads,'x',6),unpack(step_reads,'c',2),native['Census'] if native is not None else None)


if __name__ == '__main__':
    replay()
