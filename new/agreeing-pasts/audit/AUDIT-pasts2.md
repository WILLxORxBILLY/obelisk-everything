# Second pass on round 59: does a rule by meanings fill, and what does decision 3 allow? (Jan 2, 2027 UTC)

Own runs with `pasts48.c` (modes 4, 5, 6, 8), output in `pasts2-48.txt`. Your overlap numbers come out again.

**Verdict: claim 4 as written is broken twice. But a corrected form of it stands, and it is sharper.**

**Break 1: a rule that decides each pair by the pair alone fills as well.** "Meet if other, and if at least this part of the smaller meaning is shared" (or one of them is still a place or two). D from the own middle:
| Part shared | Net | D | Size then (quarter edge) |
|---|---|---|---|
| a half | 32^3 | 2.96, 3.17, 3.33, 3.50 at rounds 12, 14, 16, 18 | 3.2 (8) |
| a quarter | 40^3 | 2.79, 3.00, 3.21, 3.37 at rounds 12, 14, 16, 18 | 5.2 (10) |
| a tenth | 40^3 | 2.69, 2.83, 2.97, 2.98 at rounds 12, 14, 16, 17 | 6.9 (10) |
A fixed number of places (4) does it for a while only: 2.8, then back to 2.5.

**Break 2: shared places are not read from meanings alone.** In this chain "no names" means that no shared turn changes the law (step 79). A turn changes how many places two meanings share: p and p + r share one; turn by y, next to p only, and they are p + y and p + r + y and share two. To count places one must know which meanings are the start things. That is the list of step 414, or a look at how things were made. So neither your "overlap" nor the rules above are allowed by decisions 3 and 4, in either reading.

**What stands.** Rule tried (mode 8): any two others may meet, and each takes, of those, the one that is other to the most of the SAME lines. That is read off the table of comparisons among the lines that are there. No places, no start things, no turn changes it. But it looks at the company. **It fills:** on 32^3 D is 2.83, 3.16, 3.44, 3.70, 3.81, 3.86 at rounds 6 to 11, at size 4.0 with a quarter edge of 8; 24^3 the same.
And step 79 (`only_two_laws`): a law with no names that looks at the pair only is "never" or "when they are other". So for the settled reading there is just one rule of meeting to try, and with partners by lot it gives about 2.25. So "in the rules tried" can go on that side. That the partner is by lot is put in.

**"D goes to 3" is not what one sees.** D passes 3 and is 3.5 to 3.9 at the end, in every filling rule. That is the ball getting denser. Say it by the part of the ball that is filled: by lot 14 in 100 at round 6 and 8 at round 8, falling. Most shared places: 26, then 33. A quarter shared: 37, then 41. A half: 46, then 71. Same others: 38, then 49. D must come down to 3 when the ball is full. Not seen here.

## Wording
- **4:** "A law with no names that looks at the pair only can say just 'when they are other' (step 79). With partners by lot, pasts stay thin: power about 2.25, and they fill ever less of their ball. A law with no names that also looks at the company can fill: if each meets the one that is other to most of the same lines, the past fills half its ball by round 11 and more with each round. So whether pasts fill space turns on the two readings of decision 3, and the settled one does not fill. Rules that count shared places fill too, also pair by pair, but they read which things are places."
