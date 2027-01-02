from collections import Counter

codes = (
    ([16511, 8343, 4316, 2233, 1227, 754, 430], [16511, 8910, 5097, 2874, 1437],
     [16395, 8330, 4239], [101, 57, 46]),
    ([16511, 8325, 4295, 2278, 1206, 670, 394], [16511, 8871, 5108, 2845, 1486],
     [16395, 4233, 2191], [929, 602, 301]),
)

def span(rows):
    result = [0]
    for row in rows:
        result += [x ^ row for x in result]
    return result

def dot(a, b):
    return (a & b).bit_count() % 2

all_ordinary = []
complete = []
mixed = []
for xrows, zrows, lx, lz in codes:
    xs, zs = span(xrows), span(zrows)
    assert len(set(xs)) == 128 and len(set(zs)) == 32
    assert not any(dot(a,b) for a in xrows + lx for b in zrows)
    assert not any(dot(a,b) for a in lz for b in xrows)
    assert [[dot(a,b) for b in lz] for a in lx] == [[int(i==j) for j in range(3)] for i in range(3)]
    assert all((min((a^x).bit_count() for x in xs) >= 4 for a in span(lx)[1:]))
    assert all((min((b^z).bit_count() for z in zs) >= 4 for b in span(lz)[1:]))

    logical_x, logical_z = span(lx), span(lz)
    all_ordinary.append([Counter(((a^x)|(b^z)).bit_count() for x in xs for z in zs)
                         for a in logical_x for b in logical_z])
    complete.append(Counter((x.bit_count(),z.bit_count(),(x&z).bit_count()) for x in xs for z in zs))
    def disjoint_weight4(a,b):
        return sum((a^x).bit_count() == (b^z).bit_count() == 4 and not ((a^x)&(b^z))
                   for x in xs for z in zs)
    mixed.append([disjoint_weight4(logical_x[1], logical_z[b]) for b in [2,4]])
    assert min((a^x).bit_count() for a in logical_x[1:] for x in xs) == 4
    assert min((b^z).bit_count() for b in logical_z[1:] for z in zs) == 4

assert all_ordinary[0] == all_ordinary[1]
assert complete[0] == complete[1]
assert mixed == [[12, 12], [14, 15]]
print('Both distances 4, all 64 ordinary logical-coset enumerators match, complete stabilizer enumerator matches.')
print('Mixed coefficients:', mixed)

from itertools import product

for xrows, zrows, lx, lz in codes:
    xs, zs = set(span(xrows)), set(span(zrows))
    z_simplex = [z for z in zs if z.bit_count() == 8]
    basis = []
    for z in z_simplex:
        if z not in span(basis):
            basis.append(z)
    assert (len(basis),len(z_simplex)) == (4,15)
    symbol = [sum(((z >> i) & 1) << j for j,z in enumerate(basis)) for i in range(15)]
    assert set(symbol) == set(range(1,16))
    loc = {v:i for i,v in enumerate(symbol)}
    auto = []
    for cols in product(range(1,16),repeat=4):
        matrix = span(cols)
        if len(set(matrix)) != 16:
            continue
        perm = [loc[matrix[v]] for v in symbol]
        moved = lambda w: sum(((w>>i)&1)<<j for i,j in enumerate(perm))
        if all(moved(x) in xs for x in xrows):
            assert all(moved(z) in zs for z in zrows)
            auto.append(tuple(dot(moved(a),b) for a in lx for b in lz))
    print('Physical and logical image orders:',len(auto),len(set(auto)))
