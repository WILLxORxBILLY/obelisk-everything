# Adversary pass on fold-geometry/REPORT.md

Agent-written, 2026-11-14, by one adversary working only in this scratch folder. Not filed. My scripts are the `adv_*.py` files here, run with the package venv's Python.

Verdicts: ERROR means false as stated. GAP means the proof is incomplete. OVERSTATED means true only with a restriction. OK means I tried and could not break it.

## Findings

**1. §6 and the summary: "W_T grows with T, so k(ε, T) never falls as T grows." Verdict: ERROR.**
W_T does grow in the Loewner order, but k counts singular values above ε times the *largest*, and the largest grows too.
- Abstract case: H = diag(−1, −10⁶), N = I, ε = 10⁻². The counts by horizon T = 10⁻⁸ … ∞ are 2, 2, 2, 1, 1, 1.
- Inside the report's own class (`adv_t5mono.py`): the fixed-depth cone lattice at M = 2, with κ_h = 1, κ_v = 1 in column +1 and 10³ everywhere else. The coupling has rank 3. At ε = 0.1 the counts by horizon are 3, 3, 3, 3, 1, 1. With 10⁴ in place of 10³, at ε = 10⁻² they are 3, 3, 4, 4, 3, 3.
- T5b passes only because it tests the uniform cone at ε = 10⁻⁴. The uniform cones are in fact monotone at all three accuracies on a finer horizon grid, so the claim fails only when relaxation rates are widely spread.

**2. §5, the summary, the T3 table and §7.4: randomly missing links give "no continuum memory law at all". Verdict: ERROR as a conclusion. The first-order growth itself is OK.**
The growth is first-order theory failing, as §10 half-admits. The exact memory stays finite (`adv_t3e.py`, `adv_t3e_more.py`), as the table below shows.
- The exact zero-frequency memory is PGQ(−QGQ)⁻¹QGR, with the full hidden generator and so all orders in B.
- The first-order formula drops QBQ, the column-to-column transport of hidden excess. With independent link patterns that excess changes sign from column to column, so QBQ (rate 1/h²) dominates the column relaxation κ_v π²/w².

| M (12 columns, 6 draws) | 24 | 48 | 96 | 144 |
|---|---|---|---|---|
| first-order memory / drift | −0.37 | −0.44 | −0.70 | −1.59 |
| exact zero-frequency memory / drift | −0.075 | −0.076 | −0.080 | −0.080 (sd 0.004) |

- In a fixed physical domain (M columns), the exact slowest folded rate stays 7 to 11% below the naive law for M = 6 to 48, while the first-order ratio grows from 0.08 to 0.42.
- So the exact fold has a refinement-stable memory of finite size. This is consistent with homogenization to a Fick–Jacobs law with a renormalized coefficient.

**3. §6, T5d: "At ε = 10⁻² the count has settled at 9." Verdict: ERROR.**
`adv_t5d.py` and `adv_t5d_cont.py`:
- Lattice counts at (10⁻², 10⁻⁴, 10⁻⁶): N = 800 gives [10, 20, 30], N = 1600 gives [11, 22, 33], N = 3200 gives [11, 24, 36].
- The full continuum (Hankel kernel 2Σ e^{−π²k²(t+s)}, graded quadrature, stable under refinement) gives **[12, 39, 82]**.
- The equal values at N = 200 and 400 are a plateau in a slow logarithmic growth.

**4. T5a: "All counts lie within the bound." Verdict: the check cannot fail.**
In all nine (M, ε) cases the T = ∞ bound exceeds the total number of hidden numbers. It is 35 to 84 against 16, 90 to 225 against 64, and 161 to 391 against 144. The finite-horizon bound is twice that. So the bound is vacuous everywhere it is "checked" on the cone. T5d is the only non-vacuous test of the bound.

**5. Theorem 3: assumptions "m independent of depth", law ∂_t p = ∇·(κ_h w (I − (κ_h/w)Γ)∇(p/w)). Verdict: ERROR unless m is constant.**
- For m = m(u), D1 and D2 hold as claimed, but the folded equilibrium is m w. The stated law gives that equilibrium a non-zero flux, κ_h w∇m.
- Redoing the derivation gives ∂_t p = ∇·(κ_h m w (I − (κ_h/w)Γ)∇(p/(m w))), with Γ unchanged.

**6. §7.4: "It cannot be produced by the generic irregularities. Depth-varying sideways rates on a flat cylinder give fourth-order memory". §7.5: the distinction "survives every change of diffusivity within the class". Verdict: OVERSTATED.**
- The report's own §5 last paragraph and its §8 row say that a sideways rate varying with both position and depth (the D2 channel) gives a flat cylinder memory of diffusive, second order. So order in q does not separate the cone. Only the kernel onset does, and that D2 case is on paper only.
- The §1 class (K_hv = 0) allows K_hh to depend on depth, and then the cylinder has memory too. The distinction survives only for K_hh independent of depth.

