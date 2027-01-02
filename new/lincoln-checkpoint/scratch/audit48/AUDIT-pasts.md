# Audit of agr/CLAIMS.md: pasts that agree (round 59; Jan 2, 2027 UTC)

`PastBounds.lean` compiles with exit 0. All three theorems are right and say what is claimed. Own check, coded apart in C so that larger nets fit: `pasts48.c`; all that can be made, drawn evenly: `makeall48.py`; output: `pasts48.txt`. Your counts come out again to the last digit or nearly (16^3: 1.9, 3.8, 7.4, 14.5, 28.3, 55.6, 109.5).

**In one line: the counts stand, claim 2 can be said more firmly (it settles near 2.25), claim 4 does not hold: a rule that knows nothing of places fills a ball too, and "next" is no name.**

## Is it the world of 406 and 410?
A mutual world of 410, yes: each line is acted on once, both go on with one meaning. Added is one beat for all. It matters for how fast, not for D:
- By 410's rule (one meeting at a time, every pair of others alike) the lines do not keep step. What has grown touches more, so it meets more. After two meetings for each line on average the mean is 255 start things, not 4 (32^3). So "doubles each round" is yours only, and a mean over the lines says nothing there.
- Line by line, by count, D is the same before the net is full: 1.97 at 21 start things, 2.23 at 44, 2.31 at 86, 2.37 at 187.
Steps 426 and 430 are not pushed. I can not say if their measure is yours. From the line's own middle in place of its own place D is the same.

## Claim by claim
**1. Right.** The bound is for your rounds.

**2. Right, and more can be said.** On 64^3 (262,144 lines) D by rounds 4 to 8 is **1.85, 2.02, 2.13, 2.19, 2.22.** The steps get smaller by half each time, so it looks to settle near 2.25. The count goes up 1.98 times and the size 1.36 times, both steady. 56^3 gives the same. What rises further on small nets is the net closing: 3.02 at round 7 on 16^3, 2.19 on 64^3. Use rounds only as long as the size is below a quarter of the edge. Seen up to 216 start things, not proved.
*"The same as make-all" is fair, and no coincidence.* Things of all that can be made, drawn evenly without an edge: 1.86, 1.96, 2.05, 2.10 at depths 4 to 7 (another way to draw: 1.84, 1.97, 2.09, 2.22). It is one process: two of one age, other to each other, nearly nothing in common (count ratio 1.96), are joined. That pasts agree does not enter.

**3. Counts right.** On 40^3 D falls 3.80, 3.73, 3.53, 3.37 at rounds 8, 12, 16, 20. Above 3 since the ball gets denser as it grows. "Toward 3" is fair: the box bounds it from above in the end. But the result is put in: who hears only from next places hears from a ball. Say so.
*Not a name.* The bottom of a line is in how it was made (decision 2), and "next" between two start things is "other". So the rule is: two lines may meet if their tips are other and their first start things are other. That keeps every renaming of the start that keeps comparisons. It looks at the two only. What it gives up is decision 4, "what they mean only". Steps 414 and 422 speak of laws by meanings, and there they hold.

**4. Broken.** Rule tried: any two that are other may meet, and each takes the one that has the most start things in common with it. No places in it. On 32^3 D from the own middle is 2.64, 2.88, **3.08, 3.29, 3.41** at rounds 6 to 10, at sizes far below the edge (3.6 of 16). So it fills a ball as well as "next" does. What fills is that those meet whose pasts overlap. This rule too reads how things were made, and it compares candidates, which gives up "only those two".
So 3 and the name of places are not one item. What both rules give up is "what they mean only".

**Lean.** `past` is the union step as in the program. `partner` need not be mutual, so the theorems hold for more. The places there have no edge; the program's net closes.

## Wording
- **2:** "If any two that are other may meet, the count goes as the size to the power 2.2, and it looks to settle near 2.25. That is as for all that can be made, for it is the same joining."
- **3:** "If only lines that began next to each other meet, the past fills a ball, as it must. That rule names nothing. It gives up 'what they mean only'."
- **4:** "A past fills a ball when those meet whose pasts overlap. Meetings at next places bring that, and so does choosing who shares most. Reading meanings only gave about 2.25, in the one rule tried."
