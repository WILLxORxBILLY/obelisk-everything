# All or none: it cannot be proved, and here is exactly what is missing

Agent-written, Dec 28, 2026. The Lean is checked here. Corrected after an audit (`audit15/AUDIT15.md`).

**The question.** `end/FINAL.md` ends with "all, not none", and says that this last step is not proved. Can it be?

**What we have.** A law that sees which meanings are present (decision 4, least view), that is nameless, and that acts at F2's least start x, y (decision 1 at one start). The worlds are those that x and y can make.

## 1. It cannot be proved from these
Two laws meet every premise and disagree: "every other pair acts" says all; `noCopy` says none once x + y is there. [Lean: `independent`] So no more work on these premises can settle it. In Obelisk's own terms (F16) the verdict is **free**. [`missing.obl`: 10 judgments, 2 planted errors caught] No judgment of meanings tells the two apart either (`CHAIN.md` step 81).

## 2. On one pair, every route that was tried says the same
For a law as above, each of these is equivalent to "every other pair acts, always": [Lean: `one_missing_thing`, `pair_only`]

| Route | Where it was used |
|---|---|
| something acts at x, y, x + y | `own/OWN.md` |
| something acts at every start | wide reading of decision 1, `start/START.md` |
| some selection is total | D7, line 39 |
| an added thing never stops a pair | `CHAIN.md` step 81 |
| the law reads the pair's own comparison only | P2, `CHAIN.md` steps 51, 52 |

**On one pair only.** Two laws are left there, so *any* statement that is true of one and false of the other is equivalent to "all". [Checked by listing; auditor's Lean: `any_separator`] That is why they agree. It does not make them one premise in general: with a second pair they fall into three groups (audit): something acts at x, y, x + y; something acts at every start, or a total selection; an added thing never stops a pair, or the law reads the pair only. The last line of the table is proved in one direction as written; the other holds if only other pairs are asked about.

## 3. The missing thing, in one line
**Is "x and y are other" enough for them to act, also when x + y is already there?** Yes gives "all". No gives "none".

So "all" is a choice, one bit. `end/FINAL.md` gives reasons for "yes" (it asks for no extra reading). They are reasons to choose it, not a proof. The first version of that note said "Taken to the end, the conclusion is". That was too strong.

**P2 decides it.** If P2 is taken as Billy's decision 3, the answer is "all" (`CHAIN.md` steps 51, 52). The sessions disagree on whether it is his decision (`STATE.md` line 9: "not a standing decision").

**Limits.** One pair. The premises are as read here; another text of the register could still decide the bit, but then it says one of the lines above. With more pairs there are more bits: one for each kind of part of a complete world, and real choices in worlds that are not complete.
