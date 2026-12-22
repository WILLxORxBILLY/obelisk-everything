# Part 3. Persuadability that opens with the wave, and a meld that travels

Agent-written 2026-11-09 (CST), on Billy's order of 13:34 (`ORDER.md`, part 3). Nothing here is fitted. No real record was opened.

## Status after his ruling of about 14:22 CST: this file's gate is not the model's law

Agent-written 2026-11-09, about 14:30. Billy ruled that the theory session is the authority. While this file was being written, he ordered that session to give persuadability its own law (13:56) and corrected its order of steps (14:13). **That law, LAW-AS-NETWORK §8 in the order of §8.6, is the model's persuadability law.** The three-phase gate below is a different rule. It is kept as the record of what was done under the order of 13:34, and as a rival form only if he wants one. Full comparison: `RECONCILIATION.md`.

| | The law (theory track, §8.6) | This file's gate |
|---|---|---|
| Persuadability | a number that moves each moment | three levels, set by a counter |
| Opens | on any lit neighbour, new order content, or outside event | only when the cell fires on uptake |
| Closes | with the cell's fatigue; relaxes to π₀ | for a fixed q moments after h open ones |
| A cell at zero | is opened to at least 0.95 by one lit neighbour | stays at zero for ever |
| What stops the wave running backward | the law's own refractoriness, R = 3 | the closed wake |
| Runs inside | the full law: order, fatigue, counter species | one species, no order, no fatigue |

**What in this file holds for the law.**
- **G4, the co-moving frame.** It needs only that the law is the same at every cell. That was checked on the law itself at zero noise (`py/test_canon_sync.py`, K5): move the trigger and the whole history moves with it, persuadability and fatigue included. It bears on what §8.2 of the theory file left open: the co-moving chain is time-homogeneous whether or not the front is steady, once fatigue, persuadability and the order's record are counted as state. What blocks an exact PCCA+ there is the size of that state, not drift.
- **The finding on junctions** (§0 item 1) is about the premise, and the law shares it: in the law the front's link is the most open one (1.00 at both ends, §8.6), where measured junctions are least open.

**What is this file's gate only, and not the law:** G1 parts 1 and 4, G2, G3, §3 and §4. In particular "a cell with no persuadability can never be opened" is false of the law (K6).

**Labels.** **[M]** proved here, or a cited standard theorem. **[N]** checked numerically only. **[R]** a reading.

**Checks.** 12 tests, all passing: `py/test_travelling_meld.py` (numpy, scipy). Numbers: `py/run_part3.py`, output `runs/part3.json`.

## 0. The answer in plain words

1. **A finding on the premise first.** The order says gap junctions are "voltage-gated by the wave itself (opening at the coherent wave front and closing in the refractory wake)". The literature strand found the front half is the wrong way round. A junction senses the difference in voltage between its two cells. It stays open between cells in the same state and closes when they differ, so conductance dips at a front (Spray, Harris & Bennett 1981; measured during real action potentials by Lin, Crye & Veenstra 2003). Closing after activity is supported (calcium and pH gating; Haas, Zavala & Landisman 2011). Levin's "mind meld" passage is real; in what the strand read, it does not say junctions open at a wave front, and his group's models use the voltage gate to hold patches still.
2. **The meld travels under either reading.** I built the rule as ordered, opening on persuaded firing, and also the faithful version, where junctions between unlike cells are half closed. The same theorem covers both, and the same block travels in both. What makes it travel is not opening at the front. It is closing in the wake.
3. **The minimal rule.** Give each cell a three-phase gate: at rest, open, closed. A resting cell opens when it fires because it took something up. It stays open h moments, closes for q moments, then rests. That is one counter per cell.
4. **Proved: the block travels.** Under eight inequalities on the weights, a block of h open, lit cells moves one cell per moment in loop order, for ever, with a closed wake of q cells behind it. Checked on 60 random parameter sets and for eight turns of the ring at the declared weights.
5. **Proved: it is one unit in its own frame.** The law commutes with the ring's turn, so in the frame that moves with the wave the chain is an ordinary fixed chain. Its slow modes are real there. In the lab frame the very same modes rotate, at multiples of 360°/n per moment. On a 5-cell ring computed exactly: ten slow modes of size 0.979 to 0.984, then nothing above 0.09.
6. **Static persuadability cannot do this.** With a fixed patch of high persuadability the meld fills the patch and stays. With persuadability 1 everywhere it floods the ring. Both checked.
7. **R7 becomes a mechanism.** A cell that fires as noise does not open, so it lights no one. A cell that fires on uptake opens, and does. Persuasiveness requires having been persuaded. A cell with no persuadability can never be opened.
8. **Refractoriness is the same thing as the closed gate.** With h = 1 the gated law's front is the field law's front, moment for moment. "Cannot fire again for a while" becomes "cannot be persuaded for a while".
9. **Two conditions I had missed, found by the tests.** The block needs a seed of two neighbouring cells, not one. And nothing may run backward: the resting cell upstream of the block must not light. That last one is where the chiral weight earns its place.
10. **It is thin at the declared weights.** The tightest margin is 0.1, against 0.4 or more in the field law. At β = 40 every one of 200 blocks ran 100 turns. At β = 20, 54% did. At β = 10 the median life was 5 turns.
11. **What is and is not new.** The gate is the Greenberg–Hastings excitable automaton written in persuadability. The travelling block and the ring-length condition are standard. The strand found no paper that puts two such gates on the coupling of a kinetic Ising ring and identifies the travelling meld with slow modes of the co-moving chain.

