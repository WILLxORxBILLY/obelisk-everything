"""Six-vertex graphs: isomorphism classes and planarity, decided twice.

(a) PLANAR certificate: an edge set is planar if it is contained in a
    labelled spherical triangulation (generated in common.py by face
    insertion and flips, each move keeping an embedding).
(b) NONPLANAR certificate: the edge set contains K33, K5, or K5 with one
    edge subdivided (the only Kuratowski subdivisions on <= 6 vertices).
The two sets must partition all 2^15 labelled graphs.  We then list the
nonplanar isomorphism classes and describe them.
Run:  python3 -B types6.py > types6.out
"""
from itertools import combinations
from common import *


def kuratowski(g):
    if contains_k33(g):
        return 'K33'
    for five in combinations(V, 5):
        k5 = emask(combinations(five, 2))
        if k5 & g == k5:
            return 'K5'
        v = next(x for x in V if x not in five)
        for a, b in combinations(five, 2):
            sub = (k5 & ~emask([(a, b)])) | emask([(v, a), (v, b)])
            if sub & g == sub:
                return 'K5sub'
    return None


def main():
    print('labelled triangulations on 6 vertices:', len(TRIANG))
    nplanar = sum(PLANAR)
    print('labelled planar edge sets (subsets of a triangulation):', nplanar)
    nonplanar = [g for g in range(1 << NE) if kuratowski(g)]
    print('labelled edge sets containing a Kuratowski subgraph:', len(nonplanar))
    assert nplanar + len(nonplanar) == 1 << NE
    assert not any(PLANAR[g] for g in nonplanar)
    # isomorphism classes by orbit sweeping
    seen = bytearray(1 << NE)
    classes = []
    for g in range(1 << NE):
        if seen[g]:
            continue
        orb = {apply_perm(pi, g) for pi in range(len(PERMS))}
        for h in orb:
            seen[h] = 1
        classes.append((g, len(orb)))
    print('isomorphism classes:', len(classes))
    assert len(classes) == 156
    np_classes = [(g, n) for g, n in classes if not PLANAR[g]]
    print('nonplanar classes:', len(np_classes))
    rows = []
    for g, n in np_classes:
        degs = sorted(popcount(g & AT[v]) for v in V)
        k33 = contains_k33(g)
        desc = 'contains K33'
        if not k33:
            # find the K5 and describe the sixth vertex
            for five in combinations(V, 5):
                k5 = emask(combinations(five, 2))
                v = next(x for x in V if x not in five)
                dv = popcount(g & AT[v])
                if k5 & g == k5:
                    desc = {0: 'K5 + isolated vertex', 1: 'K5 + leaf',
                            2: 'K5 + vertex adjacent to two'}[dv]
                    assert g & ~k5 == g & AT[v] and dv <= 2
                    break
                for a, b in combinations(five, 2):
                    sub = (k5 & ~emask([(a, b)])) | emask([(v, a), (v, b)])
                    if g == sub:
                        desc = 'K5 with one edge subdivided'
            assert desc != 'contains K33'
        rows.append((not k33, popcount(g), g, n, degs, desc))
    rows.sort()
    for _, ne, g, n, degs, desc in rows:
        print('  g=%5d  edges=%2d  orbit=%3d  degrees=%s  %s  [%s]' % (g, ne, n, degs, desc, efmt(g)))
    print('containing K33: %d   not containing K33: %d' % (
        sum(1 for r in rows if not r[0]), sum(1 for r in rows if r[0])))


if __name__ == '__main__':
    main()
