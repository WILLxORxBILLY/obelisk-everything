# Track 2: the cone's surface as a meeting of two wave regimes, and fixtures for it

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory. Everything here is candidate mathematics; nothing is adopted.

Agent-written scratch of 2026-11-14, unfiled, outside the repository, revised after independent review (two arithmetic reviews and one premise review).

Files, all in `/tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/`: the runner `track2_verify.py`, which runs `track2_partA_analysis.py` (Part A, the analysis, first written as T2a) and then `track2_partB_fixtures.py` (Part B, the fixtures, first written as T2b). Final run: 97 of 97 checks pass, 171 s, exit code 0. The scripts import nothing from other folders.

Two notes on what is not here. Shadow (the agents' reading of Will's what-if of 2026-11-10 about each place casting a shadow) is not used anywhere in this track. The records' trunk numbers given in the brief as unverified are not used or rebuilt either. Where the records' two-point landing appears (Part A, E7b), it is the landing at an even split: that split is a session's words that Will accepted (W-098). That arrivals add is his answer "Yes, it adds them" (W-097).

Will's sentence that the whole track reads is his statement of 2026-11-11, entered into the approved text by W-095: "i think, just broadly speaking, the "rule" would be something like a tie in to the conservation of energy: whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure". Below it is called "the energy sentence". The word "absorbs" in it is read in two ways in this track, and each place that uses it says which. In Part A it means everything that is not reflected. In Part B's main loop it means only the share the inside damps; about a fifth of what is not reflected passes through and feeds nothing. That departs from the sentence. Part B therefore also runs the variant in which everything not reflected feeds the inside (Loop-9).

## In plain words

**What holds.** A smooth surface between an outside wave and an inside wave reflects a share that can be written down exactly. The share rises with the contrast between the two sides. It falls very fast as the surface gets thicker. It is zero when the two sides match. Whatever is not reflected goes on inside or is used up there, and the three parts always add to the whole. I checked the exact share against a separate step-by-step solution of the wave. I also checked it against a second exact form, written by a reviewer, which also covers an inside that uses up energy; the reviewer's form held to about one part in a hundred billion. A structure field with two preferred levels forms the smooth step that this exact share needs. That step has a width set by the field's own constants, as long as its two ends are held at the two levels.

When the inside's structure is fed by what it takes in and sheds a fixed fraction of it, and its reflection does not fall as it fills, a steady light gives one resting state. Every start reaches that state, and nothing has to be capped. Three working simulations bear on these pieces. A walk of amounts spreads like heat over long times, and its long-run returned share does not depend on the surface's thickness, unlike a wave's. A walk that keeps the sum of squares reaches the exact smooth-step share once its turning angle is corrected. A wave meeting a structure that grows from what it absorbs settles, under a steady light, to the one resting state.

**What failed, among the claims of the pasted brief.**
- The brief said that reflection rising as energy comes in is a fact of wave physics. That is false. A wave alone reflects the same share however strong it is. Reflection changes with the energy taken in only through a law for how the inside answers, and simple laws give either direction.
- The brief said that the throttling saturates. That is half false. One resting state is reached without any cap, but brighter light still builds a larger inside without limit, only more slowly. That is a compression, not a ceiling.
- The brief said that two lasting states and memory of the past come from wave reflection alone. That is false. With a steady light, and reflection that rises as the inside fills, there is exactly one state. Two states need something more:
  - the outside answering what comes back to it, which is the records' return loop, read here only in the records' picture of amounts; or
  - an inside that becomes more open as it fills.
- The brief said that the fold's squaring rule explains why the outside is an irreversible projection of the inside. That is not supported. The squaring rule holds for any operation that undoes itself, so it says nothing about the cone. And the sentence about the projection is not supported in either reading tried here:
  - in the fold reading, the "inside" is only the mirror image of the outside, and the approved text says the mirror gives the inside no meaning;
  - in the wave reading, all it says is that one reflected share does not fix the surface.
- The brief said that a walk that keeps the sum of squares, with the square of its turning angle following the smooth step, reflects the exact smooth-step share. That is false. It reflects about four times as much. The correct rule needs one more term, the slope of the angle. With that term the walk reaches the exact share.

**What failed, among this job's own earlier wordings.**
- The surface's thickness rule was called "not picked by hand". It is one chosen closure: the double-well energy, the way it couples to the wave and the measure of stored structure are all chosen.
- The factor of two between our bound and the approved one was guessed to come from the even split. It does not. It comes from the surface place counting as half a place while the store counts per unit of surface, and that holds at every split.
- A first check of the variant asked for an agreement closer than the simulation gives. It failed, and the failure is kept on record.
- Several checks would have passed wrong constants. They have been tightened, and each planted error now fails.

**What is open.**
- Whether a surface forms by itself without its two levels being held at the ends, and whether it does so in two or three dimensions.
- A walk round the axis that keeps the sum of squares.
- What the two-state loop does at constants not tried. Here it needs the answer to saturate; the damping and the end of the measured system move its fold gains a lot; and when everything not reflected feeds the inside, its range of gain is narrow.
- Whether the reviewer's derivation of the exact form for an inside that uses up energy is right in every step. I checked only the formula, not the derivation.
- What "absorbs" means in the energy sentence. That is Will's point of meaning. This track uses two readings and decides neither.

## Table of claims

Status words: **proved** (argument written here and followed), **checked** (numbers only), **refuted** (a claim shown false, with the correct statement), **conditional** (holds under stated hypotheses only), **plain number** (a quantity outside any model), **open**. Part B's E1 and E2 are written PB-E1 and PB-E2 to keep them apart from Part A's. Part B's loop claims, first numbered L1 to L8, are renamed Loop-1 to Loop-9, because L1, L2 and L3 are names in Will's theory.

### Part A (analysis)

