# Which participant must return?

[Interactive census](index.html) · [General Lean proofs](Probe.lean) · [Axiom report](lean.log) · [Native force calculation](Preserve.obl) · [Native collision](Collision.obl) · [Native pulse](Pulse.obl)

## What was already established

The [session excerpts](evidence.json) are selected from final answers in the [previous public-text concordance](../concordance-29199/index.html) and subsequent transcript segments. For later entries the plus sign denotes a line offset after the [prior byte cut](../concordance-29199/cut.json). This was a targeted return to the relevant arguments and implementations.

* [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) separates a query from the external recovery judgment. [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) locates the required outcomes T and permitted actions in the formulation. A1 supplies possible evolution. A2 chooses an act. The word enact in the [32-word evaluator](../grounding-29199/definitions.md) performs a specified signed operation. It does not select its own operands.
* [Comparison laws](../repair-lattice/primitive-lift/README.md) constrain a positive contact under covariance and the stated operational tests. The [return across Γ](../return-01a290db/Report.md) fills generated comparison families under reciprocal participation. Neither implies a unique partner at a given moment.
* [Inverse origin](../../../ArkenOS/obelisk-v7-ship/palomar/.work/inverse-origin/README.md) exhibits a turn changing the permission of a later inverse. [Joint crossing](../gamma-joint-01a2913b/Report.md) proves an at-most-one partner result under its guard. Zero of the 119 original viable moves passed the specified repeated crossing. [Recurrent handoff](../fourth-moment-all-n/recurrent-handoff/Theorem.md) provides actual unique enabled contacts throughout a prepared reachable orbit. These results have different domains.
* [Selection by the whole preparation](../frontier-dec20-01a2913b/Methods.md) requires an allowed choice fixed by its stabilizer. [Wiring](../incidence-memory-01a2915b/Proof.md) can store orientation. Even a uniquely determined outcome need not identify an occurrence on one arm.
* [Our prior theorem](../concordance-29199/Selection.lean) showed that mandatory positions must be saturated under equality of local readings. A local Boolean grant exists iff this least saturation misses the forbidden set and grants at most once per family. It took M and F as premises. Two workable choices with neither mandatory require an extra at-least-one condition if abstention fails. This is relevant in two classes below.

## Remove the supplied lists

Take one family R of four three-block partitions. The old strict interaction generates the next population D(R) from all distinct pairs P,Q. Return J(P,Q) and S(P,Q),S(Q,P), excluding any output equal to a producing parent. J closes the combined equivalence. For each block B of P, S restricts to B the connectivity of Q together with the other blocks of P. The permission to reintroduce a reduced side was already explicit in [the generation study](../generate-29199/Result.md).

The five actions are no delay and one extra generation for one of the four inputs. The first population is D(R) or D(R) ∪ {i}. Every later generation is strict. A participant is a partition type here, with no occurrence identity. The action menu, simultaneous update, distinct-parent rule and one-generation budget are supplied.

Finite deterministic evolution enters a cycle. Let Sₐ contain the original participants that appear in at least one phase of that cycle after a. This asks who can participate again arbitrarily late. It does not demand that they return together, that a clock have a preferred phase, or that all 203 partitions appear. Let U be the union of the Sₐ. The interaction determines every Sₐ and hence U.

**One explicit requirement** is to preserve every attainable positive return. Here positive means that adding participants cannot turn a yes into a no. No weight, order of preference among participants, success label or selected seed is input. Demanding preservation of all such questions is equivalent to Sₐ = U. Indeed membership of each i is itself a positive question. Conversely a superset preserves every positive answer by monotonicity. This is SelfReturn.all_tests. If negative questions are required too, even one difference between two actions makes simultaneous preservation of every attainable answer impossible.

Write K(a) for Sₐ = U and O(a) for the existence of a different action satisfying K. Apply F16 to the question “was a chosen?” on the admitted actions.

| K | O | Force |
|---|---|---|
| 0 | 0 | infeasible |
| 0 | 1 | forbidden |
| 1 | 0 | mandatory |
| 1 | 1 | free |

All complements below use the D5 constant input 1. OR is other(other(x,y),change(x,y)). Unroll finite conjunctions and disjunctions using these two operations. [Preserve.obl](Preserve.obl) does this on 4,346 cases. Its inputs are the two cycle-phase columns per action and seed, with a fixed point repeated twice. The host generated those cycles from the previously compiled interaction table. No mandatory or forbidden column enters this program.

    U[i]       = OR over actions b of S[b,i]
    K[a]       = AND over i of (other(unit,U[i]) OR S[a,i])
    O[a]       = OR over b distinct from a of K[b]
    must[a]    = change(K[a],other(unit,O[a]))
    forbid[a]  = change(O[a],other(unit,K[a]))
    free[a]    = change(K[a],O[a])

The [Lean result](Probe.lean) yields exact witnesses. An action is mandatory iff it covers every return and for each rival some participant returns under it but fails under that rival. The witness may differ by rival. An action is forbidden iff a covering action exists and it misses a return witnessed by some action. Infeasibility is never relabeled as five prohibitions.

## What the requirement buys

| Number of covering actions | Relabeling classes | Labeled preparations |
|---:|---:|---:|
| 1 | 1,300 | 813,210 |
| 2 | 2 | 1,440 |
| 5 | 2,477 | 1,400,400 |
| 0 | 567 | 340,140 |

