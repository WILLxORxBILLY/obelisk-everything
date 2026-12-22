# Adversary pass on REPORT.md

Agent-written, 2026-11-14. One adversary, working in the scratch folder only. My test scripts are the `adv_*.py` files here. I also recompiled `FoldMemory.lean` myself: exit 0, the same eight axiom lines, no `sorry`.

Verdicts: ERROR means false as stated. GAP means the proof is incomplete. OVERSTATED means true only with a restriction. OK means I tried and could not break it.

## Findings

**1. Theorem 5, §8.3: "the memory therefore determines the unbranched representative … and nothing more". Verdict: ERROR for the first half.**

The test is `adv_identif.py`. It uses two columns joined only through their visible cells (rate 0.7), each with visible weight 0.4. There are three systems, all unbranched:
- **S1:** column 1 is a 2-cell path with hidden rate 1.3, and column 2 a 2-cell path with rate 5.0;
- **S2:** the same with the two rates swapped;
- **S3:** both columns are 3-cell paths with rates {1.3, 5.0}.

What agrees across all three:
- Ḡ, the memory kernel K̂(z) = N(z−H)⁻¹M and the transfer function P(z−G)⁻¹R, to 3e-15;
- the two-time stationary law, to 2e-16.

The reason: with two columns, the folded transfer function depends only on the sum h₁ + h₂ of the visible-cell resolvents and on the visible weights. So K̂ fixes neither each column's rates nor each column's hidden dimension.

What does not agree:
- the three-time stationary laws differ by 1.7e-3 to 3.5e-3;
- the one-step conditional mutual information is 1.95e-3 for S1 and S2 and 1.45e-3 for S3.

Consequences:
- (i) The memory kernel does not determine the column-by-column Jacobi representative.
- (ii) The stationary folded process is not a function of (Ḡ, K̂). So §8.1's "determining object" covers only one-time marginals from column-equilibrated starts. §8.2's "the memory reveals exactly that" mixes up two different objects.
- (iii) The report offers no proof that the stationary process law determines the column-by-column Jacobi data.

The "nothing more" half is OK; see the end.

**2. §3.1: "Hidden rearrangements that leave every side cell's content unchanged are never seen by the fold." Verdict: ERROR.**

Check D2 tests only PGv, the rate of change at one instant. In `adv_lattice.py` (M = 3, κ_v = 2.5), take v = e(0,2) − e(0,3). Then PGv = 0, but |P e^{tG} v| = 1.2e-3, 2.6e-2 and 1.9e-2 at t = 0.1, 0.5 and 2. The report's own check K1 says every hidden direction is seen. The true statement is narrower: these rearrangements do not enter the folded rate of change at that instant.

**3. Theorem 1.2: "no strictly positive column profile is preserved, so the Rogers–Pitman route is closed too". Verdict: OVERSTATED.**

The proof is right for strictly positive profiles. But "any motion within columns" includes no vertical motion at all, and also a drift toward the base only. In both cases the lift that puts each column's content on its base cell intertwines exactly: |GR − RḠ| = 0 (`adv_lattice.py`, T1b).

The route is closed only when moves within the column can carry content from every cell to the side cell. Then the induction from the side cell forces the whole profile to vanish. The report's symmetric κ_v satisfies this.

**4. §4.3: the first-order correction is "exact link by link", with factor 1 − (κ_h/κ_v)(2N−1)/(6N). Verdict: OVERSTATED.**

This fails on the two links of the apex column. The apex is the side cell for both links, so its excess is driven by (c₁ − c₀) + (c₋₁ − c₀) together. With κ_h = κ_v, `adv_lattice.py` gives the first-order change divided by the Fick–Jacobs flux 0→1:

| M | symmetric profile | antisymmetric profile | the report's factor |
|---|---|---|---|
| 1 | −0.500 | 0 | −0.250 |
| 2 | −0.556 | 0 | −0.278 |
| 3 | −0.583 | 0 | −0.292 |

Check G1 passes because `kubo_pred` implements this shared-apex form, not the sentence in the report. So "the coarsest two-layer model (N = 2) … coefficient 1/4" is wrong for the four-cell cone, whose only 2-cell column is the apex column. The continuum limit is unaffected, because there the apex is a single point.

**5. Theorem 3.2: L_s = Ḡ + γ⁻¹PBQ(−QAQ)⁻¹QBR + O(γ⁻²). Verdict: GAP (a hypothesis is missing).**

The formula needs R to be A's column equilibria, so that AR = 0. `adv_slowlaw.py` takes a non-reversible G (column-dependent vertical rates, M = 2) and the report's "natural" lift R_π. The residual then scales as γ^−1.04. With R_A it scales as γ^−2.0. When G is reversible and π does not depend on γ, R_π = R_A automatically, so every check in the report stands. Theorem 3 states no such condition.

**6. Theorem 3.3, §10 and the summary: "Genuine memory is of order ε²" … "uniformly in time". Verdict: OVERSTATED.**

The O(ε²) gap in G5 is entirely the initial slip PΠ_sR − I of check G4. Starting the slow law from the slipped folded density, `adv_slip.py` finds, for t ≥ 10/(fast rate):

