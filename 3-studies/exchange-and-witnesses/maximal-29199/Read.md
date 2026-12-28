# Selection without naming the participant

[Interactive calculation](index.html) · [Lean](Probe.lean) · [Axioms](lean.log) · [Native symmetry example](Twin.obl) · [Sharp depth example](Sharp.obl) · [Native receipts](native.json)

## Domain

Use the [previous strict interaction](../self-admit-29199/Read.md) on all 203 partitions of six points, generating the join and both reduced sides from distinct parents and removing either parent from that pair's outputs. D applies all pairs simultaneously. The initial preparation R is four distinct three-block partitions. At step zero the alternatives are D(R) and D(R) with one of the four seeds retained. A menu I is any nonempty subset of these five possibilities. A branch denotes a population, not an individual identity. All comparisons here use the same elapsed step. A product of Boolean presence readings is native change, the fold for union uses other(other(x,y),change(x,y)).

Let Pᵢ(t) be the population of branch i after t further updates. An action a is eventually greatest if from some step onward every offered population is included in Pₐ at the same step. This is exactly the positive representative criterion on aligned recurrent phases from the previous study. Equality preserves future observations from that step on. It does not repair an earlier observation or give permission to exceed an original single-delay budget.

## Why a fusion certificate works

Write M(t) for the union of Pᵢ(t). Pool at t and continue normally. At a later step n the resulting population is F(t,n) = D^(n−t) M(t). Monotonicity gives the entire chain

    Pᵢ(n) ⊆ M(n) ⊆ F(t+1,n) ⊆ F(t,n).

Indeed D of a union includes each successor. Apply the remaining updates. If F(t,n) equals any actual Pₐ(n), every inclusion above Pₐ(n) is an equality. Hence a is greatest forever after n, and any later pooling time up to n succeeds by n. No cycle or external phase is needed for that certificate. See Fusion.hit and Fusion.persist. Conversely an eventual greatest branch equals the union at some finite time, so a successful pooling time exists. This proves an exact equivalence for arbitrary monotone updates. It does not predict how early pooling can start.

For a clock-independent computation, retain the distinct inclusion-maximal populations, update each separately and delete strict subsets and duplicates after each update. Never combine parents from different populations. Every discarded population has a retained superset. Monotonicity pushes that fact forward indefinitely. One remaining population certifies a greatest member at that moment. A repeated nonsingleton family certifies that it will never reach one under this autonomous update. Equal populations may have multiple origins. This algorithm produces states without picking a name. To answer historical questions retain the origins separately.

The maximal family is the unique smallest subfamily of distinct actual states answering all existential monotone questions at the current step and afterward. To prove necessity for each maximal P ask whether every member of P is present jointly. Any retained actual state answering yes contains P and therefore equals it. Sufficiency follows from monotonicity. See Fusion.essential and Fusion.prune. The bound counts actual population representatives. It is not a universal bit lower bound for arbitrary encodings. Negative questions can require deleted cases.

## Exact finite law

In this domain F(3,10) equals Pₐ(10) precisely for the eventually greatest actions a. Pooling after three updates needs no prior knowledge of a. Reject a single population interpretation when there is no match. For all 4,346 representatives and 31 nonempty menus, 121,078 have a greatest branch and 13,648 do not. Counts are per relabeling representative and menu, without orbit weighting or a second reduction by menu symmetries. For feasible menus, pooling at steps zero, one and two fails in 17,388, 7,322 and 180 respectively. Depth three passes all. The fixed bounds concern this pooling algorithm.

[Independent calculation](independent.py) reconstructs the partition table by connectivity, uses integer bitsets, checks D²P(11)=P(11) for every individual run and evaluates the set of greatest branches at step 11. That set is exact since recurrence and monotonicity prevent a strict containment change thereafter. It compares this mask to equality with the pooled run at steps 10 and 11. A match from step 10 persists. The first match after pooling takes 0,1,2,3,4,5,6,7 further updates in 96,930, 11,876, 9,046, 2,490, 536, 112, 30, 58 feasible menus respectively. [Raw counts](independent.log). The other computation [follows trajectories to repetition](subsets.py) with the previous native relation and determines the earlier failures. [Results](subsets.log).

The family [4,11,40,104] with the full menu forces delay 40 under the original contract. Pooling after two updates gives 14 types at step 10 instead of 13. This extra type persists every second step. Pooling after three produces 15 types at step 3 while the greatest branch has 13. At step 4 both populations agree. Intermediate states can therefore be spurious. For [4,28,104,161] with only no delay and delay 28 offered, equality to the first listed greatest branch is reached at step 10. [Witness data](witness.json).

No uniform bound follows from strict pair generation alone. For any d take three background types that reproduce their third member in pairs. From a fixed background type and xᵢ emit xᵢ₊₁ for i below d, and likewise for y. Let x_d and y_d together emit z. With the background type, z emits w and w emits z. All unlisted pairs emit nothing. Offer the background with either x₀ or y₀. Both histories die down to the same background. Pool at any step through d and the mixed pair eventually creates a permanent alternation. Pool at d+1 and it cannot. These rules obey strict parent exclusion but differ from the partition table. This countermodel isolates what is special about the finite result.

## Symmetry and the remaining alternatives

For the full five-action menu, the counts with 1,2,3,4 distinct maximal recurrent populations are 3204,715,340,87. In the last three groups the 2798 individual maximal populations all have a productive pair absent in every other distinct offered state, in each phase. Thus even restricting the questions to individual productive encounters forces the same lower bound there. [Witnesses](private.json) give the representative indices, exclusive types and exclusive productive pair at each of two consecutive recurrent steps. One phase has 107 instances where no exclusive individual type exists although an exclusive pair does.

Of the 3204 single-state cases, 1329 have one greatest action, 157 have two or three and 1718 have all five. In 35 cases the stabilizer of the starting family fixes no winning action. A deterministic equivariant choice must be fixed by every symmetry of its input, so none can implement the original individual choice there. In [4,7,17,56] a symmetry exchanges 7 and 17, the two winners. The branch states become equal even though neither name can be chosen invariantly. [Symmetry enumeration](study.py) uses all 720 point permutations. [Meet and union tests](meet.py) show only 11 of the 35 admit a symmetry-invariant subset of seeds to retain simultaneously at step zero that reaches the target. Pooling at three succeeds for all 35 under the expanded computation.

## Reproduction and limits

Run python3 on study.py, meet.py, private.py, depth.py, join.py, subsets.py, independent.py, native.py and view.py from this directory. Run node check.cjs and bash ../force-return-29199/lean.sh with tmp present. The viewer checks were numerical on eight representative cases and all menus. Both native examples unroll 10 updates for all 31 menus and compare the five branch equality bits against actual population union at step 10. Pinned relation wiring and host-generated programs are explicit. The full census is computational, the general implications are Lean proofs. [Previous dictionary and all definitions](../grounding-29199/definitions.md). The same frozen orbit list is shared across census implementations. No universal depth bound, physical enactment or literature priority is asserted.

## Direct check without a clock

[clockless.py](clockless.py) implements the maximal-family update and stops solely on a singleton or recurrence of the family. It agrees with the independent existence test for every menu. The [stopping counts](clockless.log) show that a representative state appears by update seven in all feasible menus. A repeated nonsingleton family appears by update thirteen in all infeasible menus. A representative can be realized before the last eventual tie is resolved. This algorithm never pools unlike states. It uses an external record of visited families to detect a negative answer.
