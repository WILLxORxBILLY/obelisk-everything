Certificates for the branch m = 7 (Theorem s-thm:imported7, subsection
"The branch of length seven", file section_m7.tex).

Written independently for this audit (no code copied from the earlier record).
Single-threaded python3 -B, stdlib only, except m7_pauli.py which uses numpy
(integer arrays only).  Run in this directory, in this order:

  python3 -B m7_cover.py      > m7_cover.out        (~40 s)
      5,712 labelled triangulated spheres on 7 vertices (5 isomorphism types),
      each verified as a closed connected surface with Euler characteristic 2.
      All 2^21 labelled graphs: 1,823,707 subgraphs of a sphere / 255,553
      containing a K33-subdivision / 17,892 containing a K5-subdivision with
      <= 2 subdividing vertices; 0 unclassified; the classes are disjoint.
      1,044 isomorphism classes, 822 planar.
      Writes triangulations.json, planar_reps.json, classR.json.

  python3 -B m7_graphlemma.py > m7_graphlemma.out   (~3 s)
      min-degree>=3 graphs not contained in a sphere: none on 4 vertices; only
      K5 on 5; 541 on 6, each containing K33; on 7 vertices the class-R graphs
      of min degree >= 3 are exactly the 420 labelled diamonds.

  python3 -B m7_cases.py      > m7_cases.out        (~4 s)
      83,746 pairs (planar class, set of triangles).  Excluded by a drawing
      39,995; excluded by forced exchanges 16,594; L = 8, 16, 32, 128 in
      27,105, 39, 11, 2 cases.  358 exchange matrices (ranks 6/8/10/14:
      306/39/11/2), each checked by check_form.  In the order of the earlier
      record: E 39,995, reuse 43,087, new rank-6 306, forced 306, rank 8: 39,
      rank 10: 11, rank 14: 2 (identical).  Writes certs7.json, cases7.json.

  python3 -B m7_pauli.py      > m7_pauli.out        (~7 s)
      All 358 matrices realized as explicit Pauli matrices over the Gaussian
      integers (3/4/5/7 qubits: 306/39/11/2); involutions, Hermitian, exchange
      signs, commuting equations with product +-I, odd total sign; sign
      correction to target (1,0,0,0,0,0,0) performed and rechecked in 357
      cases (1 needs columns of S outside the certificate; allowed by the rank-6
      hypothesis).  Nonplanar templates: K33 (+subdivision) least rank 4;
      K5 (+1 or 2 subdividing vertices, all placements) least rank 6.

  python3 -B m7_sharp.py      > m7_sharp.out        (~1 s)
      octahedral system (20 variables, incidence rank 6): only the full face
      set survives, L = 128.

Hostile tests (not used by the proof):

  python3 -B m7_exact.py      > m7_exact.out        (~18 min)
      for every planar class g and every triangle set Q, the exact least Pauli
      dimension of edges(g)+quads(Q) (exhaustive over admissible forms) equals
      the value predicted by the proof (min of L over non-excluded subsets);
      0 mismatches in 83,746 pairs.

  python3 -B m7_random.py 2026 1000 > m7_random.out (~4 min)
      1,000 random unmerged seven-equation systems of rank 6 (parallel
      columns, weight-4 and weight-6 columns, planar and nonplanar edge
      graphs): exact Pauli minimum (unmerged and merged) equals the predicted
      value in every case; predicted values 4:22, 8:642, 16:114, 32:13,
      128:6, infinite (no solution):203.

m7lib.py     shared helpers (graphs, triangulations, sides of triangles,
             exchange-form spaces, exhaustive least rank, symplectic labels).
section_m7.tex  the LaTeX subsection.
AUDIT.txt    step-by-step verdicts.
