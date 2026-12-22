# The law as a recurrent network, with persuadability and the moment clock

Agent-written 2026-11-09 (CST). It answers Billy's message of 12:52 (recorded verbatim in DECISIONS.md), items 1 to 3. Plan 2's run is reported separately, in `NOISY-FIELD-SIMULATION-RESULT-2.md`.

**Labels.**
- **[M]** proved here, or a cited standard theorem;
- **[N]** checked numerically only;
- **[R]** a reading.

**Checks.** 20 new tests, all passing:
- `py/test_kinetic_ising.py` (8);
- `py/test_persuadability.py` (7);
- `py/test_clock_gate.py` (5).

The 68 earlier tests still pass. The code is `py/kinetic_ising.py`, `py/integrated_law.py` and `py/clock_gate.py`.

**Added 2026-11-09, from 13:56 CST: §8, endogenous persuadability.** On Billy's message of 13:56, persuadability now has its own law: it opens on excitation, closes on fatigue, and relaxes to a baseline. On his correction of 14:13, it now closes and relaxes first and then opens (§8.6). §8 holds the proofs and checks:
- 7 more tests, in `py/test_endogenous_pi.py`, all passing;
- two checks whose expectations were declared before they ran: `py/check_pi_persistence.py` (sha256 dc6ab2fb…, the 13:56 order) and `py/check_pi_persistence_2.py` (fe39ea0e…, his order), with results in `pi-persistence.json` and `pi-persistence-2.json`.

§5's "a law for persuadability itself" is answered there.

**Added 2026-11-09, from 14:26 CST.** On Billy's message of 14:26:
- **§9:** perceived persuadability (R7 (d)) in the law.
- **§10:** N4 built, the hidden-state score for quadrant records.

**Corrected 2026-11-09, from 15:00 CST, on Billy's message of 15:00.**
- **§9.4:** the blind spot is removed. The receiver now also reads, in the record, the evidence of whether its driving neighbour responds, and decides by Bayes.
- **§10.4:** the particle deaths were a float bug, now fixed (0 deaths). The remaining bias is finite-particle bias of the filter, not path coalescence. It halves at four times the particles, and is tested at 512 particles.
- **Code defaults:** `close_then_open` is the default order. The clock constants are declared (κ = 0.25, S_max = 6).

The one self-contained statement of everything is `UNIFIED-MODEL-20261109.md`.

Every record used here was simulated by the law itself. No data were touched, and nothing was fitted.

## 0. The answer in plain words

**1. Yes: the law is a recurrent neural network, and I had not named it.** The noisy field law of MOTION-INTEGRATION §2 is a kinetic Ising network: a stochastic binary recurrent network.
- Its recurrent weights split into a symmetric Hopfield part and an antisymmetric Sompolinsky–Kanter part.
- Fatigue is spike-frequency adaptation, and refractoriness is a hard gate.
- The order is a retarded external input.

**2. On learning it, your message is right in one setting and not in another.**
- **Every cell observed: right.** The log-likelihood is exact and closed-form, with exact gradients, and it is concave in the law's natural parameters. Checked.
- **Only aggregates observed (four quadrants, or any other): not right.** Four quadrants are 4 numbers from 24 cells, so many cell histories fit one record. The likelihood is then a sum over hidden states: there is no closed form. Gradients exist, but have to be estimated.
- **Some things cannot be learned at all.** β, w_S and χ cannot each be learned; only their products can, such as β·w_S and β·χ.
- **The direction of the loop cannot be learned without anchors.** An encoder that learns where observables sit on the compass cannot learn which way the loop runs, unless at least two channels are anchored or the direction is kept as a premise.
- **Score matching is not the tool here.** It is for continuous densities, and for binary cells the exact transition likelihood already exists.
- **Training, even on simulated records, is fitting,** and fitting goes through the ml-pipeline gates with your word. So I have proved trainability and trained nothing.

**3. Persuadability is now in the coupling, and so is the meld.**
- Neighbours exchange through a mutual conductance g_ij = π_i·π_j. It gates the Hopfield part and the chiral part alike.
- Everything else a cell takes up is scaled by its own π.
- **Proved:**
  - An unpersuadable cell can be lit, by its own noise, and still pass nothing on and take nothing in.
  - What any link can carry in one moment is at most (β·w·min(π_i, π_j))²/8 nats.
  - The symmetric exchange is anonymous.
- **Checked:**
  - A persuadable patch melds into one slow metastable unit, which is a PCCA+ cluster.
  - Rotation grows with persuadability.
- **The part I could not prove as stated.** I cannot prove that melded clusters "move coherently around the loop". Cells are fixed, so a patch does not move; activation moves through it. A cluster that moves would need persuadability itself to travel with the wave, and the model has no law for that.
- **A finding I did not expect.** A one-cell gap of zero persuadability stops persuasion, but the order's record carries the wave across it two moments late. A gap of two cells stops it.

**4. The blank, "moments (of ____)", is now your words: moments of persuasive uptake.**
- The clock ticks moments in proportion to persuasive uptake.
- With only unpersuadable noise it does not tick, and the state is frozen, fatigue included.
- **Proved:**
  - Calendar time needs a cap on moments per window to keep a finite speed.
  - If uptake ticks moments at random (Poisson) times, the calendar-time law is a continuous-time chain, and the Barato–Seifert bound returns. A one-cell-per-moment wave on 24 cells then has calendar coherence of exactly 7.6 radians per e-fold. With regular ticks it has none.
  - The gate is exactly a selective state-space step, the discretization Mamba uses, with the moment chain's generator as its state matrix.
- **A testable difference from version 8's clock.** Version 8's clock ages the state through quiet calendar time. This one does not.

## 1. The law as a network

**N1 [M] (what it is).**
- *Statement.* Write the activity of species X at moment s as a 0/1 vector a. Each cell that is eligible (has not fired in the last R moments) fires with probability σ(η_i), where:

  η_i = Σ_j W_ij a_j + b·new reads + adaptation term + input − threshold.

  - W is nearest-neighbour on the ring, W = S + K. The symmetric part S = w_S is the Hopfield part; the antisymmetric part K = ±w_K is the Sompolinsky–Kanter part.
  - The adaptation is fatigue, an exponentially weighted count of the cell's own past firings.
  - The input is the order, read retarded.

  That is a kinetic Ising network with refractoriness: Glauber (1963) dynamics updated all at once (Little 1974; Peretto 1984).
- Its symmetric part alone is a Hopfield network (Hopfield 1982, 1984; Cohen and Grossberg 1983).
- Its asymmetric part produces sequences (Sompolinsky and Kanter 1986; Kleinfeld 1986).
- It is a recurrent network whose weights are constrained by the physics: circulant, nearest-neighbour (so it keeps the cone), gated, and fed by the order.

**N2 [M] (exact likelihood when every cell is observed).**
- *Setup.* Let x be the feature vector of one eligible decision, computed from the record alone (`kinetic_ising.decisions`):
  - the sum and the difference of the two neighbours;
  - a constant;
  - newly read order content, for the movement;
  - newly read movement content, for the counter;
  - minus the fatigue trace;
  - the trigger indicator.

  The natural parameters are θ = β·(w_S, w_K, G − θ₀, κ_E, κ_K, φ, trigger), and η = θ·x.
- *Statement.* Then:
  - log L = Σ (y·η − log(1 + e^η)), summed over every eligible decision;
  - ∇ log L = Σ (y − σ(η))·x;
  - ∇² log L = −Σ σ(η)(1 − σ(η))·x xᵀ.

  So the log-likelihood is concave, given the integers R and τ_F's decay, and the maximum is unique when the features are not collinear. The Fisher information is E[Σ σ(1 − σ)·x xᵀ].
- *Proof.* The decisions are conditionally independent Bernoulli trials given the past, which is the kinetic Ising transition likelihood (Roudi and Hertz 2011; Zeng et al. 2013). η is linear in θ. The Hessian of a sum of negative log-partitions is negative semidefinite. ∎
- **Checked:**
  - (KI1) The features computed from the record alone reproduce the law's own β·margin at every decision, to 9 places, in three settings.
  - (KI2) The gradient matches finite differences.
  - (KI3) The Hessian's eigenvalues are all negative.
  - (KI4) Over 60 simulated records, the score averages to zero at the true θ (within 4 standard errors, in every component). At a wrong value of β·w_K it points back toward the truth.

**N3 [M] (what can be identified).**
- The record's law depends on the physical constants only through θ.
  - So β and the scale of every weight trade off: multiplying β by c and dividing the weights, φ and the trigger by c changes nothing.
  - G and θ₀ enter only as G − θ₀.
- So "learning β" means learning the products. One scale has to be fixed by convention: θ₀ = 0.9 as declared, or w_S = 1.
- **Checked (KI5).**

