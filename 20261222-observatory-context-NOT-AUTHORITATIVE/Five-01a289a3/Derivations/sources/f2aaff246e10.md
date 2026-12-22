# From positive triangles to a total product

17 December 2026 · [Lean bridge](Join.lean) · [Counterexample](Bridge.lean) · [Expansion](Expand.lean) · [Replay](join.log) · [Expansion check](expand.log)

## Session audit

The initial local inventory covered 672 distinct rollout IDs, including 331 compressed files. The state index had 664 IDs including 30 archived. I screened 3,305 projected final answers in 640 IDs by keyword. 141 threads matched the research terms and Obelisk context. For the 32 without projected finals, a fallback scan found no additional final-answer agent events. This is a screen of accessible local history followed by targeted reading, not a full transcript or proof audit. Counts change as other threads continue. See screen.py and fallback.py.

| Source | Result usable here | Boundary |
|---|---|---|
| [Original relation](../../otherness/OTHERNESS.md) and [forbidden triangle](../../forbidden-otherness/README.md) | Comparing rows defines distinguishability. | The raw relation need not equal row inequality. |
| [Emergence](../../continuation-readout/emergence/README.md) | For symmetric separated tables with silent diagonal, the specified recovery test is equivalent to a disagreement representative for every positive pair. | It provides no representative for every silent pair. |
| [Relational completion](../Closure/README.md) | On the full nondegenerate alternating binary space the positive third table has a unique associative extension. | The proof uses the full carrier. The direct formula selects the greatest admissible profile. |
| [Result closure](../../admissible-operations/ResultClosure.md) and [substitution](../../witness-encounter/substitution/README.md) | A computable profile need not be occupied or available for further comparison. | A new row determined from old readings cannot supply new external information. |
| [Circular mediation](../../origin-survival/Circular.md) and [mirror closure](../../SignArrow-3e80/Closure/Proof.md) | A nonempty closed family can force membership. Mutually supported links can be consistent. | The mediation equations still admit the empty state. Membership alone specifies no trajectory. |

The distinction in the second and third rows is substantive. Join.lean imports the other session's actual Third.lean and applies its characterization and actionCriterion to the counterexample. The other sessions above were reviewed selectively. Their proofs were not all replayed.

## An 11-position obstruction

Use the empty set and the ten two-element subsets of five marks. Compare positively exactly when the intersection has odd size. All rows are distinct. The nonempty positions are connected via positive comparisons. The empty position is silent. A positive pair such as 12 and 23 has the unique disagreement representative 13. Here 12 abbreviates {1,2}. Every active position admits the other session's live comparison-preserving action.

Directly by Obelisk.recovery_iff_constant_on_fibres, masking the positive probes of a makes each positive partner b individually ambiguous. Its third has the same masked reading. Restoring any one masked probe separates all positions by that same criterion. Hence one restored binary probe is minimal for identity on each such mask. Bridge.loss and Bridge.repair prove this directly. The native kernel checked 60 losses and 60 repairs.

But the silent pair 12 and 34 needs the profile of 1234, absent from the table. More strongly, there is no associative product on these positions even if arbitrary answers are allowed on all silent pairs, provided every positive product returns its disagreement representative.

To see the obstruction write w = 12 ⋆ 34. For each crossing edge q in {13,14,23,24}, associativity forces q ⋆ w = (q ⋆ 12) ⋆ 34, the opposite crossing edge. Each right-hand product uses only positive pairs. If q compared positively to w, then w would have to be the four-element symmetric difference of opposite edges. Thus w is silent to every crossing edge. The only available such position is empty. The same argument gives 12 ⋆ 35 empty. Yet multiplying those identical results on the left by 13 must give 24 and 25 respectively. This is impossible. Bridge.impossible and Bridge.noExtension check the argument without assuming commutativity or a unit.

## A test of the missing premise

Close the original rows under pointwise disagreement. This yields the 16 even subsets of five marks with five new four-element profiles. Expand.separated checks distinctness already on the original columns. Expand.generated checks all 16 are required for that profile closure. Expand.total verifies associativity and profile disagreement. This is a statement about the specified completion, not a lower bound on arbitrary encodings.

Any one of the five new profiles forces the other four under positive closure in this ambient table (Expand.oneNew). Indeed for different missing marks i,j the four-set omitting i compares positively to {i,j}, and their difference omits j. This does not supply the first new profile.

**Next experiment.** On separated tables closed on every positive pair, classify the missing disagreement profiles under the permutations generated by the existing turns. Start by adjoining one missing profile and closing on positive pairs. Determine when this suffices for the entire disagreement span and when distinct choices generate proper intermediate families. The original 11 positions and all 16 are controls. Distinguish symmetry of the original carrier from symmetries of its enlargement. No assumption of physical execution belongs in this test.

Run bash verify.sh, bash join.sh and bash expand.sh from this folder. All Lean checks use 4.36.0 with -j1 -DwarningAsError=true. Python generates explicit tables. Lean verifies the finite tables and the associative impossibility. core.json stores the finite recovery requests and answers.
