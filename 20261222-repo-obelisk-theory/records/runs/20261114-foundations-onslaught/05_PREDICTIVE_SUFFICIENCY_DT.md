# T5: is the boundary summary enough to predict the switch, and does disagreement between coarse descriptions warn of it?

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory. Everything here is candidate mathematics; nothing is adopted.

Agent-written scratch of 2026-11-14, unfiled (no tracker issue, by design of this job), outside the repository, revised after independent review (`FIN/reviews/t5_review.md`, and the T5 parts of `FIN/reviews/premise_C_review.md`).

**What model this is about.** Every statement here is about the trunk of the records (record C-080), rebuilt by F0 and confirmed as `FIN/trunk_model.py`. The trunk is the records' model: amounts sent by places outside the cone, stores per unit of surface, and a reply shared out among the places that fed each band. It is an instrument fixture. It rests on choices Will accepted for the formal records: arrivals add (W-097, "Yes, it adds them"), and the even split between the two arms with stores counting arrivals per unit of surface (W-098, a session's words that he accepted). It also rests on encodings that are not his: the store law (uptake and loss), the answer law with its gain, the shared-out reply, and the Shadow profiles. The theorems below are facts about that fixture, not about Will's theory.

**Picture, for the whole document.** What is spread over the space: amounts sent by the places outside the cone. How it moves: each place relaxes toward its answer, which is the records' answer law to what its bands send back; this is not one of the motions named elsewhere, it is the fixture's law. What the cone does: each place's sending lands on the surface bands, and the bands keep stores and reply. One picture is used throughout; no part mixes in another.

**About "Shadow".** "Shadow" is the agents' reading of a what-if of Will's (2026-11-10: "what if we consider each cell itself to actually be a cone unto itself? ... and the region of the surface that its shadow casts to be the boundaries of its interpretation") as a landing of a place's sending over the stretch between its two cast points. It is not a ruling. It departs from W-100's "reach two points on the cone" and from W-098's even split, which the two-points landing encodes. The Shadow results are kept apart from the two-points results throughout.

## In plain words

*What holds.* When every place outside the cone settles toward its answer at the same pace, two lists of numbers per band, how much arrives at the band and how much the band's store holds, are enough to say everything about what arrives and what is stored from then on. The rest of the sending, the part spread between places in ways the surface cannot feel, fades away on its own and never pushes back. This was the orchestrating session's guess, and it is proved for the trunk. It stays true when the shaking is the records' kind, the same strength on each coordinate whatever the state, and more generally when the strength of the shaking depends only on those two lists. It fails when the shaking depends on how the sending is spread between places. With two or more paces, one list of arrivals per pace is enough again. The two lists are enough for anything built from arrivals and stores; they are not enough to say what each single place will send. With places at different paces no summary smaller than the whole state was found; with equal paces the only smaller one tried, the two totals, is not enough in general. Neither search was exhaustive, and a smaller summary is not ruled out.

*The map of the switch.* With nothing fed in from outside, the dark cone is a resting state at every gain, and a stable one, so turning the gain up slowly never lights a dark cone. Turning it down slowly from a lit cone gives a single switch from lit to dark under the shadow landing, and a staircase of switches under the two-points landing, where several lit patterns that gather toward the top point overlap. A small steady drive adds a switch from faint to lit, with a stretch of gains where either can hold. Strong shaking can light a dark cone where the unstable middle pattern lies close to the dark one.

*What failed.* The pasted brief asked whether the disagreement between three coarse forecasts spikes as an early warning that is the same in every setting, right at the threshold. With the one family of forecasters used here and these three descriptions, that fails. For the lit-to-dark switch under the shadow landing, the brief's case, it is not refuted on where the largest disagreement sits, measured in gain: that is close to the threshold, but partly because slow sweeps jump close to the threshold and because at fast sweeps the largest value is a start-up transient; leaving the fast sweeps out, it comes before the jump in half the settings and after it in the other half. It fails because the disagreement rises beforehand, the way a warning must, much less often than the plain spread of the total sending does (at weak shaking much of that spread's rise is the bending of the slow path itself inside the window, not fluctuation), and because its timing changes from setting to setting; at fast sweeps its largest value even follows the start of the sweep rather than the threshold. For the faint-to-lit switch with drive, the largest disagreement comes after the jump in most settings. Four more statements failed. The first wording of the fast-places result was false when every place sends nothing. The phrase "totals alone are never enough" rests on one knife-edge example and says only that totals are not enough in general. The expectation that a fitted forecaster given the whole state beats one given the two lists, when paces differ, did not hold at this sample size. And the guess that a fitted forecaster gains from a description only if it carries real information is false: here the fitted forecasters gain from the swirl part although it carries nothing, because they cannot fit the true forecast exactly.

*What is open.* How much information the swirl part really carries when paces differ: only an upper bound was measured. Whether other forecasters, descriptions, leads or windows would make the disagreement a warning. Whether every resting pattern was found. Whether the fast-places result holds beyond the hypotheses of the two named theorems, which were not rederived. What a state is in Will's theory, and whether places settle at one pace, are his to say; nothing here decides them.

## Claims

