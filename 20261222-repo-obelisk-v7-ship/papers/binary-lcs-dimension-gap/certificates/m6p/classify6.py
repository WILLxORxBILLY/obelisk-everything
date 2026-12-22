"""Exhaustive certificate for the reduced problem G(g,F).

G(g,F): Hermitian involutions P_e (e in g) on one space; edges at a common
vertex commute; each vertex product is +-I; the product of the six vertex
signs is -1; the P_e with e in F commute pairwise.

For each of the 14 nonplanar six-vertex graphs g (one labelled
representative per class, from types6.py) and EVERY subset F of g (no
symmetry reduction) the script decides one of:

  square4  : a K33 copy s in g with F & s pairwise intersecting; the
             exchange matrix 'disjoint edges of s anticommute' is realised
             by two-qubit Pauli words and G(g,F) is checked.
  pauli8   : no usable square; an exchange matrix of rank <= 6 exists and
             is realised by three-qubit words and checked.  The lower bound
             8 for arbitrary operator solutions is certified by
               'K5'     : g contains no K33 (structural argument), or
               'sector' : iterated closure / central-or-triangle removal
                          reaches a planar graph, or
               'octagon': the residual satisfies the opposite-edge lemma.
  excluded : no exchange matrix at all; no operator solution exists, certified by
               'planar' : after closure, the non-central edges form a planar graph,
               'wheel'  : a five-cycle whose present edges pairwise commute,
               'word'   : a cyclic vertex order with no possibly noncommuting
                          crossing chords.
Any case not covered is reported as GAP.  Soundness cross-checks: the
exclusion tests must never fire when a Pauli solution exists, and the
lower-bound-8 tests must never fire when a four-dimensional Pauli solution
exists.  Afterwards the cases are grouped into orbits under Aut(g) and the
orbit counts are printed; for orbit representatives the minimum rank over
ALL exchange matrices is computed and Pauli matrices are multiplied out
numerically.
Run:  python3 -B classify6.py > classify6.out
"""
import sys
from collections import Counter
from common import *

TYPES = [4060, 4061, 4063, 8157, 4095, 8159, 8191, 15871, 16383, 32767,
         5871, 5887, 6142, 6143]


def square_solution(g, F, s):
    x = 0
    es = elist(s)
    for i, j in combinations(es, 2):
        if disjoint(i, j):
            x |= 1 << DPIDX[(i, j)]
    q, words = realise_edges(x, g)
    assert q == 2
    # identity outside the square
    words = [w if s >> i & 1 else (0, 0, 0) for i, w in enumerate(words)]
    check_graph_solution(g, F, words, q)
    return q, words


def sector(g, F):
    """Returns (True, trace) if dimension < 8 is impossible by iterated
    central-or-triangle removal ending in a planar graph."""
    rel = closure(g, F)
    cur = g
    trace = []
    while True:
        if planar(cur):
            return True, trace, cur
        rem = [a for a in elist(cur) if len(rel[a]) <= 3]
        for a in rem:
            assert is_triangle_or_empty(rel[a]), (g, F, a, rel[a])
            assert all(disjoint(a, b) for b in rel[a])
        if not rem:
            return False, trace, cur
        trace.append(emask(EDGES[a] for a in rem))
        cur &= ~emask(EDGES[a] for a in rem)
        rel = closure(cur, F & cur, rel)


def octagon_hyp(h, F):
    """h = K6 minus a perfect matching of two edges {ab,cd}; F contains an
    opposite pair of the four-cycle a-c-b-d (i.e. {ad,bc} or {ac,bd})."""
    miss = FULL & ~h
    if popcount(miss) != 2:
        return False
    (a, b), (c, d) = [EDGES[i] for i in elist(miss)]
    if {a, b} & {c, d}:
        return False
    u, v = [w for w in V if w not in (a, b, c, d)]
    # uv scalar would leave the octahedron, which must be planar
    assert planar(h & ~emask([(u, v)]))
    p1 = emask([(a, d), (b, c)])
    p2 = emask([(a, c), (b, d)])
    return F & p1 == p1 or F & p2 == p2


def exclusion(g, F):
    rel = closure(g, F)
    noncentral = emask(EDGES[a] for a in elist(g) if rel[a])
    if planar(noncentral):
        return 'planar'
    if wheel_test(g, rel) is not None:
        return 'wheel'
    if word_test(g, rel) is not None:
        return 'word'
    return None


