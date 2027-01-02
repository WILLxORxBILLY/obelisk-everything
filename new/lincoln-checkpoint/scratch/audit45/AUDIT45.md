# Audit 45: "Is the whole of all that is there one of the things in it?"

Date: Dec 31, 2026 (UTC). Checked: `whole/EVERYTHING.md`, `Everything.lean`, `everything.obl`, `whole.py`. Nothing outside this folder was changed.

## Verdict
**The theorems hold. "The register has the word" does not, and "the first thing made stands for everything" is false at the moment it is made.** What is true: at the end of each beat, in the bare frame, comparing cannot tell [x, y] from the whole. That is a match at chosen moments, for one start. It is not a word for "everything present now".

Rebuilt: `Everything.lean` and what it imports, no `sorry`; `everything.obl` all satisfied; `whole.py` the same table. Mine: `Audit45.lean` and `Audit45Use.lean`, core, no `sorry`; most with no axioms, the rest at most propext, Classical.choice, Quot.sound.

## 6 first: the thing is itself one of all
This is where it breaks.
- **Let c mean the whole. Make c once more, and the whole is nothing** [`making_it_ends_it`]. Make it once more again, and c means the whole again [`its_twin_brings_it_back`].
- So with x, y and [x, y] there, the whole is nothing, and [x, y] does not mean it [`not_at_first`]. It does when [y, x] has come too.
- An even number of copies does no harm. An odd number does. At the end of each beat it is even (2, 2, 50, …). That is why it works there.

## 1. More than "x + y = x + y"? What is the use?
`the_first_thing` is round 43's `the_whole_is_the_start` and one line of adding. The use has three parts.

**For the finite mind: none.** `Whole.compare_with_the_whole` works because the answer to "is x other to the whole?" changes as things are made. "Is x other to [x, y]?" is yes for ever. A finite mind told that, or told the same of any one thing, leaves something out [`one_thing_is_no_news`]. The whole is news just when no one thing keeps standing for it.

**For a law: no look at the whole is won.**
- *u is compared with [x, y].* That is an act between two others like any other. It breaks nothing, neither "only those two" nor P1.
- *Whether u and v are compared is made to hang on "is u other to [x, y]?"* That asks a third thing, so it breaks "only those two". It also favours one of three meanings, so it breaks "no names". And it leaves out two others: [x, y] with x [`a_law_that_asks`]. P1 is not broken: it is a meaning, and it is present.
- *And it would not see the whole anyway,* only what the whole means at the end of a beat, which never changes.

**One thing is won.** What a makes with a thing that means the whole means all the rest: all that is there but a [`the_rest`]. Any law of the pair allows that act. So "everything but me" is made by an ordinary act, at the end of a beat.

## 2. "The register has the word"
Not fair. A word for "everything present now" has to be right at each "now" and for each start.
- No thing means the whole both before and after the first act [`not_one_word`].
- No thing means it both for x, y and for x, x, y [`not_for_two_starts`].
- One has to know the start, and that a beat has just ended. Neither is told by comparing (EVERYTHING.md says so itself, line 46).
- **What holds at every moment,** also one act at a time: the whole is nothing, or it means x, or y, or [x, y] [`at_any_moment`]. Which one, that changes. By chance, one act at a time, each has a quarter of the moments (200 runs of 1,500 acts, `own.py`).

So the chain's sentence, "no word for 'everything present now'", stays.

## 3. The three sorts
Right as an "or", **not exclusive.** Take x, y and z, with z silent to all: the whole is one thing, [x, y], and also two silent things side by side, z and [x, y] [`sorts_overlap`]. A form that does exclude: `three_sorts`. Line 13 says "need", which is right. Lines 10 and 38 say "one of three" and "when it is no one thing", which fits only the exclusive form. The table is exclusive as the program counts it, and right. "Two or more" is needed: with six items, 751 of the 11,703 need three (`six.py`), for example three pairs.

## 4. One world only
The theorem and line 15 are right: both worlds must have a say. **Line 39 is wrong:** "a thing that stands for everything needs one world". Beside x and y put u, v and a third that means what they make. Those three add up to nothing, two worlds are there, and [x, y] means the whole [`quiet_world`].

## 5. Copies
From x, x, y it is y that means the whole, for ever, and [x, y] never does [`copies`]. From n x and k y: both odd, [x, y]; one odd, that start item; both even, nothing. The table has these cases, since copies are items with the same net. The text should say it.

## 7. In the chain already?
- `the_first_thing`: round 43 (line 115), plus x + y.
- `nothing_one_or_more`: round 41's `at_once_or_silent`, said of the start.
- `one_world_only`: round 42's `to_tell_is_to_join`.
- That with x, y, [x, y] the whole says nothing: round 43, `three_say_nothing`.
- Not found there: that a thing can mean the whole; what follows from its being one of all; `the_rest`.

## 8. "The least, so forced"?
No. But step 3 says "In the bare frame none" of collisions and then names one: "everything answers [x, y] as it answers the whole". Two different things answered alike is a collision. So step 4, "nothing is missing", does not follow. What is missing is "now".

## Replacement wording
- **Line 7:** "In the bare frame, at the end of every beat, yes: what x and y make then means the same as all that is there, taken together. Not at the moment it is made: with x, y and [x, y] there, the whole is nothing. It takes [y, x] too."
- **Line 8:** "That is not a word for 'everything present now'. No one thing means the whole at each moment, nor for each start. At any moment the whole is nothing, or it means x, or y, or [x, y]; which, changes."
- **Line 10, end:** "So at least one of three holds; more than one can." Or use `three_sorts`.
- **Line 21:** "*Collision.* In the bare frame: [x, y] and the whole are answered alike at the end of a beat, and not in between."
- **Line 22:** "*Required?* A word for 'everything present now' has to be right at each moment. No thing is. So it still comes from a view."
- **Line 39:** "a thing that stands for the whole needs that only one world has a say in it."
- **Add, use:** "What a makes with a thing that means the whole means all but a. For a finite mind the thing is no use: its answer never changes. A law that asks it about two others breaks 'only those two'."
- **Add, copies:** "From x, x, y it is y."
