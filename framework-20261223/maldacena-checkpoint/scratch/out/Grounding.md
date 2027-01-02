# Grounding: what the comparison can say, what it can make, and where the area results stand

Agent-written, Dec 26, 2026, for Billy, by the Maldacena session. He asked to "rigorously ground everything in .obl and obelisk algorithm and theory". Two runs of the algorithm come first. Then each earlier result from this thread is traced to the register, or marked as outside it.

**[.obl]** = decided by `obelisk-lang`, with the stand-in core. **[Lean]** = every size, unless I say otherwise. **[scan]** = all cases of the size named. **[mine]** = my reading.

## In short

1. **Forced.** The comparison table is everything the comparison can say, and sums are everything it can make (steps 79 and 81). A bare start is F2's table D and nothing more.
2. **Corrected.** I had read decision 2 as forced by decision 3. It is not. From one x and one y, a step could rewrite instead of add, and no comparison would show it.
3. **Found by stripping a premise.** If only charged items act, the table is not enough. The least repair is the charge.
4. **The area results are partly grounded.** Recovery, even crossings and "the least area is an AND" are `.obl`. The amounts (entropy, log₂ 3, the triangle law) are not. They need pooled counts, which `.obl` has no judgment for.

The new `.obl` files hold 99 judgments in 14 files. All hold. A second evaluator (`algorithm-20261223/checks/obl_eval2.py`) agrees on all 99. Turned round, none of the 99 is accepted. Two files use older words (`build`; `word`, `enact`). The rest use the eight words, plus `model`, which the reader still needs.

---

## Run A. What can the comparison say, and what can it make?

**Formulation (F12).**

| Field | Content |
|---|---|
| X | lists of n items in the frame V of F7 |
| S | the comparisons B(xᵢ, xⱼ) of F8, and which sums are neither (F6) |
| T | any question that shared turns (F18) leave alone |
| 𝒜 | every item may act |
| C | number of turns |
| Constant 1 | declared as a reading in the files; not used by the theorems |

**Test and force.** Determined. Same table, same answer. [Lean: `question_reads_table`; `.obl`: 79a, 79b]

**Certificate.** If two lists have the same table, at most 2n turns carry one to the other. [Lean: `carry`] The bound is reached for 1, 2 and 3 items on three pairs. [scan]

**Premises stripped.**

| Premise | Does it survive without it? |
|---|---|
| Vanishing sums as a separate reading | **Yes.** If the list makes up the frame, the comparisons give them. [Lean: `comparisons_alone`] |
| Nothing nonzero is silent to everything | Not needed. F8 proves it for V: "every nonzero profile pairs to 1 with some profile". |
| Every item may act | **No.** With charged actors only, two items with the same table can differ in charge. [`.obl`: 79c; scan] |
| More than one pair | Not needed. On one pair the result holds with no change. |

`obelisk-lang` found the first row. I had claimed that the sums were needed on one pair, and it refused the claim.

**Minimum repair** for the third row: the charge of each item, one bit each. It is enough when the actors form one connected piece, for two pairs and up to three items. With two separate pieces one also needs which piece an item is in. [scan: `ActorScan.py`] In general this should be the known theorem for groups that keep a quadratic form; I did not check a source.

**After composition.** Make new items without choosing, and test again. The new list has the same table whenever the old lists did. [Lean: `made_has_same_table`] So nothing made at any depth can show more than the start's table. [Lean: `start_is_its_comparisons`]

**Report.**
1. *Forced:* steps 79 and 81.
2. *Supplied:* the start's table D, and who may act.
3. *Minimum repair:* one bit for each item, only if actors are restricted.
4. *Next:* a proof of the charged case for every size.

**Outcome.** Prove; and unify, since steps 22, 46–48, 51, 53 and 56 are cases.

---

## Run B. Is decision 2 forced by the others?

Decision 2 says that a performed trace is a new item. I had written that decision 3 (no priority) and "no two things merge" (the premise of step 53) leave no other option.

**Formulation.** X: what a step may do, given one x and one y that are other. S: the start's table, decisions 1, 3 and 4, and no merging. T: does a step leave an item?

**Test.** Three candidates:

| A step… | Merges? | Is the order read? | Allowed by S? |
|---|---|---|---|
| rewrites both at the same moment | yes, x and y become one | – | no |
| rewrites one, then the other | no | no: both orders leave the same table | **yes** |
| adds an item | no | no | **yes** |

[Lean: `always_merges`; `.obl`: 81d, 81e; scan: `RewriteScan.py`]

**Collision.** The last two rows have the same record and give different answers. So T is **free**, and my reading is refuted.

**Minimum repair.** One bit, and it is the question itself: does a step leave an item? That is decision 2.

**Report.**
1. *Forced:* if a step leaves an item without choosing, that item is x + y (step 81).
2. *Supplied:* that it leaves one. This is also the choice that step 69 leaves open.
3. *Where the bit could come from:* the count does not say. If steps only rewrote, this start would stay one pair of two items for ever. "A step has happened" would then be a record, as step 60 says, and no comparison would show it.
4. *Next:* from three mutually other items the order of rewriting does change the table. So for larger starts rewriting would also need an order. [scan]

**Outcome.** Refute, with a witness.

---

## Where each earlier result stands

| Result | Register | In `.obl` | Supplied or outside |
|---|---|---|---|
| Part of a code recovers a question | F15, F17: equal records force equal answers | yes: `checks/obl/20a` to `20c` | the code, that is, which words are held |
| Lines cross every cut evenly | F4, step 38 | yes: `21a` | the graph |
| The least area is an AND | F9, D5: `change` costs 1 | yes: `21b` | the graph and the hub |
| …and one parity bit repairs it | F15, least repair | yes: `21b` | the parity check |
| Entropy of a cut, and areas that add | steps 9, 14, 58: weights are counts | no judgment over amounts | equal weights |
| Pools (2, 1), and lines with equal counts | step 9, pooled counts | outside | the counts |
| Turns take one loop state to another | F18, F19 | not written; Lean only | the graph |
| Superposing loops | F9's R1 | outside | R1 |
| Crossing readings are other | F8 | yes: `22` | – |
| Their areas, 0 or log₂ 3 | F18 as a shared rule, and pooled words | outside | pooled counts |
| The triangle law | same | outside | pooled counts |

**Three points came out of this.** [mine]

- **The "controlled turn" was not a new power.** Superposing loops needed a turn that fires only when a question says yes. F9 already names it: scaling an axis by a bit that depends on the input "is a controlled operation, not a consequence of F1–F8. Listed as assumption **R1 (controlled placement)**." It is what every `change` already uses.
- **"Choosing the least area costs an AND" is one paid `change`.** Neither side can read the least area. One parity bit repairs it for both. The language decides all of this.
- **What holds the areas outside `.obl` is one thing: amounts.** The chain already lists it, as counts and pooled records (steps 9, 58 and 78). None of the area results needs a further kind of premise, apart from the graph and the code.

## Limits

- `.obl` decides finite cases. The files cover one pair, or two pairs with one item. Every size is Lean.
- The charged case is a scan, not a proof.
- `obelisk-lang` ran with the stand-in `obelisk-core`. These files do not use `compare` or `turn`, so they do not depend on its comparison code.
- That F9's R1 is the same thing as my controlled turn is a match of descriptions. I did not prove an equivalence.