| κ_v | max\|P e^{tG}R − e^{tL_s}\| over all t | max\|P e^{tG}R − e^{tL_s}PΠ_sR\| for t ≥ T |
|---|---|---|
| 50 | 4.2e-4 | 6e-9 |
| 800 | 1.5e-6 | 4e-13 |

So at the density level nothing persists past the brief transient once a one-time shift of one number per column is made. §9's table says exactly this, yet §6.3 and §10 call it genuine memory. The memory that does not go away is in the multi-time statistics (the ε⁴ conditional mutual information), where each conditioning starts the slip again.

**7. Check H4 (§7.3): "two past and two future observations … slope −4.15". Verdict: OVERSTATED, minor.**

H4 adds no independent evidence. On the four-cell cone with κ_h = h = 1, the 2|1|2 window equals the 1|1|1 window to 7 significant figures for κ_v from 16 to 1024 (`adv_cmi_precision.py`). Its −4.15 is the pre-asymptotic slope of that same number over 16 to 128. The code itself is not degenerate: at κ_v = 0.5 and h = 0.3 the two windows give 7.3e-3 and 1.67e-2 (`adv_h4.py`).

**8. Wording. Verdict: OVERSTATED, minor.**
- §3.1, "entropic pull toward the axis, of strength −∇ log w": the drift is +κ_h∇ log w, and −∇ log w points outward.
- §8.4 and the summary, "whose start fixes the column length": the rate π²κ_v/w² fixes w²/κ_v, so getting w needs κ_v as well.
- §7.2, "Time reversal makes the two factors equal": this holds only when the past and future windows have the same length.
- K1, "none is invisible": checked at one pair of rates only.

## OK (tried and could not break)

- **Theorem 2, (a′) ⇒ (b).** I checked each step.
  - Q D_b P_h R e_a = (mass)·(ν_ab − μ_b), so the conditional mutual information is zero exactly when PP_hQD_bP_hRe_a = 0 for all a and b. Where the mass is zero the vector itself is zero.
  - Summing over b gives PP_hQP_hR = (PP_hQ)(QP_hR). That is the second-moment test for L = P_h.
  - P_h is in detailed balance with π. The Lean theorem uses detailed balance only.
  - G = p(P_h) by interpolation, which is valid because G is diagonalisable with a real spectrum.
  - In the continuum the weighted Q is self-adjoint, so "invariant implies reducing" holds.
  - So this is a sound proof that, for reversible chains, Markov at equilibrium is the same as strong lumpability.
- **Lean.** The statements match the report: any real L in detailed balance with positive weights, and rows orthogonal in the weighted sense. The partition corollary needs only nonempty columns. The hypotheses are satisfiable and nothing is vacuous. `in_eq_adjoint_out` does not even need the orthogonality hypothesis.
- **Theorem 1.1 (continuum).**
  - I rederived the side condition κ_v∂_dρ = κ_h∂_rρ, ∂_t p + ∇·J̄ = 0, the Leibniz flux and the split by θ.
  - For "only if", take g = φψ: ∇·(φψ∇a) = φ∇ψ·∇a, which forces ∇a = 0.
  - On the cone, (1/r)∂_r(rg) = 0 holds for non-radial g too.
- **Theorem 1.2 (lattice).** The Dynkin part holds. The D1 identity holds. "Every rearrangement that moves side content is seen" holds, because zero divergence forces every side content to be zero.
- **Theorem 4.1.**
  - The centred operators factor as AB, since AΠ = ΠB = 0.
  - Then ‖AB‖_HS ≤ ‖A‖_HS‖B‖_op and KL ≤ log(1 + χ²).
  - The reversible squared form and the asymptotic ½ follow from A = B* under time reversal.
- **The ε⁴ slopes are real.**
  - I recomputed the conditional mutual information in 60-digit decimal arithmetic with an independent matrix exponential. The report's floating-point pipeline agrees to 7 significant figures down to 3e-19.
  - Local slopes for M = 1 (κ_v from 8 to 4096): −4.51, −4.27, −4.14, −4.07, −4.03, −4.02, −4.01, −4.00.
  - Local slopes for M = 2: −4.34, −4.08, −4.03, −4.01.
  - The quoted −4.05 and −4.04 are fits over 64 to 256, on their way to −4.
- **The continuum first order.**
  - ρ₁ = (S/2)[(d−1)² − w²/3] gives θ = −κ_h w ∂_r(p/w)/(3κ_v) and the flux factor 1 − κ_h/(3κ_v).
  - Rescaling d by √(κ_h/κ_v) gives the isotropic s²/3, which is w′²/12 + y₀′² with w′ = s and y₀′ = s/2.
  - (2N−1)/(6N) → 1/3 holds for columns other than the apex column.
  - The constants 1/3, 1/45 and 15 check out, and so does the onset (πκ_v s)^−1/2 − 1/w.
- **The compass ring.** M = 0 gives Rogers–Pitman Markov from lifted starts, while N ≠ 0.
- **§8.3, "nothing more".** Columns coupled only through one visible cell are related by a block-orthogonal Lanczos map that fixes the visible coordinate and the ground state √π. So every finite-dimensional law agrees, not only the five-time laws.
- **§2.** N = 0 does not depend on the lift. The bounds of B5 and the complete monotonicity of the kernel are standard and correct.
