# The next decisive step

**tracker #226.** Agent-written, 2026-11-14. One obstacle, stated so that it can be attacked.
Candidate mathematics; nothing is adopted, and nothing here chooses a law or gives a meaning to
any word of Will's. This is the third version. The first was rewritten after the premise review
(`reviews/premise_review.md`, finding 9), which found that it built on his words in ways the
record does not allow. The second posed a problem about a surface row with cells on both sides;
the recheck (`reviews/recheck_wording.md`, finding 2) showed that problem was already answered by
this run's own statements, and the first test it named was then run and became S15 and S16. This
version starts from what those leave open. It was corrected after the closing check
(`reviews/closing_wording.md`, findings 1, 3, 4, 6, 7 and 8); the section "What the first test
gave" was added after that check; and both test sections were corrected once more after a last
look (`reviews/last_look_math.md`, `reviews/last_look_wording.md`). Those last corrections have
not been looked at by anyone but the owner.

## Where the run leaves the surface summary

For laws of first order in time in which places trade with their neighbours along the records'
links, answer the surface, or both, and for the counts examined, the *form* of a law under which
the surface summary is a state is pinned down (for Two points with removal: six bands or more):

- every place in a rich tied group answers by a straight line in its own sending (S7, S16). With
  no trade there is one slope for each rich tied group (S7); with trade the slopes may differ as
  far as the trade makes up for it (S16);
- if places also trade, the trade is one of the listed ones, with each place's pace counted as a
  removal (S1, S1b, S4, S5, S16);
- round the axis, for the even-split count and six bands or more, a trade that keeps the total,
  has non-negative rates and rests on a count growing outward is no trade at all, so what is left
  is answers alone (S6 with S16);
- on the whole board, with a tally by two points for each half (three ways of counting the
  surface cells; five bands or more), no amount gets from one half to the other (S15); where the
  halves act on each other, it is through the answers (derivation, section 6, corollaries (c) and
  (d)).

What an answer *is* stays entirely free. The summary is a state whatever functions of the
summary, and of what the surface holds, the places are answered with, and whatever law of their
own, in the summary and the holdings alone, the surface's holdings follow. The requirement that
the summary be a state fixes how a place settles and says nothing about what it settles toward.

## The obstacle: what fixes the answer

**A picture first.** Each place sends, the surface takes it in, and something comes back to each
place. *Before*: if the summary is to be a state, on the records' lattice with three bands or
more and with no trade, this run shows the place must change at a rate that is a straight-line
function of its own sending, all places with one slope. What comes back is open. The records'
trunk fills it in one way: each band's reply is shared out among the places that fed it, in
proportion to each place's link to the band, and the surface keeps a store with an uptake and a
loss. The approved text says that the reply "is not his choice", and that among replies shared
in proportion to each place's link to the band it is the only one under which the places hear
back exactly what the bands send back, "which is a session's reading of W-095" (record C-079);
and of the store law and the answer law it says "neither his choice" (record C-080). *After the
next step*: either a requirement that is mathematics alone picks out that reply among all
answers, or it is shown that none of the requirements tried does, and the reply rests on the
reading alone.

**The requirement to try first.** S9 shows the trunk has a quantity that every run climbs and
never descends, the same whatever the paces. The proof uses one property of the reply: the table
by which a band's reply is shared out among the places is the table by which the places' sendings
landed on the band. So ask it the other way round.

**The precise problem.** Take places that answer only the surface, in the form S7 forces:
de(x)/dt = τ_x·(G_x(arrivals, z) − e(x)), with the surface's holdings z following a law of their
own in the arrivals and the holdings. Among all such laws:

- (a) which have a quantity, not depending on the paces, that never falls along any run for any
  choice of positive paces and stops only at rest?
- (b) is every one of them a law in which the reply is shared out by the landing table itself,
  up to a positive factor for each place, applied to what the bands send back, with what the
  bands send back a slope field of some function of the arrivals?
- (c) if so, how much of the trunk's reply (C-079) and store law (C-080) does that fix, and how
  much is still free?

Nothing is claimed about the answers to (a) to (c). The problem is posed without any reading of
W-095; if it has the answer "yes, and it fixes the reply", then the records' reply would stand
on mathematics as well as on a session's reading, and if "no", that would be known too.

## The cheapest first test: what it can and cannot do

It cannot prove (b), and it cannot refute it. It can strike out replies from having a quantity
of one kind, defined next, which is a narrower kind than (a) asks about. That is support for (b)
restricted to quantities of that kind, and no more.

Call a quantity *of S9's kind* when it is a twice differentiable function of the state, does not
involve the paces, and in every coordinate (each place's amount and each of the surface's
holdings) the product of the quantity's slope and that coordinate's rate of change is never
negative. For the places this follows from (a) by the freedom of the paces: let one place's pace
grow while the rest stay, and a quantity that never falls for every choice of paces must have,
in that place's amount, a slope whose product with that place's rate is never negative. For the
surface's holdings it is part of the definition, and it holds for the trunk's quantity. A
quantity as in (a) that lacks it in the holdings, or is not twice differentiable, is not reached
by this test.

The argument, sketched here and not proved in this run. Assume the law is differentiable at a
resting state and that the conditions hold on a neighbourhood of it. At the resting state every
rate is zero. Take a coordinate whose rate is not flat to first order there: a slope that was
not zero in that coordinate would make the product take both signs nearby, so the slope is
zero. Near the state that coordinate's slope and its rate are then each, to first order, a
linear function of the displacement, and two linear functions whose product is never negative
are proportional, with a factor that is not negative, unless the slope's first-order part is
zero, where nothing follows. So, for a quantity whose slope has a non-zero first-order part in
every coordinate at that state, the law's matrix of slopes there is a positive diagonal matrix
carrying the paces, times a non-negative diagonal matrix, times a symmetric matrix; and such a
product has real eigenvalues for every choice of positive paces.

