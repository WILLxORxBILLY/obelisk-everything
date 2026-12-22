# Statements: the interface closure problem

**tracker #226** (continued). Agent-written, 2026-11-14. The statements alone, with every
definition, for a reviewer to attack. Proofs are in `DERIVATION.md`; exact checks in
`VERIFICATION/`. This is the version after the adversary's two reviews (`review.md`): four
sentences that said too much were corrected after the first, I8 (a), I8 (c) and I9 (e) were added
and then reviewed in the second. Candidate mathematics about the records' encoding. Nothing is adopted, no law is
chosen, nothing here says which boundary law holds, and nothing gives a meaning to any word of
Will's. Checked numbers show the arithmetic is right; they do not show that any model here is his
theory.

Each statement carries one of these tags. **Proved**: a written proof for every n (or every
finite system). **Lean**: also compiled in `VERIFICATION/InterfaceClosureLemmas.lean`. **Standard**:
a known fact, restated. **Computed**: exact computation at the sizes named, no proof.

## 0. Setting and words

**The board.** Cells (i, j) with 0 ≤ i, j ≤ n−1; n is the number of bands. The *depth* of a cell is
i − j. The *outside* O is the cells of depth > 0, the *inside* I those of depth < 0, the *surface
row* S those of depth 0. The cells with i < j are the records' mirror images of the places
(record C-083); the approved text says that mirror "gives the inside no meaning", and nothing here
gives it one. "Outside" and "inside" are names for the two halves of the board and no more. An
amount on a cell, and amounts moving between cells, are the records' encoding.

