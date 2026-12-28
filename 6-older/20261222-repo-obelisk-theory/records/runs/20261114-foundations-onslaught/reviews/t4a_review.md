# Review of T4a (agent as a connection on links)

Reviewer: an independent check. I did not write T4a. Files reviewed: `OUT/work/t4a/T4A_RESULTS.md`, `OUT/work/t4a/t4a_verify.py`. My files: `OUT/checks/t4a_independent.py` (+ `.out`), `OUT/checks/t4a_probe2.py`, `OUT/checks/make_mutants.py`, `OUT/checks/t4a_mutant_1..9.py` (+ `.out`).

## Verdict: pass with changes

The mathematics holds up. I re-derived every core formula independently: G2a exactly in Gaussian-rational arithmetic, G2b on 42 fresh graphs, G4d/G4e by my own minimisation and exact identities, G4c with my own Hodge split, G5a by direct simulation, and G5c/G5d. All of them agree. The defects are in what the headline and the table say the evidence shows, and in three checks that cannot detect planted errors:
- the specific windings 0 → 2 → −2 depend on the sweep rate and the seed;
- the "any L3 at any strength" result comes entirely from an outside push that cancels the agent;
- the activation reading ties L2 to pull toward a target the piece itself says is not A.

## Independent re-checks (my methods, before reading the owner's script)

| claim | my method | result |
|---|---|---|
| G2a (conjugation) | exact equality of L_U and G L_J G^H with Gaussian rationals (Pythagorean unit points), 6 graphs; plus solve_ivp of both flows | exact equality; ODE agreement to 1.3e-15 |
| G2b (decay bound) | DOP853 integration on 42 fresh graphs: n = 2, a path, a star, strengths spread over 1e-3..5 | 0 violations; max d/bound = 1.000000 (the bound is attained, so it is sharp); limit c g error 7.7e-15 |
| G3c (every x, y) | solve_ivp of the forced relative angle, x ∈ {1e-4, 0.01, 0.3, 1}, y including ±1, ±1e-6 and 0 | max abs(L3 − y) = 1.1e-16. E_max = 2x equals the numerical sup over unit configurations (fixed before any window). My first run had the window direction backwards (my error, corrected in the file). The owner's convention, t′ = start of W = (t′, t], matches CURRENT-POSITION §4. |
| G3d (agent alone) | 2 places, 100 starts | 0 ≤ L3 ≤ 0.99898 < 1 |
| G4d (triangle least energy) | BFGS, 30 starts, 12 phases (0, ±π, 2π, 7, 11, −13.3, …) × 3 values of J, the phase split unevenly at random over the links | max error 1.2e-14 against 3J(1 − cos(Φ*/3)). Φ* is Φ reduced to (−π, π]; at Φ = ±π, E_min/J = 1.5. |
| G4e (C relation) | exact Fraction identity 1 − (4u³ − 3u) = (1 − u)(1 + 2u)² at 401 rationals; series check | exact. The ratio E_min/(J C/3) = 1 + (2/27)Φ² + …, which matches the owner's 1.000185 / 1.000741 / 1.002968 |
| G4c (refutation, 2π/3 per link) | own projection onto im d0 | non-gradient norm 3.6276 = 2π/√3; λ_min = −1.9e-32. With the lift (2π/3, 2π/3, −4π/3) the non-gradient part is 4e-16. So the refutation is correct, and it is lift-dependent, exactly as the owner's corrected statement says. |
| G5a (cos(2πq/N) > 0) | direct simulation of perturbed twisted states, 62 (N, q) cases, N = 3..13, horizon 20000 | all agree. The marginal cos = 0 states (N = 4, q = 1; N = 8, q = 2; N = 12, q = 3) sit unchanged at t = 400 but escape by t = 20000 (cubic order), which confirms "not a minimum". |
| G2c (refutation of global attraction) | the same simulations | twisted q = 1 is stable at N = 5 (cos 72° > 0), confirming "five or more places" |
| G5b (0 → 2 → −2) | my own Euler–Maruyama and RK4 runs; N ∈ {5, 7, 9, 11, 13, 17, 20}; rates 0.002..0.05; dt 0.025..0.1; noise T 1e-9..1e-3; seeds 1..4 | **disagrees on the specific values**: see F1 |
| G3e (Gap_D can rise) | fresh random graphs | 2/60 random runs show a rise. Agrees that it happens; it is uncommon. |
| G5c (multiset of values) | exact integer sets qZ_N for N < 30 | exact agreement |
| G5d (soft size) | solve_ivp of the soft-size complex flow | the formula holds at q = 1, ±2. For q = 3 (N = 13, J = 1, μ = 4) the resting state exists but is **unstable**: see F5 |

