# Can reversible participation enforce the quantum limit?

In the mixed interaction model, an ordinary reusable answer lets the boundary compare two readings on one preparation. If parity must stay hidden, the sharp mean success probability is **3/4**. With no hiding condition, the very same reversible circuit allows **1**. Reversibility by itself selects neither a probability distribution nor the quantum optimum.

[Step through the five sites and vary parity access](Participation.html). The circuit viewer uses exact 64-state traces. The tradeoff plot is the analytic upper bound for jointly available guesses.

## Task and assumptions

The sender gets two independent fair bits x and y. The receiver is asked for one uniformly chosen bit. Hiding parity means every allowed parity decision on the received preparation succeeds at most half the time. This is an additional task condition. The [known quantum benchmark](https://arxiv.org/abs/1404.5153) for this two-bit task is bias 1/√2, or mean success (1+1/√2)/2. The [75% preparation-noncontextual bound](https://arxiv.org/abs/0805.1463) is known. The question here is which bound follows for the actual Obelisk writes.

Each write reads two source labels and applies their mixed interaction F to a distinct destination through the device's send operation. The visible destination changes by XOR with F. For any active source a, the map v ↦ F(v,a) fixes 0 and a and swaps the other two active names. This involution is the key to the result.

* [Native](Native.lean) proves by induction that equal visible signals give identical outcomes for every terminating adaptive contact program with fixed other registers. The observer can inspect the complete other registers, adapt the wiring and write back into the signal. Direct access to the signal's hidden coordinates is excluded in this model. In the [previous preparation](../classical/Bits.lean) all eight inputs have the same visible label. The two perfect mathematical projections each fall to chance through the contacts. The theorem `neither` uses Obelisk.recovery_iff_constant_on_fibres directly to prove both failures of recovery.
* [Single](Single.lean) proves that one contact into a blank output with a known active partner gives a report from which every such single-site strategy can be evaluated. Theorem reportComplete applies Obelisk.recovery_iff_constant_on_fibres directly. Theorem singleBound allows every Boolean postprocessing of that report. Apparatus initialization is held independent of the input. Independent private randomization can be averaged over fixed strategies.
* [Reuse](Reuse.lean) supplies a second argument for arbitrary working systems with exportable binary answers in the same code. Run a probe, feed its visible answer and a common active partner into one output, and undo the probe. Repeat for the other probe on the restored preparation, using the same output. Its activity now gives the XOR of the guesses. The working system and partner are restored. For fourth-power writes every fixed program has a legal inverse when the same contacts can be reused in reverse order, each three times. Theorem parityCost applies Obelisk.recovery_iff_constant_on_fibres directly. This argument needs an accessible output, a shared active source and the ability to run the inverse with the output left alone. Abstract invertibility alone does not guarantee these operations.

## Exact cost of two answers

Let p be the mean success of the two guesses on joint trials, q the success of their XOR as a parity guess, and d the fraction of trials on which both guesses fail. [Bound](Bound.lean) counts the four possible error patterns pointwise and sums over arbitrary finite lists.

    2p + 2d = 1 + q

Hence bias 2p−1 is at most q. Hiding parity gives p ≤ 3/4. If the guesses are collected sequentially, let D be an upper bound on the drop in the **sum** of the two accuracies from separate runs to the sequence. Then

    2p_separate − 1 ≤ q + D.

At quantum accuracy, zero loss requires at least 70.71% parity accuracy. Hidden parity requires D ≥ 1/√2 − 1/2. If the first answer is unaffected, the second must lose at least 20.71 percentage points in every order permitting this comparison. This is necessary and does not derive the quantum value. The Lean statements use integer counts, with the threshold compared by squaring. Pointwise counting also extends to weighted trials by taking expectations.

## Construction attaining equality

Send the two-bit label unchanged with probability 1/2, flip x alone with probability 1/4, or flip y alone with probability 1/4. Send only the prepared site. The random choice stays with the sender. [Attain](Attain.lean) pairs every even-parity preparation with an identical odd-parity **full state**. This hides parity even under arbitrary full-state observations. For each input separately, either bit is correct on three of the four draws. Sending the unchanged label every time instead gives both bits perfectly and reveals parity.

Use a signal, an arbitrary scratch register, a visibly blank flag and a blank output on one field. Select a partner on the other field with label 2 for x, 1 for y, or 3 for parity. All writes use this partner as the second source. S goes from signal to scratch, T from scratch to flag, U from signal to flag. Run T S T U S S S. The flag now displays v XOR F(v,a). The scratch is restored, but the hidden flag can still depend on the scratch. Write once from the flag to the output, then undo the seven writes with 21 forward writes. [Clean](Clean.lean) proves the scores. [Five](Five.lean) proves the exact five-site implementation in 29 writes with no duplicate partner. The only change is one output push of the selected marker for a true answer, or none for false. No optimal circuit length is claimed. The preparation distribution, available sites, partner selection and wiring are supplied.

## Reproduction

Run `sh verify.sh` here with the adjacent studies and frozen v7 cache available. Add `--controls` for the earlier control suites. The script replays both Obelisk engines, verifies exact counts and the viewer, checks each module individually with Lean 4.36.0 and audits the axiom lists directly and through import Obelisk. This is a separate study outside the live proof registry.

[Engine results](rematch.log) include 49,152 seven-write cases, an idle partner control and all deterministic decisions at 17 parity levels. [Circuit checks](clean.log) include 12,288 clean executions, 36 comparison and inverse checks, and all error multiplicities through 40 trials. [Probe audit](Probe.log) covers the new theorems and three imported declarations.
