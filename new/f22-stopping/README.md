# Can an active expression stop and retain its F22 identity?

[Interactive experiment](index.html) · [General proofs](Continuations.lean) · [Active pair](Readings.lean) · [Lines and stopping](Ports.lean) · [Audit](evidence/results.json)

**An expression can receive no more calls while keeping its entire capacity to respond.** Taking away an available continuation changes its permission-aware F22 class. If an actual nonempty sequence returns to that class, the sequence is repeatable arbitrarily many times. This gives a precise constraint on any proposed internal decision to stop.

## What is being compared?

The source [F20, F21 and F22 register](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a633699f71fa0ee615bd8b0d62ae6daad56552aa/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) defines finite enacted histories, the possible continuation query Qₕ(t) = view(ht), and the state [h] of equal queries. The empty continuation gives the present view. The trace, participant identity, profile and F22 class can all be different objects. The question here concerns the F22 class relative to a fixed interface. The observation and alphabet are explicit in each test.

For total actions equality means agreement after every word. For partial actions compare the domains of admitted words as well as their outputs. This is the native permission test in [Fundamental.lean](../shared-boundary/inputs/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/Fundamental.lean#L230) in the replay archive. The proof uses Option.none to mark an inadmissible word in the mathematical comparison. It never appends an action on refusal. [Continuations.domain through minimal](Continuations.lean#L18) connect the test in both directions to the existing Reusable judgment. Merely comparing outputs on the intersection of legal words would discard the permission test. In particular a terminal state could mask a live alternative.

No clock, idle operator, stop symbol, new priority or progress law is included. The end/resume controls in the illustration control the experiment only.

## The stopping results

1. Ending the supplied trace at h adds nothing. Qₕ is unchanged. F22 has no event for the passage of unmeasured time.
2. A state with no admitted first action has just the empty continuation. Two such states coincide exactly when their current readings agree. A state admitting even one action differs from every terminal state. [Proof](Continuations.lean#L58).
3. If w is admitted, [hw] = [h] exactly when Qₕ(wt) = Qₕ(t) for every t, including permission. Iterating that equality gives [hwⁿ] = [h] and admission of every finite power wⁿ. [Proof](Continuations.lean#L78).
4. To keep the class after every individual action, every action in the word must already be enabled and return to that class when tried at h. Every word on these actions works. A longer sequence may return even when none of its individual steps keeps the class. [Proof](Continuations.lean#L116).
5. Suppose the entire choice of a next action or an end is deterministic in [h]. A finite run ended by that choice has no repeated F22 class, including at the endpoint. Indeed, starting twice at equal classes forces identical remaining finite words. The earlier suffix would be longer. With N available classes such a terminating run takes at most N−1 actions. The bound does not apply to a trace that an observer merely stops extending. Decision by the F22 class is an explicit hypothesis. [Proof](Continuations.lean#L129).

## A positive interaction invisible to F22

[Still.obl](Still.obl) uses B(a,b) = 1 and p = other(a,b). Acting by a swaps b and p. Every step compares positively. With only that turn and the a-reading, both alternatives emit 1 forever, and compile gives one class. The b-reading gives two classes. Keeping the a-reading but extending to the three active profiles and offering both turns also separates b and p. The same duration or same current display cannot decide this question. [Proof](Readings.lean#L6).

## Identity and selection in the previous pair

[Hold.obl](Hold.obl) starts with all six ordered pairs of distinct members of {a,b,p}. Use the first slot's a-comparison as the view. Write u and v for the two slots' comparisons to a. The second bit is an analysis coordinate. Native compile gives three classes for the crossing, and six if both independent head comparisons are visible. [Readings.enlarged](Readings.lean#L79) checks that allowing the two one-sided turns as well still gives exactly the same three classes for the single comparison.

| Offered expression | Next coordinates | Exact same F22 class |
|---|---|---|
| L turns the first by the second | (u ⊕ v, v) | v = 0 |
| R turns the second by the first | (u, u ⊕ v) | u = 0 |
| C is braid at slot 0 | (u ⊕ v, u) | Neither bit is 1, impossible on these six origins |

Thus 01 admits only R for an identity-preserving next interaction. At 10 only L works. At 11 every interaction changes the class. The empty continuation always keeps it. C is reversible and restores the original ordered pair in three calls. This is the difference between recovering an earlier state, keeping exactly that state through each step, and returning to it later. [All words](Readings.lean#L91).

## Active two-ended lines

For a closed set of line cases, compose attaches (q,r) to (p,q) exactly when the intermediate end matches and p differs from r. The result is (p,r). That successful action immediately disables the same factor because r differs from q. It must change the permission-aware F22 class even under a constant view. [Ports.disabled and changes](Ports.lean#L19) prove this for any such set. NoIdleState rejects the would-be one-ended line. It leaves a valid two-ended line free to have no offered continuation.

[Triangle.obl](Triangle.obl) offers all six directed factors on A,Q,C. With left end A the only moves are AQ → AC by QC and AC → AQ by CQ. Both keep the A-reading. Their permissions differ. A step, if taken, has a unique factor. The two-step return can repeat indefinitely. With n distinct ends and every directed factor offered, there are n−2 possible right extensions of each line, one for each third end.

More generally, with distinct action labels, two different right ends have disjoint sets of enabled factors. They coincide under F22 only if both are terminal and show the same value. With a common right end and different left ends, for a view depending only on the right end, the histories are distinguishable exactly when some path through the offered directed factors reaches either left end. The first such hit succeeds for one and would collapse the other line. If no such path exists, every continuation is shared. [General proof](Ports.lean#L35).

## A single example where the two goals diverge

[Fork.obl](Fork.obl) uses right factors QC, QD, CQ, DE, EA. The start is AQ or BQ, and only incidence at Q is visible.

    AC ←QC― AQ ―QD→ AD ―DE→ AE   EA refused
    AC ―CQ→ AQ

    BC ←QC― BQ ―QD→ BD ―DE→ BE ―EA→ BA
    BC ―CQ→ BQ

The left end is hidden. With both origins possible, QC followed by CQ can always return. Every sufficiently long admitted path must begin by returning this way. QD starts a path of length at most two from AQ or three from BQ. AE and BA are terminal in this menu. Both display 0. Offering EQ separately allows AE to continue. The machine has nine lines and exactly eight F22 classes. The [native reusable record and separating probes](Ports.lean#L123) give matching bounds. This calculation uses reuse because the native compile operator rejects partial transformations.

The words with unequal partial observations on the two origins are exactly

    (QC CQ)ⁿ QD DE EA       n ≥ 0

The final factor would give AA on one side and BA on the other. No word admitted on both origins gives different Q-readings. Any continuation distinguishing by permission must take the finite branch after some number of returns. An F22-only deterministic controller that actually returns lacks the information to choose the other branch later. [Proof over all words](Ports.lean#L161). The [finite audit](evidence/audit.json) also checks 488,281 words of length zero through eight. This contrast concerns two conditional goals. Neither is imposed on the expression.

## The stronger no-last-step argument

The existing [PairLaw.no_last_step](sources/PairLaw.lean#L149) assumes profile-based evaluation by a fixed law using only the pair's anchors, a witnessed positive case, available items for all profiles, a nondegenerate comparison, cancellation and trace items with the summed profile. Under that interpretation the sum of a positive pair is nonzero and another item performs with it under the law. This is a closure result for the performed relation. A claim about the next scheduled call needs a link between that relation and an actual trace. [Formulation.lean](sources/Formulation.lean) demonstrates what changes under a third anchor or a history-sensitive law. Both earlier files were rechecked from unmodified [source bytes](sources/inputs.sha256). Their hypotheses do not follow from F22 alone.

## Verification

The ZIP has this folder beside the earlier [shared-boundary replay](../shared-boundary/REPLAY.md) with its pinned inputs. Use Lean 4.36.0, Rust/Cargo 1.90.0, Python 3.12 and the locked crates. The earlier build was available here. For a complete fresh replay use unused output directories and the commands below. The last test is optional and needs Python Playwright and Chromium.

```sh
(cd ../shared-boundary && python verify.py /workspace/scratch/obelisk/boundary/replay)
python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/f22-stopping/verified
python test_page.py
```

All 100 earlier judgments matched. The four new native inputs have 61 successful judgments. Each of 61 reversed controls failed at the expected judgment. The isolated raw certify commands returned 2 for the absent unused StandardComplexity import. Only that import was removed, following the earlier repository replay. Lean accepted all four resulting certificates, the three supplemental proofs and the two earlier formal sources. There were 71, 53 and 9 printed dependency reports respectively. Dependencies were subsets of propext, Classical.choice and Quot.sound. No sorryAx was reported. Separately the [partial compile control](evidence/Partial.rejected.obl) was rejected [as expected](evidence/Partial.rejected.log). No compiler or archive sources were changed.

[Verifier](verify.py) · [Commands](evidence/commands.log) · [Verification log](evidence/verification.log) · [Results](evidence/results.json) · [UI test](evidence/page.log)
