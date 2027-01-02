# The law of motion: how the collective moves in the space

Agent-written 2026-11-08 on Billy's order: "if there is no rule of motion then you should absolutely figure out what the rules of motion are and what the dynamics are. we are talking about a collective consciousness of sorts, yes? there's a fuck ton of work on gradients and eigenvectors and the like and neural networks. figure it out. stop coming back to me with incomplete models".

This adds the dynamics to model version 8 (`THE-SPACE.md`), replacing its line "Dynamics stay open, with 'stays put' the default". It rests on research pass 5 (`survey-20261108/pass5-dynamics/`, reports D1–D4).

Numerical checks: `py/dynamics.py` and `py/test_dynamics.py`, 14 tests; the whole suite is 116 tests, all passing. Tags, as in THE-SPACE:
- [S] stipulated, with Billy's words;
- [M] proved, or a cited standard theorem;
- [N] shown numerically for the stated parameters;
- [D] declared convention;
- [I] interpretation.

## 0. The answer in plain words

The collective is a recurrent network of agentic cells sitting on the compass of its exchange loop. Each cell is excitable: a big enough push lights it, it lights its neighbour further along the loop, and then it tires and rests.
- **Weights.** The network's weights split into two parts, the same split the free-energy literature makes for any steady flow (Helmholtz):
  - A symmetric part pulls everything toward attractors. Those attractors are the agentic cells, each with its reference state. With this part alone the network has an energy and can only settle, never cycle (Hopfield).
  - A directed part pushes along the loop, outside → input → inside → output → outside. That part alone makes the cycle.
- **Facts.** They are probability clouds inside the cone. A cloud moves only when the cells it belongs to are active: activation is the clock.
  - Each moment, probability moves at most one neighbouring cell, so nothing ever leaves the cone.
  - Active cells pull clouds toward their reference states and round the loop. When everything is quiet the clouds hold still.
  - That is why "stays put" beat every rule on the sparse Black Lives Matter record. The law predicts it instead of being refuted by it.
- **A.** A is the balance the whole thing returns to. The loop's own law has the balance as its unique resting state, and the compass directions are exactly that law's eigenvectors.
- **Phase** means where in the cycle something is.
- **Waves** are the cycle's complex modes, real and classical.
- **Markov traces** are the finite-speed paths the clouds and the activation leave as they go round.

## 1. Premises

- **P1–P3** of `PROOF-HORIZONTAL-PLANE.md`: the bounded system, the shares, and A defined by the structure alone. P1 already says influence runs E → S → I → O → E.
- **P5 [S] The clock.** Billy, 2026-11-08: "i'm already certain that "moments" in the model do not necessarily represent moments across time".
  - A moment is a unit of operational time, ds = (k₀ + k₁·activation) dt: a week of quiet is almost no moments, and a week of uprising is many.
  - Calendar time t is kept only to place dated events. This answers D3's open question (which clock) from his ruling, without a new one.
- **P6 [S] Finite speed.** Billy, 2026-11-08: "consistent with relativity in timespace"; P4 of the horizontal proof.
  - In one moment a fact's probability moves at most to a neighbouring cell of the space.
  - D3 showed that only this, or motion that keeps its heading, gives a strict cone. Diffusion (Fokker–Planck) leaks mass outside: 61% after one relaxation time on the compass.
- **P7 [S] Cells.** Obelisk's definition, adopted: an agent is "a cluster of content whose expressions form a pattern with a reference state as an attractor... returns to it when disturbed". Billy ruled that each cell holds a "Wave amplitude" (2026-11-07).
- **P8 [I] Cells are excitable.** A cell lights past a threshold, then tires (a recovery variable), then rests.
  - This is the one premise taken from the literature rather than from Billy.
  - Every movement source in D4 describes the same skeleton: a trigger, a rise, a peak, a countermovement and a lull, with no fixed period (Tarrow; Koopmans; Oliver & Myers; McAdam; Meyer & Staggenborg; Downs).
  - That is the textbook signature of an excitable system with memory.

## 2. The loop's own law: A is its attractor and the compass is its eigenbasis

