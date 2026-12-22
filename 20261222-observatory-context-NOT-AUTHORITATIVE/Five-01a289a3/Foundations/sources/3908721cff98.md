# Which distinction was actually reached?

17 December 2026 · [Lean](Reach.lean) · [Log](lean.log) · [Finite test](trace.py) · [Results](trace.log) · [Session screen](screen.log)

## Scope of review

The [screen](screen.py) covered 672 local segments, 642 active and 30 archived, including 331 compressed. All 664 indexed thread IDs had a file. Eight first headers differed from file IDs. One separate embedded transcript with 23 items had no standard header and was screened as embedded text. The scan matches message text, including inherited material. The recent filter selected 34 distinct latest matching answers from December 16 UTC onward at the last pass. These counts describe search coverage, not independent results. The focused comparison below uses live files. Only the local proof chain was recompiled.

* [Otherness](../otherness/README.md) constructs the least extension closed under disagreement on positive pairs. [Completeness](../../Otherness-Actuality/Completeness/README.md) asks about the entire binary span, including silent pairs. A triangle of nonzero rows is already positively closed but omits zero. No contradiction.
* [Participation](../../location-completion/participation.md) tests existing representatives. [Onset](../../admissible-operations/Onset.md) adds directed updates and distinguishes permission from compulsion. [Anonymous selection](../../anonymous-continuation/README.md) asks whether a specified successor can even be located.
* [Reconstruction](../../participation-trace/reconstruction/README.md) uses alternative continuations with reusable directed handles. [Missing contact](../../encounter-bridge/Compass.md) loses the previous event at a common endpoint. [Relationship changes](../../origin-survival/synthesis/Genuine.md) distinguish changes of the two participants from a change of their relation. These are different records and targets.

## Every generated profile can appear while the comparison table returns

Fix a finite symmetric silent-diagonal table with separated rows. Use its [least positive completion](../otherness/Otherness.lean) as a mathematical coordinate space. Start with the original positions only. A slot holds a profile relative to the original frame. On any currently positive directed pair i→j, replace j by the disagreement of i and j. This is a supplied law. Pairwise comparisons change exactly as in [the graph turn](../../participation-trace/reconstruction/Reconstruction.lean#L24) by evaluating the new row at each unchanged slot. No added slots, resets or copies. We allow intermediate duplicate profiles and continued access to the same slots. No active handle is restricted to the initial graph.

[Reach.reach](Reach.lean#L81) proves that every profile of the least completion occurs at some slot after a legal sequence whose final labeled comparison table equals the initial table. Conversely every write stays in that completion by construction. This is individual reachability, with no claim of simultaneous storage.

1. A carrier of a can act on each current neighbor once. Its incident comparisons never change during this sweep. The resulting transformation F applies the same turn about a to every slot, preserving all comparisons.
2. If a was obtained by a path P, follow P, sweep, then retrace P in reverse order on the transformed slots. Equivariance makes each reverse step legal. This realizes F on the starting configuration.
3. To obtain the disagreement of positive a,b, follow this construction by the transformed path to b. The result contains F(b) and restores every original comparison if the path to b did. Induct on generated expressions. Backtracking allows any finite list of visits in one planned run.

By Obelisk.recovery_iff_constant_on_fibres, the restored graph cannot recover the carrier's original-frame profile when the new profile was absent initially. [Reach.invisible](Reach.lean#L108) proves a supplement works on the two chosen endpoints exactly when its values differ. One bit suffices on that pair. A change relative to an initial frame may be physically unobservable to a system with only simultaneous comparisons.

## Even every intermediate table can fail

The following arguments are written proofs. [trace.py](trace.py) checks the construction on all 33,861 labeled simple graphs with an edge on two through six vertices. They are separate from the Lean endpoint result.

Give the reader a known start, every labeled table after every single write, and the number of writes. Hide the ordered contacts. Target the slot profiles in the starting frame. For every finite graph with an edge there are two legal histories with identical records and different targets.

If maximum degree is one, either direction on a single edge leaves the graph unchanged and changes a different slot. Otherwise pick a vertex a of degree d ≥ 2. Keep two neighbors x and z. For each other neighbor y, if x and y are not adjacent, first use a→x to make them adjacent. Next use x→y. This removes exactly y from the neighborhood of a. Neither retained neighbor is lost. After at most 2(d−2) steps a has exactly the two neighbors x,z.

Now a→x and a→z both toggle exactly the edge x–z. Their visible changes are identical even if the actor is reported. Only the first changes the profile in slot x, since a is nonzero. Repeating the chosen move undoes it, so even the entire subsequent table sequence can coincide while the intermediate profiles differed. By Obelisk.recovery_iff_constant_on_fibres the table history fails for that target. On this pair exactly one extra bit is necessary and sufficient, distinguishing the two recipients. This is an existence result for unrestricted legal histories. It allows different directed actions when the visible state is identical.

## Exact missing information for a full trajectory

With known initial profiles and one legal directed write per recorded step, the recipient sequence is sufficient. Given recipient j, compare consecutive tables along row j. Away from j their disagreement gives the actor's current row. At j the actor's entry is one by legality. The current slots still separate all completion profiles. Indeed their evaluations on any profile transform by an invertible operation adding coordinate i to j, starting with all original evaluations. Thus any actor slots matching the reconstructed row carry the same profile. The write is determined, and induction recovers all slot profiles.

Conversely each step changes exactly one slot profile, so the full profile trajectory determines every recipient. Directly by Obelisk.recovery_iff_constant_on_fibres, for any supplementary record, the table trajectory plus that record recovers the complete profile trajectory iff it recovers the recipient sequence. This is equivalence of information relative to the given tables. It is not a uniform one-bit bound, a necessary record for the final state alone, or an identification of the actor slot among duplicates.

## Next experiment

Require the encounter itself to leave a recipient distinction readable through the same allowed comparisons before the next step. Freeze what persists across the step. Any mark computed solely from the common table history fails by the fork above. Test a continuing local role or auxiliary participant under the same write law. Charge its initial asymmetry, require its effect to survive the two-neighbor fork, and distinguish a readable current recipient from a permanent log. A different branch should test whether initial-frame profiles related by global comparison symmetries are physically different targets at all.

Replay with bash replay.sh here. The separate session scan reads live history and counts will drift.