| id | statement | status | picture | checks |
|---|---|---|---|---|
| E1 | Epstein layer: R = sinh²(πL(k_in−k_out)/2)/sinh²(πL(k_in+k_out)/2), T = 1 − R; sharp-step and thick-layer limits | checked (against integration, and against the reviewer's Gamma-function amplitude, whose reduction to this form is proved here); limits proved from the formula | one wave field; moves like a wave; the cone reflects and transmits | E1-a..f, E1-NEG, E3-c |
| E2 | R rises with contrast, falls with thickness in both regimes, is 0 when matched; at fixed thickness sup R = e^(−2πLk_out) < 1 | proved and checked | same | E2-a..e |
| E3 | R + T = 1 for real k; R + T + A = 1 with loss; naive complex continuation of the sinh² form is not exact | proved and checked; continuation refuted | one wave field; like a wave; reflects and absorbs | E1-b, E3-a, E3-b, E3-NEG |
| E3c | lossy inside (Im k_in > 0): \|r\|² = \|Γ(ν−μ)Γ(1+ν−μ)/(Γ(μ+ν)Γ(1+μ+ν))\|², μ = iLk_out/2, ν = −iLk_in/2 | checked (formula derived by the reviewer; I checked it numerically, I did not rederive it) | same | E3-c |
| E4a | dR/dE has no sign fixed by wave physics; exact sign condition; three laws with negative sign | proved and checked; brief's claim refuted | same | E4-a, E4-NEG |
| E4b | one candidate closure built from a double-well energy: kink φ0/(1+e^(−2x/L)), L = (2/φ0)√(2s/b); with k² = k_out² + χφ an Epstein layer; R strictly increasing in φ0 from 0 toward 1; same sign for any increasing E = g(φ0) | proved and checked (the closure is chosen) | two fields: a wave, and a structure field whose kink is the surface; the cone reflects and absorbs | E4-b, E4b-NEG, E4-c..g |
| E5 | under the candidate store law dE/dt = (1 − R(E))I − λE: one rest, globally attracting, increasing in I, R < 1; under E4b with E ∝ φ0^p, E* ∝ I^(2p/(2p+1)): compression, no ceiling | proved (under the law) and checked; brief's "saturation" refuted | the E4b two-field picture, with the structure field's height as the one stored number | E5-a..f |
| E6 | R non-decreasing + fixed drive ⇒ one rest, no hysteresis; two rests at one drive need dR/dE < −(1 − R)/E at some point, or equality on a whole interval | proved and checked; brief's claim refuted | same as E5 | E6-NEG, E6-a, E6-a2 |
| E6a | records' return loop, in the records' amounts picture only (share returned = store): least gain with a lit state 1 + 2√(λ/κ); a closed loop only with a background share | proved (formulas) and checked (sweeps) | amounts at one place and one band; the cone returns a share; the outside answers | E6-e, E6-g, E6-h, E6a-NEG |
| E6a2 | the factor two against the approved one-band bound 1 + 2√(2λ/κ): the one place is a surface place, a half place, and the store counts per unit of surface, so it hears 1/2 at every split | proved (from the Lean definitions, followed here) and checked (exact Fractions) | records' amounts | E6-e2 |
| E6f | the number 10.047: the least gain of the return-loop formula with R taken from the wave closure | plain number outside any model (mixes pictures) | none | E6-f |
| E6b | inside less dense than outside, compacted through the matched point: two folds, three rests, a sweep loop | checked (the law is hand-chosen) | E5's picture with a hand-chosen law | E6-b..d |
| E7a | UF = 1 + η, FU = 2 (both need the half-place weight; without it both fail); N = (1+η)/√2 gives NN = 1+η, ηN = Nη = N for any involution η on any space | proved and checked | bare linear algebra on the records' lattice | E7-a, E7-a2, E7-g, E7-b, E7-NEG |
| E7b | even-split two-point landing is blind to mirror-odd patterns; the even-split return is mirror-even | proved and checked | bare linear algebra (records' landing at an even split) | E7-c |
| E7c | lossless layer: S unitary; outside-only map is r with \|r\| < 1; stacked reflections are not a function of the parts; transfer matrices compose; one reflected share is many-to-one | proved and checked | one wave field; like a wave; reflects | E7-d, E7s-NEG, E7-e, E7-f |
| E7d | "the exterior field is a non-invertible projection of interior factspace" | not supported by either encoding | as stated per encoding | none |

### Part B (fixtures)

| id | statement | status | picture | checks |
|---|---|---|---|---|
| PB-E1 | Epstein reflected share equals an independent ODE solve | checked (independent ODE solve; not proved in this run) | bare linear ODE | PB-E1 |
| PB-E2 | the double-well kink with L = (2/φ0)√(2s/b) | proved and checked | one structure field; downhill | PB-E2, F1, F2 |
| A0 | two-heading amount walk: exact variance, D = (1−a)/(2a) | proved and checked | amounts; spreading with memory | A0 |
| A1 | the graded walk conserves the total | proved (Lean `total_walk`), checked | amounts | A1 |
| A2 | reflecting box: late share = place fraction | proved (records, C-048 item 3), checked | amounts | A2 |
| A3 | infinite line, thin change: late outside share → √De/(√De+√Di) | proved for the continuum similarity solution (continuity of density at the change is assumed); checked for the walk | amounts; like heat at late times | A3, A4 |
| A5 | "the amount walk's late returned share depends on thickness as a wave's does" | refuted | amounts | A5-NEG |
| B1 | turning-angle walk: cos ω = cos θ cos k | proved and checked | one two-component field; like a wave | B1 |
| B2 | its continuum: f'' + (ω² − m² + m')f = 0, g'' + (ω² − m² − m')g = 0 | proved and checked | same; reflects and transmits | B2 |
| B3 | m with m' = m² − V, V logistic, gives exactly the Epstein share | proved and checked | same | B3 |
| B4 | brief: "m² logistic gives Epstein" | refuted (correct form B2/B3) | same | B4-NEG, B7 |
| B5 | the walk keeps the sum of squares | proved and checked | same | B5 |
| B6 | corrected angle: walk → Epstein (band-averaged) at second order | checked | same | B6 |
| B7 | naive angle: walk → continuum Dirac value at second order, not Epstein | checked (order now asserted) | same | B7 |
| C1 | four-heading amount walk on the meridian square, flat and round the axis (turn-round rule) | proved and checked | amounts | C1f, C1r |
| C2 | without the turn-round rule the ring-weighted uniform state is not settled | refuted claim | amounts | C2-NEG |
| C3 | flat slice: share independent of where along the surface the packet arrives, until a wall | proved and checked | amounts | C3 |
| C4 | round the axis: it depends on where the packet arrives | checked | amounts | C4 |
| C5 | staircase norm walk, flat slice: keeps the sum of squares; share independent of arrival place | proved and checked | one field; like a wave | C5 |
| C6 | staircase equals the 1D walk only at zero transverse momentum; error ~ 1/width² | proved (path argument) and checked (two widths) | same | C6 |
| C7 | a norm walk round the axis whose continuum is the axisymmetric wave equation | open | none | none |
| F1 | relaxing downhill, with the ends held at 0 and φ0, the step takes the logistic shape with the stated width (one dimension) | checked | one structure field; downhill | F1, F2 |
| W1–W3 | leapfrog wave meets the kink: energy kept; share → Epstein at second order, also on the relaxed kink | proved (W1) and checked | one wave field in a medium whose density is a fixed structure field; reflects and transmits | W1, W2, W3 |
| Loop-1 | the discrete energy identity per step, frozen and evolving medium; the window identity with the restructuring work booked | proved (identity) and checked | one wave in a medium whose density is a second, relaxing field; the cone is the dense part; a declared answering source (a composite, see Fixture 2c) | Loop-1, Loop-1e, Loop-1w |
| Loop-2 | frozen structure: time-domain shares → frequency-domain shares; budget closes at O(dx²) | checked | same | Loop-2 |
| Loop-3 | fixed drive, reduced one-variable model: one steady state | bound proved; uniqueness checked on a grid | same | Loop-3 |
| Loop-4/5 | fixed drive, full simulation: both starts settle to it; window-averaged budget closes | checked | same | Loop-4, Loop-5 |
| Loop-6 | saturating answer: two stable states and a loop; folds at gain 70.58 and 51.22 **at this one illustrative parameter set** | checked (sweep, two starts, a second computation of the folds); the window is disclosed | same | Loop-6, Loop-6b, Loop-6c, Loop-6d, Loop-7 |
| Loop-8 | unsaturated answer: no second bounded state, on φ0 from 2 to 30 in the reduced model | conditional (reduced model, checked range) | same | Loop-8-NEG |
| Loop-9 | variant, everything not reflected feeds the structure: one state at fixed drive; two states with the saturating answer in a narrow window (gain 33.48 to 34.69); none unsaturated | checked (reduced model and full simulation) | same | Loop-9a..d |
| 2d | the meridian half-plane with a 45° interface of varying thickness | open (not done) | none | none |

## Part A: the surface as a graded layer between two wave regimes

**Picture for E1 to E3 and E7c.** One wave field is spread over the line through the surface. It moves like a wave. The surface is only the stretch where the field's own character changes, from its outside behaviour to its inside behaviour. The cone reflects part of what arrives. The rest goes on in, or is used up inside when the inside has loss. Nothing fills cells and there is no storing surface. Will asked on 2026-11-11, "so we're treating the interior and exterior of the A cone as two fields meeting at the surface yes?" (a statement, not a ruling). This model is one field whose character changes across the surface, not two fields. **Picture for E4 to E6 (not E6a).** Two fields: the same wave, and a structure field with two preferred levels whose step is the surface. The wave's inside character is set by the structure. In E5 and E6 the structure field's height is treated as one stored number, under a law of motion that I chose. **E6a** is in the records' picture of amounts at a place and a band, and nothing else. **E7a and E7b** are bare linear algebra on the records' lattice.

Parameters used for the printed numbers: in E4 to E6, s = 1 (the structure field's stiffness, written κ in the scripts' variable `kap`), b = 8, χ = 1, k_out = 1, λ = 1. In E6a, uptake κ = 1 and loss λ = 0.05. Here κ always means the records' uptake. The structure field's gradient coefficient is called s, so that the two are not confused.

### E1. The Epstein layer

*Plain picture.* Before: the surface is a sharp line, and a wave bounces or goes in by the step rule. After: the surface has a thickness. A thin one reflects like the step, and a thick one lets the wave slide through almost untouched, faster than any power of the thickness.

**Statement.** With k² = k_out² + (k_in² − k_out²)/(1 + e^(−2x/L)), real k_in, k_out > 0, and a wave arriving from outside, R = sinh²(πL(k_in − k_out)/2)/sinh²(πL(k_in + k_out)/2) and T = 1 − R. As L → 0, R → ((k_in − k_out)/(k_in + k_out))². As L → ∞, R = e^(−2πL·min(k_in, k_out))(1 + o(1)).

**Standing and proof.** The reviewer derived the complex amplitude through Gauss's hypergeometric connection formula (E3c below). I did not redo that derivation, so the formula stands as **checked**. What I prove here is that the reviewer's amplitude reduces to this formula for real k. Put y1 = L(k_in + k_out)/2 and y2 = L(k_out − k_in)/2, so that ν − μ = −iy1 and μ + ν = iy2. Use |Γ(iy)|² = π/(y sinh πy) and |Γ(1 + iy)|² = πy/sinh πy for real y, and |Γ(iLk_out)/Γ(−iLk_out)| = 1. Then the numerator gives |Γ(−iy1)Γ(1−iy1)|² = π²/sinh²(πy1) and the denominator gives |Γ(iy2)Γ(1+iy2)|² = π²/sinh²(πy2). So |r|² = sinh²(πy2)/sinh²(πy1), which is the formula above, since sinh² is even. The limits follow from the formula, with a = πL/2, u = a(k_in − k_out), v = a(k_in + k_out): sinh u/sinh v → u/v as a → 0, and sinh|u|/sinh v ~ e^(|u|−v) as a → ∞.

**Check.** An independent integration (DOP853, rtol 1e-11) agrees on 48 cases to 8e-12 (E1-a). Flux constancy holds to 5e-11 (E1-b). The error falls with the tolerance (E1-c), and the result does not depend on where the tails are cut (E1-d). E1-e checks the sharp-step limit and E1-f the thick-layer limit. The πL convention, without the factor 1/2, gives 0.0055 where the integration gives 0.0434 (E1-NEG). The Gamma form reduces to the sinh² ratio to 7e-16 on 48 cases (E3-c).

### E2. Monotonicity

*Plain picture.* How much is reflected rises with the contrast and falls with the thickness. When the two sides match, nothing is reflected. A surface of fixed thickness never reflects everything, however large the contrast.

**Statement and proof.** With f = sinh u/sinh v, R = f², a = πL/2 > 0, v > |u|:
- ∂_{k_in} log|f| = a(coth u − coth v). This is > 0 for k_in > k_out and < 0 for k_in < k_out.
- ∂_a log|f| = (u coth u − v coth v)/a. This is < 0, because x coth x is even and strictly increasing in |x|.
- R = 0 at k_in = k_out. R → 1 as k_in → 0⁺. At fixed L, as k_in → ∞, R → e^(−2πLk_out) < 1.

**Check.** E2-a to E2-e on grids. The reviewer found no violation in 19,890 random cases.

### E3. Conservation, and the closed form with loss

*Plain picture.* What is not reflected either goes on in or is used up inside, and the three shares add to one. When the inside uses energy up, the exact share is given by a formula in Gamma functions. The naive complex version of the sinh² formula is wrong.

**Statement and proof.** Put j = Im(ψ̄ψ'). Then j' = −Im(k²)|ψ|². For real k, j is constant and R + T = 1. With loss, integrating gives R + T + A = 1 with A = ∫Im(k²)|ψ|²dx/(k_out|A_inc|²). **What "absorbs" means here:** everything that is not reflected, T + A.

**E3c (checked).** For Im k_in > 0, with k_out real, r = Γ(iLk_out)Γ(ν−μ)Γ(1+ν−μ)/[Γ(−iLk_out)Γ(μ+ν)Γ(1+μ+ν)], where μ = iLk_out/2 and ν = −iLk_in/2. The formula is the reviewer's, derived by them from ψ = u^μ(1−u)^ν ₂F₁(μ+ν, μ+ν+1; 1+2ν; 1−u), u = 1/(1+e^(−2x/L)). Against my integration, where the loss runs through the whole inside, the relative error is 2e-12, 2e-12, 1e-11 and 1e-13 in four cases. One of them has no contrast in the real part (E3-c). I did not rederive the formula. The earlier "OPEN" is closed to that standing.

**Check.** E3-a is the lossy slab, with R + T + A = 1 to 1e-11. E3-b has loss throughout, with A → 1 − R. E3-NEG shows that the naive continuation is off by 1e-4 to 2e-3.

### E4. The sign of dR/dE is not wave physics; one candidate closure

*Plain picture.* Before: "absorbing changes the inside, which changes how much it reflects", with a sign assumed. After: the sign depends entirely on how the inside's structure answers. An inside that thickens or softens reflects less as it takes in. Under the candidate closure below, the inside becomes denser and its edge sharper together, and it reflects more.

**Linear wave fact (proved).** ψ ↦ cψ leaves R unchanged. So R depends on energy only through a law E ↦ (k_in(E), L(E)).

**Exact sign condition (proved, checked E4-a).** d log R/dE = 2[a(coth u − coth v)k_in'(E) + ((u coth u − v coth v)/a)a'(E)]. A sufficient condition for a positive sign, when k_in > k_out, is k_in' ≥ 0 and L' ≤ 0, not both zero. Three laws give a negative sign everywhere checked (E4-NEG):
- the inside softening toward the outside;
- a layer that thickens;
- contrast rising while the layer thickens faster.

**One candidate closure built from a double-well energy (chosen; proved under it).** The structure field φ has energy density (s/2)|∇φ|² + W(φ), with W = (b/4)φ²(φ0 − φ)². Four things are chosen by hand:
- this double-well energy;
- the linear coupling k² = k_out² + χφ;
- reading the kink's height φ0 as the amount of stored structure;
- the measure E = g(φ0).

Under these choices:
- *Kink.* (s/2)φ'² = W gives φ = φ0/(1 + e^(−2x/L)) with L = (2/φ0)√(2s/b). The residual is 8e-16 (E4-b), and half that width fails (E4b-NEG). Minimising the discrete energy reproduces the kink, converging at second order (E4-c).
- *Interface energy.* σ = ∫sφ'²dx = ∫((s/2)φ'² + W)dx = √(sb/2)φ0³/6. Adaptive quadrature of the exact kink gives this to 4e-16 for three parameter sets, and the minimised discrete kink, Richardson-extrapolated, gives it to 7e-6 (E4-d, now at tolerances 1e-10 and 1e-4).
- *Coupling.* The interface is exactly an Epstein layer, with k_in = √(k_out² + χφ0) and L as above (E4-f).
- *Monotone.* k_in' > 0 and L' < 0, so dR/dφ0 > 0 strictly. R → 0 as φ0 → 0 and R → 1 as φ0 → ∞ (E4-e; the reviewer checked 27 parameter sets).
- *Any increasing measure.* If E = g(φ0) with g strictly increasing, the sign is the same. E4-g records this. It follows from E4-e by the chain rule and is not an independent check.

### E5. Throttling with no cap: a compression, not a ceiling

*Plain picture.* Reflection that rises with stored structure does throttle intake. There is one resting level, reached from anywhere, and no clamp is ever needed. But brighter light still gives a larger store without limit, only more slowly.

**Statement (proved under the candidate store law).** The law is dE/dt = (1 − R(E))I − λE. It is an agent's choice: one stored number, the structure field's height, alongside the wave. The store is fed by all of 1 − R, so "absorbs" means everything not reflected. Take I, λ > 0 and R continuous on [0, ∞) with values in [0, 1).
- (i) If R is non-decreasing, there is exactly one rest E*, and every run tends to it monotonically.
- (ii) E* is strictly increasing in I.
- (iii) Every run stays in [0, max(E0, I/λ)].
- (iv) E* → ∞ as I → ∞. This holds for any continuous R < 1 (the reviewer's remark).

*Proof.* F(E) = (1 − R(E))I − λE is strictly decreasing, with F(0) > 0 and F → −∞. That gives one zero, and sign(dE/dt) = sign(E* − E). For (ii), E* = h⁻¹(I) with h(E) = λE/(1 − R(E)) strictly increasing. For (iii), dE/dt < 0 above I/λ. For (iv), if E* ≤ M for all I, then λM ≥ (1 − R(M))I → ∞, which is impossible.

**Large-I law (proved by asymptotics, checked).** Take E = cφ0^p. Then 1 − R = (4k_out/√(χφ0))(1 + O(φ0^(−1/2))), so E* ∝ I^(2p/(2p+1)). **The interface energy (p = 3) grows like I^(6/7). For E ∝ φ0² it grows like I^(4/5), and for E ∝ φ0 like I^(2/3).** The fit at I = 1e50 to 1e60 uses 1 − R formed without cancellation, sinh(2ak_out)sinh(2ak_in)/sinh²v. It gives 0.8571429, 0.8000000 and 0.6666667, at tolerance 1e-4 (E5-d). The crude prefactor ratio reaches 1 to 1e-8 at I = 1e60 (E5-e). The absorbed flux grows without bound (E5-f). The brief's "saturation" is false under this closure. A true ceiling needs R = 1 at a finite E, which no finite Epstein layer gives (E2).

### E6. No two states from throttling alone; what can give them

*Plain picture.* Under a steady light, reflection that rises with filling gives one state and no memory. Memory needs a loop that reinforces itself. One route is the records' return loop, in which the outside answers what is reflected back to it. The other is an inside that becomes more open as it fills.

**Theorem (proved; E6-a, E6-NEG).** With R non-decreasing and a fixed drive, the rest is unique, so sweeping the drive up and down retraces one curve. The sweep's two branches differ by 1.8% (the ramp lag). After the first-order lag correction, E − E* = −(dE*/dt)/(λ + R'I), each branch matches the quasi-static rest to 2e-6, and the up branch lies below the rest and the down branch above it. This is now checked at tolerance 1e-4, so a planted ±0.9% loop fails.

**Necessary condition (proved; corrected wording).** Rests solve h(E) = I. Two distinct rests at one drive need dR/dE < −(1 − R)/E at some point, or equality on a whole interval (both assume R differentiable). The equality case is real: with R = 1 − λE/I0 on an interval there is a whole interval of rests (E6-a2, exact).

**E6a. Route (a): the records' return loop, in the records' amounts picture only.** One place, one band. The sending is e = γb/(1 + b) with return b = R·e (the records' answer law, C-049, not Will's). The store follows dE/dt = κ(1 − R)e − λE, and the share sent back is the store, R = E ∈ [0, 1).
- *Least gain (proved and checked).* A lit rest needs γ = 1/R + λR/(κ(1 − R)). Minimising gives γ_min = 1 + 2√(λ/κ): 1.4472135955 at λ/κ = 0.05, with none just below and two just above (E6-e). The reviewer had it in exact Fractions.
- *Sweeps (checked).* With R(0) = 0 the up-sweep never lights. The down-sweep holds to 1.437 (E6-g). A loop closes only after adding a background share R_b = 0.25, which is a further ingredient. Silence is lost at γ = 1/R_b = 4 (the switch comes at 4.06), and the lit branch is lost at the fold 1.43 (the switch comes at 1.41) (E6-h).
- *No hardening, no memory* (E6a-NEG).

**E6a2. The factor of two (proved and checked).** The approved one-band bound is 1 + 2√(2λ/κ) (W-103 item 1, n = 1). It is this E6a bound with the uptake κ replaced by κ/2; equivalently, the E6a bound is the approved one with κ replaced by 2κ. The reason is not the even split. In the records' encoding, as the Lean files define it:
- `RoundTheAxis.lean`: vol = tri·mid/n² and area = mid/n;
- `ConeSwitch.lean`: tri = 1/2 on the surface;
- `ReplyConservation.lean`: hearing = (1/area)·Σ vol·cast.

On one band the one place is a surface place, counted as a half place. Both its arms land on the one band, whatever the split. The store counts arrivals per unit of surface. So it hears vol/area = tri/n = 1/2 of the sending at every split p. The Lean theorem `surf_hearing_one` states this, and `dens_one_sharp` holds for every 0 ≤ p ≤ 1. With the uptake κ/2 the least gain is 1 + 2√(λ/(κ/2)) = 1 + 2√(2λ/κ). With a whole place (tri = 1) it would be 1 + 2√(λ/κ). E6-e2 reproduces all of this in exact Fractions:
- the hearing is 1/2 at p = 0, 1/3, 1/2 and 1;
- the least gain equals 2, 5/3 and 9/5 = 1 + 2√(2λ/κ) at λ/κ = 1/8, 1/18 and 2/25;
- a whole place gives 1 + 2√(λ/κ).

**E6f. A plain number outside any model.** If the wave closure's R(E) is put into the E6a formula, the least gain is 10.047 (E6-f). That mixes the wave's reflected share into the records' amounts, so it is not a route to two states and belongs to no model. It is kept only as a number.

**E6b. Route (b): an inside less dense than the outside, compacted through the matched point (hand-chosen law).** The law is k_in² = k_b² + (k_t² − k_b²)E^m/(1 + E^m), with k_b = 0.02 < k_out = 1 < k_t = 1.3, m = 6, L = 0.8 and λ = 1. There are two folds, at drives 1.644 and 0.740 (E6-b), and three rests between them, with dR/dE = −1.86 at the middle one (E6-c). The sweeps jump at 1.658 and 0.729 (E6-d). The ingredient is R falling with E: absorbing more makes the inside more open. That is the opposite of the brief's sign.

### E7. The fold's algebra, and what "non-invertible" can mean here

*Plain picture.* The mirror pairs each place outside with one point inside. Folding the full square onto the outside region and then unfolding gives "the pattern plus its mirror image". The squaring rule this satisfies holds for anything that undoes itself, so it says nothing particular about the cone. What is particular to the records is three things. The mirror exists. At an even split the two-point return looks the same in the mirror. And counting surface places as half places is exactly what makes unfolding the transpose of folding.

**E7a (proved and checked).** Square patterns p(i, j); η is the swap; F folds onto j ≤ i, (Fp)(i, j) = p(i, j) + p(j, i); the outside carries weight 1/2 on surface places; U = FᵀW.
- *UF = 1 + η and FU = 2.* Both need the half-place weight. With the plain transpose, FᵀF = 1 + η + 2P_surface and FFᵀ = 2 + 2P_surface exactly, so both identities fail. E7-a2 checks this for n = 1, 2, 3, 5, 8.
- *N = (1 + η)/√2 gives NN = 1 + η, ηN = Nη = N, ηη = 1.* This holds for **any** operation η that undoes itself, on any space. E7-g checks eight random involutions on spaces of size 2 to 16, half of them not permutations. So the fusion-rule identity carries no information about the cone.
- *Ising fusion ring.* {1, η, N} represents the three-element Ising fusion ring (E7-b). N is singular, and its kernel is the mirror-odd patterns (E7-NEG). There is no associator, braiding or field theory here.

**What is particular to the records.** The mirror exists (approved text, W-103 item 4, which says "This gives the inside no meaning"). At an even split, the records' two-point return to place (i, j), (S_i + S_j)/2 ("one profile used twice", C-072 item 5), is mirror-even, so N·return = √2·return. The even-split landing does not see mirror-odd patterns at all (E7-c). That is a related blindness. W-103 states a narrower one: the landing cannot see one number, hidden information.

**E7c. The scattering encoding (proved and checked).** For a lossless layer:
- The flux-normalised S is unitary (E7-d).
- The outside sees multiplication by r, with |r| < 1 whenever anything is transmitted.
- Stacked reflections are not a function of the parts: a slab's R runs from 2.5e-5 to 0.105 as the gap varies, against 0.0276 for each layer alone (E7s-NEG).
- Transfer matrices compose and are invertible (E7-e).
- One reflected share is many-to-one (E7-f).
- Whether the full complex r over all wave numbers fixes the layer (1D inverse scattering) is not checked.

**E7d. "The exterior field is a non-invertible projection of interior factspace": not supported by either encoding.**
- In the fold encoding the sentence is not a statement about the interior at all. There the "interior" is the mirror image of the exterior, and the approved text says the mirror gives the inside no meaning. The earlier label "true by construction" is withdrawn, because it gave the inside content by way of the mirror.
- In the scattering encoding the result is only that one reflected share at one wave number does not determine the layer.
- Neither reading is derived from Will's sentences. W-100's cast and the energy sentence do not imply it.

## Part B: fixtures

### Fixture 1a: the records' two-heading amount walk across a graded change of turning chance

*Picture.* Amounts are spread over a line. They move by spreading with memory, wave-like for a few steps and like heat afterwards. The cone's surface is only where the turning chance changes, and nothing lands or replies. A pulse heads toward the change. After a long time a fixed share of it is found back on the side it came from. That share depends only on how often things turn on each side, not on the thickness of the change.

**Continuum and lattice coefficient (proved).** ∂_t ρ + ∂_x j = 0 and ∂_t j + ∂_x ρ = −2a j. At late times this is ∂_t ρ = ∂_x(D ∂_x ρ), with the exact lattice D = (1 − a)/(2a) per step (A0 is exact).

**Theorem (continuum, proved).** For a thin change, with density and flux continuous across it, the point-source similarity solution gives a late outside share of √De/(√De + √Di). The gap: that the density is continuous at a sharp change in the walk is taken from the settled uniform state, not derived. That every start converges is checked, not proved.

**Checks.**
- A3 now runs to t = 160000 on a line of 16001 places and extrapolates in t^(−1/2), t^(−1) and t^(−3/2). It hits the prediction to 2.3e-4 over three pairs of turning chances and three thicknesses, at tolerance 3e-4 (was 3e-3).
- A4: the approach goes like t^(−1/2).
- A2: in a closed box the share is the place fraction.
- A5-NEG: the late share does not depend on thickness (spread 2.3e-4).

So, in plain words: over long times the records' amount walk spreads like heat. Its long-run returned share does not depend on the thickness of the change, unlike a wave's.

### Fixture 1b: the turning-angle walk that keeps the sum of squares

Here "rotation" means the walk's own step, a turn of its two components by an angle. It is not a turning of the cone.

*Picture.* One two-component field is spread over the line and moves like a wave. The surface is where the turning angle (a mass) changes. It reflects and transmits, and nothing is absorbed.

**Proved.** The dispersion is cos ω = cos θ cos k (B1). The continuum is a Dirac equation, under which f = u + v obeys f'' + (ω² − m² + m')f = 0 and g = u − v obeys g'' + (ω² − m² − m')g = 0 (B2). So the walk reflects like ψ'' + (ω² − W)ψ = 0 with W = m² − m'. Choosing m by the Riccati equation m' = m² − V, with V logistic, gives the Epstein share exactly (B3).

**The brief's claim is false (B4-NEG).** Its claim was that the amplitude obeys ψ'' + (ω² − m²)ψ = 0, so that m² logistic gives Epstein. At L = 0.5 that choice gives 0.0372 against Epstein's 0.0094. At a sharp step it gives (ω−k)/(ω+k) where the wave equation gives the square.

**Checks.** B6: the corrected angle converges to Epstein at order 2.00. B7: the naive angle converges at order 2.00 (now asserted) to the Dirac value, not to Epstein. B5: the sum of squares is kept to 2e-13.

### Fixture 1c: the meridian square, surface line r = D

*Picture.* As in 1a (amounts) and 1b (a wave field), set out in one flat slice through the centre line. The surface is where the medium changes, and nothing lands or replies.
- **Flat slice** (C1f, C3): the uniform density is settled. The share outside is the same wherever along the surface a packet arrives (spread 2e-16), until it is near A, where the walls are reached.
- **Round the axis** (C1r, C2-NEG, C4): a turn-round rule, my construction, keeps the ring-weighted uniform state settled. Without it the state is not settled. Round the axis the share depends on where the packet arrives.
- **The staircase walk that keeps the sum of squares, flat slice** (C5, C6): its share is the same at two arrival places. It equals the 1D walk only at zero transverse momentum.
- **Round the axis, a walk that keeps the sum of squares: open (C7).**

### Fixture 2a: the step relaxes to the logistic shape when its two levels are held at the ends

*Picture.* One structure field moves downhill in its own energy. The cone is the denser region of that field.

**Statement.** Given the two levels at the ends (Dirichlet ends 0 and φ0), a rough start relaxes downhill to the logistic step, with width L = (2/φ0)√(2s/b) set by the field's own constants, in one dimension. That the ends hold the two levels is imposed. Only the step's shape, width and position form freely.
- **Not shown:** a boundary forming without imposed ends, or in two or three dimensions. In two or more dimensions there is a known obstacle for still fields, the one Track 3a cites.
- The heading of this fixture once echoed Will's words of 2026-11-14 about boundaries that form naturally. The result does not reach them.

**Check.** F1: the fitted width agrees to 4e-5, the shape is logistic to 4e-6, and the energy never rises. F2: second order in dx.

### Fixture 2b: a wave meets the relaxed step

*Picture.* One wave field in a medium whose density is the fixed structure field. The cone is the dense part, and it reflects and transmits.

(1 + χφ)ψ_tt = ψ_xx is exactly Epstein's form, with k_out = ω and k_in = ω√(1 + χφ0). W1: the discrete energy is kept to 8e-15. W2: second order to the band-averaged Epstein value. W3: on the relaxed step, 0.027538 against 0.027536.

### Fixture 2c: the energy sentence as a closed loop

**What the picture is (read first).** One wave field moves through a medium whose density is a second field. That second field relaxes slowly, and its height is driven by absorbed work. The cone is the dense part of that medium. It reflects, and it absorbs through damping where the structure is. A declared source outside answers what it hears.

This is a composite. It combines two of the brief's cone pictures, "the cone as a denser region of one field" and "the cone reflects and absorbs", and adds an answering source. Will's "two fields meeting at the surface" (2026-11-11) are the inside and the outside of the cone. Here the two fields are a structure field and a wave, both present on both sides, with the wave running through the surface. **This is not the two-field picture his statement asks about.**

**What "absorbs" means here.** In the main loop only the damped part A, inside [−20, 15], feeds the structure. What crosses x = 15 (T) leaves through the sponge and feeds nothing. At φ0 = 5, R = 0.0066, T = 0.209 and A = 0.784, so about a fifth of what is not reflected (21%) passes through. The share is 32% at φ0 = 3 and 15% at φ0 = 7. **This departs from the energy sentence**, which allows no third outcome. The variant Loop-9, in which everything not reflected feeds the structure (the sponge counted as interior), is the reading that matches the sentence.

**Model (every element a candidate unless from the brief).**
- *Wave:* (1 + χφ)ψ_tt + γφψ_t = ψ_xx.
- *Structure:* the 2a kink used adiabatically, φ = φ0(t)/(1 + e^(−2x/L(φ0))).
- *Closure:* dφ0/dt = ηP_feed − μ(φ0 − φ_b), with P_feed the absorbed power filtered over 20 time units.
- *Source:* an exact incoming boundary. The answer law is I = I0 + y/(1 + y/S), with y = g × the filtered reflected power heard.
- *Parameters:* ω = 1, χ = 1, s = 1, b = 0.5, γ = 0.05, φ_b = 2, c = ηI0/μ = 2.5, I0 = 1, S = 2.5, μ = 1/200, dx = dt = 0.04; the measured system is [−20, 15].
- *How these values were chosen:* the first results file does not say, and I do not know. **They are one illustrative parameter set.**

**Energy identity (proved; Loop-1, Loop-1e, Loop-1w).** Multiply the scheme by the centred velocity and sum. This gives (E^{n+1/2} − E^{n−1/2})/dt = S_in − S_out − ΣGv²dx, with both energies taken in the current medium. It holds to 3e-13 per step on the frozen medium, and now also to 6e-13 per step on the evolving medium (Loop-1e). When the medium changes between steps, the restructuring work Σ(ρ^{n+1} − ρ^n)/2·((ψ^{n+1} − ψ^n)/dt)²dx is booked separately. Telescoped over a window, the change in stored energy minus that work equals the mean of flux in − flux out − absorbed, to 9e-15, on all 57 evolving windows (Loop-1w). The work itself is up to 6.5e-3 of the incident power, so leaving it out is caught.

**Frozen structure (Loop-2).** The time-domain shares converge to the frequency-domain shares. The budget closes at 1.6e-3, 4.0e-4 and 1.0e-4 at dx = 0.08, 0.04 and 0.02.

**Fixed drive (Loop-3, Loop-4, Loop-5).**
- *Bound (proved, reduced one-variable model):* any steady state has φ0 ∈ [φ_b, φ_b + c], since 0 ≤ A ≤ 1.
- *Uniqueness (checked, not proved):* c·A − (φ0 − φ_b) is decreasing on a 121-point grid, because c times the largest difference quotient of A is 0.29 < 1. That bounds nothing between grid points, so uniqueness is checked, not proved. There is one root, φ0* = 3.8404.
- *Full simulation:* from φ0 = 2 and from 9 the runs settle to 3.8413 and 3.8415. As structure builds, the layer thins and R rises.
- *Budget:* the window-averaged budget closes to 4.8e-4 at dx = 0.04 (tolerance now 2e-3). The reviewer's run at dx = 0.08 gave 1.8e-3, consistent with second order. It is a window average over 100 to 200 time units, not a check at every time.

**Closed loop with a saturating answer (Loop-6, 6b, 6c, 6d, 7).**
- *Stability rule (proved for the one-variable reduced model):* a steady state is stable exactly where the steady-state gain g(φ0) rises. The rule assumes one variable. It ignores the filtered heard power, a second variable with time constant 20.
- *Folds:* 70.58 (at φ0 4.60) and 51.22 (at φ0 6.78). A second computation, with no sponge, the outgoing wave imposed at x = 40 and the folds found by bounded optimisation, gives 70.582 and 51.221 (Loop-6c, tolerance 1e-3). The reviewer's own solver gives the same.
- *Full simulation:* at g = 60 the two starts end at 4.2052 and 7.8450, against the reduced branches 4.2004 and 7.8072 (Loop-6b). The sweep at 1200 time units per value shows two states from g = 45 to 80. The jumps arrive late, as expected near a fold (Loop-6). The sweep budget is 4.9e-4 (Loop-7).
- *The window (disclosed, Loop-6d and the reviewer's numbers).*
  - Saturation level of the answer: with S = 1.0 or 1.5 there is no fold and one state at every gain. S = 1.6 gives folds at 79.1 and 78.9, S = 1.8 at 75.9 and 71.8, S = 2.0 at 73.8 and 65.0, S = 3.5 at 67.6 and 34.6, S = 5 at 65.6 and 22.9. So, with the other constants as chosen, two states exist for S above a threshold between 1.5 and 1.6 (the recheck's bisection puts it near 1.57).
  - The damping constant moves the folds: γ = 0.03 gives 202.0 and 105.2, γ = 0.08 gives 41.7 and 37.1.
  - Where the measured system ends, a bookkeeping choice, moves them too: an end at x = 10 gives 149.8 and 85.1, at x = 20 49.9 and 41.4. (Coarse grid, spacing 0.1 in φ0; the reviewer's own values agree to within 0.2 in gain.)
  - The reported jump gains also depend on the sweep rate. At 3600 time units per value the jumps bracket the folds, at 1200 they arrive at 90 and 40, and at 600 the up-jump does not complete (the reviewer's runs).
  - **The two printed fold gains have no meaning outside this parameter set.**

**Unsaturated answer (Loop-8, conditional).** In the reduced model, on φ0 from 2 to 30, the steady-state gain rises to one maximum (61.58 at φ0 = 4.50 on a grid of spacing 0.5 (the recheck's finer grid gives about 61.66 at 4.45)) and then only falls. So no second bounded state exists there, and above the maximum the source runs away. Beyond 30 this is not checked.

**Loop-9: the variant in which everything not reflected feeds the structure.** It uses the same model with P_feed = absorbed + what crosses x = 15. The sponge counts as interior.
- *Fixed drive (Loop-9a).* There is one steady state (bound proved as above, with 1 − R in place of A; uniqueness checked on the grid). The reduced model gives φ0* = 4.4906. The full simulation from 2 and from 9 settles to 4.4893.
- *Saturating answer (Loop-9b).* There are still two folds and two stable states. But the window is narrow and at lower gain: from 33.48 to 34.69 (second computation), against 51.22 to 70.58 in the main loop.
- *Full simulation inside the window, at g = 34.09 (Loop-9c).* After 9000 time units the two starts are at 5.5012 and 7.5513; in a recheck run three times longer they settle at 5.518 and 7.552. These are two distinct states, one on each side of the reduced model's unstable middle rest (6.293). Their offsets from the reduced stable branches (5.447 and 7.427) are 1.0% and 1.7% at 9000 units, and about 1.3% and 1.7% once settled, against under 0.5% in the main loop. **A first version of this check asked for 1.5% and failed.** The check kept is the claim the evidence supports.
- *Unsaturated (Loop-9d).* There is still no second bounded state on φ0 from 2 to 30. The maximum gain on a grid of spacing 0.5 is 28.62, at φ0 = 5.50 (the recheck's finer grid gives about 28.82 at 5.35).
- **Whether the conclusions change.** Qualitatively they do not: one state at fixed drive, two states only with a saturating answer, none without one. The numbers change a lot. The two-state window shrinks from a width of about 19 in gain to about 1.2, and it moves down.

## What this does not establish

- That the surface is a graded wave layer, a double-well kink, or any medium, walk, closure or answer law here. These are candidates and instruments. Will's 2026-11-14 picture of a quasi boundary that forms by itself is his statement, not a ruling, and nothing here is built from it.
- That "absorbs" in the energy sentence means everything not reflected, or only the damped part. That is Will's point of meaning. Part A and Loop-9 use the first reading, and Part B's main loop the second.
- That a boundary forms by itself without held ends, or in two or three dimensions.
- The Gamma-function derivation (the reviewer's; only its formula is checked here), 1D inverse scattering, and the round-the-axis norm walk.
- Uniqueness at fixed drive in Part B as a proof (it is checked on a grid). The stability of the closed loop beyond the one-variable rule and the sweeps shown. The unsaturated result beyond φ0 = 30.
- Any meaning for the two-state fold gains outside one illustrative parameter set.
- Any field-theory content of the fold algebra, and any statement about the cone's inside.
- Anything empirical. There is no empirical support here.

## Hypotheses and tests for anything proposed

Each test below applies to a physical wave system read as a cone. **None of them names an observable that an application of Obelisk declares.** They are tests of the candidate models, not of the theory.

- **The graded layer (Part A, E1).** *Hypothesis:* the surface's reflected share follows the Epstein law in contrast and thickness. *Test:* vary the thickness at fixed contrast. R must fall like e^(−2πLk_out), and a power-law fall rejects the smooth single-layer form.
- **The double-well closure (E4b).** *Hypothesis:* the inside's structure is a field with a double-well energy whose height sets the wave's contrast linearly. *Test:* measure thickness and contrast independently. The closure is rejected if R rises while the thickness grows, or if L·φ0 is not constant.
- **The candidate store law (E5).** *Hypothesis:* under steady light the stored structure grows like I^(2p/(2p+1)). *Test:* the log-log slope of rest level against light stays below 1 and does not flatten to 0. A plateau rejects the closure.
- **Route (b) (E6b).** *Hypothesis:* the inside's wave number rises with stored energy in a threshold-like way, starting below the outside's. *Test:* under a slowly swept steady light, the absorbed share jumps up at a higher light level than the one at which it jumps down. Any lasting two-state behaviour under steady light needs dR/dE < −(1 − R)/E somewhere, or equality on an interval. Hysteresis with R rising in E and a fixed drive refutes this model class.
- **Route (a) (E6a).** *Test:* with the outside's answer cut (the drive fixed), the two-state behaviour must vanish when R rises with E. Hysteresis that survives cutting the loop rejects route (a) as its cause.
- **Part B closure.** dφ0/dt = ηP_feed − μ(φ0 − φ_b), with P_feed = A (main) or 1 − R (Loop-9). *Hypothesis:* the structure level rises in proportion to the fed power and relaxes linearly. *Test:* regress the rate of change of the level on the fed power and the level; the fit should be linear with no cross terms. Measuring T and A separately decides between the two feeds: under the main feed, the transmitted power does not change the level.
- **Absorption γφ.** *Test:* at fixed frequency, the absorbed fraction against the structure level follows the frequency-domain solve.
- **The answer law with saturation S.** *Test:* an open-loop measurement of output against heard input shows saturation. Without it the prediction is a runaway threshold, not two states. With it, two states are predicted only above a saturation level, about 1.57 at these constants (between the grid's 1.5, with none, and 1.6, with two; recheck bisection; Loop-6d).
- **The round-the-axis turn-round rule (C1r).** *Test:* from any start, the long-run outside share equals the ring-weighted fraction.
- **Plain quantities outside any model:**
  - the corrected turning angle m' = m² − V (a construction);
  - E7a, the fold algebra;
  - E6f, the number 10.047;
  - R_amount(t), the shares and the band averages.

## Review log

Sources of findings:
- **A**, the arithmetic review of Part A (`reviews/t2a_review.md`);
- **B**, the arithmetic review of Part B (`reviews/t2b_review.md`);
- **P**, the premise review, group B, its items on T2a and T2b (`reviews/premise_B_review.md`);
- **O**, the orchestrating session's directives.

| finding | severity | how it was handled; check that now covers it |
|---|---|---|
| A-F1 / O: route (a) with the wave closure mixes pictures | major | Accepted. Route (a) is kept only in the records' amounts picture (E6-e, g, h). The wave-closure number is now E6f, a plain number outside any model, labelled so in E6-f. |
| A-F2 / O: the factor two is not the even split | minor | Accepted and verified. I read the Lean definitions (vol, area, tri, hearing, `surf_hearing_one`, `dens_one_sharp`) and reproduced the ratio 1/2 at every split in exact Fractions. Stated in E6a2. New check E6-e2. A whole place gives 1 + 2√(λ/κ). |
| A-F3 / O: complex-k_in closed form | minor | Accepted with the standing "checked". The reviewer's Gamma formula agrees with my integration to 1e-11. New check E3-c. Not rederived. |
| A-F4: E1 derivable | minor | Partly accepted. The reduction of the Gamma amplitude to sinh² for real k is proved here (E1). The amplitude itself is checked, not rederived, so E1 stays "checked". |
| A-F5: strict "<" not necessary | minor | Accepted. Wording corrected to "< somewhere, or equality on a whole interval". New check E6-a2 (exact). |
| A-F6: tolerances (exponents, interface constant, hysteresis sweep, asymptote prefactor; E4-g cannot fail) | minor | Accepted. E5-d is now fitted at I up to 1e60 with a cancellation-free 1 − R, tolerance 1e-4, and covers p = 2. E4-d now uses quadrature at 1e-10 and Richardson at 1e-4. E6-NEG is lag-corrected at 1e-4. E5-e now has the crude prefactor at 1e-4 at I = 1e60. E4-g is relabelled as a consequence, not an independent check. Planted errors below. |
| A-F7: "I^(6/7)" too broad | minor | Accepted. "The interface energy grows like I^(6/7); for E ∝ φ0^p like I^(2p/(2p+1))". E5-d covers p = 3, 2, 1. |
| A-F8: route (a) qualifications | minor | Accepted. Least gain 1 + 2√(λ/κ) with share = store. A closed loop only with a background share (E6a). |
| A-F9 / O: which identities need the half weight | minor | Accepted. UF = 1 + η and FU = 2 need it, and without it both fail (new E7-a2, exact defects). NN = 1 + η holds for any involution (new E7-g). |
| A-F10: parameters unstated; κ used twice | minor | Accepted. Parameters stated. The gradient coefficient is now s, and κ is only the uptake. |
| A mutation table M9 | none | Expected to pass (a refutation passes for any inexact formula). No change. |
| B-1: fold gains live in a parameter window, selection undisclosed | major | Accepted. Loop-6d computes the S window. The γ and edge dependence is computed and printed. Values disclosed as one illustrative set; how they were chosen is not known. |
| B-2: fold numbers unverified | major | Accepted. New check Loop-6c: a second computation (no sponge, outgoing at x = 40, bounded optimisation), tolerance 1e-3. |
| B-3: L3 "proved" rests on a grid; one-variable stability rule | minor–major | Accepted. Loop-3 is relabelled "bound proved; uniqueness checked on a grid". The one-variable assumption is stated with the stability rule. |
| B-4: evolving-medium identity unchecked; Wpar barely tested | minor | Accepted. Loop-1e runs the per-step identity on evolving runs (6e-13). Loop-1w adds the exact window identity with Wpar (9e-15) over 57 windows. Loop-5 and Loop-7 are tightened to 2e-3. |
| B-5 / P-14: headline "no second bounded state" unconditional | minor | Accepted. "In the reduced model, for φ0 from 2 to 30". |
| B-6: "closes at all times" | minor | Accepted. "Window-averaged", with both spacings cited. |
| B-7: A3 tolerance loose | minor | Accepted. Longer runs (t to 160000, 16001 places), a four-term fit, tolerance 3e-4 (observed 2.3e-4). A5 is tightened to 5e-4. |
| B-8: B7 order not asserted | minor | Accepted. B7 now asserts 1.6 < order < 2.6 (observed 2.01). |
| B-9 / P-2: 2b and 2c name two cone pictures in one model | minor (B), major (P) | Accepted. 2c is described as one wave in a medium whose density is a second, relaxing field, with the cone as the dense part and a declared answering source. It is named as a composite of two of the brief's pictures, and the claim that it is the two-field picture of Will's statement is removed. |
| B-10: shortened quotation | minor | Accepted. The energy sentence is quoted in full. |
| B-11 / P-9: "the boundary forms itself" | minor (B), major (P) | Accepted. "Given the two levels at the ends, the step relaxes downhill to the logistic shape, with a width set by the field's own constants (one dimension)". Formation without held ends, or in 2D or 3D, is not shown. |
| B mutation 7 (L7 not caught, L5 narrowly) | — | Now caught by Loop-1w, Loop-5 and Loop-7 (below). |
| P-3 / O: "absorbs" departs from W-095 in Part B | major | Accepted. Stated at the top and in 2c: about a fifth (21% at φ0 = 5) passes through and feeds nothing. Variant Loop-9 done: the conclusions are qualitatively unchanged, but the two-state window shrinks to 33.48–34.69. The meaning of "absorbs" is stated beside the sentence in each part. |
| P-5 / O: E7d "true by construction" | major | Accepted. Now "not supported by either encoding", with the reasons in E7d. |
| P-6 / O: "not picked by hand" | major | Accepted. "One candidate closure built from a double-well energy", with the four choices listed. |
| P-7 / O: claim ids L1–L8 | major | Accepted. Renamed Loop-1 to Loop-9 in the document and in the script output. |
| P-10: Epstein proved by "the other agent" | minor | Accepted. PB-E1 reads "checked (independent ODE solve; not proved in this run)". |
| P-11: κ/2 versus 2κ | minor | Accepted as a matter of wording. Both directions are now stated unambiguously in E6a2. The original sentence meant "the approved bound is ours with κ → κ/2". |
| P-12: E5's law chosen in passing | minor | Accepted. "Under the candidate store law (an agent's choice)", with the picture stated. |
| P-13: route (a) mixed in the first paragraph | minor | Accepted. Route (a) is now only in the amounts picture, and the plain-words section says so. |
| P-15: "the amount walk is not a wave" | minor | Accepted. Reworded at the end of Fixture 1a. |
| P-19: "W-095 reads ..." | minor | Accepted. "Will's statement of 2026-11-11, entered into the approved text by W-095" (its verbatim field is "yes add it"). |
| P-20: one field versus two; "the same blindness" | minor | Accepted. "One field whose character changes across the surface (Will asked about two fields)". "A related blindness", with W-103's narrower one stated. |
| P-21: lead-ins full of symbols | minor | Accepted. The plain-words section has no symbols, and each result opens with a plain picture. |
| P-22: tests name nothing the theory observes | minor | Accepted. Stated at the head of the hypotheses section. |
| P-23: "rotation" means two things | minor | Accepted. 1b is called the turning-angle walk, with a note. The script's labels still say "rotation walk". |
| O: tighten the surviving planted errors | — | Done. All five Part A survivors and all three Part B survivors now fail (table below). |
| O: Part B two states, disclose parameter window and choice | — | Done (Loop-6d; 2c's model paragraph). |

**Planted errors now caught.** Each was planted in a scratch copy under `OUT/work/final/track2/mutants/` and run (`OUT/work/final/track2/plant.py`).

| planted error (reviewer's number) | before | now |
|---|---|---|
| A-M3: interface-energy constant 1/6 → 1/5.97 | not caught | fails E4-d (52/53, exit 1) |
| A-M4: claimed exponent 6/7 → 0.86 | not caught | fails E5-d (52/53, exit 1) |
| A-M8: claimed exponent 2/3 → 0.669 | not caught | fails E5-d (52/53, exit 1) |
| A-M10: planted ±0.9% hysteresis in the sweep | not caught | fails E6-NEG (52/53, exit 1) |
| A-M11: crude asymptote prefactor 4 → 4.4 | not caught | fails E5-e (52/53, exit 1) |
| extra: surface place as a whole place in E6-e2 | — | fails E6-e2 (52/53, exit 1) |
| B-M7: restructuring work dropped from the budget | L7 not caught, L5 narrowly | fails Loop-5, Loop-7 and Loop-1w (41/44, exit 1) |
| B-M10: A3 prediction + 0.002 | A3 not caught (A4 caught) | fails A3 and A4 (42/44, exit 1) |
| B-M11: reported fold gains × 1.08 and × 0.9 | not caught (36/36) | fails Loop-6c (43/44, exit 1) |

## Sources read

- `OUT/work/t2a/T2A_RESULTS.md`, `OUT/work/t2a/t2a_verify.py`, `OUT/work/t2b/T2B_RESULTS.md`, `OUT/work/t2b/t2b_verify.py` (in full).
- `FIN/reviews/t2a_review.md`, `FIN/reviews/t2b_review.md` (in full); `FIN/reviews/premise_B_review.md` (in full, using its items on T2a and T2b).
- `OUT/checks/t2a_independent.py`; `t2a_make_mutants.py`; `t2b_loop_robust.py` and its outputs a to e; `t2b_independent.out`; the diffs of `t2b_mutant_7`, `_10` and `_11` against the original.
- `REPO/theory/CURRENT-POSITION.md` lines 255 to 300 (the surface conjecture, W-095, W-097 to W-100; the proved items 1 to 6, W-103); `REPO/theory/APPROVALS.jsonl` rows W-095 to W-104 (key, topic, verbatim).
- `REPO/theory/proofs/lean/Obelisk/ReplyConservation.lean` lines 60 to 95 and 880 to 960 (`surf_hearing_one`, `dens_one_sharp`, `dens_lit_half`, `surf_hearing_rim`); `RoundTheAxis.lean` lines 141 to 148 and 541 to 545 (`vol`, `area`, `volP`, `wA`); `ConeSwitch.lean` line 79 (`tri`); `InteriorStore.lean` line 146 (`plainRest`).
- The originals' own source lists (C-044, C-045, C-049, C-052, C-072, C-080, C-083; FieldWave, WaveOnLattice, MediumWalk, C-042, C-048, C-053) were not reread for this revision. Their citations are carried over.

## Recheck log

After the review log above was written, a fresh reviewer rechecked only what had changed since the first reviews (report: `reviews/recheck_track2.md`). Its verdict: sound in substance, residual fixes needed. The orchestrating session applied the residual fixes below on 2026-11-14 and re-ran the script. These last edits were not themselves independently reviewed.

| # | severity | where | what the recheck found | what was done |
|---|---|---|---|---|
| 1 | major | 02_COUPLED_CONE_INTERFACE.md, In plain words, What holds (paragraph 2) and What failed (t… | The lead says one resting state 'always' and 'exactly one' under a steady light. The E5 theorem needs reflection that does not fall as the inside fills, and route (b) (E6b), named in the same section, has the same store law, a st… | applied as proposed |
| 2 | minor | 02_COUPLED_CONE_INTERFACE.md, In plain words, What holds (paragraph 2) | 'The two fixtures' then lists three simulations. The amount walk does not confirm the wave share: A5-NEG shows its share does not depend on thickness. | applied as proposed |
| 3 | minor | 02_COUPLED_CONE_INTERFACE.md, Fixture 2c window bullet, and Hypotheses (answer law); scri… | The saturation threshold for two states is about 1.57, not 'about 2' or 'at least 2'. | applied; the script's grid now includes S = 1.6 and 1.8, both with two folds, so the text says the threshold lies between 1.5 and 1.6 |
| 4 | minor | 02_COUPLED_CONE_INTERFACE.md, In plain words, What is open | It calls the main loop's two-state region a 'narrow window of chosen constants'. Two folds persist across every change tried (S >= 1.57, damping 0.03 to 0.08, end 10 to 20); only the variant's gain range is narrow. | applied as proposed |
| 5 | minor | 02_COUPLED_CONE_INTERFACE.md, Loop-8 and Loop-9d paragraphs | The unsaturated maxima are grid values on spacing 0.5, presented as the maximum. | applied, with the finer-grid values attributed to the recheck (they were not recomputed here) |
| 6 | minor | 02_COUPLED_CONE_INTERFACE.md, Loop-9c bullet | The lower state was not settled at 9000 time units. | applied as proposed |
| 7 | minor | track2_partB_fixtures.py lines 645, 676, 698, 707 (W3) and the pasted output | The P-9/B-11 'self-formed' wording survives in the script labels and in the pasted output. | applied: labels changed and the output re-pasted |
| 8 | minor | 02_COUPLED_CONE_INTERFACE.md, In plain words, What failed (fold bullet) | 'Fails' overstates. In the wave reading the weak statement holds (one share is many-to-one, E7-f), and the table says 'not supported'. | applied as proposed |
| 9 | minor | track2_partB_fixtures.py, check Loop-9b | Loop-9b prints the variant's window (33.48 to 34.69, 'narrow') but asserts neither number nor the narrowness; planted error 4 passed Loop-9b. | applied: Loop-9b now pins the window (33.48 to 34.69), that it is under a tenth of the main loop's width, and the agreement of the grid folds with the second computation |
| 10 | minor | 02_COUPLED_CONE_INTERFACE.md, second paragraph of the opening notes | Wrong claim id: the two-point landing is claim E7b (check E7-c); E7c is the scattering encoding. | applied as proposed |

Every error the recheck planted failed a check (6 of 6).

## Script output

Final run: `cd /tmp && /Users/will/Developer/obelisk/package/.venv/bin/python -B /tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/track2_verify.py`, exit code 0.

Re-run by the orchestrating session after the recheck fixes (2026-11-14), from `/tmp`: exit code 0. The output below is that run; any run line above it is the finaliser's earlier run.

```
===== Track 2, Part A: track2_partA_analysis.py =====
T2a: graded layer, reflection, feedback, fold algebra
[E1-a] Epstein R formula vs independent integration on 48 (k_in,k_out,L) cases: PASS (max |R_num-R_formula|=8.05e-12, max rel (R>1e-6)=2.13e-10, tol abs 1e-8 rel 1e-6)
[E1-b] T = 1 - R (flux constancy) on the same grid: PASS (max |R+T-1|=4.83e-11, tol=1e-8)
[E1-c] integration error falls under refinement (rtol 1e-5,1e-7,1e-9,1e-11): PASS (errors=1.2e-06,4.2e-09,8.5e-12,1.3e-15)
[E1-d] result independent of the truncation of the layer's tails (X vs 1.5X): PASS (|dR|=2.8e-14, tol=1e-9)
[E1-e] sharp-step limit L->0: formula and integration at L=1e-3 approach ((ki-ko)/(ki+ko))^2: PASS (formula@L=1e-6 err=4.7e-12; numeric@L=1e-3 err=1.5e-06, tol 1e-10 / 1e-5 (deviation is O((kL)^2)))
[E1-f] smooth limit L large: R -> 0 like exp(-2 pi L k_out) (exact asymptote of the formula): PASS (R(L=1,2,4,8)=1.71e-03,3.47e-06,1.22e-11,1.48e-22)
[E1-NEG] the convention sinh(pi L (..)) without the 1/2 matches the integration: CONFIRMED (R_num=0.043435, wrong-convention=0.005547, right=0.043435)
[E2-a] k_in>k_out: R rises with k_in (grid, 9 (k_out,L) pairs; log R, differences below rounding ignored): PASS (no difference below -1e-12|log R|; most strictly positive)
[E2-b] k_in<k_out: R strictly falls as k_in rises toward k_out (grid): PASS (all forward differences < 0)
[E2-c] R strictly falls with L at fixed k_in != k_out, both regimes (grid): PASS (all differences < 0)
[E2-d] R = 0 exactly at matched k_in = k_out; R -> 1 as k_in -> 0+; sup over k_in at fixed L is exp(-2 pi L k_out) < 1: PASS (R(1e-9)=0.9999999945, R(1e4)=1.2299e-02 vs 1.2299e-02)
[E2-e] lemma: x coth x strictly increasing on (0,inf); coth strictly decreasing: PASS (grid of 4000 points)
[E3-a] lossy slab: R + T + A = 1 with A = int Im(k^2)|psi|^2 / incident flux computed independently: PASS (max |R+T+A-1|=1.05e-11 over 4 cases, tol 1e-8)
[E3-b] loss throughout the interior: R + A + T_X = 1 at every cut X, T_X -> 0 as X grows, so A -> 1 - R: PASS (max|R+A+T_X-1|=9.0e-12, flux left at the cut T_X: 4.9e-05->1.8e-11,1.9e-10->6.2e-25,8.6e-09->7.5e-21; |dR| under refinement=2.0e-12)
[E3-NEG] the modulus formula sinh^2/sinh^2 continued naively to complex k_in is exact: CONFIRMED (deviations 4.3e-04,1.7e-03,1.0e-04 (refined integration); the |Gamma|^2 = pi/(y sinh pi y) step needs real y)
[E3-c] lossy interior (complex k_in, Im k_in > 0): the Gamma-function amplitude |r|^2 equals the integration; for real k it reduces to the sinh^2 ratio: PASS (rel dev 2.1e-12,1.6e-12,1.1e-11,1.1e-13 (R=0.03000,0.00749,0.05018,0.05604), tol 1e-7; real-k reduction max |diff|=6.7e-16 over 48 cases, tol 1e-12)
[E4-a] exact chain-rule formula for d log R/dE vs central differences (4 laws x 3 E): PASS (tol 1e-6 rel (O(h^2), h=1e-6))
[E4-NEG] dR/dE > 0 is a fact of wave physics; laws with negative sign: kin falls toward kout, L fixed:-; kin fixed, layer thickens:-; kin rises, layer thickens fast:-: CONFIRMED (signs at E=0.3,1,2 per law: [1, 1, 1, -1, -1, -1, -1, -1, -1, -1, -1, -1]; first law positive, the other three negative)
[E4-b] substitution: phi0/(1+exp(-2x/L)), L=(2/phi0)sqrt(2kappa/b), solves kappa phi'' = W'(phi): PASS (max rel residual=7.7e-16)
[E4b-NEG] the same profile with half that thickness also solves it: CONFIRMED (rel residual=3.00)
[E4-c] numerical energy minimisation reproduces the kink; error falls ~4x on halving the grid (2nd order): PASS (max err N=60:1.71e-03, N=120:4.23e-04, ratio=4.04)
[E4-d] interface energy per unit area int kappa phi'^2 = int (kappa/2)phi'^2 + W = sqrt(kappa b/2) phi0^3/6: quadrature of the exact kink (3 parameter sets) and the minimised discrete kink (Richardson): PASS (quadrature rel dev (two integrals) -4.4e-16/-4.4e-16, 0.0e+00/0.0e+00, 2.2e-16/2.2e-16, tol 1e-10; discrete N=60:1.126524, N=120:1.125375, Richardson 1.1249923 vs formula 1.1250000, tol 1e-4 rel)
[E4-e] closure: R strictly increasing in phi0 on [1e-3,1e6] (log R), R->0 at small phi0, R->1 at large phi0: PASS (log R(1e-3)=-6283.7, R(1)=0.0010, R(1e6)=0.99601)
[E4-f] closure interface is an Epstein layer: integration at phi0=2 equals closed form: PASS (R_num=0.0207422538, formula=0.0207422538)
[E4-g] sign of dR/dE the same for three increasing energies E=g(phi0) (interface ~phi0^3, quadratic, linear); a consequence of E4-e and g increasing (chain rule), recorded, not an independent check: PASS (dR/dE > 0 on the whole grid in each case)
[E5-a] fixed drive: runs from four starts converge to the one root E* of (1-R)I = lam E: PASS (E*=43.401271, finals=43.401271,43.401271,43.401271,43.401271)
[E5-b] no clamp needed: R < 1 along every run: PASS (max R on runs=0.285702)
[E5-c] E* strictly increasing in I (60 drives, 1e-2..1e4): PASS (E*(1e-2)=1.000e-02, E*(1e4)=5.560e+03)
[E5-d] large-I law: d log E*/d log I -> 2p/(2p+1) (p=3: 6/7, p=2: 4/5, p=1: 2/3) -- a compression, no ceiling; fitted at I = 1e20..1e60 with a cancellation-free 1-R: PASS (p=3: slopes 0.8572245,0.8571459,0.8571430,0.8571429; p=2: slopes 0.8000052,0.8000001,0.8000000,0.8000000; p=1: slopes 0.6666667,0.6666667,0.6666667,0.6666667; tol 1e-4 on the last slope; moderate-I slopes (p=3) 0.8924,0.8673,0.8599 above 6/7 and falling)
[E5-e] asymptote at the rest: 1-R / [4 k_in k_out/(k_in+k_out)^2] -> 1 (relative error ~1/phi0); 1-R / [4 k_out/sqrt(chi phi0)] -> 1 (error ~2k_out/k_in), the latter at I = 1e20, 1e40, 1e60: PASS (sharp ratios 1.00672369,1.00054092,1.00004003; crude ratios 0.99805403,0.99999729,1.00000000; tol 1e-4 on the last of each)
[E5-f] absorbed flux lam E* grows without bound (no ceiling): PASS (lam E* at I=1e2,1e5,1e8,1e11: 8.301e+01,4.340e+04,1.854e+07,7.287e+09)
[E6-NEG] hysteresis from reflection alone (R rising with E, fixed drive swept up and down): CONFIRMED (up and down branches differ only by the ramp lag: max rel gap=1.8e-02; after the first-order lag correction each branch matches the quasi-static rest to 1.8e-06 (up) / 1.8e-06 (down), tol 1e-4; up below E*, down above: True)
[E6-a] with R non-decreasing, F(E)=(1-R(E))I - lam E is strictly decreasing (unique rest): PASS (grid 5000 x 3 drives)
[E6-a2] the strict '<' in the necessary condition is not necessary: R = 1 - lam E/I0 on [1/2, 3/2] gives a whole interval of rests with dR/dE = -(1-R)/E exactly (Fractions): PASS ((1-R)I0 - lam E = 0 at all 11 points: True; dR/dE = -(1-R)/E at all 11: True)
[E6-b] route (b): exactly two folds of the resting curve; three rests between them: PASS (fold E=0.2258,0.6260; I_up=1.6444, I_down=0.7396; matched point E=1.0637)
[E6-c] route (b): at a drive between the folds, three rests; the positive feedback is R falling with E (dR/dE<0) at the middle one: PASS (rests E=0.1345,0.3483,1.1915; dR/dE there=-0.058,-1.859,0.005)
[E6-d] route (b): sweep up jumps at the upper fold, sweep down at the lower fold (hysteresis loop): PASS (jump up at I=1.6582 (fold 1.6444), jump down at I=0.7294 (fold 0.7396), ramp 4000/leg)
[E6-e] route (a), records' store (share = store): least gain with a lit state = 1 + 2 sqrt(lam/uptake): PASS (min=1.4472135955, formula=1.4472135955, at share 0.817256=1/(1+sqrt(lam/k)); lit rests just below/above: 0/2)
[E6-e2] the factor of two: on one band the store counts arrivals per unit of surface, and the one place is a surface place counted as a half place, so it hears 1/2 of the sending at EVERY split; uptake kappa/2 gives 1+2sqrt(2lam/kappa); a whole place would give 1+2sqrt(lam/kappa) (exact Fractions): PASS (hearing at p=0,1/3,1/2,1: 1/2,1/2,1/2,1/2; whole place: 1,1,1; lam/kappa=1/8: least gain 2 = 1+2sqrt(2lam/kappa) = 2; lam/kappa=1/18: least gain 5/3 = 1+2sqrt(2lam/kappa) = 5/3; lam/kappa=2/25: least gain 9/5 = 1+2sqrt(2lam/kappa) = 9/5; whole place, lam/kappa=1/4: 2)
[E6-f] PLAIN NUMBER OUTSIDE ANY MODEL (mixes the wave's reflected share into the records' amounts; not a route): least gain of the formula with R(E) from the closure, by minimisation and by root count: PASS (gamma_min=10.04716 at E=48.3219 (R=0.1380); lit rests below/above: 0/2)
[E6-g] route (a) sweeps, records' store: down-sweep stays lit to gamma_min then drops; up-sweep from near silence never lights: PASS (drop at gamma=1.4373 (gamma_min=1.4472); max sending on up-sweep=1.0e-06)
[E6-h] route (a) closed loop with background share 0.25: up-switch near 1/R_b = 4, down-switch near the fold: PASS (up at gamma=4.057 (1/R_b=4), down at gamma=1.4100 (fold 1.4305))
[E6a-NEG] route (a) multistability without hardening (constant share 0.4): CONFIRMED (one lit rest e=gamma-1/R at each gamma; root counts [1, 1, 1]; no second lit state, no fold)
[E7-a] fold algebra on the lattice: UF = 1+eta, FU = 2, N N = 1+eta, eta N = N eta = N, eta eta = 1, N singular: PASS (n=3: UF=1+eta True, FU=2 True, sqrt2-transpose form True, fusion True, spec(N): 6x sqrt2, 3x 0; n=5: UF=1+eta True, FU=2 True, sqrt2-transpose form True, fusion True, spec(N): 15x sqrt2, 10x 0; n=8: UF=1+eta True, FU=2 True, sqrt2-transpose form True, fusion True, spec(N): 36x sqrt2, 28x 0)
[E7-a2] without the half-place weight unfolding is not the transpose of folding: U F = 1+eta and F U = 2 fail (defects 2 P_surface exactly): PASS (n=1: both fail True, defects exact True; n=2: both fail True, defects exact True; n=3: both fail True, defects exact True; n=5: both fail True, defects exact True; n=8: both fail True, defects exact True)
[E7-g] N = (1+eta)/sqrt2 gives N N = 1+eta, eta N = N eta = N for ANY involution eta (8 random involutions on spaces of size 2..16, half of them not permutations): no information about the cone: PASS (max scaled residual 6.5e-16, tol 1e-10)
[E7-b] {1, eta, N} is a representation of the Ising fusion ring (all 9 products); characters (1,sqrt2) on mirror-even, (-1,0) on mirror-odd; (1,-sqrt2) absent: PASS (min eigenvalue of N=0.0e+00)
[E7-c] two-point landing at an even split satisfies landing.eta = landing (blind to mirror-odd patterns); the even-split return (S_i+S_j)/2 is mirror-even, N ret = sqrt2 ret: PASS (|landing(odd)|=0.0e+00)
[E7-NEG] N has an inverse: CONFIRMED (rank N=10 of 16; kernel = mirror-odd patterns)
[E7-d] lossless layer: full scattering matrix (flux-normalised) is unitary; exterior-only map is multiplication by r with |r|<1: PASS (|S^H S - 1|=1.6e-11, |r|=0.166158, |t|^2=0.972391)
[E7s-NEG] stacked layers' reflection is a function of the two layers' reflections (as a composition law would need): CONFIRMED (single-layer R=0.02761; slab R ranges 2.51e-05..0.10456 as separation D varies over half a wavelength)
[E7-e] transfer matrices compose: M(stack) = M(layer2) M(layer1), det M1 = k_out/k_in (invertible): PASS (rel |M2M1-M12|=6.7e-09, det M1=0.50000000-0.00000000j vs 0.50000000)
[E7-f] reflected share is many-to-one: (k_in=2, L=0.5) and (k_in=3, L=L2) give the same R (by integration): PASS (L2=0.562131, R=0.02760858 vs 0.02760858)
runtime 7.6 s
SUMMARY Part A (T2a): 53/53 checks passed
===== Track 2, Part B: track2_partB_fixtures.py =====
== E: exact results under test (Epstein reflection; logistic kink)
    kin=2.0,kout=1.0,L=1.0: ODE 1.7098069890e-03 formula 1.7098069890e-03
    kin=0.6,kout=1.0,L=1.0: ODE 1.1955083577e-02 formula 1.1955083577e-02
    kin=1.5,kout=1.0,L=0.3: ODE 2.6164591111e-02 formula 2.6164591111e-02
    kin=3.0,kout=1.0,L=2.0: ODE 3.4873180332e-06 formula 3.4873180332e-06
    kin=1.2,kout=0.7,L=0.8: ODE 1.5429201839e-02 formula 1.5429201839e-02
[PB-E1] Epstein formula equals an independent ODE solve of psi''+k(x)^2 psi=0 (5 cases): PASS (max rel diff 8.13e-12, tol=1e-7 (ODE rtol 1e-12))
[PB-E2] phi0/(1+exp(-2x/L)), L=(2/phi0)sqrt(2kappa/b), solves kappa phi''=W'(phi); a 10% wrong L does not: PASS (residual 2.1e-08 (FD h^2 error, tol=1e-5); wrong-L residual 8.35e-03)
== 1a: two-heading amount walk across a graded change of turning chance
[A0] uniform medium: walk variance equals the exact persistent-walk variance t(1+l)/(1-l)-2l(1-l^t)/(1-l)^2, l=1-2a: PASS (num 2797.7777777778 exact 2797.7777777778)
[A1] total amount conserved by the graded walk (FieldWave total_walk): PASS (|total-1| 2.6e-14, tol=1e-12)
[A2] reflecting box of 61 places, exterior 30 places: late share on exterior side = 30/61 (even settled state): PASS (share 0.491803278689 vs 0.491803278689, tol=1e-9)
    a_ext=0.5, a_int=0.1, thickness=0.0: share(t=2500..160000)=[0.47576, 0.4116, 0.36498, 0.33155, 0.30776, 0.29087, 0.27891], extrapolated 0.24999, predicted 0.25000
    a_ext=0.5, a_int=0.1, thickness=10.0: share(t=2500..160000)=[0.46868, 0.40638, 0.3612, 0.32885, 0.30584, 0.28951, 0.27795], extrapolated 0.24999, predicted 0.25000
    a_ext=0.5, a_int=0.1, thickness=40.0: share(t=2500..160000)=[0.45777, 0.39825, 0.35516, 0.32444, 0.30265, 0.28723, 0.27633], extrapolated 0.25011, predicted 0.25000
    a_ext=0.2, a_int=0.6, thickness=0.0: share(t=2500..160000)=[0.74871, 0.73747, 0.72948, 0.72381, 0.7198, 0.71696, 0.71495], extrapolated 0.71010, predicted 0.71010
    a_ext=0.2, a_int=0.6, thickness=10.0: share(t=2500..160000)=[0.7418, 0.73239, 0.72581, 0.72119, 0.71794, 0.71564, 0.71402], extrapolated 0.71010, predicted 0.71010
    a_ext=0.2, a_int=0.6, thickness=40.0: share(t=2500..160000)=[0.72717, 0.71916, 0.71513, 0.7131, 0.712, 0.71137, 0.71097], extrapolated 0.71033, predicted 0.71010
    a_ext=0.05, a_int=0.4, thickness=0.0: share(t=2500..160000)=[0.78764, 0.7856, 0.78415, 0.78313, 0.78241, 0.78189, 0.78153], extrapolated 0.78065, predicted 0.78065
    a_ext=0.05, a_int=0.4, thickness=10.0: share(t=2500..160000)=[0.78432, 0.78323, 0.78247, 0.78193, 0.78156, 0.78129, 0.78111], extrapolated 0.78066, predicted 0.78065
    a_ext=0.05, a_int=0.4, thickness=40.0: share(t=2500..160000)=[0.77225, 0.77393, 0.77559, 0.77696, 0.778, 0.77876, 0.77931], extrapolated 0.78068, predicted 0.78065
[A3] late-time share on the exterior side -> sqrt(De)/(sqrt(De)+sqrt(Di)), D=(1-a)/(2a), 3 pairs x 3 thicknesses: PASS (max |extrapolated-predicted| 2.27e-04, tol=3e-4 (fit in t^-1/2, t^-1, t^-3/2 over t = 2500..160000))
[A4] order of approach: error ratio between t=10000 and t=40000 is ~2 (error ~ t^-1/2): PASS (ratios [1.991, 1.998, 1.999], expected 2)
[A5-NEG] 'the amount walk reflects like a wave, so its returned share depends on layer thickness' is false: late-time share is the same for thickness 0, 10, 40: CONFIRMED (max spread over thickness 2.27e-04; an Epstein-like wave share would change by orders of magnitude)
== 1b: norm-conserving two-component (Dirac) walk, turning = rotation by theta(x)
[B1] one-step dispersion of the rotation walk is cos(omega)=cos(theta)cos(k) (50 random theta,k; eigenphases): PASS (max diff 8.9e-16, tol=1e-12; so omega^2 = k^2 + theta^2 + O(h^4) at long wavelength)
[B2] continuum Dirac: f=u+v obeys f''+(omega^2-m^2+m')f=0 (residual on the ODE solution); without m' it does not: PASS (residual with m' 5.9e-07 (tol=1e-5, FD h^2), without m' 5.40e-01)
[B3] continuum Dirac with m from m'=m^2-V (V logistic) has reflected share = Epstein(k_in=sqrt(om^2-m_in^2),k_out=om,L), 3 freqs: PASS (max rel diff 7.3e-11, tol=1e-6)
[B4-NEG] 'm(x)^2 logistic gives the Epstein share' is false: continuum Dirac share differs from Epstein; at a sharp mass step Dirac gives (om-k)/(om+k), the wave equation gives its square: CONFIRMED (L=0.5: Dirac 0.03721 vs Epstein 0.00944; step: Dirac ODE 0.14590, (om-k)/(om+k)=0.14590, ((om-k)/(om+k))^2=0.02129)
    band-averaged predictions (packet width 15.0): Epstein 0.009937 (carrier value 0.009440); naive-mass Dirac 0.038376 (carrier value 0.037207)
    h=0.1: walk share (corrected theta) 0.009925, walk share (naive theta) 0.038339; norm drift 1.2e-13
    h=0.05: walk share (corrected theta) 0.009934, walk share (naive theta) 0.038366; norm drift 1.1e-13
    h=0.025: walk share (corrected theta) 0.009936, walk share (naive theta) 0.038373; norm drift 2.0e-13
[B5] rotation walk conserves the sum of squares to rounding (all runs); nothing reached the ends: PASS (max relative drift 2.0e-13, tol=1e-11)
[B6] walk with corrected theta: reflected share -> band-averaged Epstein, second order in h: PASS (errors ['1.23e-05', '3.07e-06', '7.67e-07'], observed orders 2.00,2.00; finest rel err 7.7e-05, tol=2e-3)
[B7] walk with naive theta (m^2 logistic): reflected share -> band-averaged continuum Dirac value, not Epstein, second order in h: PASS (errors ['3.68e-05', '9.18e-06', '2.29e-06'], orders 2.00,2.01; Dirac 0.03838 vs Epstein 0.00994)
== 1c: the meridian half-plane, surface line r = D between the regimes, steps along the two arms
[C1f] amount walk, flat slice: total conserved; uniform density (amount per cell prop. to 1) is a settled state; long run settles to exterior share 0.500000: PASS (|total-1| 1.2e-13; one-step change from uniform 1.1e-16; share at t=6e4 0.50000000 vs 0.50000000, tol=1e-6)
[C1r] amount walk, round the axis: total conserved; uniform density (amount per cell prop. to r) is a settled state; long run settles to exterior share 0.666562: PASS (|total-1| 9.5e-14; one-step change from uniform 1.8e-16; share at t=6e4 0.66656250 vs 0.66656250, tol=1e-6)
[C2-NEG] 'a walk that ignores the ring measure keeps the round-the-axis uniform density settled' is false: CONFIRMED (one-step change 2.532e-02)
    amount walk, share still outside at t=14 for starts (r,D) cells [(40, 34), (30, 24), (46, 40), (8, 2)]: flat [0.81428143, 0.81428143, 0.81428143, 0.8015935185], round the axis [0.824187, 0.827473, 0.8229, 0.855182]
[C3] flat slice: the share outside at t=14 is the same wherever along the surface the packet arrives (3 starts more than t1 cells from every wall of a 70x70 square); differs near A where the walls are reached: PASS (spread 2.2e-16, tol=1e-14; near-A start differs by 1.27e-02)
[C4] round the axis: the share outside depends on where along the surface the packet arrives: PASS (spread over the 3 interior starts 4.573e-03)
    staircase norm walk, flat slice: reflected share, arrival at u=420 and u=500 (transverse width 20): 0.0188431873889, 0.0188431873878; width 40: 0.0188910736550; 1D walk with the same coin: 0.0189068709226
[C5] norm walk on the meridian square, steps alternately down and across: sum of squares conserved to rounding; reflected share the same at two places along the surface (translation along the surface line): PASS (drift 2.9e-16; |R(u=420)-R(u=500)| 1.2e-12, tol=1e-11)
[C6] the 2D share approaches the 1D walk's as the transverse width grows (switching heading moves amplitude along the surface, so only zero transverse momentum is exactly 1D); error ~ 1/width^2: PASS (|2D-1D| width 20: 6.37e-05, width 40: 1.58e-05, ratio 4.03, expected ~4)
== 2a: structure field relaxing downhill under (kappa/2)|phi'|^2 + (b/4) phi^2 (phi0-phi)^2
    phi0=0.5: fitted L 3.999853 vs (2/phi0)sqrt(2kappa/b) 4.000000, centre -0.0627, max deviation from logistic 4.0e-06, iterations 150, energy non-increasing True
    phi0=1.0: fitted L 1.999927 vs (2/phi0)sqrt(2kappa/b) 2.000000, centre 0.0217, max deviation from logistic 4.0e-06, iterations 150, energy non-increasing True
    phi0=2.0: fitted L 0.999963 vs (2/phi0)sqrt(2kappa/b) 1.000000, centre -0.0072, max deviation from logistic 4.0e-06, iterations 150, energy non-increasing True
[F1] from a rough start the relaxed structure field is logistic with L=(2/phi0)sqrt(2kappa/b), phi0=0.5,1,2: PASS (rel err in L < 2e-4 and shape deviation < 2e-4 (dx=0.02L, O(dx^2)); energy non-increasing)
[F2] relaxed thickness converges at second order in dx (phi0=1, dx=0.2,0.1,0.05): PASS (rel errors ['9.20e-04', '2.30e-04', '5.74e-05'], orders 2.00,2.00)
== 2b: wave (1+chi phi) psi_tt = psi_xx sent at the relaxed interface (ends held at 0 and phi0)
    Epstein at carrier 0.027609; band-averaged (energy weight k^2|F(k)|^2) 0.027521
    dx=0.2: reflected energy share 0.0275767, energy drift 8.0e-16
    dx=0.1: reflected energy share 0.0275351, energy drift 2.8e-15
    dx=0.05: reflected energy share 0.0275247, energy drift 7.6e-15
[W1] leapfrog wave: discrete energy conserved to rounding (R+T=1 exactly in the discrete energy): PASS (max relative drift 7.6e-15, tol=1e-11)
[W2] reflected energy share -> band-averaged Epstein (analytic logistic layer), second order in dx: PASS (errors ['5.54e-05', '1.38e-05', '3.45e-06'], orders 2.00,2.00; finest rel err 1.3e-04, tol=2e-3)
[W3] packet on the RELAXED interface (relaxed from a rough start, ends held): reflected share = Epstein at the formed L: PASS (measured 0.027538, Epstein(band, L_fit=0.99977) 0.027536, rel diff 6.4e-05, tol=3e-3)
== 2c: the energy sentence as a closed loop (candidate closure)
    frozen phi0=5, dx=0.08: R 0.006561 T 0.206099 A 0.785868 | quasi-static R 0.006557 T 0.209359 A 0.784084 | undamped Epstein R 0.006225 | budget residual 1.6e-03
[Loop-1] discrete energy identity dE/dt = flux in - flux out - absorbed holds step by step (frozen structure): PASS (max |residual| 3.2e-13, tol=1e-10 (rounding))
    frozen phi0=5, dx=0.04: R 0.006559 T 0.208557 A 0.784590 | quasi-static R 0.006557 T 0.209359 A 0.784084 | undamped Epstein R 0.006225 | budget residual 4.0e-04
    frozen phi0=5, dx=0.02: R 0.006557 T 0.209041 A 0.784279 | quasi-static R 0.006557 T 0.209359 A 0.784084 | undamped Epstein R 0.006225 | budget residual 1.0e-04
[Loop-2] frozen structure, steady illumination: time-domain reflected/absorbed shares -> quasi-static frequency-domain solve; incident = reflected + transmitted + absorbed to O(dx^2): PASS (rel err R 6.0e-04,3.0e-04,2.2e-05; |err A| 1.8e-03,5.1e-04,2.0e-04; budget residual 1.6e-03,4.0e-04,1.0e-04 (order 1.99))
[Loop-3] fixed drive (reduced, one-variable model): any steady state has phib <= phi0 <= phib + c (since 0 <= A <= 1) [proved]; on [2,10] c*A - (phi0-phib) is decreasing on the grid (c*max of the grid difference quotient of A < 1), so one steady state [checked on a 121-point grid, not proved between grid points]; R(phi0) increasing on the grid: PASS (c*max dA/dphi0 = 0.292 < 1; single root phi0* = 3.8404; R from 3.66e-06 to 0.0746, increasing True)
    fixed drive from phi0=2: t=400: phi0 3.333 L 1.200 R 0.00038 A 0.7019 budget 3.0e-04; t=800: phi0 3.750 L 1.067 R 0.00120 A 0.7332 budget 4.8e-04; t=1200: phi0 3.825 L 1.046 R 0.00142 A 0.7320 budget 4.3e-04; t=1600: phi0 3.838 L 1.042 R 0.00148 A 0.7373 budget 3.0e-04; t=2000: phi0 3.841 L 1.041 R 0.00149 A 0.7395 budget 4.6e-04; t=2400: phi0 3.841 L 1.041 R 0.00147 A 0.7332 budget 4.5e-04
    fixed drive from phi0=2, measured R vs quasi-static (damped) R vs undamped Epstein at the current phi0: phi0 3.333: 0.00038 / 0.00056 / 0.00051; phi0 3.825: 0.00142 / 0.00145 / 0.00135; phi0 3.841: 0.00149 / 0.00148 / 0.00138
    fixed drive from phi0=9: t=400: phi0 4.482 R 0.00493; t=800: phi0 3.953 R 0.00191; t=1200: phi0 3.861 R 0.00154; t=1600: phi0 3.845 R 0.00150; t=2000: phi0 3.842 R 0.00150; t=2400: phi0 3.841 R 0.00147
[Loop-1e] the same discrete identity holds step by step on the EVOLVING medium (both fixed-drive runs, structure changing every step): PASS (max |residual| 5.9e-13, tol=1e-10 (rounding))
[Loop-4] fixed drive: structure builds, the layer thins and the reflected share rises; both starts settle to the one state: PASS (phi0 final 3.8413 (from 2), 3.8415 (from 9), reduced model 3.8404, tol=1%; R final 0.00147 vs quasi-static 0.00149)
[Loop-5] window-averaged energy budget incident = reflected + transmitted + absorbed + d(stored)/dt along the evolving runs (dx = 0.04): PASS (max |residual|/incident 4.8e-04, tol=2e-3 (O(dx^2) and window effects))
    reduced model, steady states g(phi0): phi0=3.87: g=7.9, phi0=4.67: g=70.4, phi0=5.47: g=60.5, phi0=6.27: g=52.7, phi0=7.07: g=51.8, phi0=7.87: g=61.3, phi0=8.67: g=110.7
    reduced model folds (phi0, g): [(np.float64(4.6), np.float64(70.58)), (np.float64(6.8), np.float64(51.22))]
    sweep up:   g=30: phi0 3.940 R 0.0017 I 1.053; g=40: phi0 4.014 R 0.0019 I 1.081; g=45: phi0 4.050 R 0.0020 I 1.097; g=50: phi0 4.089 R 0.0022 I 1.114; g=55: phi0 4.136 R 0.0023 I 1.136; g=60: phi0 4.194 R 0.0025 I 1.163; g=65: phi0 4.271 R 0.0028 I 1.198; g=70: phi0 4.383 R 0.0032 I 1.252; g=75: phi0 4.585 R 0.0041 I 1.356; g=80: phi0 5.189 R 0.0071 I 1.723; g=90: phi0 7.992 R 0.0375 I 3.031
    sweep down: g=80: phi0 8.354 R 0.0465 I 3.051; g=75: phi0 8.282 R 0.0455 I 3.014; g=70: phi0 8.177 R 0.0439 I 2.965; g=65: phi0 8.044 R 0.0419 I 2.904; g=60: phi0 7.869 R 0.0393 I 2.821; g=55: phi0 7.621 R 0.0356 I 2.703; g=50: phi0 7.225 R 0.0302 I 2.508; g=45: phi0 6.421 R 0.0207 I 2.079; g=40: phi0 4.636 R 0.0055 I 1.217; g=30: phi0 3.980 R 0.0019 I 1.059
    sweep: up-jump arrives at g=[90], down-jump arrives at g=[40]; two states at g=[45, 50, 55, 60, 65, 70, 75, 80]; reduced folds g_up=70.58, g_down=51.22
[Loop-6] closed loop, gain swept up then down (1200 time units per value): two states and a loop; no jump before the reduced-model folds (jumps arrive late: slowing near a fold): PASS (last lower state at g=80 (fold 70.58), last upper state at g=45 (fold 51.22); two states seen at g=[45, 50, 55, 60, 65, 70, 75, 80])
    g=40.0: from phi0=3.84 -> 4.0174, from phi0=8 -> 4.0220; reduced stable states [4.017]
    g=60.0: from phi0=3.84 -> 4.2052, from phi0=8 -> 7.8450; reduced stable states [4.2004, 7.8072]
    g=100.0: from phi0=3.84 -> 8.5949, from phi0=8 -> 8.5979; reduced stable states [8.5832]
[Loop-6b] at g=60 the closed loop has two stable states (lower and upper), at g=40 and g=100 one; each matches the reduced model's stable branch: PASS (tol=1% on phi0; 4000 time units per run after a 150-unit held start)
[Loop-7] window-averaged energy budget closes along the whole sweep (dx = 0.04): PASS (max |residual|/incident 4.9e-04, tol=2e-3)
[Loop-6c] the reported fold gains agree with a second computation (no sponge, outgoing wave imposed at x = 40, folds found by bounded optimisation rather than on the grid): PASS (reported (grid) 70.582, 51.222; second computation 70.582 at phi0 4.605, 51.221 at phi0 6.777; tol 1e-3 rel)
    two-state window in the answer's saturation level S (grid folds (phi0, g)): S=1.0: []; S=1.5: []; S=1.6: [(4.93, 79.1), (5.27, 78.9)]; S=1.8: [(4.73, 75.9), (5.73, 71.8)]; S=2.0: [(4.67, 73.8), (6.07, 65.0)]; S=2.5: [(4.6, 70.6), (6.8, 51.2)]; S=3.5: [(4.53, 67.6), (8.0, 34.6)]; S=5.0: [(4.53, 65.6), (9.6, 22.9)]
    fold gains (coarse grid, spacing 0.1) when one constant is changed: gam=0.03: [(3.8, 202.0), (6.0, 105.2)]; gam=0.08: [(5.3, 41.7), (7.0, 37.1)]; xT=10.0: [(4.0, 149.8), (6.2, 85.1)]; xT=20.0: [(5.0, 49.9), (7.0, 41.4)]
[Loop-6d] the two states need the answer to level off enough: none for S = 1, 1.5; two folds for S = 1.6, 1.8, 2, 2.5, 3.5, 5 (the recheck's bisection puts the threshold near 1.57); the fold gains move by more than 10% when gamma (0.03, 0.08) or the measured system's end (x = 10, 20) is changed: PASS (no folds at S<=1.5: True; two folds at S>=1.6: True; upper fold moves >10% in all four: True)
    unsaturated answer I=I0/(1-gR): steady-state gain g(phi0) = 4.0:36.4, 7.0:22.2, 10.0:9.9, 13.0:6.3, 16.0:4.7, 19.0:3.9, 22.0:3.4, 25.0:3.0, 28.0:2.8
[Loop-8-NEG] 'an unsaturated answer I = I0 + g*(heard) gives two bounded states' fails on phi0 in [2,30]: the steady-state gain g(phi0) rises to one maximum and then only falls (the falling branch is unstable), so above the maximum no steady state exists and the source runs away (gR -> 1): CONFIRMED (max g = 61.58 at phi0 = 4.50; g(30) = 2.62; R rises 1.92e-03 -> 0.3602)
== 2c variant: everything not reflected feeds the structure
[Loop-9a] variant, fixed drive: one steady state (reduced: c(1-R) - (phi0-phib) decreasing on the grid); the full simulation from phi0 = 2 and 9 settles to it: PASS (reduced phi0* = 4.4906; full simulation 4.4893 (from 2), 4.4893 (from 9); tol 1%)
    variant, reduced closed loop g(phi0): 4.67:14.9, 5.33:33.4, 6.00:34.5, 6.67:33.6, 7.33:33.9, 8.00:36.8, 8.67:45.4, 9.33:73.2, 10.00:568.3
[Loop-9b] variant, reduced closed loop with the saturating answer: still two folds and two stable states, but the window is narrow and at lower gain: PASS (folds (second computation) g = 34.693 at phi0 5.765, g = 33.479 at phi0 6.921; width 1.21 in gain (main model: 70.58 and 51.22); at g = 34.09 rests [5.447, 6.293, 7.427])
[Loop-9c] variant, full simulation at g = 34.09 (inside the narrow window): two starts end on two different states, one on each side of the reduced model's unstable middle rest, each nearer its own reduced stable branch: PASS (from 4.6 -> 5.5012, from 8 -> 7.5513; reduced rests [5.447, 6.2926, 7.4274]; offsets from the stable branches 1.0%, 1.7% (main model: under 0.5%); 9000 time units each)
    variant, unsaturated answer g(phi0) = 4.5:1.0, 7.5:16.8, 10.5:8.7, 13.5:5.9, 16.5:4.5, 19.5:3.8, 22.5:3.3, 25.5:3.0, 28.5:2.7
[Loop-9d] variant, unsaturated answer: on phi0 in [2,30] the steady-state gain has one maximum and then only falls (no second bounded state); the main model's conclusion is unchanged: PASS (max g = 28.62 at phi0 = 5.50; turning points 1)
[Loop-1w] exact window identity on every evolving run (57 windows): change in stored energy minus the restructuring work equals the mean of (flux in - flux out - absorbed) to rounding; the restructuring work itself is far above rounding, so leaving it out is caught: PASS (max |identity residual| 9.0e-15 (relative to flux in), tol 1e-9; max restructuring-work rate / incident 6.5e-03 (> 1e-4))
runtime 154.0 s
SUMMARY Part B (T2b): 44/44 checks passed
runner wall time 162.1 s
SUMMARY Track 2: 97/97 checks passed
```
