"""Complete affine-query trees with one unit turn per level. Masks 0..2^d-1
address slopes low-first. Bit d is the affine offset. Internal node =
(mask, false subtree, true subtree), leaf = integer mask.
"""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
from run import (Body, CLI, compact, digest, check, blocks, install, verify_file,
                 TemporaryDirectory, subprocess, json, ArgumentParser, product)


def nodes_at(tree, depth):
    if depth == 0:
        return [tree]
    return nodes_at(tree[1], depth-1) + nodes_at(tree[2], depth-1)


def compile_tree(d, tree):
    c = Body(d)
    def vec(mask):
        return c.add(*(f'e{i}' for i in range(4*d) if (mask >> i) & 1))
    def units(mask):
        return vec(sum(15 << (4*i) for i in range(d) if mask >> i & 1))
    all_groups = (1 << d) - 1
    column = sum(1 << (4*i) for i in range(d))
    omega = units(all_groups)
    zero = c.add('e0', 'e0')
    j = c.multiply(vec(column), vec(2*column))
    k = c.multiply(j, vec(4*column))
    c.stage = dict(J=j, K=k)
    cache = {0: zero, all_groups: k}
    def affine(mask):
        check(0 <= mask < (2 << d), 'affine mask')
        if mask not in cache:
            if mask >> d:
                cache[mask] = c.add('e0', affine(mask & all_groups))
            else:
                cache[mask] = c.multiply(k, units(mask))
        return cache[mask]
    answers = []
    def select(masks, level=0):
        if len(set(masks)) == 1:
            return affine(masks[0])
        m = len(masks)//2
        low = select(masks[:m], level+1)
        high = select(masks[m:], level+1)
        return c.add(low, c.multiply(answers[level], c.add(low, high)))
    while True:
        depth = len(answers)
        row = nodes_at(tree, depth)
        if all(isinstance(n, int) for n in row):
            c.target = select(row)
            c.stage['leaf'] = c.target
            break
        check(all(isinstance(n, tuple) and len(n) == 3 for n in row), 'complete tree')
        x = select([n[0] for n in row])
        c.stage[f'query{depth}'] = x
        c.lines.append(f'# Feedback {depth+1}, same public unit at every level')
        answers.append(c.delta(omega, x))
        c.stage[f'mask{depth}'] = answers[-1]
    c.reader = omega
    return c.finish(), list(c.stage), c.calls, depth


def oracle(d, tree, s):
    def affine(m):
        return [(7*s[i]*(m >> i & 1)) ^ (int(i == 0) * (m >> d)) for i in range(d)]
    expected = dict(J=[v*12 for v in s], K=[v*7 for v in s])
    depth = 0
    while isinstance(tree, tuple):
        q = affine(tree[0])
        b = sum(v.bit_count() for v in q) % 2
        expected[f'query{depth}'] = q
        expected[f'mask{depth}'] = [15*b]*d
        tree = tree[1+b]
        depth += 1
    expected['leaf'] = affine(tree)
    return expected, sum(v.bit_count() for v in expected['leaf']) % 2


# Address = s[0]. The two data pairs are s[1:3] and s[3:5].
fixtures = {
    'address': (5, (1, (2, 0, 4), (8, 0, 16)), lambda a, y, z, u, v: (u & v) if a else (y & z)),
    'rank4': (4, (1, (4, 0, 8), (4, 2, 10)), lambda x, y, u, v: (x & y) ^ (u & v)),
}


def exercise(binary, tmp, label):
    d, tree, formula = fixtures[label]
    n = 4*d
    body, stages, calls, depth = compile_tree(d, tree)
    ops = {op: body.count(op + '(') for op in ['turn', 'other', 'compare']}
    check(ops['turn'] == calls*(8*n+3) + depth, 'turn budget')
    cost = dict(calls=calls, ports=2*n, cells=(2*n)**2, bodyBytes=len(body),
                scalarComparisons=1+n*(len(stages)+calls*n), **ops)
    receipts = []
    for s in product(range(2), repeat=d):
        src = (install(s)+body).encode()
        f = tmp/'Test.obl'
        f.write_bytes(src)
        raw = subprocess.check_output([binary, 'run', f.name], cwd=tmp)
        payload = json.loads(raw)['payload']
        check(payload['input']['source_sha256'] == digest(src), 'source')
        v = payload['result']['values']
        for i in range(n):
            check(v[f'u{i}'] == [0]*(calls*n), ('restore', label, s, i))
        got = {k: blocks(sum(v[f'y{i}'][j] << i for i in range(n)), d)
               for j, k in enumerate(stages)}
        expected, bit = oracle(d, tree, s)
        check((got, v['answer']) == (expected, bit) and bit == formula(*s), (label, s, got, expected))
        masks = [got[f'mask{j}'][0] & 1 for j in range(depth)]
        receipts.append(dict(s=s, queries=masks, bit=v['answer'], bytes=len(src),
                             source=digest(src), trace=digest(raw)))
    print(label, 'depth', depth, 'truth', ''.join(str(r['bit']) for r in receipts), 'cost per body', cost)
    return dict(label=label, tree=tree, depth=depth, body=digest(body.encode()), cost=cost,
                receipts=receipts)


def main():
    parser = ArgumentParser()
    parser.add_argument('binary', type=Path)
    parser.add_argument('--record', action='store_true')
    parser.add_argument('--emit', choices=list(fixtures))
    args = parser.parse_args()
    if args.emit:
        d, tree, _ = fixtures[args.emit]
        print(install([1]*d)+compile_tree(d, tree)[0], end='')
        return
    binary = args.binary.resolve()
    check(digest(binary.read_bytes()) == CLI, 'CLI pin')
    print('obelisk-lang', CLI)
    with TemporaryDirectory() as t:
        result = [exercise(binary, Path(t), label) for label in fixtures]
    verify_file('unit.json', (compact(result)+'\n').encode(), args.record)
    print('PASS', sum(len(m['receipts']) for m in result), 'executions')


if __name__ == '__main__':
    main()