**Theorem 1 [M].** Suppose a fact's content moves only along the loop: from each part to the next at rate k⁺, and back at rate k⁻. Suppose too that the rates do not depend on which part is which; that is P3 applied to the law.
1. The lean obeys dℓ/ds = −[(k⁺ + k⁻) + i(k⁺ − k⁻)] ℓ exactly, with ℓ = (p_E − p_I) + i(p_O − p_S).
2. The lean therefore turns clockwise round the compass in loop order and shrinks toward A at the same time.
3. The law is circulant, so its eigenvectors are the Fourier modes of the four parts. Mode 1 is the lean itself: the compass directions are the eigenvectors of the dynamics.
4. The unique resting state is equal shares with lean 0, which is A.

*Proof.* The compass arrow of the next part along the loop is −i times the arrow of the current part (E = 1, S = −i, I = −1, O = i). Substitute the transfers into ℓ = Σ p_k u_k. A circulant matrix is diagonalised by the discrete Fourier basis. ∎ (Checked: `test_lean_turns_and_shrinks_exactly`, `test_compass_is_the_eigenbasis`, `test_balance_is_the_attractor`.)

If the rates differ by part, the resting state is off centre (checked). That is the case PROOF-HORIZONTAL-PLANE flags, where A is a stored setpoint rather than a balance.

**This is the Helmholtz decomposition of D1 in its simplest case.** For any steady flow, the drift splits into a gradient part, which climbs the resting density toward A, and a solenoidal part, which circulates along its contours (Friston 2019; Da Costa, Friston, Heins & Pavliotis 2021, Lemma B.1). Here the gradient part is the decay k⁺ + k⁻ and the solenoidal part is the rotation k⁺ − k⁻.

**The direction is not free.** D1 found that the blanket alone fixes the loop as the only route but not its direction. The direction comes from P1's "influence runs E → S → I → O → E", read as net transport going forward along the loop. D1 confirmed that the sign then follows in 3,000 of 3,000 random systems.

**Refinement to PROOF-HORIZONTAL-PLANE, Proposition 2 [M] (from D1).** The half-turn keeps the loop's direction. Each of the two separate swaps (inside with outside only, input with output only) keeps inside apart from outside but reverses the direction. So they are symmetries of the boundary, not of the law.

## 3. Why the cycle cannot live in the probability of four parts

**Theorem 2 [M] (Barato & Seifert 2017; exact for uniform rings, checked; conjectured in general).** For probability moving round a ring of N parts, the slowest rotating mode turns at most cot(π/N)·tanh(𝒜/2N) radians per e-fold of decay, where 𝒜 is the loop's driving.
- On the four parts of the compass that is at most 1 radian, less than a sixth of a turn before the phase is forgotten.
- Checked exactly on uniform rings, and on 200 random four-part rings (`test_four_parts_cannot_cycle_coherently`).

**Consequence [M]:** a movement that goes recognisably round its loop cannot be the probability of facts flowing between four cells. D2 found the same trade-off on the cone grid: the stronger the drive, the more the cells blur. The cycle has to live somewhere that is not a probability-conserving linear chain. That is the activation network (§5). This is why the model has two layers and not one.

## 4. Probability: where facts are

**The law [D]: a cloud chain on the cone grid.** This is D2's law, implemented in `dynamics.Grid`, `grid_generator` and `sparse_rates`.
- **The cells of the space:** depth level j at y = 1 − 2j/L; ring r ≤ j, with drawn lean r/L; sector k of N. Lean ≤ c·depth holds by construction.
- **Moves:** only to nearest neighbours: one ring, one sector, or one level.
- **Rates:**
  - The gradient part is κ·min(1, e^{−ΔU}) (Metropolis), which is reversible with respect to e^{−U} and never above κ, so speed is bounded in operational time as well as per moment. (D2 used κ·e^{−ΔU/2}, which has the same resting cloud but unbounded rates; the page hung on it.)
  - The loop push γ·r acts on the move one sector further in loop order. It is solenoidal and breaks detailed balance.
- **One fact's potential:** U_f(x) = α|ℓ(x) − b_f|² + u_y(y(x) − y_f)² − Σ_J β·m_fJ·a_J·exp(−|ℓ(x) − w_J|²/2s²).
  - **b_f** is the fact's anchor, its own reference lean. This is Friedkin–Johnsen anchoring (D2).
  - **y_f** is its presupposition height, read from the record (§7).
  - **w_J** is cell J's reference lean at that depth: 0.8 of the reach, in the cell's compass direction.
  - **m_fJ** is the fact's membership in cell J, and a_J is J's activation.
