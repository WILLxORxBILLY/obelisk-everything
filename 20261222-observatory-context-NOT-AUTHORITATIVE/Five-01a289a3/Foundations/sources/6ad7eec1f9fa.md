# What can disappear without a different comparison?

**Otherness alone leaves persistence undecided.** In the recursive comparison studied here, every nonconstant answer invariant under reversal must preserve a specific set of distinctions. When two of those distinctions merge under the same letter, that letter must have caused a different number of unequal comparisons. A system can also distinguish more than the common minimum and lose the extra information with identical comparison activity.

[Lean proofs](Probe.lean) · [Axiom audit](audit.log) · [Prior inputs](inputs.log) · [Independent checks](arithmetic.log)

## What does “without another interaction” mean?

A bare inequality specifies neither a second occurrence nor a rule identifying appearances across contexts. Consider two marks A and B and an unmarked alternative ○. Join each mark to ○ by an undirected edge with no varying side output. Swapping A and B preserves the entire relation. Both marks admit the same unmarked neighbour. Keeping only self-incidence instead preserves the marks. The same starting inequality allows both arrangements. [bare](Probe.lean#L395) checks the common-neighbour construction, including exchange and symmetry.

If absolutely nothing changes, disappearance itself contradicts the premise. If “nothing” means an empty context, concatenating the empty word does nothing by definition. If a silent change is allowed, an inequality alone cannot exclude the common neighbour. None of these observations predicts which possibility occurs.

A stronger rival answers yes precisely on AAA and BBB. The answer is symmetric in the letters and under reversal. AA and BA have identical replies, and a common A would distinguish them. Instead add B. Both replies stay negative and no extension can distinguish the results. [transient](Probe.lean#L405) proves this and exhibits the recursive law it violates.

## The additional structure

* Inputs are all finite words over A and B. Concatenation supplies an order and a boundary for pairing. It supplies no elapsed time. Right extension is a convention. Reversing the whole experiment gives the left-extension version.
* Use the [previous comparison](../order-memory/Reader.lean#L9). One pass C reads disjoint pairs. AA and BB emit nothing, AB emits A, BA emits B. A final unmatched letter emits nothing. The two letters have legal schedules on the original three-position path. [loops](../order-memory/Reader.lean#L218) returns the labelled path, and [guarded](Probe.lean#L289) checks the legal menu. Those facts do not make this pass compulsory.
* An answer f may have any value type. It differs somewhere from its empty answer, satisfies f(reverse w) = f(w), and satisfies f(w) = f(Cw) on even words. **No reply on odd words is prescribed** apart from reversal symmetry.
* The response profile at x takes v to f(xv). An unresolved difference can be hidden now and exposed in a common continuation. Equality uses every finite continuation, including the empty one. This mathematical test supplies no physical log, reset, probe selector or copies.

Let D be the [previous closure test](Address.lean#L12). The empty word closes, odd words fail, and an even nonempty word closes exactly when its reduction does. [symmetries](Probe.lean#L256) proves reversal and exchange symmetry. Reversal also swaps the output of each unequal pair in the first pass. Ignoring this swap would invalidate the symmetry argument.

## Why the minimum survives without prescribing D

Write E for A ↦ AB, B ↦ BA, so C(Ew) = w. Write L_d(x) for the first d remainders, starting with the unmatched letter or blank at x and continuing at Cx, C²x and so on. These describe a word. No memory register occurs in the hypotheses on f.

**Pairing is recoverable.** Suppose x and y have identical profiles but opposite length parity. Take x even. By reversal and two uses of profile equality, x v reverse(x) and y v reverse(y) give the same answer for every middle v. Both frames are even when v is even.

Place either AA or ABBA between E(l) and E(r) inside the frame. On the even side the middle contributes either nothing or AB. On the odd side the first and last A meet the same neighbouring letters in both experiments, and the extra BB is a tie. Both odd-side frames have exactly the same reduction. The exchanged experiment works for BA as well. Thus inside the reduced even frame f is blind to inserting either AB or BA anywhere. It is therefore blind to E(z) for every z.

Complete the two fixed flanks separately to even length, using a tie at a singleton. Encode the arbitrary contexts inside them and reduce again. This transports blindness to strictly shorter total flank length. At zero flank length f(Ez) = f(empty) for all z. But f(Ez) = f(z), contradicting nonconstancy. See [shrink and collapse](Probe.lean#L33) and [shifted through phase](Probe.lean#L87).

**The letter is recoverable.** On even words the parity of the length of Cx equals the parity of the number of Bs in x, by inspection of the four pairs. Appending E(v) tests the entire reduced profile. For odd words first append a common A. Equal profiles thus imply equal length parity and equal B-count parity. A single deletion, insertion or substitution remains distinguishable in every common surrounding context. The distinguishing continuation can depend on the answer and the context. [twoBits and oneEdit](Probe.lean#L170) derive both parities without a conservation law.

If two pending letters differ, complete first one and then the other in separate comparisons. A tie on one side passes a single letter on the other. Combining both profile equalities would identify a reduced profile with itself followed by two unlike letters. This changes B-count parity, a contradiction. Equal pending letters can be cleared together. Iteration proves [forced](Probe.lean#L236) at every depth.

**The result is sharp.** Equal remainders at every depth give equal D profiles by [normalization](Address.lean#L392). D is itself an admissible answer. Hence two histories are distinguishable for every admissible answer exactly when their D profiles differ. The witnesses need not be uniform across answers. See [least](Probe.lean#L447) for predicate answers and [forced](Probe.lean#L236) for the arbitrary-output implication.

For inputs shorter than 2^d, with the labelled path and future menu as record and all finite response tests as target, [capacity](Probe.lean#L636) applies **Obelisk.recovery_iff_constant_on_fibres**. Every admissible answer needs at least 3^d tag values. [Address.minimum](Address.lean#L466) attains this with D and the d remainders. A particular test may remember more.

## Exactly how a merger happens

Fix the common letter b. An empty level holds the letter. A matching pending letter clears and stops. A different pending letter clears and passes its old value inward. Let k be the number of consecutive unequal pairs this produces. This counts differences within the comparison tree and measures no physical duration.

The histories A and BAB are both open. The continuation BAB closes ABAB but leaves BABBAB open. A common A instead gives AA and BABA. The first ties immediately. The second gives BB and then a tie. Both have the empty word's **entire response profile**, with k equal to 0 and 1 respectively. No permanent evidence of the different activity is required.

[iffHops](Probe.lean#L623) proves that within any common final D profile, the prior profiles agree **if and only if** k agrees. [differential](Probe.lean#L456) also covers any admissible final test when the prior distinction was common to the whole family. For a longer common extension, take its first merger.

### Exact cost of undoing one letter

Admissible priors are all finite words. The record is the entire D profile after the fixed letter. The target is the first d prior levels or the entire prior profile. The tag is a hypothetical repair. The interaction is free to discard it.

* **Decoder.** Record min(k,d). The first k pending letters that fired must alternate, starting with the opposite of b. Restore them up to d. If k is smaller than d, the next level is the stopping level. A blank there now means a tie, so restore the incoming letter. A held letter there now means it arrived at a blank, so restore a blank. Deeper levels are unchanged. The post-profile determines its remainders by the earlier theorem. [undo](Probe.lean#L315) proves uniqueness, and [check.py](check.py) implements this inverse.
* **Matching collision.** Let T₀(b) be b and Tₙ₊₁(b) be E(Tₙ(opposite b)) followed by the opposite of b. For n from 0 through d every Tₙ(b)b gives exactly the empty profile. Their former first d levels are different since the truncated propagation numbers equal n. See [depth and vanish](Probe.lean#L338).
* **Minimum.** [exactRepair](Probe.lean#L369) applies **Obelisk.recovery_iff_constant_on_fibres** directly in both directions. Exactly d+1 tag values are necessary and sufficient, or ceil(log₂(d+1)) fixed-width bits. For all levels, [fullRepair](Probe.lean#L486) applies the same theorem. One natural number suffices and every finite tag alphabet fails.

The diagram uses T₀(A) through T₄(A). Four prior levels distinguish all five. The fifth final level is included to show any surviving deeper letter. Mirroring exchanges the extension boundary and swaps the symbol convention at alternating depths.

## A stronger negative control

Let an extra test reject the empty word, obey the same even recursion, and accept odd words precisely when they are ABA or BAB. [extraSym](Probe.lean#L534) proves both symmetries. A and AAA have identical remainders and the same immediate negative reply. BA would reveal their difference. A common A instead causes exactly the same immediate tie in both, with no deeper emission. The resulting AA and AAAA have identical extra-test profiles. Odd continuations cannot produce the motif and even continuations reduce alike.

Thus even a real predictive distinction can disappear without a difference in this comparison activity when it lies outside the common minimum. The loss of the possible BA test is itself a difference if one counts lost possibilities. [extraLoss and oneBit](Probe.lean#L574) specify the record as the final extra-test profile plus k, the inputs as those two priors, and the target as the old extra-test profile. **Obelisk.recovery_iff_constant_on_fibres** gives the collision and exactly one bit of repair, with the two-entry decoder.

## Receipts and scope

Run `bash replay.sh` here for the complete replay or `bash run.sh Probe.lean` for the local proof with prepared inputs. The [strict run](probe.log) uses Lean 4.36.0, one worker and warnings as errors. No Lake builds. The [audit](audit.py) checks each theorem against the allowed axioms. The [finite checks](arithmetic.log) and [interactive checks](visual.log) are separate from kernel proofs. They include all 180,228 single deletions and substitutions on words of length at most 12, and all ternary states through depth 8.

[Queries](canon.log), [additional queries](network-canon.log), [matched signatures](signatures.log), [prior comparisons](inputs.log), [negative fixture](rivals.log) and [adversarial replays](fixtures.log) preserve the scope. The [fifth-state result](../../persistence-from-otherness/README.md) constrains small deterministic realizations. [Common cuts](../../memory-without-readout/README.md) quantify over questions with supplied generators. This argument uses recursive reduction and reversal across all finite contexts, with no bound or optimality requirement on a realization. The discarded-resource fusion witness still applies to bare interaction. No standalone Swift run, physical storage mechanism, intrinsic clock, or selection of actual histories is claimed.