## 1. The gated law

One species on the ring; no order term and no fatigue, so that the gate's own work can be seen.

**State.** Cell i has a_i ∈ {0, 1} (lit) and a gate phase c_i: 0 at rest, 1 to h open, h + 1 to h + q closed.

**Persuadability.** π_i = π_r at rest, π_o while open, π_c while closed. A cell that can never be persuaded has π_i = 0 in every phase.

**Conductance.** g_ij = π_i·π_j, as in LAW-AS-NETWORK §2. In the voltage-match version it is multiplied by v < 1 when a_i ≠ a_j.

**Uptake and margin.** u_i = g_(i,i+1)·w_f·a_(i+1) + g_(i,i−1)·w_b·a_(i−1) + π_i·e_i, with e_i an outside event's amplitude. m_i = u_i + G − θ.

**Activity.** a_i(s + 1) = 1 with probability σ(β·m_i(s)); at zero noise, exactly when m_i(s) > 0.

**The gate.**
- At rest: c_i becomes 1 if the cell is lit at s + 1 **and its uptake at s was positive**. Otherwise it stays 0.
- Open or closed: c_i counts up by one each moment; after h + q it returns to 0.

"Fired because of uptake" is a condition on the state, as the strand advised: the update does not label causes.

With the gate frozen and π given, this is the integrated law's exchange term. The background load G is not gated, as there.

## 2. Theorems

**G1 [M] (R7 is kept, and becomes dynamic).**
1. If π_i = 0 at moment s, then u_i = 0, so cell i's gate cannot open at s. A cell with π_i = 0 in every phase never opens: persuasion cannot make an unpersuadable cell persuadable.
2. Such a cell can still fire, as noise, at rate σ(β(G − θ)). No other cell's margin depends on it.
3. What a link can carry in one moment is at most (β·w·min(π_i(s), π_j(s)))²/8 nats, with the persuadabilities of that moment.
4. A resting cell that fires with no uptake stays at rest, and under condition N below it lights no one.
- *Proof.* (1) Every term of u_i carries the factor π_i. (2) and (3) are P1 and P2 of LAW-AS-NETWORK applied at one moment. (4) is the gate rule and N. ∎
- *Checks.* `test_G1_…` (three tests): the gate of a dead cell never opens and the block stops at it; toggling its activity changes no margin; the bound holds at every moment of a run.

**G2 [M] (the closed gate is refractoriness).** With h = 1, q = R, π_r = π_o = 1, π_c = 0 and no load, a single front at zero noise lights the same cells at the same moments as the field law with its order term and fatigue switched off.
- *Proof.* The front cell is open, so its downstream neighbour's margin is w_f − θ > 0. One moment later the front cell is closed: it conducts nothing and takes nothing up, for q = R moments. The cell behind it is closed too, so the front cell has no support and goes dark. That is the field law's front: one cell lit per moment, each unable to refire for R moments. ∎
- *Limit of the claim.* It is for one front. Where two fronts meet, a cell that is open and lit can be relit at once here, and cannot in the field law. One persuadability per cell serves both sending and receiving, so the two laws differ in collisions.
- *Check.* `test_G2_one_front_…`: 80 moments, more than three turns, identical.

