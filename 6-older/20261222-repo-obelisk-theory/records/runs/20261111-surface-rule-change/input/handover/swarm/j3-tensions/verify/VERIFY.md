# j3-tensions: independent check (agent-written, 2026-11-11)

Checker's file. I did not write `../RESULT.md` and I am not its owner. Nothing here is the owner's
words except text marked [OWNER]; nothing is adopted. All scripts are in this folder and were run as
`cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>`,
with the output saved beside each as `<script>.out`. The repository was only read.

## What I did

1. I read the brief in full, then `RESULT.md` and its four scripts in full.
2. I re-ran the four scripts (`rerun_j3_*.out` in this folder). All four outputs are byte-identical to
   the saved `.out` files. [COMPUTED]
3. I wrote independent scripts that use a different method wherever one was available:
   - `v1_split.py`: exact integration in closed form for the sign-agreement figures, where j3 used
     Monte Carlo.
   - `v2_loop.py`: builds the round-trip operator entry by entry from strip overlaps, with no
     K-matrix product. It finds the radius by power iteration, builds the place set from (r,h)
     coordinates, checks connectivity by union-find, tests whether eigenvalues are monotone in ρ, and
     reproduces p06's π²/8 effect.
   - `v3_narrow.py` uses Monte Carlo over sampled places, and `v3b_strip_exact.py` does a 1-D
     quadrature of the closed-form inner integral. j3 used 2-D dblquad.
   - `v4_ledger.py`: a fixed-step RK4 that averages over a whole number of detected periods. j3 used
     LSODA with a fixed window.
   - `v5_misc.py`: the one-mode metastability threshold; p07's H2 fold points; the exact landing
     distribution of the telegraph walk by dynamic programming (variance and entropy against a·d); the
     T6 log-slopes; the directed 4-cycle current; the 45° rotation G(Rv) = η(v); the dependence of
     σ_c on the loss.
   - `v_cites.py`: pulls out every `pNN RESULT/VERIFY l.X` citation in RESULT.md and prints the cited
     line.
4. I re-derived the proofs P1 to P6 by hand (below).
5. For every T and X item I opened the wave-1 RESULT and VERIFY lines that j3 cites. I also opened the
   approved text (`theory/CURRENT-POSITION.md` l.20–31, 49–53), the decisions ledger
   (`research/history/decisions.jsonl` rows 256–267) and the Lean declarations it names (by `grep`
   only: `DriftDiffusion.lean` l.371, `LatticeDynamics.lean` l.163, `InteriorDynamics.lean` l.505).
6. For the outside sources, I tried to open two myself (Kirchhoff's law of radiation and the Sal'nikov
   scheme). Web search was unavailable: the account had run out of credits. The paper-search tool
   gave only secondary statements of Kirchhoff's law and nothing on Sal'nikov. Details are under
   "Sources".

## Outcomes

