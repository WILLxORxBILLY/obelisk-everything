Independent re-implementations of the finite certificates used in Section 3
(stdlib + numpy, single-threaded). They reproduce the counts stated in the paper:
  bound_port.py       139,828 candidate lists; 8,110 closed and 7,130 shared keys;
                      every list realized by explicit signed Pauli operators (rank <= 10).
  completion_port.py  2,702 edge-family pairs; 516,222 shortcut instances; 153,839
                      families with least-rank histogram 0:25674 2:9063 4:36885
                      6:29914 8:28222 10:18816 12:4623 14:642; a lower-bound subspace
                      and an explicit least-rank realization for every family.
  orbits_check.py     2,048 even-margin matrices in 31 orbits; representatives cover all.
  six_types.py        156 isomorphism classes of six-vertex graphs; 14 nonplanar.
  my_six.py, k5k1.py, nosigned.py
                      the six-plus-one case: constructions, exclusions, trace bases,
                      the K5-plus-isolated-vertex class, and classes with no signed core.
                      my_six.py takes the directory of the original six-row certificate
                      files (cert*.json) as its first argument.
  witness_exchange.py the unique rank-16 solution for the 231 pair bits of the witness.
  pauli.py            shared signed-Pauli arithmetic.
Some ports run for tens of minutes. Reference outputs are kept with the authors.

Subdirectories (each has its own README.txt with run order and expected output):
  m6p/   the branch "six equations plus one with a private variable"
         (Theorem s-thm:imported6, Certificate s-cert:m6p): types6.py, classify6.py,
         lemma_checks.py, and the counterexample search branch_s.py.
  m7/    the branch "length seven" (Theorem s-thm:imported7, Certificates
         s-cert:sevcover to s-cert:sevpauli): m7_cover.py, m7_graphlemma.py,
         m7_cases.py, m7_pauli.py, m7_sharp.py, and the counterexample searches
         m7_exact.py and m7_random.py.
  runs/  outputs of the latest rerun of checks.py and of the ports above.
