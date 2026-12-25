# The weights the bare process gives itself (Dec 25; corrected after audit)

Agent-written, 2026-12-25 (UTC). It builds on the adopted decisions: F2 read as witnessed, reading I, and no priority in the bare frame (`SYMMETRY-PREMISE.md`). Check: `../tools/measure_check.py` (log beside it). No new quotes; the sources are those already cited (Q313 `produce`, Q316 the symmetry rule, Q325 F6). Where a sentence is my reading, it says so.

## The question

Earlier sections had to supply a measure: equal weight per case, or fair switches. The audit flagged that (`../audit-20261224/A.jsonl`, A-04, A-20). The bare process performs every positive comparison, and each performed comparison leaves a new item with profile `produce(u, v)` = u + v. Does it fix its own weights?

## What the counts show

- **Every meaning gets the same number of items, after every round, if every nonzero meaning starts with one item.** That start is a modelling choice: F1 and F7 do not say every nonzero profile is held by an item. From the minimal start of F2 (two items x and y at N = 4), the counts stay unequal: 1, 1, 0, then 1, 1, 2, then 5, 5, 2, then 21, 21, 50, then 2,101, 2,101, 882 (checked). At N = 16: 1, 9, 649, 3,369,609, 90,834,118,503,049 items per nonzero meaning. Checked by recurrence at N = 4 and 16, and by listing every item for three rounds at N = 4.
- **The number follows one rule:** c(r+1) = c(r) + (N/2)·(c(r)² − c(r−1)²). Each nonzero meaning w is the sum u + v for exactly N/2 positive ordered pairs, so every meaning gains alike. Checked.
- Rounds are ordered by need: each round's comparisons need the traces of the round before. There is no clock here, and none is missing.

## The only weights the bare frame allows

- Items with the same meaning can be swapped freely (same comparison row), and the turns carry any nonzero meaning to any other (one orbit). Checked.
- Every meaning has the same number of items. So the symmetries carry any item to any other: checked by brute force at N = 4 after round 1 (9 of 9).
- Applied to a choice of weights, the register's rule (Q316) then leaves one answer: **equal weight on every item.** Seen through meanings, that is equal weight on the N − 1 nonzero meanings.

So, from that start, the measure is not supplied: it is what the no-priority rule leaves (my reading: Q316 applied to weights, as to any deterministic choice). From the minimal start the symmetries do not carry every item to every other, and equal weight per item is not forced.

## What a single reading then gives

A probe reads 1 on a share (N/2)/(N − 1) of the items: 2/3 at N = 4 and 8/15 at N = 16, entropy 0.9968 bit. Checked. It is not exactly 1/2. Over all N meanings a probe is evenly split, but the zero meaning is never produced: a positive comparison of u and v always gives u + v ≠ 0. So the reading leans toward "other" by 1/(2(N − 1)) more than an even split. The cause is that the zero meaning, which every probe reads as 0, is never produced. (Corrected: version 43 called this lean "the share nothing would have taken"; that share would be 1/N.) My reading: otherness is slightly more common than sameness because nothing is never made. As the rank grows, the share tends to 1/2.

## The constant-1 case: withdrawn (corrected Dec 25 after audit)

Version 43 said that with the constant 1 the process fills with nothing. That needed a silent comparison to leave a new item with profile 0. It conflicts with three things:
- "a silent one produces nothing" (`ROOTS.md`);
- reading I's "old meaning", since no item has meaning 0;
- the other branch's definition of a trace's profile as the turned target, which for a silent pair is y.

With the turned target, the share stays 2/3 every round at N = 4 and no zero-meaning items appear (checked). So the flood was an artifact of one reading, and it is withdrawn.

## How this meets earlier results (my reading)

- The finite-law theorem's fair law 2^(−length) needed full support, a supplied pair reader and finite rank. The bare process gives near-fair single readings with none of those, off by the missing zero meaning.
- The equal weights here are on items and their meanings. They are not the "equal weight per case" used in the evenly-split check of "Following the math", which is about cases in a record class. Whether the two coincide is not shown.

## Limits

- Single readings only. Joint readings by two probes are not independent under this measure; not worked out here.
- Exhaustive at N = 4 for three rounds; recurrence at N = 4 and 16.