**G3 [M] (the travelling block).** Write D = θ − G. Suppose:

| | Condition | Meaning |
|---|---|---|
| F | π_o·π_r·v·w_f > D | the front lights the resting cell ahead |
| H1 | π_o²·w_f > D | a block cell whose upstream neighbour is lit stays lit |
| H2 | π_o²·w_b > D | a block cell with only its downstream neighbour lit stays lit |
| C | π_c·π_o·(w_f + w_b) < D | a closed cell stays dark whatever its neighbours do |
| Q | D > 0 | a resting cell with dark neighbours stays dark |
| N | π_r²·v·w_f < D | a resting cell lit by noise lights no one |
| D | π_o·π_r·v·w_b < D | a lit open cell does not light the resting cell upstream of it |
| R | h + q < n, q ≥ 1 | the ring is long enough to come round, and there is a closed wake |

(v = 1 without the voltage-match gate.) Start at zero noise from two neighbouring cells lit and open, all else dark and at rest. Then from moment h + q + 3 on, at every moment:
- the open cells are exactly h cells in a row;
- the lit cells are those h cells and, when h ≥ 2, the one cell that closed this moment;
- the q cells behind are closed and, but for that one, dark;
- every other cell is dark and at rest;
- and the whole pattern has moved one cell in loop order since the moment before.

- *Proof.* By induction on the moment, checking each kind of cell.
  - *The resting cell ahead of the front.* Its upstream neighbour is the front cell, lit and open; its margin is π_r·π_o·v·w_f − D > 0 (F). It lights, on uptake, so it opens with phase 1. It is the new front.
  - *An open cell of phase k < h.* If k = 1 its upstream neighbour has phase 2 and is open and lit when h ≥ 2: margin at least π_o²·w_f − D > 0 (H1). If k ≥ 2 its downstream neighbour has phase k − 1 and is open and lit: margin at least π_o²·w_b − D > 0 (H2). It stays lit, and its phase becomes k + 1 ≤ h: still open.
  - *The open cell of phase h.* For h ≥ 2 it has an open lit downstream neighbour, so it is lit next moment, when its phase is h + 1: closed. For h = 1 its only lit neighbour is behind it and closed, so it goes dark.
  - *A closed cell.* Its uptake is at most π_c·π_o·(w_f + w_b) < D (C). It is dark next moment. Its phase counts up, and after phase h + q it rests.
  - *The resting cell behind the wake, and every resting cell elsewhere.* Its neighbours are dark, or closed and conducting at most what C allows through π_r ≤ π_o; its margin is negative (Q, C).
  - *At the start.* The two seeded cells are open and lit. The cell upstream of them is at rest with a lit open downstream neighbour: margin π_r·π_o·v·w_b − D < 0 (D). Nothing runs backward. The downstream seeded cell is the front, and the upstream one has it as a lit open downstream neighbour (H2).
  - *Coming round.* A cell lit at moment t is at rest again from moment t + h + q. The front needs it at rest at moment t + n − 1. That is R. ∎
- *What each condition is for.* Drop F and the block dies. Drop H2 and the block keeps the width of its seed, not h. Drop D and a second block runs the other way. With one seeded cell instead of two, the cells behind the front flicker in alternate moments and no solid block forms; a threshold medium needs a seed wide enough to hold itself, which the wave pass found in two dimensions (a 3 × 3 seed spreads, a 2 × 2 does not).
- *Where direction comes from.* F and D together read π_r·v·w_b < D < π_r·v·w_f. The chiral weight is what lets one D satisfy both. With no chiral part, a seed sends a block each way, and each block's direction is held only by its own closed wake.
- *The declared weights.* With w_f = 1.5, w_b = 0.5, θ = 0.9: H2 needs load G > 0.4. With G = 0.5, π_r = 0.4, π_o = 1, π_c = 0 all eight hold, the tightest (H2) by 0.1. With no load H2 fails, and the block is as wide as its seed.
- *Checks.* `test_G3_…` (four tests): the declared weights for 200 moments; 60 random parameter sets that meet the inequalities by at least 0.01, with h from 1 to 5 and q from 1 to 6; the voltage-match version; and a failure of F, of N and of H2. Two of the eight conditions (D, and the h = 1 case of the lit set) were added after the random test found counterexamples to my first statement.

