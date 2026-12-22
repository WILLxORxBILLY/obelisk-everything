# Can an interaction tell whether a participant is forming?

[Interactive replay](Birth.html) · [Two writes](Move.lean#L14) · [Nine-write preparation](Opening.lean#L67) · [Reversible use](Relay.lean#L13) · [Exact checks](checks.txt)

**A newly formed participant can make its source vacant by interacting back with it. An existing participant given the same two writes cannot.** The effect occurs through the mixed interaction itself. It needs no separately supplied availability bit.

In this study, formation means a change from visible zero to an active value at an existing site. No new degrees of freedom are created. Sites may retain arbitrary hidden values while visibly vacant. The boundary has no access to those hidden values when choosing a command.

## The local identity

Use the [mixed interaction](../../../obelisk-v7/core/Obelisk/Readings/MixedWrites.lean) and [register law](../vacancy/Separate.lean#L16). An active label is A, B or C. A vacant source gives command zero, equal active inputs give that label, and distinct active inputs give the third. The destination combines its old visible value with the command by XOR. Four identical commands restore the whole register.

Let w and a be on one field and let b be active on the other. For fixed active b, the map T(x) = F(x,b) interchanges two of the three labels, fixes b and fixes zero. It is linear under XOR and squares to the identity. Perform two ordinary writes, reading the current sources each time.

    w′ = w XOR T(a)
    a′ = a XOR T(w′) = T(w)

When a is active, the first write creates a participant exactly when w was vacant. In that case the participant's first interaction back retires a. When w was occupied the return command leaves a active. Thus **a′ is vacant if and only if w was vacant**. The meeting itself transfers availability. The same criterion is visible after the first write as w′ = F(a,b), provided the incident sources are known and unchanged. [First read](Origin.lean#L10) and [physical transfer](Move.lean#L14) are kernel-checked for all hidden values.

A third write into w using a′ and b gives w″ = T(a). The two same-field sites have exchanged occupancy, with the visible labels transformed by T. If b was absent, all three visible commands are zero. Do this once on each field using the fixed six-write sequence in [Move](Move.lean#L38). Whichever field contains the only vacancy necessarily has a live opposite control. The vacancy moves to the other site of its own field. The other field stays full at the end of the sequence. Intermediate occupancies may differ.

The [iteration theorem](Move.lean#L54) supports any number of these moves followed by full return. Independently, for each of the two concrete register laws, [exhaustion](motion.py) over all 108 one-vacancy boards and all 256 hidden assignments found only periods four and eight. Eight repetitions of the same six writes return every such full microscopic state. The period calculation is specific to those laws.

## Getting the first vacancy from a fully occupied board

Take four initially occupied registers, a,b opposite c,d. Give every hidden value its arbitrary initial setting. In the table, dac means that d receives F(a,c). No step tests an occupancy, queries a prospective destination, or selects a wire from the data.

    dac  abc  cad  abc  dac  abc  cad  dac  bac

[OneVacancy](Opening.lean#L67) proves that exactly one of the four registers is now visibly vacant. The sequence is reversible on the complete register values. Across the 81 full visible inputs, a,b,c,d are vacant respectively 27,18,18,18 times.

The input-dependent location is necessary. Here is a counting argument. Of 81 full visible inputs, 78 contain at least two labels. A serial mixed write has a visible inverse and preserves diversity in both directions since a board using one active label can never generate another. For each specified vacancy there are 27 assignments of the other three sites, of which only 24 are diverse. Restricting the vacancy to any three sites leaves at most 72 diverse outputs for 78 inputs. This argument even permits arbitrary input-dependent routing if the output must still determine the input, all hidden values are admissible and there is no other record. Both counts acquire the same factor of 256.

[Shortest.py](shortest.py) confirms nine is minimal among fixed serial sequences on these four registers. The test enumerates the 225 visible boards with both fields active. Each of the eight wires permutes that set and is its own visible inverse. Split a sequence into two parts and ask whether the image of all full inputs under the prefix is contained in the inverse image of the goal under the suffix. Searching both halves through length five covers every sequence of length at most ten. The 1+3 split instead exhausts its entire orbit of 1,792 input sets without a solution. On 2+1 the full states with b ≠ F(a,c) remain full and unmatched under both possible writes, by [threeClosed](Local.lean#L73). With only two sites no third destination exists.

## Using the new participant without locating it

A fifth, already occupied participant y can receive a command. Its initial register need not be prepared or read. Visit all four candidate sites in the same fixed order. At a particular visit let w be the candidate, a its same-field neighbor, and b,c the other two sites. Each visit uses eight ordinary writes.

1. Issue F(w,c) three times to y, thereby applying the inverse of the old reading.
2. Issue F(a,b) to w.
3. Issue F(w,c) once to y using the updated w.
4. Issue F(a,b) three more times to w to restore it exactly.

If w was occupied, one of a,b,c must have been vacant. Either the visible candidate is unchanged or both readings at y are zero. In either case the receiver gets four identical commands in total and returns exactly. A nonwinning visit can produce transient changes. If w was vacant, a,b,c are active. The candidate is formed, and its interaction with c changes y. This is the only visit with a net effect. [Silent branches](Transfer.lean#L18) and [selection](Transfer.lean#L79) hold even if a zero command affects the hidden register.

For example, start A B opposite A C with receiver B. The nine writes yield B B opposite 0 A. The vacant site forms C from B and A. It then meets B to issue A to the receiver, taking B to C. The candidate is released and the four original registers are restored, hidden values included.

The whole send takes 9 + 32 + 27 = 68 positive writes. The [reverse procedure](Relay.lean#L51) takes another 68 to return y as well. The receiver is used to demonstrate a consequence of formation. Creation and transport of the vacancy use only four sites. This does not yet compile the [previous supply network](../local-return/README.md) without its extra banks.

## What if the order is not supplied?

The fixed sequence trades an initial vacancy for specified contacts in a specified order. A second construction drops the order and uses an explicit rule on a four-site neighborhood. While the board is full, permit any write that cancels its destination if one exists. If none exists, permit any write. Stop when a vacancy appears. One enabled write fires at a time. No field, label or site has priority. Every execution creates one vacancy in at most two steps. The [rank proof](Local.lean#L29) covers every enabled choice. It supplies no inverse schedule for the nondeterministic choice.

A memoryless rule seeing only its own three active participants, invariant under field exchange, site renaming and active label renaming, cannot guarantee that outcome on every serial execution without a fairness premise. On A A opposite B B it must allow the pattern where the target equals its same-field source. On A B opposite A B it must allow either equal parents or a target equal to the opposite source. The former allows a repeated flip under equal parents. The latter and the first mandatory pattern allow a repeated flip under different parents. Both are full-board loops. [Obstruction](Local.lean#L61) supplies the witnesses.

The fourth-site rule assumes serial firings. On A A opposite A A, two permitted retirements reading the old state together can empty an entire field. The rule alone gives no arbitration for this case.

## What survives after the event?

An incident triple gives a test at the moment of formation. Recovering the identity of the latest arrival from a later board alone is a different task. Start with four visible A labels and arbitrary hidden values. Choose any one site. Four identical writes with command A take that site through 0,A,0,A and return its hidden value. Its last step is a birth. The other three participants never left. All four choices produce the same complete endpoint, at the same length from the same initial state. Any common future test of that endpoint also agrees.

[Provenance](Origin.lean#L37) proves that every adequate refinement separates all four histories and retaining the destination attains the minimum of four values, or two bits. [Binary](Origin.lean#L54) proves that one bit suffices and is necessary for a designated site on this family. Both proofs apply Obelisk.recovery_iff_constant_on_fibres directly. These are retrospective costs. The two-write transfer needs no history record.

## Verification

Run `sh replay.sh` in this folder. [Probe](Probe.lean) audits 31 new theorems plus recovery with Lean 4.36.0, one job, warnings as errors and the three standard axioms permitted. [Axiom report](proof.log) and [prior controls](old.log) are separate from the live registry. The exact [register checks](runcheck.py) cover both laws, every hidden assignment on the four initial sites and every receiver value in separate sweeps. [Native and local receipts](history.json) check both history tasks. The [viewer test](birth.cjs) checks 486 combinations and exercises every slider position using a DOM stub.
