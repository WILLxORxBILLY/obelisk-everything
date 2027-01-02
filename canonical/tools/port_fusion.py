"""Connect the native character bank to the C76 cocycle and marked overlap test."""
from itertools import product, permutations
import re
import json
import subprocess
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import replay

require = replay.require


def disjoint(record):
    # A traceless matrix [[a,b],[c,-a]] has square (a*a + b*c) I.
    points = dict(A=(1,0), B=(0,1), C=(1,1), S=(1,-1))
    lines = {}
    for a, b in permutations(points, 2):
        (x, y), (z, w) = points[a], points[b]
        lines[a+b] = (-(x*w + y*z), 2*x*z, -2*y*w)

    def comm(left, right):
        (a, b, c), (d, e, f) = left, right
        return (b*f-c*e, 2*(a*e-b*d), 2*(c*d-a*f))

    def square(t):
        a, b, c = t
        return a*a + b*c

    program = (replay.BASE/'fixture/interior.obl').read_text()
    triples = re.findall(r'^refute witness\(e_(..), e_(..), e_(..)\)', program, re.M)
    require(len(set(triples)) == len(triples) == 288, 'disjoint witness coverage')
    pairs = {}
    for (c, a, b), result in zip(triples, record['judgments'], strict=True):
        require(set(a).isdisjoint(b), 'shared endpoint')
        n = comm(lines[a], lines[b])
        w = int(result['evidence']['sq'])
        require(w == square(comm(lines[c], n)), 'witness square')
        pairs.setdefault((a, b), []).append(w)
    require(len(pairs) == 24 and all(len(ws) == 12 for ws in pairs.values()), 'pair count')
    signs = []
    for (a, b), ws in pairs.items():
        q = square(comm(lines[a], lines[b]))
        signs.append(q)
        require((q < 0 and min(ws) > 0) or (q > 0 and min(ws) < 0), 'commutator sign')
    require(sorted(signs) == [-16]*8 + [32]*16, 'commutator squares')


def check():
    bank = replay.BASE / 'fixture/C76-E-characters.obl'
    result = replay.result(bank)
    raw = result['values']
    xs, ys, central, nappe = (
        [value ^ raw['raw_' + name][0] for value in raw['raw_' + name]]
        for name in ('x', 'y', 'z', 'a')
    )
    group = range(16)
    for g in group:
        require(g == xs[g] + 2*ys[g] + 4*central[g] + 8*nappe[g], 'character mismatch')
    require(replay.invert(bank, result) == 16, 'reversal count')

    anchors = json.loads((replay.BASE / 'registry/sources.json').read_bytes())['anchors']
    counts = {'G53': 16, 'G61': 5, 'G62': 8, 'G63': 3, 'G64': 4,
              'G66': 74, 'G67': 8, 'G69': 19, 'G70': 3, 'G71': 3, 'G73': 288, 'G74': 4, 'G78': 14}
    records = {}
    for key, count in counts.items():
        src = anchors[key]
        fixture = bank if key == 'G53' else bank.parent / Path(src['path']).name
        oid = subprocess.check_output(['git', 'hash-object', str(fixture)], text=True).strip()
        require(oid == src['blob'], 'source mismatch for ' + key)
        if key != 'G53':
            records[key] = replay.result(fixture)
            require(replay.invert(fixture, records[key]) == count, key)
    cone = records['G66']
    squares = sorted(int(x['sq']) for x in cone['values'].values() if x['kind'] == 'line')
    require(squares == [1]*10 + [4]*2, 'line squares')
    stars = [j['evidence'] for j in cone['judgments'] if j['head'] == 'witness']
    for attached in (False, True):
        witness_squares = [int(x['sq']) for x in stars if x['on_shared_port'] == attached]
        require(len(witness_squares) == 24 and set(witness_squares) == ({0} if attached else {64, 256}), 'witness squares')
    disjoint(records['G73'])
    turns = records['G74']['values']
    bits = turns['nappe_before']
    require(bits == [0]*8 + [1]*8 and turns['nappe_kept'] == bits, 'fixed nappe')
    require(turns['nappe_crossed'] == [1-x for x in bits], 'nappe crossing')
    detector = records['G78']['values']
    require(detector['odd_sector'] == [b ^ x for b, x in zip(
        detector['twist'], detector['xminus'], strict=True)], 'prepared X sign')
    sector = records['G69']['values']
    for name in 'HCXZGVABW':
        require(sector['s'+name] == [x ^ int(name == 'W') for x in sector['sector']], name)
    for key in ('G70', 'G71'):
        r = records[key]['values']
        for a, b, c, sign, out in zip(r['arrow'], r['twist'], r['sector'], r['sign'], r['unsigned'], strict=True):
            require(c == (a >> 1) & 1 and sign == b*c and out == (a if c else a^4), key)
    print('PASS cone, sector and twist controls,', sum(counts.values()), 'total bank reversals')

    # Label order is C^a Z^s G^x H^y. G² = H² = Z and HG = ZGH.
    def mul(g, h):
        carry = (xs[g] & xs[h]) ^ (ys[g] & ys[h]) ^ (ys[g] & xs[h])
        return g ^ h ^ (4 * carry)

    f = {(g, h, k, l): xs[g] & xs[h] & ys[k] & nappe[l]
         for g, h, k, l in product(group, repeat=4)}
    require(sum(f.values()) == 4096, 'phase count')
    for g, h, k, l, m in product(group, repeat=5):
        require((f[h,k,l,m] ^ f[mul(g,h),k,l,m] ^ f[g,mul(h,k),l,m] ^
                 f[g,h,mul(k,l),m] ^ f[g,h,k,mul(l,m)] ^ f[g,h,k,l]) == 0, 'cocycle')

    # The mixed-boundary theorem supplies the relation on the three C8 decorations.
    for twist in (0, 1):
        def full(i, j):
            return (j-i) % 4 == 2 * twist
        path = [(a,b,c) for a,b,c in product(range(8), repeat=3) if full(a,b) and full(b,c)]
        require(len(path) == 32 and sum(full(a,c) for a,_,c in path) == 32*(1-twist),
                'marked triangle')
    print('PASS C76 characters, 16 reversals, 16^5 cocycle identities and two marked triangles')


if __name__ == '__main__':
    check()
