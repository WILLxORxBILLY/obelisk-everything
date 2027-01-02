# Does persistence decide where a mixed write can land?

The same persistent registers support two different answers. They admit an odd exchange if both sides can receive writes. Restrict destinations to one field and, with two registers on the target side and a preset sequence, even the nonidentity rotations disappear.

## What is held fixed

Use the [visible law and loop tests](../../obelisk-v7/research/v7/return-action/WithoutRenaming.md) and the [strict mixed instruction](../../obelisk-v7/research/v7/delta-20261217/01a266ca/restored/PROOF.md). This grants the calibrated four-label table already. Two fields alone do not specify that table, the number of registers or a clock.

A register holds a visible label v and two bits i,j. These bits are the identity and cyclic comparisons in the [routed history](../../obelisk-v7/research/v7/routed-history/README.md) model. This is a concrete example of persistent memory. Using it as a witness does not assume that all memories have this form.

For inputs from different fields set t = F(left,right) using visible labels. A distinct destination undergoes

    (v,i,j) ↦ (v + t, i + χ(v,t), j + χ(v,R(t))).

Here + is XOR, χ tests for distinct active labels and R cycles A,B,C. All other registers stay fixed. This rule uses only the old destination and the mixed result. Each write has fourth power identity. At every start each active repeat, triangle and alternating four-step loop changes the state, and exchanging two distinct active letters changes the result. A triangle also differs from an immediate repeat. See persistent in [Persistent.lean](Persistent.lean). The repeat increment is (0,1) in the hidden bits for every active letter, so testing the triangle against the repeat of its first letter suffices.

This is finite persistence. Keeping an immutable chronological log of every operation would be a different requirement. There is no external log, adaptive measurement or borrowed clock in this model. The instruction sequence is prescribed.

## Why the permission cannot be inferred

Take x,r on the left, d,y on the right, with y read-only. In one device allow all four writes to x,r and both writes to d. In the other allow only the four writes to x,r. Both devices can apply every possible mixed label to an occupied left destination. They have identical state spaces, mixed table, single-register dynamics and return tests. Deleting the two instructions to d changes none of those laws. Conversely adding them gives d the very same persistent action. If a separate axiom guarantees writes into *each* field from arbitrary mixed pairs, it already grants the extra access in this example.

More generally, tests on the result of an allowed write cannot guarantee that another wire is addressable. Any subset of the six instructions preserves the local update law. This argument concerns local persistence, with no independent premise about access or controllability.

## Both sides writable

The 414-write visible solution leaves borrowed history changed on 153 of 256 visible inputs under this update. The [new program](pure.word) prepends 1,196 writes whose composite is identity on visible labels. The prefix offsets precisely the hidden changes of the old program. On arbitrary full inputs the result is

    ((x,a),(r,b),(d,c),(y,e)) ↦ ((S_y(x),a),(r,b),(d,c),(y,e)).

Here a,b,c,e are arbitrary pairs of bits. S_0 is identity, and for active y the other two active labels exchange. All four pairs of hidden bits are exactly preserved. The target undergoes a composite route, not necessarily the single persistent push with the same visible endpoint.

The [synthesis](lift.py) tracks each word by a visible permutation and six binary increments per input. Visible identity loops add their increments by XOR. Short words raised to their visible orders supply loops. Conjugating a loop by a write and its inverse gives more loops, with three positive writes implementing the inverse. Binary elimination selects a combination that cancels the visible program's hidden increments. No shortest-length claim is made.

The Lean certificate evaluates the actual program on all 256 visible starts with zero offsets, then commutes arbitrary offsets through each instruction by induction. This covers all 65,536 full starts. The [Python replay](persistent.py) independently checks the table and the embedded word.

## Only one side writable

If only right destinations are permitted, x cannot move. For left destinations alone, oneSide in Persistent.lean also gives a single input defeating even adaptive choices of the four instructions for S_A. With y=A, d=0, x=B, r=0, the left visible labels remain in {0,B} and {0,C} respectively.

There is a stronger restriction for a fixed sequence. [OneWay.lean](OneWay.lean) gives each write any prescribed right input, even one freshly supplied at each step. For two runs (x,r) and (u,v), the quantity

    F(F(x,A),v) + F(F(u,A),r)

is invariant under the same left write in both runs. Compare (x,0) with (0,A). The quantity starts at x. If every input ends at (f(x),r), it ends at f(x). Hence f is identity. This uses exactly two left registers. Hidden bits do not affect the proof because the sources read visible labels only.

So the simple direction restriction cannot explain the three even routes. A candidate explanation must actually build a nontrivial cycle with resources restored and exclude transpositions under composition. Allowing a path to alternate fields without saying which other registers may feed back into it leaves the counterexample available.

## Replay

Run `sh persistent.sh` in this folder. The optional `python3 lift.py` regenerates pure.word from odd.word. The [earlier recovery proofs](Proof.lean) concern the downstream delayed-comparison task. No new memory minimum is used here.