| id | statement | status | picture | checks |
|---|---|---|---|---|
| T5-0a | No drive: silence is a resting state at every gain; its linear part has values −τ and −λ only (gains 0.5 to 1e4 checked), so it is stable; without drive or noise no run leaves it | proved and checked | amounts sent by places; each relaxes to its answer; lands and replies (all rows) | P0-SIL-*, P0-SIL-GAINS, P0-INV |
| T5-0b | Shadow (length-even, angle-even; n = 24, 48), no drive: one fold, at the least gain (2.943289, 2.921087; 2.94172, 2.91940); lit branch stable above it, middle branch unstable to gain 9, fading | checked; n = 24 values pinned against the reviewer's independent computation | Shadow landing | P0-MAP-*, P0-PIN-IND, P0-PIN-REG |
| T5-0c | Drive 0.01: an S with two folds, down near 2.89502 / 2.87241 and up near 4.92661 / 4.89739 (n = 24; length / angle) | checked; pinned independently | Shadow landing | P0-DRIVE-*, P0-PIN-IND |
| T5-0d | Two points, no drive: the lit branch snakes (7 folds on 24 bands, 13 on 48); the spread lit state ends at 3.0136 / 3.0131; the lowest fold is the least gain 2.70249 / 2.49895 | checked; pinned against the reviewer's own continuation | two-points landing | P0-TWO-*, P0-PIN-IND |
| T5-0e | Stability in time ⇔ Perron root of the resting map < 1 (499/499 branch points) | checked | both landings | P0-STAB |
| T5-0f | Slow sweep: the jump is delayed past the fold by a gain that scales like rate^(2/3); the up-sweep's local exponents are 0.669 and 0.671, the down-sweeps' 0.61 to 0.63, approaching from below | checked (the law is a known one, not rederived) | Shadow landing | P0-PASS-* |
| T5-0g | Noise 0.3, no drive: silence ignites at gain 6 (12/16 runs in 150 time units) but not at 3.2 | checked | Shadow landing | P0-NOISE |
| T5-1 | Equal place rates: Z = (A, σ) obeys a closed law; Z(0) and the gain and drive paths determine every future function of A and σ; the hidden part h obeys dh/dt = τ(γΠ(a∘φ(b(Z))) − h), so differences decay as e^{−τt} and never act back | proved (locally Lipschitz field, C-080 T4 uniqueness) and checked, also in exact rationals | both landings | P1-CLOSE-*, P1-EXACT, P1-PAIR, P1-DECAY |
| T5-1b | Full-state spectrum at a rest = summary spectrum ∪ {−τ}^(P−n) | proved and checked | Shadow landing | P0-SPEC |
| T5-1c | Noise additive with coefficients that are functions of Z alone (in particular the records' noise, constant on every coordinate; equal rates): Z is a Markov diffusion and E[F(future Z) given the full state and history] = E[F given Z_t]. Noise whose coefficient depends on the hidden part breaks it | proved (localised existence and uniqueness for locally Lipschitz coefficients with linear growth, named, not rederived) and checked; the failure checked | Shadow landing | P1-NOISE, P1-NOISE-Z, P1-NOISE-NEG, P2-REP-EQ |
| T5-1d | Unequal rates: closure fails; the initial rate difference is exactly −Kᵀ[(τ − c)∘(u₁ − u₂)] for any constant c; separation is linear in the spread to first order; at the middle state the hidden part alone decides lit or dark | proved (rate formula, also exactly) and checked; linearity beyond first order not proved | both landings | P1-RATE, P1-EXACT, P1-UNEQ, P1-SADDLE |
| T5-1e | m rate groups: (A^(1), …, A^(m), σ) closes (mn + n numbers) | proved and checked | Shadow landing | P1-MULTI |
| T5-1f | Fast places, equal rates, deterministic, every sending positive (or drive f > 0), irreducible landing, away from the surface where the fast map's Perron root is one: the stores alone are sufficient up to O(1/τ), with a constant that grows as the smallest initial arrival shrinks. As first worded ("for every state") it is false: zero sending is a counterexample, and the bound is not uniform near zero | conditional (Krasnoselskii and Tikhonov named, not rederived) and checked; the first wording refuted | Shadow landing | P1-FAST, P1-FAST-NEG, P1-FAST-SMALL |
| T5-1g | (total sending, total store) is not a sufficient summary in general: one counterexample at gain 3.2 (it separates at scale 0.40, not at 0.35 or 0.45) | checked (one counterexample) | Shadow landing | P1-TOT |
| T5-2 | With noise 0.03: equal rates, the replica gap E[(f_full − f̃)²] is zero within error; unequal rates, it is 0.24% (spread 0.7) and 0.71% (spread 1.4) of Var Y, and these are upper bounds on the information the hidden part adds, not estimates | checked; the size of the information is open | Shadow landing | P2-REP-EQ, P2-REP-UNEQ |
| T5-2b | One Tikhonov family: the full-state forecaster does not beat Z, with equal rates or with spread 0.7; the expectation "unequal ⇒ fitted full beats Z" is refuted at this sample size | checked | Shadow landing | P2-TIK-EQ, P2-TIK-NEG |
| T5-3 | The pasted brief: "D(t) spikes as an invariant early-warning signal right at the ~2.95 Shadow threshold" | false, with one forecaster family and these three descriptions: it fails on invariance and on warning power (see T5-3A to T5-3C) | Shadow; two points for contrast | P3-* |
| T5-3A | Lit to dark, Shadow, no drive (28 settings): D's largest value comes before the jump in 18, after in 10 (8 of the 18 are the fast sweeps, where it is a start-up transient, T5-3e; without them 10 before, 10 after); it sits a median 0.040 below the fold in gain (half within 0.045). It is above twice baseline 4 leads before the jump in 2/28 settings (variance 16/28) and rises before the jump (Kendall > 0.3) in 0/28 (variance 16/28). Its timing ranges from 254 time units before the jump to 10 after | checked (sweeps, seed 11; n = 24 part in the verify script) | Shadow landing | P3-SW-A-*, P3-D-RATE, sweeps A |
| T5-3B | Low to lit with drive, Shadow (26 settings with a window): D's largest value comes after the jump in 22; above twice baseline at −4 leads in 11/24 (variance 16/24); rising trend in 8/26 (variance 20/26) | checked | Shadow landing | P3-SW-B, P3-VAR, sweeps B |
| T5-3C | Two points, spread lit state ends (14 settings): before the jump in 10; above twice baseline at −4 leads 3/14 (variance 8/14); rising trend 4/14 (variance 7/14) | checked | two-points landing | P3-SW-C, sweeps C |
| T5-3b | Pooled (equal rates, sections A–D, 74 settings with a window): D above twice baseline at −4 leads in 16/71 (23%), variance 42/71 (59%); rising trend D 13/74 (18%), variance 45/74 (61%). New seed (2027, sections A–C at n = 24): 7/42 (17%) against 24/42 (57%), and 7/43 against 24/43. At low noise much of the variance's rise is the curvature of the deterministic path in its window | checked | both | P3-SW-POOL, sweeps pooled |
| T5-3c | Equal rates: the hidden-loop description carries no information beyond Z (pathwise swap) | proved (from T5-1) and checked | Shadow landing | P3-B-DIRECT |
| T5-3d | "A fitted forecaster gains from a description only if it carries information beyond Z" | refuted; the gain is the family's misfit, and this reading survives giving the forecasters the gain as an input | Shadow landing | P3-FIT-NEG, P3-GAIN, sweeps pooled (61 of 76) |
| T5-3e | At the fast sweep (rate 5e-2), D's largest value follows the start of the sweep (2.6 to 9.2 time units after it) while the jump stays put: a start-up transient | checked | Shadow landing | P3-START, sweeps F |
| T5-4 | Z is predictively sufficient for every quantity built from arrivals and stores (equal rates, proved for the trunk); it is not a state for the individual sendings; for grouped rates the per-group arrivals close; with all rates distinct no summary smaller than the full state was found | proved (equal rates, groups); "none smaller found" checked, not proved | both | T5-1 to T5-1g |

## P0. The map of the switch

**Picture.** Turn the gain up and down slowly and watch which steady patterns of sending the cone can hold. With no drive, the dark cone is always one of them, and it holds: a store at zero sends nothing back, so a small sending dies away. Above the fold a lit pattern also holds, and between the lit pattern and the dark one sits an unstable middle pattern, which shrinks toward the dark one as the gain grows. A small steady drive turns this into an S: the dark cone becomes a faint low pattern, and the low pattern ends at a second fold where it jumps up.

**Statement and proof of T5-0a (proved).** At e = 0 and σ = 0 with drive f = 0 the field is zero, because φ(0) = 0 and the store law gives κ(1 − 0)·0 − λ·0. So silence rests at every gain, and by uniqueness of solutions (C-080 T4) a run from silence stays silent under any gain path. The linear part at silence: b = K(clamp(σ)∘A/feed) is a product of two quantities that are both zero, so ∂b/∂e = ∂b/∂σ = 0. The Jacobian of (de/dt, dσ/dt) is block lower-triangular, with −τI on the places, −λI on the stores and κ diag(1/area)Kᵀdiag(a) below. Its values are −τ (P times) and −λ (n times), whatever the gain. The clamp is not differentiable at σ = 0, but the term clamp(σ)·A is o(|(A, σ)|) there, so the linearisation is valid. ∎ Checked by finite differences at gains 4 (P0-SIL-*) and 0.5, 30, 1e4 (P0-SIL-GAINS): deviation 0.0. The reviewer adds that the basin of silence shrinks as the gain grows: the smallest uniform sending that lights is 0.52, 0.10 and 0.028 at gains 3.2, 9 and 30 (their check C4-BASIN, not rerun here).

**Branches (checked).** From the greatest resting state at gain 5.5, by pseudo-arclength continuation on γG(A) − A = 0 in the n band amounts, every fold refined by an extended Newton system, stability read from the Perron root. The Perron root agrees with the time-stability of the summary's law at 499/499 sampled points (P0-STAB). With the full state the remaining values are exactly −τ (P0-SPEC, T5-1b).

| landing | n | no drive: folds | drive 0.01: folds |
|---|---|---|---|
| length-even | 24 | 2.94329 | 2.89502 (lit→low), 4.92661 (low→lit) |
| angle-even | 24 | 2.92109 | 2.87241, 4.89739 |
| length-even | 48 | 2.94172 | 2.89344, 4.92307 |
| angle-even | 48 | 2.91940 | 2.87071, 4.89384 |
| two points | 24 | 3.01360, 3.40764, 3.38058, 3.61307, 3.17049, 4.19417, 2.70249 | 8 folds, 2.96433 … 2.52785 |
| two points | 48 | 13 folds, 3.01310 … 4.92719, 2.49895 | 10 folds, 2.96381 … 2.79528 |

These constants are now pinned against numbers computed outside this code (P0-PIN-IND): the n = 24 Shadow folds against the reviewer's extended Newton (2.943289, 2.921087, residuals 1e−16) and monotone-iteration bisection (4.92661, 2.89502, 4.89739, 2.87241), and the two-points folds against the reviewer's own continuation in log coordinates. The n = 48 Shadow folds are pinned only against the original run (P0-PIN-REG, a regression pin). Under two points, each fold of the snake hands the lit state to one more gathered toward A (total sending 0.31, 0.10, 0.09, 0.07, …, 0.007 on 48 bands); several stable lit states overlap, for example on 24 bands the spread one on [3.0136, ∞) and gathered ones on [3.381, 3.408], [3.171, 3.613] and [2.703, 4.194].

**Which transitions exist under a slow change of gain.**
- *No drive, no noise.* Going up from silence: none, at any gain (T5-0a, P0-INV). Going down from lit: under Shadow, lit to dark at the fold; under two points, spread to gathered at 3.0136, then down the snake until dark at the least gain. Going back up from a gathered state, it jumps to the spread state where its segment ends (4.194 on 24 bands).
- *Drive 0.01, no noise.* Shadow: up at about 4.93, down at about 2.89, with hysteresis between them.
- *Slow passage.* The jump lags the fold in gain by c·rate^(2/3). Local exponents from rates 4e−3, 1e−3, 2.5e−4: up-sweep 0.669 and 0.671; down-sweeps 0.615, 0.632 and 0.610, 0.629, rising toward 2/3 (P0-PASS-*). In time this is 11 to 95 time units at the rates used in the sweeps.
- *Noise, no drive.* Silence can be left by noise where the middle branch is close to it: 12 of 16 runs lit within 150 time units at gain 6 with noise 0.3, none at 3.2 (P0-NOISE). With drive and noise 0.3 the up-jump comes early, at about 4.63 instead of 4.93, and at the slowest rate noise lit the cone about 780 time units before the fold.

## P1. The closure theorem

**Picture.** Each place's sending can be split into two parts. One part the surface feels: it changes what arrives at the bands. The other part the surface cannot feel: it moves sending between places in ways that leave every band's arrivals unchanged, like water swirling inside a basin without changing what spills over the rim. If every place settles at the same pace, the felt part and the stores carry on by themselves, and the swirl fades on its own without touching them. If places settle at different paces, the swirl leaks into the arrivals and can decide whether the cone lights.

**Setting.** The records' continuous-time law (Lean `WholeSystemFlow.field`, as encoded in `trunk_model.run`), with u = a∘e, A = Kᵀu, b = max(K(clamp(σ)∘A/feed) + f, 0) and φ(b) = b/(1+b): places de/dt = τ∘(γ(t)φ(b) − e); stores dσ/dt = κ(1 − clamp σ)∘A/area − λσ.

**Theorem T5-1 (proved).** If τ_x = τ for every place, then for any gain path γ(t) and any drive vector f(t):

dA/dt = τ(γ(t) Kᵀ(a∘φ(b(A,σ))) − A),  dσ/dt = κ(1 − clamp σ)∘A/area − λσ,

a closed law on R^{2n}. Hence Z(t) for t ≥ 0 is a function of Z(0) and the paths γ, f alone. In particular the total sending Y = Σ_x a_x e_x = Σ_k A_k (rows of K sum to one) and any lit indicator built from A are determined by Z(0). The hidden part h = Πu (Π the orthogonal projector on ker Kᵀ) satisfies dh/dt = τ(γ Π(a∘φ(b(Z))) − h), so h(t) = e^{−τt}h(0) + τ∫₀ᵗ e^{−τ(t−s)}γ(s)Π(a∘φ(b(Z(s))))ds. Two states with the same Z path have hidden parts that differ by e^{−τt}Δh(0); h does not appear in Z's law, so it never acts back.

*Proof.* dA/dt = Kᵀ(a∘de/dt) = τ(γKᵀ(a∘φ(b)) − Kᵀ(a∘e)) = τ(γKᵀ(a∘φ(b)) − A). The reply b reads e only through A, and the store law reads only A and σ. The right side is locally Lipschitz: φ, clamp and max are Lipschitz, and the products clamp(σ)·A and (1 − clamp σ)·A are locally Lipschitz (the review's correction F5; "Lipschitz" in the first version overstated it). Local uniqueness then holds (C-080 T4), and solutions stay bounded in the deterministic case because φ < 1 bounds the answers and the store law keeps σ bounded, so they exist for all time. Applying Π instead of Kᵀ gives the h law, linear in h with forcing that depends on Z alone. ∎ Checked: the closed law reproduces the full system's Z to 1.2e−15 with time-varying gain and uneven drive (P1-CLOSE); in exact rationals on n = 4 the equal-rate identity holds exactly (P1-EXACT); three equal-Z pairs have identical futures to 1.7e−15 (P1-PAIR); hidden differences decay as e^{−12} to 5.7e−9 relative (P1-DECAY).

**Corollary T5-1b (proved).** In the coordinates (A, σ, h) the Jacobian at a rest is block-triangular, with −τI on h. So the full spectrum is the 2n summary values together with −τ repeated P − n times; P − n = dim ker Kᵀ because K has full column rank (surface rows are unit vectors). Checked: 276 values at −1 and every summary value matched to 2.3e−9 (P0-SPEC).

**Theorem T5-1c (proved; standard theorem named).** *Which noise it covers.* Additive noise dW on the places and stores, with a coefficient matrix that is a function of Z alone: dA = drift_A(Z)dt + Kᵀdiag(a)Σ_e(Z)dW_e and dσ = drift_σ(Z)dt + Σ_σ(Z)dW_σ, equal rates. This includes the records' noise, a constant intensity s on every coordinate (and any constant per-coordinate intensities). The drift is locally Lipschitz with linear growth (φ is bounded); with Σ locally Lipschitz in Z with linear growth, the localised strong existence and uniqueness theorem for such stochastic equations applies (named, not rederived). Then Z is the unique strong solution of an autonomous equation driven by W, hence a Markov process, and its future is a function of Z_t and of W's future increments, which are independent of the past. So for every bounded F of Z's future, E[F | full state and history at t] = E[F | Z_t]. This is predictive sufficiency in the probabilistic sense. Under noise e and A leave the bounded box of the deterministic case (sendings went to −0.69 at noise 0.3 in the review), which the localised theorem allows. *Which noise it does not cover.* A coefficient that depends on the sendings themselves, and so on the hidden part, puts h into Z's law. Checked: with common draws, equal-Z pairs keep Z paths equal to 2.2e−15 under the records' noise (P1-NOISE) and to 1.9e−15 with a coefficient 1 + answer(Z) that differs per place but is a function of Z (P1-NOISE-Z); with a coefficient 1 + e they separate by 3.8e−5 (P1-NOISE-NEG; the reviewer's mutant M6).

**T5-1d: unequal rates (proved and checked).** dA/dt = γKᵀ(a∘τ∘φ(b)) − Kᵀ(τ∘u). For two states with equal Z the second term differs by Kᵀ(τ∘Δu) = Kᵀ((τ − c)∘Δu) for any constant c, because KᵀΔu = 0; this is nonzero in general, so closure fails. Checked: the formula holds to 1e−18 (P1-RATE) and exactly in rationals with c = −1/30 (P1-EXACT); the separation over 10 time units is 6.9e−6, 1.4e−5, 2.7e−5, 5.4e−5, 1.0e−4 for spreads 0.025 to 0.4, ratio 1.989 per doubling at small spread, which is linearity to first order only (P1-UNEQ); at the middle resting state (length-even, gain 3.2) three states with the same Z stay there for 80 time units under equal rates (drift 2.2e−16), while under unequal rates (log-normal 0.5) the hidden part alone sends one to 0.0000 and the other to 0.5069 (P1-SADDLE).

**T5-1e: groups of rates (proved and checked).** If τ takes m values on groups G_g, then dA^{(g)}/dt = τ_g(γKᵀ(1_{G_g}∘a∘φ(b)) − A^{(g)}), and b depends on Σ_g A^{(g)} = A, so (A^{(1)}, …, A^{(m)}, σ) closes. Checked with two groups: equal group summaries give separation 1.6e−15, equal Z alone 8.0e−4 (P1-MULTI).

**T5-1f: fast places (conditional, checked; restricted after review).** *Picture.* When places settle very fast compared with the stores, the arrivals snap to whatever pattern the present stores support, and then the stores alone carry the story. Unless nothing is being sent at all: then there is nothing to snap, and the cone stays dark while its stores fade.

*Statement.* Equal rates τ, deterministic, the landing irreducible. Fix σ and write s = τt; the fast law is dA/ds = T_σ(A) − A with T_σ(A) = γKᵀ(a∘φ(K(clamp σ∘A/feed) + f)). T_σ is monotone and, because φ is concave with φ(0) = 0, sublinear. Krasnoselskii's theorem for such maps (named, not rederived) gives, when the Perron root of the linearisation at zero exceeds one, a unique positive fixed point that attracts every A(0) with all components positive; zero is also a fixed point, and it holds A(0) = 0 for all time. With drive f > 0 there is a unique fixed point. Tikhonov's reduction (named, not rederived) then gives Z within O(1/τ) of the reduced law on σ alone, away from the surface where that Perron root equals one, for A(0) with every component positive (or f > 0), with a constant that depends on the smallest component of A(0): the escape from near zero takes a time of order log(1/|A(0)|)/τ.

*The first wording failed.* "The stores alone are sufficient up to O(1/τ)" was stated for every state. It is false at zero sending (review F1). Checked: the same stores (0.8 of the lit rest at gain 3.4) with the lit sendings and with every sending zero give store separations 0.714, 0.714, 0.714 at τ = 10, 40, 160 (P1-FAST-NEG); with sendings 1e−8 of the lit ones the separation is 0.714, 0.714, 0.071, large until τ is large enough for the escape to fit in the window (P1-FAST-SMALL). With positive sendings (the lit ones ×1.4 and ×0.6) the separations are 5.9e−2, 3.4e−2, 1.8e−2, 9.1e−3, 4.6e−3 at τ = 10 … 160, ratios per doubling 1.75, 1.91, 1.96, 1.98 rising to 2 (P1-FAST).

**T5-1g: totals are not enough (checked, one counterexample).** At gain 3.2 (length-even, n = 24) take 0.400 × the lit state and a level state with the same total sending 0.204111 and total store 5.723602. At t = 120 their totals are 0.5103 and 0.0000 (P1-TOT). This is a knife edge: the reviewer found the same construction does not separate at scales 0.35 or 0.45, and built a second pair along the unstable direction of the middle state (with some negative sendings) that does. So (total sending, total store) is not a sufficient summary in general; the first version's "never" should be read only that way.

## P2. Prediction with noise

**Picture.** Start many cones near the middle pattern, where about half light and half go dark, shake them gently, and ask how much better you could guess the total sending four time units later if you also knew the swirl part.

**Estimators.** *Monte Carlo conditional means, no fitting.* For each of 150 starts, f_full is the mean of Y(t+4) over 16 noise replicas from that start; f̃ is the mean over 16 replicas from states with the same Z and other ensemble members' hidden parts. A split-half product estimates E[(f_full − f̃)²] without bias. Noise 0.03, gain 3.2, lead 4. *Tikhonov least squares* on [x, x²], penalty chosen on a validation slice, 1500 training and 1000 test starts, 3 seeds, inputs Z (2n numbers) or the full state (P + n).

**What the replica number measures (corrected after review F6).** f̃ averages over hidden parts drawn from the marginal of h, not from its law given Z. So E[(f_full − f̃)²] = I + E[(E[f_full | Z] − f̃)²] ≥ I, where I = E[Var(f_full | Z)] is the information the hidden part adds. With equal rates f_full is a function of Z alone, so both terms vanish and the estimate is zero (P2-REP-EQ). With unequal rates the reported numbers are upper bounds on I. That I is above zero is supported by the pathwise checks (P1-UNEQ, P1-SADDLE, P3-B-DIRECT with unequal rates), but its size is open. The swap also produces negative sendings: 2110 of the 2400 swapped starts have some sending below zero, which the trunk's law allows but which no lit or dark rest has.

| rates | E[(f_full − f̃)²] for Y(t+4), share of Var Y | for the lit indicator | Tikhonov R² gain from full over Z | Brier gain |
|---|---|---|---|---|
| equal | −6.1e−5 ± 2.4e−5 (zero) | −7.3e−4 ± 6.6e−4 | −0.0029 ± 0.0005 | −0.0061 ± 0.0013 |
| log-normal spread 0.7 | 0.24% ± 0.04% (upper bound) | 1.5e−3 ± 1.1e−3 | −0.0009 ± 0.0003 | −0.0060 ± 0.0012 |
| log-normal spread 1.4 | 0.71% ± 0.12% (upper bound) | 5.7e−3 ± 2.5e−3 | not run | not run |

R²(Z) is 0.991 because Y(t+4) is mostly fixed by the present state; training and test starts are independent draws. The fitted family cannot use whatever information the hidden part holds at this sample size: the full-state fit is worse than the Z fit in both cases, because of its 600 extra features (P2-TIK-EQ, P2-TIK-NEG).

## P3. Disagreement D(t) between three coarse descriptions

**Picture.** Three observers watch the cone during a slow sweep of the gain: one sees only how thickly sending lands on each band; one sees only the swirl that the surface cannot feel; one sees only what each band takes in minus what it sends back. Each forecasts the total sending two time units ahead. The brief hoped their disagreement would flare up right at the fold. During a slow sweep all three read the same slowly moving state, so they mostly agree; their disagreement does not build up before the jump the way a warning must, and the swirl-watcher knows nothing the other two could not have known.

**Definitions (candidate instruments, plain quantities outside the model).**
- (A) density: A/area, n numbers. (B) hidden loops: |h| and h's coefficients on 5 principal directions of a pilot run. (C) boundary flux: (1 − clamp σ)∘A.
- One forecaster family for all three: Tikhonov least squares on [x, x²], penalty chosen on the last 20% of training rows in time (the post-jump stretch), fitted on 16 training sweeps and applied to 8 test sweeps with independent seeds; lead L = 2 (and 5); one start state per setting.
- Weights w_i(t) ∝ 1/(mean squared error over forecasts whose outcomes are known by t, window 10 L), summing to one; p̂ = Σw_i p_i and D = Σw_i(p_i − p̂)², following the archive's `mathematical_formalisms.md`. This definition is now one function, checked against an exact-rational reimplementation (P3-D-DEF).
- D is averaged over the same sliding window as the classical indicators (0.05 in gain); those are the variance and lag-one autocorrelation of linearly detrended Y in that window.
- The jump time is the first crossing of the midpoint between the branch totals at the fold. Profiles are medians over test runs of indicator / early baseline at fixed offsets in leads from the jump. "Before the jump" for a setting means the median time of the largest value is more than half a lead before it; the search for the largest value ends 5 leads after the jump, so "after" is censored there, and the number of settings sitting on that end is reported.

Every result below is about that one forecaster family, these three descriptions, leads 2 and 5, one window rule and one start state per setting.

**T5-3: the brief's sentence is false, for different reasons per kind of transition.** The sweeps (`track5_sweeps.py`, seed 11, output below) and the verify script's n = 24 part give:

*T5-3A. Lit to dark under Shadow, no drive (the brief's case; 28 settings; checked).*
- Location: D's largest value comes before the jump in 18 settings and after it in 10 (2 of those sit on the end of the search window). In gain it sits a median 0.040 below the fold, half of the settings within 0.045 of it. This reproduces the reviewer's reading of the original log. So, measured in gain, the largest disagreement is near the threshold; location is not what refutes the sentence here. But 8 of the 18 settings counted as before the jump are the fast sweeps, where the largest value is a start-up transient (P3-START); without them it comes before the jump in 10 of 20 settings and after it in 10 (P3-SW-A-WHERE, at n = 24: 12 before, 6 after, median distance 0.072).
- But where it sits depends on the setting. At the slowest rate with noise 0.003 or 0.03, and at rate 5e−3 with noise 0.003, it comes 7 to 10 time units after the jump (at the slowest rate 0.040 below the fold in gain only because the jump itself is 0.036 below it). With noise 0.3 at the slowest rate it comes about 250 time units before the jump, 0.1 above the fold. At the fast rate it comes 7 to 14 time units before the jump, and section F shows that there it follows the start of the sweep: started 0.25, 0.75 and 1.5 above the fold, D's largest value moves to −0.210, +0.475 and +1.368 from the fold, always 2.6 to 9.2 time units after the start, while the jump stays at 2.37 (P3-START, T5-3e). Its time from the jump ranges over [−127, +5] leads (P3-SW-A-NOTINV), and changing only the sweep rate moves it by 0.11 in gain (P3-D-RATE), though at the fast rate its place is set by the start of the sweep (P3-START). It is not invariant.
- Warning power: D is above twice its baseline 4 leads before the jump in 2 of 28 settings, against 16 of 28 for the variance; it shows a rising trend before the jump (Kendall τ > 0.3) in 0 of 28, against 16 of 28 (P3-SW-A-WARN). It is a much weaker warning than the variance.

*T5-3B. Low to lit with drive under Shadow (28 settings, 26 with a window; checked).* D's largest value comes after the jump in 22 of 26. D rises only in the last one or two leads (for example 0.66, 3.8, 29, 66 at −4, −2, −1, 0 leads) and peaks after the jump. Above twice baseline at −4 leads in 11 of 24, against 16 of 24 for the variance; rising trend in 8 of 26, against 20 of 26 (P3-SW-B, P3-VAR). For this transition the sentence fails also on location.

*T5-3C. Two points, the spread lit state ends (14 settings; checked).* Before the jump in 10 of 14, a median 0.017 above the fold; above twice baseline at −4 leads in 3 of 14 (variance 8 of 14); rising trend 4 of 14 (variance 7 of 14) (P3-SW-C).

*T5-3b. Pooled, and with a new seed (checked).* Over the 74 equal-rate settings with a window (sections A–D, as in the original pool, which includes the 6 lead-5 repeats): D is above twice baseline at −4 leads in 16 of 71 (23%; 3 settings have no value at −4 leads) and the variance in 42 of 71 (59%); rising trend D 13 of 74 (18%), variance 45 of 74 (61%). D's largest value is before the jump in 33 of 74 (strictly), a median 0.037 in gain from the fold, and 11 of 74 sit on the end of the search window. With seed 2027 on sections A–C at n = 24 (the reviewer's run, repeated here): 7 of 42 (17%) against 24 of 42 (57%), and 7 of 43 against 24 of 43, exactly the reviewer's figures. At seed 11 on the same subset the verify script reproduces the reviewer's 9/41, 25/41, 7/43, 24/43 (P3-SW-POOL). At noise 0.003 much of the variance's rise is the curvature of the deterministic path inside the detrending window (profiles of 6.5e2 to 4e3 times baseline), not fluctuation; the comparison is against that window variance as computed. The lag-one autocorrelation is near one at these sample spacings and carries almost nothing (2 of 71 at −4 leads). Changing the lead from 2 to 5 changes the profile shape (section D).

*T5-3c. Hidden loops carry nothing beyond Z with equal rates (proved from T5-1, checked).* Swapping the hidden part between runs at the fold crossing changes the next 40 time units of Y by 9.9e−16, against 1.1e−3 with unequal rates (P3-B-DIRECT).

*T5-3d. The fitted forecasters still "gain" from it (refuted expectation, checked).* Near the jump the hidden description alone has median forecasting skill 0.997, because during a slow sweep it is a lagged image of Z's own path. A fitted Z+hidden forecaster beats the Z forecaster in 61 of 76 settings (median log error ratio −0.19; at n = 24 with seed 2027, 39 of 45). The family cannot fit E[Y | Z] exactly, and an extra correlated description patches the misfit (P3-FIT-NEG). This reading survives the reviewer's test of giving every forecaster the gain as an extra input: Z + gain changes the Z forecaster's error by −0.006 ± 0.002 in log, while Z + hidden + gain still lowers it by −0.129 ± 0.037 (P3-GAIN). *What this implies for D:* with equal rates the best forecast is a function of Z alone, so any part of D that comes from the hidden-loop forecaster's departures is the forecasters' error, not a property of the cone.

*Unequal rates (section E, 2 settings).* The D profiles look like the equal-rate ones; the small extra information the hidden part then holds did not show up in D.

*Two settings had no window to analyse:* the up-sweeps at rate 5e−4 with noise 0.3 for both Shadow profiles on 24 bands, where noise lit the cone about 780 time units before the fold. This is noise-induced ignition, not a fold transition; they are kept as nan rows.

## P4. What this says about the approved sentence on state

The approved text (CURRENT-POSITION.md §2) says: "A state at a moment is what the next moment depends on: given the state, the earlier history adds nothing. This requires predictive sufficiency, not a minimal causal-state representation." On the records' trunk (T5-4):
- With equal place rates, Z = (arrivals per band, store per band) is predictively sufficient for every quantity built from arrivals and stores: deterministically (T5-1) and in law under noise whose coefficients are functions of Z, the records' noise included (T5-1c). Proved for the trunk.
- Z is not a state for the individual sendings e(t): their part the surface cannot feel depends on h(0), which Z does not determine. So Z meets the approved sentence only for quantities built from arrivals and stores.
- What Z leaves out is the part of the present sending the surface cannot feel. It is part of the present configuration of sendings, not something earlier moments leave behind, and it is not a function of Z's past (it carries e^{−τt}h(0)). It enters nothing in Z's future. (The first version called it a trace and said it matched the trace paragraph "in the trivial sense"; that was wrong and is withdrawn, premise review N2.)
- For grouped rates the per-group arrivals close (T5-1e, proved). With all rates distinct, no summary smaller than the full state was found; that is checked, not proved, and a smaller closed summary is not excluded. Totals alone are not sufficient in general (T5-1g).
- Z is not claimed minimal, consistent with "not a minimal causal-state representation".

These are facts about one instrument fixture under the records' store law, answer law and shared-out reply, which are not Will's choices. They do not say what a state is in the theory, which configuration or trace components exist, or that place rates are equal; those points of meaning are his.

## What this does not establish

- Anything about Will's theory or the world. There is no empirical content.
- That Z is minimal, or what the minimal sufficient summary is for any single quantity or for distinct rates.
- The size of the information the hidden part adds with unequal rates: only upper bounds.
- Global attraction of resting states, or that continuation found every branch: disconnected branches are not excluded, apart from the random-start ignition runs.
- The fast-place statement beyond its named theorems' hypotheses (irreducibility, positive sendings or drive, distance from the Perron-one surface); the two theorems were not rederived, and the reviewer did not verify them either.
- The rate^(2/3) law itself; it is a known law for slow passage through a fold, checked here only through local exponents.
- That D could never warn. Another forecaster family, other descriptions, other leads, windows, weightings or start states could behave differently. What is shown is that with this one family it does not, and that any warning D gives cannot hold information beyond Z when rates are equal.
- The 2.95 threshold of the brief is the length-even fold (2.9433 on 24 bands). Angle-even sits at 2.92; area-even was not swept here.

## Hypotheses and tests

- *D as a warning (the brief's hypothesis).* Hypothesis: D rises before, and peaks at, the fold, the same way in every setting. Test, as run: compare D's profile and Kendall trend with the variance and the lag-one autocorrelation on test sweeps with independent seeds, across rate, noise, n, landing, lead and start margin. Result: false on this fixture with this family, on invariance and warning power for every transition, and also on location for the faint-to-lit switch.
- *Hidden part as information.* Hypothesis: it adds forecasting information beyond Z. Test, as run: a pathwise swap with common noise, and replica conditional means. Result: none with equal rates (proved); with unequal rates an upper bound of 0.24% and 0.71% of Var Y and pathwise dependence, the size open. A test that could settle the size: sample hidden parts from their law given Z (for example by running the ensemble to a common Z and branching), and repeat the replica estimate.
- *Fast places.* Hypothesis: with positive sendings the stores alone predict the stores up to O(1/τ). Test, as run: separation at τ = 10 … 160 with the ratio per doubling approaching 2; fails at zero sending, as shown.
- The density, hidden-loop and flux descriptions, D, the variance and the autocorrelation are plain quantities outside the model.

## Review log

| finding | severity | how it was handled | check that covers it |
|---|---|---|---|
| F1: fast places false at zero sending; not uniform near zero | major | Accepted. Statement restricted to positive sendings (or drive), irreducible landing, away from the Perron-one surface, constant depending on the smallest arrival; the false first wording kept as a refuted claim | P1-FAST-NEG (0.714 at τ = 10, 40, 160), P1-FAST-SMALL, P1-FAST |
| F2: "D's largest value follows the jump, usually after" contradicts the log; censored at +5 leads; range equals the grid | major | Accepted and verified from my own run: 18 of 28 before in section A, 33 of 74 strictly before pooled, median +0.037 in gain, 11 of 74 on the window's end. Restated per kind of transition; censoring counted; the fast-sweep "at the fold" case tested and found to be a start-up transient | P3-SW-A-WHERE, P3-SW-A-NOTINV, P3-SW-B, P3-SW-C, P3-START; sweeps statistics |
| F3: the refutation is stated for the trunk, but covers one forecaster family | major | Accepted. Every D statement now names the one family, these three descriptions, leads, window rule and start state, in the lead and in P3 | wording |
| F4: variance includes deterministic curvature; denominators mixed; 74 vs 76 | minor | Accepted. Each count printed with its own denominator; pooled with and without the lead-5 repeats; the curvature stated next to the comparison | group statistics in both scripts |
| F5: "Lipschitz" and "Itô for Lipschitz drift" overstate; noise covered unclear | minor | Accepted. Locally Lipschitz with linear growth and the localised theorem named; noise covered stated (coefficients functions of Z, the records' constant noise included); its failure for noise depending on the hidden part shown | P1-NOISE, P1-NOISE-Z, P1-NOISE-NEG |
| F6: replica numbers are upper bounds | minor | Accepted. Called upper bounds; the decomposition written out; the count of negative sendings in swapped starts measured (2110 of 2400) | P2-REP-UNEQ (relabelled), info line |
| F7a: fold constants not pinned (mutant M4 passes every Shadow check) | minor | Accepted. Pinned against the reviewer's independent values (n = 24 Shadow, two points 24 and 48) and, as a regression, the original n = 48 Shadow values | P0-PIN-IND, P0-PIN-REG |
| F7b: P0-PASS-up accepts exponents 0.57 to 0.73 (M3) | minor | Accepted. Local exponents tested: up within 0.01 of 2/3; down increasing and strictly closer; old conditions kept | P0-PASS-* |
| F7c: P3-D-NEG cannot fail on D's definition (M5) | minor | Accepted. D moved into one function and checked against an exact-rational reimplementation; P3-D-NEG replaced by checks that test what is now claimed (rate dependence, per-transition counts). (The reviewer's own mutant output shows P3-D-NEG printing NOT CONFIRMED under M5, against the review's text; either way it did not pin D) | P3-D-DEF, P3-D-RATE, P3-SW-* |
| F7d: the table cites P3-D-NEG for "D peaks at or after the jump", but its numbers put D 8.85 and 7.2 before | minor | Accepted; the sentence is withdrawn and the table rewritten | P3-D-RATE prints those times |
| F8: "totals alone are never enough" rests on a knife-edge example | minor | Accepted. Reworded to "not sufficient in general", with the knife edge stated | P1-TOT |
| Premise M6: minimality claimed as proved; Z's sufficiency stated without its restriction | major | Accepted. T5-4 reworded as the premise review asks; "none smaller found" is checked, not proved | T5-4 row |
| Premise N2: hidden part called a trace matching the approved trace sentence | moderate | Accepted. Renamed "the part of the present sending the surface cannot feel"; the claimed match withdrawn | wording (P4) |
| Premise N3: no motion picture; "how full" echoes "fills" | moderate | Accepted. The picture now says each place relaxes toward its answer, the fixture's law; the lead speaks of how much a store holds | wording |
| Premise m4: symbols and labels in the plain-words lead | minor | Accepted. The lead has no symbols or agents' labels; numbers and labels moved below | wording |
| Premise m5: refutation stated more widely than the test; the refuted Tikhonov expectation missing from the lead | minor | Accepted; both now in the lead | wording |
| Review: "linear in the spread" checked only to first order | minor (in proofs read) | Accepted; said so in T5-1d and in P1-UNEQ's text | P1-UNEQ |
| Review: totals pair of mine (C2-TOT) did not separate | note | Not a finding against the claim: the reviewer's own pair (B2-TOT) separates; the knife edge is stated | P1-TOT |

**Planted errors (the reviewer's mutation table, re-planted in scratch copies under `OUT/work/final/track5/mut_M*/` and run with the final script).**

| # | planted error | original script | final script (checks that fail) |
|---|---|---|---|
| M1 | closed Z law: relaxation coefficient 1 → 1.001 | caught (33/40) | caught, 48/57: P0-SIL ×3, P0-SIL-GAINS, P0-SPEC, P0-PASS-up, P1-CLOSE ×2, P1-SADDLE |
| M2 | rate-difference formula sign flipped | caught (39/40) | caught, 56/57: P1-RATE |
| M3 | expected slow-passage exponent 2/3 → 0.6 | P0-PASS-up NOT CAUGHT | caught, 54/57: P0-PASS-down-0.00, **P0-PASS-up-0.01**, P0-PASS-down-0.01 |
| M4 | loss λ 0.75 → 0.76 | every Shadow P0-MAP and P0-DRIVE check NOT CAUGHT (only P0-TWO) | caught, 51/57: **P0-PIN-IND, P0-PIN-REG**, P0-TWO ×2, P1-FAST-SMALL, P3-SW-POOL |
| M5 | D replaced by one forecaster's squared prediction | P3-D-NEG reported NOT CAUGHT (only P3-VAR) | caught, 50/57: **P3-D-DEF**, P3-D-RATE, P3-VAR, P3-SW-A-WHERE, P3-SW-A-NOTINV, P3-SW-B, P3-SW-POOL |
| M6 | multiplicative noise (1 + e) on the sendings | caught | caught, 55/57: P1-NOISE, P3-B-DIRECT (and P1-NOISE-NEG now shows the same failure deliberately) |

Each mutant is a full copy of the final folder with one line changed (`OUT/work/final/track5/make_mutants.py`, which asserts the line occurs exactly once); each run exited with code 1 (`mut_M*.out`). The new finding F1 (fast places at zero sending) was not a planted error; it is now a recorded negative (P1-FAST-NEG).

## Sources read

- `OUT/work/t5/T5_RESULTS.md` (whole), `t5_verify.py`, `t5_lib.py`, `t5_exp.py`, `t5_sweeps.py`, `t5_sweeps.log`.
- `FIN/reviews/t5_review.md` (whole); `FIN/reviews/premise_C_review.md` (whole, acting on the T5 parts).
- The reviewer's scripts and logs in `OUT/checks/`: `t5_independent.py` (opening) and `.log`, `t5_independent_b.log`, `t5_independent_c.py` and `.log`, `t5_gainfeature.py` and `.log`, `t5_dbg_sil.py`, `t5_sweeps_newseed.py`, `t5_sweeps_newseed_2027.log` (pooled lines), `t5_mutant_1..6.py` (as diffs) and their `.out` summaries, `t5_exp_m5.py` (as a diff).
- `REPO/theory/APPROVALS.jsonl` rows W-097, W-098, W-100 (the "verbatim" and "topic" fields); `REPO/theory/CURRENT-POSITION.md` lines 33 (state paragraph), 269 (W-100's sentence) and 281 (the trunk's items).
- `FIN/trunk_model.py` (function list; identical to `OUT/shared/trunk_model.py`), imported read-only.

## Recheck log

After the review log above was written, a fresh reviewer rechecked only what had changed since the first reviews (report: `reviews/recheck_track5.md`). Its verdict: sound in substance, residual fixes needed. The orchestrating session applied the residual fixes below on 2026-11-14 and re-ran the script. These last edits were not themselves independently reviewed.

| # | severity | where | what the recheck found | what was done |
|---|---|---|---|---|
| 1 | major | 05_PREDICTIVE_SUFFICIENCY_DT.md, In plain words, What failed | Location for lit to dark under Shadow is claimed as 'usually before the jump'. The count of 18 of 28 includes the 8 fast sweeps, whose largest value the document itself shows to be a start-up transient (T5-3e, P3-START). Without… | applied as proposed |
| 2 | major | 05_PREDICTIVE_SUFFICIENCY_DT.md, Claims table row T5-3A | Same overstatement as in the lead: the 18 'before' settings include the start-up transients. | applied as proposed |
| 3 | major | 05_PREDICTIVE_SUFFICIENCY_DT.md, P3, T5-3A first bullet | Same as above; the contradiction with the third bullet and T5-3e is not stated. | applied as proposed |
| 4 | major | FIN/track5_verify.py, check P3-SW-A-WHERE | The check asserts an interpretation in its label ('location is NOT what refutes') and its condition 'before > after' rests on the fast-sweep start-up transients; at n = 24 without them it is 6 before, 6 after of 12, so the condit… | applied: the check no longer asserts an interpretation; it prints the split with and without the fast sweeps and asserts closeness in gain, that both signs occur, and that the "before" majority is gone without the fast sweeps |
| 5 | minor | 05_PREDICTIVE_SUFFICIENCY_DT.md, In plain words, What failed | Review F4 is recorded as fixed, but the lead's comparison with the variance lacks the caveat about deterministic curvature; the sentence is also ungrammatical. | applied as proposed |
| 6 | minor | 05_PREDICTIVE_SUFFICIENCY_DT.md, In plain words, What failed | The count qualifier is dropped: the largest value comes after the jump in 22 of 26 settings, not in all. | applied as proposed |
| 7 | minor | 05_PREDICTIVE_SUFFICIENCY_DT.md, In plain words, What holds | The minimality sentence is ambiguous. It reads as 'nothing smaller than the two lists was found', but for equal paces only the totals were tried, and with fast places the stores alone come close. | applied as proposed |
| 8 | minor | FIN/track5_verify.py, check P1-FAST-SMALL | It passes by less than 1%: 7.09e-02 against a threshold of 7.14e-02. Its 'decreasing' test compares 0.714 with 0.714 beyond the printed digits, and a 1% change of the loss trips it. | applied: margins widened and the separations printed to four digits |
| 9 | minor | 05_PREDICTIVE_SUFFICIENCY_DT.md, P3, T5-3A second bullet | The rate-dependence statement uses the fast-rate value, which is a start-up transient, as if the rate alone moved it. | applied as proposed |

Every error the recheck planted failed a check (6 of 6).

## Script output

Final run: `cd /tmp && /Users/will/Developer/obelisk/package/.venv/bin/python -B /tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/track5_verify.py` (from a different working directory).

Exit code 0, 57/57 checks, runtime 282.6 s.

Re-run by the orchestrating session after the recheck fixes (2026-11-14), from `/tmp`: exit code 0. The output below is that run; any run line above it is the finaliser's earlier run.

```text
=== P0: resting states against the gain (uptake 1, loss 0.75)
[P0-SIL-shadow_len] silence: the summary's linear part has values exactly -tau (n times) and -lambda (n times), so silence is stable at every gain with no drive: PASS (max dev 0.0e+00 at gain 4, tol=1e-6)
[P0-SIL-shadow_angle] silence: the summary's linear part has values exactly -tau (n times) and -lambda (n times), so silence is stable at every gain with no drive: PASS (max dev 0.0e+00 at gain 4, tol=1e-6)
[P0-SIL-two] silence: the summary's linear part has values exactly -tau (n times) and -lambda (n times), so silence is stable at every gain with no drive: PASS (max dev 0.0e+00 at gain 4, tol=1e-6)
[P0-SIL-full] silence, full state (n=24, length-even): values -tau (P=300 times) and -lambda (24 times): PASS (max dev 0.0e+00, tol=1e-6)
[P0-SIL-GAINS] silence (length-even, n=24): the same values -tau and -lambda at gains 0.5, 30 and 1e4 (the linear part does not involve the gain): PASS (max dev 0.0e+00, 0.0e+00, 0.0e+00, tol=1e-6)
    shadow_len   n=24 drive=0.00  folds at 2.94329   [stable 5.5000->2.9433; unstable 2.9433->9.0426]
    shadow_len   n=24 drive=0.01  folds at 2.89502, 4.92661   [stable 5.5000->2.8951; unstable 2.8950->4.9244; stable 4.9145->0.2564]
    shadow_angle n=24 drive=0.00  folds at 2.92109   [stable 5.5000->2.9211; unstable 2.9212->9.0028]
    shadow_angle n=24 drive=0.01  folds at 2.87241, 4.89739   [stable 5.5000->2.8725; unstable 2.8724->4.8916; stable 4.8906->0.2847]
    shadow_len   n=48 drive=0.00  folds at 2.94172   [stable 5.5000->2.9417; unstable 2.9418->9.0229]
    shadow_len   n=48 drive=0.01  folds at 2.89344, 4.92307   [stable 5.5000->2.8935; unstable 2.8934->4.9198; stable 4.9211->0.2743]
    shadow_angle n=48 drive=0.00  folds at 2.91940   [stable 5.5000->2.9194; unstable 2.9194->9.0483]
    shadow_angle n=48 drive=0.01  folds at 2.87071, 4.89384   [stable 5.5000->2.8707; unstable 2.8708->4.8909; stable 4.8912->0.2877]
    two          n=24 drive=0.00  folds at 3.01360, 3.40764, 3.38058, 3.61307, 3.17049, 4.19417, 2.70249   [stable 5.5000->3.0136; unstable 3.0137->3.4071; stable 3.4076->3.3815; unstable 3.3806->3.6041; stable 3.6128->3.1717; unstable 3.1712->4.1941; stable 4.1847->2.7028; unstable 2.7025->9.0014]
    two          n=24 drive=0.01  folds at 2.96433, 3.19993, 3.19941, 3.24421, 3.02168, 3.21876, 2.50467, 2.52785   [stable 5.5000->2.9644; unstable 2.9644->3.1997; stable 3.1999->3.1994; unstable 3.1998->3.2439; stable 3.2415->3.0217; unstable 3.0252->3.2149; stable 3.2128->2.5050; unstable 2.5051->2.5233; stable 2.5277->0.2930]
    two          n=48 drive=0.00  folds at 3.01310, 3.40944, 3.40376, 3.48257, 3.35853, 3.60335, 3.24872, 3.79791, 3.08447, 4.14132, 2.85517, 4.92719, 2.49895   [stable 5.5000->3.0131; unstable 3.0131->3.4093; stable 3.4093->3.4043; unstable 3.4038->3.4825; stable 3.4811->3.3598; unstable 3.3587->3.6008; stable 3.6032->3.2488; unstable 3.2491->3.7956; stable 3.7978->3.0846; unstable 3.0845->4.1390; stable 4.1413->2.8552; unstable 2.8552->4.9269; stable 4.9272->2.4990; unstable 2.4990->9.0005]
    two          n=48 drive=0.01  folds at 2.96381, 3.21408, 3.18628, 3.22076, 3.09513, 3.20152, 2.93419, 3.10251, 2.68715, 2.79528   [stable 5.5000->2.9638; unstable 2.9638->3.2140; stable 3.2135->3.1869; unstable 3.1865->3.2185; stable 3.2202->3.0959; unstable 3.0959->3.1989; stable 3.2012->2.9345; unstable 2.9344->3.1013; stable 3.1018->2.6872; unstable 2.6874->2.7941; stable 2.7934->0.2957]
    (continuation time 14.8s)
[P0-MAP-shadow_len-24] no drive: one fold, at the least gain found independently by bisection (F0's least_gain); lit branch stable above it, middle branch unstable and fading as the gain grows: PASS (fold 2.943289 vs least gain 2.943289; middle max sending 1.193 at fold -> 0.518 at gain 9.0, tol=1e-5)
[P0-DRIVE-shadow_len-24] drive 0.01: an S of two folds, lit-to-low below the no-drive least gain and low-to-lit above it: PASS (down fold 2.89502 < 2.94329 < up fold 4.92661, tol=exact order)
[P0-MAP-shadow_angle-24] no drive: one fold, at the least gain found independently by bisection (F0's least_gain); lit branch stable above it, middle branch unstable and fading as the gain grows: PASS (fold 2.921087 vs least gain 2.921087; middle max sending 1.138 at fold -> 0.404 at gain 9.0, tol=1e-5)
[P0-DRIVE-shadow_angle-24] drive 0.01: an S of two folds, lit-to-low below the no-drive least gain and low-to-lit above it: PASS (down fold 2.87241 < 2.92109 < up fold 4.89739, tol=exact order)
[P0-MAP-shadow_len-48] no drive: one fold, at the least gain found independently by bisection (F0's least_gain); lit branch stable above it, middle branch unstable and fading as the gain grows: PASS (fold 2.941722 vs least gain 2.941722; middle max sending 1.190 at fold -> 0.582 at gain 9.0, tol=1e-5)
[P0-DRIVE-shadow_len-48] drive 0.01: an S of two folds, lit-to-low below the no-drive least gain and low-to-lit above it: PASS (down fold 2.89344 < 2.94172 < up fold 4.92307, tol=exact order)
[P0-MAP-shadow_angle-48] no drive: one fold, at the least gain found independently by bisection (F0's least_gain); lit branch stable above it, middle branch unstable and fading as the gain grows: PASS (fold 2.919404 vs least gain 2.919404; middle max sending 1.141 at fold -> 0.429 at gain 9.0, tol=1e-5)
[P0-DRIVE-shadow_angle-48] drive 0.01: an S of two folds, lit-to-low below the no-drive least gain and low-to-lit above it: PASS (down fold 2.87071 < 2.91940 < up fold 4.89384, tol=exact order)
[P0-PIN-IND] every fold of the map equals the independently computed value (Shadow n=24 by the reviewer's extended Newton and bisection; two points n=24 and 48 by the reviewer's own continuation): PASS (6 fold lists; worst difference / tolerance 0.47, tol=1e-6 (7-digit values), 1e-5 (5 decimals), 1.5e-4 (unrefined 4-decimal turning points))
[P0-PIN-REG] the n=48 Shadow folds equal the original run's printed values (regression pin, not independent): PASS (4 fold lists; worst difference / tolerance 0.42, tol=1e-6 (7-digit values), 1e-5 (5 decimals), 1.5e-4 (unrefined 4-decimal turning points))
[P0-TWO-24] two points, no drive: the branch snakes; first fold (spread lit state ends) near 3.013, lowest fold = least gain; several stable lit states coexist: PASS (first fold 3.01360, lowest 2.702491 vs least gain 2.702491, 7 folds, 4 stable segments, tol=1e-5 (lowest), 0.002 (first))
[P0-TWO-48] two points, no drive: the branch snakes; first fold (spread lit state ends) near 3.013, lowest fold = least gain; several stable lit states coexist: PASS (first fold 3.01310, lowest 2.498954 vs least gain 2.498954, 13 folds, 7 stable segments, tol=1e-5 (lowest), 0.002 (first))
[P0-STAB] a resting state is stable in time (every value of the summary's linear part negative) exactly when the resting map's Perron root is below one, at every sampled branch point: PASS (499/499 sampled points agree, tol=all)
[P0-SPEC] lit rest (n=24, length-even, gain 3.5): the full state's values are the summary's 2n values plus -tau repeated P-n times: PASS (worst summary value unmatched by 2.3e-09; 276 values at -1 (P-n=276), tol=1e-5)
[P0-PASS-down-0.00] slow sweep, no noise (length-even, n=24): the jump comes after the fold, delayed in gain like (rate)^(2/3): PASS (delays 0.1294, 0.0552, 0.0229 at rates 4e-3, 1e-3, 2.5e-4; ratios 2.346, 2.403 vs 4^(2/3)=2.520; local exponents 0.6152, 0.6324, tol=ratios in (2.2, 2.75); local exponents increasing, strictly closer to 2/3, last within 0.04)
[P0-PASS-up-0.01] slow sweep, no noise (length-even, n=24): the jump comes after the fold, delayed in gain like (rate)^(2/3): PASS (delays 0.1882, 0.0745, 0.0294 at rates 4e-3, 1e-3, 2.5e-4; ratios 2.528, 2.534 vs 4^(2/3)=2.520; local exponents 0.6690, 0.6708, tol=ratios in (2.2, 2.75); local exponents both within 0.01 of 2/3)
[P0-PASS-down-0.01] slow sweep, no noise (length-even, n=24): the jump comes after the fold, delayed in gain like (rate)^(2/3): PASS (delays 0.1300, 0.0558, 0.0233 at rates 4e-3, 1e-3, 2.5e-4; ratios 2.330, 2.392 vs 4^(2/3)=2.520; local exponents 0.6101, 0.6292, tol=ratios in (2.2, 2.75); local exponents increasing, strictly closer to 2/3, last within 0.04)
[P0-INV] no drive, no noise: an up-sweep of the gain from 2 to 8 starting at silence never leaves silence (no upward transition exists): PASS (max total sending 0.0e+00, tol=exactly 0)
[P0-NOISE] no drive, noise 0.3: from silence some runs ignite within 150 time units at gain 6 (middle branch near silence) but not at gain 3.2: PASS (lit fraction 0.75 at gain 6, 0.00 at gain 3.2 (16 runs each), tol=fractions)
=== P1: closure of Z = (arrivals per band, store per band)
[P1-CLOSE-shadow_len] equal place rates, gain varying in time, uneven drive: the closed law of Z alone reproduces the full system's Z: PASS (max relative difference 1.2e-15 over 15 time units, tol=1e-10 (rounding))
[P1-CLOSE-two] equal place rates, gain varying in time, uneven drive: the closed law of Z alone reproduces the full system's Z: PASS (max relative difference 1.1e-15 over 15 time units, tol=1e-10 (rounding))
[P1-EXACT] exact rationals (n=4, two points, a hidden direction made exact): equal rates give identical dA/dt for two states with the same Z, equal to the closed law; unequal rates give a difference of exactly -K^T[(tau - c)(u1 - u2)] for an arbitrary constant c: PASS (K^T du = 0 exactly: True; equal-rate identity: True; unequal-rate formula: True; difference nonzero: True, tol=exact equality)
[P1-PAIR] equal rates: three pairs of full states with equal Z and different hidden parts have identical futures of Z: PASS (initial Z difference 2.8e-17, largest later difference 1.7e-15 over 12 time units, tol=1e-12)
[P1-DECAY] equal rates: the difference of the hidden parts decays exactly like exp(-tau t) and never acts back: PASS (ratio at t=12 / exp(-12) - 1 = 5.7e-09, tol=1e-8 (RK4))
[P1-UNEQ] unequal rates (tau = 1 + s xi): futures of Z from equal-Z pairs separate, by an amount proportional to the spread s for small s (first order only; not proved beyond it): PASS (max relative separation over 10 time units for s=0,0.025,0.05,0.1,0.2,0.4: 3.49e-16, 6.91e-06, 1.38e-05, 2.72e-05, 5.35e-05, 1.04e-04; ratio s=0.05/0.025: 1.989, tol=s=0 below 1e-12; ratio in (1.9, 2.1))
[P1-RATE] unequal rates: at the start the summary's rates differ by exactly -K^T[(tau - mean tau)(u1 - u2)], u = a e: PASS (max |difference| 1.1e-18 (size 4.8e-06), tol=1e-14 relative)
[P1-SADDLE] at the middle resting state (length-even, n=24, gain 3.2, total 0.1459): three states with the same Z; equal rates: all three stay put for 80 time units; unequal rates: the hidden part alone sends one dark and one lit: PASS (equal: max drift 2.2e-16; unequal: totals at t=80 are 0.1459 (unchanged), 0.0000 (dark), 0.5069 (lit); smallest sending 0.003, tol=1e-8; dark < 0.01; lit > 0.4)
[P1-MULTI] two rate groups (0.5 and 2): the per-group summaries (A^(1), A^(2), sigma) close: equal per-group summaries give identical futures, equal Z alone does not: PASS (separation 1.6e-15 with equal per-group summaries, 8.0e-04 with equal Z only, tol=1e-12 vs > 1e-4)
[P1-FAST] fast places (rate tau, equal), sendings with every component positive (here the lit sendings x 1.4 and x 0.6): two states with the same stores have store futures (t >= 0.5) that differ by O(1/tau) as tau grows: PASS (store separations at tau=10,20,40,80,160: 5.92e-02, 3.38e-02, 1.77e-02, 9.07e-03, 4.59e-03; ratios per doubling 1.752, 1.907, 1.957, 1.977, tol=ratios rising toward 2, last in (1.9, 2.1) (asymptotic order 1/tau))
[P1-FAST-NEG] the claim 'with fast places the stores alone are sufficient up to O(1/tau), for every state' is false; counterexample the same stores with the lit sendings and with every sending zero: store separations 0.714, 0.714, 0.714 at tau = 10, 40, 160 (no decay; zero sending is a resting state of the fast law, so that state stays dark while its stores fade): CONFIRMED
[P1-FAST-SMALL] near zero sending the O(1/tau) bound is not uniform: sendings at 1e-8 x lit escape only after a time of order log(1e8)/tau, so the separation stays large at tau = 10 and shrinks only for larger tau: PASS (store separations 7.1361e-01, 7.1360e-01, 7.0925e-02 at tau = 10, 40, 160 (zero sending: 0.7136, 0.7137, 0.7137), tol=> 0.2 at tau 10; not increasing, and strictly smaller at tau 160; < 0.2 x the zero-sending separation at tau 160 (margins widened after the recheck: the first version passed by under 1%))
[P1-TOT] a pair with equal total sending and equal total store but different fates (lit vs dark at t=120): (total sending, total store) is not a sufficient summary in general (one counterexample at one gain; the scan stops at the first scale that separates): PASS (scale 0.400 of the lit state vs a level state: totals 0.204111/0.204111, stores 5.723602/5.723602, totals at t=120: 0.5103 vs 0.0000, tol=exact totals)
[P1-NOISE] noise 0.05 on every coordinate, the same noise draws for both members: equal-Z pairs keep identical Z paths when rates are equal, and separate when unequal: PASS (max separation 2.2e-15 (equal) vs 1.8e-04 (unequal), tol=1e-12 vs > 1e-4)
[P1-NOISE-Z] equal rates, common draws, noise coefficient per place equal to 1 + answer(Z) (a function of Z only): equal-Z pairs keep identical Z paths, as the extended proof says: PASS (max separation 1.9e-15, tol=1e-12)
[P1-NOISE-NEG] the claim 'the closure holds under any noise' is false; counterexample equal rates, common draws, noise coefficient 1 + e on each place (it depends on the hidden part): equal-Z pairs separate by 3.8e-05 (against 1.9e-15 for Z-dependent noise): CONFIRMED
=== P2: predicting the total sending Y and the lit indicator at a later time
    replica equal       E[(f_full-f_tilde)^2] for Y: -6.44e-07 +- 2.56e-07 (Var Y 1.06e-02, mean within-state variance 9.13e-06); for lit: -7.29e-04 +- 6.64e-04
    replica spread 0.7  E[(f_full-f_tilde)^2] for Y: 2.38e-05 +- 3.85e-06 (Var Y 9.81e-03, mean within-state variance 8.23e-06); for lit: 1.46e-03 +- 1.08e-03
    replica spread 1.4  E[(f_full-f_tilde)^2] for Y: 5.93e-05 +- 9.62e-06 (Var Y 8.31e-03, mean within-state variance 6.98e-06); for lit: 5.73e-03 +- 2.53e-03
    swapped starts (same Z, another member's hidden part) with some sending below zero: 2110 of 2400
[P2-REP-EQ] equal rates: E[(f_full - f_tilde)^2], which is zero when the hidden part adds nothing (Monte Carlo conditional means, no fitting), is zero within error: PASS (-6.44e-07 +- 2.56e-07, i.e. -6.1e-05 of Var Y, tol=3 s.e. and 1e-3 of Var Y)
[P2-REP-UNEQ] unequal rates: E[(f_full - f_tilde)^2] is above zero and larger for the larger spread; it is an UPPER BOUND on the information the hidden part adds (f_tilde draws hidden parts from the marginal, not from their law given Z), not an estimate of it: PASS (spread 0.7: 2.38e-05 +- 3.85e-06 (0.24% of Var Y); spread 1.4: 5.93e-05 +- 9.62e-06 (0.71% of Var Y), tol=> 3 s.e.; increasing)
    Tikhonov equal      R2(Z) 0.9913+-0.0003  R2(full) 0.9884+-0.0007  gain from full -0.0029+-0.0005  Brier(Z) 0.0586  Brier gain -0.0061+-0.0013  lit fraction 0.50
    Tikhonov spread 0.7 R2(Z) 0.9896+-0.0005  R2(full) 0.9887+-0.0008  gain from full -0.0009+-0.0003  Brier(Z) 0.0586  Brier gain -0.0060+-0.0012  lit fraction 0.50
[P2-TIK-EQ] equal rates, one Tikhonov least-squares family on [x, x^2]: the full-state forecaster does not beat the Z forecaster (3 seeds): PASS (R2 gain -0.0029 +- 0.0005, Brier gain -0.0061 +- 0.0013, tol=<= 2 s.d.)
[P2-TIK-NEG] the claim 'with unequal rates a fitted forecaster on the full state beats one on Z' is false; counterexample spread 0.7, the same family: R2 gain -0.0009 +- 0.0003 and Brier gain -0.0060 +- 0.0012; the replica upper bound on the information (0.24% of Var Y) is below what the 600-feature fit can use: CONFIRMED
=== P3: disagreement D(t) between three coarse descriptions
[P3-D-DEF] the disagreement D(t) = sum_i w_i (p_i - p_hat)^2 with weights proportional to 1/(windowed mean squared error of the forecasts whose outcomes are known) equals an exact-rational reimplementation; it is zero when the forecasts agree: PASS (max relative difference 8.4e-16 over 40 times; identical forecasts give max D 2.0e-31, tol=1e-9 relative; identical forecasts below 1e-25 (zero up to rounding of weights that sum to one))
    down drive 0.00 rate 5e-03 noise 0.03: fold 2.9433, jump at gain 2.7950 (29.7 time units after the fold); D peak -8.85, var peak +10.00, ac1 peak -20.30 time units from the jump; D peak -0.1000 in gain from the fold; Kendall tau before the jump D -0.16 var 0.32 ac1 -0.01; D/baseline at -4,-2,-1,0,+1 leads [0.83, 0.7, 0.8, 0.74, 1.11]; var [3.0, 3.7, 7.1, 12.5, 23.4]
    down drive 0.00 rate 5e-02 noise 0.03: fold 2.9433, jump at gain 2.3758 (11.3 time units after the fold); D peak -7.20, var peak +3.20, ac1 peak -2.15 time units from the jump; D peak -0.2100 in gain from the fold; Kendall tau before the jump D 0.12 var -0.10 ac1 -0.08; D/baseline at -4,-2,-1,0,+1 leads [5.83, 1.6, 0.3, 1.87, 2.82]; var [0.9, 0.5, 0.5, 0.6, 0.7]
    up   drive 0.01 rate 5e-03 noise 0.03: fold 4.9266, jump at gain 5.1381 (42.3 time units after the fold); D peak +2.80, var peak +2.15, ac1 peak +3.10 time units from the jump; D peak +0.2277 in gain from the fold; Kendall tau before the jump D -0.20 var 0.25 ac1 0.14; D/baseline at -4,-2,-1,0,+1 leads [0.66, 3.79, 28.87, 66.15, 69.05]; var [7.4, 184.6, 2688.2, 40917.4, 111754.7]
    up   drive 0.01 rate 5e-02 noise 0.03: fold 4.9266, jump at gain 5.9166 (19.8 time units after the fold); D peak +2.40, var peak -0.60, ac1 peak -12.35 time units from the jump; D peak +1.1175 in gain from the fold; Kendall tau before the jump D 0.16 var 0.26 ac1 0.18; D/baseline at -4,-2,-1,0,+1 leads [1.18, 0.89, 1.96, 3.48, 1.96]; var [0.8, 3.8, 234.1, 1090.9, 922.4]
[P3-D-RATE] lit to dark (length-even, n=24, noise 0.03): D's largest value moves, in gain from the fold, when only the sweep rate changes (5e-3 vs 5e-2): its place is not invariant: PASS (-0.100 at rate 5e-3, -0.210 at rate 5e-2; in time from the jump -8.85 and -7.20, tol=difference > 0.1 in gain)
[P3-VAR] slow up-sweep with drive (rate 5e-3, noise 0.03): the variance of Y rises before the jump earlier than D does (ratio to baseline at 4 leads before the jump): PASS (var 7.35 vs D 0.66 at -4 leads; Kendall tau var 0.25 vs D -0.20, tol=comparison)
[P3-B-DIRECT] at the fold crossing of a noisy sweep, swapping the hidden-loop part between runs (Z kept) leaves the next 40 time units of Y unchanged under the same noise when rates are equal: PASS (max relative change of Y: 9.9e-16 (equal), 1.1e-03 (unequal, spread 0.7), tol=1e-12 vs > 1e-4)
[P3-FIT-NEG] the claim 'a fitted forecaster gains from the hidden-loop description only if it carries information beyond Z' is false; counterexample equal rates (where it carries none, P3-B-DIRECT), the Z+hidden forecaster's squared error near the jump is 0.874 of the Z forecaster's (log ratio -0.131 +- 0.038 over 8 test runs): the gain is the family's misfit of a function of Z, not information: CONFIRMED
[P3-GAIN] the misfit reading survives the reviewer's test: giving every forecaster the (otherwise unseen) gain changes the Z forecaster's error near the jump by little, while the hidden description still lowers the error beyond Z + gain: PASS (log error ratio Z+gain / Z -0.006 +- 0.002; Z+hidden+gain / Z+gain -0.129 +- 0.037, tol=|Z+gain / Z| < 0.05; Z+hidden+gain / Z+gain below zero by 2 s.e.)
=== P3 sweeps at n=24 (seed 11): per kind of transition
    (sweeps time 146.2s)
  [A: Shadow lit to dark, no drive, n=24] 18 settings with a jump
    jump minus fold in gain: median -0.148, range [-0.570, -0.023]
    D   median largest value vs jump: before (< -L/2) 12, at 0, after (> +L/2) 6 of 18 (strictly before 12; on the window's end +5 leads 2); per test run before/at/after 0.60/0.01/0.40; gain from fold median -0.024 (|.| median 0.072), range [-0.210, +0.135]; above 2x baseline at -4 leads 2/18, at -2 leads 0/18; Kendall > 0.3 0/18
    var median largest value vs jump: before (< -L/2) 4, at 0, after (> +L/2) 14 of 18 (strictly before 4; on the window's end +5 leads 10); per test run before/at/after 0.24/0.01/0.74; gain from fold median -0.043 (|.| median 0.043), range [-0.778, -0.023]; above 2x baseline at -4 leads 10/18, at -2 leads 10/18; Kendall > 0.3 10/18
    ac1 median largest value vs jump: before (< -L/2) 16, at 2, after (> +L/2) 0 of 18 (strictly before 18; on the window's end +5 leads 0); per test run before/at/after 0.79/0.09/0.12; gain from fold median -0.039 (|.| median 0.047), range [-0.535, +0.097]; above 2x baseline at -4 leads 0/18, at -2 leads 0/18; Kendall > 0.3 6/18
  [B: Shadow low to lit, drive 0.01, n=24] 18 settings with a jump
    jump minus fold in gain: median +0.211, range [-0.389, +0.990]
    D   median largest value vs jump: before (< -L/2) 3, at 0, after (> +L/2) 13 of 16 (strictly before 3; on the window's end +5 leads 4); per test run before/at/after 0.15/0.08/0.66; gain from fold median +0.241 (|.| median 0.266), range [-0.289, +1.117]; above 2x baseline at -4 leads 5/14, at -2 leads 8/16; Kendall > 0.3 4/16
    var median largest value vs jump: before (< -L/2) 0, at 6, after (> +L/2) 10 of 16 (strictly before 6; on the window's end +5 leads 4); per test run before/at/after 0.04/0.26/0.58; gain from fold median +0.226 (|.| median 0.253), range [-0.289, +0.962]; above 2x baseline at -4 leads 10/14, at -2 leads 12/16; Kendall > 0.3 10/16
    ac1 median largest value vs jump: before (< -L/2) 4, at 0, after (> +L/2) 12 of 16 (strictly before 4; on the window's end +5 leads 4); per test run before/at/after 0.38/0.01/0.51; gain from fold median +0.193 (|.| median 0.222), range [-0.284, +0.505]; above 2x baseline at -4 leads 2/14, at -2 leads 4/16; Kendall > 0.3 6/16
  [C: two points, spread lit state ends, n=24] 9 settings with a jump
    jump minus fold in gain: median -0.149, range [-0.570, -0.005]
    D   median largest value vs jump: before (< -L/2) 7, at 0, after (> +L/2) 2 of 9 (strictly before 7; on the window's end +5 leads 1); per test run before/at/after 0.78/0.03/0.19; gain from fold median +0.070 (|.| median 0.093), range [-0.093, +0.150]; above 2x baseline at -4 leads 2/9, at -2 leads 3/9; Kendall > 0.3 3/9
    var median largest value vs jump: before (< -L/2) 4, at 0, after (> +L/2) 5 of 9 (strictly before 4; on the window's end +5 leads 4); per test run before/at/after 0.36/0.01/0.62; gain from fold median -0.043 (|.| median 0.043), range [-0.783, +0.013]; above 2x baseline at -4 leads 5/9, at -2 leads 5/9; Kendall > 0.3 4/9
    ac1 median largest value vs jump: before (< -L/2) 9, at 0, after (> +L/2) 0 of 9 (strictly before 9; on the window's end +5 leads 0); per test run before/at/after 0.83/0.10/0.07; gain from fold median -0.021 (|.| median 0.032), range [-0.505, +0.063]; above 2x baseline at -4 leads 0/9, at -2 leads 0/9; Kendall > 0.3 3/9
  [pooled A-C, n=24] 45 settings with a jump
    jump minus fold in gain: median -0.038, range [-0.570, +0.990]
    D   median largest value vs jump: before (< -L/2) 22, at 0, after (> +L/2) 21 of 43 (strictly before 22; on the window's end +5 leads 7); per test run before/at/after 0.45/0.04/0.46; gain from fold median +0.049 (|.| median 0.100), range [-0.289, +1.117]; above 2x baseline at -4 leads 9/41, at -2 leads 11/43; Kendall > 0.3 7/43
    var median largest value vs jump: before (< -L/2) 8, at 6, after (> +L/2) 29 of 43 (strictly before 14; on the window's end +5 leads 18); per test run before/at/after 0.19/0.11/0.66; gain from fold median -0.039 (|.| median 0.198), range [-0.783, +0.962]; above 2x baseline at -4 leads 25/41, at -2 leads 27/43; Kendall > 0.3 24/43
    ac1 median largest value vs jump: before (< -L/2) 29, at 2, after (> +L/2) 12 of 43 (strictly before 31; on the window's end +5 leads 4); per test run before/at/after 0.63/0.06/0.26; gain from fold median +0.010 (|.| median 0.097), range [-0.535, +0.505]; above 2x baseline at -4 leads 2/41, at -2 leads 4/43; Kendall > 0.3 15/43
[P3-SW-A-WHERE] lit to dark under Shadow (18 settings at n=24): in gain, D's largest value (median over test runs) sits close to the fold (median distance below 0.1); it comes before the jump in some settings and after it in others; over all settings it is more often before, but that majority is the fast sweeps, whose largest value is a start-up transient: without them it is not more often before than after: PASS (all settings: before 12, at 0, after 6 of 18; without the rate-5e-2 sweeps: before 6, after 6 of 12; distance in gain from the fold: median 0.072, signed median -0.024, tol=median |gain offset| < 0.1; both signs occur; before > after with the fast sweeps, before <= after without them)
[P3-SW-A-NOTINV] lit to dark under Shadow: the timing of D's largest value is not the same across settings: it comes before the jump in some and after it in others, over a span of more than 10 leads: PASS (median time of D's largest value from the jump ranges over [-127.2, +5.0] leads, tol=both signs; span > 10 leads)
[P3-SW-A-WARN] lit to dark under Shadow: as a warning that rises before the jump, D is weaker than the variance of the total sending (fewer settings above twice baseline 4 leads before the jump; fewer rising trends): PASS (above 2x baseline at -4 leads: D 2/18, variance 10/18; Kendall > 0.3: D 0/18, variance 10/18, tol=D count < variance count, both)
[P3-SW-B] low to lit with drive under Shadow (n=24): D's largest value comes after the jump in most settings, and D warns less often than the variance: PASS (after 13 of 16; above 2x baseline at -4 leads: D 5/14, variance 10/14; Kendall > 0.3: D 4/16, variance 10/16, tol=after > half; D counts < variance counts)
[P3-SW-C] two points, the spread lit state ends (n=24): D's largest value comes before the jump in most settings, and D warns no more often than the variance: PASS (before 7 of 9; above 2x baseline at -4 leads: D 2/9, variance 5/9; Kendall > 0.3: D 3/9, variance 4/9, tol=before > half; D counts <= variance counts)
[P3-SW-POOL] pooled over the 43 settings at n=24 with an indicator (seed 11): the counts the reviewer read for this subset (D above twice baseline at -4 leads 22%, variance 61%; rising trend D 16%, variance 56%) are reproduced exactly: PASS (D 9/41, variance 25/41 at -4 leads; Kendall D 7/43, variance 24/43, tol=exact counts)
[P3-START] fast lit-to-dark sweep (rate 5e-2, length-even, n=24, noise 0.03) started 0.25, 0.75, 1.5 above the fold: the jump stays put but D's largest value moves with the start, a few time units after it (a start-up transient, not a property of the fold): PASS (jump at gains 2.3758, 2.3683, 2.3683; D's largest value -0.210, +0.475, +1.368 in gain from the fold, 9.2, 5.5, 2.6 time units after the start, tol=jump spread < 0.02; D offset spread > 0.5; within 15 time units of the start)
runtime 265.5 s
SUMMARY T5: 57/57 checks passed
```

### Sweeps output

`cd /tmp/obelisk-foundations-onslaught-20261114/work/final/track5 && PY -B /tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/track5_sweeps.py 11 full <that folder>` (exit code 0, 365.8 s while another job ran; seed 11 reproduces the original run's numbers line for line):

```text
seed 11; fold maps ready (14.3s)
=== A. lit to dark, no drive (Shadow) ===
shadow_len   n=24 down drv=0.00 rate=5e-04 noise=3e-03 L=2 | fold 2.9433 jump@2.9074 (+71.8 t) ok 8/8
      D   argmax  +10.00 t [+10.00,+10.00] (gain -0.041 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.05  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.6 1.8 1.9 2 2.3 3.3 5.7
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.041 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.83  profile(-8,-4,-2,-1,0,+1,+3 leads) 6.5e+02 1.7e+03 2.9e+03 4e+03 5.6e+03 8.2e+03 1.8e+04
      ac1 argmax -139.00 t [-148.88,-122.75] (gain +0.034 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.46  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.063 (log -2.826 +- 0.136); near-jump skill Z 0.9995, hidden alone 0.9998   (6.5s)
shadow_len   n=24 down drv=0.00 rate=5e-04 noise=3e-02 L=2 | fold 2.9433 jump@2.9067 (+73.2 t) ok 8/8
      D   argmax   +7.00 t [+6.50,+8.12] (gain -0.040 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.14  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 1.4 1.5 1.7 1.9 2.1 2.6
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.042 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.52  profile(-8,-4,-2,-1,0,+1,+3 leads) 10 22 41 57 80 1.2e+02 2.5e+02
      ac1 argmax  -35.50 t [-85.25,-29.38] (gain -0.018 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.44  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.520 (log -0.673 +- 0.045); near-jump skill Z 0.9947, hidden alone 0.9827   (6.5s)
shadow_len   n=24 down drv=0.00 rate=5e-04 noise=3e-01 L=2 | fold 2.9433 jump@2.9162 (+54.2 t) ok 8/8
      D   argmax -254.50 t [-280.62,-58.00] (gain +0.095 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.02  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 0.97 0.97 0.99 1 0.97
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.029 from fold)  before/at/after 0.12/0.00/0.88  Kendall +0.46  profile(-8,-4,-2,-1,0,+1,+3 leads) 2.2 2.2 2.3 2.3 2.6 3.2 5.2
      ac1 argmax  -26.00 t [-46.12,+10.00] (gain -0.017 from fold)  before/at/after 0.62/0.00/0.38  Kendall +0.46  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.992 (log -0.007 +- 0.003); near-jump skill Z 0.8733, hidden alone 0.8332   (6.6s)
shadow_len   n=24 down drv=0.00 rate=5e-03 noise=3e-03 L=2 | fold 2.9433 jump@2.7953 (+29.6 t) ok 8/8
      D   argmax   +8.95 t [+8.60,+9.38] (gain -0.193 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.08  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.59 0.81 1.1 1.1 0.92 1.1 2.8
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.198 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.77  profile(-8,-4,-2,-1,0,+1,+3 leads) 19 94 2.1e+02 3.8e+02 6.7e+02 1.1e+03 8.3e+02
      ac1 argmax  -49.05 t [-53.60,-36.95] (gain +0.097 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.00  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.385 (log -0.967 +- 0.126); near-jump skill Z 1.0000, hidden alone 0.9999   (1.3s)
shadow_len   n=24 down drv=0.00 rate=5e-03 noise=3e-02 L=2 | fold 2.9433 jump@2.7950 (+29.7 t) ok 8/8
      D   argmax   -8.85 t [-54.68,+6.95] (gain -0.100 from fold)  before/at/after 0.50/0.00/0.50  Kendall -0.16  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.77 0.83 0.7 0.8 0.74 1.1 1.7
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.198 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.32  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.3 3 3.7 7.1 13 23 15
      ac1 argmax  -20.30 t [-24.47,-17.15] (gain -0.045 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.01  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.99 0.98 0.99 0.99 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.874 (log -0.131 +- 0.038); near-jump skill Z 0.9990, hidden alone 0.9899   (1.3s)
shadow_len   n=24 down drv=0.00 rate=5e-03 noise=3e-01 L=2 | fold 2.9433 jump@2.7998 (+28.7 t) ok 8/8
      D   argmax  -31.50 t [-46.60,-10.55] (gain +0.041 from fold)  before/at/after 0.75/0.12/0.12  Kendall -0.19  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.77 0.82 0.81 0.8 0.88 0.9 0.89
      var argmax  -20.60 t [-26.50,-10.80] (gain -0.023 from fold)  before/at/after 0.88/0.12/0.00  Kendall +0.06  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.8 1 0.95 1.2 1.1 0.85 0.57
      ac1 argmax  -17.20 t [-24.22,-7.55] (gain -0.048 from fold)  before/at/after 0.88/0.12/0.00  Kendall +0.11  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 0.99 1 0.99 0.97
      hidden part near the jump: fitted Z+hidden / Z squared error 1.017 (log 0.016 +- 0.009); near-jump skill Z 0.9383, hidden alone 0.8759   (1.3s)
shadow_len   n=24 down drv=0.00 rate=5e-02 noise=3e-03 L=2 | fold 2.9433 jump@2.3733 (+11.4 t) ok 8/8
      D   argmax  -11.95 t [-13.57,-9.00] (gain +0.027 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.14  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.49 1.1 0.22 0.48 0.87 0.17
      var argmax   +4.15 t [+4.08,+4.33] (gain -0.778 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.50  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.12 0.11 0.12 0.02 0.59 1.6
      ac1 argmax   -0.70 t [-3.35,+2.95] (gain -0.535 from fold)  before/at/after 0.38/0.38/0.25  Kendall -0.11  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.99 0.85 0.92 0.48 0.97 0.99
      hidden part near the jump: fitted Z+hidden / Z squared error 0.840 (log -0.180 +- 0.036); near-jump skill Z 1.0000, hidden alone 0.9999   (0.3s)
shadow_len   n=24 down drv=0.00 rate=5e-02 noise=3e-02 L=2 | fold 2.9433 jump@2.3758 (+11.3 t) ok 8/8
      D   argmax   -7.20 t [-7.60,-6.23] (gain -0.210 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.12  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 5.8 1.6 0.3 1.9 2.8 0.38
      var argmax   +3.20 t [-5.98,+3.73] (gain -0.725 from fold)  before/at/after 0.38/0.00/0.62  Kendall -0.10  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.86 0.53 0.5 0.6 0.7 0.85
      ac1 argmax   -2.15 t [-5.05,-1.17] (gain -0.460 from fold)  before/at/after 0.75/0.12/0.12  Kendall -0.08  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 1 1.2 0.24 0.14 0.94 1.5
      hidden part near the jump: fitted Z+hidden / Z squared error 1.023 (log 0.026 +- 0.015); near-jump skill Z 0.9997, hidden alone 0.9993   (0.3s)
shadow_len   n=24 down drv=0.00 rate=5e-02 noise=3e-01 L=2 | fold 2.9433 jump@2.3858 (+11.2 t) ok 8/8
      D   argmax  -13.30 t [-13.80,-12.30] (gain +0.118 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.25  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.67 0.29 0.2 0.1 0.097 0.034
      var argmax  -10.65 t [-12.55,-3.97] (gain -0.035 from fold)  before/at/after 0.88/0.00/0.12  Kendall -0.07  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 1.1 0.96 0.67 1.1 0.82 0.57
      ac1 argmax   -5.25 t [-9.92,+0.10] (gain -0.303 from fold)  before/at/after 0.50/0.25/0.25  Kendall -0.06  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.83 0.87 1.1 0.92 0.054 0.91
      hidden part near the jump: fitted Z+hidden / Z squared error 1.009 (log 0.008 +- 0.011); near-jump skill Z 0.9903, hidden alone 0.9782   (0.3s)
shadow_len   n=48 down drv=0.00 rate=5e-04 noise=3e-02 L=2 | fold 2.9417 jump@2.9055 (+72.5 t) ok 8/8
      D   argmax   +7.75 t [+7.25,+8.62] (gain -0.040 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.38  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 1.6 1.9 2.1 2.5 2.8 3.5
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.041 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.52  profile(-8,-4,-2,-1,0,+1,+3 leads) 17 43 73 1e+02 1.4e+02 2e+02 4.3e+02
      ac1 argmax -194.00 t [-229.62,-163.12] (gain +0.061 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.27  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.672 (log -0.445 +- 0.114); near-jump skill Z 0.9985, hidden alone 0.9950   (18.2s)
shadow_len   n=48 down drv=0.00 rate=5e-03 noise=3e-02 L=2 | fold 2.9417 jump@2.7930 (+29.8 t) ok 8/8
      D   argmax   -8.15 t [-28.65,+8.20] (gain -0.108 from fold)  before/at/after 0.50/0.00/0.50  Kendall -0.35  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.6 0.51 0.52 0.68 0.96 1.3 1.5
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.199 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.31  profile(-8,-4,-2,-1,0,+1,+3 leads) 3.8 6.4 12 14 24 40 38
      ac1 argmax  -43.85 t [-52.90,-29.17] (gain +0.067 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.10  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 0.99 0.99 0.98 0.99 0.99 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.880 (log -0.114 +- 0.043); near-jump skill Z 0.9996, hidden alone 0.9981   (3.6s)
shadow_len   n=48 down drv=0.00 rate=5e-02 noise=3e-02 L=2 | fold 2.9417 jump@2.3717 (+11.4 t) ok 8/8
      D   argmax  -12.15 t [-14.02,-6.47] (gain +0.040 from fold)  before/at/after 0.88/0.00/0.12  Kendall -0.28  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.28 0.38 0.22 0.35 0.38 0.066
      var argmax   +4.50 t [+4.00,+5.30] (gain -0.795 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.19  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.63 0.35 0.46 0.22 0.92 1
      ac1 argmax   -7.35 t [-10.95,-1.05] (gain -0.203 from fold)  before/at/after 0.75/0.00/0.25  Kendall -0.09  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.61 0.97 0.63 0.5 0.83 0.89
      hidden part near the jump: fitted Z+hidden / Z squared error 1.026 (log 0.025 +- 0.027); near-jump skill Z 0.9998, hidden alone 0.9994   (0.9s)
shadow_len   n=48 down drv=0.00 rate=5e-03 noise=3e-03 L=2 | fold 2.9417 jump@2.7932 (+29.7 t) ok 8/8
      D   argmax   +7.85 t [+7.62,+8.02] (gain -0.188 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.24  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 1.4 1.2 1.1 1.5 2.9 4
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.199 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.79  profile(-8,-4,-2,-1,0,+1,+3 leads) 25 1.2e+02 3.2e+02 5.3e+02 8.9e+02 1.5e+03 1.2e+03
      ac1 argmax  -49.70 t [-54.83,-43.95] (gain +0.100 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.02  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.382 (log -0.975 +- 0.160); near-jump skill Z 1.0000, hidden alone 1.0000   (3.2s)
shadow_len   n=48 down drv=0.00 rate=5e-03 noise=3e-01 L=2 | fold 2.9417 jump@2.7832 (+31.7 t) ok 8/8
      D   argmax  -37.35 t [-49.67,-24.60] (gain +0.028 from fold)  before/at/after 0.88/0.00/0.12  Kendall -0.15  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.92 0.71 0.75 0.9 0.95 0.86 0.84
      var argmax   -8.55 t [-28.18,-4.00] (gain -0.093 from fold)  before/at/after 0.75/0.00/0.25  Kendall +0.09  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.4 1.7 0.87 1.1 1.1 1.1 0.92
      ac1 argmax  -39.80 t [-49.33,-17.83] (gain +0.034 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.06  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 0.97 0.99 0.99 0.99 0.99
      hidden part near the jump: fitted Z+hidden / Z squared error 0.996 (log -0.003 +- 0.009); near-jump skill Z 0.9699, hidden alone 0.9437   (3.6s)
shadow_angle n=24 down drv=0.00 rate=5e-04 noise=3e-03 L=2 | fold 2.9211 jump@2.8852 (+71.8 t) ok 8/8
      D   argmax  +10.00 t [+10.00,+10.00] (gain -0.041 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.06  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.4 1.6 1.7 1.9 2.2 3.2 5.5
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.041 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.82  profile(-8,-4,-2,-1,0,+1,+3 leads) 6.1e+02 1.6e+03 2.7e+03 3.7e+03 5.3e+03 7.6e+03 1.7e+04
      ac1 argmax -130.75 t [-148.88,-115.25] (gain +0.030 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.46  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.063 (log -2.824 +- 0.139); near-jump skill Z 0.9994, hidden alone 0.9998   (6.5s)
shadow_angle n=24 down drv=0.00 rate=5e-04 noise=3e-02 L=2 | fold 2.9211 jump@2.8843 (+73.5 t) ok 8/8
      D   argmax   +7.50 t [+6.88,+8.00] (gain -0.040 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.22  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1.4 1.5 1.7 1.8 2 2.3
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.042 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.51  profile(-8,-4,-2,-1,0,+1,+3 leads) 10 21 41 57 80 1.1e+02 2.4e+02
      ac1 argmax  -35.25 t [-71.50,-25.25] (gain -0.021 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.44  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.823 (log -0.198 +- 0.053); near-jump skill Z 0.9964, hidden alone 0.9825   (6.7s)
shadow_angle n=24 down drv=0.00 rate=5e-04 noise=3e-01 L=2 | fold 2.9211 jump@2.8976 (+47.0 t) ok 8/8
      D   argmax -246.75 t [-273.25,-57.88] (gain +0.100 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.10  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.98 0.98 0.93 0.92 0.93 0.96 0.94
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.028 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.46  profile(-8,-4,-2,-1,0,+1,+3 leads) 2 2.2 2.2 2.4 2.6 2.9 4.5
      ac1 argmax   -5.25 t [-29.12,+10.00] (gain -0.017 from fold)  before/at/after 0.50/0.00/0.50  Kendall +0.45  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.990 (log -0.008 +- 0.003); near-jump skill Z 0.8772, hidden alone 0.8244   (7.0s)
shadow_angle n=24 down drv=0.00 rate=5e-03 noise=3e-03 L=2 | fold 2.9211 jump@2.7731 (+29.6 t) ok 8/8
      D   argmax   +8.90 t [+8.65,+9.40] (gain -0.193 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.22  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.47 0.64 0.71 0.79 0.64 0.74 2.6
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.198 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.77  profile(-8,-4,-2,-1,0,+1,+3 leads) 18 90 2e+02 3.6e+02 6.4e+02 1e+03 8.1e+02
      ac1 argmax  -49.05 t [-53.50,-36.88] (gain +0.097 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.00  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.531 (log -0.648 +- 0.110); near-jump skill Z 1.0000, hidden alone 0.9999   (1.4s)
shadow_angle n=24 down drv=0.00 rate=5e-03 noise=3e-02 L=2 | fold 2.9211 jump@2.7728 (+29.7 t) ok 8/8
      D   argmax  -36.60 t [-54.68,+7.05] (gain +0.039 from fold)  before/at/after 0.62/0.00/0.38  Kendall -0.10  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.8 0.72 0.56 0.62 0.65 0.99 1.5
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.198 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.32  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.4 2.8 3.3 6.5 12 23 14
      ac1 argmax  -22.50 t [-31.43,-18.05] (gain -0.038 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.02  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 0.98 0.99 0.99 1 0.99 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.816 (log -0.199 +- 0.044); near-jump skill Z 0.9989, hidden alone 0.9894   (1.6s)
shadow_angle n=24 down drv=0.00 rate=5e-03 noise=3e-01 L=2 | fold 2.9211 jump@2.7748 (+29.2 t) ok 8/8
      D   argmax  -35.35 t [-46.75,-23.30] (gain +0.049 from fold)  before/at/after 0.88/0.00/0.12  Kendall -0.15  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.8 0.76 0.83 0.83 0.95 0.97 0.96
      var argmax  -14.90 t [-24.62,-3.98] (gain -0.039 from fold)  before/at/after 0.88/0.12/0.00  Kendall +0.07  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.81 0.96 0.93 1.3 1.2 0.79 0.54
      ac1 argmax  -22.65 t [-24.73,-6.98] (gain -0.040 from fold)  before/at/after 0.88/0.12/0.00  Kendall +0.10  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 0.99 0.99 0.99 0.98 0.98
      hidden part near the jump: fitted Z+hidden / Z squared error 1.018 (log 0.016 +- 0.010); near-jump skill Z 0.9362, hidden alone 0.8726   (1.5s)
shadow_angle n=24 down drv=0.00 rate=5e-02 noise=3e-03 L=2 | fold 2.9211 jump@2.3511 (+11.4 t) ok 8/8
      D   argmax  -11.25 t [-12.07,-10.60] (gain -0.007 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.45  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.35 0.35 0.11 0.31 0.11 0.1
      var argmax   +4.15 t [+4.08,+4.25] (gain -0.777 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.53  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.12 0.1 0.11 0.019 0.62 1.5
      ac1 argmax   -0.70 t [-3.35,+2.95] (gain -0.535 from fold)  before/at/after 0.38/0.38/0.25  Kendall -0.12  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.99 0.84 0.91 0.48 0.97 0.99
      hidden part near the jump: fitted Z+hidden / Z squared error 0.848 (log -0.168 +- 0.031); near-jump skill Z 1.0000, hidden alone 0.9999   (0.3s)
shadow_angle n=24 down drv=0.00 rate=5e-02 noise=3e-02 L=2 | fold 2.9211 jump@2.3561 (+11.3 t) ok 8/8
      D   argmax   -7.15 t [-7.60,-6.23] (gain -0.210 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.15  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 5.8 1.7 0.32 1.4 3 0.47
      var argmax   +3.20 t [-5.98,+3.73] (gain -0.725 from fold)  before/at/after 0.38/0.00/0.62  Kendall -0.10  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.86 0.51 0.48 0.62 0.71 0.81
      ac1 argmax   -2.15 t [-5.05,-1.10] (gain -0.460 from fold)  before/at/after 0.75/0.12/0.12  Kendall -0.08  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.98 1.1 0.19 0.26 0.96 1.5
      hidden part near the jump: fitted Z+hidden / Z squared error 1.025 (log 0.028 +- 0.016); near-jump skill Z 0.9997, hidden alone 0.9993   (0.3s)
shadow_angle n=24 down drv=0.00 rate=5e-02 noise=3e-01 L=2 | fold 2.9211 jump@2.3636 (+11.2 t) ok 8/8
      D   argmax  -13.75 t [-13.85,-12.35] (gain +0.135 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.24  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.67 0.27 0.2 0.11 0.12 0.04
      var argmax  -10.45 t [-12.70,-3.90] (gain -0.045 from fold)  before/at/after 0.88/0.00/0.12  Kendall -0.08  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.8 0.96 0.63 1 0.97 0.52
      ac1 argmax   -9.75 t [-10.90,+0.10] (gain -0.100 from fold)  before/at/after 0.62/0.12/0.25  Kendall -0.05  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.78 1.1 0.63 0.97 0.62 0.69
      hidden part near the jump: fitted Z+hidden / Z squared error 1.009 (log 0.008 +- 0.014); near-jump skill Z 0.9903, hidden alone 0.9782   (0.3s)
shadow_angle n=48 down drv=0.00 rate=5e-04 noise=3e-02 L=2 | fold 2.9194 jump@2.8832 (+72.5 t) ok 8/8
      D   argmax   +8.00 t [+7.50,+8.12] (gain -0.040 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.36  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 1.7 2 2.2 2.5 2.8 3.3
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.041 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.52  profile(-8,-4,-2,-1,0,+1,+3 leads) 17 42 72 95 1.3e+02 1.8e+02 4e+02
      ac1 argmax -194.50 t [-229.62,-163.12] (gain +0.061 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.28  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.704 (log -0.387 +- 0.108); near-jump skill Z 0.9983, hidden alone 0.9941   (22.6s)
shadow_angle n=48 down drv=0.00 rate=5e-03 noise=3e-02 L=2 | fold 2.9194 jump@2.7707 (+29.8 t) ok 8/8
      D   argmax   -6.65 t [-28.65,+8.15] (gain -0.115 from fold)  before/at/after 0.50/0.00/0.50  Kendall -0.41  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.52 0.41 0.44 0.64 0.88 1.1 1.4
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.199 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.31  profile(-8,-4,-2,-1,0,+1,+3 leads) 4 5.7 12 13 23 38 36
      ac1 argmax  -43.75 t [-52.90,-29.15] (gain +0.067 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.09  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 0.99 0.99 0.98 0.99 0.99 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.847 (log -0.150 +- 0.048); near-jump skill Z 0.9996, hidden alone 0.9981   (4.7s)
shadow_angle n=48 down drv=0.00 rate=5e-02 noise=3e-02 L=2 | fold 2.9194 jump@2.3494 (+11.4 t) ok 8/8
      D   argmax  -12.05 t [-13.35,-4.67] (gain +0.035 from fold)  before/at/after 0.88/0.00/0.12  Kendall -0.23  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.38 0.43 0.2 0.36 0.4 0.053
      var argmax   +4.25 t [+3.70,+4.53] (gain -0.783 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.20  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.61 0.34 0.46 0.21 0.94 0.95
      ac1 argmax   -4.10 t [-10.95,+4.08] (gain -0.363 from fold)  before/at/after 0.62/0.00/0.38  Kendall -0.09  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.62 1 0.66 0.55 0.84 0.88
      hidden part near the jump: fitted Z+hidden / Z squared error 1.030 (log 0.023 +- 0.023); near-jump skill Z 0.9997, hidden alone 0.9994   (1.0s)
shadow_angle n=48 down drv=0.00 rate=5e-03 noise=3e-03 L=2 | fold 2.9194 jump@2.7714 (+29.6 t) ok 8/8
      D   argmax   +7.60 t [+6.52,+7.60] (gain -0.186 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.17  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.3 1.2 0.83 0.88 1.4 2.9 4.2
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.198 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.78  profile(-8,-4,-2,-1,0,+1,+3 leads) 24 1.1e+02 3e+02 4.9e+02 8.4e+02 1.4e+03 1.1e+03
      ac1 argmax  -49.60 t [-54.83,-43.93] (gain +0.100 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.02  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.461 (log -0.796 +- 0.089); near-jump skill Z 1.0000, hidden alone 1.0000   (4.9s)
shadow_angle n=48 down drv=0.00 rate=5e-03 noise=3e-01 L=2 | fold 2.9194 jump@2.7592 (+32.1 t) ok 8/8
      D   argmax  -33.30 t [-49.65,-21.00] (gain +0.030 from fold)  before/at/after 0.88/0.00/0.12  Kendall -0.17  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.87 0.69 0.8 0.89 0.94 0.9 0.81
      var argmax  -18.10 t [-28.18,-3.70] (gain -0.066 from fold)  before/at/after 0.75/0.00/0.25  Kendall +0.09  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.3 1.6 0.86 1.1 1.2 1.1 0.91
      ac1 argmax  -39.70 t [-49.42,-17.43] (gain +0.034 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.07  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.99 1 0.99 0.99 0.99 1 0.99
      hidden part near the jump: fitted Z+hidden / Z squared error 0.998 (log -0.001 +- 0.007); near-jump skill Z 0.9692, hidden alone 0.9450   (4.8s)
=== B. low to lit, drive 0.01 (Shadow) ===
shadow_len   n=24 up   drv=0.01 rate=5e-04 noise=3e-03 L=2 | fold 4.9266 jump@4.9739 (+94.5 t) ok 8/8
      D   argmax  +10.00 t [+10.00,+10.00] (gain +0.052 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.14  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.6 2.3 2.8 6.3 9.5 14 27
      var argmax  +10.00 t [+10.00,+10.00] (gain +0.052 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.66  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.4e+02 1.1e+03 1e+04 7.9e+04 7e+05 2.6e+06 7.8e+06
      ac1 argmax  +10.00 t [-11.88,+10.00] (gain +0.051 from fold)  before/at/after 0.25/0.00/0.75  Kendall +0.60  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1.1 0.97 0.88 0.92 1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.117 (log -2.162 +- 0.063); near-jump skill Z 0.9978, hidden alone 0.9996   (9.9s)
shadow_len   n=24 up   drv=0.01 rate=5e-04 noise=3e-02 L=2 | fold 4.9266 jump@4.9449 (+36.5 t) ok 8/8
      D   argmax  +10.00 t [+9.88,+10.00] (gain +0.023 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.16  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.7 2.3 2.9 3.2 3.7 5.7 7
      var argmax  +10.00 t [+10.00,+10.00] (gain +0.023 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.58  profile(-8,-4,-2,-1,0,+1,+3 leads) 5.9 17 1.1e+02 8e+02 7e+03 2.5e+04 7.6e+04
      ac1 argmax  +10.00 t [+10.00,+10.00] (gain +0.023 from fold)  before/at/after 0.12/0.00/0.88  Kendall +0.51  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1.1 0.97 0.89 0.92 1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.845 (log -0.179 +- 0.076); near-jump skill Z 0.9979, hidden alone 0.9956   (9.7s)
/tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/track5_exp.py:374: RuntimeWarning: All-NaN slice encountered
  out["near_logratio_mean"] = float(lr.mean()) if len(lr) else np.nan
/Users/will/Developer/obelisk/package/.venv/lib/python3.12/site-packages/numpy/lib/_nanfunctions_impl.py:1396: RuntimeWarning: All-NaN slice encountered
  return _nanquantile_unchecked(
/tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/track5_exp.py:376: RuntimeWarning: All-NaN slice encountered
  if all("se_Zg" in r for r in ok):
/tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/track5_exp.py:377: RuntimeWarning: All-NaN slice encountered
  szg = np.array([r["se_Zg"] for r in ok]); szbg = np.array([r["se_ZBg"] for r in ok])
/tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/track5_exp.py:381: RuntimeWarning: All-NaN slice encountered
  for name in ("D", "var", "ac1"):
shadow_len   n=24 up   drv=0.01 rate=5e-04 noise=3e-01 L=2 | fold 4.9266 jump@4.5374 (+-778.5 t) ok 8/8
      D   argmax    +nan t [+nan,+nan] (gain +nan from fold)  before/at/after 0.00/0.00/0.00  Kendall +nan  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan nan nan nan nan nan
      var argmax    +nan t [+nan,+nan] (gain +nan from fold)  before/at/after 0.00/0.00/0.00  Kendall +nan  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan nan nan nan nan nan
      ac1 argmax    +nan t [+nan,+nan] (gain +nan from fold)  before/at/after 0.00/0.00/0.00  Kendall +nan  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan nan nan nan nan nan
      hidden part near the jump: fitted Z+hidden / Z squared error 0.993 (log -0.007 +- 0.001); near-jump skill Z 0.9682, hidden alone 0.9091   (8.4s)
shadow_len   n=24 up   drv=0.01 rate=5e-03 noise=3e-03 L=2 | fold 4.9266 jump@5.1456 (+43.8 t) ok 8/8
      D   argmax   +7.05 t [+6.87,+7.12] (gain +0.255 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.36  profile(-8,-4,-2,-1,0,+1,+3 leads) 3.3 4 4.8 7.5 13 21 29
      var argmax   +2.10 t [+2.10,+2.20] (gain +0.229 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.46  profile(-8,-4,-2,-1,0,+1,+3 leads) 14 6.2e+02 1.8e+04 2.8e+05 4.1e+06 1.1e+07 5.2e+06
      ac1 argmax   +3.10 t [-35.58,+3.10] (gain +0.233 from fold)  before/at/after 0.38/0.00/0.62  Kendall +0.23  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1.1 1 1 1.1 1.1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.371 (log -1.004 +- 0.059); near-jump skill Z 0.9991, hidden alone 0.9996   (1.6s)
shadow_len   n=24 up   drv=0.01 rate=5e-03 noise=3e-02 L=2 | fold 4.9266 jump@5.1381 (+42.3 t) ok 8/8
      D   argmax   +2.80 t [+2.50,+3.00] (gain +0.228 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.20  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.48 0.66 3.8 29 66 69 68
      var argmax   +2.15 t [+2.10,+2.20] (gain +0.222 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.25  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 7.4 1.8e+02 2.7e+03 4.1e+04 1.1e+05 5.2e+04
      ac1 argmax   +3.10 t [-34.53,+3.20] (gain +0.212 from fold)  before/at/after 0.38/0.00/0.62  Kendall +0.14  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1.1 1.1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.797 (log -0.237 +- 0.038); near-jump skill Z 0.9987, hidden alone 0.9972   (1.6s)
shadow_len   n=24 up   drv=0.01 rate=5e-03 noise=3e-01 L=2 | fold 4.9266 jump@4.6276 (+-59.8 t) ok 8/8
      D   argmax   +4.80 t [+4.18,+7.15] (gain -0.277 from fold)  before/at/after 0.00/0.00/1.00  Kendall +1.00  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan 0.66 0.87 0.9 1 1
      var argmax   +4.85 t [+1.78,+7.82] (gain -0.289 from fold)  before/at/after 0.00/0.00/1.00  Kendall +1.00  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan 0.038 0.12 0.76 1.4 0.81
      ac1 argmax   +4.80 t [+2.88,+7.25] (gain -0.284 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.28  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan 0.99 0.98 0.98 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.965 (log -0.036 +- 0.009); near-jump skill Z 0.9791, hidden alone 0.9290   (1.7s)
shadow_len   n=24 up   drv=0.01 rate=5e-02 noise=3e-03 L=2 | fold 4.9266 jump@5.9116 (+19.7 t) ok 8/8
      D   argmax   -1.20 t [-1.20,-0.75] (gain +0.927 from fold)  before/at/after 0.75/0.12/0.12  Kendall +0.22  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.059 0.71 1.7 1.6 3.3 1.8 2.9
      var argmax   -0.50 t [-0.53,-0.50] (gain +0.960 from fold)  before/at/after 0.00/1.00/0.00  Kendall +0.50  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.74 3.1 4.2e+02 2.2e+04 9.7e+04 8.1e+04 9.9e+02
      ac1 argmax  -16.15 t [-21.07,-9.32] (gain +0.175 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.34  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.024 2.4 3 3 3 3 3
      hidden part near the jump: fitted Z+hidden / Z squared error 0.649 (log -0.436 +- 0.039); near-jump skill Z 0.9983, hidden alone 0.9995   (0.4s)
shadow_len   n=24 up   drv=0.01 rate=5e-02 noise=3e-02 L=2 | fold 4.9266 jump@5.9166 (+19.8 t) ok 8/8
      D   argmax   +2.40 t [+0.28,+6.37] (gain +1.117 from fold)  before/at/after 0.12/0.25/0.62  Kendall +0.16  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.54 1.2 0.89 2 3.5 2 2.9
      var argmax   -0.60 t [-0.60,-0.50] (gain +0.962 from fold)  before/at/after 0.00/1.00/0.00  Kendall +0.26  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 0.84 3.8 2.3e+02 1.1e+03 9.2e+02 12
      ac1 argmax  -12.35 t [-19.30,-9.43] (gain +0.335 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.18  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.8 -0.45 2.3 2.8 3.2 3.1 1.8
      hidden part near the jump: fitted Z+hidden / Z squared error 0.774 (log -0.253 +- 0.052); near-jump skill Z 0.9950, hidden alone 0.9974   (0.4s)
shadow_len   n=24 up   drv=0.01 rate=5e-02 noise=3e-01 L=2 | fold 4.9266 jump@5.2566 (+6.6 t) ok 8/8
      D   argmax   +3.35 t [+0.80,+5.33] (gain +0.397 from fold)  before/at/after 0.00/0.38/0.62  Kendall +0.20  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.4 0.4 0.8 2.6 2.5 2.4
      var argmax   -0.85 t [-1.40,-0.03] (gain +0.277 from fold)  before/at/after 0.38/0.38/0.25  Kendall +0.28  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.71 1.6 2.9 5.1 5.3 2
      ac1 argmax   +3.50 t [-0.25,+6.35] (gain +0.467 from fold)  before/at/after 0.25/0.12/0.62  Kendall +0.14  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 1.6 0.8 1.8 2.4 2.5 1.4
      hidden part near the jump: fitted Z+hidden / Z squared error 0.879 (log -0.145 +- 0.073); near-jump skill Z 0.9794, hidden alone 0.9451   (0.4s)
shadow_len   n=48 up   drv=0.01 rate=5e-04 noise=3e-02 L=2 | fold 4.9231 jump@4.9692 (+92.2 t) ok 8/8
      D   argmax  +10.00 t [+10.00,+10.00] (gain +0.051 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.02  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.7 2 2.5 3.1 4.7 6.4 8.8
      var argmax  +10.00 t [+10.00,+10.00] (gain +0.051 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.54  profile(-8,-4,-2,-1,0,+1,+3 leads) 5.8 28 2.2e+02 1.5e+03 1.4e+04 5.3e+04 1.6e+05
      ac1 argmax  +10.00 t [-0.38,+10.00] (gain +0.037 from fold)  before/at/after 0.25/0.00/0.75  Kendall +0.42  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1 0.92 0.84 0.87 0.97 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.776 (log -0.272 +- 0.055); near-jump skill Z 0.9986, hidden alone 0.9979   (24.8s)
shadow_len   n=48 up   drv=0.01 rate=5e-03 noise=3e-02 L=2 | fold 4.9231 jump@5.1168 (+38.8 t) ok 8/8
      D   argmax   +4.20 t [+3.08,+5.55] (gain +0.223 from fold)  before/at/after 0.00/0.25/0.75  Kendall +0.30  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.7 3.5 7 10 15 16 17
      var argmax   +2.20 t [+2.10,+2.20] (gain +0.204 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.41  profile(-8,-4,-2,-1,0,+1,+3 leads) 3.5 20 5e+02 7.5e+03 1.1e+05 2.9e+05 1.3e+05
      ac1 argmax  -18.95 t [-27.40,-10.25] (gain +0.110 from fold)  before/at/after 0.75/0.00/0.25  Kendall +0.22  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1.1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.738 (log -0.277 +- 0.057); near-jump skill Z 0.9989, hidden alone 0.9975   (4.3s)
shadow_len   n=48 up   drv=0.01 rate=5e-02 noise=3e-02 L=2 | fold 4.9231 jump@5.9081 (+19.7 t) ok 8/8
      D   argmax   +2.25 t [+0.95,+6.18] (gain +1.105 from fold)  before/at/after 0.00/0.25/0.75  Kendall +0.23  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1.2 4.4 4 22 35 33
      var argmax   -0.60 t [-0.60,-0.50] (gain +0.957 from fold)  before/at/after 0.00/1.00/0.00  Kendall +0.34  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.97 0.85 23 7.2e+02 3.5e+03 2.9e+03 42
      ac1 argmax   -6.15 t [-9.60,-1.95] (gain +0.660 from fold)  before/at/after 0.75/0.00/0.25  Kendall +0.24  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.62 0.63 1.6 1.4 1.5 1.5 1.4
      hidden part near the jump: fitted Z+hidden / Z squared error 0.690 (log -0.361 +- 0.088); near-jump skill Z 0.9991, hidden alone 0.9983   (0.9s)
shadow_len   n=48 up   drv=0.01 rate=5e-03 noise=3e-03 L=2 | fold 4.9231 jump@5.1398 (+43.4 t) ok 8/8
      D   argmax   +5.80 t [+3.62,+7.02] (gain +0.246 from fold)  before/at/after 0.00/0.25/0.75  Kendall +0.45  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 3.9 10 22 33 35 42
      var argmax   +2.10 t [+2.10,+2.13] (gain +0.227 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.56  profile(-8,-4,-2,-1,0,+1,+3 leads) 53 1.7e+03 5.4e+04 8.3e+05 1.2e+07 3.1e+07 1.5e+07
      ac1 argmax   +3.10 t [-5.50,+3.10] (gain +0.232 from fold)  before/at/after 0.25/0.00/0.75  Kendall +0.23  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1.1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 2.574 (log 0.945 +- 0.013); near-jump skill Z 0.9993, hidden alone 0.9998   (4.6s)
shadow_len   n=48 up   drv=0.01 rate=5e-03 noise=3e-01 L=2 | fold 4.9231 jump@4.6243 (+-59.8 t) ok 8/8
      D   argmax   +7.50 t [+6.05,+8.02] (gain -0.264 from fold)  before/at/after 0.00/0.12/0.88  Kendall +0.94  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.63 1.1 0.71 0.92 0.96 1.2
      var argmax   +1.75 t [+1.60,+3.23] (gain -0.282 from fold)  before/at/after 0.00/0.00/1.00  Kendall +1.00  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.14 1.3 0.12 1.1 1.5 1
      ac1 argmax   +4.70 t [+2.70,+6.55] (gain -0.278 from fold)  before/at/after 0.12/0.00/0.88  Kendall +0.08  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.97 1 0.96 0.98 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.960 (log -0.036 +- 0.014); near-jump skill Z 0.9900, hidden alone 0.9388   (4.3s)
shadow_angle n=24 up   drv=0.01 rate=5e-04 noise=3e-03 L=2 | fold 4.8974 jump@4.9445 (+94.2 t) ok 8/8
      D   argmax  +10.00 t [+9.50,+10.00] (gain +0.052 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.06  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.8 2.3 3.2 9.6 16 17 29
      var argmax  +10.00 t [+10.00,+10.00] (gain +0.052 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.66  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.4e+02 1.1e+03 9.2e+03 6.7e+04 6.2e+05 2.4e+06 7.4e+06
      ac1 argmax  +10.00 t [-55.38,+10.00] (gain +0.050 from fold)  before/at/after 0.38/0.00/0.62  Kendall +0.60  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1.1 0.97 0.87 0.92 1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.330 (log -1.130 +- 0.067); near-jump skill Z 0.9992, hidden alone 0.9996   (8.3s)
shadow_angle n=24 up   drv=0.01 rate=5e-04 noise=3e-02 L=2 | fold 4.8974 jump@4.9149 (+35.0 t) ok 8/8
      D   argmax  +10.00 t [+10.00,+10.00] (gain +0.022 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.16  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.5 1.9 2.5 2.9 3.6 5.4 7.6
      var argmax  +10.00 t [+10.00,+10.00] (gain +0.022 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.61  profile(-8,-4,-2,-1,0,+1,+3 leads) 6.2 16 1e+02 7.9e+02 6.9e+03 2.5e+04 7.3e+04
      ac1 argmax  +10.00 t [+10.00,+10.00] (gain +0.022 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.51  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1.1 0.97 0.88 0.92 1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 1.010 (log -0.050 +- 0.053); near-jump skill Z 0.9972, hidden alone 0.9945   (8.3s)
shadow_angle n=24 up   drv=0.01 rate=5e-04 noise=3e-01 L=2 | fold 4.8974 jump@4.5083 (+-778.2 t) ok 8/8
      D   argmax    +nan t [+nan,+nan] (gain +nan from fold)  before/at/after 0.00/0.00/0.00  Kendall +nan  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan nan nan nan nan nan
      var argmax    +nan t [+nan,+nan] (gain +nan from fold)  before/at/after 0.00/0.00/0.00  Kendall +nan  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan nan nan nan nan nan
      ac1 argmax    +nan t [+nan,+nan] (gain +nan from fold)  before/at/after 0.00/0.00/0.00  Kendall +nan  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan nan nan nan nan nan
      hidden part near the jump: fitted Z+hidden / Z squared error 0.992 (log -0.008 +- 0.001); near-jump skill Z 0.9659, hidden alone 0.9031   (7.7s)
shadow_angle n=24 up   drv=0.01 rate=5e-03 noise=3e-03 L=2 | fold 4.8974 jump@5.1154 (+43.6 t) ok 8/8
      D   argmax   +7.15 t [+6.80,+7.23] (gain +0.254 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.34  profile(-8,-4,-2,-1,0,+1,+3 leads) 3.3 3.3 4 7.1 14 15 19
      var argmax   +2.10 t [+2.10,+2.13] (gain +0.229 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.46  profile(-8,-4,-2,-1,0,+1,+3 leads) 14 5.8e+02 1.7e+04 2.6e+05 3.9e+06 1e+07 4.8e+06
      ac1 argmax   +3.10 t [-35.30,+3.10] (gain +0.232 from fold)  before/at/after 0.38/0.00/0.62  Kendall +0.23  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1.1 1 1 1 1.1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 1.483 (log 0.394 +- 0.035); near-jump skill Z 0.9987, hidden alone 0.9996   (1.6s)
shadow_angle n=24 up   drv=0.01 rate=5e-03 noise=3e-02 L=2 | fold 4.8974 jump@5.1081 (+42.1 t) ok 8/8
      D   argmax   +3.55 t [+3.02,+3.90] (gain +0.228 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.33  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.58 0.62 3.5 25 58 61 59
      var argmax   +2.10 t [+2.10,+2.20] (gain +0.221 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.25  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 7.4 1.7e+02 2.6e+03 4e+04 1e+05 4.9e+04
      ac1 argmax   +3.10 t [-32.35,+3.10] (gain +0.211 from fold)  before/at/after 0.38/0.00/0.62  Kendall +0.14  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1.1 1 1 1 1.1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.837 (log -0.180 +- 0.045); near-jump skill Z 0.9985, hidden alone 0.9967   (1.6s)
shadow_angle n=24 up   drv=0.01 rate=5e-03 noise=3e-01 L=2 | fold 4.8974 jump@4.5991 (+-59.6 t) ok 8/8
      D   argmax   +5.05 t [+2.10,+7.45] (gain -0.289 from fold)  before/at/after 0.12/0.12/0.75  Kendall +1.00  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan 0.92 1.1 1 0.99 1
      var argmax   +4.75 t [+1.70,+7.83] (gain -0.288 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.69  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan 0.022 0.11 0.76 1.4 0.82
      ac1 argmax   +4.55 t [+2.70,+6.80] (gain -0.284 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.66  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan 0.98 0.93 0.98 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.959 (log -0.042 +- 0.008); near-jump skill Z 0.9774, hidden alone 0.9264   (1.6s)
shadow_angle n=24 up   drv=0.01 rate=5e-02 noise=3e-03 L=2 | fold 4.8974 jump@5.8774 (+19.6 t) ok 8/8
      D   argmax   -1.15 t [-1.20,-1.10] (gain +0.925 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.25  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.058 1.5 1.3 2 3.8 2 1.7
      var argmax   -0.50 t [-0.60,-0.50] (gain +0.955 from fold)  before/at/after 0.00/1.00/0.00  Kendall +0.50  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.63 2.9 3.9e+02 2.1e+04 9.3e+04 7.4e+04 1.1e+03
      ac1 argmax  -16.05 t [-21.00,-9.22] (gain +0.175 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.34  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.033 2.5 2.9 2.9 3 3 3
      hidden part near the jump: fitted Z+hidden / Z squared error 0.225 (log -1.510 +- 0.071); near-jump skill Z 0.9976, hidden alone 0.9993   (0.4s)
shadow_angle n=24 up   drv=0.01 rate=5e-02 noise=3e-02 L=2 | fold 4.8974 jump@5.8774 (+19.6 t) ok 8/8
      D   argmax   -1.30 t [-1.70,+1.25] (gain +0.922 from fold)  before/at/after 0.50/0.25/0.25  Kendall -0.07  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.78 0.2 1 6.5 2.4 4.1 2.4
      var argmax   -0.60 t [-0.63,-0.50] (gain +0.955 from fold)  before/at/after 0.00/1.00/0.00  Kendall +0.26  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 1.1 3.2 2.2e+02 1e+03 8.3e+02 13
      ac1 argmax  -12.25 t [-19.10,-9.35] (gain +0.335 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.17  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.8 0.014 2.7 3.2 3 3 2.9
      hidden part near the jump: fitted Z+hidden / Z squared error 0.809 (log -0.213 +- 0.037); near-jump skill Z 0.9939, hidden alone 0.9950   (0.3s)
shadow_angle n=24 up   drv=0.01 rate=5e-02 noise=3e-01 L=2 | fold 4.8974 jump@5.2374 (+6.8 t) ok 8/8
      D   argmax   +1.25 t [-0.22,+5.38] (gain +0.382 from fold)  before/at/after 0.12/0.38/0.50  Kendall +0.19  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.34 0.39 1 2 1.6 1.7
      var argmax   -0.90 t [-1.40,-0.38] (gain +0.277 from fold)  before/at/after 0.38/0.38/0.25  Kendall +0.27  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.71 1.2 2.7 3.8 7.6 3
      ac1 argmax   +3.55 t [+0.60,+6.30] (gain +0.505 from fold)  before/at/after 0.25/0.00/0.75  Kendall +0.13  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.81 0.64 1.3 2.1 2.6 1.3
      hidden part near the jump: fitted Z+hidden / Z squared error 0.885 (log -0.109 +- 0.026); near-jump skill Z 0.9798, hidden alone 0.9407   (0.3s)
shadow_angle n=48 up   drv=0.01 rate=5e-04 noise=3e-02 L=2 | fold 4.8938 jump@4.9400 (+92.2 t) ok 8/8
      D   argmax  +10.00 t [+9.88,+10.00] (gain +0.051 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.06  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.8 2.1 2.6 3.6 5.3 6.8 11
      var argmax  +10.00 t [+10.00,+10.00] (gain +0.051 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.55  profile(-8,-4,-2,-1,0,+1,+3 leads) 5.9 28 2.2e+02 1.6e+03 1.4e+04 5.2e+04 1.6e+05
      ac1 argmax  +10.00 t [-49.88,+10.00] (gain +0.036 from fold)  before/at/after 0.38/0.00/0.62  Kendall +0.41  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1 0.92 0.83 0.87 0.97 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.806 (log -0.233 +- 0.045); near-jump skill Z 0.9985, hidden alone 0.9972   (20.6s)
shadow_angle n=48 up   drv=0.01 rate=5e-03 noise=3e-02 L=2 | fold 4.8938 jump@5.0866 (+38.5 t) ok 8/8
      D   argmax   +4.90 t [+3.55,+5.62] (gain +0.216 from fold)  before/at/after 0.00/0.25/0.75  Kendall +0.19  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.3 2.7 5.2 7.5 13 14 16
      var argmax   +2.10 t [+2.07,+2.12] (gain +0.203 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.41  profile(-8,-4,-2,-1,0,+1,+3 leads) 3.6 21 5e+02 7.5e+03 1.1e+05 2.9e+05 1.3e+05
      ac1 argmax  -24.10 t [-32.90,-14.33] (gain +0.075 from fold)  before/at/after 0.88/0.00/0.12  Kendall +0.21  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1.1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.758 (log -0.278 +- 0.064); near-jump skill Z 0.9987, hidden alone 0.9974   (3.4s)
shadow_angle n=48 up   drv=0.01 rate=5e-02 noise=3e-02 L=2 | fold 4.8938 jump@5.8763 (+19.6 t) ok 8/8
      D   argmax   +0.25 t [-1.10,+2.13] (gain +1.012 from fold)  before/at/after 0.38/0.12/0.50  Kendall +0.17  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.74 1.3 3.1 6.5 9 17 3.9
      var argmax   -0.60 t [-0.60,-0.50] (gain +0.952 from fold)  before/at/after 0.00/1.00/0.00  Kendall +0.34  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 0.97 21 7.5e+02 3.1e+03 2.7e+03 43
      ac1 argmax   -6.10 t [-9.53,-1.95] (gain +0.660 from fold)  before/at/after 0.75/0.00/0.25  Kendall +0.23  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 0.67 1.5 1.4 1.5 1.5 1.5
      hidden part near the jump: fitted Z+hidden / Z squared error 0.680 (log -0.385 +- 0.089); near-jump skill Z 0.9987, hidden alone 0.9979   (0.7s)
shadow_angle n=48 up   drv=0.01 rate=5e-03 noise=3e-03 L=2 | fold 4.8938 jump@5.1096 (+43.2 t) ok 8/8
      D   argmax   +5.30 t [+4.50,+5.67] (gain +0.242 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.52  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.7 2.8 9.3 20 29 32 38
      var argmax   +2.10 t [+2.10,+2.10] (gain +0.226 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.56  profile(-8,-4,-2,-1,0,+1,+3 leads) 50 1.7e+03 5.1e+04 7.7e+05 1.2e+07 3.1e+07 1.4e+07
      ac1 argmax   +3.10 t [-5.45,+3.10] (gain +0.230 from fold)  before/at/after 0.25/0.00/0.75  Kendall +0.23  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1.1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.175 (log -1.752 +- 0.037); near-jump skill Z 0.9990, hidden alone 0.9996   (3.6s)
shadow_angle n=48 up   drv=0.01 rate=5e-03 noise=3e-01 L=2 | fold 4.8938 jump@4.5951 (+-59.8 t) ok 8/8
      D   argmax   +6.25 t [+5.88,+6.83] (gain -0.264 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.77  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.68 0.71 0.49 0.84 0.99 1.2
      var argmax   +1.70 t [+1.67,+3.23] (gain -0.280 from fold)  before/at/after 0.00/0.00/1.00  Kendall +1.00  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.45 0.62 0.17 1.2 1.5 1.1
      ac1 argmax   +6.40 t [+2.97,+6.50] (gain -0.278 from fold)  before/at/after 0.12/0.00/0.88  Kendall +0.10  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 1 0.98 0.96 0.99 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.705 (log -0.416 +- 0.077); near-jump skill Z 0.9846, hidden alone 0.9326   (3.5s)
=== C. two points, no drive: the spread lit state ends (first fold) ===
two          n=24 down drv=0.00 rate=5e-04 noise=3e-03 L=2 | fold 3.0136 jump@2.9762 (+74.8 t) ok 8/8
      D   argmax  +10.00 t [+10.00,+10.00] (gain -0.042 from fold)  before/at/after 0.00/0.12/0.88  Kendall +0.50  profile(-8,-4,-2,-1,0,+1,+3 leads) 2.2 2.3 2.4 2.4 2.4 2.4 2.3
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.042 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.83  profile(-8,-4,-2,-1,0,+1,+3 leads) 8.3e+02 2e+03 3.3e+03 4.4e+03 5.9e+03 7.9e+03 1.4e+04
      ac1 argmax -123.50 t [-140.75,-109.38] (gain +0.024 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.46  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.041 (log -3.209 +- 0.054); near-jump skill Z 0.9984, hidden alone 0.9999   (6.2s)
two          n=24 down drv=0.00 rate=5e-04 noise=3e-02 L=2 | fold 3.0136 jump@2.9757 (+75.8 t) ok 8/8
      D   argmax   +7.75 t [-1.50,+10.00] (gain -0.039 from fold)  before/at/after 0.25/0.00/0.75  Kendall +0.61  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.7 1.7 1.6 1.7 1.7 1.7 1.8
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.043 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.58  profile(-8,-4,-2,-1,0,+1,+3 leads) 11 28 49 63 83 1.1e+02 1.9e+02
      ac1 argmax  -31.75 t [-89.75,-22.25] (gain -0.021 from fold)  before/at/after 0.88/0.00/0.12  Kendall +0.45  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.355 (log -1.067 +- 0.089); near-jump skill Z 0.9915, hidden alone 0.9958   (6.1s)
two          n=24 down drv=0.00 rate=5e-04 noise=3e-01 L=2 | fold 3.0136 jump@3.0085 (+10.2 t) ok 8/8
      D   argmax -197.75 t [-286.12,-36.12] (gain +0.097 from fold)  before/at/after 0.88/0.12/0.00  Kendall -0.04  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1.1 1 1 1 1 1
      var argmax  -19.50 t [-68.50,+10.00] (gain +0.013 from fold)  before/at/after 0.62/0.00/0.38  Kendall +0.37  profile(-8,-4,-2,-1,0,+1,+3 leads) 2.1 2.2 2 2.1 2.1 2.2 2.5
      ac1 argmax  -46.25 t [-78.62,-10.00] (gain +0.022 from fold)  before/at/after 0.88/0.00/0.12  Kendall +0.37  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.974 (log -0.026 +- 0.017); near-jump skill Z 0.8239, hidden alone 0.5878   (6.2s)
two          n=24 down drv=0.00 rate=5e-03 noise=3e-03 L=2 | fold 3.0136 jump@2.8621 (+30.3 t) ok 8/8
      D   argmax  -27.70 t [-39.10,-6.25] (gain -0.013 from fold)  before/at/after 0.88/0.00/0.12  Kendall +0.14  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.96 1.9 2.2 2.1 1.9 1.8 1.8
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.202 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.75  profile(-8,-4,-2,-1,0,+1,+3 leads) 17 84 1.8e+02 2.8e+02 3.8e+02 4.3e+02 1.2e+02
      ac1 argmax  -42.95 t [-47.08,-40.65] (gain +0.063 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.01  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 2.265 (log 0.832 +- 0.068); near-jump skill Z 0.9998, hidden alone 0.9999   (1.2s)
two          n=24 down drv=0.00 rate=5e-03 noise=3e-02 L=2 | fold 3.0136 jump@2.8641 (+29.9 t) ok 8/8
      D   argmax  -11.35 t [-12.68,-9.60] (gain -0.093 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.49  profile(-8,-4,-2,-1,0,+1,+3 leads) 7.3 6.3 5.1 4.6 4.4 4.6 4.4
      var argmax  +10.00 t [+7.65,+10.00] (gain -0.200 from fold)  before/at/after 0.12/0.12/0.75  Kendall +0.28  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 3 3.9 6.2 8.8 11 2.4
      ac1 argmax  -23.75 t [-27.72,-17.63] (gain -0.032 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.02  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 0.99 0.99 0.99 1 0.98
      hidden part near the jump: fitted Z+hidden / Z squared error 0.759 (log -0.260 +- 0.073); near-jump skill Z 0.9990, hidden alone 0.9979   (1.2s)
two          n=24 down drv=0.00 rate=5e-03 noise=3e-01 L=2 | fold 3.0136 jump@2.8916 (+24.4 t) ok 8/8
      D   argmax  -42.00 t [-49.98,-28.45] (gain +0.109 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.11  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 0.79 0.91 0.81 0.61 0.51 0.3
      var argmax  -22.85 t [-26.20,-18.80] (gain -0.003 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.05  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.5 0.98 1.2 0.72 0.84 0.6 0.42
      ac1 argmax  -26.05 t [-33.33,-20.17] (gain +0.010 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.03  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 0.98 0.99 0.98 0.96
      hidden part near the jump: fitted Z+hidden / Z squared error 1.022 (log 0.023 +- 0.017); near-jump skill Z 0.9280, hidden alone 0.8005   (1.2s)
two          n=24 down drv=0.00 rate=5e-02 noise=3e-03 L=2 | fold 3.0136 jump@2.4436 (+11.4 t) ok 8/8
      D   argmax  -14.40 t [-14.40,-14.40] (gain +0.150 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.07  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.58 0.35 0.013 0.37 0.43 0.13
      var argmax   +4.25 t [+4.08,+4.78] (gain -0.783 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.53  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.12 0.11 0.1 0.011 0.51 1.3
      ac1 argmax   -1.30 t [-4.45,-0.75] (gain -0.505 from fold)  before/at/after 0.50/0.38/0.12  Kendall -0.11  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.97 0.84 0.91 0.45 0.96 0.99
      hidden part near the jump: fitted Z+hidden / Z squared error 0.139 (log -1.989 +- 0.071); near-jump skill Z 0.9997, hidden alone 0.9999   (0.3s)
two          n=24 down drv=0.00 rate=5e-02 noise=3e-02 L=2 | fold 3.0136 jump@2.4486 (+11.3 t) ok 8/8
      D   argmax  -12.70 t [-14.25,-7.90] (gain +0.070 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.29  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.6 0.34 0.078 0.23 0.39 0.065
      var argmax   -4.70 t [-9.85,+2.45] (gain -0.333 from fold)  before/at/after 0.62/0.00/0.38  Kendall -0.10  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.64 0.69 0.6 0.57 0.69 0.97
      ac1 argmax   -2.10 t [-9.35,-0.87] (gain -0.460 from fold)  before/at/after 0.62/0.25/0.12  Kendall -0.08  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.42 1.4 0.91 -0.21 0.85 1.2
      hidden part near the jump: fitted Z+hidden / Z squared error 0.478 (log -0.756 +- 0.052); near-jump skill Z 0.9992, hidden alone 0.9996   (0.3s)
two          n=24 down drv=0.00 rate=5e-02 noise=3e-01 L=2 | fold 3.0136 jump@2.4786 (+10.7 t) ok 8/8
      D   argmax  -13.40 t [-14.03,-12.62] (gain +0.150 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.12  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.27 0.25 0.13 0.097 0.065 0.028
      var argmax  -10.20 t [-11.48,-5.80] (gain -0.035 from fold)  before/at/after 0.88/0.00/0.12  Kendall -0.06  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 1.4 0.75 1.2 1 0.68 0.78
      ac1 argmax   -5.25 t [-9.72,-0.32] (gain -0.273 from fold)  before/at/after 0.62/0.25/0.12  Kendall -0.08  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.53 0.95 0.82 0.56 0.87 1
      hidden part near the jump: fitted Z+hidden / Z squared error 1.015 (log 0.018 +- 0.016); near-jump skill Z 0.9897, hidden alone 0.9728   (0.3s)
two          n=48 down drv=0.00 rate=5e-04 noise=3e-02 L=2 | fold 3.0131 jump@2.9759 (+74.5 t) ok 8/8
      D   argmax  +10.00 t [+10.00,+10.00] (gain -0.042 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.26  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.3 1.5 1.6 1.7 1.9 2 2.3
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.042 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.57  profile(-8,-4,-2,-1,0,+1,+3 leads) 21 50 78 1e+02 1.4e+02 1.8e+02 3.1e+02
      ac1 argmax -101.00 t [-168.62,-71.88] (gain +0.013 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.29  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.385 (log -0.986 +- 0.084); near-jump skill Z 0.9974, hidden alone 0.9961   (18.9s)
two          n=48 down drv=0.00 rate=5e-03 noise=3e-02 L=2 | fold 3.0131 jump@2.8609 (+30.5 t) ok 8/8
      D   argmax   +3.50 t [+2.25,+4.53] (gain -0.173 from fold)  before/at/after 0.12/0.00/0.88  Kendall +0.13  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 1.1 1.5 1.7 2.2 2.5 2.7
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.202 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.31  profile(-8,-4,-2,-1,0,+1,+3 leads) 2.1 5.9 8.3 8.8 13 17 4.5
      ac1 argmax  -44.80 t [-55.40,-29.98] (gain +0.068 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.13  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 0.99 0.99 0.98 0.99 0.99 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.760 (log -0.285 +- 0.108); near-jump skill Z 0.9995, hidden alone 0.9987   (4.3s)
two          n=48 down drv=0.00 rate=5e-02 noise=3e-02 L=2 | fold 3.0131 jump@2.4431 (+11.4 t) ok 8/8
      D   argmax  -14.40 t [-14.40,-14.38] (gain +0.150 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.27  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.13 0.17 0.1 0.037 0.12 0.039
      var argmax   +2.65 t [-13.50,+4.25] (gain -0.700 from fold)  before/at/after 0.38/0.00/0.62  Kendall -0.18  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.5 0.34 0.32 0.34 0.89 0.85
      ac1 argmax   -1.00 t [-8.55,+4.58] (gain -0.517 from fold)  before/at/after 0.50/0.12/0.38  Kendall -0.14  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.51 0.88 0.7 0.67 0.86 0.86
      hidden part near the jump: fitted Z+hidden / Z squared error 0.976 (log -0.027 +- 0.030); near-jump skill Z 0.9996, hidden alone 0.9997   (0.9s)
two          n=48 down drv=0.00 rate=5e-03 noise=3e-03 L=2 | fold 3.0131 jump@2.8614 (+30.4 t) ok 8/8
      D   argmax   -6.00 t [-6.37,-5.35] (gain -0.122 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.69  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.9 3 3.1 2.9 2.4 2 1.5
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.202 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.80  profile(-8,-4,-2,-1,0,+1,+3 leads) 27 1.2e+02 2.6e+02 3.8e+02 5.2e+02 6.3e+02 1.7e+02
      ac1 argmax  -51.65 t [-56.60,-44.62] (gain +0.106 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.01  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 0.99 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.073 (log -2.625 +- 0.020); near-jump skill Z 0.9947, hidden alone 0.9999   (4.6s)
two          n=48 down drv=0.00 rate=5e-03 noise=3e-01 L=2 | fold 3.0131 jump@2.8736 (+27.9 t) ok 8/8
      D   argmax  -33.95 t [-47.98,-26.98] (gain +0.046 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.10  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.94 0.88 0.83 0.65 0.63 0.56 0.35
      var argmax  -26.25 t [-37.98,-19.60] (gain +0.001 from fold)  before/at/after 0.88/0.00/0.12  Kendall -0.07  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 0.93 0.92 0.93 0.6 0.99 0.7
      ac1 argmax  -28.35 t [-48.45,-13.98] (gain -0.018 from fold)  before/at/after 0.88/0.12/0.00  Kendall -0.08  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 0.99 0.99 0.99 0.98
      hidden part near the jump: fitted Z+hidden / Z squared error 0.998 (log -0.001 +- 0.016); near-jump skill Z 0.9684, hidden alone 0.9099   (4.5s)
=== D. lead 5 instead of 2 (length-even, n=24, noise 0.03) ===
shadow_len   n=24 down drv=0.00 rate=5e-04 noise=3e-02 L=5 | fold 2.9433 jump@2.9067 (+73.2 t) ok 8/8
      D   argmax   +7.50 t [+7.00,+8.50] (gain -0.040 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.52  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.5 1.6 2.1 3.3 5.9 8.5 8.7
      var argmax  +19.00 t [+19.00,+19.62] (gain -0.046 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.51  profile(-8,-4,-2,-1,0,+1,+3 leads) 3.8 7.3 17 35 80 2.1e+02 5.9e+02
      ac1 argmax  +25.00 t [+23.88,+25.00] (gain -0.049 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.45  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1 1 1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.708 (log -0.343 +- 0.020); near-jump skill Z 0.9896, hidden alone 0.9815   (7.9s)
shadow_len   n=24 down drv=0.00 rate=5e-03 noise=3e-02 L=5 | fold 2.9433 jump@2.7950 (+29.7 t) ok 8/8
      D   argmax   +6.55 t [+3.77,+7.10] (gain -0.178 from fold)  before/at/after 0.25/0.00/0.75  Kendall +0.07  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 0.77 0.97 1.4 1.5 2.3 0.57
      var argmax  +11.85 t [+11.80,+11.98] (gain -0.208 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.29  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.82 1.7 2 3 13 25 40
      ac1 argmax  -20.30 t [-24.47,-17.15] (gain -0.045 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.04  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 0.98 1 1 0.99
      hidden part near the jump: fitted Z+hidden / Z squared error 0.976 (log -0.028 +- 0.034); near-jump skill Z 0.9970, hidden alone 0.9936   (1.7s)
shadow_len   n=24 down drv=0.00 rate=5e-02 noise=3e-02 L=5 | fold 2.9433 jump@2.3758 (+11.3 t) ok 8/8
      D   argmax   -6.10 t [-12.20,-0.42] (gain -0.262 from fold)  before/at/after 0.50/0.50/0.00  Kendall -0.12  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan 1.3 0.37 2.8 0.45 0.053
      var argmax   +3.20 t [-5.98,+3.73] (gain -0.725 from fold)  before/at/after 0.38/0.00/0.62  Kendall -0.19  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan 0.51 0.78 0.6 2.9 0.42
      ac1 argmax   -2.15 t [-5.05,-1.17] (gain -0.460 from fold)  before/at/after 0.50/0.38/0.12  Kendall -0.12  profile(-8,-4,-2,-1,0,+1,+3 leads) nan nan 0.046 0.49 0.14 1.6 -0.48
      hidden part near the jump: fitted Z+hidden / Z squared error 0.646 (log -0.475 +- 0.158); near-jump skill Z 0.9989, hidden alone 0.9993   (0.4s)
shadow_len   n=24 up   drv=0.01 rate=5e-04 noise=3e-02 L=5 | fold 4.9266 jump@4.9449 (+36.5 t) ok 8/8
      D   argmax  +25.00 t [+25.00,+25.00] (gain +0.031 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.45  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.61 0.65 0.97 1.7 3 3.8 4.1
      var argmax  +20.75 t [+20.50,+21.00] (gain +0.029 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.58  profile(-8,-4,-2,-1,0,+1,+3 leads) 3.7 4.6 11 56 7e+03 6.4e+04 1.4e+05
      ac1 argmax  +25.00 t [+25.00,+25.00] (gain +0.031 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.53  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 1.1 1.1 1 0.92 1.1 1.2
      hidden part near the jump: fitted Z+hidden / Z squared error 0.713 (log -0.342 +- 0.021); near-jump skill Z 0.9767, hidden alone 0.9495   (10.3s)
shadow_len   n=24 up   drv=0.01 rate=5e-03 noise=3e-02 L=5 | fold 4.9266 jump@5.1381 (+42.3 t) ok 8/8
      D   argmax   +0.80 t [-0.13,+3.65] (gain +0.222 from fold)  before/at/after 0.00/0.62/0.38  Kendall +0.13  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.85 0.87 1.8 3.1 6.9 6.9 2.8
      var argmax   +2.15 t [+2.10,+2.20] (gain +0.222 from fold)  before/at/after 0.00/1.00/0.00  Kendall +0.20  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.7 1.2 4.3 73 4.1e+04 4.1e+04 1.5e+02
      ac1 argmax   +3.10 t [-34.53,+3.20] (gain +0.212 from fold)  before/at/after 0.38/0.00/0.62  Kendall +0.13  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1 1 1.1 1.1 1.1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 3.249 (log 1.179 +- 0.062); near-jump skill Z 0.9829, hidden alone 0.9735   (2.2s)
shadow_len   n=24 up   drv=0.01 rate=5e-02 noise=3e-02 L=5 | fold 4.9266 jump@5.9166 (+19.8 t) ok 8/8
      D   argmax   -1.70 t [-1.75,-1.60] (gain +0.905 from fold)  before/at/after 0.00/1.00/0.00  Kendall -0.50  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.47 0.022 1.1 1.8 0.56 nan
      var argmax   -0.60 t [-0.60,-0.50] (gain +0.962 from fold)  before/at/after 0.00/1.00/0.00  Kendall +0.07  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.97 1.1 1.6 1.1e+03 43 nan
      ac1 argmax  -10.50 t [-15.33,-6.05] (gain +0.432 from fold)  before/at/after 0.88/0.00/0.12  Kendall +0.05  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 1.1 1 1.7 3.2 3 nan
      hidden part near the jump: fitted Z+hidden / Z squared error 1.814 (log 0.595 +- 0.025); near-jump skill Z 0.9586, hidden alone 0.9127   (0.4s)
=== E. unequal place rates (log-normal spread 0.7; length-even, n=24, noise 0.03) ===
shadow_len   n=24 down drv=0.00 rate=5e-03 noise=3e-02 L=2 unequal | fold 2.9433 jump@2.7793 (+32.8 t) ok 8/8
      D   argmax  -14.20 t [-36.60,+4.85] (gain -0.091 from fold)  before/at/after 0.62/0.00/0.38  Kendall -0.05  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.82 0.91 0.99 1 1.1 1.1 1.5
      var argmax  +10.00 t [+10.00,+10.00] (gain -0.214 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.23  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.96 1.3 4.6 7.8 11 13 7.4
      ac1 argmax  -25.30 t [-30.80,-19.47] (gain -0.038 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.02  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 0.98 1 0.99 1 1 1
      hidden part near the jump: fitted Z+hidden / Z squared error 1.020 (log -0.026 +- 0.081); near-jump skill Z 0.9991, hidden alone 0.9980   (1.9s)
shadow_len   n=24 up   drv=0.01 rate=5e-03 noise=3e-02 L=2 unequal | fold 4.9266 jump@5.1661 (+47.9 t) ok 8/8
      D   argmax   +3.65 t [+2.70,+4.18] (gain +0.258 from fold)  before/at/after 0.00/0.00/1.00  Kendall -0.04  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.8 0.59 3.6 39 67 68 66
      var argmax   +2.00 t [+2.00,+2.00] (gain +0.249 from fold)  before/at/after 0.00/0.00/1.00  Kendall +0.30  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.8 8.1 1.9e+02 2.8e+03 3.9e+04 9e+04 4e+04
      ac1 argmax   +2.95 t [-39.55,+3.03] (gain +0.233 from fold)  before/at/after 0.38/0.00/0.62  Kendall +0.18  profile(-8,-4,-2,-1,0,+1,+3 leads) 1 1.1 1 1 1.1 1.1 1.1
      hidden part near the jump: fitted Z+hidden / Z squared error 0.599 (log -0.505 +- 0.043); near-jump skill Z 0.9985, hidden alone 0.9989   (2.2s)
=== F. fast lit-to-dark sweep (rate 5e-2, length-even, n=24, noise 0.03) started further above the fold ===
shadow_len   n=24 down drv=0.00 rate=5e-02 noise=3e-02 L=2 margin 0.25 | fold 2.9433 jump@2.3758 (+11.3 t) ok 8/8
      D   argmax   -7.20 t [-7.60,-6.23] (gain -0.210 from fold)  before/at/after 1.00/0.00/0.00  Kendall +0.12  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 5.8 1.6 0.3 1.9 2.8 0.38
      var argmax   +3.20 t [-5.98,+3.73] (gain -0.725 from fold)  before/at/after 0.38/0.00/0.62  Kendall -0.10  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 0.86 0.53 0.5 0.6 0.7 0.85
      ac1 argmax   -2.15 t [-5.05,-1.17] (gain -0.460 from fold)  before/at/after 0.75/0.12/0.12  Kendall -0.08  profile(-8,-4,-2,-1,0,+1,+3 leads) nan 1 1.2 0.24 0.14 0.94 1.5
      hidden part near the jump: fitted Z+hidden / Z squared error 1.023 (log 0.026 +- 0.015); near-jump skill Z 0.9997, hidden alone 0.9993   (0.4s)
      start 0.25 above the fold: D's largest value -0.210 in gain from the fold, 9.2 time units after the start
shadow_len   n=24 down drv=0.00 rate=5e-02 noise=3e-02 L=2 margin 0.75 | fold 2.9433 jump@2.3683 (+11.5 t) ok 8/8
      D   argmax  -20.90 t [-24.15,-14.95] (gain +0.475 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.34  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.48 0.31 0.096 0.061 0.36 0.3 0.053
      var argmax   +3.85 t [-16.15,+4.62] (gain -0.768 from fold)  before/at/after 0.38/0.00/0.62  Kendall -0.06  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.7 1.3 0.58 0.6 0.88 1.1 0.86
      ac1 argmax  -10.95 t [-19.35,-3.85] (gain -0.030 from fold)  before/at/after 0.88/0.00/0.12  Kendall -0.02  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.2 0.44 0.33 0.12 0.65 0.87 1.2
      hidden part near the jump: fitted Z+hidden / Z squared error 0.999 (log 0.015 +- 0.028); near-jump skill Z 0.9999, hidden alone 0.9991   (0.5s)
      start 0.75 above the fold: D's largest value +0.475 in gain from the fold, 5.5 time units after the start
shadow_len   n=24 down drv=0.00 rate=5e-02 noise=3e-02 L=2 margin 1.50 | fold 2.9433 jump@2.3683 (+11.5 t) ok 8/8
      D   argmax  -38.85 t [-39.42,-38.52] (gain +1.368 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.53  profile(-8,-4,-2,-1,0,+1,+3 leads) 0.078 0.019 0.059 0.17 0.13 0.026 0.034
      var argmax   +4.55 t [+4.05,+5.10] (gain -0.800 from fold)  before/at/after 0.12/0.00/0.88  Kendall -0.06  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.1 0.51 0.62 0.51 0.58 0.38 1.2
      ac1 argmax  -21.35 t [-25.80,-10.68] (gain +0.495 from fold)  before/at/after 1.00/0.00/0.00  Kendall -0.02  profile(-8,-4,-2,-1,0,+1,+3 leads) 1.6 0.69 0.81 0.62 0.94 0.42 1.3
      hidden part near the jump: fitted Z+hidden / Z squared error 0.911 (log -0.101 +- 0.047); near-jump skill Z 0.9999, hidden alone 0.9991   (0.6s)
      start 1.50 above the fold: D's largest value +1.368 in gain from the fold, 2.7 time units after the start
=== statistics per kind of transition (each count with its own denominator) ===
  [A: Shadow lit to dark, no drive] 28 settings with a jump
    jump minus fold in gain: median -0.148, range [-0.570, -0.023]
    D   median largest value vs jump: before (< -L/2) 18, at 0, after (> +L/2) 10 of 28 (strictly before 18; on the window's end +5 leads 2); per test run before/at/after 0.54/0.00/0.45; gain from fold median -0.040 (|.| median 0.045), range [-0.210, +0.135]; above 2x baseline at -4 leads 2/28, at -2 leads 0/28; Kendall > 0.3 0/28
    var median largest value vs jump: before (< -L/2) 6, at 0, after (> +L/2) 22 of 28 (strictly before 6; on the window's end +5 leads 16); per test run before/at/after 0.21/0.01/0.78; gain from fold median -0.146 (|.| median 0.146), range [-0.795, -0.023]; above 2x baseline at -4 leads 16/28, at -2 leads 16/28; Kendall > 0.3 16/28
    ac1 median largest value vs jump: before (< -L/2) 26, at 2, after (> +L/2) 0 of 28 (strictly before 28; on the window's end +5 leads 0); per test run before/at/after 0.84/0.06/0.10; gain from fold median -0.018 (|.| median 0.064), range [-0.535, +0.100]; above 2x baseline at -4 leads 0/28, at -2 leads 0/28; Kendall > 0.3 6/28
  [B: Shadow low to lit, drive 0.01] 28 settings with a jump
    jump minus fold in gain: median +0.202, range [-0.389, +0.990]
    D   median largest value vs jump: before (< -L/2) 3, at 1, after (> +L/2) 22 of 26 (strictly before 3; on the window's end +5 leads 6); per test run before/at/after 0.11/0.10/0.72; gain from fold median +0.228 (|.| median 0.254), range [-0.289, +1.117]; above 2x baseline at -4 leads 11/24, at -2 leads 16/26; Kendall > 0.3 8/26
    var median largest value vs jump: before (< -L/2) 0, at 8, after (> +L/2) 18 of 26 (strictly before 8; on the window's end +5 leads 6); per test run before/at/after 0.03/0.24/0.66; gain from fold median +0.222 (|.| median 0.229), range [-0.289, +0.962]; above 2x baseline at -4 leads 16/24, at -2 leads 20/26; Kendall > 0.3 20/26
    ac1 median largest value vs jump: before (< -L/2) 8, at 0, after (> +L/2) 18 of 26 (strictly before 8; on the window's end +5 leads 6); per test run before/at/after 0.40/0.00/0.52; gain from fold median +0.175 (|.| median 0.231), range [-0.284, +0.660]; above 2x baseline at -4 leads 2/24, at -2 leads 4/26; Kendall > 0.3 8/26
  [C: two points, spread lit state ends] 14 settings with a jump
    jump minus fold in gain: median -0.150, range [-0.570, -0.005]
    D   median largest value vs jump: before (< -L/2) 10, at 0, after (> +L/2) 4 of 14 (strictly before 10; on the window's end +5 leads 2); per test run before/at/after 0.72/0.02/0.26; gain from fold median +0.017 (|.| median 0.095), range [-0.173, +0.150]; above 2x baseline at -4 leads 3/14, at -2 leads 4/14; Kendall > 0.3 4/14
    var median largest value vs jump: before (< -L/2) 5, at 0, after (> +L/2) 9 of 14 (strictly before 5; on the window's end +5 leads 7); per test run before/at/after 0.32/0.01/0.67; gain from fold median -0.121 (|.| median 0.121), range [-0.783, +0.013]; above 2x baseline at -4 leads 8/14, at -2 leads 8/14; Kendall > 0.3 7/14
    ac1 median largest value vs jump: before (< -L/2) 13, at 1, after (> +L/2) 0 of 14 (strictly before 14; on the window's end +5 leads 0); per test run before/at/after 0.85/0.08/0.07; gain from fold median -0.004 (|.| median 0.047), range [-0.517, +0.106]; above 2x baseline at -4 leads 0/14, at -2 leads 0/14; Kendall > 0.3 3/14
  [D: lead 5 (length-even, n=24)] 6 settings with a jump
    jump minus fold in gain: median -0.009, range [-0.567, +0.990]
    D   median largest value vs jump: before (< -L/2) 1, at 2, after (> +L/2) 3 of 6 (strictly before 2; on the window's end +5 leads 1); per test run before/at/after 0.12/0.35/0.52; gain from fold median -0.005 (|.| median 0.200), range [-0.262, +0.905]; above 2x baseline at -4 leads 0/5, at -2 leads 1/6; Kendall > 0.3 1/6
    var median largest value vs jump: before (< -L/2) 0, at 2, after (> +L/2) 4 of 6 (strictly before 1; on the window's end +5 leads 0); per test run before/at/after 0.06/0.33/0.60; gain from fold median -0.009 (|.| median 0.215), range [-0.725, +0.962]; above 2x baseline at -4 leads 2/5, at -2 leads 4/6; Kendall > 0.3 2/6
    ac1 median largest value vs jump: before (< -L/2) 2, at 1, after (> +L/2) 3 of 6 (strictly before 3; on the window's end +5 leads 2); per test run before/at/after 0.46/0.06/0.48; gain from fold median -0.007 (|.| median 0.130), range [-0.460, +0.432]; above 2x baseline at -4 leads 0/5, at -2 leads 0/6; Kendall > 0.3 2/6
  [E: unequal place rates] 2 settings with a jump
    jump minus fold in gain: median +0.038, range [-0.164, +0.239]
    D   median largest value vs jump: before (< -L/2) 1, at 0, after (> +L/2) 1 of 2 (strictly before 1; on the window's end +5 leads 0); per test run before/at/after 0.31/0.00/0.69; gain from fold median +0.084 (|.| median 0.174), range [-0.091, +0.258]; above 2x baseline at -4 leads 0/2, at -2 leads 1/2; Kendall > 0.3 0/2
    var median largest value vs jump: before (< -L/2) 0, at 0, after (> +L/2) 2 of 2 (strictly before 0; on the window's end +5 leads 1); per test run before/at/after 0.00/0.00/1.00; gain from fold median +0.018 (|.| median 0.232), range [-0.214, +0.249]; above 2x baseline at -4 leads 1/2, at -2 leads 2/2; Kendall > 0.3 1/2
    ac1 median largest value vs jump: before (< -L/2) 1, at 0, after (> +L/2) 1 of 2 (strictly before 1; on the window's end +5 leads 0); per test run before/at/after 0.69/0.00/0.31; gain from fold median +0.098 (|.| median 0.135), range [-0.038, +0.233]; above 2x baseline at -4 leads 0/2, at -2 leads 0/2; Kendall > 0.3 0/2
=== pooled ===
  [pooled, equal rates, sections A-D (the original run's pool)] 76 settings with a jump
    jump minus fold in gain: median -0.080, range [-0.570, +0.990]
    D   median largest value vs jump: before (< -L/2) 32, at 3, after (> +L/2) 39 of 74 (strictly before 33; on the window's end +5 leads 11); per test run before/at/after 0.38/0.07/0.52; gain from fold median +0.037 (|.| median 0.116), range [-0.289, +1.117]; above 2x baseline at -4 leads 16/71, at -2 leads 21/74; Kendall > 0.3 13/74
    var median largest value vs jump: before (< -L/2) 11, at 10, after (> +L/2) 53 of 74 (strictly before 20; on the window's end +5 leads 29); per test run before/at/after 0.15/0.12/0.70; gain from fold median -0.041 (|.| median 0.199), range [-0.795, +0.962]; above 2x baseline at -4 leads 42/71, at -2 leads 48/74; Kendall > 0.3 45/74
    ac1 median largest value vs jump: before (< -L/2) 49, at 4, after (> +L/2) 21 of 74 (strictly before 53; on the window's end +5 leads 8); per test run before/at/after 0.65/0.04/0.28; gain from fold median +0.030 (|.| median 0.099), range [-0.535, +0.660]; above 2x baseline at -4 leads 2/71, at -2 leads 4/74; Kendall > 0.3 19/74
  [pooled, equal rates, lead 2 only (sections A-C, no repeats)] 70 settings with a jump
    jump minus fold in gain: median -0.131, range [-0.570, +0.990]
    D   median largest value vs jump: before (< -L/2) 31, at 1, after (> +L/2) 36 of 68 (strictly before 31; on the window's end +5 leads 10); per test run before/at/after 0.41/0.04/0.52; gain from fold median +0.040 (|.| median 0.112), range [-0.289, +1.117]; above 2x baseline at -4 leads 16/66, at -2 leads 20/68; Kendall > 0.3 12/68
    var median largest value vs jump: before (< -L/2) 11, at 8, after (> +L/2) 49 of 68 (strictly before 19; on the window's end +5 leads 29); per test run before/at/after 0.16/0.10/0.71; gain from fold median -0.041 (|.| median 0.199), range [-0.795, +0.962]; above 2x baseline at -4 leads 40/66, at -2 leads 44/68; Kendall > 0.3 43/68
    ac1 median largest value vs jump: before (< -L/2) 47, at 3, after (> +L/2) 18 of 68 (strictly before 50; on the window's end +5 leads 6); per test run before/at/after 0.67/0.04/0.26; gain from fold median +0.032 (|.| median 0.099), range [-0.535, +0.660]; above 2x baseline at -4 leads 2/66, at -2 leads 4/68; Kendall > 0.3 17/68
fitted Z+hidden vs Z near the jump (equal rates, sections A-D): log error ratio median -0.189, range [-3.209, 1.179], below zero in 61 of 76 settings
hidden-loop description alone, near-jump skill: median 0.9972, range [0.5878, 1.0000]
wrote /tmp/obelisk-foundations-onslaught-20261114/work/final/track5/sweeps_seed11.json
runtime 365.8 s
```

New seed, as the reviewer ran it: `track5_sweeps.py 2027 subset <folder>` (exit code 0, 155.2 s); the statistics part:

```text
=== statistics per kind of transition (each count with its own denominator) ===
  [A: Shadow lit to dark, no drive] 18 settings with a jump
    jump minus fold in gain: median -0.145, range [-0.580, -0.005]
    D   median largest value vs jump: before (< -L/2) 12, at 0, after (> +L/2) 6 of 18 (strictly before 12; on the window's end +5 leads 2); per test run before/at/after 0.64/0.00/0.36; gain from fold median +0.027 (|.| median 0.073), range [-0.192, +0.150]; above 2x baseline at -4 leads 1/18, at -2 leads 0/18; Kendall > 0.3 0/18
    var median largest value vs jump: before (< -L/2) 4, at 0, after (> +L/2) 14 of 18 (strictly before 4; on the window's end +5 leads 10); per test run before/at/after 0.23/0.03/0.74; gain from fold median -0.195 (|.| median 0.195), range [-0.790, -0.010]; above 2x baseline at -4 leads 10/18, at -2 leads 10/18; Kendall > 0.3 8/18
    ac1 median largest value vs jump: before (< -L/2) 14, at 4, after (> +L/2) 0 of 18 (strictly before 16; on the window's end +5 leads 0); per test run before/at/after 0.82/0.06/0.12; gain from fold median -0.034 (|.| median 0.052), range [-0.573, +0.071]; above 2x baseline at -4 leads 0/18, at -2 leads 0/18; Kendall > 0.3 6/18
  [B: Shadow low to lit, drive 0.01] 18 settings with a jump
    jump minus fold in gain: median +0.200, range [-0.390, +0.987]
    D   median largest value vs jump: before (< -L/2) 2, at 4, after (> +L/2) 10 of 16 (strictly before 2; on the window's end +5 leads 4); per test run before/at/after 0.10/0.15/0.64; gain from fold median +0.230 (|.| median 0.265), range [-0.280, +1.050]; above 2x baseline at -4 leads 5/15, at -2 leads 12/16; Kendall > 0.3 4/16
    var median largest value vs jump: before (< -L/2) 0, at 6, after (> +L/2) 10 of 16 (strictly before 6; on the window's end +5 leads 4); per test run before/at/after 0.04/0.28/0.57; gain from fold median +0.219 (|.| median 0.256), range [-0.285, +0.960]; above 2x baseline at -4 leads 10/15, at -2 leads 12/16; Kendall > 0.3 12/16
    ac1 median largest value vs jump: before (< -L/2) 6, at 0, after (> +L/2) 10 of 16 (strictly before 6; on the window's end +5 leads 4); per test run before/at/after 0.34/0.01/0.53; gain from fold median +0.181 (|.| median 0.194), range [-0.282, +0.322]; above 2x baseline at -4 leads 2/15, at -2 leads 4/16; Kendall > 0.3 8/16
  [C: two points, spread lit state ends] 9 settings with a jump
    jump minus fold in gain: median -0.150, range [-0.570, +0.001]
    D   median largest value vs jump: before (< -L/2) 8, at 0, after (> +L/2) 1 of 9 (strictly before 8; on the window's end +5 leads 1); per test run before/at/after 0.85/0.00/0.15; gain from fold median +0.102 (|.| median 0.109), range [-0.130, +0.150]; above 2x baseline at -4 leads 1/9, at -2 leads 2/9; Kendall > 0.3 3/9
    var median largest value vs jump: before (< -L/2) 3, at 0, after (> +L/2) 6 of 9 (strictly before 3; on the window's end +5 leads 5); per test run before/at/after 0.29/0.04/0.67; gain from fold median -0.040 (|.| median 0.042), range [-0.790, +0.042]; above 2x baseline at -4 leads 4/9, at -2 leads 5/9; Kendall > 0.3 4/9
    ac1 median largest value vs jump: before (< -L/2) 8, at 0, after (> +L/2) 1 of 9 (strictly before 8; on the window's end +5 leads 0); per test run before/at/after 0.83/0.04/0.12; gain from fold median +0.002 (|.| median 0.040), range [-0.637, +0.081]; above 2x baseline at -4 leads 0/9, at -2 leads 0/9; Kendall > 0.3 3/9
=== pooled ===
  [pooled, equal rates, sections A-D (the original run's pool)] 45 settings with a jump
    jump minus fold in gain: median -0.037, range [-0.580, +0.987]
    D   median largest value vs jump: before (< -L/2) 22, at 4, after (> +L/2) 17 of 43 (strictly before 22; on the window's end +5 leads 7); per test run before/at/after 0.46/0.06/0.43; gain from fold median +0.059 (|.| median 0.130), range [-0.280, +1.050]; above 2x baseline at -4 leads 7/42, at -2 leads 14/43; Kendall > 0.3 7/43
    var median largest value vs jump: before (< -L/2) 7, at 6, after (> +L/2) 30 of 43 (strictly before 13; on the window's end +5 leads 19); per test run before/at/after 0.17/0.13/0.66; gain from fold median -0.040 (|.| median 0.198), range [-0.790, +0.960]; above 2x baseline at -4 leads 24/42, at -2 leads 27/43; Kendall > 0.3 24/43
    ac1 median largest value vs jump: before (< -L/2) 28, at 4, after (> +L/2) 11 of 43 (strictly before 30; on the window's end +5 leads 4); per test run before/at/after 0.63/0.04/0.29; gain from fold median +0.019 (|.| median 0.071), range [-0.637, +0.322]; above 2x baseline at -4 leads 2/42, at -2 leads 4/43; Kendall > 0.3 17/43
  [pooled, equal rates, lead 2 only (sections A-C, no repeats)] 45 settings with a jump
    jump minus fold in gain: median -0.037, range [-0.580, +0.987]
    D   median largest value vs jump: before (< -L/2) 22, at 4, after (> +L/2) 17 of 43 (strictly before 22; on the window's end +5 leads 7); per test run before/at/after 0.46/0.06/0.43; gain from fold median +0.059 (|.| median 0.130), range [-0.280, +1.050]; above 2x baseline at -4 leads 7/42, at -2 leads 14/43; Kendall > 0.3 7/43
    var median largest value vs jump: before (< -L/2) 7, at 6, after (> +L/2) 30 of 43 (strictly before 13; on the window's end +5 leads 19); per test run before/at/after 0.17/0.13/0.66; gain from fold median -0.040 (|.| median 0.198), range [-0.790, +0.960]; above 2x baseline at -4 leads 24/42, at -2 leads 27/43; Kendall > 0.3 24/43
    ac1 median largest value vs jump: before (< -L/2) 28, at 4, after (> +L/2) 11 of 43 (strictly before 30; on the window's end +5 leads 4); per test run before/at/after 0.63/0.04/0.29; gain from fold median +0.019 (|.| median 0.071), range [-0.637, +0.322]; above 2x baseline at -4 leads 2/42, at -2 leads 4/43; Kendall > 0.3 17/43
fitted Z+hidden vs Z near the jump (equal rates, sections A-D): log error ratio median -0.078, range [-3.058, 0.619], below zero in 39 of 45 settings
hidden-loop description alone, near-jump skill: median 0.9958, range [0.6448, 0.9999]
wrote /tmp/obelisk-foundations-onslaught-20261114/work/final/track5/sweeps_seed2027_subset.json
runtime 155.2 s
```