**N4 [M] (what the quadrant coding is, and what it cannot carry).**
- **(a) A rank-4 projection.** The four quadrant counts are 4 numbers from 24 cells, so many cell states give the same record.
  - The likelihood of a quadrant record is the sum of N2's likelihood over every cell history consistent with it. That is a hidden-state likelihood with no closed form.
  - Its gradient is the expected complete-record score given the observed record (Fisher's identity; Dempster, Laird and Rubin 1977). It is estimated by particle smoothing (Andrieu, Doucet and Holenstein 2010), or by EM with mean-field inference, as Dunn and Roudi (2013) do for the kinetic Ising model with hidden nodes.
  - **Checked (KI6).** More than 100 half-ring states share one count. Moving one firing inside a quadrant leaves the record unchanged and changes the cell-level likelihood.
- **(b) The coarsest Fourier read of the ring.** The quadrant weights repeat with a quarter turn every 6 cells, so their spectrum lives only on modes k ≡ 1 (mod 4).
  - So the quadrant lean is Σ_k ψ̂(k)/24 · â(−k): the compass harmonic k = 1 with weight 0.903·e^{i7.5°}, plus aliases from modes 5, 9, 13, 17 and 21.
  - 0.903 is the box of 6 cells, sin(π/4)/(6·sin(π/24)). The 7.5° is the half-cell offset of outer.
  - This is why a single front reads −11.3° per moment rather than −15°.
  - **Checked (KI7).**
  - So the four quadrants are not arbitrary buckets. They are the k = 1 mode of Theorem M3, smoothed and aliased.

**N5 [M] (a learned encoder cannot learn the direction on its own).**
- *Setup.* An encoder that places observable channels on the compass, ℓ̂ = Σ_c λ_c·x_c·e^{iφ_c}, has two blind spots:
  - turning every angle by α leaves the likelihood unchanged, because the law is rotation-invariant (M3);
  - reflecting every angle, together with χ → −χ, also leaves it unchanged.
- *Proof.* The reflection maps w_f ↔ w_b, and every other term depends on ring distance. ∎
- **Checked (KI8).** A record turned by 7 cells, with its trigger, has the same likelihood. A mirrored record has the same likelihood with β·w_K negated, and a different likelihood without the negation.
- **So:**
  - The direction of the loop, outside → input → inside → output, is learnable from an encoder only if at least two channels are anchored, for example outer at 0° and input at 270°.
  - Otherwise it is a premise. It is already one: P1, "influence runs E → S → I → O → E".

**N6 [R] (what "trainable" means here).**
- With cell-level records, the law is a recurrent layer with an exact, concave training objective in its natural parameters.
- With aggregate records, it is the transition model of a hidden-state model, trained by EM or particle methods.
- Gradients *through* sampled trajectories do not exist, because the states are discrete. The likelihood route does not need them.
- Score matching (Hyvärinen 2005) is defined for continuous densities. Its equilibrium cousin, pseudo-likelihood (Besag 1975), is not needed when the transition likelihood is exact.
- Training, even on simulated records, is fitting, and fitting goes through the ml-pipeline gates with his word.

## 2. Persuadability and the meld, inside the law

**The coupling (`py/integrated_law.py`).**
- **Persuadability.** π_i(s) ∈ [0, 1] is cell i's persuadability.
- **Exchange between neighbours.** Both the Hopfield part and the chiral part pass through a mutual conductance, g_ij = π_i·π_j.
  - [R] Both sides' channels must open, and they open independently.
  - Any symmetric gate with g ≤ min(π_i, π_j) and g(1, 1) = 1 gives the same theorems.
- **Everything else the cell takes up** is scaled by π_i: the newly read order content, and outside events.
- **The background load G is not gated.** A drive common to every cell carries no signal (W2).
- **With π = 1 everywhere,** this is the law that was run, exactly (PU1, with and without noise).

**P1 [M] (R7 (a) inside the law: an unpersuadable cell is noise however lit).**
- *Statement.* If π_j = 0:
  - (i) j's margin is G − θ − F_j, a function of its own past only. So its firings are its own noise, at rate σ(β(G − θ − F_j)). That rate can be high, but it carries nothing from outside.
  - (ii) No neighbour's margin depends on j's activity.
- *Proof.* g_ij = 0 for every neighbour i, and π_j scales every other input to j by 0. ∎
- **Checked (PU2)** over 200 moments: margins are exact to 12 places; toggling j's activity leaves its neighbours' margins identical; and j still lights.

**P2 [M] (R7 (c) inside the law: what a link can carry).**
- *Statement.* The information one moment's state of cell j gives about cell i's next state, through their link, is at most (β·g_ij·w)²/8 ≤ (β·w·min(π_i, π_j))²/8 nats.
- *Proof.*
  1. I(A; Y) ≤ E_a KL(P_{Y|a} ‖ P_{Y|0}).
  2. The two laws are Bernoulli at natural parameters η and η + βgw.
  3. A Bernoulli KL divergence in natural parameters is a Bregman divergence of log(1 + e^η), whose second derivative is at most 1/4. So KL ≤ (βgw)²/8. ∎
- **Checked (PU3):** exact mutual information on a grid of inputs, never above the bound.
- So the flow from K to J needs both cells persuadable, which is R7(c).

**P3 [M] (the meld is anonymous; the chiral part labels only the side).**
- With χ = 0 and equal conductances, a cell's margin depends on its neighbours only through how many are lit. So which neighbour fired cannot be read from what arrives. That is W2-9's erasure of attribution.
- With χ ≠ 0 the margin tells the two sides apart: it carries a direction, not a sender.
- **Checked (PU4).**

**P4 [N] (a persuadable patch melds into one slow metastable unit).**
- *Setup.*
  - Six cells; a patch of four at persuadability p; the other two at 0.1.
  - Symmetric exchange (w = 4, β = 2); no refractoriness.
  - The background set at the patch's balance point.
- **Result.** As p rises from 0.2 to 1.0:

  | | p = 0.2 | p = 1.0 |
  |---|---|---|
  | Relaxation time | 6.9 steps | 690 steps |
  | Share of time locked all-on or all-off | 16% | 86% |

  - The relaxation time rises at every step: 6.9, 16.5, 104 and 690 at p = 0.2, 0.5, 0.8 and 1.0.
  - The slowest eigenvector is the patch's mean throughout (|r| ≥ 0.97).
- So high persuadability makes the patch one unit with two reference states: a PCCA+ metastable set (Deuflhard and Weber 2005). This is the "agent that returns to its reference state" of version 8, and W2-9's meld (Pecora and Carroll 1998; Barahona and Pecora 2002).
- [M] It follows the standard metastability of strongly coupled Ising clusters. The numbers are for this setting only.

**P5 [N] (rotation needs persuadability).**
- *Setup.* Six cells with the chiral law, and uniform persuadability p.
- **Result.** The lean's rotation is exactly zero at p = 0, and grows with p at 0.3, 0.6 and 1.0 (PU7).

**P6 [M, N] (where the loop can turn).**
- **Exchange alone (order drive off), zero noise.** A fresh front crosses into a cell only if g·w_f ≥ θ.
  - A one-cell gap at persuadability 0.5 stops the wave.
  - At 0.7 the wave passes.
- **With the declared order drive.** The record, which the persuadable cell beyond the gap reads, re-lights the far side of a one-cell unpersuadable gap. It arrives at moment 26 instead of 24, and the gap cell never fires.
- **A gap of two unpersuadable cells** stops the loop for 200 moments (PU6). [N] for these settings.
- So persuasion and the meld stop at unpersuadable cells, while the record, R8's constraint route, crosses a thin gap.

**What I could not prove as stated: clusters that "move coherently around the loop".**
- The cells are fixed coordinates (DECISION-FIXED-CELLS), so a melded patch does not move.
- What moves is activation, which passes through persuadable patches reliably (P5, P6) and stops at unpersuadable gaps.
- A melded cluster that itself travels would need π_i(s) to move with the wave. That needs a law for persuadability's own dynamics, which the model does not have. Supplying it is a premise.

**One premise left open.** Does an unpersuadable cell's firing register in the order? By default it does (`register_unpersuadable=True`), because the order records what happens.
- Either way, by P1 and R7 its firings carry no information about the factspace.
- They do perturb others through the record unless registration is gated.

## 3. Moments of persuasive uptake: the clock

**The gate (`py/clock_gate.py`).** In calendar window t the law runs Δs_t = min(S_max, N_t) moments, where:
- U_t = the persuasive exchange current now, plus Σ π_cell × amplitude over outside events waiting;
- N_t is either Poisson(κ·U_t), or the whole part of an accumulator fed κ·U_t each window.

Outside events wait for the next tick. This generalises version 8's P5, ds = (k₀ + k₁·activation) dt, by:
- replacing raw activation with persuasive uptake;
- setting k₀ = 0, so that only persuasion moves the clock (his words: "when only unpersuadable noise occurs, Δs_t → 0").

**C1 [M] (quiet freezes the state).**
- *Statement.* If U_t = 0, no moment ticks, so nothing changes: activity, refractoriness, fatigue and the order. Thermal noise acts only when moments tick.
- **Checked (CG1).**
  - With only unpersuadable cells lit, and outside events landing on unpersuadable cells, 100 windows pass with zero ticks and the state is identical.
  - Version 8's clock (k₀ = 0.5) ticks in the same quiet, and lets fatigue recover.
- **Prediction [R].** Under the uptake clock, a collective that went quiet tired comes back tired, however much calendar time has passed. Under P5 it comes back rested. Data can tell the two apart.

**C2 [M] (the clock starts and stops with persuasion).**
- An outside event at a persuadable cell starts the clock.
- The wave's own exchange keeps it ticking.
- When persuasion stops, it stops.
- **Checked (CG2).**

**C3 [M] (the calendar cone).**
- *Statement.* Influence moves at most one cell per moment, so it moves at most S_max cells per calendar window.
- *So:* without a cap on moments per window, calendar time has no finite speed.
- **Checked (CG3)** at S_max = 3.

**C4 [M] (a Poisson clock makes calendar time continuous, and the bound returns).**
- *Statement.* If moments tick as a Poisson process of rate r, the calendar-time law of a moment chain P is exp(r·t·(P − I)): a continuous-time chain with generator r(P − I).
- *Proof.* Condition on the number of ticks: E[P^N] = Σ_n e^{−rt} (rt)^n/n! P^n = e^{rt(P − I)}. ∎
- So the Barato–Seifert bound applies in calendar time, even though moments are discrete.
- For the one-cell-per-moment wave on N cells, λ₁ = e^{−2πi/N}, and the calendar coherence is sin(2π/N)/(1 − cos(2π/N)) = cot(π/N) exactly: 7.6 radians per e-fold on 24 cells. That is the uniform ring's bound at unlimited driving.
- A regular clock leaves the wave undamped.
- **Checked (CG4):** the series against the closed form to 12 places, the ratio against the bound, and the clock's own Poisson draws by Monte Carlo.
- **So the question MOTION-INTEGRATION §4.3 left open is settled by the clock's regularity.** Ticks at random times bring the bound back; regular ticks escape it. Clocks more regular than Poisson cost more (Barato and Seifert 2016).

**C5 [M] (the gate is a selective state-space step).**
- *Statement.* E[P^N], with N ~ Poisson(Δ), is exp(Δ(P − I)):
  - the identity at Δ = 0;
  - differentiable in Δ, with derivative (P − I)·exp(Δ(P − I)).
- With Δ_t = κ·U_t set by the input, this is the selective discretization of a state-space model (Gu, Goel and Ré 2022; Gu and Dao 2023), whose state matrix is the moment chain's generator A = P − I.
- Selectivity here is persuasive uptake.
- **Checked (CG5)** by finite differences on three compass harmonics.

**C6 [M] (nothing else changes).** The clock changes when moments happen, not what happens in a moment. Every moment-space result stands as proved:
- the cone;
- Propositions 1 to 3 of MOTION-INTEGRATION;
- P1 to P6 above.

## 4. The integrated law, in one statement

Reality at one level is a ring of fixed cells. Each holds a movement unit and a counter unit, both 0/1, with refractoriness and fatigue.

**In each moment of persuasive uptake:**
- every eligible unit fires with probability σ(β·margin);
- the margin is the persuadability-gated exchange with its two neighbours (a symmetric part and a chiral part), plus the background load, plus the persuadability-gated new reads of the order and outside events, minus the threshold and fatigue;
- firings register in the order, which only gains and is read at one cell per moment.

**Moments tick** in proportion to persuasive uptake, up to S_max per calendar window.

**Limits.**
- β → ∞ gives the deterministic law of 11:13.
- π ≡ 1 gives the noisy law of MOTION-INTEGRATION.

**Observed at cell level,** it has an exact concave likelihood in its natural parameters. **Observed in quadrants,** it is the transition model of a hidden-state model, whose quadrant lean is the compass harmonic, smoothed and aliased.

## 5. What this does not settle

- **The parameters.** Learning them is fitting: the ml-pipeline gates, with his word. The likelihood and its gradient are ready.
- **A law for persuadability itself.** Answered in §8 (13:56). It opens on excitation and new order, and closes on fatigue. Perceived persuadability (R7 (d)) is still not modelled.
- **Whether an unpersuadable cell's firings register in the order.** By default they do. Information about the factspace is zero either way.
- **The clock's constants (κ, S_max) and its kind** (Poisson or regular). These decide the calendar coherence (C4), and they are for data.
- **The encoder's anchors (N5).** Which channels are fixed on the compass, if the direction is to be learned rather than assumed.

## 6. Checks

| Test | What it checks | Result |
|---|---|---|
| KI1 | Features from the record reproduce the law's margins | 9 places, three settings |
| KI2 | Exact gradient | Matches finite differences |
| KI3 | Concavity | All Hessian eigenvalues < 0 |
| KI4 | The score at the truth | Mean zero (60 records); points back from a wrong value |
| KI5 | Identifiability | Scale and the G − θ₀ shift |
| KI6 | The quadrant projection | Rank 4; one record fits many cell histories |
| KI7 | The quadrants in Fourier terms | Modes k ≡ 1 (mod 4); weight 0.903·e^{i7.5°} |
| KI8 | Rotation and reflection | Likelihood unchanged; reflection needs χ → −χ |
| PU1 | π = 1 | Is the law already run, exactly |
| PU2 | P1 | An unpersuadable cell is noise and passes nothing |
| PU3 | P2 | Information per link ≤ (βgw)²/8 |
| PU4 | P3 | Anonymity |
| PU5 | P4 | The meld (PCCA+ unit) |
| PU6 | P6 | Barrier; the record crosses a one-cell gap |
| PU7 | P5 | Rotation needs persuadability |
| CG1 to CG5 | C1 to C5 | As in §3 |

## 7. Sources

Matched exactly against OpenAlex on 2026-11-09:

**Kinetic Ising networks and learning them**
- Roudi & Hertz 2011, *Phys. Rev. Lett.* 106:048702.
- Zeng, Alava, Aurell, Hertz & Roudi 2013, *Phys. Rev. Lett.* 110:210601.
- Dunn & Roudi 2013, *Phys. Rev. E* 87:022127.

**Estimation methods**
- Hyvärinen 2005, *J. Mach. Learn. Res.* 6:695.
- Besag 1975, *The Statistician* 24:179.
- Andrieu, Doucet & Holenstein 2010, *J. R. Stat. Soc. B* 72:269.
- Dempster, Laird & Rubin 1977, *J. R. Stat. Soc. B* 39:1.

**State-space models**
- Gu, Goel & Ré, ICLR 2022 (arXiv 2111.00396).
- Gu & Dao 2023, arXiv 2312.00752.

**Clocks and synchrony**
- Barato & Seifert 2016, *Phys. Rev. X* 6:041053.
- Pecora & Carroll 1998, *Phys. Rev. Lett.* 80:2109.
- Barahona & Pecora 2002, *Phys. Rev. Lett.* 89:054101.

**Already verified, in MOTION-INTEGRATION §10:** Glauber 1963, Little 1974, Peretto 1984, Hopfield 1982 and 1984, Cohen & Grossberg 1983, Sompolinsky & Kanter 1986, Kleinfeld 1986, Deuflhard & Weber 2005, and Barato & Seifert 2017.

**Not cited.** Hyvärinen's 2007 extension of score matching to binary data did not match in OpenAlex, so it is not cited.

## 8. Endogenous persuadability: melded clusters that travel with the wave

Agent-written 2026-11-09 (CST), on Billy's message of 13:56 (verbatim in DECISIONS.md). His reasons, in his words: outside dynamics "will not sort of update their orientation to new order (new facts) until they are excited or activated", and gap junctions are "voltage-gated and fatigue-gated".

**Correction, 14:13 CST (Billy).** My first version applied the three steps in the wrong order. It opened the gate on present excitation and then, before the cell used it, closed it by fatigue and relaxed it toward π₀. He is right on both counts:
- With full excitation and no fatigue, fast relaxation still ends at 1 + 0.2·(0.3 − 1) = 0.86.
- No excitation can lift a tired cell above (1 − λ)·e^{−γF} + λ·π₀, while fatigue also counts again in the margin.

**The law is now his order:** close on fatigue and relax the resting state first, then open from it on present excitation.

**What changed under his order (§8.6):**
- E1, E2 (the envelope and patch) and E4 all hold, and the patch is sharper.
- With no noise, every front now lasts the whole run.
- Under noise and load, fast closing now both suppresses cascades and keeps the trigger's own front: median life 284 moments against 30.
- Slow closing does neither clearly.

§8.1 to §8.5 below are the 13:56 version as it ran, kept as the record.

### 8.1 The law (`py/integrated_law.py`, option `pi_law`)

At each moment s, before the cells decide, every cell's persuadability is updated in three steps.

- **Open on excitation.** π_a = π + (1 − e^{−αE})·(1 − π), where E is:
  - the number of lit neighbours, of either species;
  - plus κ_π × the order content newly read;
  - plus the amplitude of any outside event at the cell.
- **Close on fatigue.** π_b = π_a·e^{−γ(F_M + F_K)}.
- **Relax to the baseline.** π′ = π_b + λ(π₀ − π_b).

The conductances g_ij = π_i·π_j of §2 then use π′.

**E1 [M] (no new machinery).**
- *Statement.* The update uses only what the law already has:
  - the two neighbours' activity at s;
  - the cell's own retarded reads of the order;
  - its own outside events;
  - its own fatigue.

  So influence still moves at most one cell per moment. Each step keeps π in [0, 1]:
  - opening moves π toward 1;
  - closing multiplies it by a number in (0, 1];
  - relaxing takes a convex combination with π₀.
- **Checked:**
  - (EP1) An outside event at cell 12, moment 40, changes π and activity no faster than one cell per moment, for both settings.
  - (EP2) π stays within [0, 1] under noise.
  - (EP3) With the gates held open (π₀ = 1, α = γ = λ = 0), it is the law already run, exactly.

**Settings for the checks, chosen to display the law and not fitted.**
- π₀ = 0.3, α = 3 and κ_π = 0.1.
- Two closing and relaxing rates: **slow**, γ = λ = 0.05; and **fast**, γ = λ = 0.2.
- Results differ between the two, and both are reported.

### 8.2 The meld travels with the wave

**E2 [N] (a co-moving envelope).** With zero noise and under load (G = 0.3), averaged over moments 30–100 around the lone front, π by offset from the front (negative = ahead, positive = behind):

| Setting | 6 ahead | 1 ahead | Front | 1 behind | 3 behind | 6 behind | 12 behind |
|---|---|---|---|---|---|---|---|
| Slow | 0.83 | 0.94 | 0.94 | 0.94 | 0.88 | 0.83 | 0.82 |
| Fast | 0.54 | 0.78 | 0.80 | 0.78 | 0.63 | 0.53 | 0.53 |

- The front carries an open patch, and leaves a lower, fatigued wake behind it.
- Cells ahead sit at last lap's wake level, since the ring closes on itself.
- [R] The wake does not close all the way to π₀. The record of the passing wave keeps reaching it and keeps it partly open: about one unit newly read per moment opens it by about 26%.

**E3 [N] (the melded patch travels).** Take the strongest-conductance link, the core of the melded patch:

| | Strongest link at the front | Moves at (cells per moment, loop order) |
|---|---|---|
| Zero noise, both settings | Every lone-front moment | −0.996 (slow), −0.987 (fast) |
| β = 10, 20 runs, slow | 83% of 458 moments | −0.966 |
| β = 10, 20 runs, fast | 79% of 571 moments | −0.941 |

(EP4, EP5.)

**The meld is the relay.**
- **[N]** With noise, a lone front passes to the next cell through a high-conductance link (g ≥ 0.7) almost every time: 96% slow, 99% fast. Through a low one (g < 0.5) it passes 12% (slow, 4 of 32) or 43% (fast) of the time.
- By §2 P4, a patch at that conductance is a strongly coupled unit with two reference states, which is the PCCA+ cluster.
- **What I did not compute.** A full PCCA+ decomposition in the co-moving frame. Its premise, a time-homogeneous chain, holds only in the frame of a steady front, and the profile drifts lap by lap as fatigue builds. **Corrected (about 17:00):** the premise holds in every case, steady front or not (T5, §11.1).

**What I got wrong first.** I first measured the patch by the compass harmonic of the whole conductance field. That failed: with slow closing it turned at −0.85 cells per moment over moments 30–100, and with noise at −0.38 (slow) and −0.56 (fast).
- The reason is that the high patch is narrow, two or three links, and sits on a broad wake whose shape dominates that harmonic.
- The patch's own position, its strongest link, is the right measure of "the melded cluster", and it travels with the front.
- Both numbers are reported here.

### 8.3 Persistence under load: the S1 lesson

**What was checked.** `py/check_pi_persistence.py`, with its expectations written into the file before it ran, checksummed, and run once:
- β = 20, load 0.3, 200 fresh seeds per arm;
- arm A, persuadability fixed at 1, against the slow and fast endogenous laws.

| | A (π = 1) | Slow | Fast |
|---|---|---|---|
| Off-front movement firings per run | 164 | 72 | 6.8 |
| Runs with a lap's worth of spurious firings | 64% | 49% | 12.5% |
| Survival of the trigger's own front, mean (RMST) | 123 | 131 | 57 |
| Median survival **[after the run]** | 29.5 | 144.5 | 60 |
| Fronts alive at moment 300 | 35% | 5% | 0% |
| Time to quiet | 221 | 186 | 73 |

**The declared expectations.**
- **E1, suppression of spurious cascades: passes for both.**
  - Slow: difference [−114, −70].
  - Fast: [−175, −138].
  - Quiet cells far from the wave sit near π₀ and do not relay a stray firing.
- **E2, sustaining the trigger's own front: fails for slow closing.**
  - Its median front lives far longer, 145 moments against 30.
  - But far fewer last the whole run, 5% against 35%, so the mean gain is not clear: +7, interval [−16, +31].
- **E2 for fast closing: passes as declared,** and the wrong way for the hypothesis. Fast closing cuts fronts short: 57 against 123, interval [−83, −49]. With no noise, even a lone loaded front dies at moment 106.

**[R] Why.** The same fatigue that closes the wake also closes the front on its next lap.
- In seed 3000 (slow) the front dies at moment 221. Its link is still open there (g = 0.84). Closing has trimmed the margin that a tired front needs, and noise takes it.
- So endogenous persuadability does what the hypothesis says about cascades. But it trades the trigger's long-run survival for that, by an amount set by how fast fatigue closes the gates.
- The episode as a whole is shorter: there are fewer spurious fronts, and fronts end sooner.

### 8.4 The likelihood is kept

**E4 [M] (the likelihood is kept).**
- *Statement.* Given the law's own constants (π₀, α, γ, λ, κ_π), π_i(s) is a fixed function of the record:
  - the activity;
  - the reads, which are themselves functions of the activity;
  - the fatigue traces;
  - the known outside events.

  So in N2's features, π and g are numbers computed from the record, multiplying the exchange, read and event features. The margin stays linear in the natural parameters θ. So:
  - (i) for fixed π-law constants, log L is exactly N2's: closed form, concave in θ, with the same gradient and Fisher information;
  - (ii) the gradient with respect to the π-law constants is exact by forward-mode differentiation through the π recursion. This is real-time recurrent learning (Williams and Zipser 1989), the same way τ_F enters through the fatigue trace.
- *Two qualifications.*
  - Jointly in θ and the π-law constants the likelihood is not guaranteed concave: π enters multiplicatively.
  - The closing rate enters only through γ·φ, so it is identifiable only with φ fixed, as in N3.
- **Checked:**
  - (EP6) Features recomputed from the record alone, π included, reproduce the law's own β·margin at every decision, to 9 places, for both settings.
  - (EP7) The Hessian in θ is negative semidefinite. The forward-mode derivatives of log L with respect to α, γ, λ and π₀ match finite differences.

**Partial observation.** N4 is unchanged: with quadrant records, π is hidden too, and the likelihood is a hidden-state one.

### 8.5 What §8 does not settle

- **The π-law constants.** They decide the trade in §8.3 between suppressing cascades and keeping the front. Learning them is fitting, through the ml-pipeline gates.
- **Perceived persuadability (R7 (d)).** A receiver's model of the sender is still not in the law.
- **A full co-moving PCCA+ decomposition.** Not computed (§8.2).

**Source added (matched exactly in OpenAlex on 2026-11-09):** Williams & Zipser 1989, *Neural Computation* 1:270.

### 8.6 Billy's order of operations (14:13): close and relax first, then open

**The law, as corrected.**
- π_r = π·e^{−γ(F_M + F_K)} + λ·(π₀ − π·e^{−γ(F_M + F_K)}): fatigue closes, and relaxation pulls the resting state toward π₀.
- π′ = π_r + (1 − e^{−αE})·(1 − π_r): present excitation opens the gate from that resting state.

**The code.**
- In `py/integrated_law.py` and `py/kinetic_ising.py`, this is `order="close_then_open"`.
- The code's default is left at the 13:56 order, `"open_then_close"`, only so that the checksummed 13:56 check reproduces exactly. That check ran with `integrated_law.py` sha256 792ce5f6…; it is now fc05ebf1…, with the new order added and the old one unchanged.
- Every check below names its order explicitly.

**Why the order matters [M].**
- In the corrected order, the gate a cell uses is π′ ≥ 1 − e^{−αE}, however tired the cell is.
- So a cell with an arriving front (E ≥ 1, α = 3) has π′ ≥ 0.95, whatever the wake.
- If the lit cell is excited at the same moment, as it is when the counter rides one cell behind it, the front's link has g ≥ 0.90. The zero-noise profile shows 1.00 at both ends of that link. Without that second excitation, the bound covers only the receiving end.
- In the old order, the same cell's gate is at most (1 − λ)·e^{−γF} + λ·π₀.
- Fatigue still enters the margin once, as it always did.

**E1 (cone, bounds, reduction) under the new order: holds.**
- EP1 to EP3 run for both orders and both rates, and all pass.
- With the gates held open, the new order is also exactly the law already run, and π stays at 1.

**E2 (the envelope, and the patch travelling) under the new order: holds, and is sharper.** With zero noise and under load, moments 30–100:

| Setting | 6 ahead | 1 ahead | Front | 1 behind | 3 behind | 6 behind | 12 behind |
|---|---|---|---|---|---|---|---|
| Slow | 0.89 | 1.00 | 1.00 | 1.00 | 0.95 | 0.90 | 0.89 |
| Fast | 0.70 | 0.99 | 1.00 | 1.00 | 0.83 | 0.69 | 0.68 |

**The strongest link (EP4, EP5).**

| | Strongest link at the front | Moves at (cells per moment, loop order) |
|---|---|---|
| Zero noise, both rates | 269 of 269 lone-front moments | −1.000 |
| β = 10, 20 runs, slow | 94.6% | −0.988 |
| β = 10, 20 runs, fast | 98.0% | −0.988 |

**Relays [N].**

| | Through high conductance | Through low conductance |
|---|---|---|
| Slow | 93.5% | 0%, 0 of 25 |
| Fast | 96.8% | 25%, 6 of 24 |

**What persists without noise.** Every front now lasts the whole 300 moments, at both rates and both loads. Under the old order they ended at 58 to 154 moments unloaded, or at 106 for fast closing with load.

**E3 (persistence under load, the S1 lesson) under the new order.**
- **What ran.** `py/check_pi_persistence_2.py`, with its expectations written into the file and checksummed before it ran once (sha256 fe39ea0e…). Same settings and the same seeds 3000–3199 as the first check.
- **The expectations, both declared from his argument:**
  - E1, suppression, for both rates;
  - E2, the trigger's front sustained, for both rates.
- **The control.** Arm A reproduced the first check exactly: 163.615 off-front firings, RMST 123.19.

| | A (π = 1) | Slow, new order | Fast, new order |
|---|---|---|---|
| Off-front movement firings per run | 164 | 159 | 127 |
| Difference from A (interval) | — | [−33, +22] | [−62, −10] |
| Runs with a lap's worth of spurious firings | 64% | 58% | 49% |
| Survival of the trigger's front, mean (RMST) | 123 | 137 | 157 |
| Difference from A (interval) | — | [−13, +39] | [+9, +59] |
| Median survival | 29.5 | 37 | 283.5 |
| Fronts alive at moment 300 | 35% | 42% | 50% |
| Time to quiet | 221 | 248 | 250 |

**The verdicts.**
- **Fast closing: E1 passes and E2 passes.**
  - Cascades fall by about a fifth.
  - The trigger's own front now typically lasts almost the whole run (median 284 moments, against 30).
  - Under the 13:56 order, the same rates suppressed far more cascades (6.8 firings) but killed the front (median 60).
- **Slow closing: E1 fails and E2 fails.**
  - Neither difference is clear.
  - [R] With slow closing and slow relaxation, every cell the front has passed rests near 0.89, so a stray firing anywhere still relays. Only cells the wave has never reached sit at π₀.
  - Under the 13:56 order, slow closing suppressed more cascades (72 firings) because closing came after opening, at the front too.

**So:**
- His diagnosis holds for the front. The old order choked the front on its own fatigue, and his order removes that.
- What suppresses cascades is a low *resting* gate behind the wave, which needs fast closing or relaxation. **Withdrawn (about 17:00):** at the declared constants no cell rests below the relay threshold while a wave runs, at either rate (T3, §8.7); under the law since 15:56 both rates suppress and sustain (§8.7).
- With his order and fast rates the law does both things he asked for. With slow rates it does neither clearly.
- Where the rates sit is for data, through the ml-pipeline gates.

**E4 (the likelihood) under the new order: holds.**
- EP6: features recomputed from the record, π included, reproduce the law's own margins to 9 places.
- EP7: concave in θ for fixed π-law constants; forward-mode derivatives with respect to α, γ, λ and π₀ match finite differences, for both rates.
- The proof of §8.4 is unchanged: π is still a fixed function of the record. Only the order of the three steps differs.

**Files.**
- `py/check_pi_persistence_2.py` and `check_pi_persistence_2.sha256`;
- `pi-persistence-2.json` and `.log`;
- `py/test_endogenous_pi.py`, now covering both orders.

### 8.7 Multiplicative excitation (Billy, about 15:56): the bridge session's T1 to T4, verified here

Agent-written 2026-11-09, 15:56–17:30 CST, on Billy's message of about 15:56 (verbatim in DECISIONS.md). The results are the bridge session's (`notes/bridge-20261109/PROOFS-FOR-THEORY.md` T1 to T4, read in full). Before anything here changed:
- its 53 tests were rerun on this folder's code, all passing;
- its closed forms were recomputed by hand, all matching.

Its alternative is now the law. The ruling is his.

**Why the additive form held quiet cells open [M].**
- **T1.** The order's read is a broadcast. Cell i newly reads cell j's deposit of moment u at moment u + d(i, j), exactly once, and d ≤ 12. For j = i, d = 0: a cell reads its own firing in the moment it fires.
- **T2.** So under E = lit + κ_π·n_all + ext, a stray firing at a rested cell opens that cell's own gate to π₀ + (1 − e^{−ακ_π})(1 − π₀) = 0.4814, not 0.30.
  - Between two cells at baseline, in a moment that ticks, the firing is passed on when 0.965 × 0.481 × 1.5 = 0.697 ≥ θ − G: for every load above 0.203.
  - `check_pi_persistence_2.py` declared its reason as a gate "near pi0", "g about 0.3", margin about −0.17. On its own settings the gate is 0.481, g is 0.465 and the margin is +0.097.
- **T3.** A quiet cell that newly reads x units per moment, with fatigue F, settles at π* = (1 − q + qλπ₀)/(1 − q(1 − λ)c), with q = e^{−ακ_π x} and c = e^{−γF}.
  - At one unit per moment (one front with its counter) that is 0.745 (fast) and 0.912 (slow).
  - The highest relay threshold for a sender is 0.421: 0.6/((1 − e^{−α})·1.5), the receiver's gate being at least 1 − e^{−α}.
  - So the 14:14 reading in §8.6, "a low resting gate behind the wave", was not available at the declared constants at either rate.
  - [N] On the additive form, zero noise, load 0.3, moments 60–200, the least open cell on the ring stays above 0.421 at both rates.

**The change.** E = (lit + ext)·(1 + κ_π·n_all). New order content opens a gate only together with persuasion.
- The default form in `py/integrated_law.py` (`pi_law["excitation"]`, default `"multiplicative"`; `"additive"` selectable) and in `kinetic_ising.pi_update`.
- `pi_update` is shared by `decisions_pi` and the particle filter, so the likelihood's recomputation cannot drift from the law.

**What it gives (T4), checked here.**
1. **[M] A quiet cell goes back to baseline whatever it reads.** With no lit neighbour and no outside event, E = 0, so π ← (1 − λ)·c·π + λπ₀. After m quiet moments, π ≤ π₀ + (1 − π₀)(1 − λ)^m: checked exactly under noise at β = 10 and 4 (PX5).
2. **[M] A stray firing between two cells at baseline passes only when 0.965 × 0.3 × 1.5 = 0.434 ≥ θ − G,** that is, for load ≥ 0.466. Swept over loads 0.30 to 0.60, the code relays exactly where the formula says (PX2, PX3).
3. **[M] With κ_π = 0 the two forms are one law,** firing for firing under noise (PX6).
4. **[M] The likelihood is kept.** π is still a fixed function of the record. EP6 and EP7 now include the law: features reproduce every margin; concave in θ; forward-mode gradients exact.
5. **[N] The trigger's front at zero noise lasts the whole record,** at both rates, with and without load (PX7).

**The record is kept.** Both earlier persistence checks reproduce under explicit `excitation="additive"`:
- 13:56, `check_pi_persistence.py`, sha256 dc6ab2fb…: 0 of 600 runs differ (`reproduce-pi-persistence-1356.log`, rerun);
- 14:14, `check_pi_persistence_2.py`, sha256 fe39ea0e…: 0 of 600 runs differ (`py/reproduce_pi_persistence_1414.py`, `reproduce-pi-persistence-1414.log`).

The 13:56 and 14:13 entries of `test_endogenous_pi.py` name the additive form.

**The declared check: `py/check_pi_persistence_3.py`.**
- Hashes: sha256 c75a8521… for the check and d8bf3d54… for `integrated_law.py` (`check_pi_persistence_3.sha256`).
- Frozen 16:12 CST and run once.
- Everything as in check 2, with the laws named in full.

| | A (π = 1) | Slow, the law | Fast, the law |
|---|---|---|---|
| Off-front movement firings per run | 163.6 | 91.9 | 33.6 |
| Difference from A (95% interval) | — | [−97, −47] | [−152, −107] |
| Runs with a lap's worth of stray firings | 63.5% | 34.5% | 12.5% |
| Survival of the trigger's front, mean (RMST) | 123.2 | 196.6 | 253.5 |
| Difference from A (95% interval) | — | [+48, +98] | [+109, +151] |
| Median survival | 29.5 | 290 | 290 |
| Fronts alive at moment 300 | 35% | 64.5% | 83.5% |
| Time to quiet | 221 | 272.6 | 292.8 |

Against what was declared:
- **C0:** arm A equals check 2's arm A run by run (0 of 200 differ).
- **C1:** both arms equal the bridge's product arms run by run (0 of 200 each).
- **E1 (suppression) and E2 (sustaining) pass at both rates.** Under the additive form slow closing passed neither.
- **E3 (moments of uptake).**
  - Runs that went dark: 102 (A), 39 (slow), 13 (fast). Dark moments stepped anyway: 14,364, 5,013 and 1,294.
  - Firings of either species after a run's first dark moment: 0 in every arm.
  - E1 with each run cut at its first dark moment passes at both rates ([−97, −45] and [−154, −108]).
  - "Time to quiet" counts dark moments, which the law does not have (T9, §11.3).

**The meld under the law** [N, after the change, measured with EP4 and EP5's code: `diag_meld_under_law.py`, `diag-meld-under-law.log`]. π by offset from the lone front, zero noise, load 0.3:

| Setting | 6 ahead | 1 ahead | Front | 1 behind | 3 behind | 6 behind | 12 behind |
|---|---|---|---|---|---|---|---|
| Slow | 0.49 | 0.98 | 1.00 | 1.00 | 0.93 | 0.77 | 0.58 |
| Fast | 0.28 | 0.98 | 0.99 | 1.00 | 0.74 | 0.41 | 0.29 |

- **Strongest link at the front.** Zero noise: 269 of 269 lone-front moments, moving −1.000 cells per moment, both rates. β = 10, 20 runs: slow 99.6% of 283 moments at −0.986; fast 100% of 732 at −1.000.
- **Relays.** Through high conductance: 95.3% (381 of 400, slow) and 97.6% (855 of 876, fast). Through low conductance: 0 of 26 and 0 of 28.
- [R] The wake now falls toward π₀, where under the additive form it rested at 0.68–0.89.
- With slow relaxation, cells 18 moments behind (6 ahead on the ring) still sit at 0.49, above the 0.42 threshold. That is why slow closing suppresses less than fast.

**Not shown.**
- One noise level and one load, the check's own.
- Why fast closing cut stray firings by a fifth under the additive form: T3 leaves it unexplained, and so does this check.

## 9. Perceived persuadability (R7 (d)) inside the law

Agent-written 2026-11-09 (CST), on Billy's message of 14:26 (verbatim in DECISIONS.md). Code: `py/perceived_law.py` (a subclass; `integrated_law.py` is unchanged). Checks: `py/test_perception.py`, 6 tests, all passing.

**What the product gate was, and what was missing.**
- §2's g_ij = π_i·π_j is a two-sided channel: both ends' hemichannels must be open. [R] It is mechanics, not knowledge: cell i does not learn π_j from it.
- But R7 (d) is about the receiver's *model* of the sender: J uses K's signal only as far as J takes K to be persuadable. That was not in the law.

### 9.1 The law

**What each receiver keeps.** For each neighbour j, receiver i keeps a perception π̂[i←j] ∈ [0, 1]. It is learned from what i can see: its own movement firings, and j's replies.
- On moments when j was eligible (had not fired in the last R moments), i counts how often j fired just after i fired (n₁, k₁) and just after i was quiet (n₀, k₀).
- The counts are discounted by ρ each moment.
- Then π̂ = clip((logit((k₁ + ½)/(n₁ + 1)) − logit((k₀ + ½)/(n₀ + 1)))/κ, 0, 1).
- κ is i's own model of how much one unit of gate lifts j's log-odds of replying: κ_f for the neighbour that receives i through w_f, κ_b through w_b.
- Until both n₁ and n₀ reach n_min, π̂ = π̂₀ (starting trust).

**The gate.** The exchange from j into i now passes g[i←j] = π_i·π̂[i←j]. Everything else in the law is unchanged, including the canonical close-then-open π law.
- **Locality.** i uses only its own firings and its neighbour's, so the cone is kept.
- **The constants.** κ, ρ, n_min and π̂₀ are constants of the perception law. When κ_f = β·w_f and κ_b = β·w_b, the cells' model is the true one.

**Settings for the checks, chosen to display the law and not fitted.**
- β = 6;
- the fast close-then-open π law;
- κ at the true values, ρ = 0.998, n_min = 10 and π̂₀ = 1.

### 9.2 What is proved and checked

**PP1 [M] (R7 (d): a sender perceived as unpersuadable is not used).**
- *Statement.* If π̂[i←j] = 0, cell i's margin does not depend on j's activity, whatever j actually is.
- *Proof.* g[i←j] = 0. ∎
- Checked over 60 moments.

**PP2 [M] (R7 (a) still holds).**
- *Statement.* Actual π_j still gates everything j takes up. So a zealot (π_j = 0) has margin G + its own load − θ − F, whatever reaches it. Its firings carry nothing from outside it, however i perceives it.
- Checked.

**PP3 [M] (perception converges to the true gate when replies are observed).**
- *Statement.* If the sender is eligible on the moments it is tested, and its baseline does not change with the receiver's firing, the empirical log-odds converge, by the law of large numbers. So π̂ converges to the gate on the sender's uptake from the receiver, g[j←i] = π_j·π̂[j←i]. That is j's own perception of i times j's persuadability.
- **Checked** on replies with known gates 0, 0.3, 0.7 and 1, from 40,000 draws each: π̂ is within 0.05 every time.
- [R] In the full law the baseline varies (fatigue, the other neighbour, the record), so π̂ tracks responsiveness but is not an unbiased estimate of the gate.

**PP4 [N] (the zealot is shut off by a receiver that can test it).**
- *Setup.* A noisy zealot at cell 12: π held at 0, and an extra load so it fires often. Background load 0.4; 800 moments; 4 seeds.
- **Result.** Its upstream neighbour (cell 13) fires for reasons of its own: the wave on its other side, and the load. So it often fires while the zealot is eligible. The zealot does not reply, and 13's perception of it falls to 0.01–0.05.

**PP5 [M] (the blind spot: a receiver driven by its sender can never test it).**
- *Statement.* If cell i fires at s only because j fired at s − 1, then j is refractory at s. So that firing of i is never a test of j.
- *Consequence.* Downstream of the zealot, cell 11 fires almost only because the zealot fired. In 800 moments it gathered at most 2 tests, below n_min, so it kept its starting trust (π̂ = 1.0). It went on taking up the zealot's noise: it replied 0.89–1.0 more often after the zealot fired than otherwise. With the oracle product gate that difference is about 0.
- The same holds for every cell in a chiral front. Each cell's perception of its *upstream* neighbour, the one that drives it, stays at its starting value. In the zealot runs, π̂[5←6] stayed at 1.0, while π̂[5←4] was learned at 0.73–0.83.
- Checked exactly (PP5): no firing of 11 that follows a firing of 12 ever finds 12 eligible.

**PP6 [M] (the likelihood is kept).**
- *Statement.* π and π̂ are fixed functions of the record, given the constants.
  - **Checked:** replaying a noisy run with its recorded outcomes reproduces every margin, the history and every perception exactly.
- So the margin stays linear in the law's natural parameters, and N2's likelihood stays exact and concave in them, for fixed perception constants.
- If instead the cells' model is tied to the true weights (κ = β·w), then π̂ depends on θ: the likelihood is still exact and differentiable, but no longer guaranteed concave.

### 9.3 What this settles, and what it does not

**What it settles.** R7 is now inside the law as both its halves, in the places R7 put them:
- actual persuadability bounds what a sender can carry (PP2);
- perceived persuadability decides whether a receiver uses it (PP1).

**What it does not settle.** Learning perception from replies shuts off a zealot only for receivers that sometimes fire on their own. It cannot protect the receiver the zealot drives (PP5). It also leaves every cell's perception of its driving neighbour at its prior.
- [R] So, as built, perception protects against zealots beside a wave, not in its path.
- Protecting the driven receiver needs evidence other than replies. Two candidates:
  - **The record.** Whether the sender's firings come with activity beyond it, which the order delivers two moments later.
  - **The sender's own firing pattern.** Whether it fires steadily as noise, or in waves.
- Neither is built. Each would be a premise.
- [R] Starting trust π̂₀ = 1 is what lets waves start at all: a receiver that began distrustful could never test its driving neighbour, and so would never let a wave through.

### 9.4 The blind spot removed (Billy, 15:00): cone-corroborated evidence and a Bayes decision

His correction: the blind spot came from letting the receiver test a neighbour only by its replies to the receiver. The receiver also has the cone's retarded record. **The law is now as follows; §§9.1 to 9.3 are the 14:26 version, kept as the record** (`mode="gate"` in the code).

**The second channel: the record [M].**
- At moment s, receiver i reads its newly arrived movement content n_M(i, s).
- It subtracts what it can account for itself: its own deposit at s, and its two neighbours' deposits at s − 1, all observed. The remainder is the residual R_i(s): deposits from distance ≥ 2, each emitted at s − d.
- A firing of a neighbour's far neighbour at s − 2 (distance 2 from i) arrives in R_i(s) exactly when that neighbour's response, at s − 1, is visible to i.
- **Tested contexts.** Each decision of the neighbour j taken at s − 2 is tested when j was eligible, i was quiet, and i's other neighbour was quiet over s − 4 … s − 2. The last condition keeps a wave receding on the other side from being mistaken for j's input.
- **Corroborated** if R_i(s) ≥ r_c = 2. A wave approaching through j arrives as a pile-up (10–13 units in the clean runs), while a single distant front delivers 1.
- None of this asks i to fire, or j to reply to i. So the refractory obstruction of PP5 cannot arise.

**Which channel tests which neighbour [M].** Each neighbour is tested through the strong coupling:
- the downstream neighbour (j = i − 1) by its replies to i, which reach it through w_f;
- the upstream neighbour (j = i + 1), the one that drives i, by its replies to its own far neighbour, which reach it through w_f and are seen by i in the record.
- The weak couplings (w_b) are not used as evidence. A responsive cell need not show much through them.

**The decision: R7 (d)'s Bayes.**
- For its tested contexts, i compares two models of j:
  - "responsive": in a corroborated context j fires with probability p₁ = p₀ + λ₁(1 − p₀);
  - "unresponsive": p₁ = p₀.
  - p₀ is estimated from the quiet contexts. λ₁ = 0.5 is i's own model of a responsive sender.
- The log likelihood ratio is r₁·log(p₁/p₀) + (m₁ − r₁)·log((1 − p₁)/(1 − p₀)), added to the prior log-odds of starting trust π̂₀ = 0.9.
- π̂[i←j] is the posterior probability that j is responsive, and the gate is π_i·π̂[i←j]. Counts are discounted by ρ = 0.999 per moment.

**Why a decision rather than an estimate of the gate.**
- In the full law the record mixes every front on the ring, so even a genuine neighbour shows only part of its possible lift. It fired in about 6 of 14 corroborated contexts with several fronts present.
- An estimate of the gate's size is then diluted: 0.22–0.25 for genuine neighbours, against 0.00–0.04 for the zealot. And dividing by the model's full lift (30 at β = 20) caps it far below 1 on finite counts.
- The decision only asks whether j responds at all, and it is robust to that dilution.

**The constants, declared, not fitted:** r_c = 2, λ₁ = 0.5, π̂₀ = 0.9, ρ = 0.999.

**PP10 [M] (the decision converges).**
- The expected log likelihood ratio per tested context is −KL < 0 for an unresponsive sender. So the log-odds drift to −∞ and π̂ → 0.
- For a sender that realizes a fraction λ of the possible lift above the break-even point (about λ₁/2 here), the drift is positive and π̂ → 1. By the law of large numbers.
- **Checked:** 20,000 synthetic contexts per case. Unresponsive gives log ratio < −20; responsive at λ = 0.4 and 0.9 gives > +20.

**PP7 [N] (the blind spot is removed).**
- *Setup.* A noisy zealot at cell 12 (π held at 0, extra load 1.0). Repeated persuasive events every 48 moments.
- *Results:*
  - The receiver in its path, cell 11, is still blind by replies: under 10 tests.
  - But the record tests the zealot on more than 10 occasions, and 11's perception of it falls below 0.01 in every seed, at β = 20 (2,400 moments) and β = 10 (1,200 moments). In the runs it was 0.000.
  - Cell 13's perception falls below 0.01 too.

**PP8 [N] (genuine neighbours keep their trust).** With no zealot, same settings: every one of the 48 perceptions on the ring stays above 0.99, at both β, in all 4 seeds. In the runs it was 1.000.

**PP9 [M] (the cone is kept).**
- *Statement.* The record channel uses only i's own reads, its own firings and its neighbours' firings.
- **Checked** at zero noise: an extra outside event at cell 12, moment 60, changes the evidence behind perception no faster than one cell per moment.
- With noise, one shared random stream shifts every later draw when any draw is added. That is a property of the simulator, not of the law, so the check runs without noise, as EP1 does.

**PP1, PP2 and PP6 hold unchanged.** R7 (d) exact; R7 (a) exact; perception a fixed function of the record, so the likelihood is kept.

**What this settles.** The zealot in the wave's path is cut off by the receiver it drives, and genuine neighbours keep their trust. R7 (d) is in the law as its own statement says: the receiver decides by Bayes under its own model of the sender.

**What it does not settle.**
- **Several fronts at once.** A receiver cannot tell which front a pile-up came through, so with several fronts on the ring the evidence is diluted. The decision still separated zealot from genuine at β = 10, where several fronts were present.
- **The constants** r_c, λ₁, π̂₀ and ρ, and whether perception should also respond to the order's content beyond movement. These are premises.

### 9.5 The sender's gate kept (Billy, about 15:56): the bridge session's T7, verified here

Agent-written 2026-11-09, on the same message.

**T7 [M], checked on this code (PP11).** Under §9.4's link g[i←j] = π_i·π̂[i←j], take a stray firing between two cells at baseline, in a moment that ticks. It is passed on when 0.965 × π̂₀ × w_f = 0.965 × 0.9 × 1.5 = 1.30 ≥ θ − G: at every load, including none, whatever the sender's own gate. Shown under both excitation forms.

**The change.** g[i←j] = π_i·π_j·π̂[i←j]. In code: `perception["link"]`, default `"sender_kept"`; `"receiver_only"` is the 14:26–15:56 record.
- **[M] It is §2's product gate times the receiver's trust.** With every π̂ held at 1, the perceiving field is `IntegratedField`, firing for firing, under noise at β = 10 and 4, both rates (PP13).
- **[M] A receiver whose trust is 0 takes nothing through that link.** The trigger's front stops at the distrusted link: its lineage is 6 moments. The order's broadcast still arrives, ungated by trust: the counter species lit cell 18 at moment 18 by reading the front's deposits. Perception gates the neighbour exchange only.
- **[M] With the sender's gate alone, under the additive form,** a stray firing passes again at load 0.3: 0.965 × 0.481 × 0.9 × 1.5 = 0.627 ≥ 0.6. Under the law's excitation it does not, at load 0.3 or none: 0.965 × 0.3 × 0.9 × 1.5 = 0.391 (PP12). The two changes together stop it.
- **[M] R7 (a), exact:** an unpersuadable sender passes nothing to either neighbour, at every moment, whatever they perceive. PP14: every one of over 500 link values was 0, at β = 20 and 10, while the zealot fired more than 20 times.

**PP1 to PP10 under the law (the law's excitation and the sender's gate): 8 pass as written; PP4 and PP7 fail.** Numbers from `diag_perception_under_law.py` and `diag_perception_longer.py`, with their logs.
- **PP4** (the 14:26 estimator). By moment 800, cell 13 gathers 8.8, 9.8, 9.4 and 11.8 discounted tests of the zealot. n_min is 10, so in three of four seeds it keeps its starting trust of 1.0. Under each change alone it passes (11.5 to 17.3 tests).
- **PP7.** Cell 11's trust in the zealot ends at 0.0000, 0.0104, 0.0872 and 0.0415 (β = 20), and at 0.0011, 0.0038, 0.0002 and 0.0132 (β = 10), against a bound of 0.01. Cell 13's ends at up to 0.25. PP7 already fails under either change alone: for example 0.17 with the law's excitation and the old link, 0.042 with the old excitation and the new link.
- **Why [N].** The zealot is silent by its own gate (R7 (a)).
  - Waves stop at it, and the ring fires less: 616 to 699 movement firings in PP4's runs, against 1,000 to 1,038 on the record law.
  - The cone channel tests it in 9 to 21 discounted contexts, against 17 to 34 before.
  - Forgetting (ρ = 0.999) holds the counts at that level: at twice or four times the record, trust at the end still ranged from 0.0000 to 0.73.
- **What is done.** PP4 and PP7 run on the record law (additive, `receiver_only`), where they pass as before. PP14 states what holds under the law instead.
- [R] Under the law, perception no longer decides what reaches a receiver from an unpersuadable sender. It is a second layer of trust over the sender's own gate.

## 10. N4 built: the hidden-state score for quadrant records

Agent-written 2026-11-09 (CST), on Billy's message of 14:26.
- **Code:** `py/quadrant_inference.py`.
- **Unit checks:** `py/test_quadrant_inference.py`, 3 tests, all passing.
- **Statistical check:** `py/check_quadrant_score.py`, with its expectations written into the file and checksummed before it ran once. Results in `quadrant-score.json` and `.log`.

### 10.1 The estimator

**The record.** Per moment, the number of movement firings and of counter firings in each quadrant: the coding data will have.

**The law.** Given a cell history up to moment s, the next moment's firings are independent Bernoulli trials, p_i = σ(θ·x_i) (N2).

**The filter.** It is fully adapted to exact counts:
1. **Weighting.** For each particle and each quadrant and species, the probability of the observed count is a Poisson-binomial probability, computed exactly by recursion. The particle's weight is multiplied by these probabilities, which do not depend on the draw. That makes this the optimal proposal.
2. **Drawing.** A configuration is drawn exactly from the law conditioned on the count, by conditional Bernoulli sampling.
3. **Scores.** Each particle carries its accumulated complete-record score, Σ (y − p)·x, along its path. Systematic resampling, when the effective sample size falls below half, copies paths and scores together.

**The estimates.**
- log p(record) is the running sum of log Σ W·(increment).
- The score is E[∇_θ log L_complete | record] ≈ Σ_k W_k S_k. That is Fisher's identity (Dempster, Laird and Rubin 1977), with path-space particle smoothing (Andrieu, Doucet and Holenstein 2010).

**[M] Properties.** For fixed records and fixed parameters, as the number of particles grows, both estimates converge to the exact quantities. For finite particles, path-space smoothing is consistent but biased, and its variance grows with the record's length as paths coalesce.

### 10.2 Checks

- **QI1 [M].** The conditional draw is exactly the law given the count. On four cells, for every count, 40,000 draws match the exact conditional probabilities within 0.01, and the count probability matches to 12 places.
- **QI2 [M] (exactness).** If every cell is its own group, the draw is forced. Then the filter's log p(record) and score equal N2's exact log-likelihood and gradient to 8 places, on a 60-moment record at an arbitrary parameter point.
- **QI3 [M].** A quadrant record is more likely than any one cell history behind it: log p(quadrant record) > log L(cell record). Many histories fit one record.

**The statistical check, as declared.**
- *Setting:* β = 6, χ = 0.5 and load 0.3 (KI4's setting); 100 moments; 40 fresh seeds (6000–6039); 128 particles.

| | At the truth | With β·w_K raised by 1 |
|---|---|---|
| Records where the filter lost every particle | 1 of 40 (6039) | 3 of 40 (6001, 6002, 6036) |
| Mean score on β·w_K, from quadrants (± standard error) | −2.63 ± 1.28 | −12.29 ± 1.05 |
| The same records, exact, from every cell | +0.49 ± 0.51 | −10.14 ± 0.65 |

- **Q1 (mean zero at the truth, within 4 standard errors, components 0–5): passes.** The quadrant scores' z-values are −2.66, −2.05, +2.48, +2.52, −3.52 and −2.64.
- **Q2 (points back on the chiral weight, more than 3 standard errors): passes.** −12.29 ± 1.05, that is 11.7 standard errors.

### 10.3 What the check also shows, plainly

**1. A finite-particle bias.**
- Q1 passes by its declared margin of 4 standard errors. But every one of the six components sits 2.0–3.5 standard errors from zero.
- The same records' exact cell-level scores sit within 2 standard errors in five of six components.
- So at 128 particles and 100 moments, the filter's score carries a bias of the order of two to three of its own standard errors. This is the known bias of path-space smoothing.
- It shrinks with more particles, or with a smoother whose paths do not coalesce (forward-filtering backward-smoothing). Neither was run.

**2. How much information the quadrants keep on the chiral weight.**
- **[after the run]** The raw ratio of the two mean scores at the wrong value, 1.21, is inflated by that bias.
- Subtracting each estimator's mean at the truth gives about 0.91: −9.66 from quadrants, against −10.63 from cells.
- [R] So, locally, the four quadrants keep roughly nine tenths of the record's information about the loop's direction.

**3. Particle loss.**
- The filter lost every particle on 1 to 3 of 40 records. Exact counts can rule out every particle's past, for example when a quadrant shows more firings than any particle has eligible cells.
- Those records are counted and left out, as the file declared before the run.
- A larger filter, or one that looks one moment ahead, would lose fewer.

**4. A pre-run crash, disclosed.**
- The first attempt crashed at record 6008 (14:34) on a bug: zero-weight particles' histories fell out of step. No result was produced.
- The fix (zero-weight particles are skipped), and a clause counting records where every particle dies, were added at 14:35. The file was re-checksummed and then run once.
- The check file's note of that fix says "15:0x"; the actual time was 14:35.

**For data.** The score of a quadrant record can now be evaluated, with these properties:
- it is exact as the number of particles grows;
- it is biased at the size run here;
- it is clearly informative on the direction of the loop.

Using it to fit is fitting, through the ml-pipeline gates.

### 10.4 Billy's corrections (15:00), and what they fixed

**1. The particle deaths were a float bug, not the model. §10.3's explanation was false.**

*Billy's proof:*
- With R = 3, no cell fires twice in three moments. So every particle has the same number of eligible cells in a quadrant, L = 6 − (C(s−2) + C(s−1) + C(s)) ≥ C(s+1). No count can rule out a particle.
- The deaths came from computing 1 − σ(η): above η ≈ 36.7 it rounds to exactly 0, where the true value σ(−η) ≈ e^{−η} is tiny but positive. A particle that needed a near-certain cell to stay dark got weight zero.
- **Confirmed [after the run]:**
  - On record 6039 the law reaches η = 56.
  - 1 − σ(40) evaluates to 0.0, where σ(−40) = 4.2×10⁻¹⁸.
  - No quadrant ever double-counts a cell over three moments (0 cases in 97 moments).

*The fix.* Each cell's q = σ(−η) is now passed separately to the conditional sampler (`quadrant_inference.py`; QI4 checks it). The four records that died now all survive.

**2. Fixed-lag smoothing, and Rao-Blackwellization, both built.**
- **Fixed-lag smoothing.** The filter can lock each step's score increment at a lag L, averaged over the particles alive at that point, before their paths coalesce (`lag=L`). With every cell observed it is exact at any lag (QI6).
- **Rao-Blackwellization.** The filter can replace each step's drawn increment Σ (y − p)·x by Σ (π_i − p)·x, with the exact inclusion probabilities π_i = P(y_i = 1 | count) (`rb=True`; QI5 checks them).
- **[M] Why Rao-Blackwellizing with the step's own count is not, on its own, the score.** Σ (π_i − p_i)·x_i is exactly ∇ log p(y_t | x_{t−1}). The complete-record step score is that, plus ∇ log p(x_t | x_{t−1}, y_t). The second term's mean given the *whole* record is not zero, because later counts carry information about which cells fired at t. So it is declared below as expected to be biased.

**3. The declared check, rerun: `py/check_quadrant_score_2.py`.**
- Expectations written into the file and checksummed (e8bd120c…) before it ran once.
- Same 40 records (seeds 6000–6039), 128 particles. Three filters:
  - A: path-space;
  - B: fixed lag 10, the primary;
  - C: fixed lag 10 with Rao-Blackwellized steps.

| | Result |
|---|---|
| **Q0, no particle deaths** | **Passes:** 0 of 40 records lost, in every filter, at both points |
| **Q2, points back on β·w_K** | **Passes:** B gives −12.59 ± 1.01. The quadrants keep 0.94 of the cell-level information on β·w_K, net of each estimator's mean at the truth |
| **Q1, B unbiased at the truth** | **Fails:** z = −3.03, −2.02, +2.42, +2.68, −3.68 and −2.54; paired against the exact cell scores, 3 components beyond 3 standard errors |
| A, reported | The same bias: z = −3.03, −2.04, +2.40, +2.62, −3.72 and −2.53. A and B agree to within 0.5 in every component |
| C, reported | Biased as declared: 3 components beyond 3 standard errors |

**So Billy's diagnosis of the bias did not hold.**
- Fixed-lag smoothing left it unchanged: B and A agree to within 0.5 in every component (−3.35 against −3.34 on β·w_S).
- So the bias does not come from paths coalescing.

**4. Where the bias comes from [after the check, diagnostic].** `diag_particles.py` reran 20 of those records (6000–6019) with filter B at 512 particles against 128, paired with the exact cell score.

| Component | 128 particles | 512 particles |
|---|---|---|
| β·w_S | −1.91 | +0.50 |
| β·w_K | −1.97 | −1.16 |
| β·(G−θ) | +9.3 | +4.2 |
| β·κ_E | +26.0 | +2.6 |
| β·κ_K | −8.6 | −5.8 |
| β·φ | −55 | −26 |

- At 512 particles every component is within 2.2 standard errors.
- The bias roughly halves at four times the particles. It is the finite-particle bias of the *filtering* approximation itself: 128 particles represent too few of the hidden cell configurations behind each moment's counts.
- It is not a systematic error. QI2 shows the filter is exact when every cell is seen, and the bias shrinks with more particles.
- **The remedy is more particles.** A declared check at 512 particles on 40 fresh records follows below.

**5. The declared check at 512 particles (`py/check_quadrant_score_3.py`, sha256 706d7808…).**
- Expectations written into the file and checksummed before it ran once.
- Fixed lag 10, 512 particles, 40 fresh records (seeds 6040–6079) that the diagnostic never saw; truth only.

**Result:**
- **Q0 passes:** 0 of 40 records lost particles.
- **Q1 passes:** every component within 3 standard errors at the truth. Alone: z = −2.26, −2.02, +1.75, +0.43, −0.62 and −2.14. Paired with the exact cell-level score: z = −1.62, −0.88, +2.28, +1.21, −0.23 and −2.35.
- **What the pass alone does not show.** The two largest paired residuals keep the 128-particle bias's signs, smaller: G − θ +6.0 and φ −40. So a finite-particle bias of shrinking size may remain. For data, use at least 512 particles and check stability at more.

**So, for this section:**
- the particle deaths are fixed (0 in every run since);
- the score is unbiased within the declared tolerance at 512 particles;
- it points back clearly on the loop's direction;
- the quadrants keep about nine tenths of the cell-level information on it.

The remaining caveat is ordinary Monte Carlo: use enough particles, and check stability.

### 10.5 The filter under endogenous persuadability (Billy, about 15:56)

Agent-written 2026-11-09.

**What was built.** `particle_filter(..., pi_law=..., pi_phi=0.15)`.
- Each particle carries its own π along its path, recomputed by `kinetic_ising.pi_update` exactly as `decisions_pi` recomputes it from a full record.
- The gate's fatigue φ is held fixed (π-E4).
- The features are `decisions_pi`'s.
- The trigger must carry its amplitude, (moment, cell, amplitude), since it opens the gate.
- With `pi_law=None` the filter is the π = 1 filter, unchanged: the first three records of `check_quadrant_score_3.py` reproduce bit for bit (`py/reproduce_quadrant_score_3_head.py`, `reproduce-quadrant-score-3-head.log`).

**Checks.**
- **QI7 [M].** With every cell its own group, the filter equals the exact likelihood and score of `decisions_pi`, to 8 places. Checked with path-space and with fixed lag 5, for three laws: the law fast, the law slow, and the additive form slow.
- **QI8 [M].** With the gates held open, it equals the plain filter exactly on a quadrant record.
- **QI9 [N]: one hidden pair, against the exact likelihood.** Cells 5 and 6 form one group; every other cell is observed.
  - The consistent histories are enumerated: 2,048 assignments, of which 32 respect refractoriness. The true history carries 97% of the probability, so this is a weak test.
  - Over 40 runs at 16 particles, mean Ẑ/Z = 1.008 with standard error 0.046.

**What failed first** (`diag_filter_endogenous_particles.py`, `diag-filter-endogenous-particles.log`, which also reruns QI9's enumeration). QI9 was first written as QI3's analogue: the quadrant estimate should exceed the cell-history bound at 128 particles. It failed. On 60-moment records at β = 6:

| Record | Cell-history bound | 128 particles | 512 | 2,048 |
|---|---|---|---|---|
| Seed 23 (402 firings) | −113.9 | −149.2, −141.2 | −116.2, −114.7 | −109.5, −117.0 |
| Seed 22 (451 firings) | −163.9 | −206.6, −421.8 | −307.5, −248.8 | −180.9, −195.0 |

- [R] The estimate of Z is unbiased (QI9), but its log is biased low by far more than at π = 1. A hidden placement feeds the gates, and through them every later exchange.
- For quadrant records under endogenous π, use thousands of particles at least. No declared check has sized this yet.

**Not built.** Perception in the filter. The number of moments per window as a hidden quantity (T6, §11.3).

## 11. The bridge session's other results, verified on this code (Billy, about 15:56)

Agent-written 2026-11-09. Sources: `notes/bridge-20261109/PROOFS-FOR-THEORY.md` (T5, T6, T8, T9, §8), `CLOCK-ALIASING.md` (A1 to A7) and `COMPASS-ENCODER.md` (E1 to E10), each read in full. Their code was imported read-only and nothing in that folder was changed. Their 53 tests were rerun on this code before and after the changes (§11.5).

### 11.1 T5: the co-moving frame is time-homogeneous [M]

- The law is the same rule at every cell, with endogenous persuadability, fatigue, the order's record, both species and noise. So turning the trigger and the noise k cells turns the whole history k cells.
- Hence the state seen from the frame that turns one cell per moment, y(s) = S^(−s)·x(s), is a time-homogeneous Markov chain, with kernel Q(y, y′) = P(y, S·y′). This holds whether or not a front is steady, and while the gates drift, provided the state includes fatigue, the gates and the order's record.
- *Proof.* Every term depends on other cells only through ring distance and which neighbour is upstream. ∎
- *Check (PX8, this code).* The noise is written as a table and turned with the trigger. At β = 10 and 4, both rates, turns of 5 and 17 cells, both species and every gate agree after the turn, exactly.
- **What it corrects.** §8.2 and UNIFIED-MODEL §6.6 said the co-moving chain is time-homogeneous only in a steady front's frame. The premise holds always: drift is motion inside one chain. The obstacle to a co-moving PCCA+ decomposition is the size of the state, not principle.
- **What it gives.** The lean's autocorrelation has the same size in both frames, and the phases differ by 15° per moment of lag. So a slow real mode of the co-moving chain is a slow rotating mode in the lab, and the noise runs' memory number (§9 of UNIFIED-MODEL) measures it [R].

### 11.2 T8 and the two-anchor spectral encoder

**T8 [M] (opposite anchors do not fix the direction).** The mirror about the axis through 0° and 180° leaves channels at 0° and 180° in place, and by N5 the mirrored placement with the chiral weight negated has the same likelihood. So two anchors fix the direction exactly when they are neither at the same place nor opposite.
- *Check (CE4, this code, endogenous π).* The mirrored record scores the same as the record with β·w_K negated, to 8 places, and more than 5 log-units lower without the negation. Cells 0 and 12 stay where they are; cell 18 goes to cell 6.

**The encoder** (`py/compass_spectral.py`, standard library). Compute the predictor K = C₁C₀⁺ from a channel record (C₀ and C₁ over the same moments), set aside the eigenvector nearest the constant mode, and take the one of largest real part with positive imaginary part. Its angles are the channels' compass places, up to a turn and a mirror. Two anchors, not equal and not opposite, fix both. The sign of the eigenvalue's imaginary part, reversed if mirrored, is the direction.
- **E3 [M]** (CE1): the law's coupling has eigenvalues 2w_S·cos(2πk/n) + 2i·w_K·sin(2πk/n), to 1e-12.
- **E3–E5 [M]** (CE2): on 90 shuffles at χ = 0.5, −0.5 and 0.2, every channel is placed, the direction is the sign of w_K, and the circulation is 2n·w_K.
- **E4 and T8 [M]** (CE3): anchors at 0° and 180° fit both placements equally; each of the other 22 second anchors fixes the placement and the direction.
- **E8 [M]** (CE5): one front at zero noise gives the shift, with eigenvalue e^{i15°}.
- **E8 [N]** (CE6, the law, β = 10, 3,000 moments, six records): 144 of 144 channels placed; direction right in 6 of 6.
- **E10 [N]** (CE7, windows of 1 to 4 moments, 6,000 moments, three records): direction right in 3 of 3. **Declared and failed:** at least 90% of channels placed. It placed 0.875, 0.833 and 0.917, against 1.000 in the bridge's run with π = 1, 9,000 moments and six records. Kept in the suite as an expected failure (CE7b).
- **Cross-check against numpy, once** (`diag_compass_windows.py`, `diag_compass_numpy.py`, with their logs). Run with the boyd-jeff project's existing venv, used as a reference only. On the CE7 records, the predictor here agrees with the bridge's to 3e-15 and the eigenvalues with numpy's to 4e-15. The bridge's own encoder places the same shares. The shortfall belongs to these records, not to the code.
- **The first draft's bug.** C₀ was taken over all moments and C₁ over one fewer, so K was not the least-squares predictor. CE5 caught it. Fixed.
- **Not built here:** the delay ruler E7, and E6's error bound (checked in the bridge's tests only).

### 11.3 Reading calendar windows: A1 to A7, T6, T9

**Proved there and checked here (`py/clock_gate.py`: `arc_clock`, `forbidden_firings`, `window_synergy`; CG6–CG9).**
- **T9 and A1 [M]: moments tick only on uptake.** With every gate above zero, uptake is zero exactly when no cell is lit and no event waits. Then no moment ticks and nothing fires, at any noise and load.
  - CG6: 500 windows, 0 moments and the state unchanged, at (β = 20, G = 0.6), (10, 0.3) and (4, 0.3). The same rings stepped 300 moments without the clock fire.
  - On a noisy run, uptake was positive exactly when some cell was lit, at every moment.
- **A3 [M]: the arc clock.** At zero noise the longest lit arc of the movement species is at most the window's moments, and equal to them when the trigger's front lives through the window. CG8: 558 windows in six records, 191 of them holding two or more moments.
- **A5 [M]: firings the law forbids.** Given the moments a window held, a cell fires at most ⌈N_t/(R + 1)⌉ times in it, and cannot fire in the next window when N_t + N_{t+1} ≤ R + 1.
  - CG7: the law under the declared clock, β = 20, 10 and 4: 0 violations.
  - The same ring with no refractoriness: more than 20.
  - So, given the clock, a wave and a branching cascade separate with no fitted parameter.
- **A6 [M]: synergy is capped by coincidence.** CG9: exact enumeration of timings. The two-neighbour contrast read from windows of n moments is log(1 − (1/n)(1 − e^I)), between the moment contrast I < 0 and 0, and at least log(1 − 1/n).

**Checked in the bridge's tests only, rerun on this code before and after the changes.**
- **A2:** a front becomes a jump of N_t cells per window.
- **A4:** calendar refire ratios above 1 for a refractory cell under a busy-follows-busy clock.
- **A7:** single-moment windows are the moment record.
- Its declared runs on the law, before the product form: calendar refire ratio above 1 in all 16 settings (1.3 to 23); 0 forbidden firings in about 154,000 chances under the true clock.

**T6 (windows are not moments) [N].** Under the uptake clock, take each non-empty window for one moment. The exact likelihood's score at the true parameters is then off by up to 27 standard errors (bridge, 30 records at β = 20).
- Rebuilding moments from the arc clock is exact at zero noise for the movement species, but leaves two components more than 5 standard errors off under noise.
- On the law as it now stands, the bridge's own test reads 19.5 standard errors in its largest component, against its bound of 20 (§11.5).
- So window counts cannot be fed to N2 as moments. The number of moments per window must be inferred, or bounded below by the arc. Not built.

**What T9 qualifies.**
- The untriggered twins of the noisy runs (UNIFIED-MODEL §9.4, §9.5) were stepped without the clock, before 12:52. Under P-Mom every twin has no moments.
- "Time to quiet" counts dark moments.
- The persistence checks step dark moments too, but at their settings nothing fires after a run first goes dark (E3 of §8.7), so their counts and survival stand.

### 11.4 The junction premise: which citation supports which sentence

Read here: four abstracts, in OpenAlex, and PubMed for the fourth.
- Spray, Harris & Bennett 1981 (doi 10.1085/jgp.77.1.77): steady-state junctional conductance "decreases as a steep function of transjunctional voltage of either polarity", and is insensitive to the inside–outside potential.
- Lin, Crye & Veenstra 2003 (doi 10.1161/01.RES.0000093379.61888.35): connexin43 junctional conductance falls 50% to 60% during a simulated ventricular action potential, and recovers as the transjunctional voltage returns toward 0.
- Henriquez et al. 2001 (doi 10.1016/S0006-3495(01)75859-6): in simulation, tight coupling changes junctional resistance little during propagation; poor coupling raises it, adding delay and block.
- Haas, Zavala & Landisman 2011 (doi 10.1126/science.1207502): long-term depression of electrical synapses after coordinated burst firing, asymmetric by direction of use.

**[M] What this means for the law.**
- In the law every decision is taken by an eligible, dark cell, and every exchange that enters it comes from a lit neighbour. A gate that depends only on whether the two cells differ is the same factor on every such exchange, the same as rescaling w_f and w_b, so it cannot tell a front from a stray firing.
- What tells them apart in the law is a cell's own history of fatigue and excitation: use-dependent coupling, Haas et al.'s finding.
- His words of 13:56 have junctions "voltage-gated and fatigue-gated". The first three papers are the voltage half; on this ring, as a mechanism, that half is a rescaling of the weights. Haas et al. are the fatigue half, and that is the half the law's gate uses.

This sorts citations; it asks no change to the law.

### 11.5 The bridge's own tests on the law as it now stands

Rerun after the changes: `test_clock_alias` 12 of 12, `test_compass_encoder` 14 of 14, `test_canon_sync` 6 of 6. `test_for_theory`: 14 of 21; the 7 failures are what the new defaults change.
- **They describe the additive law or the old link, which are now the record:**
  - T1: the stray cell's gate opens to 0.481;
  - T2: under the law a stray firing starts a wave;
  - T3: no cell rests below the threshold;
  - T7, `test_T7_under_the_perceived_gate_…`: it runs at no load.
- **Their alternatives were built on the additive base:**
  - T4: the no-self-read variant subtracts from what is now a product and takes the gate to 0.055;
  - T7, `test_T7_sender_kept_and_product_form_together_…`: the sender's gate "alone" now runs with the multiplicative excitation, so it no longer relays under load.
- **A statistical bound, on records of a different law:** T6 reads 19.5 standard errors, against its bound of 20.

`test_canon_sync`'s K3 and K4 first errored: this folder's new encoder module was named `compass_encoder` and shadowed the bridge's on its import path. It was renamed `compass_spectral`, and both pass.
