# Review of T2a (graded wave layer, feedback sign, resting states, fold algebra)

Reviewer: independent, did not write the piece. Files reviewed: `OUT/work/t2a/T2A_RESULTS.md`, `OUT/work/t2a/t2a_verify.py`.
My files: `OUT/checks/t2a_independent.py` (27/27 agree, 5 s), `OUT/checks/t2a_make_mutants.py` and `OUT/checks/t2a_mutant_1..11.py`.
The owner's script reruns at 48/48 in 8.0 s, and its output is identical to the saved `t2a_output.txt` apart from the runtime line.

## Verdict: pass with changes

The mathematics holds up. I checked the Epstein formula and its πL/2 convention by a different route: my own hypergeometric derivation, which agrees with the owner's sinh² ratio to 6e-16 on 48 cases, and an exact piecewise-constant transfer matrix, which agrees to 8e-8 relative. The πL convention is wrong, as the owner says. Four further results reproduce independently:
- monotonicity: 0 violations on 19,890 random cases, using the exact identity coth u − coth v = sinh(v−u)/(sinh u sinh v);
- conservation with loss: R + T + A = 1 to 2e-9, with A computed by separate quadrature;
- the kink thickness L = (2/φ0)√(2κ/b): residual 8e-16, and gradient-flow relaxation gives 1.4141 against 1.4142;
- the law E* ~ I^(2p/(2p+1)): my fit out to I = 1e60 gives slopes 0.857143, 0.800000 and 0.666667 for p = 3, 2, 1.

The uniqueness theorem, the least gain 1 + 2√(λ/κ) (exact in Fractions), route (b)'s folds and the fold algebra all hold. The fold algebra holds in exact Fractions for n = 1 to 5. The changes below fix one rule breach, close two items the owner left open, and tighten wording and weak checks.

## Findings (most severe first)

**F1 (major; E6a, E6-f): pictures mixed inside one model.** Route (a) with the wave closure (γ_min = 10.047) feeds the wave field's reflected share R(E) into the records' amounts at one place and one band. The owner flags this ("It mixes pictures"), but the brief's rule is that pictures are not mixed inside one model. Disclosing the mix does not lift the rule.
*Correction:* keep route (a) only in the records' amounts picture (R = store, E6-e, E6-g, E6-h). Drop E6-f, or present it as a plain number outside any model, not as a route to two resting states.

**F2 (minor; E6a): the open factor of two can be settled, and the owner's guess is wrong.** The owner writes "presumably the even split or the area weighting" and marks it unverified. It is not the even split. In the trunk (`Trunk.lean`, `RoundTheAxis.lean`, `ReplyConservation.lean`):
- the single place on one band is a surface place, counted as a half place (tri = 1/2);
- its weight is vol = tri·mid/n², and the band's area is mid/n;
- the store counts arrivals per unit of surface, so it sees vol/area = tri/n = 1/2 of the sending, whatever the split, because both arms land on the one band.

The Lean says so: `surf_hearing_one` gives 1/2 "at every split", and `dens_one_sharp` holds for every 0 ≤ p ≤ 1, with the docstring "the cell's store counts half of what arrives, so the system is the one-place family with uptake κ/2". My C11t reproduces this ratio exactly at p = 0, 1/3, 1/2 and 1. With a whole place (tri = 1) the bound would be 1 + 2√(λ/κ).
*Correction:* the 2 is the half-place weight of the surface place combined with counting per unit of surface; it does not depend on the split.

**F3 (minor; E3): the complex-k_in closed form need not be OPEN.** The owner calls the correct closed form "not derived here and OPEN". I derived the amplitude. Write u = 1/(1 + e^(−2x/L)) and ψ = u^μ (1−u)^ν ₂F₁(μ+ν, μ+ν+1; 1+2ν; 1−u), with μ = iLk_out/2 and ν = −iLk_in/2. Gauss's connection formula then gives

r = Γ(iLk_out) Γ(ν−μ) Γ(1+ν−μ) / [Γ(−iLk_out) Γ(μ+ν) Γ(1+μ+ν)],

