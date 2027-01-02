"""Run the 32-word engine on the charged bank. Python schedules, checks and composes."""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations
from hashlib import sha256
from pathlib import Path
import json
import re
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent / 'joint-acquisition-frontier'
E = [1 << i for i in range(8)]
X = range(256)


def parity(x):
    return x.bit_count() & 1


def span(gens):
    s = {0}
    for g in gens:
        s |= {x ^ g for x in s}
    return s


def polar(f):
    return [sum(j * (f[i ^ j] ^ f[i] ^ f[j] ^ f[0]) for j in E) for i in E]


def synth(f):
    """Greedily remove a symplectic pair, returning a minimal product expression."""
    assert f[0] == 0
    f = list(f)
    rank = len(span(polar(f))).bit_length() - 1
    products = []
    while any(rows := polar(f)):
        i = next(i for i in range(8) if rows[i])
        j = next(j for j in range(8) if rows[i] >> j & 1)
        u, v = rows[i], rows[j]
        products.append([u, v])
        f = [f[x] ^ (parity(x & u) & parity(x & v)) for x in X]
    lin = sum(i * f[i] for i in E)
    assert f == [parity(lin & x) for x in X] and 2 * len(products) == rank
    return {'xor_mask': lin, 'products': products}


def lst(seq):
    return '[' + ', '.join(map(str, seq)) + ']'


