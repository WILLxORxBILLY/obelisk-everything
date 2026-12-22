# The cone model: unified specification, 2026-11-09

Agent-written 2026-11-09 (CST).

Written on Billy's order of 2026-11-09 14:26 CST (item 3 of that message, verbatim in `notes/reconciliation-20261107/DECISIONS.md`): one self-contained master specification, "with close_then_open as the canonical persuadability order".

## How to read this document

**What it is.** One statement of the model as it stands at the end of 2026-11-09: premises, geometry, theorems, the integrated law, the network and inference architecture, measurement, every simulation result (including every failure), what is open, and an index of tests and citations. It is meant to be read without the other files. Every number in it is copied from a source file named beside it. Where a source rounds, this document rounds the same way unless it says otherwise.

**Labels** (as the sources use them):
- **[M]**: proved in the sources, or a cited standard theorem;
- **[N]**: checked numerically only;
- **[R]**: a reading, not a result.

**Status words for premises:** *his ruling* (Billy's words decide it), *proved* (it follows from other premises), *premise only* (assumed, not ruled and not proved).

**Corrections.** Where two sources disagree, the later correction wins. Each such case is marked **Correction:** in one line, and all of them are gathered in Appendix A.

**How it was assembled.** A subagent drafted it from the sources. The parts built during the draft were then filled in from LAW-AS-NETWORK §§9–10: perceived persuadability (§5.12, §6.7) and the hidden-state score estimator (§7.5). On Billy's order of about 15:56 CST the bridge session's results (`notes/bridge-20261109/`) were verified on this folder's code and folded in (LAW-AS-NETWORK §§8.7, 9.5, 10.5, 11):
- multiplicative excitation (§5.3, §6.6);
- the sender's gate in perception (§5.12, §6.7);
- endogenous persuadability in the particle filter (§7.5);
- the co-moving frame (§6.6);
- two anchors that are not opposite (§6.3, §7.3) and the spectral encoder (§7.7);
- reading calendar windows (§6.5);
- the junction citations (§5.3, §6.4).

On Billy's four rulings of 2026-11-09 18:08 CST (verbatim in DECISIONS.md) the law was changed in §5 (marked "(18:08)"), and their theorems, checks and consequences are in §6.8, §8.7 and §10. On his order of 19:27 the likelihood and the quadrant filter followed (§7.2, §7.4, §7.5). On his order of 20:13 the cells were placed in the cone, with links from their windows and motion along their levels (§5.13, §6.9, §8.2). A mechanical check found every decimal number here in a source file or the code. Nothing in this document was fitted to data, no data were touched, and no model file under `notes/cone-model/` was changed (that folder stays frozen until BG-7).

**Where the sources are.** All in `notes/model-update-20261109/` unless said otherwise. The code is in `notes/model-update-20261109/py/`. Billy's rulings are in `notes/reconciliation-20261107/DECISIONS.md`.

## Contents

1. Overview in plain English
2. Premises
3. The geometry
4. The proved results R1 to R9
5. The integrated law
6. Theorems about the law
7. The neural and inference architecture
8. Measurement
9. What the simulations showed, including every failure
10. Open premises and what is not settled
11. Test index
12. Citation index
- Appendix A. Where the sources disagree, and which wins
- Appendix B. Superseded drafts, for history

---

## 1. Overview in plain English

**The space.** There is one axiom, A, at the top. Below it opens a cone. The cone is the *order*: everything that follows from A. Outside the cone is *reality*: everything A does not order. Billy ruled that reality is the outside ("The outside", 2026-11-09 08:44 CST). The cone is read as a light cone: a point is "downstream" of another when it lies in that point's cone.

**What the geometry proves.**
- Nothing in the order can send a signal to reality. Reality can feed the order, and the order keeps everything it receives.
- The order still acts on reality, at first order and exactly, through a constraint of the divergence-theorem kind: every loop drawn in reality reads the order's total. Nothing crosses the edge, and nothing in it is a message. This is possible because the order is deterministic, which Billy stated: "the inside and the cone itself is deterministic" (09:10).
- Reality and the order approach each other without end and never meet.
- Each cell of reality has a setpoint on the cone. The cell, A and the setpoint form a triangle whose area is the cell's one invariant (R9).
- A cell's picture of the order's details is stale. Persuasiveness can never exceed persuadability, and an unpersuadable cell is noise however loud it is.

**What the first law got wrong.** The first law put reality's cells on worldlines and let influence travel along the cone's order. Then no influence can ever get round the compass: it is proved that nothing downstream inside reality reaches the opposite direction (Theorem C). That law failed all three basic checks in simulation. So influence inside reality is taken to run over reality's own *moments*, at one cell per moment, not along depth (premise P-Sig′).

**What the law is now.** Reality at one level is a ring of fixed cells. Waves and clusters of activation move over them; the cells do not move. Each cell holds two units, the movement and the counter, which fire or not. A unit fires with a probability set by its margin: what its neighbours send, plus a background load, plus what it newly reads of the order, minus a threshold and its own fatigue. The neighbour exchange has two parts. The symmetric part is a Hopfield energy, which only settles. The chiral part is the only thing that gives the loop a direction. Every exchange passes through the two cells' persuadability. Persuadability closes on fatigue, relaxes to a resting level, and then opens on present excitation, in that order (Billy, 14:13). New order content opens it only together with persuasion: the excitation is (lit neighbours + outside events) × (1 + κ_π·what is newly read) (Billy, about 15:56). Moments tick in proportion to persuasive uptake, Billy's words "persuasive information uptake / active firing" (12:52), up to a cap per calendar window. Since his rulings of 18:08 there are two timescales. The wave and the order step only on those moments. Fatigue and the resting gates also recover with calendar time, so a quiet system rests. The two units are symmetric poles: either can be triggered, and each answers what it newly reads of the other. A cell's threshold, load and resting gate may differ by sector, and links may reach further than the next cell.

**What it is as a network.** The law is a kinetic Ising recurrent neural network. When every cell is observed, its likelihood is exact and concave in its natural parameters. When only four quadrant counts are observed, the likelihood is a hidden-state one. The four quadrants are the compass harmonic k = 1, smoothed and aliased.

**What simulations showed.** Direction survives noise and comes only from the chiral term. The turn lives in the field's memory, not in a four-part chain. Several declared predictions failed and are reported as failed: persistence under load (F3, A4 and S1), the symmetric null (S2a), the guarded turn at one noise level (S3a), and slow closing of persuadability under the additive excitation of 14:13 (both of its expectations). Under the law since 15:56 both closing rates pass both.

**What is not settled.** The cone's shape, information preservation, the clock's constants, the π-law's rates, whether phase is needed, the funnel, and every parameter. Learning parameters is fitting, and fitting goes through the ml-pipeline gates with Billy's word.

---

## 2. Premises

Each premise has a source and a status. Quotes of Billy are verbatim from `DECISIONS.md` entries dated 2026-11-09. Rulings from earlier days are referred to by date without quotation.

| Id | Premise | Source | Status |
|---|---|---|---|
| P-L | **The light-cone reading.** With c = 1, a point is (D, X, Z), D its depth below A, A = (0, 0, 0). N is the norm on the plane whose unit ball is the cone's cross-section. The closed future cone is C_N = {(D, v) : D ≥ N(v)}, and p ≼ q (q downstream of p) iff q − p ∈ C_N. | THE-THREAD-PROVED §1; FORMAL-MODEL §13.1 records it as S10 | His ruling, 2026-11-08 16:12 CST (as recorded in THE-THREAD-PROVED §1) |
| P-Q1 | **Reality is the outside** of the cone. The inside and surface are the projection of the imaginary ordinal space. | DECISIONS 2026-11-09 08:44: "The outside" | His ruling |
| P-Det | **The order is deterministic**: its state is a fixed function of A and of what has been registered in it. | DECISIONS 09:10: "the inside and the cone itself is deterministic" | His statement (definition) |
| D-5 | **The cone's cross-section is open.** The round section is an agent's choice; the model must not depend on it yet. | DECISIONS 00:44: "Still to be chosen" | His ruling (that it is open) |
| P-Sig | **Signals travel downstream**, along ≼. A signal is an influence that can carry a message; a constraint (such as Gauss's law) is not a signal. | THE-THREAD-PROVED §1 (replaces the earlier, broader P-I) | Premise only. **Replaced inside reality by P-Sig′.** |
| P-Sig′ | **Influence inside reality runs over reality's own moments**, at a finite speed per moment between neighbouring places. Influence leaving the order is excluded, on the grounds of P-Det and R8(e), not of the cone's order. | DECISION-FIXED-CELLS §2.3 | Proved necessary, if the movement's cycle is a turn round the compass (Theorem C, §3.7). Its adoption is premise only (SYNTHESIS §3 item 1 lists it for him to rule). |
| P-Mom | **The moment index is moments of persuasive uptake.** The blank in "moments (of ____)" is filled by his words "persuasive information uptake / active firing". | DECISIONS 10:58 ("we're modeling across moments (of ____) rather than definitionally across time") and 12:52 | His words. The clock's constants and kind (κ, S_max, Poisson or regular) are open. |
| P-π | **The canonical persuadability order is close-then-open**: fatigue closes and relaxation pulls the resting state toward π₀, then present excitation opens the gate. | DECISIONS 14:13 and 14:26 ("with close_then_open as the canonical persuadability order") | His ruling |
| P-E× | **New order content opens a gate only together with persuasion**: E = (lit neighbours + outside events)·(1 + κ_π·n_all). | DECISIONS about 15:56, adopting the "and" reading of his premise of 2026-11-08 23:49 ("it is only through persuasion that they are activated to orient around an updated projection of order") | His ruling |
| P-Link | **The perceived link keeps the sender's gate**: g[i←j] = π_i·π_j·π̂[i←j]. | DECISIONS about 15:56 | His ruling |
| P-S | **Cells learn about the order only from other cells' signals**, not by witnessing source events. | THE-THREAD-PROVED R3(d) | Premise only (his to rule) |
| P-IP | **Reality's rules preserve information.** | THE-THREAD-PROVED R5, R6; §4 item 1 | Premise only (open) |
| P-Dom | **The domain of the expression field.** The flat annulus is run; only the hyperbolic funnel gives the room that grows exponentially toward the material. | wave-pass SYNTHESIS §3 item 2 | Premise only (open; the funnel is not run) |
| P-Bayes | **Cells update by Bayes** (needed for R7(d) as a theorem). | THE-THREAD-PROVED R7 | Premise only |
| P-CS | **The order's total acts as enclosed flux** (a Chern–Simons term, κB = ρ). Needed only for the phase family's Aharonov–Bohm route. | W1; SYNTHESIS §1(c) | Premise only (not adopted) |
| P1 (loop) | **Influence runs E → S → I → O → E**: the loop's direction, outer → input → inner → output. | LAW-AS-NETWORK N5 | Premise only (it is what the chiral term's sign encodes; learnable only with two anchors that are not opposite, N5 and T8) |
| Reg | **An unpersuadable cell's firing registers in the order** (code default `register_unpersuadable=True`). | LAW-AS-NETWORK §2 | Premise only (open) |

**Standards he set on 2026-11-09, which govern every result below.**
- 08:54: "this model is going in front of a panel of phds to be defended. your bar is entirely too low for just updating it". So no change to the model on the strength of a reading alone.
- 10:29: "Prove whether you should or shouldn’t. That is the standard". So a choice of method or model is proved, not proposed.
- 11:24: Markov chains, gradients, eigenvectors and Brownian motion are "table stakes". So every law carries them as its backbone.

**Rulings of 2026-11-09 that bear on data.**
- D-1, 00:33: "Rethink first". The law of motion is rethought before any further test on a social movement.
- D-3, 00:35: "Does not stand". The four-movement generalization test of 2026-11-08 is not a result of record.

---

## 3. The geometry

### 3.1 Regions

- The space is D ≥ 0, since A is at the top.
- **The closed inside**, J⁺(A) = {p : A ≼ p}. The inside proper has D > N(p⊥); the surface has D = N(p⊥).
- **Reality** is the rest: N(p⊥) > D ≥ 0.
- For the round norm, ⟨p, q⟩ = −D_p D_q + X_p X_q + Z_p Z_q.
- On each slice Σ_D (D constant), the order is the cross-section K_D = {N(v) ≤ cD}, and reality is the rest of the slice.

### 3.2 The order (inside) and reality (outside)

- The inside is exactly the set of points comparable with A and below it (R1(a)). It is *the order*: his phrases the inner ordinal and the space of order, from the Gemini thread (THE-THREAD-PROVED §0), name it.
- For the round norm the interval √⟨p, p⟩ is imaginary inside (iτ), real in reality (σ) and zero on the surface (R1(b)). The levels are one family, Q_λ = {⟨p, p⟩ = λ}: λ = −τ² gives the inside's levels (hyperbolic planes), λ = σ² gives reality's levels (de Sitter), λ = 0 gives the cone (R1(c)).
- Reality's levels are annuli S¹ × [0, ∞), with a loop round the axis that cannot be shrunk; the inside's levels are discs (R4(c)).

### 3.3 The light-cone reading, and what crosses

- Under P-L and P-Sig, nothing in the closed inside is upstream of any point of reality (R2(a)), and every point below A has points of reality upstream of it (R2(b)). This holds for every cross-section.
- The order acts on reality by **constraint**, not signal: every loop in reality reads the order's total (R8).
- **Correction:** THE-THREAD-PROVED's first version (before 09:10) called "never physical" a theorem and refuted any field by which the order acts; both were withdrawn at 09:10 after his reply "one such idea is the divergence theorem, no?". The corrected R2 and the new R8 stand.

### 3.4 The compass

- Directions round the axis form the compass: **outer 0°, output 90°, inner 180°, input 270°** (THE-SPACE §1, as reported in wave-pass BRIEF §1).
- **The loop runs outer → input → inner → output**, which is decreasing angle.
- On the ring of the law (§5): N = 24 cells, cell j at 15°·j; outer j = 0, output j = 6, inner j = 12, input j = 18. Loop order is decreasing j.
- **Declared quadrants** (FIELD-SIMULATION-PLAN §1): outer {21, 22, 23, 0, 1, 2}; output {3, …, 8}; inner {9, …, 14}; input {15, …, 20}. Outer is centred half a cell off 0°. This offset matters for the null of every direction call (§9.4, §9.5).

### 3.5 The triangle and setpoint (R9), in brief

For a cell at q in reality, with depth D, lean ρ, direction u_q and separation σ (ρ² = D² + σ²):
- the **setpoint** is s*(q) = ((D + ρ)/2)·(1, u_q), the point where the light ray from q in its own direction meets A's cone;
- the **gap** is |q s*| = (ρ − D)/√2;
- the **window** is α(q) = arccos(D/ρ);
- **4·Area(A, s*, q) = σ²** in every frame.

Full statement in §4, R9.

### 3.6 A key from Obelisk's coordinates to ours

From USEFUL-FROM-OBELISK §0 (positions translate with no reflection, since Obelisk's cells also sit outside the cone; the Lean definitions were checked there):

| Obelisk | Ours (R9) |
|---|---|
| 1 − h | depth D |
| \|x\| | lean ρ |
| departure d = \|x\| − (1 − h) | ρ − D. The gap is d/√2, and σ² = d(d + 2D). |
| `halfWidth p` = arccos((1 − h)/\|x\|) (`Wedges.lean:197`) | the window α = arccos(D/ρ) |
| `segA h d` = (1 − h)/((1 − h) + d) (`CircleSegment.lean:28`) | D/ρ = cos α |

Also proved there in Lean and usable as is: `WedgesApart` (whether two windows miss each other), `unionGap_union` (gaps add for cells whose windows miss), and `interior_share_single` (the share of the order on a cell's side of its dividing line, (α − sin α cos α)/π).

### 3.7 Fixed cells, and Theorem C

**The question** (his, 10:29): should the law be rebuilt on fixed cells? "Prove whether you should or shouldn’t."

**Theorem C [M]** (DECISION-FIXED-CELLS §1). Let p and q be points of reality with p ≼ q.
- (a) For every cross-section: q's direction is never the opposite of p's.
- (b) For the round cross-section: cos(θ_q − θ_p) ≥ [D_p D_q + (σ_p² + σ_q²)/2] / (ρ_p ρ_q) > 0. So they are less than 90° apart.

*Proof of (b).* p ≼ q gives ⟨q − p, q − p⟩ ≤ 0, so 2⟨p, q⟩ ≥ σ_p² + σ_q² > 0. And ⟨p, q⟩ = −D_p D_q + ρ_p ρ_q cos(θ_q − θ_p). Rearrange. ∎

*Proof of (a).* Suppose q⊥ = −k p⊥ with k > 0. Then p ≼ q needs D_q ≥ D_p + (k + 1)N(p⊥), and q in reality needs D_q < k N(p⊥). Together, D_p + N(p⊥) < 0, which is impossible. ∎

**Corollary [M].** ≼ is transitive, and no chain can leave reality through the order and return (R2(a)). So, if influence travels along ≼, no influence ever reaches the opposite part of the loop (any section), and with the round cone it never reaches even the next part, 90° away. A turn round the loop is impossible, whether carried by moving bodies or passed between fixed sites.

**Checks.** `test_T1_round_nothing_downstream_in_reality_is_a_quarter_turn_or_more_away`: of 200,000 random cases, more than 20,000 downstream pairs in reality, all under 90° (widest 74.9°), all meeting the bound. `test_T2_any_section_nothing_downstream_in_reality_lies_in_the_opposite_direction`: round and square. `test_T3_square_section_the_quarter_turn_bound_is_specific_to_the_round_cone`: a square-section pair 110.9° apart. The minimal law's one-hop failure (L4, test M10) is a special case.

**What it decides [M].**
1. Fixed cells are not sufficient: a lattice whose state passes only downstream fails the same way.
2. Fixed cells are not necessary: if influence runs over reality's own moments, the obstruction is gone under either reading.
3. If the movement's cycle is a turn round the compass, P-Sig cannot hold inside reality. It is replaced by P-Sig′.
4. What P-Sig′ does to earlier results:

| Result | What happens to it |
|---|---|
| R2, no signal from the order | Stands, now resting on P-Det and R8(e) |
| R3, every picture of the order is stale | No longer forced by the geometry. Staleness needs a finite speed inside reality, to be measured. |
| L1, L2, L4 of the minimal law | Properties of a law whose cells move along ≼, not of the space |
| R8 | The constraint part is unchanged. Registered deposits act only as their emissions arrive, restated in reality's own moments. |
| R1, R4 to R7, R9 | Unchanged |

**The description chosen.** Fixed sites, because the inner order already uses fixed cells, so the whole space has one description. DECISION-FIXED-CELLS states this as a choice of convenience, not a proof. **Correction:** the wave pass (SYNTHESIS §1(a), later) proves that point cells are the wrong description, for two reasons Theorem C does not give: a field is the sufficient description of dated records (W4, T1), and no point model with local gauge-invariant rules feels the order's enclosed total (W1). The later result wins: the law is a field over fixed cells.

**Both readings have his words** (DECISION-FIXED-CELLS §2.5). Lattice: his question at 10:24, "Have you considered that the cells are just lattice coordinates sort of?". Identity: his earlier words on the same cell over time (W-026) and on agentic cells that cluster and move (T8), as recorded in DECISION-FIXED-CELLS. On a fixed ring, an agent is a pattern over cells (§6.4, P4; §6.6, π-E2).

---

## 4. The proved results R1 to R9, as corrected

Source: THE-THREAD-PROVED.md, with its 09:10 corrections applied. All are [M] with numerical checks. Tests are in `py/test_thread_theorems.py` (16), `py/test_divergence.py` (5) and `py/test_triangulation.py` (8).

### R1. The inside is the order, and it is imaginary [M]

- (a) The closed inside is exactly the set of points comparable with A and below it; A is its least element. Every point of reality is incomparable with A, and reality has no least element.
- (b) For the round norm, ⟨p, p⟩ < 0 inside, > 0 in reality, = 0 on the surface.
- (c) Setting σ = iτ and t = η − iπ/2 carries reality's parametrisation (σ sinh t, σ cosh t·u) onto the inside's (τ cosh η, τ sinh η·u).

*Proof.* (a) A ≼ p iff p ∈ C_N. A point q of reality has N(q⊥) > D_q ≥ 0, so q ∉ C_N and −q ∉ C_N. The point q′ = (D_q, −q⊥) is in reality, and q′ − q, q − q′ both have depth 0 < 2N(q⊥), so q and q′ are incomparable. (b) Immediate. (c) sinh(η − iπ/2) = −i cosh η and cosh(η − iπ/2) = −i sinh η. ∎

*Tests:* `test_R1_no_outside_point_is_comparable_with_A`, `test_R1_interval_is_imaginary_inside_real_outside_zero_on_the_surface`, `test_R1_each_inside_level_is_an_outside_level_at_imaginary_radius`.

### R2. One way only, for signals [M]

For every norm N:
- (a) If p ∈ J⁺(A) and p ≼ q, then q ∈ J⁺(A). No point of the inside or surface is upstream of any point of reality.
- (b) Every p ∈ J⁺(A) other than A has points of reality upstream of it; one is q = (D_p/4, (D_p/2)·u), u = p⊥/N(p⊥) (any unit vector if p⊥ = 0).

*Proof.* (a) C_N is closed under addition by the triangle inequality, and q − A = (q − p) + (p − A). (b) N(q⊥) = D_p/2 > D_p/4, so q is in reality; and N(p⊥ − (D_p/2)u) ≤ D_p/2 ≤ 3D_p/4 = D_p − D_q. ∎

*What it settles (corrected 09:10).* No *signal* from the order reaches reality. It does not rule out influence by constraint (R8). Facts in the order that do not follow from A have their source in reality. None of this depends on the section's shape.

*Tests:* `test_R2_the_closed_inside_is_a_future_set_under_every_norm`, `test_R2_no_point_of_the_closed_inside_has_an_outside_point_downstream` (20,000 random pairs each for round, square and diamond), `test_R2_every_point_below_A_has_outside_points_upstream`.

### R3. Every picture of the order is made in reality, stale, and passed on [M]

Assume P-L and P-Sig. Let a cell of reality be at q.
- (a) No point of J⁺(A) is upstream of q.
- (b) Whatever the cell holds about the order (its picture) was formed from events in reality alone.
- (c) A fact registered from a source event e can be held at q only if e ≼ q: D_q − D_e ≥ N(q⊥ − e⊥). Every picture lags by at least that much.
- (d) A cell's picture changes only through events upstream of it in reality. With P-S, only through other cells: Billy's "only through persuasion".
- (e) *Withdrawn 09:10.* There are two routes from the order to reality: the picture term (details, stale) and R8's constraint field (the total, exact and current).

*Proof.* (a) is R2(a); (b) follows with P-Sig; (c) is the definition of ≼; (d) follows from P-Sig and P-S. ∎

**Correction:** under P-Sig′ (§3.7), R3's staleness is no longer forced by the geometry; it needs a finite speed inside reality, to be measured. The law of §5 has that speed: one cell per moment.

### R4. Never meeting, never at rest [M]

- (a) Round norm (FORMAL-MODEL Theorem 13.1): both families of levels approach the cone with gap s·e^(−t) and never reach it at a finite distance; in the conformal picture both end on the same circle at infinity.
- (b) Every norm: no point of reality is at A's balance (q⊥ ≠ 0).
- (c) Round norm: on each level of reality, the lean ρ = σ cosh t ≥ σ; the level is an annulus whose loop round the axis cannot be shrunk. Each inside level is a disc containing its balance point (τ, 0, 0).

*Proof.* (a) is FORMAL-MODEL Theorem 13.1. (b) is the definition. (c) follows from R1(c): cosh t ≥ 1, and S¹ × [0, ∞) retracts onto S¹. ∎ What (c) does not show: that anything must move.

*Tests:* `test_R4_outside_is_never_balanced_and_its_levels_miss_the_axis`, `test_R4_both_sides_approach_the_surface_and_never_reach_it`.

### R5. Rules, order and complexity [M]

Setting: a radius-1 local rule on a lattice (speed 1); order relative to A is low K(· | A, rule).
- (a) **Rooted.** If every datum is A's, K(state of R at t | A, rule) = O(log(|R| + t)).
- (b) **Unrooted, information-preserving.** If x ↦ state of R is injective, K(state | A, rule, R, t) ≥ K(x | ·) − O(1). For more than a fraction 1 − 2^(−k) of all data, K(state | ·) ≥ n − k − O(1).
- (c) **Counterexample: "inevitable" needs information preservation.** Rule 232 on a 14-cell ring for 6 moments maps 2^14 = 16,384 rows onto 844 rows (14 bits to log₂ 844 = 9.72 bits). Rule 0 maps all rows to one. The second-order reversible rule maps all 2^16 states of an 8-cell ring one to one.
- (d) **Counterexample: irregular behaviour inside one source's cone.** Rule 30 from one seed compresses only to 0.689 of raw size (400 moments); rule 90 to 0.086. Both have K = O(log t).
- (e) **RULES = ENTROPY.** K(r₁, …, r_m | A) = Σᵢ K(rᵢ | A, r₁ … r_{i−1}) + O(m log L).

*Proof.* (a) the simulator prints the state; (b) recover x by checking all 2ⁿ candidates, plus counting; (c), (d) computed; (e) the chain rule for K (Li & Vitányi, cited from memory). ∎

*What it settles.* T4 is proved under information preservation and refuted for dissipative rules (X3). "Order inside" means fixed by A, not regular-looking (X2). *Tests:* `test_R5_counterexample_dissipative_rules_destroy_information`, `test_R5_counterexample_irregular_behaviour_inside_one_source_cone`.

### R6. The order cannot be reality's computation [M]

Setting: s(t+1, x) = f(s(t, x−1), s(t, x), s(t, x+1)) XOR s(t−1, x) (Fredkin's construction), A at (c₀, 0).
- (a) The inside's content at T is a function of its content at T+1. What the inside holds never decreases.
- (b) Reality's two-slice cell count falls by 4 each moment.
- (c) Data from reality enter the inside: flipping (c₀ + 5, 0) changes the inside from moment 4 on.
- (d) So the order of T4 (content fixed by A) cannot be the physical inside; it can only be A's order itself. T4 and T5 are one claim. Billy's 09:10 statement states the premise outright.

*Proof.* (a) s(T−1, x) = f(s(T, ·)) XOR s(T+1, x), with every cell used inside at T+1; data processing. (b) count. (c) computed. (d) from (a), (c), R5(b). ∎ *Limit:* (a) is for second-order reversible rules only.

*Tests:* `test_R6_the_inside_never_forgets_and_the_outside_does` (20 runs, T up to 30), `test_R2_R5_a_change_spacelike_to_A_enters_the_inside`.

### R7. Persuasion [M]

Setting: for a cell K, F is the factspace, X_K what reaches it, S_K its state (picture), O_K its signal. No intent: F → X_K → S_K → O_K is a Markov chain. **Persuadability** π_K = I(X_K; S_K). **Persuasiveness** I(F; O_K). **Activation** is the signal's size, a separate quantity.
- (a) I(F; O_K) ≤ I(F; S_K) ≤ π_K. An unpersuadable cell (π_K = 0) carries no information however loud: it is noise.
- (b) Any one-to-one relabelling of the signal, scaling included, leaves every mutual information unchanged. Activation and persuasiveness are independent.
- (c) What J's state gains about F from K is at most min(I(F; O_K), π_J). A two-way loop needs both cells persuadable.
- (d) **Perceived persuadability.** If J updates by Bayes under a model that makes K's signal independent of F, J's posterior equals its prior, whatever K is. Actual persuadability bounds the information available; perceived persuadability decides whether the receiver uses it.

*Proof.* (a), (c) data processing; (b) invariance under injective maps; (d) Bayes with a likelihood constant in F. ∎ *Premise:* (d) assumes P-Bayes.

*Tests:* `test_R7_output_never_carries_more_than_the_state_took_in` (3,000 random chains), `test_R7_an_unpersuadable_cell_is_noise_however_loud`, `test_R7_amplitude_does_not_change_information`, `test_R7_a_receiver_that_takes_the_sender_as_unpersuadable_does_not_update`.

### R8. The divergence route: the order acts on reality at first order, and nothing crosses [M]

Premises P-L, P-Sig, P-Det. The order carries content density ρ; reality carries a field E with ∇·E = ρ on every slice.
- (a) **Every loop in reality reads the order's total.** For every closed γ in reality enclosing K_D, ∮_γ E·n = Q(D) = ∫_{K_D} ρ. In two space dimensions, E = (Q/2πr) r̂ + (terms in p)/r² + O(1/r³), with p = ∫ ρ v dA the content's net lean. The total is the leading term; its lean is the next. This holds for every section.
- (b) **The order only gains.** If content is a conserved, future-directed causal current, the order's content changes only by inflow from reality, and never decreases.
- (c) **No signal.** Under Maxwell evolution, d/dD ∮_γ E·n = −∮_γ J·n: nothing the order does inside changes any flux reality reads.
- (d) **What reality does not read.** Reality is the domain of dependence of the first slice with A removed; rearrangements inside the order are never seen in reality. Content that came in keeps, in reality's field, the state it had when it crossed.
- (e) **Determinism makes acting at once possible.** The part of the order fixed by A has nothing that can be set, so a coupling of any speed from it carries no signal. The registered part varies with reality's events, so it may act only through conserved totals.
- (f) **A's own imprint.** If A carries Q_A, every loop round A reads Q_A from the first slice on.

*Proof.* (a) divergence theorem between γ and the cone; far field from ln|r − r′| = ln r − (r̂·r′)/r + O(1/r²). (b) integrate ∂_μJ^μ = 0 over J⁺(A); flux through the cone is inward only. (c) ∮(∇^⊥B)·n dl = ∮dB = 0. (d) domain of dependence of hyperbolic equations. (e) P-Det. (f) (a) on Σ₀ with (d). ∎

*Tests* (`test_divergence.py`): `test_R8a_every_loop_in_reality_reads_the_orders_total_exactly` (twelve random contents; circles of radius 1.2 to 40 read the total to 6 places); `test_R8a_the_total_is_the_leading_term_and_the_lean_comes_next` (remainder falls as 1/R³); `test_R8a_discrete_divergence_theorem_is_exact`; `test_R8c_motion_inside_the_order_never_changes_any_flux_read_in_reality` (Maxwell 2+1 on a Yee grid; three loops keep their flux to 9 places); `test_R8d_motion_inside_the_order_is_invisible_everywhere_in_reality` (fields outside bit-for-bit equal; the difference front sits at 2, 3, …, 13 cells after steps 1 to 12).

*Still to rule:* what E is in the model's terms, and what ρ counts. [R] One candidate for E is W-082 activation, the salience of A, read as the strength of A's imprint at a cell.

### R9. The triangle: a cell, the axiom, and the cell's setpoint [M]

Premise P-L with the round section. His words (DECISIONS 09:24): "triangulation between position in the excitement space, A, and a point on the surface of the cone".

**Definition.** s*(q) = ((D + ρ)/2)·(1, u_q). Three descriptions name this one point: (i) where the light ray from q in its own direction meets A's cone; (ii) the first point of the order the cell can reach; (iii) the point of the surface halfway between the cell and its mirror m(q) = (ρ, D·u_q).

- (a) The side A–s* runs along the cone; s*–q is a light ray. The third side, A–q, has square σ².
- (b) **Window and horizon.** Along direction θ, q's light cone meets A's cone at λ(θ) = σ²/(2⟨q, k_θ⟩), only inside |θ − θ_q| < α(q) = arccos(D/ρ). At the window's edges λ → ∞: the two ends of the cell's dividing line on the circle at infinity (kinematic space: a de Sitter point is a geodesic of the hyperbolic plane).
- (c) **Pythagoras.** In reality ρ² = D² + σ²; in the order D² = ρ² + τ². And 4·Area(A, s*, q) = σ² in every frame, since boosts keep area.
- (d) **The asymptote is the same law.** On a level, |q s*|·|A s*| = σ²/2: gap and setpoint depth are inversely proportional; the gap shrinks and never reaches zero.
- (e) The mirror m(q) has τ = σ, the same setpoint and the same area.
- (f) q ↔ (σ, θ_q, α), with D = σ cot α and ρ = σ/sin α. As ρ → D, α → 0. At D = 0 the window is a half circle.

*Proof.* (a) s* − q = ((ρ − D)/2)(1, −u_q) is null and future-directed. (b) solve ⟨λk − q, λk − q⟩ = 0; the least λ is at θ = θ_q, (ρ + D)/2. (c) in q's plane, Area = ½|det(s*, q)| = σ²/4. (d) |A s*| = (D + ρ)/√2, |q s*| = (ρ − D)/√2; on a level ρ − D = σe^(−t), ρ + D = σe^(t). (e) same D + ρ, ⟨m, m⟩ = −(ρ² − D²). (f) cos α = D/ρ. ∎

*Tests* (`test_triangulation.py`): `test_R9a_the_setpoint_is_on_the_cone_and_joined_to_the_cell_by_light`, `test_R9b_the_setpoint_is_the_first_point_of_the_order_the_cell_can_reach` (720 directions), `test_R9c_four_times_the_triangles_area_is_the_separation_squared`, `test_R9c_pythagoras_on_both_sides`, `test_R9c_the_area_does_not_depend_on_the_frame`, `test_R9d_on_a_level_of_reality_gap_times_setpoint_depth_is_constant`, `test_R9e_the_cell_and_its_mirror_share_the_setpoint_and_the_triangle`, `test_R9f_the_window_closes_onto_the_setpoint_as_the_cell_nears_the_cone`.

*Readings.* [R] Bach's setpoint is s*, with regulation error the gap; Levin's geometric free lunch is (c) and (d). These are readings of his words about those authors; no source of theirs was checked. [R] A prediction, untested: a cell facing a shallow (constitutive) setpoint stands far from the ideal; one facing a deep (material) setpoint can come close. [R] Two cells' windows overlap iff |θ_J − θ_K| < α_J + α_K (Davidson's triangulation of two creatures and a shared object).

### What is refuted (THE-THREAD-PROVED §3)

- **X1** (withdrawn as first stated, 09:10): only a field that *signals* from the order is ruled out; a constraint field is allowed (R8).
- **X2**: reality as computational irreducibility and the order as reducibility. Refuted twice: no signal from A reaches reality at all (R2), and irreducible-looking behaviour occurs inside one source's cone (R5(d)).
- **X3**: "inevitable" complexity under every rule. Refuted for dissipative rules (R5(c)).
- **X4**: a derivation of the coupling χ_J·χ_K from Onsager reciprocity. Not a derivation; R7 gives the bound without it.
- **X5**: a PageRank ratchet with "zero free parameters". PageRank has a damping parameter.
- **X6**: version 8 statements made false by P-Q1 and R2 (THE-SPACE §3's heading "reality's levels"; FORMAL-MODEL §12.0; PROOF-DYNAMICS placing the cells inside the cone).
- **X7**: a cell "sees the factspace through its dividing line". Survives as geometry, fails as perception (R3(a)).

---

## 5. The integrated law

One statement, complete. Sources: MOTION-INTEGRATION §2, LAW-AS-NETWORK §§2, 3, 4, 8.6; code `py/field_law.py`, `py/field_law_stochastic.py`, `py/integrated_law.py`, `py/clock_gate.py`. Where the code and the text differ in a default, the canonical choice is stated.

**Billy's rulings of 2026-11-09 18:08 CST** (four; verbatim in DECISIONS.md; the parts they change are marked "(18:08)"):
1. **Two timescales.** The wave state, the refractory counts and the order's deposits step only on moments of uptake. Fatigue and the resting gates also relax per calendar window (§5.7, §5.8). Default in the code: `GatedClock(calendar_relax=True)`.
2. **Two symmetric poles.** A trigger or outside event may enter either species, and the movement answers newly read counter content as the counter answers movement content (§5.5). Default: `symmetric_poles=True`, κ_MK = κ_K.
3. **Cells may differ.** θ, G and π₀ take one value, four quadrant values [E, S, I, O], or one value per cell (§5.1, §5.9).
4. **Longer-range links.** An optional list of links (d, w_f,d, w_b,d), default the nearest-neighbour ring (§5.1, §5.4, §5.5).

**The law of before** (everything run up to 18:08, and every result in §6.1 to §6.7 and §9) is reached exactly with `symmetric_poles=False`, scalar constants, the default links and `calendar_relax=False`. With those flags all 138 earlier tests pass unchanged (§11).

### 5.1 Space, moments and state

- **Space.** One level of reality: a ring of N fixed cells, i ∈ ℤ_N, cell i at angle 2πi/N. Declared N = 24. Ring distance d(i, j) = min(|i − j| mod N, N − |i − j| mod N). Loop order is decreasing i.
- **Links (18:08, Ruling 4).** Exchange runs over a list of links (d, w_f,d, w_b,d), 1 ≤ d ≤ N/2: cell i takes w_f,d from cell i + d and w_b,d from cell i − d. The default is the one link (1, w_f, w_b), the nearest-neighbour ring. A link with d > 1 lets activation move d cells per moment, so the one-cell-per-moment cone of exchange holds only at the default (CP3, §6.8).
- **Sectors (18:08, Ruling 3).** The four declared quadrants are the sectors of the loop E → S → I → O: E = outer {21, …, 2}, S = input {15, …, 20}, I = inner {9, …, 14}, O = output {3, …, 8} (`field_law.quadrant_cells`). A cell constant given as [v_E, v_S, v_I, v_O] takes v_E on every outer cell, and so on.
- **Moments.** s = 0, 1, 2, … , an integer index: moments of persuasive uptake (P-Mom). Every update at s + 1 reads only states at s, from cells at distance 0 or 1, plus retarded reads of the order. So influence moves at most one cell per moment.
- **State at moment s**, for each cell i and each species X ∈ {M (movement), K (counter)}:
  - activity a_X(i, s) ∈ {0, 1};
  - refractory count r_X(i, s) ∈ {0, 1, …, R};
  - fatigue F_X(i, s) ≥ 0;
  - persuadability π_i(s) ∈ [0, 1], shared by both species.
- **Constants per cell (18:08, Ruling 3):** threshold θ_i, load G_i and resting gate π₀,i. One value for every cell is the law of before.
- **Two timescales (18:08, Ruling 1).** Activity, refractory counts and the order (its deposits and what each cell has read of it) change only inside a moment. Fatigue and π change inside moments as before, and also once per calendar window (§5.8).
- **The order**: A's imprint Q_A and every deposit dep_X(j, u) made so far. It only gains.

### 5.2 The order, read retarded

Let C^tag_j(t) = Σ_{u ≤ t} dep^tag(j, u), the cumulative deposits of cell j (tag "all" = M + K, or "M").
- What cell i has read of the order by moment s:

  Q_read(i, s) = Q_A + Σ_j C^all_j(s − d(i, j)),   Q^M_read(i, s) = Σ_j C^M_j(s − d(i, j)),   Q^K_read(i, s) = Σ_j C^K_j(s − d(i, j)),

  with terms whose argument is negative omitted.
- What is newly read: n_all(i, s) = Q_read(i, s) − Q_read(i, s − 1), and n_M(i, s), n_K(i, s) likewise (with Q_read(i, −1) = Q_A). n_K is new at 18:08 (Ruling 2).

This is R8's rule for registered content under P-Sig′: a deposit acts only as its emission arrives, at one cell per moment.

### 5.3 Persuadability

Either given (π_i(s) a fixed input) or endogenous. The endogenous law is canonical in **close-then-open order** (P-π). Starting from π_i(0) = π₀, at each moment s, before any cell decides:

- excitation: **E_i(s) = (Σ_{X ∈ {M, K}} Σ_{δ = ±1} a_X(i + δ, s) + I_i(s))·(1 + κ_π·n_all(i, s))**, where I_i(s) is the amplitude of any trigger or outside event at cell i at moment s, into either species (18:08). New order content opens the gate only together with persuasion (P-E×, Billy, about 15:56). A quiet cell with no outside event has E = 0, whatever it reads. With longer links (18:08) the sum over δ runs over ±d for every link with a nonzero weight;
- close on fatigue: π_b = π_i(s − 1)·exp(−γ(F_M(i, s) + F_K(i, s)));
- relax to the baseline: π_r = π_b + λ(π₀,i − π_b), the cell's own baseline (18:08, Ruling 3);
- open on present excitation: **π_i(s) = π_r + (1 − e^{−αE_i(s)})·(1 − π_r)**.

Each step keeps π in [0, 1]. Between moments, once per calendar window, π also relaxes toward π₀,i (18:08, Ruling 1; §5.8). Billy's reasoning, verbatim (14:13): "fatigue-closing and relaxation toward baseline act on the cell's prior/resting state (closing the wake when E = 0), and arriving excitation E at moment s opens the gate from that resting state toward 1".

**Code note.** Since 15:00, `order="close_then_open"` is the default in `py/integrated_law.py` and `py/kinetic_ising.py` (Billy, 15:00). The 13:56 order is reached only by passing `order="open_then_close"` explicitly. The legacy checks do so (`test_endogenous_pi.py`, entries "slow" and "fast"). `py/reproduce_pi_persistence_1356.py` reran the checksummed 13:56 persistence check that way: all 600 runs matched the record exactly (`reproduce-pi-persistence-1356.log`).

**Code note (excitation).** Since about 16:00, `excitation="multiplicative"` is the default in `py/integrated_law.py` and in `kinetic_ising.pi_update`, which `decisions_pi` and the particle filter share. `"additive"` reproduces the earlier checks exactly: the 13:56 check (with the old order) and the 14:14 check, 0 of 600 runs differing in each (`reproduce-pi-persistence-1356.log`, `reproduce-pi-persistence-1414.log`).

**Correction:** the 13:56 law applied the steps as open, then close, then relax. Billy corrected the order at 14:13; the 13:56 order is history only (§6.6 keeps its results as the record).

**Correction:** from 13:56 to 15:56 the excitation was additive, E = lit + κ_π·n_all + I.
- The order's read reaches every cell within 12 moments, and includes a cell's own deposit at distance 0.
- So the additive form held quiet cells open all round the ring: their resting gates were 0.75 (fast) and 0.91 (slow), above the 0.42 relay threshold (T1 to T3, §6.6).
- It is the record (`excitation="additive"`).

**Biology [R]** (his words of 13:56: junctions are "voltage-gated and fatigue-gated"; LAW-AS-NETWORK §11.4). The citations support two different mechanisms.
- *Transjunctional voltage gating.*
  - Junctional conductance falls steeply when the two cells' voltages differ, of either polarity (Spray, Harris & Bennett 1981).
  - Connexin43 conductance falls 50% to 60% during an action potential and recovers as the difference returns toward 0 (Lin, Crye & Veenstra 2003).
  - In simulation this matters for propagation only when coupling is poor (Henriquez et al. 2001).
- *Use-dependent depression.* Coupling falls after coordinated burst firing, asymmetric by direction of use (Haas, Zavala & Landisman 2011).
- **[M]** On this ring every decision is taken by a dark, eligible cell, and every exchange entering it comes from a lit neighbour. So a gate that depends only on whether the two cells differ is one factor on every exchange: a rescaling of w_f and w_b, which cannot tell a front from a stray firing. The law's gate is the second kind: it closes on a cell's own fatigue and opens on its own excitation. This sorts the citations; it asks no change to the law.

### 5.4 Conductance

Neighbours exchange through a mutual conductance g_{i,i+1}(s) = π_i(s)·π_{i+1}(s). [R] Both sides' channels must open, and they open independently. Any symmetric gate with g ≤ min(π_i, π_j) and g(1, 1) = 1 gives the same theorems (LAW-AS-NETWORK §2). A longer link (18:08) is gated the same way between its two ends: g_{i,i+d} = π_i·π_{i+d} (CP4, §6.8).

### 5.5 The margin, and the exchange split

With w_f = w(1 + χ) and w_b = w(1 − χ), w = 1 by convention:

- **Symmetric (Hopfield) part:** w_S = (w_f + w_b)/2 = w.
- **Chiral (Sompolinsky–Kanter) part:** w_K = (w_f − w_b)/2 = wχ.

The margin of species X at cell i at moment s is

  m_X(i, s) = g_{i,i+1} w_f a_X(i+1, s) + g_{i−1,i} w_b a_X(i−1, s) + G + π_i(s)·ext_X(i, s) − θ − F_X(i, s),

equivalently, with g⁺ = g_{i,i+1} and g⁻ = g_{i−1,i}:

  m_X = w_S·(g⁺a_X(i+1) + g⁻a_X(i−1)) + w_K·(g⁺a_X(i+1) − g⁻a_X(i−1)) + G + π_i·ext_X − θ − F_X,

where
- ext_M(i, s) = κ_E·n_all(i, s) + κ_MK·n_K(i, s) + I^M_i(s): the order newly read, the movement's answer to newly read counter content (18:08, Ruling 2), and the trigger or outside events into M;
- ext_K(i, s) = κ_K·n_M(i, s) + I^K_i(s): the counter's answer to newly read movement content, and the trigger or outside events into K (18:08). Before 18:08 the counter rose only on newly read movement content and nothing outside entered it;
- G is the background load. It is **not gated**: a drive common to every cell carries no signal (W2, L·1 = 0).

**(18:08) The margin in full**, with per-cell constants and the list of links:

  m_X(i, s) = Σ_links [g_{i,i+d} w_f,d a_X(i+d, s) + g_{i−d,i} w_b,d a_X(i−d, s)] + G_i + π_i(s)·ext_X(i, s) − θ_i − F_X(i, s),

and κ_MK = κ_K by default (`symmetric_poles=True`), 0 in the law of before. With κ_E = 0 and κ_MK = κ_K the two species' margins have the same form, so the poles are exchangeable (SP3, §6.8).

### 5.6 Firing, and the noise β

A unit is **eligible** if r_X(i, s) = 0 (it has not fired in the last R moments). Then

  P(a_X(i, s+1) = 1 | past) = σ(β·m_X(i, s)),   σ(z) = 1/(1 + e^{−z}),

and an ineligible unit does not fire. β is the inverse noise. At β = ∞ (code: `beta=None`) the rule is: fire iff m ≥ 0.

### 5.7 Refractoriness, fatigue, deposits

Given the firings, everything else is deterministic:
- **Refractoriness:** if the unit fires, r ← R; otherwise r ← max(0, r − 1).
- **Fatigue:** F_X(i, s+1) = F_X(i, s)·(1 − 1/τ_F) + φ·a_X(i, s). Equivalently F_X(i, s) = φ·h_X(i, s), with h_X(i, s) = Σ_{u<s} (1 − 1/τ_F)^{s−1−u} a_X(i, u). [R] Fatigue is spike-frequency adaptation. Between moments, once per calendar window, it also decays by the factor (1 − 1/τ_F^cal) (18:08, Ruling 1; §5.8), so the closed form holds between windows only.
- **Deposits:** each firing at (i, s+1) deposits 1 unit, tagged X, into the order at cell i at moment s+1. By default every firing registers, including an unpersuadable cell's (premise Reg).

So the order stays a fixed function of A and of what reality registers in it (P-Det).

### 5.8 The moment clock of persuasive uptake

Calendar windows t = 0, 1, 2, … are turned into moments by a gate (LAW-AS-NETWORK §3; `py/clock_gate.py`).
- **Uptake:** U_t = Σ_{X, i} [g_{i,i+1} w_f a_X(i+1) + g_{i−1,i} w_b a_X(i−1)] + Σ_{waiting events (c, a)} π_c·a.
- **Ticks:** N_t ~ Poisson(κ·U_t) (*Poisson* clock), or N_t = the whole part of an accumulator fed κ·U_t each window (*regular* clock).
- **Cap:** Δs_t = min(S_max, N_t) moments of §5.1 to §5.7 are run in window t.
- Outside events wait for the next tick and are delivered at the first moment ticked.
- k₀ = 0: with no persuasive uptake nothing ticks, as his words of 12:52 require ("when only unpersuadable noise occurs, Δs_t → 0"). The code's option k₀ > 0 gives version 8's P5 clock, ds = (k₀ + k₁·activation) dt, kept only for comparison.
- Thermal noise acts only when moments tick. So on a dark ring with nothing waiting no moment ticks and nothing fires (T9, §6.5 C7). What calendar windows can and cannot show of the law is in §6.5 (C7 to C11, T6).
- **Events name their species (18:08).** An event is (cell, amplitude) into M, as before, or (cell, amplitude, X) into X ∈ {M, K}. Either kind counts in U_t as π_c·a.
- **Calendar relaxation (18:08, Ruling 1).** After window t's Δs_t moments (whether or not any ticked), once:

  F_X(i) ← F_X(i)·(1 − 1/τ_F^cal),   π_i ← π₀,i + (1 − λ^cal)·(π_i − π₀,i)   (endogenous π only).

  Nothing else changes: activity, refractory counts, the order, its reads and the moment index. Declared (agent's values, not fitted): τ_F^cal = 100 windows and λ^cal = 0.05 per window, the same numbers as the declared τ_F and the slow λ, so one quiet window does to fatigue and to a resting gate what one quiet moment does. Code: `IntegratedField.calendar_relax(dt, tau_F_cal, lam_cal)`, called by `GatedClock.window` when `calendar_relax=True` (the default). `calendar_relax=False` is the clock of before.
  - [R] *Agent's reading, not ruled:* the calendar relaxation is added to the relaxation inside moments (τ_F, λ), not put in its place. So a field stepped moment by moment without the clock is unchanged by Ruling 1, and during a busy window fatigue and gates relax both ways.

### 5.9 Declared values (none fitted)

| Symbol | Value | Source |
|---|---|---|
| N | 24 | FIELD-SIMULATION-PLAN §1 |
| θ (threshold) | 0.9 | §2 there |
| R (refractory) | 3 moments | §2 there |
| τ_F, φ (fatigue) | 100, 0.15 | §2 there |
| κ_E (order drive) | 0.05 per unit newly read | §2 there |
| κ_K (counter's reaction) | 0.5 | §2 there |
| Q_A | 1 | §1 there |
| χ | 0.5 (directed) or 0 (undirected) | §2 there (w_f = 1.5, w_b = 0.5 when χ = 0.5) |
| G (load) | 0 or 0.3 | §2 there |
| Trigger | 2.0 into M at cell 0 at moment 10 | §1 there; plan 2 draws the cell from outer |
| β | 20, 10, 6, 4 (noisy runs); ∞ (11:13 run) | NOISY-FIELD-SIMULATION-PLAN §1 |
| π₀, α, κ_π | 0.3, 3, 0.1 | LAW-AS-NETWORK §8.1, "chosen to display the law and not fitted" |
| (γ, λ) | slow (0.05, 0.05); fast (0.2, 0.2) | same |
| κ, S_max, clock kind | κ = 0.25, S_max = 6, Poisson (declared 15:00; `py/clock_gate.py`) | S_max: a quarter turn per window, the largest block at which a quadrant record still read direction in noisy run 1 (B2). κ: a lone front at full gates (exchange current 4) ticks one moment per window on average. Declared, not fitted |
| τ_F^cal, λ^cal (18:08) | 100 windows, 0.05 per window (`py/clock_gate.py`, `TAU_F_CAL`, `LAM_CAL`) | Agent's values on Ruling 1's "tau_F_cal=..., lam_cal=...": the numbers of the declared τ_F and slow λ. After 400 quiet windows fatigue is 1.8% of what it was and a gate is within 10⁻⁹ of its baseline; after 40, 67% and 13%. Declared, not fitted |
| κ_MK (18:08) | κ_K (0.5) | Ruling 2: "kM_K defaulting to kK when symmetric_poles=True". 0 in the law of before |
| θ_i, G_i, π₀,i (18:08) | one value each, as above | Ruling 3 allows four quadrant values or one per cell; none other is declared |
| Links (18:08) | [(1, w_f, w_b)] | Ruling 4's default |

### 5.10 Limits

- **β → ∞** gives the deterministic field law run at 11:13 (`ThresholdField`), with the proved error bound of Proposition 1 (§6.2).
- **π ≡ 1** gives the noisy law of MOTION-INTEGRATION §2 (`StochasticThresholdField`) exactly (PU1, with and without noise).
- **Gates held open** in the endogenous law (π₀ = 1, α = γ = λ = 0) gives the same law exactly, under either order, and π stays at 1 (EP3).
- **χ = 0** is the undirected law: no direction in the ensemble (Proposition 2).
- **One moment per window** is the moment-space law itself. **k₀ > 0** in the clock gives version 8's P5 clock.
- **(18:08)** `symmetric_poles=False` with scalar constants and the default link is the law of before, firing for firing (SP4; and all 138 earlier tests, §11). `calendar_relax=False` is the clock of before (TT2).

### 5.11 What the law does not contain

- **No phase.** The phase-bearing family (a gauge-coupled Dirac walk with self-coupling) is carried as a rival only. As specified it is closed and unitary, cannot turn the loop from a local trigger, and cannot express load or a counter species; it needs an open-system form, not built (FIELD-SIMULATION-RESULT §2.4).
- **No depth dimension.** One level only; the funnel and the direction along depth are not run.
- **No attributed pictures between named senders.** On one ring with one stance per species there is no sender to attribute, so only the meld is exercised (FIELD-SIMULATION-PLAN §6).
- **Perceived persuadability** is in §5.12. Its 14:26 blind spot is removed (§6.7, PP7, on the record law). Under the law an unpersuadable sender is cut off by its own gate (PP14).

### 5.12 Perceived persuadability in the law

**From LAW-AS-NETWORK §9.4 (the law since 15:00; §9.1's 14:26 estimator is the record, `mode="gate"`).** Code: `py/perceived_law.py`, `mode="bayes"`. Checks: `py/test_perception.py`.

**The perception.** Receiver i keeps, for each neighbour j, a perception π̂[i←j](s) ∈ [0, 1]: its posterior probability that j is responsive (R7 (d), Bayes under i's own model of j). Each neighbour is tested through the strong coupling (w_f):
- **The downstream neighbour (j = i − 1), by its replies to i.**
  - Contexts are moments when j was eligible.
  - "Tested" means i fired at s − 1; "quiet" means i did not. The outcome is whether j fired at s.
- **The upstream neighbour (j = i + 1), the one that drives i, by its replies to its own far neighbour, read in the record.**
  - The residual R_i(s) = n_M(i, s) − (i's own movement deposit at s) − (its two neighbours' movement deposits at s − 1) holds what arrived from distance ≥ 2.
  - A decision of j taken at s − 2 is tested when j was eligible, i was quiet, and i's other neighbour was quiet over s − 4 … s − 2.
  - It is corroborated if R_i(s) ≥ r_c, and quiet otherwise. The outcome is whether j fired at s − 1.
  - This needs no firing of i, so the refractory blind spot of the reply channel (PP5) cannot arise.

**The decision.**
- With m₁, r₁ (tested contexts, firings) and m₀, r₀ (quiet), each discounted by ρ per moment:
  - p₀ = (r₀ + ½)/(m₀ + 1) and p₁ = p₀ + λ₁(1 − p₀);
  - log LR = r₁·log(p₁/p₀) + (m₁ − r₁)·log((1 − p₁)/(1 − p₀));
  - π̂ = σ(logit(π̂₀) + log LR).
- **The gate.** The exchange from j into i passes **g[i←j] = π_i·π_j·π̂[i←j]**: §5.4's product gate times the receiver's trust (P-Link, Billy, about 15:56; `perception["link"] = "sender_kept"`, the default).
  - The sender's gate is a fact at the sender's end of the link (R7 (a)). The receiver does not read π_j; it adds its own judgement of j's behaviour on top (R7 (d)).
  - With trust 1 this is §5.4's law exactly.
  - Perception gates the neighbour exchange only. What the order broadcasts arrives ungated by trust.
- **Correction:** from 14:26 to 15:56 the gate was π_i·π̂[i←j], which dropped the sender's gate. A resting sender's stray firing then passed at every load, even none (T7, §6.7). That form is the record (`link="receiver_only"`).
- **Locality.** Everything used is at cell i: its own reads, its own firings, and its neighbours' firings. The cone is kept.

**Declared constants (not fitted):** r_c = 2, λ₁ = 0.5, π̂₀ = 0.9, ρ = 0.999.

**What has and has not been run with perception on.** §6.6's envelope and persistence results used §5.4's product gate. They have not been rerun with perception on. With trust 1 the perceiving law is §5.4's exactly (PP13), and between genuine neighbours trust stays above 0.99 (PP8).

### 5.13 The cells placed in the cone (Billy's order of 20:13 CST)

Code: `py/cone_3d_law.py` (`ConeCell`, `ConeField`). Checks: `py/test_cone_3d_law.py` (§6.9). Agent-written on his order; the law below is a candidate, run on simulated records only.

**Where each cell sits.** Cell i of reality is a point (D_i, ρ_i, θ_i) outside A's cone, ρ_i > D_i ≥ 0. Its direction is θ_i = 2πi/N on the ring, or any angle. The dictionary is exact (§3.5, §3.6, R9):

| Quantity | Formula | Source |
|---|---|---|
| Obelisk's height and departure | h = 1 − D, d = ρ − D | §3.6 |
| separation (the cell's level) | σ = √(ρ² − D²) = √(d(d + 2D)); 4·Area(A, s*, q) = σ² | R9(c) |
| setpoint, gap, setpoint depth | s* = ((D + ρ)/2)(1, u_θ); g = d/√2; \|A s*\| = (ρ + D)/√2; g·\|A s*\| = σ²/2 | R9(d) |
| window | α = arccos(D/ρ) = 2·arctan(√2·g/σ); 0 on or inside the cone | `Wedges.lean` `halfWidth` (line 197), R9(b) |
| windows that miss | α_i + α_j ≤ angle(θ_i, θ_j) | `WedgesApart` (line 261) |
| the gap of a drawing | drawn volume minus the cone's; adds for cells whose windows miss | `unionGap`, `unionGap_union` (lines 420, 442) |
| interior share | (α − sin α·cos α)/π, with segA = D/ρ = cos α | `CircleSegment.lean` `interior_share_single` (line 632) |

`union_gap` computes the tent drawing (`shadowOf p`, the convex hull of a cell and Obelisk's unit cone) by counting one fixed grid in Obelisk's slab 0 ≤ D ≤ 1. Membership in a tent is exact up to rounding: a quadratic in the mixing weight.

**Links from windows (Ruling 4 derived).** Cells i and j exchange exactly when their windows overlap, i.e. when they are not `WedgesApart`: angle(θ_i, θ_j) < α_i + α_j (R9(b)'s overlap, his "triangulation").
- The cell ahead in angle (counter-clockwise, the loop's source side) sends with w_f, the one behind with w_b, through g_ij = π_i·π_j.
- [R] *Agent's choice, not ruled:* every link carries the same (w_f, w_b), whatever its length.
- Excitation (§5.3) counts lit units over the same links.
- **Uniform windows.** At one level with π/N < α₀ ≤ 2π/N (for N = 24, π/24 < α₀ ≤ π/12) each cell links to exactly its two neighbours, and the field is §5.1 to §5.12's ring exactly (§6.9). His order wrote the range as "π/N < 2α₀ ≤ 2π/N (i.e. π/24 < α₀ ≤ π/12)". The first form gives no links at all, since neighbours sit 2π/N apart and a link needs distance < 2α₀. The code uses the second form, the range his result needs.
- **Wider windows.** Windows widen with departure (α → π/2 as D → 0), so cells far from the cone link across the compass. Windows narrow as cells approach their setpoints.

**Level motion (R9(d)).** With η_g > 0, after each moment s,

  g_i(s + 1) = g_i(s)·exp(−η_g·π_i(s)·u_i(s)),

where u_i(s) ≥ 0 is the gated exchange current cell i received at moment s, both species together.
- σ_i and θ_i stay. D_i, ρ_i, α_i and |A s*_i| follow from (σ_i, g_i): d = √2·g, D = (σ² − d²)/(2d), ρ = D + d.
- So persuasive uptake moves a cell along its own level toward its setpoint. Its gap shrinks and its setpoint deepens as σ²/(2g).
- The gap stays positive for every finite number of moments. That is Obelisk's `positive_gap_barrier` with k = η_g·π·u, and it keeps R4.
- η_g = 0 (the default) keeps every cell where it is. η_g is a constant for data, and none is declared.

**Quiet (C-036 with Ruling 1).** Cells move only inside moments. Across quiet calendar windows, when no moment ticks, every cell's place, gap, setpoint, window and links are frozen bitwise. Fatigue and resting gates relax per window (§5.8).

**Stance, direction and departure are separate.**
- Stance is which unit fires at a cell: the movement M or the counter K, symmetric poles on every cell (§5.5).
- Direction is where the cell faces on the compass, θ_i: outer (Obelisk's Global) 0°, output 90°, inner (Local) 180°, input 270°.
- Departure is how far it stands from its setpoint, d_i = ρ_i − D_i.
- A cell's motion depends on the uptake of both species together, so a counter-led episode moves cells exactly as a movement-led one does when the poles are exchangeable (C3D6).

**What this field does not contain.**
- Cells do not enter or leave. C-036's part 3, "when the loop stops, the expression ceases", is not modelled.
- The order's field E (R8) does not drive the motion. Only exchange between cells does.
- Departure does not oscillate (C-037's loop d(t) = d̄ + a·cos φ). The gap only closes.
---

## 6. Theorems about the law

Each item gives its statement, a proof or proof sketch, and the test(s) that check it. Tests named KI, PU, CG and EP are in `py/test_kinetic_ising.py`, `py/test_persuadability.py`, `py/test_clock_gate.py` and `py/test_endogenous_pi.py`; MI tests in `py/test_motion_integration.py`; FC, FO, FP tests in `py/test_field_law.py`.

### 6.1 Why a field over fixed cells (wave pass)

From wave-pass SYNTHESIS and strands W1 to W4. His order (10:41): "it is not dotted with occupancy per se rather it's waves and clusters of activation".

**Requirements** (wave-pass BRIEF §2), against which every candidate was tested: Q1 no dots; Q2 waves and clusters that form and move; Q3 each cell holds a wave amplitude; Q4 waves live outside the cone, the order acts only by constraint; Q5 finite speed per moment; Q6 memory across moments; Q7 the loop can turn, cycles of cycles; Q8 the order acts at first order and the edges never meet; Q9 persuasion bounds; Q10 probability readable from the wave; Q11 ML-testable; Q12 reality's levels are de Sitter, with exponential room toward the material.

- **W4-T1 [M] (a field is the sufficient description).** A record of dated events is a sample from an intensity field (a Cox process). The counts are sufficient for that field, and probability is read off it exactly. Only the identity of each event is lost, unless carried as a coordinate.
- **W1 no-go [M, N].** No point-occupancy model with local, gauge-invariant rules can feel the order's enclosed total by holonomy. A walk read site by site at every step is unchanged by the enclosed flux, to 5×10⁻¹⁶.
- **W1/W2: the level's own light cones cannot turn the loop [M].** Light on a de Sitter level advances at most ∫₀^∞ sech t dt = π/2 round the compass. This is Theorem C again, found independently. So both families need P-Sig′.
- **W2-2 [M].** A propagation delay d(x, y)/v gives a strict light cone of speed v on any domain with a distance. Instantaneous Amari and Wilson–Cowan fields and diffusive excitable media have no bound on speed (W2-1). The two-dimensional Jirsa–Haken reduction runs 22% faster than the delay it approximates.
- **W2-4 [M, N] (re-entry).** On a ring of circumference L, a pulse circulates for ever iff L ≥ λ (speed × time a cell stays unavailable), with period L/c; round a hole, period max(loop, λ)/c.
- **W2 direction [M].** Each of these laws is reflection-symmetric, so the direction needs a chiral term or a turning lean. Proposition 2 below is the same result for the full noisy law.
- **W2-9 [M, N] (Levin's meld).** Diffusive (gap-junction) coupling carries no sender label: in Levin 2022, gap-junction signals carry "no metadata on that signal marking its origin". A cluster melds into one unit when the master stability condition holds; on a ring of logistic cells, 5 meld and 6 never do. Events are kept while their authors are erased, by a factor of 0.461 per moment.
- **W1 phase family [M, N].** A Dirac walk with scalar self-coupling keeps 78% of a cluster against 3% free, has a strict light cone and conserves probability. Klein–Gordon is refuted (density of both signs); the telegraph equation has no phase; the linear walk's clusters spread; a nonlinear wave read as one particle's amplitude would signal (Gisin 1990), so it is read as a mean field.
- **W3 [M on the theorems; evidence as reported].** No published human or social result requires phase. Every quantum-cognition effect has an exact classical model in which asking changes the state (the QQ equality held on 72 of 73 pairs). The deciding tests (Sorkin's three-channel test; a response periodic in the enclosed total) have never been met in behavioural data, and archival records cannot carry either.
- **H-M [M as a conditional mechanism, N for the numbers].** Imitation by threshold is exactly a threshold neural field with a one-moment delay (W2-6). It makes waves only when the seed is large enough (3×3 spreads, 2×2 does not), contacts are clustered (complex contagion survives 1% long ties with onset-distance correlation 1.000; simple contagion falls to 0.098, W4), cells stay lit long enough, and room does not grow exponentially in the direction of travel.
- **A prediction that separates the families [N].** On the funnel, a free phase-bearing wave drains toward the material (share of energy in t < 3 falls from 1.000 to 0.0016 over 10 moments), while threshold imitation runs only toward A's level (from a lit ring 3, rings 0 to 2 light and rings 4 to 6 never do). [R] The second matches the height ratchet; not proved.

**Verdict.** Not dotted with occupancy: proved. Waves and clusters of activation: possible in two families, each under named premises. "Akin to electron waves": not decided; phase is the deciding difference, and a test decides it, not a ruling. The classical activation field is the default law.

### 6.2 The motion machinery (MOTION-INTEGRATION)

**Proposition 1 [M] (the deterministic law is the zero-noise limit).** If a deterministic run takes D firing decisions with margins m_d, the noisy run at β differs from it with probability at most Σ_d e^{−β|m_d|} ≤ D·e^{−βm}, m the smallest margin.
*Proof.* Up to the first disagreement the runs coincide; each decision disagrees with probability σ(−β|m_d|) ≤ e^{−β|m_d|}; union bound. ∎
*Tests:* MI14 (`test_MI14_no_noise_is_the_field_law_exactly`); MI15 (`test_MI15_large_beta_reproduces_the_field_law_with_a_proved_error_bound`: over 120 moments the smallest margin is 0.0470; at β = 1035 the bound is below 10⁻¹⁵; five seeds reproduce the deterministic history exactly); MI16 (`test_MI16_finite_beta_is_genuinely_noisy_and_ignites_without_a_trigger`: at β = 4 the field lights with no trigger). [R] Noise is one candidate source of surges with no visible trigger.

**Proposition 2 [M] (no direction without the chiral part, for the full law).** If χ = 0 and the start and triggers are mirror-symmetric about a cell t, then at every moment the ensemble's spatial flow E[Σ_j a_j(s)(a_{j−1}(s+1) − a_{j+1}(s+1))] is exactly 0, and the lean correlation E[conj ℓ(s)·ℓ(s+1)] is real. Deterministic or noisy, with refractoriness, fatigue, load and the order.
*Proof.* With χ = 0 every term commutes with R: j ↦ 2t − j, including the order's read (ring distance only). So the trajectory law is R-invariant; the flow changes sign under R; ℓ(Rx) = e^{2iθ_t}·conj ℓ(x). ∎
The converse (χ > 0 gives flow in loop order) is checked case by case (MI12, MI12b, MI13, MI17), **not proved in general**.

**Proposition (Fix 2) [M] (the symmetric null with random outer placement).** Let R(j) = −1 − j (mod 24). R maps the declared quadrants onto themselves (outer to outer, output to input, inner to inner), the undirected law commutes with R, and the outer cells are R-invariant. So with the trigger drawn uniformly from the outer cells, P(read as loop order) = P(read as against), exactly. (NOISY-FIELD-SIMULATION-PLAN-2 §1.)
*Tests:* MI18 (`test_MI18_the_declared_quadrants_are_mirror_symmetric_about_the_half_cell`); MI19 (`test_MI19_the_undirected_law_commutes_with_the_mirror`: exact mirror images for 150 moments, loads 0 and 0.3, triggers at 21, 22, 23; the directed law does not commute). Confirmed on 1,200 fresh runs (§9.5).

**Proposition 3 [M] (the Helmholtz split at the level of the chain).** Two-state cells, no refractoriness or fatigue.
- One cell at a time (Glauber 1963): with symmetric coupling the chain is reversible with respect to e^{−βE}, E = −w_S Σ a_i a_{i+1} − (G − θ) Σ a_i (the Hopfield energy). *Proof:* the heat-bath probability is σ(−βΔE). ∎ *Test:* MI12, to 12 places.
- All at once (Little 1974; Peretto 1984): with symmetric coupling the chain is reversible with respect to π(x) ∝ e^{β(G−θ)Σx_i} Π_i (1 + e^{β(h_i(x) − θ)}). *Proof:* the cross terms of the log ratio cancel when the coupling is symmetric. ∎ *Test:* MI12b, to 12 places.
- With the chiral part, detailed balance breaks and activity flows in loop order. Six cells: one at a time, entropy production 0.044 per step, flow 0.0073; all at once, detailed-balance violation 0.019, flow 0.046 [N].
*Tests:* `test_MI12_symmetric_coupling_is_a_gradient_system_and_chiral_coupling_circulates_in_loop_order`, `test_MI12b_the_same_holds_when_every_cell_updates_at_once_as_in_the_field_law`.

**Theorem M1 [M] (every chain splits).** For irreducible P with stationary π and time reversal P*_xy = π_y P_yx/π_x: P = S + A with S = (P + P*)/2 reversible and keeping π, and A = (P − P*)/2 with zero row sums and π_x A_xy = J_xy/2, J the stationary current. A = 0 iff detailed balance (Kolmogorov 1936). S has real eigenvalues in the π-inner product, so a chain with a complex eigenvalue pair has A ≠ 0. *Test:* MI1, random 8-state chain, 12 places.

**Theorem M2 [M] (relative entropy is a Lyapunov function).** D(pP ‖ π) ≤ D(p ‖ π) for every chain. *Proof:* data processing with πP = π. ∎ The stationary entropy production σ = ½ Σ J_xy ln(π_x P_xy/π_y P_yx) is zero iff A = 0 (Schnakenberg 1976). *Test:* MI2, 24-cell circulating ring, 200 moments, no rise.

**Excitability breaks detailed balance without giving a direction [M, N].** lit → refractory has no reverse, so the chain is irreversible whatever the coupling, yet with χ = 0 Proposition 2 gives zero flow. Five three-state cells, 243 states, solved exactly (MI13):

| Coupling | Detailed-balance violation | Spatial flow | Rotation per step |
|---|---|---|---|
| Symmetric | 0.0025 | 0 (−8×10⁻¹⁹) | 0 |
| Chiral | 0.0026 | +0.0040 | −0.029 cells, in loop order |

**Qualification (after the first noisy run):** this holds when the coded states show each cell's excitable cycle. On the coarse four-quadrant coding, the undirected record broke detailed balance 5 to 20 times less than the directed one, so there irreversibility does separate directed from undirected, still without a sign.

**Theorem M3 [M] (the compass harmonics are the eigenvectors).** Any circulant law has eigenvectors e^{2πikj/N}. For the ring chain, λ₁ = (1 − p_l − p_b) + p_l e^{−2πi/N} + p_b e^{2πi/N}: real iff p_l = p_b; imaginary part negative (loop order) iff p_l > p_b. *Test:* MI3, N = 4 and 24, all modes, 12 places.

**Many-cell field (Bloch) [M].** The field's chain on 2^N configurations commutes with turning the ring by one cell, so every mode carries a harmonic k. *Test:* MI11, six cells, 64 states.

**The coherence bound, and where it binds [M].** For a continuous-time jump process on a ring of N states, the slowest rotating mode turns at most cot(π/N)·tanh(𝒜/2N) radians per e-fold of decay (𝒜 the driving). Exact for uniform rings; conjectured for all networks by Barato and Seifert (2017). Four parts: at most 1 radian per e-fold (a full turn keeps at most e^{−2π} = 0.002 of the lean). 24 cells: at most 7.6 (a full turn keeps up to 0.437).
- **It binds only in continuous time.** A four-part chain stepping forward with p and back with q = 1 − p turns a quarter per moment and decays by p − q = tanh(𝒜/8) per moment: at p = 0.95, 14.9 radians per e-fold, against a continuous-time ceiling of 0.90 for the same driving. One certain step per moment has |λ₁| = 1 and no decay.
- *Tests:* MI4 (`test_MI4_coherence_bound_four_parts_against_twenty_four_cells_and_where_it_does_not_bind`), MI4b (`test_MI4b_in_discrete_moments_the_bound_does_not_bind_even_with_finite_driving`).
- **Correction:** MOTION-INTEGRATION's first version said the bound rules out a four-part chain carrying the loop; corrected at 11:55 (MI4b). The clock theorem C4 (§6.5) then settles when the bound returns: under a Poisson clock.

**The phase of the lean's correlation is the rotation [M].** ℓ(s) = Σ_{active j} e^{2πij/N}; C(τ) = E[conj ℓ(s)·ℓ(s+τ)]. For a single walker, C(τ) = λ₁^τ exactly: arg C(τ)/τ is the rotation per moment and −ln|C(τ)|/τ the decay. For the many-cell field, at long lags the phase tends to that of the slowest k = 1 mode (the asymptotic phase; Thomas and Lindner 2014).
*Test MI17* (`test_MI17_the_lean_correlation_reads_the_loop_direction_from_a_noisy_record`), on the noisy law, β = 6, no trigger, 20 runs of 400 moments, thresholds declared in the test:

| Coupling | Firings | arg C(1), cells per moment | Declared threshold |
|---|---|---|---|
| χ = 0.5 | 5,781 | −1.040, in loop order at the speed limit | within half a cell of −1 |
| χ = 0 | 3,467 | −0.036 | within a quarter cell of 0 |

**Clusters are the slow eigenvectors [M].** In a reversible chain with two wells, the second eigenvector changes sign exactly twice, at the barriers; its sign pattern is the two metastable sets (PCCA+; Deuflhard and Weber 2005). *Test:* MI5, sign changes within one cell of 90° and 270°.

**Theorem M4 [M] (nearest-neighbour noise keeps the cone; Brownian motion is its limit).** At most one cell per moment; variance 0.5 per moment when each side has probability 0.25. Brownian motion appears only as the scaling limit x ~ √s, never as the law. *Test:* MI6, 200 moments, exact.

**Theorem M5 [M] (continuous-time noise leaks out of every cone).** For an irreducible continuous-time chain, e^{tL} > 0 everywhere for every t > 0 (uniformization). *Test:* MI7: after half an expected jump every cell of a 24-ring holds mass, 4.4% beyond one cell; the kernel matches the Skellam law to 14 places. A light-cone-respecting Markov process must carry velocity in its state (Dudley 1966; Dunkel and Hänggi 2009).

**Theorem M6 [M] (the persistent walk: direction is part of the state).** Goldstein 1951; Kac 1974. Heading h = ±1 flips (r₊ from +, r₋ from −), then one step along it. The cone is strict (|x| ≤ s). With equal flips r and ρ = 1 − 2r, Var(s) = s(1+ρ)/(1−ρ) − 2ρ(1−ρ^s)/(1−ρ)², exactly; Var/s → (1 − r)/r. With unequal flips, drift (r₋ − r₊)/(r₊ + r₋) cells per moment. Continuum limit: the telegraph equation. *Test:* MI8, 8 places to 400 moments; Var(5)/25 > 0.8; Var(400)/400 within 0.6 of 19.

**Position alone is not Markov [M, N].** P(continue | last step) = 1 − r but P(continue | the step before reversed) = r. *Test MI9* (Anderson–Goodman G², 24-cell ring):

| Path | G² | df | 99.9% point |
|---|---|---|---|
| Persistent walk | 2,090 | 24 | 51.3 |
| Memoryless chain, same steps | 17.4 | 24 | 51.3 |

**The phase walk read every moment is the persistent walk [M].** The Dirac coin (cos θ₀ on the diagonal, −i sin θ₀ off it), read each moment, gives the persistent walk with r = sin²θ₀ (Gaveau, Jacobson, Kac and Schulman 1984). *Test MI10* at θ₀ = 0.2: coherent, Var/s² > 0.5 at 100, 200, 400 moments; read every moment, below 0.1 by 400. [R] So the two families are one classical motion with or without interference; spread alone does not separate them.

### 6.3 The network results (LAW-AS-NETWORK §1)

**N1 [M] (what it is).** With a the 0/1 activity vector of species X, each eligible cell fires with probability σ(η_i), η_i = Σ_j W_ij a_j + b·(new reads) + (adaptation) + (input) − (threshold). W is nearest-neighbour on the ring, W = S + K (Hopfield part S = w_S; Sompolinsky–Kanter part K = ±w_K). Adaptation is fatigue; input is the order, read retarded. This is a kinetic Ising network with refractoriness: Glauber dynamics updated all at once (Little 1974; Peretto 1984). Its weights are circulant, nearest-neighbour (so it keeps the cone), gated and fed by the order.

**N2 [M] (exact likelihood when every cell is observed).** See §7.2. *Tests:* KI1 (features from the record reproduce the law's β·margin at every decision, 9 places, three settings), KI2 (gradient against finite differences), KI3 (Hessian eigenvalues all negative), KI4 (over 60 simulated records the score averages to zero at the true θ, within 4 standard errors in every component; at a wrong β·w_K it points back toward the truth).

**N3 [M] (what can be identified).** See §7.3. *Test:* KI5.

**N4 [M] (the quadrant coding).** See §7.4. *Tests:* KI6, KI7.

**N5 [M] (a learned encoder cannot learn the direction on its own).** For ℓ̂ = Σ_c λ_c x_c e^{iφ_c}: turning every angle by α leaves the likelihood unchanged (M3); reflecting every angle together with χ → −χ also does. *Proof:* the reflection maps w_f ↔ w_b, and every other term depends on ring distance. ∎ *Test:* KI8 (a record turned by 7 cells, with its trigger, has the same likelihood; a mirrored one has the same likelihood with β·w_K negated, and a different one without). So the loop's direction is learnable from an encoder only if at least two channels are anchored, **and the two are not opposite** (T8, §7.3: the mirror about the axis through 0° and 180° keeps both such anchors in place). Outer at 0° with input at 270° works; outer with inner does not. Otherwise it is the premise P1. The encoder that does this in closed form is in §7.7.

**N6 [R] (what "trainable" means here).** See §7.6.

### 6.4 Persuadability in the coupling (LAW-AS-NETWORK §2)

**PU1 [M].** With π = 1 everywhere, the integrated law is the law already run, exactly, with and without noise. *Test:* `test_PU1_full_persuadability_is_the_law_already_run`.

**P1 [M] (R7(a) inside the law).** If π_j = 0: (i) j's margin is G − θ − F_j, a function of its own past only, so its firings are its own noise at rate σ(β(G − θ − F_j)), which can be high but carries nothing from outside; (ii) no neighbour's margin depends on j's activity. *Proof:* g_ij = 0 for every neighbour, and π_j scales every other input by 0. ∎ *Test:* PU2, 200 moments: margins exact to 12 places; toggling j leaves neighbours' margins identical; j still lights.

**P2 [M] (R7(c) inside the law).** The information one moment's state of j gives about i's next state through their link is at most (β·g_ij·w)²/8 ≤ (β·w·min(π_i, π_j))²/8 nats. *Proof:* I(A; Y) ≤ E_a KL(P_{Y|a} ‖ P_{Y|0}); the two laws are Bernoulli at η and η + βgw; a Bernoulli KL in natural parameters is a Bregman divergence of log(1 + e^η), whose second derivative is at most 1/4. ∎ *Test:* PU3, exact mutual information on a grid, never above the bound.

**P3 [M] (the meld is anonymous; the chiral part labels only the side).** With χ = 0 and equal conductances, a cell's margin depends on its neighbours only through how many are lit (W2-9's erasure of attribution). With χ ≠ 0 the margin tells the two sides apart: a direction, not a sender. *Test:* PU4.

**P4 [N] (a persuadable patch melds into one slow metastable unit).** Six cells; a patch of four at persuadability p, the other two at 0.1; symmetric exchange (w = 4, β = 2); no refractoriness; background at the patch's balance point.

| | p = 0.2 | p = 1.0 |
|---|---|---|
| Relaxation time | 6.9 steps | 690 steps |
| Share of time locked all-on or all-off | 16% | 86% |

Relaxation times 6.9, 16.5, 104 and 690 at p = 0.2, 0.5, 0.8 and 1.0. The slowest eigenvector is the patch's mean throughout (|r| ≥ 0.97). [M] It follows the standard metastability of strongly coupled Ising clusters; the numbers are for this setting only. *Test:* PU5.

**P5 [N] (rotation needs persuadability).** Six cells, chiral law, uniform p: rotation exactly zero at p = 0, growing at 0.3, 0.6 and 1.0. *Test:* PU7.

**P6 [M, N] (where the loop can turn).**
- Exchange alone, zero noise: a fresh front crosses into a cell only if g·w_f ≥ θ. A one-cell gap at persuadability 0.5 stops the wave; at 0.7 it passes.
- With the declared order drive: the record, read by the persuadable cell beyond the gap, re-lights the far side of a one-cell *unpersuadable* gap. It arrives at moment 26 instead of 24, and the gap cell never fires.
- A gap of two unpersuadable cells stops the loop for 200 moments. [N] for these settings.
- So persuasion and the meld stop at unpersuadable cells, while the record (R8's constraint route) crosses a thin gap.
*Test:* PU6.

**Biology [R].** See §5.3. The voltage-gating papers (Spray et al. 1981; Lin et al. 2003) describe a gate that depends on whether two cells differ. On this ring that is a rescaling of the weights. The law's gate is use-dependent, as in Haas et al. 2011.

**What could not be proved as asked.** That melded clusters "move coherently around the loop" with π fixed: cells are fixed, so a patch does not move; activation moves through it. This needed a law for π itself, now supplied (§6.6).

### 6.5 The moment clock (LAW-AS-NETWORK §3)

**C1 [M] (quiet freezes the state).** If U_t = 0, no moment ticks, so nothing changes: activity, refractoriness, fatigue and the order. *Test:* CG1: with only unpersuadable cells lit and outside events landing on unpersuadable cells, 100 windows pass with zero ticks and the state is identical; version 8's clock (k₀ = 0.5) ticks in the same quiet and lets fatigue recover. **Prediction [R]:** under the uptake clock, a collective that went quiet tired comes back tired, however much calendar time has passed; under P5 it comes back rested. Data can tell the two apart.
- **Correction (18:08, Ruling 1).** C1 as stated is the clock of before (`calendar_relax=False`; CG1 now passes that flag). Under the law since 18:08 it holds for the wave state only: no moment ticks, and activity, refractory counts and the order stay frozen, while fatigue and the resting gates relax with calendar time (TT1, §6.8). The prediction above is replaced: a collective that went quiet tired comes back rested, by an amount set by the length of the quiet gap in calendar windows, with no moment of uptake in between.

**C2 [M] (the clock starts and stops with persuasion).** An outside event at a persuadable cell starts it; the wave's own exchange keeps it ticking; when persuasion stops, it stops. *Test:* CG2.

**C3 [M] (the calendar cone).** Influence moves at most one cell per moment, so at most S_max cells per calendar window. Without a cap, calendar time has no finite speed. *Test:* CG3, at S_max = 3.

**C4 [M] (a Poisson clock makes calendar time continuous, and the bound returns).** If moments tick as a Poisson process of rate r, the calendar-time law of a moment chain P is exp(r·t·(P − I)). *Proof:* E[P^N] = Σ_n e^{−rt}(rt)^n/n!·P^n = e^{rt(P − I)}. ∎ So the Barato–Seifert bound applies in calendar time. For the one-cell-per-moment wave on N cells, λ₁ = e^{−2πi/N}, and the calendar coherence is sin(2π/N)/(1 − cos(2π/N)) = cot(π/N) exactly: 7.6 radians per e-fold on 24 cells, the uniform ring's bound at unlimited driving. A regular clock leaves the wave undamped. Clocks more regular than Poisson cost more (Barato and Seifert 2016). *Test:* CG4: the series against the closed form to 12 places, the ratio against the bound, and the clock's own Poisson draws by Monte Carlo.

**C5 [M] (the gate is a selective state-space step).** E[P^N] with N ~ Poisson(Δ) is exp(Δ(P − I)): the identity at Δ = 0, differentiable in Δ with derivative (P − I)·exp(Δ(P − I)). With Δ_t = κU_t set by the input, this is the selective discretization of a state-space model (Gu, Goel and Ré 2022; Gu and Dao 2023), with state matrix A = P − I. Selectivity here is persuasive uptake. *Test:* CG5, finite differences on three compass harmonics.

**C6 [M] (nothing else changes).** The clock changes when moments happen, not what happens in a moment. Every moment-space result stands: the cone, Propositions 1 to 3, P1 to P6.

**Reading calendar windows.** From the bridge session's CLOCK-ALIASING.md (A1 to A7) and PROOFS-FOR-THEORY.md (T6, T9), verified on this code (LAW-AS-NETWORK §11.3; `py/clock_gate.py`).

**C7 [M] (T9, A1: a dark ring ticks no moment).** With every gate above zero, U_t = 0 exactly when no cell is lit and no event waits. Then no moment ticks and nothing fires, at any noise and load. So a run with no trigger has no moments, and a triggered run ends at its first dark moment unless an event comes. *Test:* CG6: 500 windows and 0 moments at three noise and load settings; the same rings stepped without the clock fire.

**C8 [M] (A3: the arc clock).** At zero noise, let L_t be the longest lit arc of the movement species in window t. Then L_t ≤ N_t, with equality when a front lives through the window (provided different fronts' arcs do not touch). *Test:* CG8, 558 windows.

**C9 [M] (A5: firings the law forbids).** Given N_t, a cell fires at most ⌈N_t/(R + 1)⌉ times in window t, and cannot fire in window t + 1 when N_t + N_{t+1} ≤ R + 1.
- So, with the clock in hand, the lull is a yes-or-no test with no fitted parameter: a wave passes it; a cascade without refractoriness fails it.
- *Test:* CG7: 0 violations for the law under the declared clock at β = 20, 10 and 4; more than 20 with no refractoriness.

**C10 [M] (A6: synergy is capped).** Let each of two neighbours be lit once in a window of n moments, coinciding with probability q. The window then shows the contrast log(1 − q(1 − e^I)).
- This lies between the moment contrast I < 0 and 0, and is at least log(1 − q).
- With independent timing q = 1/n.
- *Test:* CG9, exact enumeration of timings.

**C11 (A2, A4, A7; checked in the bridge's tests only).**
- **A2.** A front shows as a jump of N_t cells per window, so the speed a calendar record shows is the clock's.
- **A4.** Given the clock, a refractory cell's lull returns. Without it, busy-follows-busy windows make calendar refire ratios above 1, as for a self-exciting process. The bridge's declared runs on the law at 14:31 found the ratio above 1 in all 16 settings, 1.3 to 23.
- **A7.** Single-moment windows are the moment record itself. Under a Poisson clock at rate λ per window, the share of moments that fall in them is e^(−λ).

**T6 [N] (windows are not moments).**
- Taking each non-empty window for one moment breaks N2: at the true parameters the score's mean is off by up to 27 standard errors (the bridge's 30 records at β = 20).
- Rebuilding moments by the arc clock is exact at zero noise for the movement species. Under noise it leaves two components more than 5 standard errors off.
- So window counts cannot go raw into N2. N_t must be inferred, or bounded below by L_t. That is not built.
- [R] So weekly tables cannot carry the wave-against-cascade test. Records fine enough that most windows hold one moment or none can.

### 6.6 Endogenous persuadability under close-then-open (LAW-AS-NETWORK §8)

**Naming.** LAW-AS-NETWORK §8 calls these E1 to E4, which collides with the estimators E1 to E6 (§8.3). Here they are **π-E1 to π-E4**, numbered as in Billy's message of 13:56 and in LAW-AS-NETWORK §8.6: π-E1 no new machinery; π-E2 the co-moving meld; π-E3 persistence under load; π-E4 the likelihood. **Correction:** LAW-AS-NETWORK §8.2 labels the travelling patch "E3"; §8.6, written later, folds it into E2 and uses E3 for persistence. The later numbering is used.

Settings throughout (not fitted): π₀ = 0.3, α = 3, κ_π = 0.1; slow γ = λ = 0.05, fast γ = λ = 0.2.

**The law since about 15:56: multiplicative excitation (LAW-AS-NETWORK §8.7).** The bridge session proved T1 to T4. Each was verified here: its tests rerun on this code, its closed forms recomputed.
- **T1 [M] (the read is a broadcast).** Cell i newly reads cell j's deposit of moment u at moment u + d(i, j) ≤ 12, once. For j = i, d = 0, so a cell reads its own firing in the moment it fires.
- **T2 [M] (when a stray firing relays, additive form).** Take a moment that ticks.
  - A stray firing at a rested cell opens that cell's own gate to π₀ + (1 − e^{−ακ_π})(1 − π₀) = 0.4814.
  - Between two cells at baseline it is passed on when 0.965 × 0.481 × 1.5 = 0.697 ≥ θ − G: for every load above 0.203.
  - The 14:14 check gave as its reason a gate "near pi0" and "g about 0.3". On its own settings g was 0.465 and the margin +0.097.
- **T3 [M] (the resting gate, additive form).** A quiet cell reading x units per moment, with fatigue F, settles at π* = (1 − q + qλπ₀)/(1 − q(1 − λ)c), with q = e^{−ακ_π x} and c = e^{−γF}.
  - At one unit per moment that is 0.745 (fast) and 0.912 (slow).
  - The highest relay threshold for a sender is 0.421.
  - [N] On the additive form, zero noise, load 0.3, moments 60–200, no cell on the ring falls below 0.421 at either rate (PX4).
- **T4 [M] (the law).** E = (lit + ext)·(1 + κ_π·n_all).
  1. A quiet cell's gate goes back to π₀ whatever it reads: after m quiet moments, π ≤ π₀ + (1 − π₀)(1 − λ)^m. Checked exactly under noise (PX5).
  2. A stray firing between two cells at baseline passes only when 0.965 × 0.3 × 1.5 = 0.434 ≥ θ − G, that is, for load ≥ 0.466. Swept, exact (PX2, PX3).
  3. With κ_π = 0 the two forms are one law (PX6).
  4. The likelihood is kept (EP6, EP7 on the law).
  5. [N] At zero noise the trigger's front lasts the whole record, at both rates, with and without load (PX7).

**The declared check: `py/check_pi_persistence_3.py`.**
- Hashes: sha256 c75a8521… for the check and d8bf3d54… for the law.
- Frozen 16:12 CST and run once.
- Everything as in check 2. The laws are named in full: close-then-open, multiplicative.

| | A (π = 1) | Slow, the law | Fast, the law |
|---|---|---|---|
| Off-front movement firings per run | 163.6 | 91.9 | 33.6 |
| Difference from A (interval) | — | [−97, −47] | [−152, −107] |
| Runs with a lap's worth of stray firings | 63.5% | 34.5% | 12.5% |
| Survival of the trigger's front, mean (RMST) | 123.2 | 196.6 | 253.5 |
| Difference from A (interval) | — | [+48, +98] | [+109, +151] |
| Median survival | 29.5 | 290 | 290 |
| Fronts alive at moment 300 | 35% | 64.5% | 83.5% |
| Time to quiet | 221 | 272.6 | 292.8 |

Against what was declared:
- **Controls.** Arm A equals check 2's, and both law arms equal the bridge's runs, run by run (0 of 200 differ in each).
- **Both rates pass suppression and sustaining.** Under the additive form slow closing passed neither (π-E3 below).
- **Moments of uptake (T9, C7).**
  - Nothing fired after any run's first dark moment: 0 firings in 14,364, 5,013 and 1,294 dark moments stepped (A, slow, fast).
  - Suppression still passes with every run cut there.
  - "Time to quiet" counts dark moments, which the law does not have.

**The meld under the law** [N, measured after the change with EP4 and EP5's code: `diag-meld-under-law.log`]. π by offset from the lone front, zero noise, load 0.3:

| Setting | 6 ahead | 1 ahead | Front | 1 behind | 3 behind | 6 behind | 12 behind |
|---|---|---|---|---|---|---|---|
| Slow | 0.49 | 0.98 | 1.00 | 1.00 | 0.93 | 0.77 | 0.58 |
| Fast | 0.28 | 0.98 | 0.99 | 1.00 | 0.74 | 0.41 | 0.29 |

- **Strongest link at the front.** Zero noise: 269 of 269 lone-front moments, at −1.000 cells per moment. β = 10, 20 runs: 99.6% of 283 moments at −0.986 (slow); 100% of 732 at −1.000 (fast).
- **Relays.** Through high conductance: 95.3% (slow) and 97.6% (fast). Through low conductance: 0 of 26 and 0 of 28.
- [R] The wake falls back toward π₀. With slow relaxation, cells 18 moments behind still sit at 0.49, above the 0.42 threshold. That is why slow closing suppresses less than fast.

**T5 [M] (the co-moving frame; LAW-AS-NETWORK §11.1).**
- The law is the same rule at every cell, so the state seen from the frame that turns one cell per moment, y(s) = S^(−s)·x(s), is a time-homogeneous Markov chain.
- This holds whether or not a front is steady, and while gates and fatigue drift, with the gates, fatigue and the order's record in the state.
- Rotating lab-frame modes are real modes in that frame, of the same size; the lean's phase differs by 15° per moment of lag.
- *Test:* PX8: noise written as a table and turned with the trigger. Both species and every gate turn exactly, at β = 10 and 4, both rates.

**The 14:13 law (additive excitation), kept as the record.** π-E2's tables and π-E3's check below were run on it.

**Why the order matters [M].** In close-then-open order, the gate a cell uses is π′ ≥ 1 − e^{−αE}, however tired the cell is. A cell with an arriving front (E ≥ 1, α = 3) has π′ ≥ 0.95. If the lit cell is excited at the same moment (as when the counter rides one cell behind), the front's link has g ≥ 0.90; without that second excitation the bound covers only the receiving end. In the old order the same gate is at most (1 − λ)·e^{−γF} + λ·π₀. Fatigue enters the margin once, as always.

**π-E1 [M] (no new machinery).** The update uses only the two neighbours' activity at s, the cell's own retarded reads, its own outside events and its own fatigue. So influence still moves at most one cell per moment. Opening moves π toward 1, closing multiplies by a number in (0, 1], relaxing is a convex combination with π₀, so π stays in [0, 1]. Holds under both orders and both rates.
*Tests:* EP1 (`test_EP1_persuadability_stays_in_the_cone`: an outside event at cell 12, moment 40, changes π and activity no faster than one cell per moment); EP2 (`test_EP2_persuadability_stays_between_0_and_1`, under noise); EP3 (`test_EP3_with_the_gates_held_open_it_is_the_law_already_run`).

**π-E2 [N] (the meld travels with the wave).** Zero noise, load G = 0.3, averaged over moments 30–100 around the lone front, π by offset from the front (negative = ahead), close-then-open:

| Setting | 6 ahead | 1 ahead | Front | 1 behind | 3 behind | 6 behind | 12 behind |
|---|---|---|---|---|---|---|---|
| Slow | 0.89 | 1.00 | 1.00 | 1.00 | 0.95 | 0.90 | 0.89 |
| Fast | 0.70 | 0.99 | 1.00 | 1.00 | 0.83 | 0.69 | 0.68 |

The strongest-conductance link (the core of the melded patch):

| | Strongest link at the front | Moves at (cells per moment, loop order) |
|---|---|---|
| Zero noise, both rates | 269 of 269 lone-front moments | −1.000 |
| β = 10, 20 runs, slow | 94.6% | −0.988 |
| β = 10, 20 runs, fast | 98.0% | −0.988 |

Relays: through high conductance, 93.5% (slow) and 96.8% (fast); through low conductance, 0% (0 of 25, slow) and 25% (6 of 24, fast). Without noise every front now lasts the whole 300 moments, at both rates and both loads (under the old order they ended at 58 to 154 moments unloaded, or 106 for fast closing with load). By P4, a patch at that conductance is a strongly coupled unit with two reference states: the PCCA+ cluster.
*Tests:* EP4 (`test_EP4_the_front_carries_a_high_persuadability_envelope_and_leaves_a_low_wake`), EP5 (`test_EP5_with_noise_the_patch_still_travels_and_relays_are_reliable_inside_it`).
*Not computed:* a full PCCA+ decomposition in the co-moving frame. **Correction (T5):** its premise, a time-homogeneous chain, holds in every case, steady front or not; the drift is motion inside one chain. What stands in the way is the size of the state, a matter of method.
*What failed first (13:56 law):* measuring the patch by the compass harmonic of the whole conductance field. With slow closing it turned at −0.85 cells per moment over moments 30–100, and with noise at −0.38 (slow) and −0.56 (fast), because the patch is narrow and sits on a broad wake.

**π-E3 [N] (persistence under load).** `py/check_pi_persistence_2.py` (sha256 fe39ea0e…), expectations written into the file and checksummed before it ran once. β = 20, χ = 0.5, G = 0.3, trigger 2.0 at cell 0 at moment 10, 300 moments, seeds 3000–3199, bootstrap 2,000. Declared: suppression (fewer off-lineage firings than A) and sustaining (RMST above A's), for both rates. Control: arm A reproduced the first check exactly (163.615 off-front firings, RMST 123.19).

| | A (π = 1) | Slow, close-then-open | Fast, close-then-open |
|---|---|---|---|
| Off-front movement firings per run | 164 | 159 | 127 |
| Difference from A (interval) | — | [−33, +22] | [−62, −10] |
| Runs with a lap's worth of spurious firings | 64% | 58% | 49% |
| Survival of the trigger's front, mean (RMST) | 123 | 137 | 157 |
| Difference from A (interval) | — | [−13, +39] | [+9, +59] |
| Median survival | 29.5 | 37 | 283.5 |
| Fronts alive at moment 300 | 35% | 42% | 50% |
| Time to quiet | 221 | 248 | 250 |

- **Fast closing: suppression passes and sustaining passes.** Cascades fall by about a fifth; the trigger's front typically lasts almost the whole run (median 284 against 30).
- **Slow closing: suppression fails and sustaining fails.** Neither difference is clear. [R] With slow closing and slow relaxation every cell the front has passed rests near 0.89, so a stray firing anywhere still relays; only cells the wave has never reached sit at π₀.
- So what suppresses cascades is a low *resting* gate behind the wave, which needs fast closing or relaxation. Where the rates sit is for data.
- **Withdrawn (T3):** at the declared constants no cell rests below the relay threshold while a wave runs, at either rate. Why fast closing still cut cascades by a fifth is not established. Under the law since 15:56 both rates pass both criteria (above).

**π-E4 [M] (the likelihood is kept).** Given the π-law constants, π_i(s) is a fixed function of the record (activity, reads, fatigue traces, known outside events). In N2's features, π and g are numbers computed from the record multiplying the exchange, read and event features, so the margin stays linear in θ. Hence: (i) for fixed π-law constants, log L is exactly N2's (closed form, concave in θ, same gradient and Fisher information); (ii) the gradient in the π-law constants is exact by forward-mode differentiation through the π recursion (real-time recurrent learning; Williams and Zipser 1989). *Qualifications:* jointly in θ and the π-law constants the likelihood is not guaranteed concave; the closing rate enters only through γ·φ, so it is identifiable only with φ fixed.
*Tests:* EP6 (`test_EP6_features_from_the_record_reproduce_the_laws_margins`: 9 places, both rates, both orders); EP7 (`test_EP7_concave_in_the_weights_and_exact_gradients_in_the_persuadability_law`: Hessian in θ negative semidefinite; forward-mode derivatives in α, γ, λ and π₀ match finite differences).

**The 13:56 order, kept as the record (history only).** Envelope, zero noise, load 0.3: slow 0.83, 0.94, 0.94, 0.94, 0.88, 0.83, 0.82; fast 0.54, 0.78, 0.80, 0.78, 0.63, 0.53, 0.53 (same offsets as above). Strongest link at the front: zero noise every lone-front moment, moving −0.996 (slow), −0.987 (fast); β = 10, 83% of 458 moments at −0.966 (slow), 79% of 571 at −0.941 (fast). Relays: high conductance 96% (slow), 99% (fast); low 12% (slow, 4 of 32), 43% (fast). The first persistence check (`py/check_pi_persistence.py`, sha256 dc6ab2fb…):

| | A (π = 1) | Slow | Fast |
|---|---|---|---|
| Off-front movement firings per run | 164 | 72 | 6.8 |
| Runs with a lap's worth of spurious firings | 64% | 49% | 12.5% |
| RMST | 123 | 131 | 57 |
| Median survival [after the run] | 29.5 | 144.5 | 60 |
| Fronts alive at moment 300 | 35% | 5% | 0% |
| Time to quiet | 221 | 186 | 73 |

Suppression passed for both (slow [−114, −70], fast [−175, −138]). Sustaining **failed for slow** (+7, interval [−16, +31]). For fast it passed as declared, which was the wrong way for the hypothesis: fast closing cut fronts short, 57 against 123, interval [−83, −49]; with no noise a lone loaded front died at moment 106. [R] The same fatigue that closed the wake closed the front on its next lap. Billy's 14:13 correction removed that.

### 6.7 Perceived persuadability: theorems

**From LAW-AS-NETWORK §§9.2, 9.4 and 9.5.** PP1–PP6 checked the 14:26 estimator (`mode="gate"`). PP1, PP2 and PP6 hold for the law as it now stands (since 15:56). PP7–PP10 check the perception of 15:00. PP11–PP14 check the sender's gate (below).

- **PP1 [M] (R7 (d)).** If π̂[i←j] = 0, cell i's margin does not depend on j's activity, whatever j actually is. *Proof:* the gate is 0. ∎
- **PP2 [M] (R7 (a)).** A zealot with π_j = 0 has margin G + its own load − θ − F, whatever reaches it, so its firings carry nothing from outside it.
- **PP3 [M] (the 14:26 estimator).** On replies observed with a known gate, the reply-channel gate estimate converges to that gate (within 0.05 for gates 0, 0.3, 0.7 and 1).
- **PP4, PP5 (the 14:26 estimator, the record).**
  - A receiver that can test a zealot cut it off (0.01–0.05).
  - The receiver the zealot drives could never test it by replies, because the zealot is refractory whenever its reply could be tested, and so it kept its starting trust. That was the blind spot.
- **PP6 [M] (the likelihood is kept).** π and π̂ are fixed functions of the record, given the constants. A replay with the recorded outcomes reproduces every margin, the history and every perception exactly. So for fixed perception constants the likelihood of §7.2 stays exact and concave in θ.
- **PP7 [N] (the blind spot removed).**
  - *Setup:* a noisy zealot at cell 12; repeated persuasive events every 48 moments.
  - *Result:* the receiver in its path (cell 11) is still blind by replies (under 10 tests). But the record tests the zealot more than 10 times, and 11's perception of it falls below 0.01 in every seed, at β = 20 (2,400 moments) and β = 10 (1,200 moments). In the runs it was 0.000. Cell 13's perception falls below 0.01 too.
- **PP8 [N] (genuine neighbours keep their trust).** With no zealot, all 48 perceptions on the ring stay above 0.99 at both β, in all 4 seeds. In the runs they were 1.000.
- **PP9 [M] (the cone is kept).** At zero noise, an extra event at cell 12, moment 60, changes the evidence behind perception no faster than one cell per moment.
- **PP10 [M] (the decision converges).**
  - The expected log ratio per tested context is −KL < 0 for an unresponsive sender, so π̂ → 0.
  - It is positive for a sender realizing more than the break-even share of the possible lift (about λ₁/2), so π̂ → 1.
  - *Checked* on 20,000 synthetic contexts per case.

**Why a decision rather than an estimate of the gate's size.** With several fronts on the ring, a pile-up cannot be traced to one front. So a genuine neighbour shows only part of its lift: about 6 of 14 corroborated contexts. A size estimate is diluted (0.22–0.25 for genuine neighbours, against 0.00–0.04 for the zealot), while the decision separates them cleanly.

**The sender's gate kept (Billy, about 15:56; LAW-AS-NETWORK §9.5).** The bridge session's T7, verified here.
- **PP11 [M] (T7, the record link).** Under g = π_i·π̂, take a stray firing between two cells at baseline, in a moment that ticks. It passes when 0.965 × π̂₀ × w_f = 1.30 ≥ θ − G: at every load, even none, whatever the sender's own gate. Shown under both excitation forms.
- **PP12 [M] (the law).** With the sender's gate kept and the law's excitation, it does not pass at load 0.3 or none: 0.965 × 0.3 × 0.9 × 1.5 = 0.391 < θ − G. With the sender's gate alone under the additive form, it passes at load 0.3 (0.627 ≥ 0.6).
- **PP13 [M].** With trust 1 the perceiving law is §5.4's, firing for firing under noise. A distrusted link stops the trigger's front there (its lineage is 6 moments), while the order's broadcast still arrives.
- **PP14 [M] (R7 (a)).** Under the law an unpersuadable sender passes nothing to either neighbour at any moment, whatever they perceive.
- **PP1 to PP10 under the law** (the law's excitation and the sender's gate): PP1–PP3, PP5, PP6 and PP8–PP10 pass as written. **PP4 and PP7 fail.** They now run on the record law, where they pass.
  - [N] Why (`diag-perception-under-law.log`, `diag-perception-longer.log`). The zealot is silent by its own gate; waves stop at it, and its neighbours test it less.
  - PP4 gets 8.8 to 11.8 reply tests by moment 800, with n_min = 10.
  - PP7 gets 9 to 21 cone contexts, against 17 to 34, and forgetting holds them there. Cell 11's trust ends at 0.0000 to 0.0872 and cell 13's at up to 0.25, against a bound of 0.01.
  - Either change alone already fails PP7.
  - [R] Under the law, perception no longer decides what reaches a receiver from an unpersuadable sender. It is a second layer of trust over the sender's own gate.

**Not settled.**
- Several fronts at once dilute the evidence.
- The constants r_c, λ₁, π̂₀ and ρ are premises.
- Under the law, a cone-tested zealot's trust does not reliably fall below 0.01 within the records tested (PP7 above).

### 6.8 Billy's rulings of 18:08: theorems and checks

Tests TT, SP, HC and CP are in `py/test_rulings_1808.py` (21 tests). The recovery runs are in `notes/refutation-20261109/` (REFUTATION.md E5). Nothing here was fitted, and no data were touched.

**Ruling 1, two timescales.**
- **TT1 [M] (the gap freezes the wave and rests the cell).** Suppose that at the start of window t no cell is lit and no event waits. Then for every W ≥ 0, as long as no event arrives:
  1. no moment ticks in windows t … t + W − 1;
  2. activity, refractory counts, the order and its reads, and the moment index are the same at t + W as at t;
  3. F_X(i) at t + W is F_X(i)·(1 − 1/τ_F^cal)^W, and π_i is π₀,i + (1 − λ^cal)^W·(π_i − π₀,i).
  - *Proof.* U_t sums exchange from lit cells (zero) and waiting events (none), so U_t = 0 and N_t = 0 at k₀ = 0. Items 1 and 2 then follow as in E1 of REFUTATION.md: those variables change only inside a moment. The calendar step changes only F and π. It does not light a cell, so U_{t+1} = 0 again, and the claim follows by induction. Item 3 is the calendar step applied W times. ∎
  - *Checked:* TT1 (400 windows, exact to 12 places, on sweep-1 run 1227's tired, dark ring); TT2 (`calendar_relax=False` freezes fatigue and gates too, as before); TT3 (dt windows at once equals dt single windows); TT4 (stepped without the clock, the field never relaxes by calendar).
- **Corollary [M].** Given the history up to t, the response to an event at t + W depends on W only through F·(1 − 1/τ_F^cal)^W and π₀ + (1 − λ^cal)^W·(π − π₀). So the length of a quiet gap now matters. [R] Whether a longer gap always gives a larger response is not proved: a gate left above its baseline closes as it relaxes.
- **TT5 [N] (a full second episode at k₀ = 0).** Three sweep-1 runs that the clock of before left closed: run 1 (seed 1000001), run 154 and run 1227. Each first episode ran more than 120 movement firings, and each repeat drew under 10% of it.
  - Same first episode, then 400 quiet windows and the same trigger again. With calendar relaxation the repeat draws at least 70% of the first episode in each. No moment ticks in the gap, and the wave state is frozen.
- **The recovery runs (REFUTATION.md E5, `runs/recovery-2.jsonl`, 240 runs per arm).** Repeat/first, median [quartiles]:

| Arm | Law | Quiet windows | Moments in the gap | Repeat/first | Repeat ≥ 90% |
|---|---|---|---|---|---|
| A | before 18:08 | 400 | 0 | 0.004 [0.000, 0.022] | 0 of 240 |
| D | recorded first episode, then the two-timescale clock | 40 | 0 | 0.011 [0.003, 0.225] | 31 of 240 |
| D | same | 400 | 0 | 1.271 [1.026, 1.972] | 207 of 240 |
| E | Ruling 1 from the start (poles as before) | 40 | 0 | 0.071 [0.004, 0.563] | 19 of 125 |
| E | same | 400 | 0 | 1.035 [0.917, 1.275] | 100 of 125 |
| F | every 18:08 default from the start | 400 | 0 | 0.793 [0.074, 1.036] | 20 of 54 |

  - In D, E and F the wave state was frozen across the gap in every run.
  - In D the repeat runs with calendar relaxation inside it while the recorded first episode had none, so D's ratio overstates. E compares like with like.
  - In E only 125 of 240 first episodes ended within 150 windows, and in F only 54. The others were still running at 150 windows and have no repeat.
  - So under Ruling 1, with k₀ = 0, a repeat after 400 quiet windows draws about the first episode's size (E: median 1.035), and after 40 windows much less (median 0.071).

**Ruling 2, two symmetric poles.**
- **SP2 [M] (E4 made symmetric).** At β = ∞ and G_i < θ_i, with the trigger into one pole only, the other pole fires nowhere before the moment after the triggered pole's first firing that it can read.
  - *Proof:* as E4 in REFUTATION.md, with the species exchanged. Before any deposit of the triggered pole reaches cell i, its cross term (κ_MK·n_K or κ_K·n_M) and κ_E·n_all are 0. The other pole's exchange is 0 until it fires. So its margin is G_i − θ_i − F < 0. ∎
  - *Checked:* SP2, both directions, loads 0, 0.3 and 0.6, three trigger cells.
- **SP3 [M] (the poles are exchangeable).** With κ_E = 0 and κ_MK = κ_K, a run triggered into K is the run triggered into M with the species exchanged, firing for firing at zero noise, with the gates open or endogenous. *Proof:* the two margins and the deposits have the same form, and π depends on the two species only through their sum. ∎ *Checked:* SP3. With κ_E > 0 the movement also reads all new content, so the poles are not exchangeable.
- **SP1, SP5 to SP7.**
  - SP1: a counter-triggered episode lights the movement only with the poles symmetric. A movement-triggered one lights the counter either way.
  - SP5: the margin carries π_i·κ_MK·n_K exactly (12 places), and the term is not always zero.
  - SP6: events name their species through the clock.
  - SP7: the cone is kept, at one cell per moment.
  - SP4: the law of before is reached with `symmetric_poles=False`, firing for firing.
- **[N] At the declared constants the two poles relight each other** (`diag_symmetric_poles.py`, `diag-symmetric-poles.log`; trigger 2.0 into M at cell 0, load 0.3, 300 moments).

| Persuadability | Noise | Movement firings, before 18:08 | κ_MK = 0.5 (the 18:08 default) | κ_MK = 0.25 | κ_MK = 0.1 |
|---|---|---|---|---|---|
| π = 1 | none | 290 | 1,702 | 1,686 | 669 |
| slow | none | 290 | 1,695 | 1,466 | 532 |
| fast | none | 290 | 1,231 | 769 | 271 |
| fast | β = 20, mean of 20 seeds | 285.8 | 1,098.7 | 646.5 | 278.3 |

  - [R] Why, as a reading (not traced cell by cell): a front's deposits reach the cells ahead of it together, in piles. At κ_MK = 0.5 a pile of two counter units gives a rested, open movement unit 0.5 × 2 = 1.0 ≥ θ − G = 0.6, so the counter can relight the movement wherever its refractoriness has run out.
  - 1,702 firings in 300 moments is about 5.7 per moment on 24 cells. That is near the refractory ceiling of 24/(R + 1) = 6.
  - So with the symmetric default the ring does not keep one lone front. In the recovery runs only 54 of 240 first episodes under every 18:08 default ended within 150 windows.
- **What the symmetric law breaks among the earlier checks.** Run under the 18:08 defaults, 20 of the 138 earlier tests failed. One (CG1) is the clock of before, which Ruling 1 replaces. The other 19 depend on the poles; with `symmetric_poles=False` alone all 19 pass. Each now passes `symmetric_poles=False` and says so in its file:
  - *Tests that follow one lone front*, which the symmetric law does not keep at these constants: CG3, CG8, PU6, PX7, EP4, EP5, and PP5, PP7 to PP9, PP11, PP12 and PP13's front and stray parts.
  - *Tests that compare with a law that has no cross term:* PU1 and EP3 (`StochasticThresholdField`), and EP6. EP6 compares with the likelihood's features (§7.2, `kinetic_ising.decisions_pi`), which have no κ_MK·n_K term.
  - *Tests of one recorded record:* QI9 enumerates the histories behind one 30-moment record of the law before 18:08.
  - *The encoder:* CE6 on 18:08 records places 118 of 144 channels, against the declared 95%. Its directions are still right in 6 of 6.
  - PP13's first part (trust 1 is the plain law, firing for firing) passes on the 18:08 law unpinned.
  - *The bridge session's 65 tests* (`notes/bridge-20261109/py/`). Under the 18:08 defaults 8 failed, all from the poles, and T6's rebuild of moments from windows ran without end on the symmetric law's busy records. With the two defaults flipped back all 65 passed. The folder now names the law before 18:08 where it builds a field or a clock (its RECONCILIATION.md §7, row 19:08), and all 65 pass. Its K1, K2 and K4 to K6 still run the 18:08 law.

**Ruling 3, cells may differ.**
- **HC1 [M].** A scalar, four equal values and N equal values are one law, firing for firing, with and without noise.
- **HC2.** Four values are spread over E, S, I, O as declared (§5.1), and a list of the wrong length is refused.
- **HC3 [M].** With κ_E = κ_K = 0 no cell receives more than w_f + w_b = 2 at zero noise, apart from the trigger. So θ_O = 3 keeps every unit in output dark, and the front stops at output's edge (all three field classes). Every margin uses that cell's θ_i and G_i (12 places).
  - [N] With the declared order drive no finite threshold is safe, because the retarded read piles up. With θ_O = 3, the declared drive and the fast persuadability law, output's units fired 167 times (movement) and 134 times (counter) in 200 moments under the 18:08 law. Under the law before 18:08 the counter fired there 6 times and the movement not at all.
- **HC4.** Each cell rests at its own π₀,i, moment by moment and by calendar windows.
- **HC5.** Load only in outer (G_E = 1.0 > θ) fires the outer cells and only those first.

**Ruling 4, longer-range links.**
- **CP1 [M].** The default is the ring of before, firing for firing, as is the same link given explicitly or a link with both weights 0. Uptake and gates are the same too.
- **CP2.** With a link (6, 1.5, 0) the trigger at cell 0 lights cells 23 and 18 at the next moment.
- **CP3 [M].** With links up to d = 3, a change spreads at most 3 cells per moment in activity, and does outrun 1. The order is still read at one cell per moment.
- **CP4.** A long link is gated by both ends (π = 0 at one end carries nothing). Uptake counts long links. Offsets outside 1 … N/2 are refused.

**What the rulings do not yet reach (not built).**
- **Built since, on Billy's order of 19:27 (§7.2, §7.5):** the likelihood, `pi_update` and the particle filter now carry the cross term κ_MK·n_K (symmetric by default), four quadrant baselines and per-cell π₀. They still have nearest-neighbour links only and no calendar step between windows.
- Perception (§5.12) uses the 18:08 margin but is defined for nearest-neighbour links only. With longer links it refuses to run.
- The compass encoder (§7.7) and Theorem C's ring were not rechecked with longer links.

### 6.9 The cone and the ring in one field: theorems and checks

Tests CD and C3D are in `py/test_cone_3d_law.py` (9 tests). Agent-written on Billy's order of 20:13 CST.

**CD1 [M] (the dictionary).** The identities of §5.13's table hold for 500 random cells (12 places): σ two ways, 4·Area = σ², g·|A s*| = σ²/2, α two ways, Obelisk's (h, d) round trip, segA = cos α, the level (σ, g) giving the cell back, s* on A's cone, and `interior_share_single` in Lean's form. *Proof:* §4, R9; α = 2·arctan(√2·g/σ) because D/ρ = (σ² − d²)/(σ² + d²) on a level. ∎

**CD2 [M] (windows that miss).** `WedgesApart` holds exactly when no direction lies strictly inside both windows, and it is symmetric. *Proof:* the triangle inequality for angles (`wedge_inter_wedge_eq_empty`). ∎ *Checked* on 300 random pairs and 3,600 directions.

**CD3 [M, checked on a grid] (gaps add).**
- For three cells with pairwise apart windows, the tent drawing's gap of the union is the sum of the three gaps. This holds exactly in grid points.
- For two cells whose windows overlap it is less.
- *Why exact:* the two drawn regions meet only in the cone (`inter_subset_cone`), so the count identity of `volume_unionRule_union` holds point by point.

**C3D1 [M] (the ring of before is the uniform level).** Let all N cells sit at one level with π/N < α₀ ≤ 2π/N, and η_g = 0. Then cell i links to exactly i ± 1, and the field is §5's law firing for firing.
- *Proof:* the angle between cells k apart is 2πk/N (k ≤ N/2). This is < 2α₀ exactly when k < Nα₀/π ∈ (1, 2], so only for k = 1. The code computes the same terms in the same order. ∎
- *Checked* bit for bit for 150 moments: histories, gates and uptake, at zero noise and β = 6, with endogenous and fixed gates. Also under the clock for 120 windows, with fatigue and gates equal.
- Below the range (α₀ slightly under π/24) there are no links; just above π/12 the second neighbours join. At the ends themselves the decision turns on rounding.

**C3D2 [N] (wide windows link across the compass).** At α₀ = π/4 − 0.01 each cell links to the five on either side (120 links). At zero noise, full gates and no load, the trigger at cell 0 lights cells 19 to 23 at the next moment: they take w_f from it. The nearest-neighbour ring forbids this.

**C3D3 [M] (windows narrow as cells near their setpoints).** Under level motion, every cell keeps its level and direction.
- Its gap obeys g_i(s) = g_i(0)·exp(−η_g·Σ_{u<s} π_i(u)·u_i(u)) exactly, so it only shrinks and stays positive.
- Its setpoint deepens as σ_i²/(2g_i).
- Its window α_i = 2·arctan(√2·g_i/σ_i) only narrows.
- So the set of links at each moment contains the next one's.
- *Proof:* the update multiplies g by a factor in (0, 1]; α is increasing in g on a level; the overlap test compares a falling sum with fixed angles. ∎
- *Checked:* 250 moments at β = 10 from α₀ = π/4. Links closed.

**C3D4 [M] (quiet is maintained configuration).** Let U_t = 0 with nothing waiting. Then no moment ticks, so every cell's (D, ρ, θ), gap, setpoint, window and the links are bitwise unchanged across any run of quiet windows. Meanwhile fatigue falls by (1 − 1/τ_F^cal)^W and each gate moves to π₀ + (1 − λ^cal)^W·(π − π₀).
- *Proof:* the motion acts only inside a moment (§5.13), and the calendar step touches only F and π (TT1). ∎
- *Checked:* 300 windows after an episode that moved cells.

**C3D5 [M] (the barrier, and nothing moves unforced).**
- With k_s = η_g·max_i π_i(s)·u_i(s), every gap obeys g_i(s + 1) ≥ g_i(s)·e^(−k_s) > 0. This is `positive_gap_barrier` in discrete moments.
- A cell with π_i·u_i = 0 in a moment does not move in it.
- An unpersuadable cell (π = 0) never moves, although its neighbours are lit, since its links carry gate 0 (R7(a)).

**C3D6 [M] (the clock of before; stance is orthogonal to place).**
- With `calendar_relax=False` fatigue and gates freeze too.
- With κ_E = 0, a counter-triggered run moves every cell exactly as the movement-triggered run does (the geometry history is identical), and the two species' histories are exchanged (SP3).
- *Proof:* the motion depends on u_i summed over species, and the margins are exchangeable. ∎

**Obelisk's open dynamics items, and where each stands in this model.** The [N] figures in this table come from runs of the law before 18:08 (counter as the only answering pole, no calendar relaxation): REFUTATION.md's sweep, noisy run 1 (§8.4), P4 and π-E2. None has been rerun under the symmetric poles. The [M] entries hold for the law as it now stands.

| Item | What it says | In this model | Status here |
|---|---|---|---|
| W-050 (his ruling, 2026-10-29, "The second") | The theory does not say how cells move; a law of motion is a hypothesis under test | §5.13's level motion is one candidate, driven by persuasive uptake, with η_g not declared | Consistent with W-050 as a hypothesis; not a claim of the theory, not tested on data |
| C-007 (E6) | Directional circulation as winding of the aggregate direction round the axis | Activation, not the cells, turns. With χ > 0 the quadrant phase turned in loop order in 1,270 of 1,507 noise-free runs and was never strictly reversed (0 of 1,507; REFUTATION.md E7) | [N] for the ring law; the winding number per cycle was not computed; not proved |
| C-011 | Internal motion, circulation, endogenous cycles | Waves circulate over fixed cells; a triggered wave was still circulating in 100 of 150 runs at 1,500 windows (REFUTATION.md E6); cells move in depth and lean by level motion (C3D3) | [N] for circulation; level motion [M] by construction |
| C-035 | Markov on state, not on configuration | The configuration (every cell's D, ρ, θ) is a function of the state, which also holds activity, refractoriness, fatigue, gates and the order. The quadrant record kept 0.868 of its lean through a turn against 0.009 for a first-order chain on it (§8.4) | Consistent: [M] that place is a function of state; [N] that the record is not first-order Markov |
| C-036 | Quiet is maintained configuration ("loops all the way down") | C3D4, C3D5: no moment, no motion; no unforced relaxation toward the cone; fatigue and gates still rest (Ruling 1) | Parts 1, 2 and 4 [M] in the field; part 3 (a cell whose loop stops leaves) not modelled |
| C-037 | Cells as loops; factions as locked clusters; charge as a coupling catalyst | Firing cycles with refractoriness are each cell's loop; a persuadable patch melds into one slow metastable unit (P4) and travels with the wave (π-E2); [R] persuadability raises conductance as charge raises coupling | Partly: P4 and π-E2 [N]; part 1's oscillating departure is not represented (the gap only closes) |
| R7 | Persuasion | Persuadability gates exchange (§5.4) and the motion (η_g·π_i·u_i); an unpersuadable cell never moves (C3D5) | [M] |
| R8 | The order acts by constraint; nothing crosses | Unchanged: the motion is driven by exchange between cells, not by any signal from the order; deposits still register | [M] unchanged; the field E does not yet enter the motion (open, §10 item 8) |
| R9 | The triangle, the window, the asymptote | σ kept, g·\|A s*\| = σ²/2 kept, g > 0, windows narrow (C3D3, C3D5) | [M] |

**Not built.**
- The likelihood and filter for this field (pairwise links; positions as hidden state).
- Perception over window links.
- Cells entering or leaving.
- E in the motion.
- A ruling on the link weights or on η_g.
---

## 7. The neural and inference architecture

### 7.1 The law as a kinetic Ising recurrent network

The integrated law (§5) is a stochastic binary recurrent neural network (N1, §6.3):
- recurrent weights W = S + K on the ring: a symmetric Hopfield part (an energy; settles into attractors) and an antisymmetric Sompolinsky–Kanter part (sequences; the loop's direction);
- persuadability gates every recurrent weight (g_ij = π_iπ_j) and scales every external input (π_i);
- fatigue is spike-frequency adaptation; refractoriness is a hard gate;
- the order is a retarded external input;
- the moment clock is a selective state-space gate on top (C5).

### 7.2 The exact likelihood when every cell is observed

**Features** (`kinetic_ising.decisions`), for one eligible decision, computed from the record alone:

x = (a(i+1) + a(i−1), a(i+1) − a(i−1), 1, n_all [M only], n_M [K only], −h, trigger indicator [M only]).

With persuadability (`kinetic_ising.decisions_pi`): the neighbour terms become g⁺a(i+1) ± g⁻a(i−1), and the read and trigger features are multiplied by π_i. π is recomputed by `kinetic_ising.pi_update`, the law's own step in its order and excitation form, which the particle filter shares (§7.5).

**Natural parameters:** θ = β·(w_S, w_K, G − θ₀, κ_E, κ_K, φ, trigger), and η = θ·x.

**Statement [M] (N2).**
- log L = Σ (y·η − log(1 + e^η)), over every eligible decision;
- ∇ log L = Σ (y − σ(η))·x;
- ∇² log L = −Σ σ(η)(1 − σ(η))·x xᵀ.

So log L is concave, given the integers R and τ_F's decay, with a unique maximum when the features are not collinear. The Fisher information is E[Σ σ(1 − σ)·x xᵀ].

*Proof.* The decisions are conditionally independent Bernoulli trials given the past (the kinetic Ising transition likelihood; Roudi and Hertz 2011; Zeng et al. 2013). η is linear in θ, and a sum of negative log-partitions has a negative semidefinite Hessian. ∎

*Tests:* KI1 to KI4 (§6.3); with endogenous π, EP6 and EP7 (π-E4).

**The 18:08 law in the likelihood** (Billy's order of 19:27 CST; `kinetic_ising.features`, shared by `decisions`, `decisions_pi` and the particle filter).
- **Symmetric poles** (`symmetric_poles=True`, the default). Movement decisions gain newly read counter content, n_K(i, s) = Σ_j K(s − d(i, j), j) over cells whose deposit has arrived. It enters feature 4, the counter's answer to movement content, under the same parameter β·κ_K, since κ_MK = κ_K is the law's default:
  x = (a(i+1) + a(i−1), a(i+1) − a(i−1), 1, n_all [M], n_M [K] or n_K [M], −h, trigger [the species it enters]).
  - With endogenous π, n_K is scaled by π_i like the other read features.
  - `separate_MK=True` gives the movement's answer its own 8th parameter β·κ_MK, last, with feature 4 then n_M for K only.
  - `symmetric_poles=False` is the likelihood before 18:08, feature for feature.
- **Quadrant baselines** (`quadrant_constants=True`; default off). The single baseline β(G − θ₀) becomes four, β(G − θ₀)_E, β(G − θ₀)_S, β(G − θ₀)_I, β(G − θ₀)_O, in the declared sectors (§5.1). Feature 2 becomes the 1-hot indicator of the cell's sector. The layout is then 10 parameters: θ = β·(w_S, w_K, (G − θ₀)_E, (G − θ₀)_S, (G − θ₀)_I, (G − θ₀)_O, κ_E, κ_K, φ, trigger), with β·κ_MK 11th if separate.
- **Per-cell resting gates.** `pi_update` and `decisions_pi` take π₀ as one value, four quadrant values or one per cell.
- **N2 is unchanged in form.** η is still linear in θ, so log L stays concave and the gradient and Fisher information keep their closed forms.
- *Checks:*
  - KI9: on records of the 18:08 law the features times the true parameters give the law's β·margin at every decision, to 9 places. This holds in four layouts: shared and separate κ_MK, quadrant baselines, and endogenous π.
  - KI10: the law before 18:08 is reached exactly, only feature 4 of movement decisions moves, and a counter trigger is scored.
  - KI11: on 60 symmetric records the exact score averages to zero at the truth (components 0 to 5, within 4 standard errors). Raising β·w_K or β·κ_K by 1 gives a negative mean score in that component.
  - KI12: the same for 40 records with θ and G per quadrant and the 10-parameter layout. The likelihood is concave there, and a raised output baseline points back.
- **Not carried:** longer links (nearest neighbours only), and the calendar relaxation between windows. A record read in windows needs the clock's moments anyway (T6).

### 7.3 Identifiability

**N3 [M].**
- The record's law depends on the physical constants only through θ. Multiplying β by c and dividing the weights, φ and the trigger by c changes nothing: **the β scale** is not identifiable on its own.
- G and θ₀ enter only as G − θ₀.
- So "learning β" means learning products such as β·w_S and β·χ. One scale is fixed by convention: θ₀ = 0.9 as declared, or w_S = 1.
- With endogenous π, the closing rate enters only as γ·φ (π-E4).
*Test:* KI5 (`test_KI5_only_the_natural_parameters_are_identifiable`).

**The encoder anchors [M] (N5, refined by T8).** An encoder that places observable channels on the compass cannot learn the turn's sense from the likelihood: rotation and reflection-with-χ → −χ leave it unchanged.
- The direction is learnable only with at least two anchored channels that are **neither at the same place nor opposite**.
- **T8** (the bridge session, verified here). The mirror about the axis through θ_a and θ_a + 180° fixes exactly those two points. So anchors at 0° and 180° fit a placement and its mirror image with the chiral weight negated, with equal likelihood.
- Otherwise it is the premise P1. With two such anchors it is a measurement, which could come out against P1 (§7.7).
- *Tests:* KI8; CE3 (opposite anchors leave both placements; each of the other 22 second anchors fixes one); CE4 (on N2 with endogenous π, the mirrored record scores exactly as the record with β·w_K negated; cells 0 and 12 stay in place, cell 18 goes to 6).

### 7.4 The quadrant coding as a rank-4 projection

**N4(a) [M].** The four quadrant counts are 4 numbers from 24 cells, so many cell states give the same record. The likelihood of a quadrant record is the sum of N2's likelihood over every consistent cell history: a hidden-state likelihood with no closed form. Its gradient is the expected complete-record score given the observed record (Fisher's identity; Dempster, Laird and Rubin 1977), to be estimated by particle smoothing (Andrieu, Doucet and Holenstein 2010) or EM with mean-field inference (Dunn and Roudi 2013). *Test:* KI6 (`test_KI6_the_quadrant_coding_is_a_rank_four_projection`): more than 100 half-ring states share one count; moving one firing inside a quadrant leaves the record unchanged and changes the cell-level likelihood.

**N4(b) [M] (Fourier k ≡ 1 mod 4).** The quadrant weights ψ_j (outer 1, output i, inner −1, input −i) repeat with a quarter turn every 6 cells, so their spectrum lives only on modes k ≡ 1 (mod 4). The quadrant lean is Σ_k ψ̂(k)/24·â(−k): the compass harmonic k = 1 with weight 0.903·e^{i7.5°}, plus aliases from modes 5, 9, 13, 17 and 21. Here 0.903 = sin(π/4)/(6·sin(π/24)), the box of 6 cells, and 7.5° is the half-cell offset of outer. This is why a single front reads −11.3° per moment rather than −15°. So the four quadrants are the k = 1 mode of Theorem M3, smoothed and aliased. *Test:* KI7 (`test_KI7_the_quadrant_lean_is_the_compass_harmonic_plus_its_aliases`).

With endogenous π, N4 is unchanged: π is hidden too.

**N4 under the 18:08 law.** Unchanged in form: the quadrant record is the same projection, and the hidden-state likelihood is the sum of the 18:08 N2 over consistent histories. [R] Quadrant baselines suit a quadrant record: each quadrant's count depends first on its own baseline (not proved to be identifiable from quadrant counts). The filter's features are the likelihood's (§7.2), so with every cell its own group the filter is the exact 18:08 likelihood and score (QI10).

### 7.5 The hidden-state score estimator for quadrant records

**Filled 2026-11-09 from LAW-AS-NETWORK §10 and §10.5** (code `py/quadrant_inference.py`; unit checks `py/test_quadrant_inference.py`, 9 tests; declared checks `py/check_quadrant_score.py`, `_2`, `_3`).

**What the estimator is.** A particle filter fully adapted to exact quadrant counts.
- **Weighting.** For each particle, the probability of each observed count is computed exactly, as a Poisson-binomial. It multiplies the particle's weight and does not depend on the draw: the optimal proposal.
- **Drawing.** Configurations are drawn exactly from the law conditioned on the counts.
- **Scores.** Each particle carries its complete-record score Σ (y − p)·x along its path, and resampling copies paths and scores together.
- **The score estimate.** E[∇_θ log L_complete | record] ≈ Σ_k W_k S_k: Fisher's identity, with path-space smoothing. Alongside it comes an estimate of log p(record).

**What is proved and checked [M].**
- (QI1) The conditional draw is exactly the law given the count.
- (QI2) With every cell its own group, the filter is N2's exact likelihood and gradient, to 8 places.
- (QI3) A quadrant record is more likely than any one cell history behind it.
- For fixed records and parameters, the estimates converge to the exact quantities as the number of particles grows. For finite particles, path-space smoothing is biased, and its variance grows as paths coalesce.

**The first declared check (14:35, `check_quadrant_score.py`).** 128 particles, path-space smoothing.
- Q1 passed by its 4-standard-error margin, though every component sat 2.0–3.5 standard errors from zero.
- Q2 passed.
- 1 to 3 records of 40 lost every particle.

**Billy's corrections (15:00), and what they fixed.**
- **The deaths were a float bug.**
  - Every particle has the same number of eligible cells in a quadrant, because R = 3. So no count can rule a particle out.
  - The deaths came from 1 − σ(η) rounding to 0 above η ≈ 36.7, where σ(−η) is tiny but positive.
  - Fixed by passing q = σ(−η) separately (QI4). The four records that died now survive.
- **Fixed-lag smoothing and Rao-Blackwellized steps were built** (QI5, QI6).
  - [M] Rao-Blackwellizing a step with its own count's inclusion probabilities gives ∇ log p(y_t | x_{t−1}) only. It drops ∇ log p(x_t | x_{t−1}, y_t), whose mean given the whole record is not zero, so it was declared as expected to be biased.

**The second declared check (`check_quadrant_score_2.py`, sha256 e8bd120c…).** Same 40 records, 128 particles, three filters: A path-space; B fixed lag 10; C fixed lag with Rao-Blackwellized steps.
- **Q0 passed:** no particle deaths in any filter, at either point.
- **Q2 passed:** −12.59 ± 1.01. Net of each estimator's mean at the truth, the quadrants keep 0.94 of the cell-level information on β·w_K.
- **Q1 failed:** B's z-values were −3.03, −2.02, +2.42, +2.68, −3.68 and −2.54.
- A gave the same numbers, to within 0.5 in every component. So the bias is not path coalescence. C was biased as declared.

**The diagnostic [after the check].** On 20 of those records (seeds 6000–6019), 512 particles against 128 roughly halved the bias in every component: for example φ from −55 to −26, κ_E from +26.0 to +2.6, G − θ from +9.3 to +4.2. At 512 particles every component was within 2.2 standard errors.
- So the bias is the finite-particle bias of the filtering approximation: too few particles to represent the hidden cell configurations behind each moment's counts.
- It is not a systematic error. QI2 shows the filter is exact when every cell is seen.

**The third declared check (`check_quadrant_score_3.py`, sha256 706d7808…).** 512 particles, fixed lag 10, 40 fresh records (6040–6079), truth only. 

**Result:**
- **Q0 passes:** 0 of 40 records lost particles.
- **Q1 passes:** every component within 3 standard errors at the truth. Alone: z = −2.26, −2.02, +1.75, +0.43, −0.62 and −2.14. Paired with the exact cell-level score: z = −1.62, −0.88, +2.28, +1.21, −0.23 and −2.35.
- **What the pass alone does not show.** The two largest paired residuals keep the 128-particle bias's signs, smaller: G − θ +6.0 and φ −40. So a finite-particle bias of shrinking size may remain. For data, use at least 512 particles and check stability at more.

**What is not built.**
- Forward-filtering backward-smoothing is not built. It is not needed for the bias, since fixed lag showed the bias was not path coalescence.
- A better proposal than the exact count-conditioned draw is not built either. That draw is already the optimal one-step proposal.
- Perception is not in the filter.
- The number of moments per window is not a hidden quantity of the filter. It is needed before calendar records can be scored (T6, §6.5).

**Endogenous π in the filter (Billy, about 15:56; LAW-AS-NETWORK §10.5).**
- **The option.** `particle_filter(..., pi_law=...)`: each particle carries its own π, recomputed by `kinetic_ising.pi_update`. The gate's fatigue φ is held fixed (π-E4). The trigger carries its amplitude.
- **QI7 [M].** With every cell its own group, the filter equals the exact likelihood and score of `decisions_pi`, to 8 places: path-space and fixed lag 5, three laws.
- **QI8 [M].** With the gates held open, it is the plain filter exactly.
- **QI9 [N].** One hidden pair against the exact likelihood, by enumeration: mean Ẑ/Z = 1.008, standard error 0.046. Of 2,048 assignments 32 respect refractoriness, and the true history carries 97% of the probability, so this is a weak test.
- **The plain path is unchanged.** The first three records of the 512-particle check reproduce bit for bit.
- **[N] What failed first** (`diag-filter-endogenous-particles.log`). On 60-moment quadrant records at β = 6, the log estimate is biased low far more than at π = 1. Seed 23: −149.2 and −141.2 at 128 particles, −116.2 and −114.7 at 512, −109.5 and −117.0 at 2,048, against the cell-history bound −113.9. A busier record was still below its bound at 2,048 particles.
- [R] A hidden placement feeds the gates, and through them every later exchange. Use thousands of particles at least. No declared check has sized this yet.

**The filter under the 18:08 law** (Billy's order of 19:27 CST). `particle_filter` takes `symmetric_poles` (default True), `quadrant_constants` and `separate_MK`, builds its features with `kinetic_ising.features`, carries a score of len(θ) components, and reports particle deaths (`stats`).
- **QI10 [M].** With every cell its own group the filter is the exact 18:08 likelihood and score (8 places): shared and separate κ_MK, quadrant baselines, endogenous π with quadrant baselines, and a counter trigger.
- **QI11 [N].** On quadrant records of the symmetric law (one with quadrant constants), no particle loses its weight, at the truth or away from it.
- **QI12.** θ of the wrong length is refused. `symmetric_poles=False` is the filter of before; the three-record reproduction of the 512-particle check is still identical bit for bit with that flag (`reproduce-quadrant-score-3-head-pinned.log`).
- **The declared check: `py/check_quadrant_score_4.py`** (sha256 3999add9… for the check, with the three law files, in `check_quadrant_score_4.sha256`; frozen 19:34:36 CST, run once 19:34–19:43; `quadrant-score-4.json`, `.log`).
  - Records: the 18:08 law, π = 1, β 6, χ 0.5, trigger 2.0 into M at cell 0 at moment 10, 100 moments, fresh seeds 6080–6119. Set A has one θ and one load; set B has θ [0.9, 0.9, 0.9, 1.2] and load [0.3, 0.2, 0.3, 0.1] by quadrant, in the 10-parameter layout.
  - Filter: 128 particles, fixed lag 10.
  - **Q0 passed in both sets:** no particle died and no record failed, at every point (truth and each raised point), in all 40 records.
  - **Q2 failed in both sets.** Mean estimated score in the raised component, ± standard error:

| Set | β·w_K + 1 | β·κ_K + 1 (the shared cross term) | Output baseline + 1 |
|---|---|---|---|
| A | −2.49 ± 1.50 | −5.40 ± 7.11 | — |
| B | −2.20 ± 1.20 | −14.58 ± 6.76 | +0.99 ± 1.32 |

  - Every sign but the output baseline's points back. None is 3 standard errors from 0.
  - Why (reported): at the truth the estimate is far from zero while the exact cell-level score is not. In set A the fatigue component is −377.77 ± 55.22 against 1.06 ± 2.87, and order content +90.60 ± 20.31 against −0.77 ± 1.80. In set B the same components are −170.30 ± 49.19 and +52.88 ± 18.94. That offset is far larger than a unit change in one parameter pulls.
  - [R] The records are busy. Set A averaged 579.7 movement firings in 100 moments (`firings_mean` in the JSON), about 5.8 a moment, near the refractory ceiling of 6. Under the law before 18:08 one trigger gave about 1 a moment (290 in 300 moments, §6.8). Before 18:08, Q2 passed at 128 particles (−12.59 ± 1.01).
- **[N, after the check] It is the particles** (`diag_quadrant_score_4_particles.py`, `diag-quadrant-score-4-particles.log`; set A's first 10 records, truth only). Estimate minus the exact cell-level score, mean ± standard error:

| Particles | Exchange (0) | Baseline (2) | Order content (3) | Cross term (4) | Fatigue (5) | Particles that died |
|---|---|---|---|---|---|---|
| 128 | 14.0 ± 3.7 | 36.1 ± 8.8 | 77.8 ± 37.5 | 54.2 ± 25.9 | −430.1 ± 113.1 | 0 |
| 512 | 3.9 ± 2.2 | 9.8 ± 3.8 | 50.5 ± 38.6 | 11.3 ± 10.1 | −129.7 ± 54.7 | 0 |
| 2,048 | 3.9 ± 4.0 | 4.7 ± 4.7 | −0.8 ± 0.4 | 12.6 ± 12.4 | −65.6 ± 65.7 | 0 |

  - The bias falls as particles are added, and at 2,048 every component but order content (3) is within about one standard error of the exact score. So it is the filter's finite-particle bias, as in check 3 before 18:08, and on these records it is much larger.
  - [R] The quadrant score under the symmetric law at the declared constants needs thousands of particles. No declared check has run it there yet.

### 7.6 What "trainable" means here [R] (N6)

- With cell-level records, the law is a recurrent layer with an exact, concave training objective in its natural parameters.
- With aggregate records, it is the transition model of a hidden-state model, trained by EM or particle methods.
- Gradients *through* sampled trajectories do not exist, because the states are discrete; the likelihood route does not need them.
- Score matching (Hyvärinen 2005) is defined for continuous densities. Its equilibrium cousin, pseudo-likelihood (Besag 1975), is not needed when the transition likelihood is exact.
- The π-law constants have exact forward-mode gradients (π-E4).
- The clock's Δ is differentiable (C5).
- **Training, even on simulated records, is fitting.** Fitting goes through the ml-pipeline gates with his word. Trainability is proved; nothing has been trained.

### 7.7 The two-anchor spectral compass encoder

**From the bridge session's COMPASS-ENCODER.md (E3–E5, E8, E10), rebuilt and checked here** (code `py/compass_spectral.py`, standard library; tests `py/test_compass_spectral.py`; LAW-AS-NETWORK §11.2). Nothing is trained: the encoder is read in closed form.

**The procedure.**
1. From a channel record, in moments or in calendar windows, form the lag-1 predictor K = C₁C₀⁺, with C₀ and C₁ taken over the same moments.
2. Set aside the eigenvector nearest the constant mode. Take the eigenvector of largest real part with positive imaginary part.
3. Its angles are the channels' compass places, up to a turn and a mirror. Turn them so the first anchor sits at its place. Mirror them if the second anchor says so, which needs the two anchors not opposite (T8). Record the misfit at the second anchor.
4. Round to cells. The direction is the sign of the eigenvalue's imaginary part, reversed if mirrored (E5). The circulation Σ_i (J[i, i+1] − J[i+1, i]) = 2n·w_K is a second read.
5. Score the placed record with N2 (§7.2). Fitting N2's parameters is fitting, and goes through his gates.

**What is proved and checked.**
- **E3 [M]** (CE1). The law's coupling W = w_f·T + w_b·Tᵀ is a circulant. Its eigenvalues are 2w_S·cos(2πk/n) + 2i·w_K·sin(2πk/n), an ellipse; the solver here gets them to 1e-12.
- **E3–E5 [M]** (CE2). On 90 shuffles at χ = 0.5, −0.5 and 0.2, with anchors at 0° and 270°: every channel is placed, the direction is the sign of w_K, and the circulation is 2n·w_K.
- **E4 and T8 [M]** (CE3). See §7.3.
- **E8 [M]** (CE5). For one front at zero noise, K is the shift, with eigenvalue e^{i15°}.
- **E8 [N]** (CE6). The law (endogenous π, multiplicative, fast), β = 10, no load, 3,000 moments, events at random cells in 1% of moments, six records: 144 of 144 shuffled channels placed; direction right in 6 of 6.
- **E10 [M, N]** (CE7). Summing moments into windows by a clock that treats every cell alike leaves the eigenvectors in place; only the eigenvalue's phase changes. Windows of 1 to 4 moments, 6,000 moments, three records: direction right in 3 of 3.
  - **Declared and failed:** at least 90% of channels placed. It placed 0.875, 0.833 and 0.917, against 1.000 in the bridge's run (π = 1, 9,000 moments, six records). Kept as an expected failure (CE7b).
  - The bridge's numpy encoder places the same shares on the same records. This code's predictor and eigenvalues agree with numpy's to 3e-15 (`diag-compass-windows.log`, `diag-compass-numpy.log`).
- **The first draft's bug.** C₀ was taken over all moments, so a single front's predictor was not exactly the shift. CE5 caught it; fixed.

**Not here.** The delay ruler (E7), E6's error bound, and the case of several channels per cell were checked in the bridge's tests only. With two channels reporting each cell, 73% to 77% of channels landed in the right cell (bridge, π = 1). The exact theorems are for one channel per cell.

---

## 8. Measurement

Sources: MEASUREMENT-MAP, USEFUL-FROM-OBELISK, MOTION-INTEGRATION §7, NOISY-FIELD-SIMULATION-RESULT (run 1) and -RESULT-2 (run 2).

**Correction:** MEASUREMENT-MAP was drafted for the minimal law (point cells with positions, a proper-time clock, and field rule C4). The cell positions and gaps of §8.2 now describe what a coded unit faces, not a moving cell's worldline; the clock of §5.8 replaces the proper-time clock (his 12:52 words fill the moment blank); and the field a cell feels is the retarded read of §5.2.

### 8.1 Rulings only he can make (MEASUREMENT-MAP §1)

These define the ruler; data cannot choose them.
1. **The axiom A of each case.** One option: the observed axiom. The A-swap control tests any choice against a rival.
2. **The unit of a cell, and how it keeps its identity.** Options: a stand (writer, clause) at dated looks; a paragraph; an organization or account.
3. **What counts as one unit of the order's content.** Every registered fact counts one; facts weighted by depth; or only facts of a declared kind. This fixes the field's units (R8).
4. **The clock.** Its driver is now his words (P-Mom). Its constants and kind are open (§10).
5. **How stance is signed.** For or against A, coded separately from departure.

### 8.2 Quantities and how they could be read (summary of MEASUREMENT-MAP §2)

- **Depth of a fact.** Best fit: Obelisk's "revision impact" rubric (proposed, never run). Or count what rests on the fact in a citation graph. Check: his inclusion rule (if X includes Y, X cannot sit strictly above Y; upside-down is the only fail).
- **Direction.** The share of a fact's content in each part, or Obelisk's LG and IO items with θ = atan2(IO, LG) (global 0°, output 90°, local 180°, input 270°: the same compass).
- **Place, setpoint, gap, window.** From (D, ρ, θ), computed with no further choices (R9; Obelisk's Lean lemmas, §3.6). The ordinal codes must first be calibrated to distances; no interval scale exists yet for any axis.
  - **Since 20:13 (§5.13, §6.9) these quantities belong to the law.** `py/cone_3d_law.py` computes them for a coded cell. A cell's window decides whom it exchanges with, and its gap closes with its persuasive uptake, g(s + 1) = g(s)·e^(−η_g·π·u).
  - What a record of coded looks can test, with no constant fitted:
    - between looks with no persuasive uptake, place must not change (C-036, C3D4);
    - a cell's gap never grows (C3D3);
    - cells whose windows miss exchange nothing directly (CD2);
    - the order in which links close follows the windows.
  - η_g is for data. Reading uptake needs the clock's moments (T6).
- **Reliability known so far.** Obelisk's reader's re-read wobble: 0.061 of cone height for height, 0.358 steps for departure. The search reports this is about six times Obelisk's own bar, so it is not yet qualified.
- **Activation.** W-082: how strongly cells recognize A. Six qualification contrasts exist (Obelisk); a known-false witness exists (a two-player game). Given from outside in the minimal law (W-055); in the field law it is the units' firing.
- **Persuadability.** Option A: the rate at which a cell's stance or picture changes after exposure, conditional on exposure. Option B: whether its output varies with its inputs. **Persuasiveness:** the stance change of exposed cells against matched unexposed ones. **Perceived persuadability:** receivers' uptake conditional on the sender. **Check:** measured persuasiveness must never exceed measured persuadability (R7(a)).
- **Staleness.** The lag between the newest registered fact a cell cites and the newest available to it. A causal test exists in Obelisk (delayed truthful feedback to one arm), never run.

### 8.3 The estimators E1 to E6 (MOTION-INTEGRATION §7; code `py/motion.py`)

All need a record coded by cell or quadrant per moment.

| # | Estimator | Reads | Counts against the law | Note |
|---|---|---|---|---|
| E1 | Net current round the compass (`net_ring_current`); the A part of the estimated chain (`hodge_split`) | Direction | Current against loop order | Version 8 sized it: about 4/(2f − 1)² adjacent steps, 16 at a forward share of 0.75 |
| E2 | Lean correlation C(τ) (`lean_correlation_series`) | Rotation per moment; with its decay, the coherence | Phase the wrong way, or none | Compare the record's lean retention through one turn with the first-order chain fitted to the same coding. The coding must be finer than a half turn per moment. Barato–Seifert applies only under a continuous (Poisson) clock (C4). |
| E3 | Entropy production; detailed-balance violation | Irreversibility | A time-reversible record | Cannot show direction; on coarse codings it separates directed from undirected (qualified, §6.2) |
| E4 | Markov order, G² (`markov_order_G2`) | Whether motion carries a heading | — | Separates heading-carried motion from memoryless steps |
| E5 | Spread after a trigger, against moments | Ballistic or diffusive | Purely diffusive spread | Cannot separate phase from threshold fronts |
| E6 | Slow eigenvectors of the estimated chain over cells | Clusters and membership | — | PCCA+ |

**Cautions added after run 1 (MOTION-INTEGRATION, top):** the E2 null is not 50/50 when quadrant boundaries sit off-centre from a trigger (the undirected law read "against" in 56–69% of runs at low noise), so compare with the undirected law under the same coding; count a turn only if |C(τ)| stays well away from zero while the phase is unwrapped. Measure persistence as survival time, not late activity's share.

### 8.4 What the two noisy runs calibrated (numbers as reported)

**Direction power (run 1, B1).** The directed law is read as loop order in 90–100% of runs at low noise from 25 moments, and in at least 80% by 50 moments at every noise level. Recoding 20% of moments at random costs up to 18 points of power (2.5 to 18 across the directed runs, dominant coding).

**The null (run 1, B1; run 2, S2a).** At low noise the undirected law is read *against* the loop in 56–69% of runs (run 1), because outer is centred half a cell off the trigger. Random placement over the outer cells makes the null symmetric only on average: each placement has a bias of about ±0.22 (run 2, fresh seeds 50000–50299, 300 runs each):

| Placement | Balance | Its mirror | Balance |
|---|---|---|---|
| Cell 21 | +0.227 | Cell 2 | −0.217 |
| Cell 23 | +0.270 | Cell 0 | −0.213 |

**Rule for data:** compute the null at each episode's actual placement by simulating the undirected law there, or pair every placement with its mirror.

**Minimum episode length for a direction call (run 2, S2b), in moments of the law:** β = 20: 25; β = 10: 100; β = 6: 50; β = 4: 50. The non-monotone 100 at β = 10 comes from the null sample, not from power; power alone reaches 0.8 by 50 moments at every level. (Run 1's declared version was undefined at β = 20: "None".)

**Coding grain (run 1, B2).** Blocks of 1, 3, 6 and 12 moments read, at β = 20, −10.9°, −45.0°, −90.1° and −177.0° (targets −11.3°, −45°, −90°, ±180°). At b = 12 the per-run call was still loop order in 56–100% of directed runs, set by a 3° residue from the quadrant steps. **Rule:** moments must be well under a half turn of the loop.

**Memory beyond a four-part state (run 1, B3; run 2, S3b).**

| | Run 1, β = 20 | Run 1, β = 10 | Run 2, β = 20 | Run 2, β = 10 |
|---|---|---|---|---|
| ρ_obs (lean kept through one turn) | 0.868 | 0.159 | 0.869 | 0.304 |
| ρ_fit (first-order chain on the same record) | 0.0090 | 0.00031 | 0.0089 | 0.0002 |
| 95% interval of ρ_obs − ρ_fit | [0.830, 0.882] | [0.137, 0.281] | [0.835, 0.884] | [0.181, 0.339] |
| G² against its 99.9% point | 3,333 against 156 (105 df) | 1,421 against 209 (150 df) | 3,256 against 168 | 1,494 against 203 |

The turn lives in the field's memory, not in a four-part chain. Both run-2 turns were in loop order at τ = 24.

**Irreversibility (run 1, B4).** Detailed-balance violation, C1 / C2 / C3: β = 20, 0.027 / 0.0018 / 0.028; β = 10, 0.016 / 0.0018 / 0.0078; β = 6, 0.010 / 0.0013 / 0.013; β = 4, 0.011 / 0.0013 / 0.013. The undirected record breaks detailed balance 5 to 20 times less.

**Persistence (run 1, A4; run 2, S1).** Measure survival, not share. Under load, the trigger's own front and the episode differ: the episode lasts 42.5 moments longer under load at β = 20, interval [29.5, 54.9], while the trigger's own front lives 58 moments less. Data can see only the episode at quadrant resolution.

**The counter (run 1, A5).** The cross-correlation puts the counter after the movement at every noise level, by 7 to 19 moments; F2's "counter after movement" falls to 0.16 and 0 at β = 6 and 4.

### 8.5 Controls and checks for any test

- From Obelisk: the A-swap (the same analysis against a rival axiom must do worse); known-false controls; frozen hashes of every input before scoring; the four-way verdict; the reader's gate (twelve anchors, seven direction anchors, five stance-diagnostic probes).
- Ours: a blind second coder; the inclusion rule for depth; the recovery check (three pairings with fixed landmarks reconstruct a position); R7(a) on the persuasion measures; the ml-pipeline gates with his words.

### 8.6 Data and limits

- On this Mac: the BLM chronology (586 sourced rows); CCC protest counts, Google Trends exports and FRED series ICSA, USEPUINDXD and VIXCLS from the 11-08 runs; Obelisk's direction-check corpus (70 documents, 992 units, per the search).
- The BLM holdouts are used up (BG-4). The four-movement test is not to be rerun (BG-8), and its result does not stand (D-3).
- Needed for any confirmatory test: the inner quadrant coded, new episodes, his go-ahead on downloads (BG-2), an ACLED account only he can create (BG-3), and scoring through the ml-pipeline gates.

### 8.7 What the rulings of 18:08 change for the data tests

From REFUTATION.md (updated 2026-11-09 after the rulings). No data were touched.
- **Repeat surges.** Before 18:08 the law forbade calendar recovery (E1) and in practice closed the ring after one large episode (E5). Under Ruling 1 a movement may surge again at a comparable size in the same system after a quiet period, with no outside activity in between (§6.8: median repeat/first 1.035 after 400 quiet windows, 0.071 after 40). So a re-surge after quiet no longer refutes the law.
- **What a repeat-trigger record can test instead.** Under the law, recovery can come only from calendar time, since no moment ticks in a quiet gap. So the size of a repeat response depends on the length of the quiet gap before it (TT1's corollary), on the calendar scale τ_F^cal. A record in which repeat responses do not depend on gap length at all fits the law of before, not this one. [R] How strongly size should rise with gap length is set by τ_F^cal and λ^cal, which are declared, not measured. A monotone rise is not proved (§6.8).
- **Which side moves first.** With symmetric poles (Ruling 2) either side can open an episode. The counter-side series first in time no longer refutes the law at the scale of a whole system. What is forbidden (SP2, β = ∞, G < θ) is that the side not triggered moves before the triggered side's first activity reaches it. So the test needs a declared trigger with a declared side.
- **Sector constants (Ruling 3).** Per-quadrant θ, G and π₀ are now part of the law's form. What a sector is in data is the cell unit of §8.1 item 2, so no new ruling is needed for the form. The values are for data.
- **Longer links (Ruling 4).** With a link of range d the light-cone test (E2) allows d cells per moment. The window bound becomes ⌈d_cells/(d_max·S_max)⌉.

---

## 9. What the simulations showed, including every failure

Every run below was declared before it ran (plan frozen by sha256) and run once. Results are as declared; anything computed afterwards is marked [after the run]. No data were used and nothing was fitted.

### 9.1 The minimal law (SIMULATION-PLAN, run 10:14:55; superseded law)

Point cells on worldlines of reality's levels, influence along ≼. Plan sha256 e10dcdba…28ee3.

| Criterion | Result | Numbers |
|---|---|---|
| F1, one turn round the loop (R1) | **Fails** | Only outer has any excess; input, inner and output have none |
| F2, countermovement after attention (R1) | **Fails** | Counter cells emitted nothing extra |
| F3, persistence under high load | **Fails** | p(R3) = 0.0 against p(R1) = 0.5, on 2 extra deposits each |
| Sanity: no cell leaves reality | Holds | No exits |

- The triggered cell P0 emitted 2 deposits (depths 1.00 and 2.72); no other cell emitted any.
- Exploration (labelled): η raised to 0.5, 1 and 2, loop drive 0.5 and 2, six settings: no cell outside outer emitted anything extra. F2 "passed" at stronger settings only because C0 starts where P0 does.
- **Why [M]** (test M10): sending at depth 0.6 at σ = 1, the window is 59°; the neighbour 30° round hears it at depth 1.80 at the earliest, when its own window is 29°, under 30°, so nothing it sends reaches the next cell. A cell 60° away is never reached. P0's first emission at depth 1.00 reaches its neighbour only at depth 3.73, after the run ended. This is a special case of Theorem C.

### 9.2 The field law, deterministic (FIELD-SIMULATION-PLAN, run 11:13:33)

Plan sha256 8f4a7a48…bc7e.

| Criterion | Run | Result | Numbers |
|---|---|---|---|
| F1 | C1 (directed) | **Passes** | First arrivals: outer 11, input 15, inner 21, output 27. Still turning in all quadrants at 58 to 82. |
| F1 | C3 (directed, load) | **Passes** | Same arrivals; sustained |
| F1 | C2 (undirected) | Fails, as declared | Output 14 before input 15; the two waves meet at inner and die after two rounds |
| F1 | P1 (phase walk, symmetric start) | Fails, as declared | Output 13, input 14, inner 19 |
| F1 | P2 (phase walk, chiral start) | **Fails, against the declared expectation** | Same arrivals as P1 |
| F2 | C1 | **Passes**, by construction | Movement first fires at 11, counter at 13; 298 counter firings |
| F3 | C1 against C3 | **Fails** | p(C3) = 0.618 is not greater than p(C1) = 0.650 |
| F2, F3 | P | Not expressible, as declared | No load, no fading, no second species |
| Sanity | all | Holds | No activity without a trigger; P's norm kept to 1.2×10⁻¹⁵ |

- **F3 failed because the plan's arithmetic was wrong.** The plan said unloaded fatigue approaches φ/(1 − 0.99²⁴) ≈ 0.70 > 0.6. The fatigue that matters is the value just before each firing: φ·0.786/0.214 ≈ 0.55 < 0.6. So the unloaded wave never fades in 300 moments. Exploration after the run (labelled, φ = 0.2): pre-firing fatigue 0.73, the unloaded wave fades at moment 226, the loaded wave persists, p rises from 0.545 to 0.628.
- **P2 failed** because the mass term mixes directions every step; with a mass, a start cannot impose a direction, and a closed unitary walk never settles.
- **An effect not foreseen [N]:** the order's record re-ignites the movement. After C2's waves die, a second pair starts from outer at about moment 36: up to 13 units are newly read in one moment, and through κ_E = 0.05 that crosses threshold again. [R] A candidate mechanism for re-ignition after quiet; not tested.
- **Put in by construction, therefore not evidence:** the loop's direction (χ), the counter's lag (the reaction mechanism), the role of load (the fatigue setting).

### 9.3 Invariant tests of the field law

FC1 (activity spreads at most one cell per moment), FC2 (no activity without a trigger below threshold), FC3 (the order only gains), FO1 (a deposit is read only after its distance in moments), FP1 (the phase walk keeps its norm and its light cone). All reported passing.

### 9.4 The noisy field law, run 1 (NOISY-FIELD-SIMULATION-PLAN, run 12:05–12:18, 4,800 runs)

Plan sha256 144fad16…6f36. Runner decisions written and checksummed before the run.

**Part A, the law under noise.**

| | β = 20 | β = 10 | β = 6 | β = 4 |
|---|---|---|---|---|
| **A1.** Undirected C(1) real | **Pass.** Im 0.0006, [−0.0017, 0.0029] | **Pass.** −0.0023, [−0.0051, 0.0004] | **Pass.** 0.0035, [−0.0015, 0.0087] | **Pass.** 0.0037, [−0.0031, 0.0104] |
| **A2.** Directed turn in loop order (cells per moment; C1; C3) | **Pass.** −1.000; −0.976 | **Pass.** −1.016; −1.029 | **Pass.** −1.058; −1.126 | **Pass.** −1.137; −1.189 |
| **A3.** F1 pass fraction, C1 above C2 | **Pass.** 1.00 against 0.05 (C3 0.975); [0.92, 0.98] | **Pass.** 0.875 against 0.03 (C3 0.31); [0.79, 0.895] | Reported: 0.215, 0.025, 0.00 | Reported: 0.005, 0.01, 0.00 |
| **A4.** Load adds persistence (attributable late share, C3 − C1) | **Fail, the wrong way.** C1 0.478, C3 0.398; −0.079, [−0.115, −0.043] | **Fail.** Trigger adds almost nothing over C3's twin (denominator 434); 758 of 2,000 resamples undefined; [−∞, 1.19]. Literal formula also fails: [−25.7, 23.9]. | Undefined: both denominators negative | Undefined |
| **A5.** F2 fraction; lag at which K best follows M | 1.00; 19 (r = 0.90) | 0.95; 8 (0.88) | 0.16; 7 (0.87) | 0.00; 10 (0.75) |

**Part B, can the data's coding read it.**

| | β = 20 | β = 10 | β = 6 | β = 4 |
|---|---|---|---|---|
| **B1.** Power, quadrant coding, C3, W = 25 → 290 | 0.95, 0.895, 0.95, 0.97, 0.97 | 0.76, 0.825, 0.865, 0.875, 0.915 | 0.69, 0.895, 0.95, 0.985, 1.00 | 0.715, 0.825, 0.915, 0.98, 1.00 |
| **B1.** Undirected C2 read as loop order | 0.22–0.245 (against: 0.56–0.69) | 0.26–0.40 | 0.36–0.41 | 0.44–0.49 |
| **B1.** Minimum episode length (declared use) | **None:** C2 outside 0.4–0.6 | **50** | **290** | **50** |
| **B2.** Rotation per block, b = 1, 3, 6, 12 | **Pass.** −10.9°, −45.0°, −90.1°, −177.0° | −11.6°, −47.7°, −90.1°, −167.8° | −13.0°, −48.9°, −89.5°, −166.4° | −13.6°, −49.2°, −85.4°, −175.7° |
| **B3.** C3's memory | **Pass.** G² 3,333 against 156 (105 df); ρ_obs 0.868 against ρ_fit 0.0090; [0.830, 0.882] | **Pass.** 1,421 against 209 (150 df); 0.159 against 0.00031; [0.137, 0.281] | Reported: 1,934 against 209; 0.161 against 0.00003 | 1,734; 0.071 against 0.00001 |
| **B3.** C2 makes no turn | **Pass,** though the unwrapped phase went +12.7 rad, two turns the other way | **Fail:** a turn at lag 26, ρ_obs 0.21 | **Pass** (+12.2 rad) | **Pass** (−0.46 rad) |
| **B4.** Detailed-balance violation, C1 / C2 / C3 | 0.027 / 0.0018 / 0.028 | 0.016 / 0.0018 / 0.0078 | 0.010 / 0.0013 / 0.013 | 0.011 / 0.0013 / 0.013 |

**Sanity.** In the β = 20 twins without a trigger, total M activity was 0 in C1, 0 in C2 and 2,930 in C3. **Qualified by T9 (§6.5, C7).** The twins were stepped without the clock, before the blank in "moments (of ____)" was filled at 12:52. Under P-Mom a twin with nothing lit has no moments, so its activity belongs to the stepping, not to the law. [R] Then what the trigger adds over its twin is simply what the run did, which removes A4's undefined cases (the bridge session's reading). No noisy run at β = 20 was identical to the deterministic one (the review had predicted about 0.0003). The zero-noise reference agrees with the 11:13 run (cell lean −1.000 cells per moment, quadrant lean −11.26°, ρ_obs 0.9997 against ρ_fit 0.020, C2's rotation exactly 0).

**What failed, and why [after the run].**
- **A4.** Load sustains the wave and also multiplies it. At β = 20: still firing through most of the late window 7.0% (C1) against 57.5% (C3); late firings per moment 0.42 against 0.71; early 1.0 against 1.6; runs averaging more than one front 0% against 29.5%. Extra early fronts inflate the share's denominator. [R] In seed 0 (C3, β = 20) the counter fires ahead, a second front lights at cell 11 at moment 48, and two fronts run six cells apart to the end. At β = 10 load makes everything noisy (twins 270 against triggered 273 movement firings; late activity 0.17 against 0.18). A triggered unloaded surge at β = 10 leaves the field quieter later than no trigger (35 against 72 late firings): [R] fatigue after a surge, version 8's lull.
- **B1's band** assumed a 50/50 null; the half-cell offset biases it toward "against".
- **B3's undirected check** had no guard against unwrapping through near-zero correlation (|C(τ)| fell to 0.04–0.06 at lags 6–7 and 19–21).
- **B2 at b = 12:** passed by its rule, but the sign was set by a quantization residue.
- **F2 under noise** broke at β = 6 and 4 (0.16 and 0), which was not expected.

None of these was changed after the run.

### 9.5 The noisy field law, run 2 (NOISY-FIELD-SIMULATION-PLAN-2, run 13:00–13:36, 4,800 runs, fresh seeds 1000–1199)

Plan sha256 85651e57…. Three measurement fixes: persistence as survival of the trigger's own lineage (RMST); trigger placed uniformly over the outer cells; a turn counts only if direction is shown first.

| # | β = 20 | β = 10 | β = 6 | β = 4 |
|---|---|---|---|---|
| **S1.** RMST(C3) − RMST(C1) | **Fail, the wrong way.** C1 178.1, C3 120.1; −58.0, [−77.2, −39.6] | Reported: 80.0 against 17.9 (−62.1) | 16.5 against 5.7 | 4.6 against 2.2 |
| S1: lineages alive at 300 (C1 / C3) | 0.5% / 34% | 1% / 0% | 0 / 0 | 0 / 0 |
| S1: time to quiet, trigger runs (twins) | C1 189 (11); C3 232 (11) | C1 127 (30); C3 97 (100) | 77 (83); 88 (88) | 197 (203); 275 (275) |
| **S2a.** Undirected null symmetric | **Fail.** Quadrant +0.155 [0.03, 0.28]; dominant +0.065 [−0.045, 0.18] | **Fail.** +0.17 [0.04, 0.295]; +0.14 [0.025, 0.25] | **Pass.** +0.01; −0.03 | **Pass.** −0.11; +0.07 |
| **S2b.** Minimum episode length | **25** | **100** | **50** | **50** |
| **S3a.** Undirected law has no guarded turn | **Pass:** arg C(1) −1.1° [−2.7, 0.6] | **Fail:** −2.07° [−3.38, −0.73]; turn at lag 26, ρ_obs 0.21 | **Pass** | **Pass** |
| **S3b.** C3's turn lives in the field's memory | **Pass, loop order.** τ = 24; 0.869 against 0.0089, [0.835, 0.884]; G² 3,256 against 168 | **Pass, loop order.** τ = 24; 0.304 against 0.0002, [0.181, 0.339]; G² 1,494 against 203 | Reported: 0.161 against 0.00005, [0.139, 0.185] | 0.067 against 0.00001, [0.057, 0.078] |
| S3, reported: C1 | 0.943 against 0.017, [0.921, 0.930] | 0.700 against 0.010 | 0.155 against 0.0001 | 0.063 against 0.0001 |

**Sanity.** Placements over seeds 1000–1199: cell 21 45 times, 22 31, 23 24, 0 39, 1 38, 2 23 (recorded before the run). The trigger cell fired at moment 11 in every β = 20 run; at higher noise C3's trigger fired in 0.895 (β = 10), 0.595 (β = 6) and 0.455 (β = 4) of runs. Twins at β = 20: 0 in C1 and C2, 2,008 in C3. **Qualified by T9** as in §9.4: under P-Mom an untriggered twin has no moments. "Time to quiet" (S1's row) counts dark moments too.

**What failed, and why [after the run].**
- **S1.** In 59 of 200 loaded runs a second front formed; there the trigger's lineage lived 34 moments on average. In the other 141 it lived 156, and 67 of them (48%) lasted the whole run; unloaded, 1 of 200 did. So load keeps a lone front alive, but a second front cuts the original short. [R] Likely by meeting the newcomer's backward excursions or tired cells; not verified. "More persistence under load" is true of the episode (+42.5 moments, [29.5, 54.9]) and false of the trigger's own front.
- **S2a.** Weighting the six placements equally leaves +0.18 [0.06, 0.30] at β = 20. Direct test on fresh seeds (§8.4 table): mirror pairs cancel, so the proposition holds; the failure is a sampling outcome from per-placement biases of about ±0.22, with small groups about two standard errors off (cell 2 read +0.17 on 23 runs, expected −0.22). β = 20 and 10 failed together because the same seeds give the same random numbers at every level. **Design lesson:** compute the null per placement, or use mirror pairs.
- **S3a at β = 10.** The same biased null sample produced a small significant rotation; weighting placements equally gives −2.16° [−3.46, −0.77]. The guard cannot protect against a biased null sample.
- **Run time** was underestimated: 36 minutes, not 13.

**Where the three fixes stand.** Fix 1 (survival) done, and shows front and episode differ. Fix 2 (symmetric null) proved and confirmed on 1,200 fresh runs; as run, the check failed for a design reason. Fix 3 (guarded turn) works, given an unbiased null.

### 9.6 Persuadability checks (LAW-AS-NETWORK §8)

The two declared persistence checks are in §6.6. In summary of failures:
- **13:56 order:** sustaining failed for slow closing; fast closing cut fronts short (as declared, against the hypothesis).
- **Close-then-open, additive excitation (14:13, the record):** fast closing passed both suppression and sustaining; **slow closing failed both.**
- **The law since 15:56 (close-then-open, multiplicative excitation):** both rates passed both (`check_pi_persistence_3.py`, §6.6).
- **Perception under the law:** PP4 and PP7 fail as written (§6.7). The compass encoder on calendar windows placed 87.5% of channels against a declared 90% (CE7b, §7.7).

### 9.7 What simulations have and have not shown, overall

- **Shown [N]:** waves of activation turn the loop in loop order from the chiral term only, at every noise level tested; the deterministic law is the β → ∞ end; the turn lives in the field's memory; persuadability gates exchange and the record crosses a thin unpersuadable gap; under the law's multiplicative excitation, at both declared rates, cascades are suppressed and the trigger's front sustained (under the additive form of 14:13, only at fast rates); the closed-form encoder places shuffled channels of the law and reads the loop's direction from two anchors.
- **Not shown:** "more persistence under load" for the trigger's own front (F3, A4, S1 all failed); a symmetric null from random placement in 200 runs (S2a); a phase family that can turn the loop (P2).
- **Nothing here is about reality.** These runs test the law's consistency and the measurement design.

---

## 10. Open premises and what is not settled

**For him to rule.**
1. **The cone's cross-section (D-5).** R1(b, c), R4(a, c), R9, Theorem C(b) and the minimal law's L1, L4 use the round section. R2, R3, R4(b), R5, R6, R7 and Theorem C(a) hold for any section.
2. **P-Sig′** as the model's premise (proved necessary if the cycle is a turn; adoption his).
3. **P-S:** whether cells learn the order only from other cells.
4. **P-Dom:** the domain; only the funnel gives Q12.
5. **What sets the loop's direction:** a chiral term (as run), or the enclosed total acting through phase.
6. **How the order's content acts on reality:** as a charge (Gauss, R8; both families) or as enclosed flux (P-CS; phase only).
7. **The measurement rulings of §8.1:** the axiom of a case, the cell unit and identity, the unit of content, the stance sign.
8. **What the field E is in the model's terms, and what ρ counts** (R8).
9. **Whether an unpersuadable cell's firings register in the order** (premise Reg; information about the factspace is zero either way).
- **(20:13) The cone field's choices:** whether cells move by §5.13's level motion at all (W-050 keeps the theory silent on motion), and what each window link carries. The code gives every link the law's (w_f, w_b), an agent's choice.
- [R] **Agent's reading of Ruling 1 (18:08), not ruled:** the calendar relaxation is added to the relaxation inside moments rather than replacing it (§5.8).
- **Still agent choices after 18:08** (from `notes/refutation-20261109/ASSUMPTIONS.md`): the fixed population of cells, binary firing with refractoriness, the form of fatigue, the retarded read at one cell per moment, the product gate, and every declared value. The nearest-neighbour ring, one value per constant, and the counter as the only answering pole are now his defaults or options (Rulings 2 to 4).
10. **Q2, Q4, Q5, Q7, Q8** of the earlier question list stand open (DECISIONS 08:46–08:47 recorded no choice for Q2 to Q4; Q5 to Q8 not asked).

**For data, through the ml-pipeline gates.**
- Every parameter: β (as products, N3), χ, G, κ_E, κ_K, φ, τ_F; since 18:08 also κ_MK, per-sector θ, G and π₀, and any longer link.
- The calendar relaxation constants τ_F^cal and λ^cal (declared 18:08 as the numbers of τ_F and the slow λ, not fitted). They set how fast a quiet system recovers (§6.8).
- The clock's constants and kind. Declared at 15:00 (κ = 0.25, S_max = 6, Poisson), not fitted; data may revise them. They decide the calendar coherence (C4).
- The π-law constants (π₀, α, γ, λ, κ_π), which decide the trade between suppressing cascades and keeping the front.
- The perception constants (r_c, λ₁, π̂₀, ρ).
- The encoder's two anchors, not opposite (N5, T8), if the direction is to be learned.
- Whether surges fade without load; whether activation runs round the compass from wherever a trigger lands (W4's turning test); which way activation travels along depth.
- H-M, on held-out episodes with triggers declared in advance; imitation against copied units by a rewiring or lineage test.

**For a test, not a ruling.**
- **Phase.** Only designed experiments can decide it (Sorkin's three channels; a response periodic in the enclosed total). Archival data cannot.

**Not proved.**
- Information preservation in reality's rules (R5's "inevitable", R6(a)).
- That χ > 0 gives flow in loop order in the full law (checked case by case; the converse is proved).
- The general coherence bound (a conjecture, exact for uniform rings; it applies only under a continuous clock).
- A co-moving PCCA+ decomposition of the travelling meld. Its premise is proved (T5); what is left is the size of the state.
- Why fast closing cut stray firings by a fifth under the additive form (T3 leaves it unexplained).
- That under the law a cone-tested zealot's trust falls below 0.01 within the records tested (PP7 fails as written).
- Joint concavity in θ and the π-law constants (not guaranteed).
- That under Ruling 1 a longer quiet gap always gives a larger repeat response (a gate left above its baseline closes as it relaxes).
- That the symmetric law keeps any lone front at the declared constants (at κ_MK = κ_K = 0.5 the poles relight each other, §6.8).
- Stability of moving self-trapped clusters in the phase family (numerics only).
- For the superseded minimal law, exit for 0 < m < 1.

**Not built.**
- The likelihood and the particle filter over longer links, and with the calendar step between windows (§6.8). Since 19:27 they carry the cross term and quadrant baselines (§7.2, §7.5).
- A declared quadrant-score check of the symmetric law at thousands of particles (at 128, check 4's Q2 failed; §7.5).
- Perception over longer links.
- The number of moments per window as a hidden quantity of the quadrant filter (T6), and perception in the filter.
- The encoder's delay ruler (E7) in this folder's code.
- An open-system form of the phase family.
- The funnel, and depth as a second dimension.
- A qualified instrument for any coordinate or for activation; a way to infer a cell's setpoint from data; a measure of staleness.
- Whether facts keep a probability layer of their own beside the activation field.

---

## 11. Test index

All tests are Python standard library unit tests in `notes/model-update-20261109/py/`. Counts and pass status are as the sources report them. There are 175 tests in all: 138 to 17:07, 21 in `test_rulings_1808.py` (below) on Billy's rulings of 18:08, 7 on his order of 19:27 (KI9 to KI12, QI10 to QI12), and 9 in `test_cone_3d_law.py` on his order of 20:13. The 138 were:
- 68 by plan 2;
- then 20 in LAW-AS-NETWORK §§1–3, 7 in §8, 10 in §9 and 6 for §7.5;
- then 27 on Billy's order of about 15:56: 8 in `test_endogenous_pi.py`, 4 in `test_perception.py`, 3 in `test_quadrant_inference.py`, 4 in `test_clock_gate.py`, and 8 in the new `test_compass_spectral.py`. One of the 8 is a declared, failed expectation, kept as such.

All 138 were rerun together before this document was closed (§11's last line).

**Pinned after 18:08 (agent-written).** Under the 18:08 defaults, 20 of the 138 fail (§6.8). Each now passes the law of before explicitly and says so in its module's docstring:
- `calendar_relax=False` in CG1;
- `symmetric_poles=False` in the 19 others: CG3, CG8, CE6, EP3 to EP6, PX2, PX7, PP5, PP7 to PP9, PP11, PP12, PP13's stray and lone-front parts, PU1, PU6 and QI9.

No assertion was changed. With both flags restored to the law of before (a wrapper flipping only the two defaults), all 138 passed unchanged before any pin was written. That shows the rebuilt code reproduces the law of before exactly.

**Pinned after 19:27 (agent-written).** The likelihood and the filter became symmetric by default. Four tests score records of the law before 18:08 with them, so those calls now pass `symmetric_poles=False`: KI1, KI4, QI3 and EP6. So does `reproduce_quadrant_score_3_head.py`. In the bridge, T6's `decisions_pi` does the same. No assertion was changed.

### `test_thread_theorems.py` (16): R1, R2, R4, R5, R6, R7

| Test | Checks |
|---|---|
| `test_R1_no_outside_point_is_comparable_with_A` | R1(a) |
| `test_R1_interval_is_imaginary_inside_real_outside_zero_on_the_surface` | R1(b) |
| `test_R1_each_inside_level_is_an_outside_level_at_imaginary_radius` | R1(c) |
| `test_R2_the_closed_inside_is_a_future_set_under_every_norm` | R2(a), round, square, diamond |
| `test_R2_no_point_of_the_closed_inside_has_an_outside_point_downstream` | R2(a), 20,000 pairs per norm |
| `test_R2_every_point_below_A_has_outside_points_upstream` | R2(b) witness |
| `test_R4_outside_is_never_balanced_and_its_levels_miss_the_axis` | R4(b), (c) |
| `test_R4_both_sides_approach_the_surface_and_never_reach_it` | R4(a) |
| `test_R5_counterexample_irregular_behaviour_inside_one_source_cone` | R5(d): rule 30 against rule 90 |
| `test_R5_counterexample_dissipative_rules_destroy_information` | R5(c), and the bijection for R5(b) |
| `test_R6_the_inside_never_forgets_and_the_outside_does` | R6(a), (b) |
| `test_R2_R5_a_change_spacelike_to_A_enters_the_inside` | R6(c) |
| `test_R7_output_never_carries_more_than_the_state_took_in` | R7(a), 3,000 chains |
| `test_R7_an_unpersuadable_cell_is_noise_however_loud` | R7(a) |
| `test_R7_amplitude_does_not_change_information` | R7(b) |
| `test_R7_a_receiver_that_takes_the_sender_as_unpersuadable_does_not_update` | R7(d) |

### `test_divergence.py` (5): R8

| Test | Checks |
|---|---|
| `test_R8a_every_loop_in_reality_reads_the_orders_total_exactly` | R8(a), to 6 places |
| `test_R8a_the_total_is_the_leading_term_and_the_lean_comes_next` | R8(a) far field, remainder ~1/R³ |
| `test_R8a_discrete_divergence_theorem_is_exact` | R8(a), discrete |
| `test_R8c_motion_inside_the_order_never_changes_any_flux_read_in_reality` | R8(c), Maxwell 2+1, 9 places |
| `test_R8d_motion_inside_the_order_is_invisible_everywhere_in_reality` | R8(d), bit-for-bit; front at one cell per step |

### `test_triangulation.py` (8): R9

| Test | Checks |
|---|---|
| `test_R9a_the_setpoint_is_on_the_cone_and_joined_to_the_cell_by_light` | R9(a) |
| `test_R9b_the_setpoint_is_the_first_point_of_the_order_the_cell_can_reach` | R9 definition (ii), 720 directions |
| `test_R9c_four_times_the_triangles_area_is_the_separation_squared` | R9(c) |
| `test_R9c_pythagoras_on_both_sides` | R9(c) |
| `test_R9c_the_area_does_not_depend_on_the_frame` | R9(c), boosts |
| `test_R9d_on_a_level_of_reality_gap_times_setpoint_depth_is_constant` | R9(d) |
| `test_R9e_the_cell_and_its_mirror_share_the_setpoint_and_the_triangle` | R9(e) |
| `test_R9f_the_window_closes_onto_the_setpoint_as_the_cell_nears_the_cone` | R9(f) |

### `test_reach_across_compass.py` (3): Theorem C

| Test | Checks |
|---|---|
| `test_T1_round_nothing_downstream_in_reality_is_a_quarter_turn_or_more_away` | Theorem C(b); widest 74.9° |
| `test_T2_any_section_nothing_downstream_in_reality_lies_in_the_opposite_direction` | Theorem C(a), round and square |
| `test_T3_square_section_the_quarter_turn_bound_is_specific_to_the_round_cone` | (b) needs the round cone; 110.9° |

### `test_minimal_law.py` (10): the superseded minimal law

| Test | Checks |
|---|---|
| `test_M1_a_cell_that_keeps_its_upkeep_holds_its_level_and_its_gap_shrinks_as_exp_minus_tau_over_sigma` | L1 |
| `test_M2_a_cell_whose_upkeep_stops_leaves_reality_and_its_content_is_registered` | L2 |
| `test_M3_worldlines_stay_timelike_and_the_order_only_gains` | L3, L5 |
| `test_M4_deposits_land_on_the_setpoint_by_light` | L5 |
| `test_M5_no_signal_reaches_a_cell_before_its_cause_is_upstream_of_it` | L3 |
| `test_M6_persuasion_needs_both_cells_persuadable` | L6 |
| `test_M7_cells_whose_windows_miss_each_other_cannot_persuade` | L6 |
| `test_M8_an_event_reaches_a_hovering_cell_iff_its_direction_is_inside_the_events_window` | L4, 400 events |
| `test_M9_salience_rises_only_when_a_deposit_becomes_upstream` | computed-activation rival |
| `test_M10_steady_cells_30_degrees_apart_cannot_relay_a_signal_two_hops_after_depth_0_6` | the one-hop failure (added after the run) |

### `test_field_law.py` (5): the field law's invariants

| Test | Checks |
|---|---|
| `test_FC1_activity_spreads_at_most_one_cell_per_moment` | the cone, family C |
| `test_FC2_no_activity_without_a_trigger_below_threshold` | sanity |
| `test_FC3_the_order_only_gains` | R8(b) in the law |
| `test_FO1_a_deposit_is_read_only_after_its_distance_in_moments` | the retarded read |
| `test_FP1_norm_is_kept_and_nothing_leaves_the_light_cone` | family P |

### `test_motion_integration.py` (21): the motion machinery

| Test | Checks |
|---|---|
| `test_MI1_every_chain_splits_into_a_reversible_gradient_part_and_a_circulating_part` | M1 |
| `test_MI2_relative_entropy_to_the_resting_state_never_rises_even_with_circulation` | M2 |
| `test_MI3_the_compass_harmonics_are_the_eigenvectors_and_rotation_needs_circulation` | M3 |
| `test_MI4_coherence_bound_four_parts_against_twenty_four_cells_and_where_it_does_not_bind` | coherence bound |
| `test_MI4b_in_discrete_moments_the_bound_does_not_bind_even_with_finite_driving` | 14.9 rad per e-fold |
| `test_MI5_clusters_are_the_sign_pattern_of_the_slowest_eigenvector` | PCCA+ |
| `test_MI6_nearest_neighbour_noise_keeps_a_strict_cone_and_diffuses_inside_it` | M4 |
| `test_MI7_continuous_time_jumps_leak_out_of_any_cone` | M5 |
| `test_MI8_persistent_heading_keeps_the_cone_is_ballistic_then_diffusive_and_carries_direction` | M6 |
| `test_MI9_position_alone_is_not_markov_heading_is_part_of_the_state` | Markov order, G² |
| `test_MI10_the_phase_walk_decohered_is_the_persistent_walk` | family P read every moment |
| `test_MI11_rotation_invariance_makes_the_compass_harmonics_label_every_eigenvector` | Bloch on the ring |
| `test_MI12_symmetric_coupling_is_a_gradient_system_and_chiral_coupling_circulates_in_loop_order` | Proposition 3, one at a time |
| `test_MI12b_the_same_holds_when_every_cell_updates_at_once_as_in_the_field_law` | Proposition 3, all at once |
| `test_MI13_excitability_breaks_detailed_balance_without_giving_a_direction` | excitability |
| `test_MI14_no_noise_is_the_field_law_exactly` | Proposition 1, β = None |
| `test_MI15_large_beta_reproduces_the_field_law_with_a_proved_error_bound` | Proposition 1 |
| `test_MI16_finite_beta_is_genuinely_noisy_and_ignites_without_a_trigger` | ignition |
| `test_MI17_the_lean_correlation_reads_the_loop_direction_from_a_noisy_record` | direction from a record |
| `test_MI18_the_declared_quadrants_are_mirror_symmetric_about_the_half_cell` | Fix-2 proposition |
| `test_MI19_the_undirected_law_commutes_with_the_mirror` | Fix-2 proposition |

### `test_kinetic_ising.py` (12): the network

| Test | Checks |
|---|---|
| `test_KI1_features_from_the_record_reproduce_the_laws_own_margins` | N2 features |
| `test_KI2_the_gradient_is_exact` | N2 gradient |
| `test_KI3_the_log_likelihood_is_concave_in_the_natural_parameters` | N2 concavity |
| `test_KI4_the_score_has_mean_zero_at_the_truth_and_not_elsewhere` | N2 score |
| `test_KI5_only_the_natural_parameters_are_identifiable` | N3 |
| `test_KI6_the_quadrant_coding_is_a_rank_four_projection` | N4(a) |
| `test_KI7_the_quadrant_lean_is_the_compass_harmonic_plus_its_aliases` | N4(b) |
| `test_KI8_rotation_and_reflection_leave_the_likelihood_unchanged` | N5 |
| KI9 (19:27 order) | the 18:08 features reproduce the law's margins: shared and separate κ_MK, quadrant baselines, endogenous π |
| KI10 | the law before 18:08 exactly; only feature 4 of movement decisions moves; a counter trigger |
| KI11 | on 60 symmetric records the score is zero at the truth, and β·w_K and β·κ_K point back |
| KI12 | quadrant baselines: score zero at the truth on 40 records, concave, the output baseline points back |

### `test_persuadability.py` (7): persuadability in the coupling

| Test | Checks |
|---|---|
| `test_PU1_full_persuadability_is_the_law_already_run` | π ≡ 1 limit |
| `test_PU2_an_unpersuadable_cell_takes_up_nothing_and_passes_nothing_on` | P1 |
| `test_PU3_what_a_link_can_carry_is_bounded_by_both_ends_persuadability` | P2 |
| `test_PU4_symmetric_exchange_is_anonymous_and_the_chiral_part_labels_only_the_side` | P3 |
| `test_PU5_a_persuadable_patch_melds_into_one_slow_metastable_unit` | P4 |
| `test_PU6_persuasion_stops_at_an_unpersuadable_gap_and_the_record_crosses_a_thin_one` | P6 |
| `test_PU7_rotation_grows_with_persuadability_and_vanishes_without_it` | P5 |

### `test_clock_gate.py` (9): the clock, and reading calendar windows

| Test | Checks |
|---|---|
| `test_CG1_with_only_unpersuadable_activity_no_moment_ticks_and_nothing_decays` | C1 |
| `test_CG2_a_persuasive_event_starts_the_clock_and_the_clock_stops_when_persuasion_stops` | C2 |
| `test_CG3_the_calendar_cone_is_S_max_cells_per_window` | C3 |
| `test_CG4_a_poisson_clock_makes_the_calendar_law_continuous_and_the_bound_returns` | C4 |
| `test_CG5_the_gate_is_a_selective_state_space_step` | C5 |
| `test_CG6_a_dark_ring_ticks_no_moment_and_fires_nothing_while_stepping_it_does` | C7 (T9, A1) |
| `test_CG7_given_the_clock_the_law_never_fires_a_forbidden_firing_and_a_refractory_free_ring_does` | C9 (A5) |
| `test_CG8_the_longest_lit_arc_reads_the_moments_of_a_window_at_zero_noise` | C8 (A3) |
| `test_CG9_window_synergy_is_capped_by_how_often_the_two_inputs_coincide` | C10 (A6) |

### `test_endogenous_pi.py` (15): endogenous persuadability, both orders and both excitation forms

| Test | Checks |
|---|---|
| `test_EP1_persuadability_stays_in_the_cone` | π-E1 |
| `test_EP2_persuadability_stays_between_0_and_1` | π-E1 |
| `test_EP3_with_the_gates_held_open_it_is_the_law_already_run` | π-E1; gates-open limit |
| `test_EP4_the_front_carries_a_high_persuadability_envelope_and_leaves_a_low_wake` | π-E2 |
| `test_EP5_with_noise_the_patch_still_travels_and_relays_are_reliable_inside_it` | π-E2 |
| `test_EP6_features_from_the_record_reproduce_the_laws_margins` | π-E4 |
| `test_EP7_concave_in_the_weights_and_exact_gradients_in_the_persuadability_law` | π-E4 (now including the law) |
| PX1 `…a_cell_reads_its_own_firing_at_once…` | T1: additive opens the stray cell to 0.4814; the law leaves it at π₀ |
| PX2 `…relays_under_the_sum_and_not_under_the_law` | T2, T4.2 |
| PX3 `…the_relay_threshold_of_the_law_is_where_the_formula_puts_it` | T4.2, loads 0.30–0.60 |
| PX4 `…the_resting_gate_has_a_closed_form…` | T3 |
| PX5 `…a_quiet_cell_goes_back_to_baseline_whatever_it_reads` | T4.1, exact under noise |
| PX6 `…with_kappa_pi_zero_the_two_forms_are_one_law` | T4.3 |
| PX7 `…the_triggers_front_runs_the_whole_record_and_the_default_is_the_law` | T4.5; default |
| PX8 `…the_co_moving_chain_is_time_homogeneous` | T5 |

### `test_perception.py` (14): perceived persuadability (§5.12, §6.7)

| Test | Checks |
|---|---|
| PP1 | R7 (d): a sender perceived as unpersuadable is not used |
| PP2 | R7 (a): actual persuadability still bounds what the sender carries |
| PP3 | The estimator converges to the true gate when replies are observed |
| PP4 | A receiver that can test the zealot shuts it off (on the record law; fails under the law, §6.7) |
| PP5 | The blind spot: a receiver driven by its sender can never test it |
| PP6 | Perception is a function of the record; replay reproduces every margin |
| PP7 | The receiver in a zealot's path cuts it off through the record's evidence (15:00 perception, on the record law; fails under the law, §6.7) |
| PP8 | Genuine neighbours keep high perception in a chiral wave |
| PP9 | Perception's evidence stays in the cone |
| PP10 | The Bayes decision converges: to 0 for an unresponsive sender, to 1 for a responsive one |
| PP11 | T7: the record link passes a stray firing at every load |
| PP12 | With the sender's gate kept and the law, a stray firing is not passed on |
| PP13 | Trust 1 is the plain law; a distrusted link takes nothing through it |
| PP14 | R7 (a) under the law: an unpersuadable sender passes nothing to either neighbour |

### `test_quadrant_inference.py` (12): hidden-state inference for quadrant records (§7.5)

| Test | Checks |
|---|---|
| QI1 | The conditional draw is exactly the law given the count |
| QI2 | With every cell observed alone, the filter is the exact likelihood and score |
| QI3 | A quadrant record is more likely than any one cell history behind it |
| QI4 | A near-certain cell keeps its true chance of staying dark (no float cancellation) |
| QI5 | The inclusion probabilities given a count are exact |
| QI6 | Fixed-lag smoothing is exact when every cell is observed |
| QI7 | With endogenous π and every cell observed alone, the filter is the exact likelihood and score |
| QI8 | With the gates held open, the endogenous option is the plain filter exactly |
| QI9 | With one hidden pair, the endogenous filter is unbiased against the exact likelihood |
| QI10 (19:27 order) | With every cell observed alone, the 18:08 filter is the exact likelihood and score in five layouts |
| QI11 | On quadrant records of the symmetric law no particle dies, at the truth or away from it |
| QI12 | The layout is checked; `symmetric_poles=False` is the filter of before |

### `test_rulings_1808.py` (21): Billy's rulings of 18:08 (§5, §6.8)

| Test | Checks |
|---|---|
| TT1 | Ruling 1: a quiet gap ticks no moment and freezes activity, refractory counts, the order, its reads and the history; fatigue and gates relax by the declared factors exactly (400 windows) |
| TT2 | `calendar_relax=False` freezes fatigue and gates too: the clock of before |
| TT3 | dt windows at once equal dt single windows |
| TT4 | stepped without the clock, nothing relaxes by calendar |
| TT5 | three sweep-1 runs left closed by the clock of before draw at least 70% on the repeat after 400 quiet windows at k₀ = 0 (under 10% without) |
| SP1 | a counter-triggered episode lights the movement only with symmetric poles |
| SP2 | E4 symmetric: the untriggered pole never fires first (β = ∞, G < θ) |
| SP3 | κ_E = 0: the poles are exchangeable, firing for firing |
| SP4 | κ_MK defaults; `symmetric_poles=False` is `StochasticThresholdField` firing for firing |
| SP5 | the margin carries π_i·κ_MK·n_K exactly |
| SP6 | events name their species through the clock |
| SP7 | the cone is kept with symmetric poles |
| HC1 | scalar, four equal and N equal values are one law |
| HC2 | four values spread over E, S, I, O; wrong lengths refused |
| HC3 | a high-threshold sector stays dark and stops the front (all three field classes); margins use each cell's θ_i, G_i |
| HC4 | each cell rests at its own π₀,i, by moments and by calendar |
| HC5 | load in one sector fires only there first |
| CP1 | the default links are the ring of before, firing for firing |
| CP2 | a link (6, 1.5, 0) carries activation 6 cells in one moment |
| CP3 | the cone of exchange is the longest link |
| CP4 | long links are gated by both ends and counted in uptake; bad offsets refused |

### `test_cone_3d_law.py` (9): the cells placed in the cone (§5.13, §6.9)

| Test | Checks |
|---|---|
| CD1 | the dictionary: σ, area, gap, setpoint depth, window, Obelisk's (h, d), segA, the level, interior share |
| CD2 | `WedgesApart` is the negation of window overlap, and symmetric |
| CD3 | the tent drawing's gaps add for cells whose windows miss (`unionGap_union`), and do not when they overlap |
| C3D1 | uniform windows in (π/24, π/12] with η_g = 0 give the ring of before bit for bit, stepped and under the clock |
| C3D2 | wide windows link five cells each way and carry the trigger across five cells in one moment |
| C3D3 | level motion keeps σ and θ; gaps close exactly as declared; windows and links only narrow |
| C3D4 | quiet windows leave the geometry bitwise unchanged while fatigue and gates relax |
| C3D5 | the positive-gap barrier; no motion without uptake; an unpersuadable cell never moves |
| C3D6 | the clock of before freezes everything; a counter-led episode moves cells as a movement-led one does |

### `test_compass_spectral.py` (8, one expected failure): the two-anchor encoder (§7.7)

| Test | Checks |
|---|---|
| CE1 | E3: the coupling's spectrum is the ellipse |
| CE2 | E3–E5: two anchors place every channel and read the direction; circulation 2n·w_K |
| CE3 | E4, T8: opposite anchors leave the direction unfixed |
| CE4 | T8 on N2 with endogenous π |
| CE5 | E8: a single front's predictor is the shift |
| CE6 | E8 [N]: records of the law place shuffled channels with no fit |
| CE7 | E10 [N]: calendar windows keep the direction |
| CE7b | E10: at least 90% placed on windows. Declared and failed (0.875); marked as an expected failure |

### Declared checks and runners (run once each)

| File | What it is | Output |
|---|---|---|
| `py/sim_check.py` | minimal-law simulation (§9.1) | `sim-run/` |
| `py/field_sim.py` | field-law simulation (§9.2) | `field-run/` |
| `py/noise_sim.py` | noisy run 1 (§9.4) | `noise-run/`, `noise-run.log` |
| `py/noise_sim2.py` | noisy run 2 (§9.5) | `noise-run-2/`, `noise-run-2.log` |
| `py/check_pi_persistence.py` (sha256 dc6ab2fb…) | 13:56 persistence check | `pi-persistence.json` |
| `py/check_pi_persistence_2.py` (sha256 fe39ea0e…) | close-then-open persistence check (π-E3) | `pi-persistence-2.json`, `.log` |
| `py/check_pi_persistence_3.py` (sha256 c75a8521…) | the persistence check on the law since 15:56, multiplicative excitation (§6.6) | `pi-persistence-3.json`, `.log` |
| `py/check_quadrant_score.py` (sha256 4dadda0f…) | the hidden-state score from quadrant records (§7.5) | `quadrant-score.json`, `.log` (the first attempt's crash: `quadrant-score-crashed.log`) |
| `py/check_quadrant_score_2.py` (sha256 e8bd120c…) | the quadrant score after the 15:00 fixes: three filters (§7.5) | `quadrant-score-2.json`, `.log` |
| `py/check_quadrant_score_3.py` (sha256 706d7808…) | the quadrant score at 512 particles on 40 fresh records (§7.5) | `quadrant-score-3.json`, `.log` |
| `py/reproduce_pi_persistence_1356.py` | the 13:56 persistence check under the explicit old order and additive form (rerun after 15:56): 600 of 600 runs match | `reproduce-pi-persistence-1356.log` |
| `py/reproduce_pi_persistence_1414.py` | the 14:14 persistence check under the explicit additive form: 600 of 600 runs match | `reproduce-pi-persistence-1414.log` |
| `py/reproduce_quadrant_score_3_head.py` | the π = 1 filter unchanged by the endogenous option: three records of the 512-particle check, bit for bit | `reproduce-quadrant-score-3-head.log` |
| `py/reproduce_pi_persistence_1356.py`, `_1414.py` (pinned 18:08), `_1612.py` (new) | the three persistence checks, with `symmetric_poles=False` passed after the 18:08 rulings (the checksummed check files themselves were not edited, so run directly they now run the 18:08 law) | `reproduce-pi-persistence-1356-pinned.log`, `-1414-pinned.log`, `-1612.log` |
| `diag_symmetric_poles.py` | [after the rulings, diagnostic] one triggered episode under the law before and after Ruling 2, and at lesser κ_MK (§6.8) | `diag-symmetric-poles.log` |
| `py/check_quadrant_score_4.py` (sha256 3999add9…) | the quadrant filter under the 18:08 law, two record sets (§7.5): Q0 passed, Q2 failed | `quadrant-score-4.json`, `.log` |
| `diag_quadrant_score_4_particles.py` | [after the check, diagnostic] check 4's bias at 128, 512 and 2,048 particles (§7.5) | `diag-quadrant-score-4-particles.log` |
| `py/reproduce_quadrant_score_3_head.py` (pinned 19:32) | the filter of before, after the 19:27 order: three records identical bit for bit | `reproduce-quadrant-score-3-head-pinned.log` |
| `diag_particles.py` | [after the check, diagnostic] the quadrant score's bias at 128 against 512 particles | `diag-particles.json`, `.log` |
| `diag_meld_under_law.py`, `diag_perception_under_law.py`, `diag_perception_longer.py`, `diag_filter_endogenous_particles.py`, `diag_compass_windows.py`, `diag_compass_numpy.py` | [after the change, diagnostics] the meld, perception, filter and encoder numbers quoted in §6.6, §6.7, §7.5 and §7.7 | `diag-*.log`, `diag-compass-windows.json` |
| `py/fig_noise.py` | pictures from saved output | `noise-run*/noise-*.png` |

### Wave-pass checks (`wave-pass/code/`, each with its saved output)

- **W1** (5 checks plus one labelled exploration): `check1_lightcone_continuum.py` (strict lattice cone, unitarity, current bound, convergence); `check2_aharonov_bohm_ring.py` and `check2b_persistent_circulation.py` (holonomy, no effect before the wave meets itself, persistent current); `check3_clusters.py` (spreading, kink binding, self-trapping 78% against 3%); `check4_kg_holevo_desitter.py` (Klein–Gordon sign, Holevo bound, π/2 on a de Sitter level); `scan_selftrap.py` (exploration).
- **W2** (8 checks): `check_speed.py`, `check_wave_reduction.py`, `check_reentry_gh.py`, `check_barkley_ring.py`, `check_bump_memory.py`, `check_ab.py`, `check_threshold_contagion.py`, `check_meld.py`.
- **W3** (1 file): `w3_checks.py` (C1 to C7).
- **W4** (4 checks): `check1_likelihood_phase.py`, `check2_hawkes_cone.py`, `check3_compass_waves.py`, `check4_mimetic_threshold.py`.

---

**Run together before this document was closed (2026-11-09, 15:39 CST, after Billy's 15:00 corrections):** all 13 test files, 111 tests, OK in 168 s, with `python3 -E -s -B -m unittest`.

**Run together again (2026-11-09, 17:01–17:07 CST, after the bridge session's results were folded in on Billy's order of about 15:56):** all 14 test files, 138 tests, OK in 352 s (expected failures = 1: CE7b, the declared and failed placement share on calendar windows), with `python3 -E -s -B -m unittest`.

**Run together after Billy's rulings of 18:08 (2026-11-09, 19:17–19:21 CST):** all 15 test files, 159 tests, OK in 232 s (expected failures = 1: CE7b), with `python3 -E -s -B -m unittest discover`. Afterwards only the time stamps in six test files' docstrings were corrected. The bridge session's 65 tests, run with the boyd-jeff environment's Python as its START-HERE says, passed after that correction (81 s).

**Run together after Billy's order of 19:27 (2026-11-09, 19:49–19:53 CST):** all 15 test files, 166 tests, OK in 187 s (expected failures = 1: CE7b), with `python3 -E -s -B -m unittest discover`. The bridge session's 65 tests passed too (48 s).

**Run together after Billy's order of 20:13 (2026-11-09, 20:20–20:28 CST):** all 16 test files, 175 tests, OK in 385 s (expected failures = 1: CE7b), with `python3 -E -s -B -m unittest discover`. The bridge session's 65 tests passed too (80 s).

## 12. Citation index

Only citations the source files report as verified are listed, with the status each source gives. "OpenAlex" means matched in OpenAlex on 2026-11-09 by the source named. Exceptions the sources record are stated. No citation was added for this document. The strand reports W1 to W4 list further sources, with how each was read; only those this document relies on are repeated here.

### Geometry, causality and information (THE-THREAD-PROVED §6; OpenAlex unless noted)

- E. C. Zeeman, "Causality implies the Lorentz group", J. Math. Phys. 5 (1964) 490, doi:10.1063/1.1704140.
- S. W. Hawking, A. R. King, P. J. McCarthy, J. Math. Phys. 17 (1976) 174, doi:10.1063/1.522874.
- D. B. Malament, J. Math. Phys. 18 (1977) 1399, doi:10.1063/1.523436.
- R. Penrose, "Conformal treatment of infinity" (1964), republished in Gen. Rel. Grav., doi:10.1007/s10714-010-1110-5. OpenAlex dates the republication 2010; FORMAL-MODEL gives 2011.
- J. de Boer, S. N. Solodukhin, Nucl. Phys. B 665 (2003) 545, doi:10.1016/s0550-3213(03)00494-2.
- S. Wolfram, Rev. Mod. Phys. 55 (1983) 601, doi:10.1103/revmodphys.55.601; "Random sequence generation by cellular automata", Adv. Appl. Math. 7 (1986) 123, doi:10.1016/0196-8858(86)90028-x.
- N. Margolus, "Physics-like models of computation", Physica D 10 (1984) 81, doi:10.1016/0167-2789(84)90252-5.
- T. Toffoli, N. Margolus, "Invertible cellular automata: a review", Physica D 45 (1990) 229, doi:10.1016/0167-2789(90)90185-r.
- G. A. Hedlund, Math. Systems Theory 3 (1969) 320, doi:10.1007/bf01691062 (background only).
- T. M. Cover, J. A. Thomas, *Elements of Information Theory*, Wiley, doi:10.1002/0471200611.
- C. H. Bennett, "Logical depth and physical complexity": matched only as *uncertain*, to a 1990 Oxford chapter (doi:10.1093/oso/9780198537748.003.0008); year needs checking; no result uses it.
- M. Li, P. Vitányi, *An Introduction to Kolmogorov Complexity and Its Applications* (Springer): *not found in OpenAlex; cited from memory* for the counting bound and symmetry of information.
- B. Czech, L. Lamprou, S. McCandlish, J. Sully, "Integral geometry and holography", JHEP (2015) 175, doi:10.1007/jhep10(2015)175.
- D. Davidson, "Rational Animals", Dialectica 36 (1982), doi:10.1111/j.1746-8361.1982.tb01546.x.
- K. Ludwig, "Triangulation Triangulated" (De Gruyter, 2011; a likely match), doi:10.1515/9783110326833.69.

### The minimal law (MINIMAL-LAW, sources; superseded law)

- W. Rindler, "Kruskal space and the uniformly accelerated frame", Am. J. Phys. 34 (1966) 1174, doi:10.1119/1.1972547. Checked in OpenAlex.
- N. E. Friedkin, E. C. Johnsen, "Social influence and opinions", J. Math. Sociol. 15 (1990) 193, doi:10.1080/0022250x.1990.9990069. Checked in OpenAlex.
- R. Hegselmann, U. Krause, "Opinion dynamics and bounded confidence models, analysis, and simulation", JASSS 5 (2002). OpenAlex match "likely".

### Markov chains, motion and networks (MOTION-INTEGRATION §10: all 26 matched exactly in OpenAlex; the Barato–Seifert quote read from arXiv 1701.05848)

- Kolmogoroff 1936, *Math. Ann.* 112:155.
- Anderson & Goodman 1957, *Ann. Math. Stat.* 28:89.
- Schnakenberg 1976, *Rev. Mod. Phys.* 48:571.
- Battle et al. 2016, *Science* 352:604.
- Martínez, Bisker, Horowitz & Parrondo 2019, *Nat. Commun.* 10:3542.
- Lynn, Cornblath, Papadopoulos, Bertolero & Bassett 2021, *PNAS* 118.
- Da Costa, Friston, Heins & Pavliotis 2021, *Proc. R. Soc. A* 477:20210518.
- Barato & Seifert 2017, *Phys. Rev. E* 95:062409.
- Thomas & Lindner 2014, *Phys. Rev. Lett.* 113:254101.
- Deuflhard & Weber 2005, *Linear Algebra Appl.* 398:161.
- Glauber 1963, *J. Math. Phys.* 4:294.
- Little 1974, *Math. Biosci.* 19:101.
- Peretto 1984, *Biol. Cybern.* 50:51.
- Hopfield 1982, *PNAS* 79:2554.
- Hopfield 1984, *PNAS* 81:3088.
- Cohen & Grossberg 1983, *IEEE Trans. SMC* 13:815.
- Sompolinsky & Kanter 1986, *Phys. Rev. Lett.* 57:2861.
- Kleinfeld 1986, *PNAS* 83:9469.
- Wilson & Cowan 1972, *Biophys. J.* 12:1.
- Greenberg & Hastings 1978, *SIAM J. Appl. Math.* 34:515.
- Fruchart, Hanai, Littlewood & Vitelli 2021, *Nature* 592:363.
- Goldstein 1951, *Q. J. Mech. Appl. Math.* 4:129.
- Kac 1974, *Rocky Mountain J. Math.* 4:497.
- Gaveau, Jacobson, Kac & Schulman 1984, *Phys. Rev. Lett.* 53:419.
- Dudley 1966, *Ark. Mat.* 6:241.
- Dunkel & Hänggi 2009, *Phys. Rep.* 471:1.

### Learning, state-space models and synchrony (LAW-AS-NETWORK §7 and §8.5; matched exactly in OpenAlex)

- Roudi & Hertz 2011, *Phys. Rev. Lett.* 106:048702.
- Zeng, Alava, Aurell, Hertz & Roudi 2013, *Phys. Rev. Lett.* 110:210601.
- Dunn & Roudi 2013, *Phys. Rev. E* 87:022127.
- Hyvärinen 2005, *J. Mach. Learn. Res.* 6:695.
- Besag 1975, *The Statistician* 24:179.
- Andrieu, Doucet & Holenstein 2010, *J. R. Stat. Soc. B* 72:269.
- Dempster, Laird & Rubin 1977, *J. R. Stat. Soc. B* 39:1.
- Gu, Goel & Ré, ICLR 2022 (arXiv 2111.00396).
- Gu & Dao 2023, arXiv 2312.00752.
- Barato & Seifert 2016, *Phys. Rev. X* 6:041053.
- Pecora & Carroll 1998, *Phys. Rev. Lett.* 80:2109.
- Barahona & Pecora 2002, *Phys. Rev. Lett.* 89:054101.
- Williams & Zipser 1989, *Neural Computation* 1:270.
- *Not cited:* Hyvärinen's 2007 extension of score matching to binary data (did not match in OpenAlex).

### Waves, fields and evidence (wave-pass W1 to W4; the strands resolved these live in OpenAlex; SYNTHESIS checked the key ones)

- M. Levin, "Technological Approach to Mind Everywhere", Front. Syst. Neurosci. (2022), doi:10.3389/fnsys.2022.768201. Checked in full text by the coordinating session (wave-pass BRIEF §5).
- P. C. Bressloff, "Spatiotemporal dynamics of continuum neural fields", J. Phys. A 45 (2012) 033001, doi:10.1088/1751-8113/45/3/033001.
- S. Amari, Biol. Cybern. 27 (1977) 77, doi:10.1007/bf00337259.
- H. R. Wilson, J. D. Cowan, Kybernetik 13 (1973) 55, doi:10.1007/bf00288786.
- V. K. Jirsa, H. Haken, Phys. Rev. Lett. 77 (1996) 960, doi:10.1103/physrevlett.77.960.
- K. Zhang, J. Neurosci. 16 (1996) 2112, doi:10.1523/jneurosci.16-06-02112.1996 (chiral, offset kernel).
- N. Wiener, A. Rosenblueth, Arch. Inst. Cardiol. Méx. 16 (1946) 205 (no DOI; OpenAlex W2273697055).
- D. Centola, M. Macy, "Complex contagions and the weakness of long ties", AJS 113 (2007) 702, doi:10.1086/521848.
- S. Morris, "Contagion", Rev. Econ. Stud. 67 (2000) 57, doi:10.1111/1467-937x.00121. *The sources disagree:* W2 found it by DOI (title search failed); SYNTHESIS says it is not indexed and is cited from memory. See Appendix A.
- Y. Aharonov, D. Bohm, Phys. Rev. 115 (1959) 485, doi:10.1103/PhysRev.115.485.
- S. Deser, R. Jackiw, S. Templeton, "Topologically massive gauge theories", Ann. Phys. 140 (1982) 372, doi:10.1016/0003-4916(82)90164-6 (Chern–Simons).
- N. Gisin, "Weinberg's non-linear quantum mechanics and supraluminal communications", Phys. Lett. A 143 (1990) 1, doi:10.1016/0375-9601(90)90786-N.
- J. Polchinski, Phys. Rev. Lett. 66 (1991) 397, doi:10.1103/PhysRevLett.66.397.
- R. D. Sorkin, "Quantum mechanics as quantum measure theory", Mod. Phys. Lett. A 9 (1994) 3119, doi:10.1142/S021773239400294X.
- Z. Wang, T. Solloway, R. M. Shiffrin, J. R. Busemeyer, PNAS 111 (2014) 9431, doi:10.1073/pnas.1407756111 (the QQ equality).
- E. N. Dzhafarov, R. Zhang, J. Kujala, "Is there contextuality in behavioural and social systems?", Phil. Trans. R. Soc. A (2016), doi:10.1098/rsta.2015.0099.
- T. Boyer-Kassem, S. Duchêne, E. Guerci, Math. Soc. Sci. 80 (2016) 33, doi:10.1016/j.mathsocsci.2016.01.001.
- Renou et al. 2021, Nature, doi:10.1038/s41586-021-04160-4.
- I. Farkas, D. Helbing, T. Vicsek, "Mexican waves in an excitable medium", Nature 419 (2002) 131, doi:10.1038/419131a.
- L. Bonnasse-Gahot et al., "Epidemiological modelling of the 2005 French riots: a spreading wave and the role of contagion", Sci. Rep. 8 (2018) 107, doi:10.1038/s41598-017-18093-4.
- J. Chevallier, A. Duarte, E. Löcherbach, G. Ost, Stoch. Proc. Appl. 129 (2019) 1 (OpenAlex dates it 2018), doi:10.1016/j.spa.2018.02.007.
- *Not resolved, cited from memory in W4:* Daley and Vere-Jones, *An Introduction to the Theory of Point Processes*, vol. I.

### Gap junctions, and the bridge session's sources (read 2026-11-09 for LAW-AS-NETWORK §11)

Abstracts read in OpenAlex; the fourth in PubMed, as OpenAlex has no abstract for it.
- D. C. Spray, A. L. Harris, M. V. L. Bennett, "Equilibrium properties of a voltage-dependent junctional conductance", J. Gen. Physiol. 77 (1981) 77, doi:10.1085/jgp.77.1.77.
- X. Lin, M. J. Crye, R. D. Veenstra, "Regulation of connexin43 gap junctional conductance by ventricular action potentials", Circ. Res. 93 (2003) e63, doi:10.1161/01.RES.0000093379.61888.35.
- A. P. Henriquez et al., "Influence of dynamic gap junction resistance on impulse propagation in ventricular myocardium: a computer simulation study", Biophys. J. 81 (2001) 2112, doi:10.1016/S0006-3495(01)75859-6.
- J. S. Haas, B. Zavala, C. E. Landisman, "Activity-dependent long-term depression of electrical synapses", Science 334 (2011) 389, doi:10.1126/science.1207502.
- R. L. T. Goris, J. A. Movshon, E. P. Simoncelli, "Partitioning neuronal variability", Nat. Neurosci. 17 (2014) 858, doi:10.1038/nn.3711.
- M. P. Nawrot et al., "Measurement of variability dynamics in cortical spike trains", J. Neurosci. Methods 169 (2008) 374 (OpenAlex dates it 2007), doi:10.1016/j.jneumeth.2007.10.013.
- X. Jiang, L.-H. Lim, Y. Yao, Y. Ye, "Statistical ranking and combinatorial Hodge theory", Math. Program. 127 (2011) 203 (OpenAlex dates it 2010), doi:10.1007/s10107-010-0419-x. The circulation read of E5.
- A. Jensen, "Markoff chains as an aid in the study of Markoff processes", Scand. Actuar. J. 1953 (sup1) 87, doi:10.1080/03461238.1953.10419459. The usual citation for uniformization, behind C4 and C5. Its abstract describes running Markov chains in place of processes; it does not state the identity.
- *Cited by the bridge session's strand reports and not rechecked here:*
  - Filimonov & Sornette (arXiv 1308.6756);
  - St-Onge et al. (arXiv 2101.07229);
  - Hébert-Dufresne, Scarpino & Young 2020 (doi 10.1038/s41567-020-0791-2);
  - Rao & Teh (arXiv 1208.4818);
  - Kalbfleisch & Lawless 1985 (doi 10.1080/01621459.1985.10478195);
  - Recanati, Kerdreux & d'Aspremont (arXiv 1807.07122);
  - Armstrong, Guzmán & Sing Long (arXiv 2106.05944);
  - Sur & Candès (arXiv 1803.06964).

### Obelisk material (not citations; repository paths checked in USEFUL-FROM-OBELISK)

Repository `/Users/wrm/Developer/obelisk-theory`, HEAD ef50064: `theory/proofs/lean/Obelisk/Wedges.lean` (`halfWidth` line 197, `WedgesApart` 261, `wedge_inter_wedge_eq_empty` 268, `unionGap_union` 442); `CircleSegment.lean` (`segA` 28, `interior_share_single` 632); `positive_gap_barrier` (September archive, `DynamicsCertificate.lean:85`); `theory/conjectures/C-036-quiescence-is-maintained-configuration.md:20`; `records/runs/20261028-direction-check-run/RESULTS.md:469-470`; `design/PROGRAM-DESIGN.md:201`; `research/threads/measurement.md:41-48`; `research/threads/mechanisms.md:30`; `sources/primary/later-current-position.md:259`.

---

## Appendix A. Where the sources disagree, and which wins

Each line: the disagreement, then the winner (the later correction, unless stated).

1. THE-THREAD-PROVED, first version against its 09:10 corrections (P-I too broad; R2's "never physical" overreach; R3(e); X1). **The 09:10 corrections win.**
2. THE-THREAD-PROVED's P-Sig against DECISION-FIXED-CELLS's P-Sig′ inside reality. **P-Sig′ wins inside reality**; R2's conclusion stands on P-Det and R8(e).
3. R3's staleness "forced by geometry" against DECISION-FIXED-CELLS §2.4 ("no longer forced"). **DECISION-FIXED-CELLS wins**; staleness needs a measured finite speed.
4. DECISION-FIXED-CELLS ("fixed sites or moving bodies is a choice of description") against wave-pass SYNTHESIS §1(a) ("the current law draft, with cells as points, is the wrong description"). **SYNTHESIS wins** on description; Theorem C stands.
5. MOTION-INTEGRATION's first version (the coherence bound rules out four parts) against its 11:55 correction. **11:55 wins**: the bound binds only in continuous time; C4 then shows a Poisson clock restores it.
6. MOTION-INTEGRATION §3.3 (irreversibility cannot test the loop) against its 12:30 qualification from run 1 (on a coarse coding it separates directed from undirected). **The qualification wins**, still without a sign.
7. LAW-AS-NETWORK §8.1 (open, close, relax; 13:56) against §8.6 (close, relax, open; Billy 14:13). **Close-then-open wins** (his ruling, 14:26 canonical). Since 15:00 the code default is `close_then_open`. The 13:56 check reproduces exactly under the explicit old order (600 of 600 runs, `reproduce-pi-persistence-1356.log`).
8. LAW-AS-NETWORK §8.2 labels the travelling patch "E3"; §8.6 and Billy's 13:56 numbering put it in E2 and use E3 for persistence; the §8 header note says "E1, E2 (the envelope and patch) and E4 all hold". **The §8.6 numbering is used**, renamed π-E1 to π-E4 to avoid the clash with estimators E1 to E6 and with the declared expectations "E1, E2, E3" inside the check scripts.
9. MINIMAL-LAW C1 and MEASUREMENT-MAP §1.4 (each cell's proper time as the clock) against Billy's 12:52 words (moments of persuasive uptake). **His words win** on the clock's driver; its constants remain open.
10. MEASUREMENT-MAP §§0, 2 (written for point cells with worldlines, and field rule C4) against the fixed-cell field law. **The field law wins**; the map's measurement options stand as options.
11. FIELD-SIMULATION-PLAN's fatigue arithmetic (≈ 0.70) against FIELD-SIMULATION-RESULT (pre-firing fatigue ≈ 0.55). **The result wins**; the declared F3 failure stands as declared.
12. Morris 2000: SYNTHESIS says "not indexed" in OpenAlex and cited from memory; W2 says found by DOI (abstract read). **Unresolved by the sources.** W2 is the strand that read it; SYNTHESIS is later. Listed with both statements (§12).
13. Penrose's republication: OpenAlex 2010, FORMAL-MODEL 2011. As THE-THREAD-PROVED records; not resolved.
14. MOTION-INTEGRATION says `test_motion_integration.py` holds 19 tests; it now holds 21 (MI18 and MI19 were added for plan 2). **Both true at their times**; the count of 68 earlier tests in LAW-AS-NETWORK includes the 21.
15. The wave-pass BRIEF writes "reality's own time" for P-Sig′; corrected at 10:58 to "reality's own moments" (DECISIONS 10:58). **Moments wins.**
16. The additive excitation of 13:56–15:56 against the multiplicative form (P-E×, his ruling of about 15:56). **His ruling wins.** The additive form reproduces the 13:56 and 14:14 checks exactly and is the record.
17. LAW-AS-NETWORK §8.6 and §6.6 here ("a low resting gate behind the wave" suppresses cascades) against the bridge session's T3 (no cell rests below the relay threshold while a wave runs, at either rate). **T3 wins**: proved, and checked on this code (PX4).
18. §5.12's link π_i·π̂ (14:26–15:56) against π_i·π_j·π̂ (P-Link, his ruling of about 15:56, after T7). **His ruling wins**; `link="receiver_only"` is the record.
19. LAW-AS-NETWORK §8.2 and §6.6 here (the co-moving chain is time-homogeneous only in a steady front's frame) against T5. **T5 wins**: proved, and checked under noise (PX8).
20. N5 ("at least two channels anchored") against T8 ("and not opposite"). **T8 refines it**: proved, and checked on N2 (CE3, CE4).
21. PP4 and PP7 (passing on the law of 15:00) against the law since 15:56, under which both fail as written. **Both true at their times**; the tests run on the record law, and §6.7 reports the failure.

## Appendix B. Superseded drafts, for history

- **UPDATE-FROM-GEMINI-THREAD.md** proposed edits from readings. Replaced by THE-THREAD-PROVED after his 08:54 feedback.
- **MINIMAL-LAW.md** (revision 1): point cells on timelike worldlines, holding their level by upkeep (L1, gap shrinking as e^(−τ/σ)), leaving when upkeep stops (L2), no signal from the order (L3), the window as audience (L4: steady cells facing directions more than 90° apart can never signal each other), the order only gaining (L5), persuasion needing both cells persuadable and a shared window (L6). Its simulation failed all three facts (§9.1). The failure is a case of Theorem C. Its geometric results (L1, L4) remain true of worldlines on reality's levels; the law is replaced by §5.
- **SIMULATION-PLAN.md**, **FIELD-SIMULATION-PLAN.md**, **NOISY-FIELD-SIMULATION-PLAN.md**, **NOISY-FIELD-SIMULATION-PLAN-2.md**, and the two runner-decision files: the frozen plans of §9, with their checksums. Their declared criteria are reproduced in §9 as results.
- **Version 8** (`notes/cone-model/`, frozen): its Markov, gradient, eigenvector and finite-speed machinery was dropped by the first two laws of 2026-11-09 and restored in MOTION-INTEGRATION. MOTION-INTEGRATION §0 records that as a failure, not a choice.