**G4 [M] (the co-moving frame).** Let P be the chain of the gated law on all states, with the same parameters at every cell, and S the turn of the ring by one cell in loop order.
1. P commutes with S.
2. Put y(s) = S^(−s)·x(s): the state seen from a frame that moves with the wave. Then y is a time-homogeneous chain with kernel Q(y, y′) = P(y, S·y′).
3. If a set A keeps its mass under Q with probability p per moment, the sets A_s = S^s·A keep it under P: P(x(s + 1) ∈ A_(s+1) | x(s) ∈ A_s) = p. A slow set of the co-moving chain is a slow set that travels.
4. P and Q have eigenvalues of the same sizes. On the part of state space where S acts as ω^k, Q = ω^(−k)·P.
5. The states that are turns of one another can be lumped exactly.
- *Proof.* (1) The update is the same rule at every cell. (2) x(s + 1) has law P(x(s), ·) = P(S^s·y(s), ·) = S^s applied to P(y(s), ·), by (1). Undoing s + 1 turns gives Q. (3) is (2) read on sets. (4) S is a permutation that commutes with P, so both are block-diagonal on S's eigenspaces. (5) A partition into orbits of a symmetry that commutes with P is lumpable. ∎
- *What it does and does not say.* It does not make anything slow that was not slow: sizes are the same in both frames (strand L3, item 8). It says where to look. In the lab frame the block's modes are complex, and plain PCCA+, which needs real eigenvalues near 1, does not apply to them; the tools there are G-PCCA (Reuter et al. 2018, 2019) and coherent sets (Froyland 2013). In the co-moving frame the same modes are real and near 1, which is PCCA+'s own hypothesis (Deuflhard & Weber 2005).
- *Condition.* Exact sameness of every cell. A fixed unpersuadable gap (P6) or a drive at one cell breaks it; the co-moving chain is then periodic in time, and coherent-set methods are needed (Koltai, Ciccotti & Schütte 2016).
- *Checks.* `test_G4_…` (three tests) on the exact chain of a 5-cell ring (h = 2, q = 1, β = 20, declared weights with load 0.5; 32,768 states):
  - P commutes with S to 10⁻¹⁴;
  - the eleven largest eigenvalue sizes agree in both frames to 10⁻⁷;
  - after the eigenvalue 1 there are ten slow modes, sizes 0.9793 to 0.9843, then a gap to 0.090;
  - in the lab frame those ten sit at 0°, ±72° and ±144°, two at each; in the co-moving frame all ten are real to within 1.5°;
  - the travelling configuration returns to itself with probability 0.864 per moment in the co-moving frame, and 0 in the lab frame;
  - started there, the mass on states with an open cell falls by a factor 0.991 per moment;
  - 300 random states: a state and its turn have the same law for the next orbit, to 10⁻¹³.

**G5 [N] (what was not computed).** PCCA+ itself was not run. What is shown is its hypothesis: a cluster of real eigenvalues near 1 in the co-moving frame, separated from the rest by a gap. Ten slow modes is two rings of five. I have not worked out which second travelling pattern the other ring belongs to.

## 3. The two readings of the gate, side by side

| | As ordered: opening on uptake | Faithful to the measurements: voltage match |
|---|---|---|
| Resting conductance | low (π_r² = 0.16) | higher (π_r² = 0.49), halved between unlike cells |
| At the front (lit open cell, dark resting cell) | raised above rest: π_o·π_r = 0.4 | lowered by the mismatch: 0.7 × 0.5 = 0.35 |
| Inside the lit block | 1 | 1: like cells, fully coupled |
| In the wake | closed | closed |
| The block travels | yes (G3) | yes (G3, same inequalities with v) |
| Tightest margin | 0.10 | 0.03 |

In one dimension the voltage-match gate alone cannot tell a persuaded firing from a stray one: with resting junctions fully open (π_r = 1), F and N cannot both hold. In tissue, what stops a stray firing is that one cell cannot drive its many coupled neighbours (strand L3, item 10). The ring's cells have one upstream neighbour each, so that brake is absent, and some resting persuadability below 1 is needed. That is a choice about persuasion, not a fact about junctions.

