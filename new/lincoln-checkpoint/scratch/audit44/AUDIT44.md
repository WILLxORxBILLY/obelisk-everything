# Audit 44: "How many things are there in all?"

Date: Dec 31, 2026 (UTC). Checked: `howmany/COUNT.md`, `Count.lean`, `count.obl`, `count.py`, and `past/Flight.lean`. Nothing outside this folder was changed.

## Verdict
**The theorems hold, and more than COUNT.md says is now proved. "All of it has a number" is a name for something plainer: remainders settle.** It is not "how many". Three x and three y show it: there all the settled digits of all of it are 0, the same as for nothing at all.

Two things have to be said that are not: the chain has left these numbers out before (step 71), and the equation is step 130's.

Rebuilt: `Count.lean` and `Flight.lean`, no `sorry`; `count.obl` all satisfied; `count.py` the same. Mine: `Audit44.lean`, core, no `sorry`; axioms at most propext, Classical.choice, Quot.sound.

## (a) Flight.lean
- The two theorems are right.
- **`Run` is wider than its text.** It lets [u, v] and [v, u] both be made and both still count as in flight [`too_wide`]. It also lets an act be done twice, and by things that are not there. That does no harm to the theorem, which holds for all of these. But "the pairs in p have made in one order only" is not what `Run` says.
- **Repair.** For every run in which each act is between two that are there and is done once, there is a `Run` in which p is just the pairs made in one order only [`honest`].
- **"One meaning for each pair, and by no more"** is a sum. Two pairs in flight that make the same meaning cancel [`two_cancel`]. So the whole can answer as the start while pairs are in flight.

## 1. Is "it has a number" fair?
As a statement on remainders, yes. As an answer to "how many", no.
- **The honest sentence:** what lies deeper than t comes in full groups of 2^(t+1), or a multiple of that, that differ only in who was named first. So the remainder of the count, divided by 2^(t+1), no longer changes.
- **Three x and three y:** kind x ends in …1111, kind "both" is 2, and the total is a multiple of 2^(t+1) at each level t [`three_and_three_things`]. 6, 24, 240, 32640: the amount grows, the digits go to 0.
- One x and one y: the only ordinary number with a = 1 + 4a³ is about −0.76. It is no fraction, so the digits never go round in a repeating pattern.
- **As an amount there is an answer:** as many as there are whole numbers. Each level is finite, and each thing is in one (`level_is`).
- The start has to be finite.

## 2. "It does not hang on how one counts"
**False as a heading, true with the condition.**
- *Proved in Lean, any start with copies, any net:* a thing with k makings has 2^k forms, all different [`how_many_forms`, `each_once`]. Two heaps of whole groups, each with all things of fewer than k makings, end in the same k digits [`any_way_of_counting`].
- *Groups not whole:* one act at a time the count goes up by one. So its last digit changes at each act, and it ends in every row of digits again and again [`one_at_a_time`]. In such a run nothing settles, at any time.
- So the number does not belong to the things alone. It belongs to the things and their groups. "After t levels" is a cut by depth, not a moment in a run, unless all that is ready goes at once.

## 3. D1 and the small end
**Put in.** D1 says that a query "yields exactly one bit" (D1, line 7). It says nothing of numbers, and not which questions to ask. "Is it more than N?" is also one bit, and it settles too: yes, for every N.

What is earned is the *two*, and it comes from decision 2:
- For one x and one y the digits all settle in base b just when b is a power of 2. [on paper: for an odd prime p the rule keeps the p-part of the distance to a limit as it is, so it never closes in; and the limit is no whole number, so it is never reached]
- Base 3: the remainder goes 1, 1, 2, 0 without end [`base_three`]. In base 13 the last digit does settle, the last two do not [`bases.py`].
- **Other starts:** if each kind has a multiple of n in the start, base n works too [`other_bases`]. Three x and three y settle in base 3.
- So: 2, 4, 8, 16, … are the bases that work for *every* start.
- Also the other way: with one thing for each two, a start of two x and two y still settles in base 2 (program). So `one_each` is about one x and one y.

## 4. `remembers`
Right, with the digits of every kind and with the same kinds and net. **The total alone does not tell the start.** x, x, y and x, y, y have the same total at every level [`total_does_not_tell`]. And not only by change of names: a start of n x+y, 2n + 3 x and 2n + 3 y has the settled total n, the same as n single things that make nothing [on paper; program for n = 0 to 5].

## 5. Larger starts
`val` is right for the things of any start, copies too, on any net [`rule`]. So the last limit of COUNT.md can go. And the digits settle for the things themselves [`any_start`].
**A slip:** line 36 says this "is shown by program". `count.py` lists things one by one only for one x and one y. For larger starts it runs the rule and lists nothing. I listed them: 5,698 levels, starts of one to four items with copies, none wrong [`things.py`].

## 6. Is it in the chain?
Not the settling. But three parts are, and COUNT.md should say so.
- **Step 71:** "Without order there are other completions (the p-adic numbers). They cannot keep the order of shares, so the chain excludes them." That is about shares, not counts, so it is no contradiction. But this note takes just such a limit. Step 71 also says that taking limits at all is one supplied bit.
- **Step 130:** its equation, with weight 1 for each start item, is a = 1 + 4a³. There the total is finite only up to weight 1/(3√3). It also has the count 4^k C(3k, k)/(2k + 1) for kind x with 2k makings, where the 2^(2k) can be seen.
- **Step 156:** "One depth more gives S(d) + 2 × the sum of …" is the rule. Step 58 has the counts.

## 7. "2-adic, Hensel, standard"
Right. [from memory, not looked up]

## 8. "The least, so forced"?
Not here. Two near it: line 18 ("D1 … A number is then read bit by bit") and line 19 ("Nothing is added"). Line 34 says the opposite of line 19: "That a number is read from the small end is my reading."

## Replacement wording
- **Line 7:** "As an amount: without end, as many as there are whole numbers. But the remainders settle. Take a finite start. After t levels of making, the remainder of how many things there are, of each kind, divided by 2^(t+1), never changes again. In binary: the last t + 1 digits stay. Read so, 'all of it' has a number. It does not say how many: for three x and three y it is 0."
- **Line 10, add:** "The total alone does not."
- **Line 18:** "*Required?* No. That a number is read by its remainders is put in. That it is by twos comes from decision 2: only powers of 2 work for every start."
- **Line 19:** "*Added:* reading from the small end, and a limit without order. Step 71 left such limits out for shares."
- **Line 21, heading:** "It does not hang on how one counts, as long as groups are kept whole." **Add:** "One act at a time they are not, and then no digit settles."
- **Line 30, add:** "The equation is step 130's, with weight 1; the rule is step 156's."
- **Line 36:** "`val` counts the things of any start, with copies, on any net [`Audit44.rule`]."
- **Flight.lean, line 4:** "p: pairs that have made in one order and are kept as in flight. Every run that does each act once has such a p with just the pairs made in one order only." **Line 5:** "off by the sum of what the pairs in flight make; equal ones cancel."

## New and not new
- *New, as far as I found in the chain:* that the remainders settle; that whole groups are what it rests on, for every start and net; that all of it can have the number 0; that only powers of 2 work for every start.
- *Not new:* the rule (steps 58, 156), the equation (step 130), numbers read this way (Hensel), and that they keep no order (step 71).