## Findings, most severe first

**F1 (major), G5b; headline "sweeping the twist up and back leaves the ring in a different resting state"; summary item (v).** The records 0 → 2 → −2 belong to the run, not to the model. Same N = 13, Φ_max = 27, J = 1, my runs gave:
- rate 0.05: [0, 2, −1] (seed 1) and [0, 3, −3] (seed 2);
- rate 0.02: [0, 2, −1];
- rate 0.002 with dt 0.05: [0, 3, −2], but with dt 0.025: [0, 2, −2]. So at slow sweeps even the step size changes the landing winding; the owner's "unchanged under step halving" holds only at rate 0.01.
- Φ_max = 40: [0, 3, −3].
- Other N: N = 20 gave [0, 2, −4]; N = 17 gave [0, 3, −2]; N = 5 and N = 7 gave [0, 1, −1].

What held in every one of my 22 runs is narrower: after an up-and-back cycle the ring rests at a nonzero winding, and the up and down branches differ. The owner's own G5-3 check asserts only inequalities, and mutant 6 (sign of the winding reversed) passes, so the stated values 2 and −2 are printed, never checked.
*Correction:* state G5b as "in every run tried, the cycle leaves a nonzero winding; which winding (2 and −2 in the run reported at rate 0.01) depends on the sweep rate, the noise and the step size", and merge the values into the open G5e.

**F2 (major), G3c and the headline "The strength does not fix the sign of the change over a window: for every supplied strength in (0, 1] and every L3 in [−1, 1] there is a window that reads that L3".**
- The construction is honest about normalisation: E_max = 2x is the system's sup, fixed before the window, and t′ is the start.
- But the push f = (θ_b − θ_a)/T + 2x sin θ exactly cancels the agent's flow and imposes a chosen path. So x plays no role at all: L3 is x-independent by scaling, and the push would realise any endpoints in any system. The theorem says that "something other than the agent, of unlimited strength, can make any L3", which is true for every model.
- The headline drops the push. Read against G3d (agent alone gives L3 ∈ [0, 1) under Gap_E), the headline as worded suggests the reverse of what the piece proves.
- In addition, the "U fixed while L3 runs over [−1, 1]" demonstration that "L3 is not the holonomy" (correction (i), G3f) uses a two-place, one-link graph, which has no loop. Its holonomy is vacuous, so the demonstration shows nothing about holonomy. The correction itself is right on definitions alone (L3 is a two-record change; C is a function of U).

*Correction:* headline: "with an outside push acting in the window, every L3 in [−1, 1] occurs at every supplied strength; with the agent acting alone and gap = E, L3 ∈ [0, 1)". Demonstrate (i) on a graph with a loop, or rest it on the definitions alone.

**F3 (major, conceptual), G3a/H-L2 and the headline "The strength behaves the way W-082 asks of activation".**
- W-082 (CURRENT-POSITION §3) is about how strongly actors recognise A: "friction against or contribution towards the salience of the A".
- The piece twice states that the agent's target pattern is not A (picture paragraph; G1 quoting "distinct from the present configuration and from A").
- G3a nevertheless reads "with or against A" as "at +g or at −g", the reversal of the agent's own non-A target. The owner flags "against = reversed pattern" as a personal reading, but not the mismatch that the reversal is taken of a target which is explicitly not A.
- Under H-L2, L2 becomes the coupling toward a non-A reference. That is a different quantity from the approved L2 unless an added hypothesis ties the target to A.
- L2 is never computed from cells anywhere in the piece (checked: J = L2 × K is always an input, and the H-L2 test calls for independently measured L2). That rule is respected.

*Correction:* say that the W-082 match requires an added, unstated identification of the agent's target with A's role; without it, H-L2 is a statement about a coupling scale, not about activation.

**F4 (minor), the G4f check cannot see a wrong constant.** Mutant 1 multiplies the bound by 3 and passes, because the bound is at most 0.295 of the numerical minimum. Also, a non-global local minimum found by `rigid_min` can only make the check easier to pass. The proof is sound (I followed it). The check confirms only "bound ≤ about 3.4 × true bound". *Correction:* add a case where the bound is tight (a single loop of equal J, where it equals the exact value), so that a wrong constant fails.