**Moves.** A *link* changes one index by one (the records' moves). A *paired move* changes both
indices by one at once; the paired move from (j+1, j) to (j, j+1), or back, goes *straight across*
the surface row. Links and paired moves together are the eight moves to a neighbouring cell.

**Law.** A law gives each allowed move x → y a rate r(x → y) ≥ 0. The pattern e (an amount on each
cell) changes by de(y)/dt = Σ_x r(x → y) e(x) − Σ_z r(y → z) e(y); write de/dt = Qe. A law keeps
the total; nothing is removed anywhere in this run. A law is *irreducible* when an amount on any
cell can reach every other cell along moves of positive rate. "Rates of either sign" means the
condition r ≥ 0 is dropped (such a thing is not a law; it is used only to show which conclusions
need r ≥ 0).

**Observation.** A *reading* is a weighted sum of the cell amounts. An *observation* is a list of
readings. It is *closed* for a law when its readings obey a law of their own: their rates of
change are fixed by their present values. (The first part of this item said "is a state".)
Equivalently ΛQ = MΛ for some matrix M, where Λ is the matrix of the readings; equivalently Q
carries the patterns that all the readings miss into patterns they miss. Closed is meant for every
pattern. (On a family of patterns that the law carries into itself, fewer readings can obey a law
of their own: if the readings tell the patterns of such a family apart, they do. The statements
here are not about that weaker notion; see `REMAINING_OBSTRUCTION.md`.) A reading *can be read
from* an observation when it is a combination of its readings. The *number of numbers* of an
observation is the dimension of the span of its readings.

**Readings used.** The *sector masses*: how much sits on O, on S, on I. The *depth numbers*: for
each depth m from −(n−1) to n−1, how much sits on the cells of that depth (2n − 1 numbers). The
*band tally* of a half: for each band k, half of what sits on the cells of that half with i = k
plus half of what sits on those with j = k (the even-split count by two points; n numbers for
each half). The counts D, E, F of the first part (S15) are the band tallies of both halves with
each surface cell (k, k) counted half at band k of each tally (D), by a number of its own (E), or
wholly at band k of the outside's tally (F).

**Distances, for any finite set of cells split into O, S, I.** An *exit cell* of O is a cell of O
with a move of positive rate out of O. D_O is the least number of moves that always suffices to
bring an amount from a cell of O to an exit cell of O without leaving O; D_I likewise. L_O is the
largest number of moves an amount on a cell off O needs to get into O.

## 1. The statements

**I1. The least an observer must keep (Standard).** For a law Q and an observation Λ, the readings
ΛQ^k, k = 0, 1, 2, …, span a closed observation, and every closed observation from which Λ can be
read contains it. Its dimension is therefore the least number of numbers an observer of Λ can
keep, and the least closed observation containing Λ is unique. The reading ΛQ^k is the k-th rate of
change of Λ's reading, so the least state is always Λ together with finitely many of its
successive rates of change.

**I2. Where the obstruction of the first part comes from.**

- (a) *Lemma B (first part, S15), restated.* Any finite set of cells, a law (rates of either sign
  allowed here), a closed observation; write λ_x for what a unit amount on x adds to the readings.
  Let σ be a set of cells. A cell of σ is *deep* if all its moves stay in σ. W is the span of the
  λ_x over deep cells, W_σ the span over all cells of σ. For every cell x of σ with λ_x in W, the
  vector Σ r(x → y) λ_y, summed over the moves from x that leave σ, lies in W_σ.
- (b) *Lemma C, the positive form (Proved).* If, in addition, some reading u of the observation is
  zero on W_σ and positive on λ_y for every cell y that x can leave σ to, and the rates are not
  negative, then every rate from x out of σ is zero.
- (c) *On the board with links and paired moves (Proved for n ≥ 7; Computed for n = 5, 6).* Take a
  law of links and paired moves, rates not negative. If D or E is closed, every rate from a cell
  of one half onto the surface row or straight across is zero: an amount strictly on one half
  never leaves it. If F is closed, every rate between the inside and the rest of the board is
  zero, both ways.
- (d) *The sign condition cannot be dropped (Computed, n = 5, 6, 7).* With rates of either sign, D
  and F have closing "laws" with rates straight across that are not zero. In every one of them, for
  D, (rate straight across) = −(rate onto either neighbouring surface cell); for F, from the
  inside, (rate straight across) = −2·(rate onto either neighbouring surface cell). For E every
  rate straight across and every rate onto the surface row is zero for rates of either sign.
- (e) *What the obstruction rests on.* Four things, and it fails when any one is removed: (1) only
  cells at the edge of a half can leave it (moves are to neighbours); (2) the readings add for an
  edge cell only what they add for cells deep in the half (λ_x in W); (3) what leaves adds
  something the half's own cells cannot add, of one sign; (4) rates are not negative. Removing (2)
  is I3. Removing (3) is the lumped tally of the first part (S14), where amounts cross and the
  halves are no longer told apart. Removing (4) is (d). Removing (1): if every cell of a half
  leaves it for the other at one total rate, the two sector masses are closed by themselves, two
  numbers, whatever the size (proved in one line; checked on 20 random cases).

**I3. An observation that is closed with exchange (Proved; the criterion is the classical one for
lumping the cells of a chain into groups).** On the board with any set of moves, the depth
numbers are closed for a law if and only if the law is *the same all along the surface in how it
changes depth*: for every two depths m ≠ m′, the total rate from a cell of depth m to the cells of
depth m′ is the same for all cells of depth m. Call it w(m → m′). The depth numbers then follow
the chain on the depths with rates w.

For links these laws form a family with 2n² − 2 free numbers. It contains laws with every rate
positive, irreducible, amounts passing both ways through the surface row, the two halves governed
by different rates, single rates not constant along a layer, and not unchanged by exchanging the
two indices. The smallest instance is three bands: 5 numbers of 9
(`VERIFICATION/check_depth.py`, `example`).

**I4. The lower bound (Proved; (a) Lean, with the resting pattern as a hypothesis).** Any finite
set of cells split into O, S, I; a law that keeps the total, has rates that are not negative and
is irreducible.

- (a) If no move goes straight between O and I, every closed observation from which the mass of O
  and the mass of I can both be read has at least D_O + D_I + 3 numbers.
- (b) If moves straight between O and I are allowed, at least max(D_O, D_I) + 2. (Two equal paths
  that exchange at their ends attain it.)
- (c) On the board with links, D_O ≥ n − 2 and D_I ≥ n − 2 for every irreducible law, so at least
  2n − 1 numbers. For every irreducible law of links that is the same all along the surface in
  how it changes depth, the least is exactly 2n − 1: the smallest closed observation containing
  the two sector masses is the depth numbers. So with links the least an observer of the two
  sector masses can keep, over all irreducible laws with rates that are not negative, is exactly
  2n − 1 of the n² numbers of the pattern.
- (d) *(Computed, n = 4.)* Laws that are not the same all along the surface also attain 2n − 1: of
  the 74,759 ways to group the 16 cells into at most 7 groups, each inside one sector, exactly 8
  are closed for some irreducible law of links, all with 7 groups; the grouping by depth is one.

**I4b. One side's observer (Proved).** Same hypotheses as I4, moves straight across allowed. Every
closed observation from which the mass of O alone can be read has at least max(D_O + 1, L_O) + 1
numbers, and restricted to the cells off O it has rank at least L_O. On the board, for a law of
links alone with every link at a positive rate: at least n + 1 numbers, of rank at least n − 1 on
the inside, one for each depth of the other half. *(Computed:)* n + 1 is reached at n = 3 by a law
the same all along the surface (the reviewer's example); for laws of that kind with rates drawn
at random, one for each n = 3..7, the outside's mass alone needs all 2n − 1 depth numbers. With
paired moves both numbers can be smaller: for the laws of I9 the outside's mass alone needs at
most 2D + 3 numbers, of rank at most D + 1 on the inside.

**I5. Reading the surface cell by cell (Proved).** A law of links in which every outside cell has
a positive rate for the move that lowers its row index. Every closed observation from which the
amount on each surface cell can be read has at least n(n+1)/2 numbers. If the law is unchanged by
exchanging the two indices, exactly n(n+1)/2. *(Computed, n = 2..7:)* for the other laws tried,
the whole pattern.

**I6. One half's band tally, with exchange (Proved).** A law of links such that (H): each surface
cell (k, k), k ≤ n−2, has a positive rate to the outside cell (k+1, k), and every inside cell has
a positive rate for the move that lowers its column index. Take any closed observation from which
the outside's band tally can be read. Restricted to the inside cells it has rank at least
(n−1)(n−2)/2, and rank n(n−1)/2 unless one polynomial equation in the rates holds (it does not
hold when all rates are equal). Rank n(n−1)/2 means that no two patterns that differ only on the
inside give the same readings. It does not mean that the amount on each inside cell can be read:
in the reviewer's example (three bands, (H) holds, irreducible) the rank is 3 and the amount on
the cell (0, 1) cannot be read. The number of numbers is at least that rank plus n (n ≥ 3). If,
besides, each inside cell (l, l+1) has a positive rate straight across, the rank is n(n−1)/2
without exception. *A remark outside (H):* if no inside cell ever moves toward the surface row,
the least closed observation containing the outside's band tally is zero on the inside.

**I7. Both halves' band tallies (Computed, n = 3..7, five kinds of law, with and without paired
moves).** The smallest closed observation containing the band tallies of both halves is the whole
pattern, n² numbers.

**I8. When the least number is reached, and what the observer then keeps (Proved).** Setting of
I4 (a). Write m_O and m_I for the masses of O and I, as readings.

- (a) The least closed observation containing m_O and m_I has exactly D_O + D_I + 3 numbers if and
  only if the (D_O + 2)-th rate of change of m_O and the (D_I + 2)-th rate of change of m_I are
  each a combination of the first D_O + 1 rates of change of m_O and the first D_I + 1 rates of
  change of m_I.
- (b) It then has as a basis the readings: m_O; its first D_O + 1 rates of change; the first
  D_I + 1 rates of change of m_I. For irreducible laws of links the same all along the surface
  this space is the depth numbers, and "the surface row's mass, the first n − 1 rates of change of
  the outside's mass and the first n − 1 of the inside's" is another basis of it.
- (c) The least number can be reached by an observation that is not a grouping of cells. Example:
  five cells (two on one side, two in the middle, one on the other side), twelve moves between
  six of the ten pairs of cells, every one at a positive rate, D_O = 1, D_I = 0, 4 numbers. The
  one pattern the observation misses is a mode of the law. The two groupings of the five cells
  into four groups that keep the sectors apart are not closed, nor are the other eight.

**I9. With paired moves the least is about half (Proved; (a) Lean).** Put D = ⌊(n−2)/2⌋. For an
outside cell (i, j) let d = i − j, u = min(j, n−1−i), and level(i, j) = min(d − 1, D − u); an
inside cell takes the level of its mirror image.

- (a) The level takes exactly the values 0..D. A cell of level 0 has depth 1 or 2. Every cell of
  level k ≥ 1 has a neighbouring cell of its own half of level k − 1; every cell of level k < D
  has one of level k + 1; every surface cell has a neighbour of level 0 in each half.
- (b) Hence, for every n ≥ 3, there are laws of links and paired moves with rates that are not
  negative, irreducible, with no rate straight across, amounts passing both ways through the
  surface row and the two halves governed by different rates, for which the 2D + 3 numbers "how
  much sits on each level of each half, and on the surface row" are closed.
- (c) For every irreducible law of links and paired moves with no rate straight across, D_O ≥ D
  and D_I ≥ D, so by I4 (a) at least 2D + 3 numbers. So the least is exactly 2D + 3: n for odd n,
  n + 1 for even n, against 2n − 1 for links alone.
- (d) *Rates straight across.* The proved bound is then D + 2 (I4 (b)). For laws unchanged by
  exchanging the two indices the bound 2D + 3 still holds (Proved). *(Computed:)* with rates
  straight across allowed, no grouping of the cells, each group inside one sector, into fewer than
  2D + 3 groups is closed for an irreducible law at n = 4 (1,651 groupings into at most 5 groups)
  or at n = 5 (1,038 groupings into at most 4 groups; first done by the reviewer). At n = 3 there
  is nothing to check, since a grouping has a group for each sector. Whether some law with rates
  straight across and some observation that is not a grouping does better is open.
- (e) *Laws the same all along the surface in how they change depth.* With paired moves such laws
  can reach 2D + 3 as well *(Computed: exact examples at every n from 4 to 11, with every link at
  a positive rate, nothing straight across, irreducible, the two halves different; the first is
  the reviewer's)*. For such laws with rates drawn at random the least is 2n − 1 *(one law for
  each n = 4..7)*. Whether such laws reach 2D + 3 for every n is open. The laws of (b) reach it
  for every n and are not of this kind: in
  them, for instance, a cell of depth 2 off the innermost level has rate zero onto the surface
  row. With links alone no law of this kind does better than 2n − 1 (I4 (c)).

## 2. What is not claimed

- That any law here is the theory's, or nature's. Which boundary law holds is not decided here.
- That the inside means anything. See section 0.
- A description, in terms of the single rates of a law, of which laws reach the least number.
  I8 (a) is a criterion in terms of rates of change. Laws the same all along the surface reach it
  with links; others do too (I4 (d), I8 (c)).
- A proof of I7, or of the parts of I2, I4, I4b, I5 and I9 marked "Computed".
- Anything about observations that are not linear in the amounts, or laws that are not linear, of
  second order in time, or that remove amounts.
- Novelty of I1 (the observable quotient of linear systems theory) or of the criterion in I3
  (lumpability of Markov chains). The proof of I4 is the classical distance argument by which a
  graph of diameter d has at least d + 1 distinct eigenvalues, applied to two sets at once. The
  reviewer names a closer relative, from memory and unchecked: lower bounds, from distance
  partitions, on the dimension of the controllable subspace of a networked linear system (Zhang,
  Cao and Camlibel, about 2014), which is the same argument for one set of nodes. No search of
  the literature was made in this run. That line of work has to be searched before any wording
  about novelty is used for I4, I4b, I5, I6, I8 or I9.

## 3. How to check

    cd records/runs/20261114-interface-closure/VERIFICATION
    /Users/will/Developer/obelisk/package/.venv/bin/python -B run_all.py 7
    sh leanc.sh

`VERIFICATION/README.md` says which file checks which statement.
