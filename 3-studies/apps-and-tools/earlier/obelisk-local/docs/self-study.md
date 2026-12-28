# Obelisk on its own minimum repair problem

The strongest result was a counterexample to our best finite decoder. A single width-three resolution test classified all 128 held-out six-variable formulas correctly. On a deliberately constructed pair it gave the same result for opposite answers.

[Protocol fixed before scoring](duality-plan.md) · [Results and actual witnesses](duality-results.json) · [Replay](../scripts/self_duality.py) · [Methods](duality.md)

## What ran

I used the original selector to decide whether Obelisk could repair a record with at most one probe per variable. I then used that same selector a second time to minimize the tests needed to predict those decisions. For separation I searched for pairs with opposite decisions that still agreed as more tests were added. The search reported every prefix, including the point where a distinction first appeared. All counts of surviving pairs were checked independently by comparing the two classes directly.

| Formula family | SAT / total | Mean partial states expanded | Maximum live states | Opposite pairs before any tests | Last nonzero count |
|---|---:|---:|---:|---:|---:|
| All subsets of eight canonical clauses on two variables | 95 / 256 | 1.98 | 2 | 15,295 | 343 after five tests |
| 26 random triples on six variables | 200 / 256 | 27.64 | 16 | 11,200 | 8,232 after six tests |

The new threshold solver, the original minimum selector and an independent truth table agreed on all 512 decisions. Multiplicity at the threshold agreed with assignment counts. The original algorithm allocates tables of 16 and 4,096 probe masks respectively and solves the more general optimization problem. Expanded partial states measure a different operation. These counts support no timing comparison. The empty target distinction needs zero tests. Providing the true label as a prohibited control takes one.

For the six-variable experiment, the first 128 cases selected the rule “predict satisfiable unless width-three resolution refutes.” It made zero errors on the second 128, including 94 satisfiable formulas. Resolution is sound for a refutation. This reverse use of a missing refutation as evidence of satisfiability is the conjectural step that failed.

## Original joint repair and quantum phase

The paired-formula stage over all 73 one-variable formulas of length zero through two found 34 opposite pairs after the first 12 enumerated tests. Several of those tests are trivial. The returned pair is (¬x ∨ ¬x ∨ x) versus (¬x ∨ ¬x ∨ ¬x) ∧ (x ∨ x ∨ x). The unmodified original joint search found minimum interior counts of zero and one. Independent graph coloring and the original phase comparison gave possible normalized readings {3,0} and {3}. The positive-mode click probabilities were 1/726 and 8/9747. These are mathematical model outputs.

On the two larger 26-clause witnesses the default joint worker failed under its resource limits. Both failures remain in the results. With the new decomposition the original solver on the pieces recovered minimum interior counts of zero and one on 653 records with 1,010 names each. The compatible phase readings were again {3,0} and {3}. That route uses the repair assignment to obtain the phase witness. It supplies no independent second decision.

## Where the candidate algorithms broke

The following tests were designed after scoring. They are exploratory. Each row is a pair with opposite SAT labels. Besides the exact solver, exhaustive assignment independently verified each count.

| Construction | Solution counts | What separated them |
|---|---:|---|
| Four vertices, six edges | 8 and 0 | Width four succeeded where width three failed |
| Petersen graph, 15 edge variables | 64 and 0 | All eight initial tests failed. Grouping forbidden assignments into XOR equations worked |
| Add a common auxiliary variable of both signs to every clause | 128 and 0 | Raw XOR extraction failed. One round of merging complementary clauses restored it |
| Add all four sign combinations of variables 2 and 3 to all four clauses of the first vertex | 64 and 0 | Ten tests failed. Affine elimination recovered the hidden parity |
| Apply that same replacement to just one clause | 64 and 0 | All eleven tests agreed. Both affine calls returned unknown |

At a vertex each incident edge is a bit and their XOR is prescribed. Across all vertices every bit occurs twice. XORing the equations gives the certificate 0 = 1 for odd total demand. The even instances have explicit witnesses. Replacing C by all choices of C ∨ (±u) ∨ (±v) preserves C, since exactly one choice has both added literals false for each assignment. The last example exposes a failure to combine constraints across different variable supports. The fixed panel is beatable even though its tests are computable in polynomial time for fixed parameters.

The affine detector groups clauses by their variable support. A clause forbids one assignment on that support. When the distinct forbidden assignments occupy exactly half the cube and their differences have rank one below the dimension, they fill an affine hyperplane. Its complement is the opposite parity equation. The original charge eliminator computes that equation and a basis or contradiction for the system. If all blocks are covered and consistent, free variables give exactly 2^(n−rank) solutions. This supplies a polynomial procedure on that recognizable family. Other blocks can force an unknown result. The exact fallback remains exponential.

## What remains open

A finite collision defeats a proposed set of questions. A new question can separate the same pair. The infinite automaton example verifies how different thresholds per question can work, without assigning all polynomial algorithms to those questions. Neither experiment establishes the universal upper or lower bound.

Replay locally from the installed directory with `.runtime/bin/python -I -B scripts/self_duality.py`. The script uses the local launcher for the panels, stage and joint experiments and trusted installed-library calls for bulk cross-checks. The random seed, test order, check failures, literal arrays and certificates are in the script and results. Timing-dependent worker failures may vary across machines.
