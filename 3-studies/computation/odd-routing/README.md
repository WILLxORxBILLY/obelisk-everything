# An odd exchange with all borrowed registers restored

[Follow-up on persistent registers and write permissions](Permissions.md). The 414 writes below restore visible registers. The follow-up restores hidden histories as well.

The two fields admit a wiring in which an observer exchanges B and C on the original wire and returns every borrowed value. Thus evenness needs an additional restriction on what the observer can do.

## What the observer uses

Use the mixed table and strict instructions of [Control from coupling](../../obelisk-v7/research/v7/delta-20261217/01a266ca/restored/PROOF.md). The labels 0,A,B,C are 0,1,2,3 with bitwise XOR. The table F is zero on idle input, returns the common name on a match, and returns the third name on active disagreement. The observer can sequence reversible writes. Each adds F of one left and one right register into a distinct third register by XOR. Left holds x,r and right holds y,d. Control y is read-only. These routing permissions are part of the countermodel. The underlying table by itself does not specify a device.

The fixed [word](odd.word) uses destination first. Its 414 writes give

    (x,r,d,y) ↦ (S_y(x),r,d,y).

For y=0 this is the identity. For active y it fixes zero and y and exchanges the remaining two labels. No test, prepared scratch, names in the program, or change of field assignment is needed. The earlier 345-write program also changed r on an active match. That change would violate the borrowing condition here.

The synthesis adapts the earlier compiler's paired three-cycles. At y=A, simultaneous exchange of B and C pairs the 54 states with (x,r) nonzero and at least one B or C among x,r,d. On the 27 pairs the desired map exchanges six pairs of pairs and flips four individual pairs internally. Two internal flips can be made together with two paired three-cycles, as can two exchanges. The compiler cancels adjacent identical writes. The kernel checks the resulting word independently for all controls. The length is an upper bound.

Two borrowed registers are necessary for this operation in this instruction set. With only r, at x=B,r=0,y=A the only reachable (x,r) are (B,0),(0,C),(B,C). With only d there is no legal write to x. This also excludes any protocol choosing among these writes adaptively on that input. The proof concerns the exchange on the original wire with the program read-only.

## What this changes for delayed comparison

Use the [routed history](../../obelisk-v7/research/v7/routed-history/README.md) task. Before adding an incoming letter to the running XOR, compare the running XOR with the routed letter and accumulate one parity bit for distinct active labels. The exchange can be undone immediately after comparison. Access to a control value and to the comparison itself are separate permissions.

With control A, histories AA and BB agree on the total and every even comparison. Their odd answers differ because A stays A while B becomes C. By Obelisk.recovery_iff_constant_on_fibres the old record cannot decode the enlarged task.

For each of the 16 even records, the witness family in Proof.lean realizes all four choices of the A and B odd answers independently. Thus by Obelisk.recovery_iff_constant_on_fibres any sufficient reading separates 32 witnesses for one extra question and 64 for the full menu. Conversely the third parity in each family is the XOR of the first two. The same recovery criterion gives exact encodings with 4, 5 and 6 bits respectively. The word representation in Lean stores the latest letter first.

The 16-record quaternion history remains the answer for the even menu. Requiring the output to return to the same side and all scratch to return exactly cannot select that menu. A physical explanation would need to constrain intermediate access, for example by specifying which fields can receive the result of a mixed write.

## Reproduction

Run `sh check.sh` here. It reads the existing v7 Recovery object, runs an independent Python replay and checks Proof.lean with Lean 4.36.0. The printed axioms are in verify.txt. The optional `python3 synth.py` regenerates odd.word. The checker compares this file to the literal Lean sequence. No build or change to v7 is needed.

[Which executable transports respect composition?](Composition.md)

[Arbitrary memories, cyclic transport and reusable composition](Arbitrary.md)

[Exchanging field roles and the minimum reusable history](Roles.md)

[Local tests for direct and composed inputs](Local.md)

[Can one pair alone retain the distinction?](Privilege.md)

[Who chooses the second encounter?](Emergence.md)