Strict replacement is monotone by inspection of its parent pairs. A delay adds an input. At each common time its population contains the undelayed population. Thus, if the undelayed action covers U, all five choices do. In all 1,300 unique cases an actual delay is forced. Of the 567 failures, 459 require two different counterfactual runs to cover U and 108 require three. This counts covers across runs. It does not establish that simultaneously delaying two or three seeds realizes their union.

The two tied cases are 4250 and 4262. Both allow the second and fourth seeds. Both have trivial stabilizer under permutations of the six points, as does family 987. The remaining freedom is not compelled by a permutation exchanging those alternatives. Conversely family 69 has attainable responses 1100, 1110 and 1101 with no 1111. Choosing which of the last two to keep would supply a priority.

## Does the interaction force the requirement?

No. [Ends.obl](Ends.obl) uses the same five trajectories of family [4,7,9,22] twice. Requiring any continued activity admits all five. Requiring each initial participant to recur forces delay 22. The interaction is unchanged. A common record with opposed mandatory answers refutes covers. This is the F15 obstruction to deriving a unique obligation without a question.

[Return.obl](Return.obl) tests two stricter questions. Requiring all four originals to recur at some phase forces 830 delays, admits all five in 1,380 cases and is infeasible in 2,136. Requiring all four at every sufficiently late step forces 652, admits two or three delays in 16 cases, admits all five in 818 and is infeasible in 2,860. In a fixed terminal population inside the storage closure, containing the seeds is equivalent to containing their whole closure by leastness. For cycles the union need not itself be closed. We checked separately that on these 21,730 trajectories the union contains all seeds iff it equals the storage closure. This last equality is finite evidence.

Back on the old 18 representatives, the external 203 target yielded ten mandatory delays. Requiring the return of all four originals gives eleven. The new case is family 14, where the second seed restores the entire 65-state closure. Preserving every attainable original return gives thirteen, adding families 4 and 12. In both only three originals can recur. Every result here uses the same dynamics.

## From the outcome to the available observation

For a candidate, use the previous shape record. Fix that candidate first and minimize over permutations of the other three slots. Record the sorted block sizes of each seed and of J and both S outputs on each pair. Add the ordered third-contact bits and the output shapes from comparing S(i,j) with k, using the old convention for coincident operands. See [profiles.py](profiles.py). The integer IDs encode equal records only.

On the 17,384 pointed representatives the old saturation lemma gives the following.

| Record | Grants forced by saturation | Forbidden grants | Families with duplicate grants |
|---|---:|---:|---:|
| Seed and pair shapes | 3,829 | 858 | 1,076 |
| Add third-contact bits | 1,540 | 66 | 87 |
| Add third-contact shapes | 1,310 | 1 | 1 |
| Add candidate return at generation three | 1,306 | 0 | 0 |

The last obstruction in the third row occurs inside family 987, [4,11,104,127]. Both final candidates carry record 3296. Delay 104 returns only 4 and 11 in the long run. Delay 127 returns 4,11,127. Thus 104 is forbidden and 127 is mandatory.

A finite comparison of two possible continuations separates the candidates. Generations start with the original four at zero. Test whether candidate i appears in generation three under its own one-step delay. For 127 the path is

    S(4,104) = 115      S(11,127) = 181
    J(115,127) = 16     J(127,181) = 121
    S(16,121) = 127

The strict exclusion of producing parents is respected. For 104 no parent pair in generation two produces it. [Pulse.obl](Pulse.obl) computes all three steps on both alternatives, with the verified relational table compiled into the wiring. [Collision.obl](Collision.obl) checks the opposed pair. [Enact.obl](Enact.obl) checks the resulting host-synthesized local grant on the entire census. No zero-extra-bit decoder of this record can work. This one extra Boolean result suffices for the mandatory, forbidden and at-most-one contract. This is width after computing the observation, not evaluation cost.

The extra six grants occur in five infeasible cases and one all-free case. The rule does not diagnose feasibility. It does not choose either branch of the two ties. The counterfactual third step requires predictive computation or a separate trial. Simply waiting for generation three would miss the initial deadline. The saturation table was constructed on this census. Nothing establishes that the population carries that table, computes the counterfactual itself, or can break a tie without an additional operation.

## Reproduction

All code and new results are in this study. [census.py](census.py) enumerates all 90 choose 4 preparations under all 720 permutations, using the exact partition indexing in [rival.json](../generate-29199/rival.json). It checks all orbits sum to 2,555,190 and runs to a repeated state. [verify.py](verify.py) independently checks all 41,006 ordered distinct input pairs from the [previous native batches](../grounding-29199/wave.json) against connectivity on blocks and validates the masks and source receipts. Existing [rivals](../generate-29199/rivals.json) supply the earlier 18 examples only for comparison. New classification uses no archived wins. No library or frozen implementation was edited.

Run python3 on census.py, profiles.py, all.py, intrinsic.py, native.py, union.py, witness.py, verify.py and view.py in that order. Then node check.cjs and bash lean.sh. The programs use the interpreter path in [run.py](../grounding-29199/run.py). [Receipt set 1](runs.json) · [Set 2](union-runs.json) · [Pulse](pulse-run.json) · [Original selection lemma](../concordance-29199/Selection.lean). The six Lean results concern general implications. Interpreter runs, finite enumeration and hand arguments are separate layers of evidence.
