# The remaining obstruction

**tracker #226** (continued). Agent-written, 2026-11-14; rewritten after the adversary's first
review and corrected after its second (`review.md`). What is still in the way, stated without interpretation. Candidate mathematics;
nothing is adopted and nothing here chooses a law.

## What is settled

For amounts moving between neighbouring cells, an observer who keeps the two sides' amounts apart
and wants a law of its own for what it keeps, valid from every pattern, needs at least
D_O + D_I + 3 numbers (I4), whatever the law, provided its rates are not negative, every cell can
reach every other and nothing goes straight from one side to the other. That number is reached:
2n − 1 with single moves (I3, I4), and 2⌊(n−2)/2⌋ + 3 with single and paired moves and no rate
straight across (I9). Whether a given law reaches it can be tested (I8 (a)).

## What is not

**1. A description of the laws that reach the least number.** I8 (a) is a criterion: the least
number is reached exactly when the (D_O + 2)-th rate of change of one side's amount and the
(D_I + 2)-th of the other's are combinations of the lower ones. That is a condition on powers of
the law. No description in terms of the single rates is known. What is known: two families that
suffice (laws that treat each diagonal alike, for single moves; the laws of I9 (b)); at four
bands with single moves, 8 groupings of the cells into 7 groups are closed for some irreducible
law, the grouping by depth being one; and the least number can be reached with an observation that is not
a grouping at all (five cells, I8 (c)).

**2. Paired moves and laws that treat each diagonal alike.** Such laws reach 2⌊(n−2)/2⌋ + 3 at
every size from four to eleven bands, for particular rates (exact examples, I9 (e)). With rates
drawn at random they need 2n − 1. Whether they can reach the least number at every size is open.
In the form that can be attacked: *a chain on the depths 1..N in which an amount moves one
deeper, one shallower or two shallower, leaving from depths 1 and 2; is there, for every N, a
choice of rates, not negative and such that an amount can get from every depth to every other and
out, for which the total amount obeys an equation of order ⌈N/2⌉?* Order below ⌈N/2⌉ is
impossible (I4). The answer is yes for N = 3 to 10, in each case with every rate positive, which
is more than the question asks.

**3. Rates straight across the surface row.** With them the proved lower bound drops to
⌊(n−2)/2⌋ + 2. Whether fewer than 2⌊(n−2)/2⌋ + 3 numbers can then suffice is open. It cannot for
laws unchanged by exchanging the indices (proved), nor for any grouping of cells at four and five
bands (exhaustive searches, the second first done by the reviewer). The proof of I4 (a) fails
exactly when, at some level of both sides, every shortest way out leads straight across and none
onto the surface row.

**4. A given law, as opposed to the best law.** For a given law the least number is the dimension
of a space that can be computed (I1). For the four other kinds of single-move law tried (every
move at a random rate; a third of the moves switched off; unchanged by exchanging the indices;
each index by its own rule) the computed value is the whole pattern (three to seven bands). No
theorem says how that number depends on the law between the two extremes 2n − 1 and n².

**5. From every pattern, or from some.** "Obeys a law of its own" is meant here from every
pattern. If the patterns are restricted to a family that the law carries into itself and on which
the readings tell patterns apart, the readings obey a law of their own on that family, however
few they are. (One line: on such a family the pattern is a function of the readings.) The
patterns spanned by the resting pattern and the two slowest modes are such a family for three
readings, whenever the three sector amounts tell those patterns apart; every pattern approaches
that family but is not in it. Whether the question the mission asks is to be read from every
pattern or on such a family is not a mathematical question, and this run answers only the first.

**6. Band-by-band readings.** That both sides' band tallies force the whole pattern is computed,
not proved (I7). I6 gives the rank on the other side exactly only off one polynomial equation in
the rates, and full rank there is not the same as reading each cell.

**7. Outside the class.** Not treated: readings that are not linear in the amounts; laws whose
rates depend on the amounts or on the readings (the first part's places that answer the surface,
S16, are of that kind); laws of second order in time; laws that remove amounts; moves that reach
further than a neighbouring cell, except the one extreme case in I2 (e).

**8. The formal proof.** In the Lean file the levels and the pattern at rest are hypotheses: that
distances satisfy the three properties of levels, and that an irreducible law has a positive
pattern at rest, are not formalised. I3, I5, I6, I8 and the construction of I9 (b) from I9 (a)
are not formalised.

**9. Prior art.** No search of the literature was made in this part. The reviewer names, from
memory and unchecked, lower bounds from distance partitions on the controllable subspace of
networked linear systems as the nearest known relative of I4. Nothing here should be called new
before that is searched.

**10. Meaning.** Every statement is about amounts on the cells of the records' whole board, whose
second half is the mirror image of the places. The approved text says that mirror "gives the
inside no meaning". What the two sides are, whether anything is exchanged between them, and by
what law, are Will's to say and nature's to decide; nothing here bears on them.

## The next step that is mathematics

Item 2, as posed there. It is one precise question about a chain on a line, it decides whether
the halving of the cost by paired moves needs laws built for the purpose or is available to laws
that treat each diagonal alike, and it can fail: a proof that order ⌈N/2⌉ is impossible for some
N would settle it the other way. The conditions are linear in the rates once the space of
patterns the observer misses is fixed, which is how the examples at five to eleven bands were
found.
