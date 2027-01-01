# Audit of Twins.lean and twins/CLAIMS.md (Jan 1, 2027 UTC)

`Twins.lean` rebuilds to the same bytes, `replay.py` runs, and the numbers are as said. All seven theorems are right. Own check: `AuditTwins.lean` (7 results, no `sorry`, standard axioms), `twins48.py`, `twins48.txt`. `Ring.obl` was read and not rerun.

**In one line: claim 7 is wrong in both directions, claim 6 leaves out that the bend is then supplied, and claim 1 answers "must", not "how much".**

**1. Right as an answer to "any reading". It does not answer what was measured.**
- The question says "any reading closed under parts holds a growing share". One counterexample is enough, and step 322 had it: a thread is closed and never holds both twins, however long (`no_twins`). New is that no two others need be left out.
- The 7, 15 and 23 in 100 are about typical things. Nothing here bears on them. Step 326 does: 0.29 at depth 9, 0.03 at depth 20, below 1 in 100 at 724 of 800 depths, back for short spells up to 0.27. So the growth seen at rounds 3 to 5 does not go on.
- Fair answer: "Having the parts forces no twins. How many a typical past holds is a count, and by step 326 it does not grow."
- `the_whole_can_be_a_pick` is outside the question. Under "all of it" with both orders the whole holds all twins. It belongs to claim 6.

**2. Right, and true for every net** (`no_names_any_net`): take any group of renamings of the start items that keep all comparisons. Forced are just the twins of two things that some renaming makes change places (`change_places_both`). Shared turns add nothing for a reading that goes by how a thing was made: a turn changes what the start items mean, and keeps every making and every comparison. For a reading by meanings they are what makes "the same for any two others" true, and then claim 3 holds. If the two SIDES of a making may not be named either, [x, y] and [y, x] of two start items are forced as well, and no more [by hand].

**3. Right, and it says more** (`by_meaning_it_is_all`): such a reading is not only without bends. It is everything that can be made. So no reading by meanings is a part of the whole. That is `AuditOneLine.all_or_nothing_both_orders` for readings. "The same for any two others" is needed: `AuditOnce.Good` with a way round three (x before y, y before x + y, x + y before x) goes by meanings only and holds no twins.

**4. Nearly a definition, and too wide at two places.**
- A ring's sign turns with one twin. So who holds both on a link has no sign there. That is Ellis, run 82.
- "With a name" is not quite it. The way round three names no start item (`AuditOnce.once_that_names_nobody`).
- A set of start items that adds up to nothing has a sign without any twin (step 286, the five axes). So say "a ring of made things".
- "Nothing to do with being closed under parts" is right for the ring. But having the makers does something else: u, v and [u, v] add up to nothing, so beside its makers each single twin is a fact, not a name (steps 244, 286).

**5. Right.** It corrects the framework's "not closed under parts, such as a thread". Only: no bend *of the ring kind*. Each made thing of a thread has its sign beside its makers.

**6. Right, but it leaves out the main thing.** With each two once the whole has a sign for each ring. But which sign is the choice and nothing else (`the_choice_is_free`): for any two held there is another choice as good, with the other twin, and the same things apart from those made from it. Turn the deepest link of a ring, and its sign turns while its places and other links stay. Such worlds are told the same (`Closure.no_sign_without_asking`). Over all choices the sum is 0: that is `all_is_even` again. So the bend is put in by hand.
- *Names:* if x and y change names, the ring goes over into its mirror in the mirror world, with the same sign. In this world the mirror ring is not there (36 rings of three, 171 of four, no mirror). So the sign of a ring is no name. Which ring is there is one.
- *A rule gives its own bend.* If the earlier one always goes first, a ring of four has an odd number of turned links in 8 of 24 orders, and not in half. A ring of six in 408 of 720. So such a world is not "each pick once".

**7. Broken, in both directions.**
- *"From inside nothing shows that it is a part."* True only if the world is asked to be lawful and nothing more. Let its acts go by a clock that treats the twins alike: "in step", by size, or the level of step 302. Then no record of it is ever the past of a thing with two acts or more (`no_past_goes_by_a_clock`, `no_past_is_in_step`), for the twin of its later maker is missing. So where such a rule holds, each past shows that it is a part.
- *"Not testable by what it reads."* It can be found wrong. A past has one thing that all the rest went into. Who holds [x, y] and [y, x] and no more does not hold a thing's past (`not_a_past`).
- *"No end question":* right.
- *"Of the kind of 'counts by depth'":* no. That is a weight on many readers. This says what one reader holds.

## What is old
Each two once, for ever, no twins: `Audit48.once_world` (one x and one y), `AuditOnce.led_world` (other nets, who goes first by meanings). A thread without twins or rings: step 322. Shares and rings in typical pasts: step 326. Both twins even: Ellis. "As soon as anything happens a name matters": `Once.once_leans`. New: any net, `a_reading_is_a_world`, `no_names_pick`.

## Wording
- **1:** "Having the parts does not force twins: a reading can hold one of each two and leave no two out. How many a typical past holds is a count (step 326), and it does not grow."
- **4:** "A ring of made things has a sign only for one who holds one twin on each link. That can not go by what the two mean, the same for any two others: such a reading holds everything."
- **6:** "If each two are compared once, each ring in the whole has one sign. Which one is the choice of who goes first. That is supplied, and both are as lawful and told the same."
- **7:** "If a world need only be lawful, each past is the whole of some world. If its acts go by depth or another clock, no past is. And that one reads one's own past can be found wrong: a past has one thing that all the rest went into."
