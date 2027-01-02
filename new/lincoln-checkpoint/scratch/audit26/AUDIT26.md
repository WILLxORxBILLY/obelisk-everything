# Audit 26 of TIME.md and Time.lean

Dec 30, 2026 (UTC). Agent-written. Rebuilt: no `sorry`; `order.obl` has 4 judgments, all pass, the flip is refused.

## Verdict
- **(1) holds, and more is true:** of any finitely many made things, *every* order that respects the making happens in some run. But it is about all orders, not about the runs of any one rule. A rule that meets "every run" fixes more.
- **(2) fails as worded.** "At most two acts on" is wrong. And the fact behind it is already in the chain, twice.
- **(3) is a gain in premises, not in the length of the list.** "All of it" contains decision 1; it does not do without it.

## (1) Before and after
**Do the Lean statements say it?** Yes, with four remarks.
- *Start items.* `before_iff` is about made things. A start item comes before every made thing, also if it did not go into it. Point 5 of the note leaves out "made".
- *The numbering premise* is not needed. I number the things by their place in the start instead of by meaning (`any_order_happens`). For a start with no end the items must be countable.
- *Is "finitely many before each" the right class?* For F20's traces, and endless runs made of them, yes. It does not matter for the result: "went into" gives "before" in **any** order that puts things after their makers, also one with no first or longer than the numbers (`before_in_any`), and the other half needs only the plain runs.
- `depth_is_least` and `none_waits` ask their premise of all things, also of those that can not be made. Harmless; say "of all things".

**Do Billy's other answers restrict the runs? Yes, and then (1) is false for what is left.**
- From one x and one y no rule that names nothing does one act at a time (step 168). So the runs of (1) are orders, not runs of a rule he would accept.
- In rounds a comes before b exactly when a is less deep. [x, y] always comes before [x, [y, x]], and did not go into it.
- If nothing waits more than d beats, a comes before b in every run as soon as (d + 1) × depth a < depth b (`one_rule_fixes_more`).
- In general: with finitely many possibilities at each beat, "every run" gives each thing a deadline (`EveryRun.deadline`). By then only finitely many things can be there. So under any such rule, a comes before all but finitely many things, in all runs alike. No single rule has all the runs of (1).

**Already there:** F13, line 21: "A derivation is a sequence; the same DAG admits several orders." Step 90 (`same_things_only_open`: two runs with the same things differ only by order and repeats). ELLIS-speed, line 54: depth "is the longest chain of 'made before', and the start fixes what is there at each depth, without any schedule". ELLIS-clock (`line_depth`, `longest_is_depth`). Step 172: "the beat is its depth". ELLIS.md, line 213, names causal sets. **New:** the exact statement and its proof.

## (2) What hangs together meets
- `two_steps` is `EllisApart.linked_is_near` (sixteenth Ellis run) and `InRounds.near` (step 148). Not new. `they_meet` is its corollary.
- "At most two acts on" counts from the moment something other to both is there. That something may take many acts. In a row of four, a – b – c – d, no thing holding a and d took fewer than three acts (`two_acts_not_enough`). In a row, d links take d acts (counted up to 6 links), and depth n is enough just when d < 2ⁿ (ELLIS-speed, `exactly`).

## (3) What must be supplied
**Does "all of it" hide decision 1? It contains it.** "Everything that can be compared gets compared" speaks of things *done*. With two others in the start it says at once that something is done. WHY-A-STEP.md, line 49: "anything that forces a step must be false in the frozen world, so it must speak of performance somewhere." "All of it" is false in the frozen world. D6: "Neither is a consequence of static comparison alone." So the list still has two items, the start and one about doing, and the second got stronger: from "at least one" to "all".
**What is gained:** for *what gets made*, "only those two", "no names" and "present state only" are not needed, and neither is any word on none being put off. The old list never gave *done* (step 93, `can_be_put_off`).
**What the note leaves out:** decision 2. `only` says that a thing is new only by comparing two others that are there, that each such act leaves one thing, and that it stays.

**Is U the start?** F1: "`U` is the collection of available items." It does not say. It does not matter: if two things that are ever there are other, two start items are (`start_has_two`). It would matter only if U held items that never are there.

**"Can be compared".** As asked, it meant *allowed*: Run T says "Two runs ... allow the same comparisons", and Run M "every two others may be compared". With that reading a law that allows nothing meets the answer, and decision 1 is needed, as the note says. The reason given for the other reading proves too much: D is defined for every two items, also for silent ones and for an item with itself. Those can be compared as well; they leave nothing.

## One step deeper: what else is the same in all runs?
- **Of finitely many things: nothing.** `any_order_happens`: any list in which nothing stands after a thing it went into is the order of some run. So every question about the order of finitely many made things has a fixed answer only if "went into" gives it.
- **Of endlessly many: one thing more.** Each thing has only finitely many before it. So of endlessly many things all but finitely many come after any given one (`few_before`). This comes from the class of runs, not from the making: in longer orders it is false.
- **Limits: not fixed.** On one pair each kind has more and more ready ones, so an order can bring the shares near any mix and still leave nothing out. [paper]
- What is fixed besides is what the set itself says: how many things there are of each depth and size, and how many went into each.

## New wording
- Point 5: "**Of two made things, a is before b in every order that leaves nothing out exactly when a went into the making of b. More: any order of finitely many made things that respects the making happens.** (Start items are there from the beginning.)"
- Add: "This is about all orders. One rule fixes more: in rounds a comes before b whenever a is less deep, and under any rule that meets 'every run', with finitely many possibilities at each beat, a comes before all but finitely many things."
- Section 2: "So any two of them go into one later thing: two acts after something other to both is there. In a row d links long that takes d acts, and a depth of about log₂ d. (`linked_is_near`, sixteenth Ellis run; the depth: ELLIS-speed.)"
- Section 3: "**What gets made needs the start, decision 2, and "yes, all of it".** The other answers are not used. **"All of it" contains decision 1:** with two others in the start it says that something is done. So step 63's list keeps two items, the start and one about doing, and the second is now "all" in place of "at least one". F2 as it stands gives the two others; no reading of F2 as performed is needed."
- The reading: "... any two that are there and other (silent ones may be compared too; that leaves nothing). As the question was asked, 'can' meant 'is allowed'. Then decision 1 is still needed."

## Proved here (`Audit26.lean`, core only, no `sorry`)
`before_in_any`, `any_order_happens`, `few_before`, `one_rule_fixes_more`, `start_has_two`, `two_acts_not_enough`. Axioms: at most propext, Classical.choice, Quot.sound.