| id | outcome | one line |
|---|---|---|
| T1 | confirmed with correction | The identity ⟨F⟩ = ⟨A⟩ − ⟨D⟩ is proved, and my RK4 run reproduces it with whole-period residual 1.5e−7. The FitzHugh–Nagumo band is cited to p14 VERIFY "l.677"; it is at l.59. The verdict row's "1e−16 at equilibria" should read "≤ 4.3e−14". |
| T2 | confirmed with correction | The proof holds. The verdict row's "spectral radius ≤ max ρ … for any passive interior" is false (counterexample below). The claimed carry-over of p06's node-count and order results to T does not hold, because T has p06's non-product place weight 1/d². |
| T3 | confirmed | ρ_s = k̃_s Φ_s / c, G = cT, and "conserving iff ρ ≤ 1 given k_x ≤ 1" all hold. The "1.4e−17" figure checks T = K diag(ρ/k̃)Kᵀ, not G = cT; G = cT holds by definition. |
| T4 / J1 | confirmed | The algebra holds. Exact agreement is 3/2 − ln 2 = 80.685% for τ = 1, 100% for τ = 1 − ρ and 85.616% for τ = 0.5; j3's Monte Carlo figures lie within about 1 standard error. Reading Φ_A as Ψ is [INFERENCE]. |
| T5 / J3 | confirmed with correction | Every number reproduces by Monte Carlo and by 1-D quadrature. j3 does not say that its per-true-area density is p05's per-horizontal-length figure divided by √2 (added below as X20). |
| T6 | confirmed with correction | The slopes are exact: −γ, ln(1 − a), and their sum for cast points alone. Two cited lines are wrong (p11 VERIFY "l.119" is l.34; p03 VERIFY "l.277" is l.38 and l.285). The [SOURCE] label is second-hand. |
| T7 | confirmed with correction | The added clause "a metastable rest exists when T > q1 − c in the one-mode reduction" is in neither p08 nor its checker, and j3 gives no proof. I prove it below for the scalar reduction, and it holds only there. The 4-cycle current of 0.25 reproduces. |
| T8 | confirmed | The algebra (marginal cost falls by (Qu)_i; the rest value rises with (Qu)_i) holds. Reading W8 this way is [INFERENCE], and j3 labels it so. |
| J2 | confirmed with correction | The column-sum proof is correct. The "300 random passive interiors" test cannot fail: with a lossless medium and a column-stochastic Γ, every column sum is exactly 1, so the radius is exactly 1. |
| J4 | confirmed with correction | Same as T1. |
| X1 | confirmed | G(Rv) = η(v) holds to 3.6e−15, and places are space-like from A for h < 1. |
| X2, X3 | confirmed | The cited lines say what is claimed (p02 l.20, p02 VERIFY l.36, p17 VERIFY l.84, l.97). The X2 cite "p13 VERIFY l.163" should be l.20–21. |
| X4, X5 | confirmed | p04 Prop. 2 writes ρ = 1 − 2a; p02 S3e uses ρ for a radius; p07 has E = ρ/κ. |
| X6, X7 | confirmed | σ_c is linear in the loss with u_c independent of it (formula and direct search agree, 4.79529 / 9.59057 / 19.18114). The p10 cite "VERIFY l.722" is l.147. |
| X8 | confirmed | p09 VERIFY l.22/24 and p12 VERIFY l.189–195 (δ_c 12.30 and 5.69; hot point z = 0.350–0.358) say what is claimed. The P6 link is correctly kept as conjecture. |
| X9 | not confirmed as worded; corrected statement below | Variance falls with a throughout (p10 RESULT l.105), so it does not "agree below a·d ≈ 1.5–3.3". |
| X10, X11, X12, X14, X16, X18 | confirmed | These are terminology reconciliations. The cited lines check, including `CURRENT-POSITION.md` l.51, "This is a placement, not a claim of independence". |
| X13 | confirmed with correction | 253 places, connected, ratios 0.25117 and 0.73550, radius 1: all reproduce. "The top surface cell next to A is lit by no place" is a fact of the lattice. In the continuum only A itself is unread (p11 C2c); points arbitrarily near A are lit. |
| X15 | confirmed | This is [INFERENCE] built on p01 VERIFY l.53 and p17 VERIFY S7, and it is consistent with both. |
| X17 | confirmed | W13, W12, W19, W20 and W21 are in ledger rows 256, 257, 264, 266 and 267. The words of W6, W7, W8, W9, W11 and W15–W18 appear in no ledger row and no approval (checked by grep). The ledger is still changing (now 269 lines). |
| CORE | confirmed with correction | p01's run B2 is not a model of CD5: its reflectivity depends on the arrival I. Runs B1, B3, B4 and B5 are models. Three items are misclassified as "core alone". Two cross-package clashes are missing from section B (X19, X20). |
| Citations | confirmed with correction | 6 cited lines are out of range and about 6 more point at the wrong line; the content exists elsewhere in each file. Full errata below. |
| Rule 6 labels | confirmed with correction | j3 opened no source but uses [SOURCE] (T6, T1(d), "What rests on what" on Kirchhoff); it says so honestly in Not done. The T7 metastability clause and T2(iv)'s "loses stability" are presented under [PROVED] with no proof given. |
| Rules 7, 8 | confirmed | There is no "people", "humans", "voters" or "coalitions". "Activation energy" appears only in the sentence saying it is not used. There is no definition of activation, no cylinder, angle test, L3, residual or density lines, and no rule on casts landing on "nothing". |

## Proofs re-derived

