# Audit 43: "Can anything in the world tell what made it?"

Date: Dec 31, 2026 (UTC). Checked: `past/PAST.md`, `Past.lean`, `past.obl`, `past.py`. Nothing outside this folder was changed.

## Verdict
**The theorems hold. The plain "No" does not.** It is right for comparing one thing with one thing. It is wrong for one who knows that the start was one x and one y and may compare with all that is there at once. Three more lines need a repair: 11, 21 and 29.

Rebuilt: `Worlds.lean`, `Past.lean` (no `sorry`; `could`, `one_of_three`, `past_is_world` with no axioms; `either_way` uses propext). `past.obl`: all satisfied. `past.py`: same numbers (118,474; 0; 65,124 and 48,502). Mine: `Audit43.lean`, no `sorry`; no axioms, except `on_one_pair` (propext).

## 1. Other ways to tell
**The whole.** Ask each thing: are you other to all that is there, taken together?
- If each two make in both orders, [u, v] and [v, u] cancel. So what anyone answers to the whole is what it answers to the start, for ever [`the_whole_is_the_start`].
- From one x and one y: x yes, y yes, [x, y] no, after any number of making steps [`the_whole_tells`; `beats.py`, five beats]. After the first beat this tells which things were made.
- Later it tells only which *meaning* was not there at the start. [y, [x, y]] was made and means x, so it answers as x does.
- With just three things there, x, y and [x, y], the whole is silent to all [`three_say_nothing`]. Then it tells nothing.
- One has to know the start. From x, x and y the same reading is wrong of y and of [x, y] [`not_without_the_start`]. Of the 22 starts of two to four things on one pair with two meanings or more: right 9, wrong 9, whole silent 4 [`ready.py`].
- One also has to be able to ask it. The chain says (line 456) that the register has "no word for 'everything present now'", which comes from a view. The same line has "Two made at once of one meaning cancel".

**Counts.** From one x and one y the counts are (1, 1, 2), (5, 5, 2), (21, 21, 50). The number of x and of y stays odd, that of x + y even. That is the whole again. Any counts could also be a start, so counts alone do not say that anything was made. If one knows that just one beat has passed, the counts did give back the start in every case tried (all starts with up to 69 of each) [`counts.py`]. Not proved.

**Ready or done.** Yes, it shows part of the past, if someone can read it.
- At each beat the newest things are those with which nothing is done yet (`ready.py`, three beats). That gives the age.
- After the first beat only x with y is done, so it gives the makers too. At the second beat four done acts fit each new thing; at the third, 20 or 50. So it no longer gives the makers.
- No one inside reads it by comparing: `Seen.ready_not_seen` has two worlds with the same counts, "x with y" done in one and ready in the other. What is done is the record under another name.

**Depth, sign, charge.** Depth and sign are read off the record, not by comparing (steps 100, 104, 176). Charge goes with the meaning, so it tells nothing more.

## 2. `one_of_three`
Right, by meaning, also with only three things there: for x take y and [x, y], and what they make means x. "Nothing in it tells which one was made" is right with three things there. Once [y, x] is there too, the whole tells, if the start is known.

## 3. "Could"
Holds in the stronger sense, if the start is free. For p other to c there is a start with nothing like c in it, and with all else, from which p and a q that is there first make a thing like c [`some_start`]. From a *given* start it does not hold: with x and y at the start, no one made that x. So "could" has to say "from some start". And it is a thing that means what c means, not c itself: by decision 2 c has its own makers.

## 4. `past_is_world`
The Lean asks that p is other to something. PAST.md line 11 leaves that out. A thing silent to all is in its own world and can not stand in its own past [`alone`]. Part way: line 35 says it.

## 5. "The least added distinction"
Not earned. One maker is *enough*. On one pair comparing already gives the two makers' meanings, if the thing was made [`on_one_pair`]; what is missing is one yes or no: was it made? In general the two makers without saying which was kept is less than one maker marked. And one maker gives the other's *meaning*, not which copy it was and not who was named first.

## 6. The three questions
Line 29 is wrong as worded. The first question (CHAIN.md line 1973) is whether a third that goes into both makers drops out. For one who compares it does: `[[s, c], [t, c]]` and `[s, t]` have one meaning (480 cases on two pairs, none fails). So the answers are yes, no, no. The two noes are not new (steps 60 and 104; line 564: "No item can read it (step 60), nor the sign (step 104)").

## 7. What is new
- *Not new:* the arrow is in the record and not in comparing. F13, line 26: "In the pure fragment no observable distinguishes `a` from `[[a,b],b]` except cost and trace." Also steps 60 and 100, and round 27.
- *New in PAST.md, as far as I found in the chain:* "other" if and only if "could have made"; what could stand in a thing's past is its world.
- *New here:* what anyone answers to the whole never leaves the start; `some_start`.

## Replacement wording
- **Line 7:** "Not by comparing one thing with one thing. What can be told that way is who could have made a thing like it, from some start: all that is other to it, and nothing else."
- **Line 9, last sentence:** "Comparing one with one does not tell which was made. With both [x, y] and [y, x] there, comparing with all that is there at once does, for one who knows that the start was one x and one y: x and y are other to it, what they made is not."
- **Line 11, last sentence:** "So for a thing that is other to something, what could stand in its past is just its world. A thing silent to all has no possible past."
- **Line 21:** "*Enough to add:* one of the two makers, kept as such, or that there was none. It gives what the other one means, not which copy, nor who was named first. I do not say it is the least."
- **Line 29:** "a reader who compares one with one answers yes, no, no: a third drops out, the sign is not read, and whether a thing was made is not read."
- **Line 34:** "'Tell' is by comparing one with one. Comparing with the whole tells more, and what is ready or done tells the age, if a view gives them."
