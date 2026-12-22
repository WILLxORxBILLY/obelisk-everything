# Where the result stops: what failed, the counterexamples, the hypotheses found necessary

**tracker #226.** Agent-written, 2026-11-14. Candidate mathematics about stated encodings;
nothing is adopted. Companion to `BREAKTHROUGH_RESULT.md`.

## 1. What this session believed and had to drop

Each of these was held by the session at some point and was wrong, or wider than the evidence.

| What was believed | What holds instead | How it was found |
|---|---|---|
| Two points is a state only under the records' fold (one rule for both cast points, half cells) | There is one more freedom: a contact number for each pair of neighbouring bands, by which two cast points on neighbouring bands are drawn together or held apart. The fold is the case where it is zero. Exclusion is one value of it. | the exact solution space had dimension 3(n−1), not 2(n−1) |
| Balance (detailed balance) forces the even split | Only in the records' family, where the contact number is zero. With a contact term an uneven split can be a state of a law in balance. | working the balance conditions through with the contact term |
| Under the records' fold the Shadow fails only at the surface row | It fails away from the surface too: the Shadow needs the down cell to use the rate profile shifted by one band against the across cell (the overnight run's S8g had seen the shift). | the general proof; the exact solver |
| Rigidity (S7) holds on every component of the landing | Not on a component that is a single circuit. On two bands a place can work out the whole pattern from its own sending and the summary, and laws that are not straight lines close. | trying to prove it; the explicit example in the derivation, 2.2(iii) |
| The Two-points graph formula of S8 holds for any split | Even split only. For an uneven split it overcounts. | **the blind reviewer refuted it**: n = 4, w = 1/3, pace 1 on (1,0), (2,1), (3,2), (3,0), pace 2 elsewhere: 2 dimensions hidden for ever, the formula gave 3 |
| "No law that keeps the total closes the Shadow", without qualification | True, for non-negative rates and apart from the law in which nothing moves, for the records' links (one cast point, one band). False if both cast points of a surface place may step together. | `check_wider_moves.py`, exact witnesses for n = 3, 4, 5 |
| A closing law round the axis might be found by weighting the two arms differently | None was found. For the even split, three bands or more and non-negative rates, the only law that keeps a count growing outward at rest is the one in which nothing moves (S6). The one exact closing law found round the axis counts depth the way radius is counted, which is no longer the cone. | attempts with weighted readings; then the proof of S6 |
| On the whole board, "the law must be the same on both sides" (S13, S14) | Too strong. For the row and column sums the rate of a row move cannot depend on the column, and likewise for columns, but the row rule and the column rule may differ, so a place and its mirror image need not move alike. For the lumped count the two halves share one profile away from the diagonal, but each has its own contact number and the surface cell's share is free. | **both recheckers**, each with a law that differs between the halves and still closes (`reviews/recheck_proofs.md` finding 1; `reviews/recheck_wording.md` findings 1 to 3) |
| The next step is to find a count that is a state for a law differing between the two halves | The lumped count already is one (contact numbers), and so is any count that ignores one index. The question that was meant (can an amount cross while the count tells the halves apart) has the answer no for the counts examined (S15). | the wording recheck, finding 2; then the first test was run |
| "No trade with non-negative rates that keeps the total, other than no trade, lets the Shadow forecast itself" is a wall | Only for trade alone. If places also answer the surface, a trade that keeps the total closes the Shadow when (with no contact number) the surface places settle faster by the rate at which their ends would meet (S16). | working out the law in which places both trade and answer |
| The first test of the next step "can show (b) false in seconds" | It cannot. Complex eigenvalues strike out a reply from having a quantity of one stated kind, which supports the question for that kind only; real eigenvalues show nothing. And the fact the test rests on was stated without proof; it is now given as a sketch with its conditions. | the closing wording check, finding 1 |
| The fold of the outside study might obey a law of its own for a spreading law | Not for the spreading law with the cone a reflecting wall: an explicit pair of densities on the cone has one fold and two rates, and the surface density is what stands in the way (S10). Not along the records' links with motion both ways (S5). With a wall that turns things back along the column it can (section 2). | the identity; the explicit pair; `check_wider_moves.py` |

## 2. Counterexamples on record

- **S2 below n = 3.** n = 2, whole cells, every rate one, even split: a state (with p_0 = q_1 =
  1/2 and θ_0 = 1; the first version of this file had θ_0 = 1/2, a wrong number found by both
  second reviewers), by a law of another form. So "whole cells never close" needs n ≥ 3. (`check_exchange.py`.)