def run(exe, out):
    stats = {}

    def rpc(*args):
        raw = subprocess.check_output([exe, *args])
        receipt = json.loads(raw)
        payload = receipt['payload']
        packed = json.dumps(payload, sort_keys=True, separators=(',', ':'), ensure_ascii=False)
        assert sha256(packed.encode()).hexdigest() == receipt['sha256']
        return payload

    def execute(path, src=None):
        if src is not None:
            path = out / path
            path.write_text('\n'.join(src) + '\n')
        payload = rpc('run', path)
        assert payload['input']['source_sha256'] == sha256(path.read_bytes()).hexdigest()
        res = payload['result']
        assert res['all_satisfied'] and all(j['satisfied'] for j in res['judgments'])
        stats[path.name] = {'sha256': payload['input']['source_sha256'],
                            'judgments': len(res['judgments'])}
        return res['values']

    plane = HERE / 'native-plane.obl'
    vocab = {item['token'] for item in rpc('dict')['result']['entries']}
    tokens = re.findall(r'\b[a-z_]+\b', re.sub(r'#.*', '', plane.read_text()))
    assert len(vocab) == 32 and vocab.issubset(tokens), vocab.difference(tokens)
    p = execute(plane)
    assert p['prev']['phase'] == p['aa']['phase'] == p['bb']['phase'] == 2
    assert p['next']['phase'] == 0 and p['ab'] == p['u'] == p['pair'][0]
    assert p['delta'] == p['select_delta'] == [0, 0, 0, 1]

    graph = (SOURCE / 'algorithm-derived-controller.cjs').read_text()
    rows = json.loads(re.search(r'G=(\[[0-9,]+\])', graph)[1])
    assert len(rows) == 8 and len(span(rows)) == 256
    mat = [[int(bool(y & r)) for y in E] for r in rows]
    assert all(mat[i][j] == mat[j][i] and not mat[i][i]
               for i in range(8) for j in range(8))

    def form(x, y, lower=False):
        return sum(parity(y & (((k - 1) & r) | k if lower else r))
                   for k, r in zip(E, rows) if x & k) % 2

    def eta(x, y):
        return form(x, y, True)

    base = ['model SignedBank {', 'port ' + lst(f'p{i}' for i in E),
            f'compare = {mat}', '}', 'g0 = other(p1, p1)']
    base += [f'g{i} = other(p{i}, g0)' for i in E]
    # Discovery, including every silent pair, is by native output.
    def produce_layers(all_pairs):
        defs = list(base)
        live = list(E)
        frontier = list(E)
        sizes = [len(live)]
        prefix = 'pairs' if all_pairs else 'layer'
        while frontier:
            todo = [(a, x) for a in (live if all_pairs else E) for x in frontier]
            src = defs + [f'r{a}x{x} = produce(g{a}, g{x})' for a, x in todo]
            result = execute(f'{prefix}{len(sizes)}.obl', src)
            frontier = []
            for a, x in todo:
                y = result[f'r{a}x{x}']['coord']
                assert y == (x ^ a if form(a, x) else 0)
                if y and y not in live:
                    defs.append(f'g{y} = produce(g{a}, g{x})')
                    live.append(y)
                    frontier.append(y)
            sizes.append(len(live))
        return live, sizes, defs

    seeded, sizes, _ = produce_layers(False)
    live, pairs, base = produce_layers(True)
    assert set(seeded) == set(live) and pairs == [8, 20, 68, 120, 120]
    actors = sorted(live)
    assert actors == [x for x in X if eta(x, x)] and len(actors) == 120

    # Complete the linear *test domain*. No uncharged actor is installed.
    for x in range(1, 256):
        if x not in live:
            base.append(f'g{x} = other(g{x & -x}, g{x & (x - 1)})')
    base.append('case bank = ' + lst(f'g{x}' for x in X))
    # Identify each original linear query by native compare, no preinstalled
    # inverse comparison matrix or elementary sign/transition tables.
    probe = execute('dual.obl', base + [
        f'read b{x} = compare(g{x}, bank)' for x in X])
    dual = {}
    for x in X:
        assert probe[f'g{x}']['coord'] == x
        col = probe[f'b{x}']
        mask = sum(y * col[y] for y in E)
        assert col == [form(x, y) for y in X] == [parity(mask & y) for y in X]
        dual[mask] = x
    assert len(dual) == 256

    # A is defined by B(a,A x) = eta(a,x), not the dual of eta(x,a).
    A = [dual[sum(i * eta(i, x) for i in E)] for x in X]
    assert all(A[A[x]] == x ^ A[x] and eta(A[x], A[x]) == eta(x, x) for x in X)
    planes = {tuple(sorted([x, A[x], A[A[x]]])) for x in X if x}
    assert len(planes) == 85 and sum(p[0] in actors for p in planes) == 40
    # Reverse the first positive pair in the section. The grading persists.
    other_A = [dual[sum(i * (eta(i, x) ^ (i == 1 and x >> 1 & 1)
                             ^ (i == 2 and x & 1)) for i in E)] for x in X]
    assert (other_A[1], other_A[other_A[1]]) == (62, 3)
    triple_bank = []
    for a in actors:
        if a not in span(triple_bank):
            triple_bank.extend([a, A[a], A[A[a]]])
    assert len(triple_bank) == 12 and set(triple_bank) <= set(actors)

    src = list(base)
    for a in actors:
        h = sum(i * eta(a, i) for i in E)
        src += [f'read b{a} = compare(g{a}, bank)',
                f'read h{a} = compare(g{dual[h]}, bank)',
                f'read d{a} = change(b{a}, h{a})']
    repaired = list(src)
    # Start with a single-bit view. compile finds its least future repair.
    actions = lst(f'turn(g{a})' for a in actors)
    src += [f'whole = compile(bank, b1, {actions})',
            f'refute reuse(bank, b1, {actions})',
            f'prove reversible(bank, whole, b1, {actions})']
    src += ['prove perp(' + lst(f'd{a}' for a in triple_bank) + ')']
    src += ['refute perp(' + lst(f'd{a}' for a in triple_bank if a != k) + ')'
            for k in triple_bank]
    vals = execute('full.obl', src)
    assert (out / 'full.obl').read_bytes() == (HERE / 'native-bank.obl').read_bytes()
    machine = vals['whole']
    assert machine['is_reversible'] and machine['class_of'] == list(X)
    maps = dict(zip(actors, machine['transitions'], strict=True))

    # Verify every sign against actual word multiplication on left-regular
    # signed generators. The normal order 1,2,4,... has zero internal phase.
    words = [f'word w0 = word("IIIIIIII")']
    for i in E:
        op_x = ''.join('X' if i == j else 'I' for j in E)
        op_z = ''.join('Z' if eta(i, j) else 'I' for j in E)
        words.append(f'word w{i} = word("{op_x}", "{op_z}")')
    for x in X:
        if x and x not in E:
            words.append(f'word w{x} = enact(w{x & -x}, w{x & (x - 1)})')
    signs = {}
    for start in range(0, len(actors), 20):
        block = actors[start:start + 20]
        src = base[:4] + words + [
            f'word u{a}x{x} = enact(w{a}, w{x})' for a in block for x in X]
        check = execute(f'words{start}.obl', src)
        for x in X:
            assert check[f'w{x}']['phase'] == 0
        for a in block:
            d = signs[a] = vals[f'd{a}']
            assert len(synth(d)['products']) == 1
            for x in X:
                w = check[f'u{a}x{x}']
                z = check[f'w{a ^ x}']
                assert (w['x'], w['z']) == (z['x'], z['z'])
                assert w['phase'] == 2 * eta(a, x)
                b = form(a, x)
                assert maps[a][x] == (x ^ a if b else x)
                assert d[x] == b * w['sign'] == b * eta(a, x)

    # Lift the native machine, with reverse obtained from its own square.
    def step(a, u, inv=False):
        x = u & 255
        flip = signs[a][x] ^ (int(inv) & probe[f'b{a}'][x])
        return maps[a][x] | (((u >> 8) ^ flip) << 8)

    def execute_word(seq, u):
        for a in seq:
            u = step(a, u)
        return u

    for a in actors:
        for u in range(512):
            v = step(a, u)
            assert step(a, v, True) == u
            assert step(a, v) == u ^ (form(a, u & 255) << 8)

    # Replace canonical lifts by the square-repaired optimum P=A, then
    # toggle its redundant on-axis bit at the eight original actors.
    for a in actors:
        repaired.append(f'read fix{a} = other(d{a}, b{A[a]})')
        if a in E:
            repaired.append(f'read alt{a} = other(fix{a}, b{a})')
    for flips in [set(), set(E)] + [set(E) - {i} for i in E]:
        names = lst(f'alt{a}' if a in flips else f'fix{a}' for a in actors)
        repaired.append(('prove' if len(flips)==8 else 'refute') + ' perp(' + names + ')')
    fix = execute('repaired.obl', repaired)
    before = set()
    after = set()
    for x in X:
        for a in actors:
            assert fix[f'fix{a}'][x] == (vals[f'b{a}'][x] | vals[f'h{a}'][x])
        before.add(tuple(fix[f'fix{a}'][x] for a in actors))
        after.add(tuple(fix[f'alt{a}' if a in E else f'fix{a}'][x] for a in actors))
    assert (len(before), len(after)) == (86, 256)

    # A fixed unknown character rescales the actors, holding the output
    # reference fixed. One-turn confusion and square robustness are distinct.
    squares = set()
    for x in X:
        offset = A[x]
        for a in actors:
            b = probe[f'b{a}'][x]
            assert signs[a][x] ^ (b & form(a, offset)) == 0
            for choice in (False, True):
                assert step(a, step(a, x, choice), choice) == x ^ (b << 8)
        for s in (0, 1):
            squares.add((s, *(s ^ probe[f'b{a}'][x] for a in E)))
    assert len(squares) == 512

    # Sign-observation refinement on all signed labels.
    colours = [u >> 8 for u in range(512)]
    partitions = [2]
    while True:
        ids = {}
        refined = []
        for u in range(512):
            key = (colours[u], *(colours[step(a, u)] for a in actors))
            refined.append(ids.setdefault(key, len(ids)))
        partitions.append(len(ids))
        if colours == refined:
            break
        colours = refined
    assert partitions[-1] == 512

    # Reconstruct both sign and grade from one-turn outputs alone.
    code = []
    short = set()
    for x in X:
        z = sum(signs[a][x] << j for j, a in enumerate(actors))
        assert z.bit_count() == (0 if x == 0 else 28 if x in actors else 32)
        code.append(z)
        for s in (0, 1):
            word = tuple(signs[a][x] ^ s for a in triple_bank)
            assert all((sum(word[k:k + 3]) >= 2) == s for k in range(0, 12, 3))
            short.add(word)
    assert len(short) == 512 and all(sum(signs[a]) == 64 for a in actors)
    distances = Counter((x ^ y).bit_count() for x, y in combinations(code, 2))
    assert min(distances) == 28 and max(distances) == 64
    for x, y in combinations(X, 2):
        w = lambda v: code[v].bit_count()
        assert 2 * (code[x] ^ code[y]).bit_count() == (
            3*w(x ^ y) + w(x) + w(y) - w(x ^ A[y]) - w(x ^ A[A[y]]))

    article = (SOURCE / 'QUATERNIONIC-FOUNDATIONS-20270102.md').read_text()
    schedule = [int(v) for v in re.search(
        r'Ten settings attain full coverage:.*?\x60{3}\n([0-9, .]+)', article, re.S)[1]
        .strip('.').split(',')]
    assert len(schedule) == len(set(schedule)) == 10 and set(schedule) <= set(actors)
    cells = [span(map(int, re.search(key + r' basis masks \(([^)]+)', article)[1].split(',')))
             for key in ('A', 'C')]
    local, hidden = [{x ^ y for x in cells[0] for y in cells[1]
                      if eta(x, x) == eta(y, y) == k} for k in (0, 1)]
    assert (len(local), len(hidden)) == (36, 100) and not (local & hidden)
    panels = [{step(a, g) & 255 for g in hidden if (step(a, g) & 255) in local}
              for a in schedule]
    assert all(len(p) == 16 for p in panels)
    receipts = {}
    for a, panel in zip(schedule, panels):
        for y in sorted(panel):
            # Pull back the measured local label through the inverse, sign included.
            u = step(a, y, True)
            assert u & 255 in hidden and step(a, u) == y
            receipts.setdefault(u & 255, []).append([a, y, u >> 8])
    assert receipts.keys() == hidden
    (out / 'receipts.json').write_text(json.dumps(receipts, sort_keys=True))
    # Concatenation here is a separate computation task, not the acquisition.
    costs = []
    for k in range(1, 11):
        seq = schedule[:k]
        c = synth([execute_word(seq, x) >> 8 for x in X])
        costs.append(len(c['products']))
    return dict(layers=sizes, all_pairs=pairs, dictionary=len(vocab), files=stats,
                square_signatures=len(squares), repaired_classes=[len(before), len(after)],
                order_three_columns=[A[i] for i in E], triple_bank=triple_bank,
                grade_distances=dict(distances),
                cases=512, signed_updates=512 * len(actors), sign_classes=partitions,
                settings=schedule, hidden=len(receipts),
                minus=sum(t[2] for v in receipts.values() for t in v),
                word_prefix_cost=costs, word_sign=c,
                receipt_sha256=sha256((out / 'receipts.json').read_bytes()).hexdigest())


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions are mandatory')
    ap = ArgumentParser()
    ap.add_argument('interpreter', type=Path)
    ap.add_argument('--out', type=Path, help='New directory for generated Obelisk sources')
    args = ap.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        output = args.out or Path(tmp)
        if args.out:
            output.mkdir()
        print(json.dumps(run(args.interpreter.resolve(), output), sort_keys=True, indent=2))
