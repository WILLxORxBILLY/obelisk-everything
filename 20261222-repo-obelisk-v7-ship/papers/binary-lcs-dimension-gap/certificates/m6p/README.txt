Certificates for Theorem s-thm:imported6 (six equations plus one with a
private variable).  Independent re-implementation: none of the code below was
copied from earlier programs.  Pure Python 3 standard library plus numpy,
single threaded.  Run every command from this directory with  python3 -B .

  common.py        shared code: six-vertex edge masks, labelled spherical
                   triangulations (planarity table), F2 linear algebra,
                   exchange-matrix systems for G(g,F), symplectic realisation
                   of an exchange matrix by Hermitian Pauli words (Lemma
                   s-lem:exchange), Pauli-word and numpy-matrix checkers, the
                   closure (deletion-step) relation, wheel and word tests.

  types6.py        > types6.out        (about 2 s)
      195 labelled triangulations; 32,071 planar edge sets (subsets of a
      triangulation) and 697 edge sets containing K33, K5 or K5 with a
      subdivided edge; they partition all 2^15; 156 isomorphism classes;
      14 nonplanar classes: ten contain K33, the other four are K5 plus an
      isolated vertex / a leaf / a vertex adjacent to two / a subdivision.

  classify6.py     > classify6.out     (about 50 s)
      One labelled representative g of each of the 14 classes and EVERY
      F subset of g (88,576 pairs, no symmetry reduction):
        square4   16,446   usable K33 copy; two-qubit words checked
        pauli8     3,476   rank-6 exchange matrix, three-qubit words checked;
                           lower bound 8 by: K5 (no K33) 684, sector
                           (iterated central-or-triangle removal reaches a
                           planar graph) 2,785, octagon (Lemma s-lem:low6(3)) 7
        excluded  68,654   no exchange matrix; Lemma s-lem:excl6(1) planar
                           residual 67,809, (2) wheel 845
        GAPS: 0
      Orbits under Aut(g): ten K33 graphs  square4 647, pauli8 194,
      excluded 3,845 (4,039 without usable square); four K5 graphs
      pauli8 129, excluded 889.  Min rank over ALL exchange matrices is 6
      for every pauli8 orbit; their Pauli matrices are multiplied out.
      Consistency assertions: exclusion tests never fire when an exchange
      matrix exists; lower-bound tests never fire on square4 pairs; the
      verdict is constant on Aut(g)-orbits.

  lemma_checks.py  > lemma_checks.out  (about 2 s)
      For all 909 rank-4 exchange matrices of the 647 square4 orbits:
      anticommuting pairs lie in the closure relation; edges removed by
      the sector iteration have scalar words; nonscalar words form a K33
      on which exactly the disjoint pairs anticommute.

  branch_s.py N SEED  > branch_s.out   (used: N=1000, SEED=2026; about 12 min)
      Whole seven-equation systems in the branch, random and structured
      (repeated factors, partial classes, heavy columns, 1-2 private
      variables).  For each: exact minimum Pauli dimension of S by the
      alternating-form method on F2^vars / row space, compared with the
      value predicted from (g,F); when finite, the Pauli solution of S
      from Lemma s-lem:red6(2) is built (with sign correction) and all seven
      equations are checked with numpy matrices.  Expected last line:
      'no mismatches'.  Recorded run: 2,400 systems, 48 skipped (more than
      2^18 admissible forms); random: 465 planar, 385 excluded, 102 of
      dimension 4, 15 of dimension 8; structured: 970 excluded, 56 of
      dimension 4, 359 of dimension 8.  branch_s.time holds the wall time.

  section_m6p.tex  LaTeX subsection replacing the unproved theorem
                   (label s-thm:imported6 kept).  Pure ASCII.
  AUDIT.txt        step-by-step verdicts.