- **The clock** is P5: the cloud advances by ds = (k₀ + k₁ Σ_J m_fJ a_J) dt.

**Theorem 3 [M].**
1. **Inside.** Every cell of the grid is inside the cone, so no probability is ever outside: THE-SPACE Theorem 2.2 imposed on the motion.
2. **Finite speed.** From A, the support grows by at most one move per moment.
3. **A is the centre.** If U is unchanged by the half-turn, the stationary cloud's mean lean is 0, by the same argument as PROOF-HORIZONTAL-PLANE Theorem 3. The cloud surrounds A; D2 found that only 0.003 of the mass sits on A itself.
4. **Circulation.** The stationary probability current round the loop is zero exactly when there is no loop push, and positive in loop order when there is.

(Checked: `test_every_cell_is_inside_the_cone`, `test_finite_speed`, `test_half_turn_symmetry_centres_the_stationary_cloud_on_A`, `test_circulation_needs_the_loop_push`.)

**Agentic cells in the probability layer [M, N] (D2).** The cells are the chain's metastable sets, found from its slowest eigenvectors (PCCA+).
- **D2's run:** four wells at the poles, L = 3, N = 8, β = 6, γ = 0.3. The slow timescales were 203, 203 and 110 moments, then a gap down to 25.
- **The cells found:** four, whose reference states are exactly the well bottoms, with memberships of 0.905 to 0.957.
- **Return after a disturbance:** the most probable state goes back to the cell's reference within about 20 moments, while leaving the cell takes about 70 or more.

That is Obelisk's agent, "returns to it when disturbed", as an eigenvector statement.

**Quiet means stays put [N].** On the activation clock a quiet year moves a cloud by a total variation of under 10⁻⁶. An active output cell moves an inner fact's cloud by 0.27 in 4 moments, from 180° to about 88°, in loop order, without leaving the cone (`test_quiet_clouds_stay_put_and_active_cells_pull_them_round_the_loop`).

## 5. Activation: the collective network

**The law [D], in `dynamics.run_activation`.** Each cell J has an activation a_J in [0, 1] and a recovery v_J:
- τ_J·da_J/dt = −a_J + σ( Σ_K W_JK a_K + u_J(t) − g·v_J − θ );
- τ_v·dv_J/dt = a_J − v_J.

Here σ is the logistic curve, u_J are outside events and θ is the threshold. This is the Wilson–Cowan rate network with adaptation, the standard excitable neural population (D2).

**W = S + K, the Helmholtz split at the level of the network [I].**
- **S (symmetric):** each cell's cohesion. This is the Hopfield part, and it gives the cells as attractors.
- **K (directed):** weight w_f from each part to the next along the loop (E → S → I → O → E).
- **The countermovement C**, at the outer-input link (315°):
  - it is excited by output;
  - it inhibits output and the inside;
  - it presses on input.

  This is the half-turn reading of D4, and the predator–prey pair (D4 L3): an inhibitory return link, which D1 found is what lifts a loop past the coherence bound.

**Theorem 4 [M] (Hopfield 1984; Cohen & Grossberg 1983).** If W is symmetric and there is no recovery, E(a) = −½ Σ W_JK a_J a_K − Σ(u_J − θ) a_J + Σ ∫σ⁻¹ never rises along a trajectory, for any positive time constants.
- So the network can only settle into attractors (the cells). It cannot cycle.
- *Proof:* dE/dt = Σ_J (σ⁻¹(a_J) − h_J)(σ(h_J) − a_J)/τ_J ≤ 0, because σ is increasing. ∎ (Checked: `test_symmetric_network_has_an_energy`.)
- Hence a cycle needs K ≠ 0: broken symmetry, the network form of broken detailed balance.

