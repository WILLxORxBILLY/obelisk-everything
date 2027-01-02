# The bare frame with the register's own traces: ordered single acts (Dec 26, corrected Dec 28)

> **Superseded in part (Dec 28):** this file models selection with no tie-break. D7 requires one, and .obl supplies it (core invariant 5). With it, a step happens and there is no last step; see `OBL-TIEBREAK.md`.

Agent-written, 2026-12-26 (UTC); corrected 2026-12-28 after audit L3. Billy: "Follow the math and logic and theory and obelisk foundations, that is how we answer all questions". Check: `../tools/sequential_forcing_check.py` (run with argument 6; log beside it).

## Why this question

The register's trace is "an ordered collection of enacted interactions: `h = a₁a₂⋯aₙ`" (F20). The register leaves the execution law and selection open (F12, F18, F20). Everything the deep pass called "the process" ran in rounds, performing every positive comparison at once. That is not the register's trace (`../PREMISE-LEDGER.md`). So: what does the bare frame force when acts happen one at a time?

## Premises, by source

- **Register:** a trace is an ordered sequence of actions (F20). Under its own "Reading." heading, F20 says traces form the free monoid, and "The free monoid is everything permitted syntactically; the law cuts it down." So repetition is permitted syntactically, not allowed by any law. F20 does not say what one action is: one comparison or a block of them. Turns, as maps that rewrite a target, do not commute (F19). (corrected Dec 28, audit L3-08)
- **Register, D7 line 39,** under "Determinism requirements for A1/A2 (to be imposed when they are admitted)": "Selection must be a total function of the agent's record with a fixed, specified tie-break." So any admitted selection carries a fixed tie-break, which is a priority. (added Dec 28)
- **Billy:** F2 read as witnessed, so a positive comparison is performed (decision 1); reading I, so each performance leaves a new item with the summed profile (decision 2); selection reads the present state (decision 4). Reading I was stated for traces whose meaning an item already holds ("a new item with an old meaning"). Here it is also applied when the sum is a meaning no item holds yet. That is my extension. (corrected Dec 28, audit L3-30)
- **Premise, not a decision of Billy's:** no priority (P2). D7's tie-break is in tension with it wherever selection exists.
- **Collection guidance, not the register:** the Blueprint (`obl-implementation-edition/Blueprint.md`, l.362): "An accepted obligation plus a unique viable first act forces that choice. Several viable acts leave a set. Merge orders only under a proved interchange law for the selected observations. A deterministic choice respecting relabeling must be fixed by every symmetry of the visible situation. On a finite orbit a fixed representative suffices by transport. If symmetry defeats individual choice, retain the invariant set, use an authorized priority or record an unresolved conflict." Before it (l.346): "A1 gives a conditional transition. Progress needs a further commitment." And (l.348): "Create a standing obligation only through an authorized event. ... It is a design decision." (corrected Dec 28, audit L3-09: the sentence about a finite orbit was left out before)
- **Session choices (mine), each shown:** one act is one pairwise comparison, not a block; a viable act is any positive comparison of two items; an obligation to progress is added (reading 2 below) or the fixed-act rule is used (reading 3); the act's form is `produce` on an unordered positive pair (symmetric, .obl) or a turn by an actor on a target (directed, F18); symmetries act on meanings with their multiplicities. The last choice does not change the counts: a variant with only linear symmetries gave the same results (audit L3-27). The first one does: if a block "perform every positive pair" could be one act, it is fixed by every symmetry, since symmetries only permute the positive pairs. (corrected Dec 28, audit L3-08, L3-27)

## Three readings of the Blueprint passage (corrected Dec 28, audit L3-01)

