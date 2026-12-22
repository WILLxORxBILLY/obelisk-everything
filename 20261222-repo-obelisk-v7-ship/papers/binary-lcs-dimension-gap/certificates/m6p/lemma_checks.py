"""Consistency checks of the written lemmas against all four-dimensional
Pauli solutions (these are sanity checks, not part of the proof).

For every graph type g containing K33 and every orbit representative F of
Aut(g) with a usable square, enumerate ALL exchange matrices K of G(g,F)
(every Pauli solution with the radical sent to zero arises from one) and,
for those of rank 4 (two qubits), check:
  (1) closure soundness: every pair of edges whose words anticommute lies in
      the closure relation;
  (2) the central-or-triangle lemma: every edge whose closure set is empty
      or a triangle has a zero row in K (its word is scalar), and this
      persists along the iterated removal used in classify6.py;
  (3) the nonscalar edges (nonzero rows) form a K33, and inside it exactly
      the disjoint pairs anticommute (the conclusion of the small-sector
      lemma, in the Pauli case).
Run:  python3 -B lemma_checks.py > lemma_checks.out
"""
from collections import Counter
from common import *
from classify6 import TYPES


def main():
    stats = Counter()
    for g in TYPES:
        if not contains_k33(g):
            continue
        aut = automorphisms(g)
        seen = set()
        for F in submasks(g):
            if F in seen:
                continue
            orb = {apply_perm(pi, F) for pi in aut}
            seen |= orb
            if not usable_square(g, F):
                continue
            A = exchange_system(g, F)
            free = A.free()
            assert len(free) <= 20
            for t in range(1 << len(free)):
                x = A.solution(t)
                rows = kmatrix_rows(x)
                if rank_rows(rows) != 4:
                    stats['rank>4 skipped'] += 1
                    continue
                stats['rank4 matrices'] += 1
                rel = closure(g, F)
                for i, j in combinations(elist(g), 2):
                    if kbit(x, i, j):
                        assert j in rel[i]
                cur = g
                while True:
                    rem = [a for a in elist(cur) if len(rel[a]) <= 3]
                    for a in rem:
                        assert rows[a] == 0, (g, F, a)
                    if not rem:
                        break
                    cur &= ~emask(EDGES[a] for a in rem)
                    rel = closure(cur, F & cur, rel)
                    for i, j in combinations(elist(cur), 2):
                        if kbit(x, i, j):
                            assert j in rel[i]
                ns = sum(1 << a for a in range(NE) if rows[a])
                assert ns in SQUARES, efmt(ns)
                for i, j in combinations(elist(ns), 2):
                    assert bool(kbit(x, i, j)) == disjoint(i, j)
                stats['checked'] += 1
            stats['orbit reps'] += 1
    for k in sorted(stats):
        print(k, stats[k])
    print('all lemma checks passed')


if __name__ == '__main__':
    main()