**Proposition 5 [N].** The parameters are declared, set by hand to show the law, and not fitted: w_f = 9, w_s = 4, w_c = 12, w_i = 6, θ = 5, g = 8, τ_v = 5, and τ = (E 2, S 0.5, I 1, O 4, C 3) weeks. One outer event (height 8 for 4 weeks at E) gives:
- peaks in loop order: E at 6.0, S at 6.0, I at 7.0, O at 7.8, then the countermovement at 9.5;
- an activation centroid that travels −269°, three quarter-turns in loop order;
- then the lull, with every cell back below 0.02.

A second event later drives a second turn (−629° in all). If the same total weight is made symmetric (no direction), the excursion stalls at input: the inside peaks below 0.3 and there is no turn in loop order (`test_one_outer_event_drives_one_turn_in_loop_order`, `test_the_turn_needs_the_loop_drive`, `test_the_excursion_escapes_the_four_part_bound`).

**Why the network escapes Theorem 2 [M].** The bound is for probability-conserving linear chains. The activation network is nonlinear, excitable and has an inhibitory return, so it can go most of the way round while staying lit and then rest. The probability of facts obeys the bound; the collective's activation does not. That is the division of labour.

**Agentic cells in the activation layer [I].** They are the attractors of S, each with a reference state: its well in the probability layer and its rest state in the network. A cell "returns to it when disturbed" in both layers (D2's metastable sets; Theorem 4's attractors).

## 6. Phase, waves and Markov traces

- **A cell's phase [D]:** its place in its own excursion, φ_J = atan2(v_J − v*, a_J − a*), going rest → rising → lit → tiring → rest. This is the standard phase of an excitable unit.
- **The probability layer's phase [M] (D2; Thomas & Lindner 2014):** the argument of the slowest complex right eigenvector (Koopman mode) of the cloud chain. With rotational symmetry it equals θ − ω₁s: where on the loop the cloud stands (D3). At A it is undefined, because A is the centre with no phase.
- **A cell's wave amplitude [M] (D2):** W_J = c_k⟨ψ_k, χ_J⟩, the start's coefficient on mode k times that mode's loading on cell J. This is Billy's "Wave amplitude" per cell.
  - It is a complex number: its modulus is how much of the cycle the cell carries, and its argument is when.
  - In D2's run the four cells' amplitudes have equal modulus with arguments 90° apart, so occupation passes the cells in loop order.
- **What a wave is, honestly [M] (D3):** the density is a sum of the chain's modes, p(s) = π + Σ_k c_k φ_k λ_k^s. The complex pairs are classical oscillating components with a real meaning.
  - A quantum (Lindblad) version adds only coherences.
  - Those coherences can be seen only under an intermediate measurement: D3 simulated an interference term of 0.32 at weak dephasing, falling to 0.0014 at strong dephasing, where it equals the classical chain.
  - So the model draws the classical waves. The quantum reading stays a testable alternative.
- **Markov traces [D]:** finite-speed sample paths of the cloud chain, and the path of the activation round the compass. Both are drawn as fading lines, with no dots.

## 7. Height: the ratchet

The law does not move heights [D]. Height is "how much else rests on this", a count over the record's rests-on relation (THE-SPACE §1), so it changes only when what rests on a fact changes.
- An excursion deposits new facts at the floor: statutes and holidays (D4 L4).
- Those new facts come to rest on the claim, so the claim rises: in D4's coding, systemic injustice goes −0.71 (2013) → −0.14 (2014–18) → +0.43 (from 2020).

Rotation in the plane, the slow rise of what is presupposed, and sediment at the floor together make the motion a helix (D4). Downs's raised baseline after an issue cycle, and Baumgartner & Jones's long stasis broken by jumps, are this ratchet.

## 8. What the law predicts, and what would make it wrong

**Predictions:**
1. Activation peaks in loop order after a trigger: outer event, then input, inside, output, then the countermovement. In 2020 D4 found the hashtag peaking at day 3, the streets on day 12 (June 6), opinion at about 2 weeks, laws at 6–13 months, and Juneteenth at 13 months.
2. The countermovement lags the movement's output. Republican support fell from about 40% to 19% from June to September 2020, after the June peak.
3. There is no intrinsic period: each trigger gives one excursion, and the gaps between waves follow the triggers.
4. Weekly changes are heavy-tailed (kurtosis well above 3), and stays-put wins at short lags and in quiet stretches.
5. Probability current runs round the compass in loop order, not against it.
6. Facts never step outside the cone, and never move more than one cell per moment.