## 4. Numbers under noise (`runs/part3.json`; every setting run is listed)

Ring of 24; h = 3, q = 4; a seeded block; 200 runs per row; stopped at 2,400 moments (100 turns).

| Setting | β | Median life, moments | Reached 100 turns | Moments the block was whole |
|---|---|---|---|---|
| Declared weights, load 0.5, π_r = 0.4 | 80 | 2,400 | 100% | 99.96% |
| | 40 | 2,400 | 100% | 99.9% |
| | 20 | 2,400 | 54% | 56% |
| | 10 | 120 | 0% | 17% |
| Voltage match: π_r = 0.7, unlike cells 0.5 | 80 | 2,400 | 100% | 99.9% |
| | 40 | 2,400 | 82.5% | 95% |
| | 20 | 88 | 0% | 52% |
| | 10 | 30 | 0% | 13% |
| No load, π_r = 0.7 (H2 fails) | 80 | 2,400 | 100% | 0% |
| | 40 | 762 | 1.5% | 0% |
| | 20 | 37 | 0% | 0.3% |
| | 10 | 12 | 0% | 1% |

"Whole" means exactly h open cells in a row, all lit. With no load the block travels at the seed's width of two, so it is never "whole" by that count; it reaches 100 turns only at β = 80.

**Reading [R].** The block is a real travelling unit at low noise and a fragile one at the noise levels the field law was run at (β = 20 and below). Its tightest margin is a quarter of the field law's. Whether that is a defect of the declared weights or a property of melds is not decided here.

## 5. What this does not settle

- **Which reading of the gate is his.** The first is his words; the second is what the measurements show. The theorem holds for both. Which one the model carries is his ruling.
- **The gate inside the full law.** This part leaves out the order's retarded read, fatigue, the counter species and the clock. P6 found the order can carry a wave across a one-cell gap; whether it can reopen a closed wake is not examined. Under the uptake clock a living block keeps the clock ticking and a dead one stops it; that is stated, not tested.
- **h and q.** How long a cell stays open and closed are free. Nothing here says what they are for a collective.
- **The seed.** A block needs two neighbouring cells opened at once. What kind of outside event does that is a question about the measurement map.
- **The second ring of slow modes** (G5).
- **Noise.** No proof of the block's lifetime under noise; only the table.

## 6. Sources

Strand report with every source and how it was read: `lit/L3-travelling-meld.md` (82 Emergent Mind queries, plus PubMed and Crossref). Cited above, as checked there:
- Spray, Harris & Bennett 1981, *J. Gen. Physiol.* 77:77, PMID 6259274. Lin, Crye & Veenstra 2003, *Circ. Res.* 93:e63, PMID 12946947. Henriquez et al. 2001, *Biophys. J.* 81:2112, PMID 11566782. Haas, Zavala & Landisman 2011, *Science* 334:389, PMID 22021860.
- Levin 2022, "Technological Approach to Mind Everywhere", *Front. Syst. Neurosci.* 16:768201, the section "A Bioelectric Model of the Scaling of the Self". The strand read the quotes through an extraction tool and asks that they be checked against the PDF. Riol, Cervera, Levin & Mafe 2021, *Cancers* 13:5300 (read in full by the strand).
- Greenberg & Hastings 1978, *SIAM J. Appl. Math.*, doi 10.1137/0134040. Kilpatrick & Bressloff 2010, *Physica D*, doi 10.1016/j.physd.2009.06.003 (from memory in the strand).
- Deuflhard & Weber 2005, *Linear Algebra Appl.*, doi 10.1016/j.laa.2004.10.026. Reuter et al. 2018, *J. Chem. Theory Comput.*, doi 10.1021/acs.jctc.8b00079; Reuter, Fackeldey & Weber 2019, *J. Chem. Phys.*, doi 10.1063/1.5064530. Froyland 2013, *Physica D*, doi 10.1016/j.physd.2013.01.013. Koltai, Ciccotti & Schütte 2016, *J. Chem. Phys.*, doi 10.1063/1.4966157.
- I did not read the biology papers myself. The statements about junctions are the strand's, from the records and passages it lists.
