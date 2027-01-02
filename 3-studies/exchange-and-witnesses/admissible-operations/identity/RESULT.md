# Can the same charge act twice?

The claim that a legal exchange necessarily changes both charges, or prevents reuse of the actor, is refuted. A stronger description of a participant gives a positive result. In a simultaneous independent frame, a participant carries a vector and has a unique linear coordinate functional. An exchange changes the target's vector and the actor's functional. This holds without any rule about what happens next.

## The two-sided update

Assume a population of independent binary charge vectors v_i. Work on their span. Every charge z in that span has a unique expansion in this basis. Write λ_i(z) for its coefficient at position i. Equivalently, λ_i is the linear test which is one on v_i and zero on all other participants. Independence is supplied by the eight starting basis vectors and preserved by reversible column addition. The construction requires a frame, and the functional is canonical only on its span.

Suppose B(v_a,v_b)=1 and a acts on b. All sums below are modulo two.

| Participant | Vector after | Coordinate functional after |
|---|---|---|
| Actor a | v_a | λ_a + λ_b |
| Target b | v_b + v_a | λ_b |
| Others i | v_i | λ_i |

Test the proposed functionals against the updated vectors. The new actor functional is still one on the actor, and its two ones on the new target cancel. It still vanishes everywhere else. The target functional still picks out the target. Uniqueness follows by linearity on the span. The old target v_b witnesses the change in λ_a from zero to one. All intervening exchanges by other actors preserve that new λ_a because it vanishes on those actors. Thus if a acts again before receiving any exchange, its vector is unchanged but its coordinate functional is necessarily different from the one just before its previous use. This is a general statement about coordinates in a common vector space.

This test is derived, with no need for a stored history in the mathematical construction. Its physical accessibility is a separate question. Moving all probes along with the basis gives λ_i(v_j)=δ_ij at every stage. To observe a change in a functional one needs a common argument. If B restricted to the span is nondegenerate each functional can be represented by comparison with a unique vector in that span. Such a vector need not be present. In the chosen example the restricted form is degenerate and the relevant functional has no such representative even in the span.

## Three observable meanings of identity

* The direct comparisons of the actor never change during its own action. Only b changes, and B(v_a,v_b+v_a)=B(v_a,v_b). A positive pair by itself is already a two-position counterexample to compulsory change of both vectors. The inverse repeats the same action.
* The actor's possible effects change whenever it has another neighbor. Among its positive neighbors, acting on b flips exactly the links between b and all other neighbors. For every available target, at least one answer to “which links would acting here open?” therefore changes, with positions aligned. If the actor has just one neighbor the whole graph is unchanged. A fixed actor acting alone restores this table exactly when every neighbor was targeted with the same parity, since each pair flips once per endpoint use.
* Whole relational identity can be taken as the comparison graph up to relabeling with a designated participant. It can change and later recur. An isomorphism preserving the actor and target at once is even possible across a single nonsilent step. In a four-position star with center a, attach one additional edge b–c between leaves. Acting on b toggles b–c off and b–d on. Interchanging c and d identifies both rooted graphs, fixing a and b. The star plus one edge has a nondegenerate binary adjacency matrix, as expansion along the leaf d shows.

## A stronger fresh-contact counterexample

Use the original eight independent charges and the same B as in [the prior study](../self-supply/RESULT.md). Insert four exchanges after the first two steps of the old comparison lap and then resume that lap. The first eight steps of the resulting block are

    0→1   1→2   2→3   6→3   0→3   1→3   2→3   3→6

The 28-step block restores the graph. Six blocks restore the exact ordered vector list. Every one of the 168 actions is legal and opens the contact used immediately afterward, including at the join. Each participant acts and receives. The changed participant is targeted again 24 times. Those fresh contacts run in the opposite orientation to forward handoff. Repeated triples are allowed.

Every step changes even the unlabeled graph. Count all three-edge walks, allowing revisits, by summing deg(i)deg(j) over ordered positive edges i,j. It is invariant under every renaming. The count changes across every step. Therefore both rooted identities change at every step, as do those of all bystanders under this global definition. The first block repeats at the graph level, so checking its 28 inequalities suffices.

| Immediately before | Charges at positions 0 through 7 | Actor's coordinate mask | Walks | Action after 2→3 |
|---|---|---:|---:|---|
| Step 3 | 1,3,7,8,16,32,64,128 | 4 | 444 | 6→3 |
| Step 7 | 1,3,7,77,16,32,64,128 | 12 | 444 | 3→6 |

Position 2 carries 7 throughout. The walk counts from immediately before step 3 through immediately before step 7 are 444,456,646,512,444. The whole labeled comparison graph returns exactly. Position 3 has changed by 8 XOR 77 = 69, a vector silent to every basis probe. Hence the two states give identical comparisons against every vector in the span. Every common sequence of native on-position actions also gives the same comparison transcript by induction on the graph update. Yet the old reference 8 evaluates to zero under mask 4 and one under mask 12. At step 3 the functional at position 2 takes value one on 69. No comparison with any vector in the span can do this.

[Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean) gives the exact bound for predicting the listed continuation on these two occurrences. The map from all basis comparison profiles to the prescribed next direction fails. A refinement suffices exactly if it separates the two occurrences. One bit attains the bound, the lowest raw coordinate bit at position 3. Decode zero as 6→3 and one as 3→6. That bit is outside the comparison record. This is a prediction bound on a specified trajectory, not a physical law choosing that trajectory.

## Proof audit and reproduction

Self-review of the no-reuse implication from [the preceding report](../self-supply/RESULT.md), SHA-256 fb5d47139624800f516361dd5d37069b89a686e83b5813595cc50ded1c9aa467. The binary exchange and freshness assumptions are conventions. The inference from changed relational identity to no further action by that charge fails on the explicit trajectory. The prior conditional implication from no repeated use to forward handoff retains its stated renewal and finiteness assumptions. The guarded TwoSides.both_change concerns two detours in a fixed palette and does not imply a two-vector change. No external result is needed.

[Probe.lean](Probe.lean) checks the action, direct row identity, full return, comparison recurrence, three-walk test and recovery claims. [Dual.lean](Dual.lean) proves the coordinate update, persistence and uniqueness on separating frames and checks all 256 internal probes. The basis argument, extension by linearity, and graph-invariant interpretation are written deductions. Run bash check.sh here under Lean 4.36.0. It also rechecks the earlier Supply proofs. The guarded crossing result enters through Supply.opening and Supply.onset.

Run python3 -B replay.py and python3 -B coframe.py. [Native output](receipt.json) checks the [comparison request](request.json) with SHA-256 70ec3c10ee2e26fdd1e3558a8ec832da442b23a4eb4a22c9213f413134faadd1. The [trace](trace.json) records each state. The [reuse checks](summary.json) and [coordinate replay](coframe.py) are separate computations. The latter verifies independence by all 256 combinations in each state, and checks all 24 second uses. The earlier Onset controls reproduced onset.log.