**It is wrong if:**
- peaks come in another order;
- the countermovement leads;
- the current runs backward;
- a symmetric (undirected) model predicts as well as the directed one;
- one clean step beyond the speed limit survives measurement error;
- activation shows a regular period with no triggers.

## 9. How it gets tested

The law is now complete enough to be scored. Scoring it is fitting, which goes through the ml-pipeline gates with Billy's words (standing rule). The old 40-transition holdout is spent and is not reused.

The test needs new data. D4 §3c names a weekly series, about 650 weeks for 2013–2025:
- **input:** police killings times coverage;
- **inner:** first-time hashtag users, and the share of strong supporters;
- **output:** protest events weighted by participants, and hashtag volume;
- **outer:** Civiqs and Pew support, and state laws.

Assembling it means downloading those public datasets, which is not yet done.

**Sample sizes:**

| Test | Needs | Source |
|---|---|---|
| Circulation sign | about 4/(2f − 1)² adjacent-cell transitions: 16 at a forward share of 0.75, 100 at 0.6 | D2 |
| Oscillation | at least about 93 moments | D3 |
| Countermovement lag sign | the 650 weeks | D4 |

The draft contract is `ml_pipeline/CONTRACT-DYNAMICS-DRAFT.md`, awaiting Gate A.

## 10. Parameters (all declared; none fitted)

| Layer | Parameter | Value | Meaning |
|---|---|---|---|
| loop | k⁺, k⁻ | free | forward and back transport along the loop |
| clouds | L, N | 8, 16 on the page; 3–4, 8–16 in tests | grid resolution |
| clouds | α, u_y, s, β | 6, 8, 0.18, 6 in the tests; 30, 40, 0.18, 12 on the page (its finer grid has more cells near the axis) | anchoring, height pull, cell width, cell pull |
| clouds | γ | 2 in the tests; 0.5 × activation on the page | loop push (at 2 × activation the page's clouds smear into rings round the axis at the 2020 peak: Theorem 2's loss of coherence, but it hides direction) |
| clouds | k₀, k₁ | 0.05, 3 per week | the activation clock |
| network | w_f, w_s, w_c, w_i | 9, 4, 12, 6 | loop drive, cohesion, countermovement excitation and inhibition |
| network | θ, g, τ_v, τ | 5, 8, 5 weeks, (E 2, S 0.5, I 1, O 4, C 3) | threshold, tiring, recovery and response times |

## 11. What this does not settle

- **The parameters.** They are set by hand to display the law; only the pipeline can estimate them.
- **The coded BLM record.** D4 coded the shares with the cycle in mind, so the record illustrates the law and does not test it. A blind second coder is needed (D4 §4.6).
- **P8, excitability.** It is a premise from the movement literature, not one of Billy's rulings.
- **Many local models**, deferred by Billy.
- **Consequence versus authorisation**, and the material floor: unchanged from THE-SPACE §8.

## Sources (from the pass-5 reports, where each is marked full, section, abstract or memory)

- Friston 2019, arXiv 1906.10184. Da Costa, Friston, Heins & Pavliotis 2021, Proc. R. Soc. A. Aguilera, Millidge, Tschantz & Buckley 2022, Physics of Life Reviews (critique). (D1)
- Barato & Seifert 2017, Phys. Rev. E, on the coherence of biochemical oscillations. Battle et al. 2016, Science. Lynn et al. 2021, PNAS (arXiv version). (D1–D3)
- Deuflhard & Weber 2005, and Röblitz & Weber 2013 (PCCA+). Conrad, Weber & Schütte 2016. Thomas & Lindner 2014, Phys. Rev. Lett. (asymptotic phase). Hopfield 1982 and 1984. Cohen & Grossberg 1983. Sompolinsky & Kanter 1986. Friedkin & Johnsen 1990. (D2)
- Goldstein 1951. Kac 1974. Dunkel & Hänggi 2009, Phys. Rep. Whitfield, Rodríguez-Rosario & Aspuru-Guzik 2010. Busemeyer & Bruza 2012. (D3)
- Tarrow 1993/1998. Koopmans 2004. Oliver & Myers 2003. McAdam 1983. Meyer & Staggenborg 1996. Downs 1972. Baumgartner & Jones. Pew Research Center support series. Crowd Counting Consortium. Rosas et al. 2020. (D4)