- **S1b below n = 6.** For n = 2, 3, 4, 5 there are closing laws with removal that is not the same
  everywhere; the closing spaces have dimensions 5, 9, 12, 14 against 4, 7, 10, 13. Among them
  (the premise reviewer's examples) are laws in which a surface place is removed at twice the
  rate of the other places that lose anything: n = 4, κ(1,1) = 2, κ(1,0) = κ(2,1) = κ(3,1) = 1.
- **S13 below n = 3.** On the whole board with two bands the row and column sums have further
  closing laws (dimension 6 against 4).
- **S15 below n = 5, and at the corners.** At n = 3, with the count by two points kept for each
  half, rates onto the surface row can be non-zero. At n = 4 the conclusion holds by computation
  but the proof does not reach it. With row and column sums kept for each half (n = 5, 6) the
  four corner cells (1, 0), (n−1, n−2) and their mirror images can send onto the surface row,
  and with the surface cells read by themselves or shared half and half an amount can then get
  from one half to the other through a corner, in both directions; with the surface cells
  counted with the outside, from the inside to the outside only (rates of either sign;
  admissibility not checked).
- **S16 round the axis at n = 3.** With three bands a trade with non-negative rates that keeps
  the total and rests on the ring count is left, with positive paces that are not all equal
  (`check_trade_and_answer.py`; the closing reviewers' exact instance has paces 3, 2, 1, 3, 2,
  3); the statement is proved for n ≥ 6 and computed for n = 4, 5.
- **The contact numbers of S14 may differ between the halves.** θ_0 = 3 on one side and −1/2 on
  the other is a state for n = 2..6 (the proofs recheck); 0 and 1 with every rate positive, for
  n = 2..5 (the wording recheck).
- **S6 at n = 2**, and **S6 without "increasing"**: a count level in i; n = 3, ρ = (1, 1, 2),
  t = 1/2 (rates (0,0)→(1,0) = 1/4, (1,0)→(0,0) = 1/8, (1,0)→(1,1) = 1/8, (1,1)→(1,0) = 1/4,
  (2,0)↔(2,1) = 1/8, others 0); n = 3, ρ = (5, 3, 6), t = 6. From the blind review. The hypothesis
  "strictly increasing" is sufficient, not the boundary: in the reviewer's samples at n = 4, 5, 6
  the conclusion held whenever no two neighbouring ρ were equal. Sampled, not proved.
- **S7 on a single circuit.** n = 2, Two points: f_(1,0)(u) = u², f_(0,0)(u, y) = −2(y_0 − u)²,
  f_(1,1)(u, y) = −2(y_1 − u)² is closed and not a straight line.
- **S8's graph formula for an uneven split.** Above.
- **The Shadow with a conserving law, once surface places may step along the diagonal.** n = 4:
  rates 1/6 on (2,0)→(3,0), (2,0)→(1,0), (2,1)→(3,1), (2,1)→(1,1), (2,2)→(3,3), (3,3)→(2,2), all
  others zero; the Shadow reading obeys dS_2/dt = (S_3 − S_2)/6, dS_3/dt = (S_2 − S_3)/6.
- **The fold with motion both ways, once a surface place may be pushed.** n = 5: the across cell
  steps up at p_j and down at q_j everywhere, and a surface place (k, k) goes to (k+1, k+1) at
  p_k: the across reading is a state; Two points and the Shadow are not.
- **The records' all-at-once step** (C-081 item 5) is not a congruence of the table of amounts:
  from the product (1, 2; 2, 4) it gives determinant −9/100. The sweep step keeps determinant 0.

## 3. Hypotheses each statement needs, and what happens without them

| Statement | Hypothesis | Without it |
|---|---|---|
| S1 to S6, S13 to S15, the lattice cases of S16 | moves are the records' links | more laws close; see section 2 |
| S1 to S5, S13 to S15 | one flat slice | round the axis only S6 and S16's corollary are proved |
| S13 | n ≥ 3 | further laws at n = 2 |
| S15 | n ≥ 5; the count by two points for each half, surface cells counted half each, by themselves, or with the outside | n = 4 computed only; n = 3 fails; other counts not examined; with row and column sums the corner cells are exceptions |
| S16 | every place in a rich component; answers differentiable in the place's own amount | on a single circuit (two bands) answers that are not straight lines can close, as for S7 |
| S16, the whole board with trade and answer | n ≥ 5; the three counts by two points of S15 | as for S15: n = 4 computed only, n = 3 fails |
| S16, two halves that answer | no cell counted on both halves' tallies | under the count that shares the surface cells, all cells are one tied group and one pace is needed; which cells are tied is computed (four to seven bands), not proved, beyond the fact that no circuit mixes the halves |
| S16, Two points and round the axis | n ≥ 6 | for n ≤ 5 there are closing laws with unequal removal (S1b), so unequal paces can close; round the axis the statement is false at n = 3 |
| S1 to S6, S11 to S16 | continuous time | the records' all-at-once step behaves differently (C-081 item 5); not treated here |
| S1b | n ≥ 6 | further solutions |
| S2 | n ≥ 3; rates off the surface depend only on the index that moves | n = 2 fails; with a contact term the conclusions about balance fail |
| S3 | the rate premise of C-085 item 4 (rate is one over length squared), a definition | no statement |
| S4(a) | admissible (no negative rates), conserving | with real rates of either sign there is an n-dimensional space of formal solutions |
| S6 | n ≥ 3; ρ strictly increasing; admissible; the count at rest | section 2 |
| S7 | the component is rich; responses differentiable in the own sending | section 2 |
| S8(ii) | constant paces; unique solutions | with paces that depend on the state the argument does not apply |
| S8(iii), Two points formula | even split | section 2 |
| S9 | the reply is a gradient (the table that lands is the table that shares out); constant gain and drive | with a gain that changes in time V is not monotone; with a reply that is not a gradient no such V is known |
| S9, approach to rest | paces between two positive bounds | with paces that die away the sendings freeze short of rest; and even with the bounds a run is shown only to approach the set of resting states, not to tend to one of them |
| 1.6 (rates set by the reading) | the patterns considered fill a neighbourhood within each set of equal reading | on a smaller set (products only, say) more laws can close |
| S10 | twice differentiable density; zero normal derivative on the cone and the flat face | the identity (3.1) still holds with its two boundary terms |

## 4. Not done, not proved, not claimed

- **Nothing stays hidden (S11)** is computed for n ≤ 8, not proved. A proof for rates in general
  position looks within reach (distinct sums of pairs of the one-line law's decay rates); whether
  a special one-line law exists for which something does stay hidden from the Shadow is open. The
  overnight run's S8e is therefore still open for general n.
- **Both readings together** (dn and ac, which is the same as Two points and the Shadow together):
  the closing space has dimension 2n+2 for 3 ≤ n ≤ 6 (`check_exchange.py`); its description has corner effects and is not written as a theorem. In the bulk it
  says: neither cast point may move toward the other.
- **Wider classes of moves** are not classified (section 2 shows they matter).
- **An uneven split round the axis**, and the Shadow with removal round the axis, are not
  treated. The Shadow's closing laws do not refer to any count, so nothing in S4 changes round
  the axis; that is an observation, not a theorem about a medium "the same in every direction".
- **The graph formula for an uneven split** (S8): not proved, not claimed.
- **Persistence for all time of the sign statement in S12(iv)**: computed (n = 3, 4, 6), proved
  only for small times.
- **Lean covers little.** Eight small theorems are proved in one standalone file
  (`VERIFICATION/SurfaceStateLemmas.lean`): two steps of the circuit lemma (Lemma A(2), and
  constancy on the support of each circuit; the step from circuits to components is not
  formalised), the sign facts behind S9 (three theorems) and S6 (one), the two-band example, and
  the row half of the new direction of S13. None of the classification theorems S1, S4, S5, S6,
  S7, S14 is formalised, nor S15 or S16, and the file is not part of the repository's Lean build.
  It sits in this run folder, as the overnight run's Lean file does in its own, because the
  repository's rule is that Lean lives only in `theory/proofs/lean/` and that tree is being
  restructured (tracker #221, #222); whether and where it is moved is the head's call.
- **Round the axis for the flat Shadow.** With answering allowed, the computation finds no trade
  left at five and six bands for two ring counts, and one left at four. Recorded, not proved.
- **The tally for each half** (S15) is proved for three ways of counting the surface cells and
  five bands or more. For row and column sums of each half it is computed (n = 5, 6). What the
  closing laws are is computed (n = 5, 6), not proved. Other counts are not examined.
- **Novelty** rests on one prior-art pass (`reviews/prior_art.md`), which lists what it did not
  search: the two-particle sector of zero-range and misanthrope processes, Liggett's chapter on
  linear systems, vector-valued exact aggregation in economics, Wei and Kuo. A classification
  like S1 or S4 may sit there.

## 5. What this run does not touch

It does not say that the surface summary is meant to be a state; that places trade with their
neighbours or only answer the cone; which landing holds; what the surface does to a place whose
landing points meet; or what any of this means. The trunk (S9) is the records' instrument, and a
surface that stores is a picture Will has objected to as a picture of his theory. Every statement
about trade (S1 to S6, S11 to S16) is in the records' encoding of an amount at each place that
moves between places (C-046, C-072); Will has said a cell is "a fixed place" and asked "who ever
said fills? where is that coming from?" (W-090), so that encoding is not his picture either. The
whole-board statements (S13, S14, S15, and S16 where it speaks of two halves) use the mirror
images of the places, of which the approved text says "This gives the inside no meaning" (item
4). What a place is answered with is left free by every statement here; the trunk's reply ("not
his choice") and its store law and answer law ("neither his choice") are the records', in the
approved text's words. The probe recorded in `NEXT_DECISIVE_STEP.md` (reply tables) is in floats,
at one resting state with one set of constants; the reviewers of the last look reproduced its
numbers; the argument it serves is a sketch and is not proved. "Two ends" of a choice between keeping and
taking a place at the surface row is this run's way of putting its own two theorems; the records
do not list such a choice as open. The voter model,
exclusion, the Fick–Jacobs equation and the Hopfield energy match these statements in their
mathematics only; none of them says anything about the cone, A or activation.