So: if for some reply some choice of paces gives a pair of complex eigenvalues at a resting
state, that reply has no quantity of S9's kind near that state (none whose slope has a non-zero
first-order part in every coordinate there). If every choice gives real eigenvalues, nothing
follows either way, and (b) needs another test.

## What the first test gave

Run after the closing check; floats; `VERIFICATION/probe_reply_tables.py`; not part of the
suite. The two reviewers of the last look ran it and got the same numbers, and each checked with
a method of their own that the complex pairs are not an artefact of the arithmetic. On three and
four bands, landing by two points, γ = 6, κ = 2, λ = 0.3, nothing fed in, at the one lit resting
state reached from one start, with 2000 random choices of paces between 0.01 and 100 for each
reply:

- the reply shared out by the landing table (the trunk): every eigenvalue real;
- the reply shared out by the Shadow's table, and by a random table: pairs of complex
  eigenvalues occur. The largest imaginary part, relative to the eigenvalue's size, was 0.005
  and 0.026 on three bands and 0.009 and 0.016 on four. By the sketched argument these two
  replies have no quantity of S9's kind near that state whose slope has a non-zero first-order
  part in every coordinate there (floats; one resting state; one set of constants);
- the landing table with one place's row doubled: every eigenvalue real. By an argument of the
  owner's that is not in the derivation, this reply has a quantity of S9's kind: if the reply
  to each place x is multiplied by a positive number c_x and the drive f_x is added after that,
  the proof of Theorem 7 goes through with a_x/c_x in place of a_x in the two sums of V that run
  over the places' own amounts (if the factor multiplies the drive as well, only the second of
  them changes; any positive feeds may be used, the same in the reply and in V). Both reviewers
  of the last look derived this by hand and found it right; the probe checks the signs in
  floats at 3000 coordinates of random states (none wrong; with a_x left in place, wrong signs
  occur). That is why (b) allows a positive factor for each place.

So the first test did not remove the question. At that state the two other tables tried fail
the test, and the landing table, up to a factor for each place, does not. It says nothing about
quantities that are not of S9's kind, nor about whether every law with such a quantity has a
reply of the trunk's kind.

## What would make this the wrong step

- If the surface summary is not meant to be a state in the approved text's sense. Every result
  here is conditional on that; the approved text does not say it. The question then is the
  smallest state that contains the summary, which this run gives only for places that answer
  (S8) and, by computation, for the medium of S1 with no contact number at the even split and
  eight bands or fewer, as all or nothing (S11).
- If what a place is answered with is to be fixed by meaning, which is Will's, and not by a
  mathematical requirement. Then (a) to (c) are at most a check on a law he gives.
- If the law is of second order in time, as for a wave. The overnight run's record
  `02_COUPLED_CONE_INTERFACE.md` treats the surface that way; nothing in this run does.
- If places do not carry amounts at all. Everything here is in the records' encoding of an
  amount at each place; Will has said a cell is "a fixed place" and asked "who ever said fills?"
  (W-090).

## The surface row with cells on both sides: what is now known

The earlier versions of this file made this the next step. Will has said, in conversation and
not as rulings, "so we're treating the interior and exterior of the A cone as two fields meeting
at the surface yes?" (2026-11-11, ledger `dec-20261111-d4e1903d-l1029`), and "what is spread over
the system is an interior field of notional factspace with its own dynamics and quasi boundary
(what you had been referring to as surface)" with "the exterior is the expressionspace with its
own dynamics" (2026-11-14, ledger `dec-20261114-6594689d-msg-3652`, on the head's branch). What
those words mean is his, and this file does not say. The mathematics below is about the records'
whole board, whose second half is the mirror image of the places; the approved text says that
mirror "gives the inside no meaning", and trade of an amount between cells is the records'
encoding, not a picture of two fields.

For trade between neighbouring cells of the whole board (derivation, section 5):

- **Row and column sums (S13).** A state exactly when each index moves by its own one-line rule.
  The rate of a row move cannot depend on the column, so not on the side; the row rule and the
  column rule may differ from each other.
- **The lumped count by two points (S14).** A state exactly when one profile governs every move
  away from the diagonal on both halves; the surface cell may send any share to either half; each
  half has a contact number of its own next to the diagonal.
- **A tally by two points for each half (S15).** For five bands or more and three ways of
  counting the surface cells: if the count is a state, no amount gets from one half to the other.
  In two of the three ways the two halves may follow different laws (computed). With row and
  column sums for each half the same holds by computation, except at corner cells that the count
  reads one by one, through which an amount can get across.

And when places answer (derivation, section 6, corollaries (c) and (d)): under a tally by two
points for each half the trade still carries nothing across, whatever the answers; and two halves
that only answer, at fixed paces, may differ in pace and in what they are answered, with the
count together with what the surface holds still a state, provided no cell is counted on both
halves' tallies.

Left open there: counts other than these; the tally for each half at four bands (computed, not
proved) and for row and column sums (computed); whether the laws that let an amount through a
corner can have non-negative rates.

## Smaller things left open by this run

Listed in `FAILURE_BOUNDARIES.md`, section 4: a proof that nothing stays hidden when a reading is
not a state (general n); the classification for wider moves; the graph formula for an uneven
split; round the axis for the flat Shadow, where the computation finds no trade left at five and
six bands with two ring counts and one left at four (recorded, not proved); a formal proof of
the classification theorems (eight small lemmas are in Lean; the records' `TheWall.lean` has the
lattice and the flow, so S1 and S4 are natural first candidates once the Lean build of tracker
#221 and #222 settles).
