# How far the local normal form goes

## A six-nine obstruction at cap 23

Suppose a shortest word in the chosen lexicographic normal form has no gathered silent block longer than 23. This is a **conditional** result for the next budget. Every six consecutive nines must have at least two interior zeros. With none, grow at one end. Seven nines with one zero require at least 24 letters by the [count](Transport.md#the-21-letter-test), as do eight without a zero. With one zero at six, [six.cpp](six.cpp) exhausts the placements of interior threes, eights and the zero. It tries every normalized left group on both sides and within the run. [No trial](six.txt) has lex-minimal silent residual. Thus five nines always have at least one zero.

The [cap-23 table](cap23.txt) then excludes a missing three in the second gap. From now on all gaps contain their three. Each six-nine run has four prospective eight positions and at least three hits. Missing eights are isolated. Any gap between two adjacent eights that straddles a missing eight must contain a zero, since a four-position window around the omission has three eights and requires two zeros. Even if the adjacent eights have consecutive positions, a missing zero forces both neighbouring prospective eight positions occupied by the same count. Take the six nines for these four positions. The missing zero is the middle one of three prospective zeros. There is a zero on each side. A five has to separate them because otherwise the gathered length is at least $6+7+5+4+2=24$.

## Moving an entire subgroup through a single five

Each of the two overlapping five-nine tests for this missing middle zero has just one zero present. Left groups in the overlap must coincide. The [generator](slide.py) joins the lists 8 then 7 from the cap table. It also tests reversal with both possible incoming six bits. Reversing the groups moves a six to the previous one in the original orientation, skipping all groups consisting of a four alone. Counts and length are unchanged. Eight trials remain.

In the resulting six-nine window retain the unique separating five. There is at most one by the gap rule. External fives slide out past the outer edges. All tens can be pushed to one side or the other of the single five, and 2 and 7 move out as well. Place the five immediately after the first zero. This gives a contiguous representative $P\,5\,Q$. For every word $D$ on $1,3,4,6,8,9$ we have
$$P\,5\,Q=(PD)\,5\,(D^{-1}Q).$$
Enumerate the 51,840 subgroup elements by a breadth-first tree. Update both $PD$ and $Q^{-1}D$ along the same tree edges. Add their minimum silent scores, ignoring unknown entries beyond depth 30. Only an actual strict improvement rejects a candidate. Counts fit radix 32 for compared totals of length below 32, and longer explored sums cannot improve. [slide.cpp](slide.cpp) rejects all eight. Thus even at cap 23 **no zero can be missing**. With the zeros present a missing five surrounded by four consecutive eights is excluded by entry 9 of the cap table applied to three eights spanning the two zeros in question.

## A genuine failure of this strengthening

For a missing eight, overlap the three five-nine tests placing that omission at the right, middle and left positions. Each has two eights and one zero. Reversal reduces 48 compatible left strings to 45. Each of the two six-nine tests now has three eights and two zeros, with a separating five. Without the five the length is at least 23, with equality requiring no six, impossible by [the six-free table](../22/twins.txt). Apply the same subgroup test.

All 90 such tests survive. [Log](slide.txt) records the surviving words followed by the aggregate. They are the first 90 generated inputs in order. This establishes failure of the specified local screen. There is no existential inference about a global return. In particular feeding only the perfectly alternating words to the next cyclic solver would leave a gap.