so |r|² = |Γ(ν−μ)Γ(1+ν−μ)|² / |Γ(μ+ν)Γ(1+μ+ν)|². This needs Im k_in > 0, and k_out stays real.
- Against transfer-matrix numerics with a lossy interior, the relative error is 1e-7, 7e-9 and 4e-10 in three cases (C6b).
- For real k it reduces to the sinh² ratio to 6e-16 (C1).
- The naive |sinh/sinh|² continuation is off by 5% to 12% relative in my three cases (C6c), which confirms the owner's refutation.

*Correction:* replace "OPEN" with this formula, labelled "derived and checked by the reviewer".

**F4 (minor; E1): the formula is derivable, not only recalled.** The same derivation (F3) gives E1's formula with the factor πL/2 from first principles. E1 can say "derived (hypergeometric connection) and checked" rather than "recalled, not derived".

**F5 (minor; E6 table row): the strict "<" is not necessary.** The table says two rests "need dR/dE < −(1 − R)/E somewhere". Counterexample: R = 1 − λE/I0 on an interval. There (1 − R)I0 − λE = 0 throughout, so there is a continuum of rests, and dR/dE + (1 − R)/E = 0 exactly, never strictly negative (C10). The text's "≤" is the correct form.
*Correction:* two distinct rests at one drive need dR/dE < −(1 − R)/E at some point, or equality on a whole interval. Both forms assume R is differentiable.

**F6 (minor; checks): tolerances that a wrong constant passes.** The mutants below show it:
- E5-d passes with the claimed exponent 6/7 replaced by 0.86 (M4), and with 2/3 replaced by 0.669 (M8). The tolerance is 3e-3 against an observed miss of 2.8e-3.
- E4-d passes with the interface energy's 1/6 replaced by 1/5.97 (M3; tolerance 5e-3).
- E6-NEG's tolerance is 2e-2 against an observed 1.8e-2, and it passes with a planted ±0.9% hysteresis loop (M10).
- E5-e's "crude" check tests only the trend, and passes with the prefactor 4 replaced by 4.4 (M11).
- E4-g cannot fail once E4-e and dE > 0 hold (it is the chain rule on the same arrays).

The claims are true (my fits: 6/7 to 1e-6 at I = 1e40 to 1e60; the energy integral is exact). The checks just cannot tell them from nearby wrong values.
*Correction:* fit the exponent at larger I with a stable formula for 1 − R, for example sinh(2a k_out)·sinh(2a k_in)/sinh²v, and use a tolerance of 1e-4. Tighten E4-d through a finer grid. In E6-NEG, compare the branches against the quasi-static E*(I) with a lag-corrected bound.

**F7 (minor; headline item 2): "the stored energy grows like I^(6/7)" is too broad.** It holds only when the stored energy is the interface energy σ ∝ φ0³. The owner's own E4 says the bulk measure is "a further choice". With E = φ0² the exponent is 4/5, and with E = φ0 it is 2/3 (C9).
*Correction:* "the interface energy grows like I^(6/7); for E ∝ φ0^p, like I^(2p/(2p+1))".

**F8 (minor; headline item 3): route (a) needs qualifying.**
- The least gain 1 + 2√(λ/κ) holds for the records' store, share equal to store. Under the wave closure the least gain is 10.047.
- With the records' store, route (a) gives no loop. The up-sweep never lights, because R(0) = 0 (E6-g). The loop closes only after adding a background share R_b > 0, a further ingredient (E6-h).

*Correction:* say that route (a) gives two rests from 1 + 2√(λ/κ) with share equal to store, and a closed loop only with a background share.

**F9 (minor; E7a): which identities need the half-place weight.** The task asked; the results file does not say it explicitly.
- UF = 1 + η and FU = 2 need the half-place weight. With the plain transpose, FᵀF = 1 + η + 2P_surface and FFᵀ = 2 + 2P_surface. Both fail for n = 1 to 5 (C13w), and the owner's mutant M6 (weight 1/2 → 1) is caught by E7-a.
- N N = 1 + η does not use F at all: N = (1 + η)/√2 squares to 1 + η for any involution η.

*Correction:* state both points under E7a.

