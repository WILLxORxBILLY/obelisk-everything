# Is the whole of all that is there one of the things in it?

Date: Dec 31, 2026 (UTC). After audit 45 (`audit45/AUDIT45.md`). Nothing in the repository was changed.
**Why this was open.** The chain says that the register has "no word for 'everything present now'", and that such a word comes from a view (at `Whole.compare_with_the_whole`). Round 43 used such a reader: ask a thing if it is other to all that is there at once.

## Answer
**In the bare frame, at the end of every beat, yes: what x and y make then means the same as all that is there, taken together.** [`the_first_thing`, no axioms]
**Not when it is made.** With x, y and [x, y] there, the whole is nothing. It takes [y, x] too. [`Audit45.not_at_first`]
**So it is no word for "everything present now".** No thing means the whole both before and after the first act [`Audit45.not_one_word`]. At any moment the whole is nothing, or it means x, or y, or [x, y]; which one, changes [`Audit45.at_any_moment`]. The chain's sentence stays.

- *Why it slips:* the thing is itself one of all. If c means the whole and c is made once more, nothing is left [`Audit45.making_it_ends_it`]. Once more again, and c means the whole again [`its_twin_brings_it_back`].
- *It hangs on the start:* from x, x, y it is y, and never [x, y] [`Audit45.copies`]. No thing serves for both starts [`not_for_two_starts`].

From any start, at every such moment, the whole is what the same few things mean together: made by twos from the start, all silent to each other [`the_same_few`]. So at least one of three holds [`nothing_one_or_more`]. More than one can: with x, y and a silent z the whole is one thing, and also two silent things [`Audit45.sorts_overlap`]. In the form where just one holds [`Audit45.three_sorts`]:
1. the whole is *nothing;*
2. it is not nothing, and *one thing* that can be there means it;
3. *no one thing* means it. Then it is two or more silent things side by side.

**One thing cannot stand for the whole of two worlds that both have a say in it:** it would link them [`one_world_only`, no axioms]. A second world that adds up to nothing does no harm [`Audit45.quiet_world`].

## By the algorithm
1. *Admissible.* Any thing c, asked if it can stand for all that is there.
2. *Kept.* What everything answers to all that is there at once.
3. *Collision.* In the bare frame [x, y] and the whole are answered alike at the end of a beat, and not in between.
4. *Required?* A word for "everything present now" has to be right at each moment. No thing is.
5. *Added, if one wants the word:* it still comes from a view.

## What it is good for
- **"All but me" is made by an ordinary act.** What a makes with a thing that means the whole means all that is there but a [`Audit45.the_rest`]. It is an act between two others.
- *Not for a finite mind.* "Is x other to the whole?" is news, for it changes. "Is x other to [x, y]?" never changes, so a mind told only that leaves something out [`Audit45Use.one_thing_is_no_news`].
- *Not for a law.* To compare u with [x, y] breaks nothing. To let [x, y] decide if two others are compared asks a third thing: that breaks "only those two" and "no names", and leaves out two others [`Audit45.a_law_that_asks`].

## How often
All starts of two to six items with some two others, at the end of a beat [`whole.py`]:
| Items | Starts | The whole is nothing | a start item again | a made thing | no one thing |
|---|---|---|---|---|---|
| 2 | 1 | 0 | 0 | 1 | 0 |
| 3 | 7 | 1 | 3 | 3 | 0 |
| 4 | 63 | 7 | 18 | 22 | 16 |
| 5 | 1,023 | 63 | 230 | 430 | 300 |
| 6 | 32,767 | 1,023 | 5,025 | 15,016 | 11,703 |

`.obl`: `everything.obl`, two beats, 4 and 12 things, all made by the language's own `produce`. It also shows that with x, y and [x, y] the whole is nothing.

## Known before
`the_first_thing` is round 43 plus x + y. The sorts are round 41's. One world is round 42's. New, as far as we found in the chain: that a thing can mean the whole; that its own copy undoes it; "all but me".

## What I had wrong in the first version
- "The first thing made stands for everything, for ever": not when it is made, and not in between.
- "The register has the word": it does not.
- "In the bare frame no collision": there is one.
- "It is one of three": more than one can hold.
- "A thing that stands for everything needs one world": a second one may be there, if it adds up to nothing.