def low_rank_solution(A, maxrank=6, limit=1 << 16):
    free = A.free()
    n = min(1 << len(free), limit)
    for t in range(n):
        x = A.solution(t)
        r = krank(x)
        if r <= maxrank:
            return x, r
    return None, None


def min_rank(A):
    free = A.free()
    assert len(free) <= 20, len(free)
    best = None
    hist = Counter()
    for t in range(1 << len(free)):
        r = krank(A.solution(t))
        hist[r] += 1
        if best is None or r < best:
            best = r
    return best, hist


def main():
    grand = Counter()
    gaps = []
    orbit_table = []
    for g in TYPES:
        k33 = contains_k33(g)
        result = {}
        counts = Counter()
        for F in submasks(g):
            s = usable_square(g, F) if k33 else 0
            A = exchange_system(g, F)
            exc = exclusion(g, F) if not s else exclusion(g, F)
            if s:
                square_solution(g, F, s)
                assert A.ok                       # consistency
                assert exc is None                # exclusions must not fire
                lb, _, _ = sector(g, F)
                assert not lb                     # lower bound 8 must not fire
                result[F] = ('square4', None)
            elif A.ok:
                assert exc is None, (g, F, exc)   # exclusions must not fire
                x, r = low_rank_solution(A)
                if x is None:
                    gaps.append((g, F, 'no rank<=6 matrix'))
                    result[F] = ('GAP', 'rank')
                    continue
                q, words = realise_edges(x, g)
                assert q == r // 2
                check_graph_solution(g, F, words, q)
                if not k33:
                    why = 'K5'
                else:
                    ok, trace, cur = sector(g, F)
                    if ok:
                        why = 'sector'
                    elif octagon_hyp(cur, F & cur):
                        why = 'octagon' if cur == g else 'sector+octagon'
                    else:
                        why = None
                if why is None:
                    gaps.append((g, F, 'no lower bound'))
                    result[F] = ('GAP', 'lower')
                else:
                    result[F] = ('pauli8', why)
            else:
                if exc is None:
                    gaps.append((g, F, 'no exclusion'))
                    result[F] = ('GAP', 'excl')
                else:
                    result[F] = ('excluded', exc)
            counts[result[F]] += 1
        grand.update(counts)
        print('g=%5d [%s]  %d subsets F' % (g, efmt(g), sum(counts.values())))
        for k in sorted(counts):
            print('    %-10s %-15s %6d' % (k[0], k[1], counts[k]))
        # orbits under Aut(g)
        aut = automorphisms(g)
        seen = set()
        oc = Counter()
        reps = []
        for F in submasks(g):
            if F in seen:
                continue
            orb = {apply_perm(pi, F) for pi in aut}
            seen |= orb
            cls = {result[h] for h in orb}
            assert len(cls) == 1, (g, F, cls)    # invariance of the verdicts
            rep = min(orb)
            oc[result[rep][0]] += 1
            reps.append(rep)
        print('    |Aut(g)|=%d  orbits of F: %d  ' % (len(aut), len(reps)) +
              '  '.join('%s:%d' % kv for kv in sorted(oc.items())))
        # min rank over ALL exchange matrices for non-square orbit reps,
        # plus explicit matrix check of the constructions
        mr = Counter()
        for F in reps:
            kind = result[F][0]
            if kind == 'pauli8':
                A = exchange_system(g, F)
                best, hist = min_rank(A)
                mr[best] += 1
                x, r = low_rank_solution(A)
                q, words = realise_edges(x, g)
                check_graph_solution(g, F, words, q, use_matrices=True)
            elif kind == 'square4':
                s = usable_square(g, F)
                q, words = square_solution(g, F, s)
                check_graph_solution(g, F, words, q, use_matrices=True)
        print('    min rank over all exchange matrices, pauli8 orbit reps:', dict(mr))
        orbit_table.append((g, k33, oc))
        sys.stdout.flush()
    print()
    print('TOTAL over all labelled F:')
    for k in sorted(grand):
        print('    %-10s %-15s %6d' % (k[0], k[1], grand[k]))
    t = Counter()
    t5 = Counter()
    for g, k33, oc in orbit_table:
        (t if k33 else t5).update(oc)
    print('orbit totals, ten graphs containing K33:', dict(t),
          ' without usable square:', t['pauli8'] + t['excluded'] + t['GAP'])
    print('orbit totals, four K5 graphs:', dict(t5))
    print('GAPS:', len(gaps))
    for x in gaps[:50]:
        print('   ', x)


if __name__ == '__main__':
    main()