**7. Theorem 1 and the summary: "the cylinder has motions with exactly the cone's memory"; "isotropic diffusion on the cone becomes, on the cylinder, a diffusion". Verdict: OVERSTATED (this is where the rim degeneracy matters).**
- The conjugation itself is exact. Φ is a bijection off the rim, the rim is polar in 3D, and the weak forms correspond.
- But any cylinder motion with exactly the cone's folded process has folded equilibrium ∝ w → 0 at the lateral wall. So it needs m′ = m w → 0 there.
- For the isotropic cone, K̃_ss m′ = (κ_v + κ_h|v|²)m/w → ∞. It is not uniformly elliptic.
- The pull-back of isotropic cylinder diffusion has m = 1/w → ∞ and det K = w² → 0.
- The cone-side conclusion is unaffected. K = κ_h[[I, v],[vᵀ, |v|²]] + diag(0, κ_v) with m = 1 is uniformly elliptic and satisfies D1–D3. Its b_h = κ_h∇w/w is the usual entropic drift. This is the continuum form of the fibre-following lattice.

**8. §6: "the column's operator is Hilbert–Schmidt, so the count is finite for each ε and grows at most like log²(1/ε)". Verdict: GAP.**
- Hilbert–Schmidt (trace W = Σ1/(π²k²) < ∞) gives finiteness. It gives only the polynomial bound k ≤ ‖·‖²_HS/(ε²σ₁²).
- The log² growth needs the Zolotarev bound on modes up to K plus a tail estimate (‖tail‖ ~ 1/K, so K ~ ε⁻²). That argument is absent. The continuum counts above (12, 39, 82) are consistent with log².

**9. §4, T2d and T2e: tilted channel "factor −κ_h/κ_v … exact at every N, since G_tt + G_bb − 2G_tb is the end-to-end resistance". Verdict: OVERSTATED (minor).**
- When both ends slope the same way, the cross term G_tb couples adjacent links. So the per-link factor depends on the profile at lattice scale.
- At N = 4, 12 and 40, κ_v times the factor is −1.0000 for linear and quadratic profiles but −0.583, −0.639 and −0.658 for a step.
- "Exact at every N" holds for profiles whose link differences are locally linear.
- T2c's "lattices of 10 to 640 cells" and T2e's "N = 400" values are evaluations of the closed-form sum, not lattice generators. The tilted "limit" 1.0000 is the resistance identity, exact at every N.

**10. The §0 recheck table. Verdict: three minor items.**
- R1: "different three-time laws (by at least 3 × 10⁻³)". The code compares only systems 3 and 4 with system 1. The pairwise minimum is 1.3 × 10⁻³ (systems 3 and 4). The excluded swapped system does differ, by 6.5 × 10⁻³ (`adv_recheck.py`).
- R3a: "structural facts of the proof on random cones". The generator `rng` is created but never used, so the cones have unit rates. The facts do not depend on the rates, so this is harmless.
- R6: by construction the "gap" is P Π_fast e^{tG} R (P Π_s e^{tG}R ≡ e^{tL_s}·slip). It decays at the fast rate as an identity, so only the 1/κ_v² slip scaling is an independent test.

**11. `info_rank`'s rank tolerance (1e-10·max|G|²). Verdict: fragile.**
At κ_v = 10⁶ and κ_h = 1 it returns r = 0 for a coupling of rank 3. T5c rests on this tolerance, though it is valid at T5c's parameters.

## OK (tried and could not break)

- **Theorem 1 algebra.** I rederived σ = wρ, K̃ = DΦKDΦᵀ, m′ = mw and K̃_hv = K_hh∇_u s + K_hv/w (∇_u s = −v/w) from the weak form. The isotropic cone gives b̃_h = 0.
- **T1.** It checks symmetry, locality, the total column-to-column rate (so Ḡ is identical) and N = M = 0. In the continuum the fibre-following links give K_hv = κ_h v and K̃_hs = 0.
- **Theorem 2.**
  - "Only if" is complete: the Neumann domain gives D3, and Gρ/m = K_hh:∇²g + b_h·∇g gives D1 and D2.
  - Its continuum use is right: P e^{tG}Q = 0 ⇔ Q e^{tG}R = 0 by R = P* in L²(1/m).
  - "If" needs a routine domain argument (minor GAP).
  - Invariance holds: b_h = L(u) and K_hh = Γ(u, u) are coordinate-free.
- **Theorem 3.**
  - κ_v∂_dη = κ_h v·∇g, and integrating by parts gives Γ = ∫vvᵀ/κ_v. G_ab = −∫F(1 − F)/κ_v is right.
  - (a′² + a′b′ + b′²)/3 gives w′²/12, y₀′² + w′²/12, 1 for the tilted channel (matching the exact κ_hκ_v/(κ_h + κ_v)) and 1/3 for the double cone.
  - Effective slope is exact for uniform κ_v.
- **The lattice checks.**
  - T2a and the double-cone construction are right.
  - T3a–T3d's k² against k⁴ classification is right.
  - T3e's first-order growth is not an artefact of the 12-column wave: it is q-independent in expectation and reappears with M columns.
  - T4a and T4c are right.
- **Beckermann–Townsend.**
  - The hypotheses hold: H is normal in the π-product, the intervals are disjoint and Z_k ≤ 4ρ^{−2k}.
  - ε on the map is ε² on W.
  - The rank is at most 2r at finite T.
  - The count is the Eckart–Young minimum, and r = 2M − 1 is right.
- **Recheck items.**
  - R2, R3b, R4, R5, R7 and R8 are right.
  - R3c: BFGS over lifts finds no defect below 0.409.