**F10 (minor; E4 to E6 numbers): reproducibility and notation.**
- Several numbers rest on parameters that the results file never states: κ = 1, b = 8, χ = 1, k_out = 1 in the script. These are E4-e's R(1) = 0.0010, E5's E* = 43.40, and E6-f's 10.047.
- κ means the gradient coefficient in E4 and the store's uptake in route (a), in the same document.

*Correction:* state the parameters, and rename one of the two κ.

## Mutation table

| # | planted error | caught by |
|---|---|---|
| M1 | Epstein factor πL/2 → 0.98·πL/2 | E1-a, E1-c, E1-f, E2-d, E4-a, E4-f, E7-f |
| M2 | kink L = (2/φ0)√(2κ/b) → (2/φ0)√(κ/b) | E4-b, E4-c |
| M3 | interface energy constant 1/6 → 1/5.97 | NOT CAUGHT |
| M4 | claimed exponent 6/7 → 0.86 (E5-d) | NOT CAUGHT |
| M5 | route (a) least gain 1 + 2√(λ/κ) → 1 + 2√(2λ/κ) | E6-e |
| M6 | half-place weight 1/2 → 1 in the fold | E7-a |
| M7 | absorbed share A × 0.999 | E3-a, E3-b |
| M8 | claimed exponent 2/3 → 0.669 (E5-d) | NOT CAUGHT |
| M9 | naive complex continuation → real-part formula (E3-NEG) | not caught; expected, since a refutation passes for any inexact formula; no finding |
| M10 | planted ±0.9% hysteresis in the E6-NEG sweep | NOT CAUGHT |
| M11 | E5-e crude asymptote prefactor 4 → 4.4 | NOT CAUGHT |

## Adversarial inputs tried

- E1: the smallest thickness, L = 1e-7, and a nearly matched case, k_in − k_out = 1e-7. Both agree.
- E2: random cases over k_in, k_out from 1e-2 to 30 and L from 1e-3 to 10. No sign violations once I used the exact identity; the float form of coth rounds to 1 at large u, which is a pitfall of my first test, not of the claim.
- E4b: 27 parameter sets with k_out from 0.05 to 20, χ from 0.01 to 100, and κ/b from 1e-3 to 1e3; φ0 from 1e-4 to 1e7. R is strictly increasing throughout.
- E5: I up to 1e60.
- E6: the degenerate linear R, which gives F5.
- E7: the smallest sizes, n = 1 and 2.
- Route (a): exact Fractions at λ/κ = 1/4, 1/9 and 4/25, giving γ_min = 2, 5/3 and 9/5 exactly.

## Proofs read

- **E5(i)–(iv) and E6 uniqueness:** sound. F is strictly decreasing, and the one-dimensional sign argument gives monotone convergence. Item (iv) in fact holds for any continuous R < 1, not only a non-decreasing one: on [0, M], h = λE/(1 − R) is bounded.
- **The E4 sign formula and E4b monotonicity:** sound. I verified the partial derivatives, and k_in' > 0 with L' < 0 gives a strict increase.
- **The E5 asymptotic law:** sound, since v → 0 as φ0 → ∞.
- **The E7a algebra:** sound (exact).

No gaps beyond F5.

## Wording of the first paragraph

- "Confirmed its convention": established.
- "All energy is accounted for": established.
- Item 1: established as worded.
- Item 2: narrower, see F7.
- Item 3: the uniqueness theorem is established; "two honest routes give two resting states and a loop" is narrower, see F8.
- Item 4: established as linear algebra, honestly bounded; add F9.

## Not checked by me

- The quotes from the archive transcript (Turn 14), which I did not open, and Will's statement of 2026-11-11.
- E7-d to E7-f, the scattering-matrix unitarity, stacking and transfer matrices. I read the code; I did not reimplement it.
- E6-b to E6-d's sweep dynamics. I recomputed the folds only: E = 0.2259 and 0.626, I = 1.6444 and 0.7396, matched point E = 1.0637, all agreeing.
- E6-g and E6-h's ODE sweeps. I recomputed the fold 1.4305 only.
- Any claim about the round-the-axis lattice beyond the one-band ratio in F2.