**P1 (J1).** The columns of [[ρ, τ], [1 − ρ, 1 − τ]] sum to 1, so out + in = I + Ψ.
J = in − Ψ = (1 − ρ)I + (1 − τ)Ψ − Ψ = (1 − ρ)I − τΨ. With τ = 1 − ρ this gives J = (1 − ρ)(I − Ψ), so its sign is
sign(I − Ψ) whenever ρ < 1. With τ = 1, J > 0 iff I > Ψ/(1 − ρ). This agrees with sign(I − Ψ) for every I iff
ρ = 0, given Ψ > 0. No failing step. [PROVED]

Exact disagreement for τ = 1 with I, Ψ iid Exp(1) and ρ ~ U(0,1). Since P(I < cΨ) = c/(1 + c), the
disagreement is E[1/(2 − ρ) − 1/2] = ln 2 − 1/2 = 0.19315. [PROVED; COMPUTED `v1_split.out`]

**P2 (J2).** Column x of T_B = K̂ᵀBKᵀ sums to
Σ_s(Σ_y K̂(s,y))(BKᵀ)_{sx} ≤ Σ_t colsum(B)_t K(x,t) ≤ k_x.
This uses that K̂, B and K are non-negative; that row sums of K̂ over places are ≤ 1; and that
colsum(B)_t = ρ_t + (1 − ρ_t)colsum(Γ)_t ≤ 1. For a non-negative matrix the spectral radius is at most
the largest column sum (the induced 1-norm), so the radius is ≤ max_x k_x ≤ 1. [PROVED]

With Γ = 0, column sums are Σ_s ρ_s K(x,s) ≤ max ρ · k_x. The bound "≤ max ρ" holds **only when Γ = 0**.

Counterexample to the verdict row's "≤ max ρ for any passive interior": take ρ = 0 everywhere, with all
taken-in energy returned at half height. That is passive (column sums of Γ = 1), and its radius is
1.000000 while max ρ = 0. A local return with Γ = I and ρ = 0.3 also gives radius 1.000000.
[COMPUTED `v2_loop.out`; j3's own output shows the first case]

**P5 (monotone in ρ, Γ = 0).** T_ρ' − T_ρ = K diag((ρ' − ρ)/k̃)Kᵀ ⪰ 0, and Courant–Fischer finishes it.
[PROVED] Check: 40 random pairs ρ ≤ ρ', no order violations among the first 5 values. [COMPUTED]

Carry-over to p06. j3's K has entries 1/d on the strip, so T = Ks diag(ρ/k̃) Ksᵀ with place weight
c_x = 1/d². This is p06's weighting 4 form, which is not product-form (p06 RESULT l.51–60, l.76–79). For
weighting 4, p06 found reordering (l.155). So:
- p06 T2(i), monotonicity, carries over.
- p06 T2(iii)(a), the coupling-graph statements, carries over, because the zero pattern is unchanged.
- p06 T2(iii)(b), simple values, n − 1 sign changes and no reordering, is **not** established for T.

[PROVED for what carries over; [INFERENCE] that (iii)(b) may fail for T, by analogy with weighting 4]

**P3 (J3).**
- Two-arm cast. The across arms from places at height t with D < r ≤ R give π(R² − D²)/2. The down
  arms from places at r = D over h ∈ (t,1) give πD². Divided by the true area 2π√2 D, the sum is
  (R² + D²)/(4√2 D).
- Strip-a. The inner integral ∫ r/(r − c) dr has the closed form (R − r₀) + c ln((R − c)/(r₀ − c)), with
  a logarithmic, integrable singularity at h = t. The amount per unit height is 2πRD + o(D), so the
  density tends to R/√2.

No failing step. [PROVED]

Reproduction:
- 1-D quadrature: 0.7216 / 0.7094 / 0.7071 at t = 0.99 / 0.999 / 0.99999 for R = 1, and 1.4312 / 1.4167 /
  1.4143 for R = 2. This is identical to j3 at the shared points.
- Monte Carlo with 4·10⁶ places agrees within its noise, about 1–2% at t = 0.99.

[COMPUTED `v3b_strip_exact.out`, `v3_narrow.out`]