## 12. What the data said (added 2026-11-08, agent-written)

The law was tested twice through the ml-pipeline gates, with Billy's approval at each gate.

**1. A weekly split, 2017-2025** (`dynamics-test/ml_pipeline/`).
- The training years held almost no qualifying events, so the law reduced to stays-put.
- Nothing beat stays-put.
- The run was closed by Billy's "Yes, redesign" with its holdout untouched.

**2. An event study over 31 episodes, 2012-2025** (`event-study/ml_pipeline/`).
- Episodes were drawn by a declared rule from a 586-row sourced chronology (`dynamics-test/chronology/`).
- Results as a ratio to no response, with 10 validation and 5 holdout episodes:

| Model | Validation | Holdout |
|---|---|---|
| Directed law | 0.797 | 0.961 |
| Undirected law | 0.751 | 0.820 |
| Persistence | 0.594 | 0.894 |
| Average response | 0.857 | 1.015 |

**Status by part of the law:**
- **Supported, out of sample:** the countermovement link (§5, the inhibitory return at the outer-input link). Countermovement searches peak after public attention in 5 of 5 holdout episodes, and pro-police events after protests in 4 of 5.
- **Not supported by these data:** the loop's direction (the directed weights K, §5), since the undirected network predicted better on both validation and holdout; and the decay of activity after a surge, since activity after 2020 stayed raised.
- **Indicated revision:** the ratchet of §7 should act on activity levels as well as heights. That is untested and would need new episodes.

## 13. The missing variable: tension, the state the world is already in (added 2026-11-08, agent-written)

Billy, 2026-11-08: "You need to find what the variable that would predict the Floyd aftermath is. Andecdotally, this was during Covid, when the state of the world was already in an activated and engaged and even maybe “anxious” state. Conjecture obv, but my point is that the model is still missing something". Research pass 6 is in `survey-20261108/pass6-background/` (B1 on why 2020, B2 on the series).

**What was missing.** In §5 every episode starts from the same calm rest. The law's only slow variable is recovery, which is fatigue, so it predicts that Arbery and Taylor should have damped the response to Floyd. The opposite happened. The record (B1) adds two findings:
- What set 2020 apart was mainly persistence, not the size of the trigger. Attention to the victim's name rose only about 34% more than in 2014, but afterwards fell about 33% instead of tenfold (Wu et al. 2023).
- Pandemic exposure and pandemic job loss go with BLM protest specifically (Casanueva Artís et al. 2022, an instrumented working paper; Habr & Pullen-Blasnik 2025, correlational). Generic agitation, lockdown strictness and leisure do not.

**The term [D].** A slow tension T enters every cell as a background drive b = T:
- T' = −T/τ_T + load(t), and T jumps by η at each outer event.

T is grievance that builds with each trigger and forgets slowly. The outside load is the world's shock: pandemic exposure, job loss. This is the slow "social tension" of Berestycki, Nadal & Rodríguez (2015), which B1 read in full.

**What it does [N]** (`py/test_dynamics.py`, classes Background and Tension; 19 dynamics tests pass):
1. **Constant background, no trigger.** For the declared parameters there is a critical level, about b ≈ 2.45. Below it the network has one resting state.
2. **Raising b toward that level:**
   - the resting floor rises about fourteenfold (0.03 to 0.41);
   - recovery after a trigger slows about threefold (14.5 to 48.5 weeks); this is critical slowing down, the early-warning sign of tipping points (Scheffer et al. 2009);
   - total extra activity doubles;
   - the peak barely moves.
3. **Above the critical level,** waves come on their own.
4. **Tension driven by the 2020 sequence** (Arbery at week 0, Taylor at 3, the Arbery video at 10, Floyd at 13), with η = 0.9, a year-long memory (τ_T = 52 weeks) and an outside load of 0.04 per week. Tension reaches 2.75 before Floyd, and Floyd carries it past the critical level:
   - activity 6-12 months later averages 1.12, against 0.03 for the same Floyd in a calm world;
   - without the load, or with fast forgetting, the surge fades;
   - the earlier triggers now prime the response instead of tiring it.
