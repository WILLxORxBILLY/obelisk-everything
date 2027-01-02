# Can anything in the world tell what made it?

Date: Dec 31, 2026 (UTC). After audit 43 (`audit43/AUDIT43.md`). Nothing in the repository was changed.
**Why this was open.** By decision 2 the record keeps who made what: [x, y] and [y, x] are two things with one meaning. The supplied list has three questions on what a "view" reads of that. It does not ask what one who is inside can read of it.

## Answer
**Not by comparing one thing with one thing. What can be told that way is who could have made a thing like it, from some start: all that is other to it, and nothing else. To be other to a thing is to be a thing that could have made it.** [`could`, no axioms; `Audit43.some_start`, no axioms]
**But who can ask about all that is there at once, and knows the start, can tell more: all that is there, taken together, always answers as the start did.** [`Audit43.the_whole_is_the_start`, no axioms]

*One with one*
- **Either way.** If p could have made c, then c could have made p [`either_way`]. So this does not tell which of the two came from the other.
- **In the basic world:** once x and y have made their first thing, each of the three could have been made by the two others [`one_of_three`, no axioms].
- **What can be told: who did not make it.** All that is silent to it.
- **Further back.** All that is in its own world could stand in its past, one step back or two. Nothing of another world could. So for a thing that is other to something, what could stand in its past is just its world [`past_is_world`, no axioms]. A thing silent to all has no possible past [`Audit43.alone`].
- **With one maker in hand:** who has a thing and knows one of its makers knows what the other one means [`the_other_maker`, no axioms].

*One with all*
- Let every two others make in both orders. Then [u, v] and [v, u] cancel in the whole. So whenever every pair that has made has made in both orders, as at the end of every beat, the whole answers as the start. In between it is off by one meaning for each pair that has made in one order only, and by no more [`Flight.off_by_what_is_in_flight`].
- From one x and one y: x is other to the whole, y is other to it, [x, y] is not, after any number of beats [`the_whole_tells`]. So the whole tells which kind was not there at the start.
- With only three things there, x, y and [x, y], the whole is silent to all [`three_say_nothing`].
- What is read is which meanings the start had an odd number of times. One has to know the start. From x, x and y the same reading is wrong of y and of [x, y] [`not_without_the_start`].
- Later it tells kinds, not things: [y, [x, y]] was made and means x, so it answers as x does.
- The register has no word for "everything present now" (chain, at `Whole.compare_with_the_whole`). So this reader is a view.

## By the algorithm
1. *Admissible.* Any making of c by two others.
2. *Kept from inside.* What each thing answers to each other thing.
3. *Collision.* c made by u and v, and c' made by p and [p, c]. Everything answers them alike.
4. *Required?* Decision 2 asks that the two be two things. So the record has to hold more than comparing gives. It does: who made what.
5. *Enough to add,* to see one step back: one of the two makers, kept as such, or that there was none. It gives what the other one means, not which copy, nor who was named first. I do not say it is the least.

That the arrow is in the record and not in the comparing is in the chain already (F13, line 26; steps 60, 100; round 27).

## What it fits
- Round 37: in a finished world "other" is "the order of the two turns matters". Now also: "could have made".
- Round 42: a world is what hangs together. Now also: what could stand in one another's past.
- Supplied list, the three questions on a view: a reader who compares one with one answers yes, no, no: a third drops out, the sign is not read, and whether a thing was made is not read.

By program: all starts of two to five items, 118,474 pairs of meanings: "other" and "could have made" never disagree; what stands in the past at all stands there one step back (65,124) or two (48,502) [`past.py`]. The whole: every start of two to four items with others, 213 beats, no exception [`whole.py`]. `.obl`: `past.obl`, on a row of four.

## Limits
- What is ready and what is done tells the age of things, if a view gives it. Comparing does not show it (`Seen.ready_not_seen`).
- "Could" is said of a world in which all that others make is there. Part way, [p, c] may still be missing. And it is a thing that means what c means, not c itself.
- "p + (p + c) = c" is elementary. New, as far as we found in the chain: the "if and only if", that the past is the world, and that the whole never leaves the start.
- What a clock is, is not touched. Billy has said that will be treated differently.

## What I had wrong in the first version
- The plain "No": the whole tells.
- "What could stand in its past is its world": not for a thing silent to all.
- "The least added distinction": enough, not shown to be least.
- "Sees none of the three": it answers yes, no, no.