**P4 (J4).** d(S + u)/dt = A − F − D_int follows by adding the two equations. Integrating over a period,
or at an equilibrium, gives ⟨F⟩ = ⟨A⟩ − ⟨D⟩. [PROVED] RK4 averaged over 101 and 70 whole periods gives
residuals −1.5e−7 and −1.4e−9. The equilibria give ≤ 3.9e−13. The swing (2.8125) and peak/median (5.50)
reproduce. [COMPUTED `v4_ledger.out`]

**P6 (X8 link).** σ_c = λ(u_c − u_a)/(Q w(u_c)), and u_c depends only on B and u_a, so σ_c ∝ λ. A direct
search for the smallest σ with no low steady state agrees to 5 digits. The identification of the loss
with τ = 1 − ρ remains [INFERENCE], as j3 says.

**T7 metastability clause (new proof).** Take the scalar reduction F(a) = −(k/2)a² + T a ln a with
k = q1 − c > 0. Then F′(a) = −ka + T(ln a + 1), which is maximised at a = T/k, where
F′ = T ln(T/k). There are two roots, the smaller a local minimum, iff T > k. A grid search finds a local
minimum at T/k = 1.01 and 2, and none at 0.5 or 0.99. [PROVED, COMPUTED `v5_misc.out`]

If u = a·v with Σ_i v_i ≠ 1, or Σ v ln v ≠ 0, the entropy term adds terms in a and the threshold moves.
So "T > q1 − c" holds for the scalar reduction only. p08 VERIFY l.70–75 says only "for T large
enough".

## Corrected statements (exact)

- **T2 verdict row.** "In energy-normalised form the round trip has spectral radius ≤ max_x k_x ≤ 1 for
  any passive interior, and ≤ max_x k_x · max_s ρ_s when nothing taken in is returned (Γ = 0). So
  switching on needs a place gain g* = 1/radius ≥ 1: places emit more than they get back (a supply),
  or the interior gives back more than it took (a store-paid release)."