5. These parameters were set by hand to show that the mechanism can produce the aftermath. That is not evidence it did.

**Predictions that can fail.**
- Across episodes, how much of a surge is left after 12 weeks rises with the tension at the trigger: earlier triggers, decay-weighted, plus the outside load. The size of the peak should not rise much.
- Before the biggest waves, activity should show critical slowing down: rising week-to-week autocorrelation and variance.
- Hysteresis: once past the critical level, activity should stay raised even after the load eases, until tension decays.

**Breaking case.** Breonna Taylor (March 2020): high background, yet little immediate protest.

**The test.** The 2012-2025 event-study holdout is spent, so any test on those 31 episodes is exploratory and must be called that.
- **Confirmatory tests** need episodes the law has not seen: future triggers, other countries in 2020 (74 countries and about 8,700 ACLED events, where pandemic conditions varied), or other movements.
- **Outside-load series** (B2), weekly or daily across all 31 episodes and not caused by the protests:
  - weekly jobless claims, FRED ICSA;
  - the news-based Economic Policy Uncertainty index, FRED USEPUINDXD;
  - the VIX, FRED VIXCLS.

**What the data said about tension** (2026-11-08; exploratory, because the 31 episodes were already used; `tension-test/ml_pipeline/`):
- **Supported (exploratory):** tension built from recent triggers plus the jobless-claims shock goes with how long protest surges last: rank correlation +0.56 over 15 episodes, +0.51 without Floyd. It goes even more strongly with how large the surges are: +0.66.
  - priming carries 2014-15;
  - the job-loss shock is near zero in every episode except Floyd, where it is large.
- **Not supported:**
  - uncertainty and anxiety as measured by the EPU index, which runs the wrong way;
  - the critical-slowing specifics, namely persistence beyond size and early-warning autocorrelation.
- **Revised reading:**
  - tension raises the size and length of the response together;
  - the outside load that mattered in 2020 was economic loss, not a generic anxious mood.
- **Still needed:** a confirmatory test on unseen episodes.
- **Tension inside the law** (2026-11-08, validation, 10 episodes; the tension contract's Gate B). With the declared settings, tension improves the directed law (0.797 to 0.628 of no response) but leaves the undirected law unchanged (0.751 to 0.756), and neither beats persistence (0.594).
  - The 53 chronology events push tension far past the critical level (5.6 at Floyd), and the refitted gains turn negative. So the improvement is the law being pulled toward persistence, not evidence for the mechanism.
  - The correlational finding stands. How tension enters the equations needs rework (for example, tension that saturates, or that counts distinct waves rather than every event), and that rework needs unseen episodes to test.
- **Tension normalised** (2026-11-08; Billy, "You can just normalize tension"):
  - **Bounded below the network's own critical level and scaled on training weeks:** directed 0.663, undirected 0.682.
  - **Each part standardised on training weeks** (post hoc): directed 0.663, undirected 0.641. This is the best law so far, with Floyd at the ceiling.
  - **Persistence (0.594) still wins.** The directed law's protest response stays backwards. The gap is now the readout and the decay, not the scale of tension.

## 14. Generalization test (2026-11-08, agent-written)

Billy, 2026-11-08: "I want you to work until you find robustness that generalizes and don’t come back to me with caveats or mistakes. And fucking prove it".

**The test.** Everything learned from BLM was frozen, and four predictions were pre-registered before any data was built (`generalization/PREREGISTRATION.md`). They were tested on four US movements the model had never seen: gun violence, abortion, immigration and Israel–Palestine. That is 142 episodes, drawn from blind chronologies of 450 rows, with protest counts from CCC.

**The result.** In both the run as written and the run with its data bugs corrected (Amendment 1), none generalizes:
- the countermovement does not lag (26 after, 29 before);
- tension does not predict size (rho -0.22) or persistence (rho -0.07);
- the frozen law forecasts worse than persistence (better on 61 episodes, worse on 81).

**Status.** The §5 law and the §13 tension term, as built from BLM, are not general laws of movements. Their BLM fit, including the 5-of-5 countermovement order on the BLM holdout, does not carry to other movements.
