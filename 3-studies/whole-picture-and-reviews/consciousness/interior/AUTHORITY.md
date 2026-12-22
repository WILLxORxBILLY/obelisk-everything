# When a record can still speak

[Earlier attribution](ATTRIBUTION.md) · [Lean proofs](Authority.lean) · [Native checks](authority.py) · [Full replay](authority-full.log)

## Operational question

Keep a one-site record r fixed. Assume it was used to resolve the last tied input. Call it influential on a new input t exactly when supplying it changes the response relative to Protection.update(t). This is an intervention on use, with content held constant. A decisive input never depends on that record. The result is about the next use of this particular record. No credit assignment across a collection of unrelated records is assumed.

## A connection with no reward signal

Write b for the self answer of the orientation produced by memory, c for the corresponding answer supplied by evidence. Renewal.side sends the earlier oriented view (b,1+b) to

    v = (1+c,b).

The existing turn about x+y swaps the answers in v. Its change in the self comparison is therefore

    d = v₁ + v₂ = 1 + c + b   over the binary field.

Equivalently, since v₂ is the earlier self answer, this same change signal is available by comparing the self answer immediately before and after verification. The implementation tested here uses the joint turn. It retains the centres identified at contact through that turn. The earlier anonymous selector can reidentify both after verification in only 144 of the 288 orderings. The change in the local edge pattern provides an alternative readout (see Attribution.local_repeat).

Supply d times r as the ordinary memory input of TraceResponse.answer. This is the added physical assumption. Only the motion in the verification channel drives the indicated comparison. There is no computed verdict, reward, penalty, weight update or preferred absolute orientation in this transmission. This coupling is a construction. Dependence on the prior perspective alone does not imply it.

For every nonempty single-site record and every future input,

    future response differs from the memory-free response
        iff b=c and the new input is tied.

This is Authority.effect. Authority.mediated additionally fixes the previous use of memory and ties the result to agreement with the expected phase. The evidence must track the same condition. A misleading signal suppresses a good memory as readily as a bad one. If the prior answer did not use this memory, applying the channel anyway would attribute an unrelated outcome to it.

## Controlled intervention

Hold the first-site record and the earlier and later all-zero questions fixed. The prior answer is 01,01. A verifying 01 leaves 10 locally, which moves under the joint turn. The next reply is 01,01. A verifying 10 leaves 00 locally, which stays still. The next reply is 00,00, the unresolved vote. The stored site has not changed.

Directly by Obelisk.recovery_iff_constant_on_fibres, retaining only that fixed site merges these verification histories despite their different future replies. Exactly two supplementary labels recover the reply on this pair (influence_min). The movement already supplies this distinction. No extra initialized bit is required if the verification arrangement is still accessible.

## What selects the direction?

Any nonconstant binary channel of the two local answers invariant under reversing both polarities is d or 1+d (polarity). The proof uses only two orbits, equal and unequal. Requiring zero transmission at 00 selects d. A channel driven by stillness has the opposite effect. A permanent connection transmits regardless of verification. Hence the direction follows from transmission by motion and is not forced by symmetry alone.

Repeated joint turns preserve d (stable). Repeating the complete reciprocal encounter instead can reopen the channel immediately after failure (reopen). An always available trace, a temporarily silent trace and an erased trace have different operational consequences. This construction supplies reversible modulation of use, without demonstrating indefinite learning, an improvement in average accuracy, or felt valence.