- **T2 carry-over.** "p06's T2(i) and T2(iii)(a) carry over to T; T2(iii)(b) does not, because T has the
  non-product place weight 1/d² (p06's weighting 4, for which reordering occurs)."
- **J2 evidence.** "300 random column-stochastic interiors give radius exactly 1, because every column
  of T_B sums to exactly 1 for a lossless medium; this illustrates the bound and does not test it."
- **T1 / J4.** "Equilibrium residuals ≤ 4.3e−14 (LSODA); whole-period averaging (RK4) gives cycle
  residuals 1.5e−7."
- **T7(a).** "In the scalar one-mode reduction F(a) = −((q1 − c)/2)a² + T a ln a, a metastable rest
  exists iff T > q1 − c [PROVED here]; for the full bargain p08 VERIFY establishes only 'for T large
  enough'."
- **T2(iv).** "S7's threshold is where the near-equilibrium branch loses stability" is [INFERENCE].
  p14 RESULT l.43, which j3 cites, is about entropy outflow, not about losing stability.
- **X9.** "Three measures of smearing behave differently:
  - (1) the share leaving the two cast points, 1 − (1 − a)^(d−1), rises with a for all a;
  - (2) entropy of the landing distribution rises up to a·d ≈ 1.5–3.3 (d-dependent: 1.50 at d = 8,
    2.4–2.6 at d = 32–40, 3.33 at d = 256) and then falls;
  - (3) landing variance (asymptotically d(1 − a)/(4a) + O(1)) falls with a throughout.

  Below the entropy peak, (1) and (2) agree and (3) disagrees. Above it, (2) and (3) agree and (1)
  disagrees. Any claim about 'more smearing' must name its measure."

  [COMPUTED `v5_misc.out`: at d = 40 the variance falls 311 → 224 → 171 → 126 → 99 → 80 while the
  entropy rises 2.29 → 3.67 and then falls; the entropy maximum is at a·d = 2.56]
- **X13.** "On the 23-cell lattice without the top row, the top surface cell is lit by no place; in the
  continuum only A itself is unread (p11 C2c)."
- **CORE, consistency.** "p01 `ledger.py` runs B1, B3, B4 and B5 are models of CD1–CD6 + CL1 with
  K-τ = 1. B2 is not, because its reflectivity r(σ)·I/(I + 0.05) depends on the arrival. Either CD5 is
  widened to ρ_s = r(σ_s, I_s), or B2 is dropped from the example." Consistency by example still stands
  on B1.
- **CORE, classification.**
  - T4(a) is a theorem of core + K-τ = 1, not of the core alone; T4(c) is core alone.
  - J2 needs a linear passive interior (B = R + Γ(I − R), which is a closure, not CD5) and K-resp for g*.
    It belongs under "core + named closure".
  - The J3 two-arm formula needs a population assumption (uniform per volume) and the half-per-arm
    landing reading, as well as CD1–CD2.
- **New X19 (missing clash): hardening and hysteresis.**
  - p13 R2-c (RESULT l.19) and p01 R2-check (l.22) say a hardening patch has exactly one globally
    attracting rest state, and that hysteresis comes only with softening.
  - p07 H2 (RESULT l.49, l.78–81) is a hardening law (structure rises with the work taken in) with yield
    ε + ρ². It has three rest states and hysteresis for I in [3.8397, 5.5953]. I reproduced the fold
    points at ρ = 0.113781 and 0.478128. [COMPUTED `v5_misc.out`]

  Reconciled: "Under constant yield per unit work (dσ/dt = k(1 − r(σ))I − λσ, r non-decreasing), the
  rest state is unique. When the yield rises with existing structure (the catalyst of W17, p07's K1 and
  H2), a hardening patch can be bistable with hysteresis. 'Hysteresis needs softening' holds only under
  constant yield." j3's classification of R2 already carries "K-build linear", but section B does not
  name the clash.
- **New X20 (missing unit difference): per unit area.** p05 RESULT l.102–103 writes "per unit surface"
  as T/(2πD) = (R² + D²)/(4D), which divides by the horizontal circumference. j3 divides by the true
  slant area 2π√2 D and gets (R² + D²)/(4√2 D). The two differ by the factor √2 and both are
  arithmetically right. Every "per unit surface" figure must say which measure it uses.

## Citation errata (content exists, line is wrong)

| j3 cites | actual line |
|---|---|
| p14 VERIFY l.675 (A5, W − ΔF_eq) | l.57 |
| p14 VERIFY l.677 (FitzHugh–Nagumo band 0.3245–0.3313) | l.59 |
| p14 VERIFY l.680 (A2 correction) | l.62 |
| p10 VERIFY l.722 (threshold falls faster than linearly) | l.147 |
| p06 VERIFY l.668 (non-symmetric onset 1/radius) | l.98–104 |
| p11 VERIFY l.119 (removal envelope rate) | l.34 |
| p13 VERIFY l.158 (continuity of r) | l.39 and l.207 (l.158 is the 1/d asymptote) |
| p13 VERIFY l.162 (1/d asymptotic) | l.157–158 |
| p13 VERIFY l.163 (forward-only walk, reflected share never returns) | l.20–21 |
| p03 VERIFY l.275 (Lorentz group fixing A, M(K) ≤ 1) | l.36, l.195–209 |
| p03 VERIFY l.277 (shell correction) | l.38, l.285 |

All other cited lines say what j3 says they say (`v_cites.out`).

## Sources

I opened no primary source in full.
- **Kirchhoff's law.** The paper-search tool returned secondary statements: Narayanan, Ramanagopal and
  Narasimhan, "Dual Band Thermal Videography", CVPR 2026, snippet only. It writes the surface output as
  ε Φ_s + (1 − ε) Φ_b, which is the split out = ρI + (1 − ρ)Ψ, so the form of T4(b). It does not state
  the conditions (linearity, reciprocity, local equilibrium). [SOURCE, snippet only]
- **Sal'nikov.** I could not check it: web search was out of credits and the paper index returned
  nothing relevant.

The confirmations of these sources therefore rest on the wave-1 checkers (p12 VERIFY, p13 VERIFY).
j3's [SOURCE] labels should read "[SOURCE via pNN, confirmed by its checker]".

## Not done

- I did not test minimality of the core by deleting items.
- I did not re-run any wave-1 script except p01's code, which I read to check CD5.
- I read the Lean only by `grep` for the names cited.
- I did not open Sal'nikov, FitzHugh–Nagumo, Semenov or Poincaré–Bendixson sources.