1. **Read literally, nothing is forced.** The passage forces a choice only with "an accepted obligation". The bare frame has no obligation, and none of Billy's decisions supplies one. The Blueprint itself says progress "needs a further commitment" and calls the obligation "a design decision".
2. **With an obligation added, only the one-edge starts force one step.** A step is forced only when exactly one act is viable. That holds only at the 5 starts with one positive pair (F2's minimal pair, on 2 to 6 items): x, y gives x + y. Then three acts are viable, and "Several viable acts leave a set". The other 197 starts force nothing. A turn is never forced this way, since (a, b) and (b, a) are both viable.
3. **The session rule (Dec 26), a session reading:** a step is forced when exactly one viable act is fixed by every symmetry of the visible situation, even when several acts are viable. The passage does not say this. It says several viable acts leave a set. "Must be fixed by every symmetry" is a condition that any deterministic choice must meet. It is not a rule that forces a choice. Of the 66 starts where this rule forces a step, 61 have several viable acts at the start. The rule also reads "On a finite orbit a fixed representative suffices by transport" as giving no licence in the bare frame, because a stable representative needs "the contract" to authorize it (l.380). Read the other way, the three symmetric acts after F2's minimal pair would not block a step.

## Results under the session rule: every starting table up to 6 items (202, up to relabelling)

These counts are right for the session rule. The rule is a session reading (reading 3 above). (corrected Dec 28, audit L3-01)

| Act form | No step forced | Exactly one step | Never stops |
|---|---|---|---|
| turn (directed) | 202 | 0 | 0 |
| produce (symmetric) | 136 | 14 | 52 |

- **A directed turn is never forced, for a trivial reason.** An act (a, b) and its reverse (b, a) are both viable, and a symmetry fixes one exactly when it fixes the other. So fixed directed acts always come in pairs (an odd number in 0 of 202 starts), and a fixed act is never the only one. Under reading I both acts leave the same new meaning a + b. So this says nothing beyond the produce result. (corrected Dec 28, audit L3-04) The first version gave another reason ("where the items have a symmetry, it moves every directed act"). That is withdrawn: in 62 starts the items have a symmetry and some directed acts are still fixed.
- **From F2's minimal witnessed pair,** produce forces exactly one step: x, y gives x + y. Then the three pairs are perfectly symmetric, no act is fixed, and symmetry defeats choice.
- **Where produce stops, there are two different cases.** In 77 starts (63 with no step, 14 after one step) no act is fixed: symmetry defeats choice. In 73 starts two or more acts are fixed. There symmetry does not defeat choice: several acts can each be chosen, and only a priority could pick one. For turns the split is 132 and 70. (corrected Dec 28, audit L3-05)
- **Of the 52 that never stop,** all 52 repeat one and the same act from their second step (39 from their first). This stays so for ever. Once the count of the repeated sum exceeds every other count, the meanings, their comparisons and the pattern of equal counts no longer change, so the symmetries and the fixed act no longer change. All 52 pass that point within the 30 steps checked. (corrected Dec 28, audit L3-07)
- **No start forces more than one new meaning.** The 14 one-step starts make one each. Of the 52 endless starts, 38 make one new meaning (the repeated act's sum, on its first performance), and 14 only add copies of a meaning the start already holds. (corrected Dec 28, audit L3-06: the first version said "more than two", and said the repeated act "adds only copies of one meaning", which is false for those 38.)

## Rounds and order (corrected Dec 28, audit L3-02)

The first version said the rounds "merge orders without the interchange law the Blueprint asks for". For the adding process that is wrong. Under reading I a performance adds a new item and rewrites nothing. Each act of a round reads only its own two items, and no other act changes them. So every order of a round's acts leaves the same present state, which is what selection reads (decision 4). Checked: 201 starts of 3 to 6 items, 6 orders each, 0 order-dependent. So for `produce` the round grouping meets the Blueprint's condition "Merge orders only under a proved interchange law for the selected observations". The register also allows this shape: F13 says "A derivation is a sequence; the same DAG admits several orders. The trace uses textual (program) order." The trace words of different orders differ; the present state does not.

The objection holds only for turns read as maps that rewrite a target (F19). Example, on the path 0 - 1 - 2: T_a T_c (x) = 3 but T_c T_a (x) = 7.

What the rounds still add is not an order. They add an obligation to progress, and they perform the whole invariant set, where the Blueprint says "retain" it.

## So (my reading, corrected Dec 28, audit L3-01, L3-02, L3-05)

Under the register's own traces, nothing in the bare frame makes it move. Read literally, the Blueprint passage forces no step, because the bare frame has no obligation. With an obligation added, only the one-edge starts force one step. Under the session's stronger rule, a little more is forced, but never more than one new meaning, and the endless starts only repeat one act. The rich process of the earlier sections, with growing families and weights tending to equal weight, never arises this way. It needs the session-built rounds (an obligation, and performing rather than retaining the whole invariant set) or a priority, which is a formulation.

Withdrawn: "Either symmetry defeats choice within at most one step, or one act repeats for ever and adds nothing new." In 73 starts several acts are fixed, so symmetry does not defeat choice there, and 38 endless starts add one new meaning.

When symmetry does defeat choice, the Blueprint's options are to retain the invariant set, use an authorized priority, or record an unresolved conflict. Where several acts are fixed (the 73 starts), those options do not apply as written; only a priority could choose. (corrected Dec 28, audit L3-05) The bare frame authorizes no priority. So it either stops or keeps the set of options unresolved. Which of those Obelisk means is not settled here, and the other branch reads "retain the invariant set" the opposite way.

D7 changes the setting itself. Readings 2 and 3 assume a selection with no tie-break. But D7 says any admitted selection must have "a fixed, specified tie-break". So the "no tie-break" setting is outside the register. With no admitted selection, nothing is selected. With an admitted selection, its specified tie-break, a priority in the formulation, decides. (added Dec 28)

This supersedes "no last step" as a statement about the register's traces. That result holds only for the session-built round process (`../PREMISE-LEDGER.md`). "No last step" is not a theorem of the register.

## Limits

Starting tables up to 6 items. The Blueprint passage is collection guidance, not register. Readings 2 and 3 each add session choices (an obligation; viable = any positive comparison; one act = one comparison), and reading 3 adds the fixed-act rule. P2 is a premise, and D7's tie-break puts the "no tie-break" setting outside the register. The act form is open; both were run. An independent item-level brute force by the auditor gave the same counts (0 mismatches over 404 start and form pairs).
