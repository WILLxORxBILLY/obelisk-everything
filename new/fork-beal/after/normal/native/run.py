"""Issue a fixed .obl body in every world of an experiment. Only the header
takes the switches. The product is Report 17's three-turn probe extended to
two dynamic operands. A separate oracle uses orthonormal coordinates.
"""
from argparse import ArgumentParser
from functools import reduce
from hashlib import sha256
from itertools import product, combinations
from pathlib import Path
import json
import subprocess
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
CLI = 'b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606'


def check(value, detail):
    if not value:
        raise ValueError(detail)


def digest(data):
    return sha256(data).hexdigest()


def compact(x):
    return json.dumps(x, separators=(',', ':'))


def verify_file(name, data, write):
    path = HERE/name
    if write:
        path.write_bytes(data)
    check(path.read_bytes() == data, name)
    print(digest(data), name, len(data), 'bytes')


def blocks(v, d):
    return [v >> (4*i) & 15 for i in range(d)]


def pairing(v, w, n):
    return sum((v >> i & 1) * (w >> (i^1) & 1) for i in range(n)) % 2


def install(switches):
    n = 4*len(switches)
    names = [f'{k}{i}' for k in ['e', 'v'] for i in range(n)]
    axes = [1 << i for i in range(n)]
    frame = [(1 << i) ^ ((15 * switches[i//4]) << (4*(i//4))) for i in range(n)]
    vectors = axes + frame
    gram = [[pairing(v, w, n) for v in vectors] for w in vectors]
    return ('model Test {\n port [' + ','.join(names) + ']\n compare = ' +
            compact(gram) + '\n}\n')


class Body:
    def __init__(self, d):
        self.axes = range(4*d)
        self.lines = []
        self.undo = []
        self.stage = {}
        self.calls = 0

    def emit(self, name, a, b):
        z = f'z{len(self.lines)}'
        self.lines.append(f'{z} = {name}({a},{b})')
        return z

    def turn(self, a, x):
        return self.emit('turn', a, x)

    def add(self, *xs):
        return reduce(lambda x, y: self.emit('other', x, y), xs)

    def delta(self, actor, z):
        return self.add(self.turn(actor, z), z)

    def inverse(self, v):
        # Sum B(e_i,v) e_i = L v = L^{-1} v because L swaps adjacent axes.
        return self.add(*(self.delta(f'e{i}', v) for i in self.axes))

    def multiply(self, x, y):
        self.lines.append(f'# Product {self.calls + 1} with profile operands {x}, {y}')
        self.calls += 1
        a, z = self.inverse(x), self.inverse(y)
        lanes = []
        for i in self.axes:
            v = f'v{i}'
            def echo(t):
                return self.turn(v, self.turn(a, self.turn(v, t)))
            end = echo(z)
            lanes.append(self.add(end, z))
            self.undo.append(self.add(echo(end), z))
        correction = [self.delta(t, z) for t in [a, x, self.add(a, x)]]
        return self.add(*lanes, *correction)

    def bridge(self, k, i, j):
        self.lines.append(f'# Single public transfer between blocks {i} and {j}')
        return self.turn(self.add(f'e{4*i+1}', f'e{4*j+1}'), k)

    def finish(self):
        # Issue the designated scalar before diagnostics.
        self.lines.append('answer = compare(' + self.reader + ',' + self.target + ')')
        self.lines.append('case stages = [' + ','.join(self.stage.values()) + ']')
        self.lines.append('case restored = [' + ','.join(self.undo) + ']')
        for i in self.axes:
            self.lines.append(f'y{i} = compare(e{i^1},stages)')
            self.lines.append(f'u{i} = compare(e{i^1},restored)')
        return '\n'.join(self.lines) + '\n'


def program(d, mode):
    c = Body(d)
    if mode in ['Turn', 'Local', 'Bypass']:
        def column(i):
            return c.add(*(f'e{i+4*j}' for j in range(d)))
        j = c.multiply(column(0), column(1))
        k = c.multiply(j, column(2))
        if mode == 'Turn':
            t = c.bridge(k, 0, 1)
        elif mode == 'Local':
            t = c.turn('e1', k)
        else:
            t = k
        c.target = c.multiply(k, t)
        c.reader = 'e1'
        c.stage = dict(J=j, K=k, turned=t, product=c.target)
    else:
        check(mode == 'Chain', mode)
        for i in range(d):
            j = c.multiply(f'e{4*i}', f'e{4*i+1}')
            k = c.multiply(j, f'e{4*i+2}')
            c.stage[f'J{i}'] = j
            c.stage[f'K{i}'] = k
            if i:
                t = c.bridge(w, i-1, i)
                c.stage[f'T{i}'] = t
                w = c.multiply(t, k)
            else:
                w = k
            c.stage[f'W{i}'] = w
        c.reader = f'e{4*d-3}'
        c.target = w
    return c.finish(), list(c.stage), c.calls


def oracle(s, mode):
    """Independent coordinate computation. No echoes, aliases or lane identities."""
    d = len(s)
    def transform(x):
        # H(v) = v + parity(v) 1111 in each switched block. H^2 = I.
        return [u ^ (15 if a and u.bit_count() % 2 else 0) for u, a in zip(x, s, strict=True)]
    def mul(x, y):
        return transform([a & b for a, b in zip(transform(x), transform(y), strict=True)])
    def transfer(x, indices):
        k = sum(x[i] & 1 for i in indices) % 2
        return [v ^ (2*k if i in indices else 0) for i, v in enumerate(x)]
    if mode == 'Chain':
        result = {}
        prefix = 1
        for i, a in enumerate(s):
            def axis(u):
                return [u if l == i else 0 for l in range(d)]
            j = mul(axis(1), axis(2))
            k = mul(j, axis(4))
            result[f'J{i}'] = j
            result[f'K{i}'] = k
            if i:
                t = transfer(w, [i-1, i])
                result[f'T{i}'] = t
                w = mul(t, k)
            else:
                w = k
            prefix &= a
            check(w == axis(7*prefix), ('prefix product', s, i))
            result[f'W{i}'] = w
        return result, prefix
    j = mul([1]*d, [2]*d)
    k = mul(j, [4]*d)
    t = transfer(k, {'Turn': [0, 1], 'Local': [0], 'Bypass': []}[mode])
    w = mul(k, t)
    p, q, r = s
    check(j == [12*v for v in s] and k == [7*v for v in s], 'probe')
    check(w == {'Turn': [7*p*q, 7*p*q, 7*r],
                'Local': [0, 7*q, 7*r], 'Bypass': k}[mode], 'target')
    return dict(J=j, K=k, turned=t, product=w), w[0] & 1


def experiment(binary, tmp, d, mode, write):
    body, stages, calls = program(d, mode)
    dep = mode != 'Chain'
    n = 4*d
    ops = {op: body.count(op + '(') for op in ['turn', 'other', 'compare']}
    check(ops['turn'] == calls*(8*n+3) + {'Turn': 1, 'Local': 1, 'Bypass': 0, 'Chain': d-1}[mode], 'turn budget')
    cost = dict(calls=calls, ports=2*n, cells=(2*n)**2, bodyBytes=len(body),
                scalarComparisons=1+n*(len(stages)+calls*n), **ops)
    receipts = []
    results = []
    for free in product(range(2), repeat=2 if dep else d):
        s = free + (free[0]^free[1],) if dep else free
        src = (install(s)+body).encode()
        if mode == 'Turn' and free == (1, 0):
            verify_file('Turn.obl', src, write)
        if mode == 'Chain' and d == 4 and all(free):
            verify_file('Chain.obl', src, write)
        f = tmp/'Test.obl'
        f.write_bytes(src)
        raw = subprocess.check_output([binary, 'run', f.name], cwd=tmp)
        payload = json.loads(raw)['payload']
        check(payload['input']['source_sha256'] == digest(src), 'source')
        v = payload['result']['values']
        for i in range(n):
            check(v[f'u{i}'] == [0]*(calls*n), ('restore', mode, s, i))
        got = {k: blocks(sum(v[f'y{i}'][j] << i for i in range(n)), d)
               for j, k in enumerate(stages)}
        expected, bit = oracle(s, mode)
        check((got, v['answer']) == (expected, bit), (mode, s, got, expected))
        receipts.append(dict(s=s, bytes=len(src), source=digest(src), trace=digest(raw)))
        if dep:
            results.append(dict(p=s[0], q=s[1], r=s[2], **got, bit=v['answer']))
        else:
            results.append(v['answer'])
    reply = [x['bit'] for x in results] if dep else results
    if not dep:
        check(reply == [0]*(2**d-1)+[1], ('chain', d))
    print(mode, f'd={d}', 'answers', ''.join(map(str,reply)), 'cost per body', cost)
    return dict(kind=mode, d=d, body=digest(body.encode()), cost=cost, receipts=receipts), results


def check_records(rows):
    cols = {name: [row[key] for row in rows] for name, key in
            [('p', 'p'), ('q', 'q'), ('r', 'r'), ('outcome', 'bit')]}
    for i, name in enumerate('pqr'):
        check(cols[name] == [row['K'][i] & 1 for row in rows], ('acquisition', name))
    payload = json.loads((HERE/'Normal.json').read_bytes())['payload']
    check(payload['input']['source_sha256'] == digest((HERE/'Normal.obl').read_bytes()), 'record source')
    values = payload['result']['values']
    check(all(values[key] == col for key, col in cols.items()), 'record input')
    check(values['adaptive'] == cols['r'] and values['crossed'] == cols['outcome'], 'adaptive answers')
    profiles = []
    for m in range(4):
        for take in combinations('pqr', m):
            table = {}
            for word in product(range(2), repeat=m):
                fibre = [r for r in rows if tuple(r[k] for k in take) == word]
                bits = sorted({r['bit'] for r in fibre})
                check(len(fibre) == (2**max(0, 2-m) if not (m == 3 and sum(word)%2) else 0), 'affine fibres')
                table[''.join(map(str,word))] = dict(size=len(fibre),
                    force='infeasible' if not bits else ('free' if len(bits)>1 else bits[0]),
                    extra=(len(fibre)-1).bit_length() if fibre else None)
            profiles.append(dict(observe=''.join(take), fibres=table))
    check(len({(r['p'], r['bit']) for r in rows}) == 3, 'adaptive record')
    check(sum(r['bit'] == 0 for r in rows) == 3, 'non-affine fibre')
    print('Partial affine records:', sum(len(t['fibres']) for t in profiles),
          'fibres including four impossible triples. Adaptive (p,pq) has 3 words.')
    return profiles


def main():
    parser = ArgumentParser()
    parser.add_argument('binary', type=Path)
    parser.add_argument('--record', action='store_true')
    args = parser.parse_args()
    binary = args.binary.resolve()
    check(digest(binary.read_bytes()) == CLI, 'CLI pin')
    print('obelisk-lang', CLI)
    manifests, controls, chains = [], {}, []
    with TemporaryDirectory() as t:
        for mode in ['Turn', 'Bypass', 'Local', 'Chain']:
            for d in ([2, 3, 4] if mode == 'Chain' else [3]):
                manifest, result = experiment(binary, Path(t), d, mode, args.record)
                manifests.append(manifest)
                if mode == 'Turn':
                    rows = result
                elif mode == 'Chain':
                    chains.append(dict(d=d, transfers=d-1, bits=result))
                else:
                    controls[mode] = result
    data = dict(worlds=rows, controls=controls, records=check_records(rows), chains=chains)
    for name, obj in [('atlas.json', data), ('receipts.json', manifests)]:
        verify_file(name, (compact(obj)+'\n').encode(), args.record)
    print('PASS', sum(len(m['receipts']) for m in manifests), 'executions')


if __name__ == '__main__':
    main()