**F5 (minor), G5d and summary (v).** Soft-size twisted states can be resting but unstable where the unit-size criterion says stable. At N = 13, J = 1, μ = 4, the state q = 3 (cos = 0.12 > 0) has a² = 0.560268 exactly as the formula says. Perturbed by 1e-4, it decays to winding 0 with abs(ψ) = 1 by t = 3000 (`t4a_probe2.py`). The piece does not claim stability for soft sizes, but item (v) reads soft-size records as memory. *Correction:* state that G5a's stability criterion is for unit sizes only, and that soft-size twisted states have a stricter, unstudied stability condition.

**F6 (minor), the G5-1 check does not test the boundary of the stability criterion.** At N = 13 no winding has cos(2πq/N) in (−0.35, 0.12). Mutant 3 (criterion moved to cos > −0.2) passes. The marginal case is covered separately by G5-2, at N = 8. *Correction:* run the classification at an N with a winding near cos = 0 (for example N = 12 or N = 17).

**F7 (minor), the G3-3 tolerance is 1e-3 while the achieved error is 6e-16.** Mutant 9 (L3 off by 0.05%) passes. The check essentially tests an ODE integrator on a path the push imposes by construction. *Correction:* tighten the tolerance to about 1e-10.

**F8 (minor, wording), headline items.**
- "A disturbance dies away at least as fast as the strength times a number fixed by the shape of the network" holds as a bound for all t only in the linear (free-size) flow. For unit sizes it is a local asymptotic rate (G2c).
- "its least energy for a triangle is exact" holds for equal couplings only. My probe with J = (1, 1, 0.2) at Φ = 2 gives E_min = 0.2457, which is not given by the formula with either the mean or the minimum J.
- "V = xy takes both signs" uses a number that the State Law would not call a reading: there is no A, so condition 1 ("A is fixed over W") has nothing to apply to. The piece says its gap is a stand-in, but the V sentence reads as the theory's V.
- L3 is otherwise used only as a change between two records, as required.

## Mutation table (owner's script, one planted error per copy)

| # | change | caught by |
|---|---|---|
| 1 | G4f bound × 3 | **NOT CAUGHT** (31/31 pass) |
| 2 | G2b bound uses 1.05 λ₂ in place of λ₂ | G2-3 (violation 1.1e-2) |
| 3 | G5a criterion cos > 0 → cos > −0.2 | **NOT CAUGHT** |
| 4 | G3c push: the agent-cancelling term × 0.9 | G3-3 (error 4.1e-2) |
| 5 | G4d: drop the reduction to Φ* (use cos(Φ/3)) | G4-6 |
| 6 | winding sign reversed | **NOT CAUGHT** (G5-3 tests only inequalities; the claimed values 2, −2 are never asserted) |
| 7 | G5d exponent: (1 − cos)^1.02 | G5-5 |
| 8 | G4e: u = 1 − E_min/3.003 | G4-7 (identity error 9.4e-4) |
| 9 | G3c: L3 scaled by (1 + 5e-4) | **NOT CAUGHT** (tolerance 1e-3) |

## Proofs read

- **G2b** (spectral argument after the unitary frame change): complete, no gap.
- **G4d** (Fourier eigenvectors; the bound via abs(ψ)² = 3, attained by the lowest eigenvector): complete. The reduction Φ* is correctly the k that maximises cos((Φ + 2πk)/3).
- **G4b**: complete, given J > 0 on every link and a connected graph.
- **G5a**: complete. The cubic argument at cos = 0 is right, and my long simulations confirm the escape.
- **G3d**: the backward-uniqueness step is valid for the smooth flow.
- **G4f**: complete.

No gaps found in these.

## What I did not check

- G1c (1)–(3) beyond reading: these are definitional.
- G2c's tree claim (it rests on an unproved measure-zero fact; the owner says so).
- G3a/G3b beyond reading the Hessian algebra (it is short and correct).
- G4a on graphs other than the triangle.
- G6 (undeveloped).
- The archive transcript quotations in "The chat's own caution" (I did not open the archive).
- The other pieces' cross-references (the Shadow sentence).
- Whether the picture labels match Will's picture beyond the brief's list. The pictures are stated and not mixed within a model: G3c adds a declared push, and G5b adds declared noise.
