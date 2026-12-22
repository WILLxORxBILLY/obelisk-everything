# P vs NP Cycle-4 Report: Obelisk Force-Closure, Cubic Set-Disjointness Forcing Past $\delta = \lceil \log_2 m \rceil$, Unrestricted-Depth Multi-Cut Linear-in-$M$ Width, and Complete Rival Elimination

**Workspace Folder:** `/Users/will/Developer/obelisk-v6-wt/pnp-cycle4/`

## Artifacts
- `audit_cycle4_force_closure.py` · `audit_cycle4_force_closure.out` — Small-case exhaustive witness verification, rival falsification suite ($B_c(A)$, $Q_s$, Dead-Route C1 $F_{\mathrm{cocycle}}$), and quantitative binomial threshold calculator (`exit_code: 0`, `17.41s`).
- `ForceClosureMultiCut.lean` · `ForceClosureMultiCut.lean.out` — `4,537` lines of Lean `4.36.0` (`arm64-apple-darwin24.6.0`, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), compiled single-core via `lean -j1 -DwarningAsError=true` with `set_option autoImplicit false`, `exit_code: 0`, `0` warnings, and `34` headline theorems audited via `#print axioms`.
- `verify.sh` — Self-contained prohibited-keyword audit, small-case falsification check, single-core `-DwarningAsError=true` Lean 4.36.0 compiler invocation, and multi-line `#print axioms` footprint verifier.

## 1. Architectural Shift: Breaking Cycle 3's $\delta = \lceil \log_2 m \rceil$ Barrier via Obelisk Force-Closure

In Cycle 3 (`QueryMixingDepth.lean`), `tightness_identity_decider_depth_log` and `linear_subspace_indicator_decider` (Dead-Route C1) exposed why single-cut rank on `uniqueInst` stalled at query-mixing depth $\delta = \lceil \log_2 m \rceil$:
1. **Singleton Witness Bottleneck ($n_U = m$):** Restricting formula instances to singletons `uniqueInst x` ($x \in \{0,1\}^m$) capped the query-side dimension at $n_U = m = \Theta(M^{1/3})$, where $M = 8\binom{m}{3}$ is the primary input bit-length. At $\delta = \lceil \log_2 m \rceil$, $2^\delta \ge m$ and an $(m - 1)$-AND tree saturates all $2^m$ rows with `formulaChangeCount = 0`.
2. **Power-of-Two Cocycle Vulnerability (Dead-Route C1):** On the `SQS(m)` parity-cocycle subspace $\{105, 150\}^t$, the satisfying locus had cardinality $2^r$, enabling an affine-subspace indicator $F_{\mathrm{cocycle}}(w) = [H w = c]$ to decide $S_m$ using at most $t - m < M/8$ `.change` gates.

Cycle 4 overcomes both obstructions strictly inside Obelisk's force logic (`ForceDictionary`, `Calculus`, `Asymptotic`, `ObeliskFrontierDualityAndTransvection`, `UnifiedComplexityDuality`):
- **3-Uniform Exact-One Force-Closure Chains (`exactOneChainSat`):** For any block size $s \ge 3$, $s - 2$ 3-uniform constraints on $2s - 3$ vertices ($s$ primary vertices $u_0, \dots, u_{s-1}$ and $s - 3$ prefix-OR auxiliaries $p_0, \dots, p_{s-4}$) force $x$ onto the exact $s$-element one-hot locus `oneHotChainAssign s i` (`exactOneChainSat_iff`). Every auxiliary wire is deterministically synthesized by `ObeliskDictionary.deriveFormula` with **zero `Classical.choice`** (`exactOneChain_deriveFormula_choiceFree`) and derived via `LogicOfSigns.Derives` (`exactOneChain_forceClosure_derives`).
- **Cubic Witness Amplification ($D = s^3 = \Theta(M)$):** Producting three independent force-closed Exact-One chains ($V_1 \cup P_1, V_2 \cup P_2, V_3 \cup P_3$) with twin copy $V'_3$ ($w'_k = w_k$) on $m = 7s - 9$ vertices (and with three twin copies $V'_1, V'_2, V'_3$ plus zero-pinned padding $Z$ on $m = 12s - 18$ vertices for balanced majority multi-cuts) yields $s^3$ canonical witnesses $(i, j, k) \in [s]^3$. Gating $(i, j, k)$ on disjoint 3-uniform hyperedges `{u_i, v_j, w_k}` and `{u_i, v_j, w'_k}` (or `{u'_i, v'_j, w'_k}`) embeds the $2^{s^3} \times 2^{s^3}$ subset-incidence operator `subsetIncidence (s^3)` with **zero** wiring `.change` gates, `eval_L = true`, full flip-sensitivity `cardE = m`, and odd satisfying cardinalities $3^{s^3} \equiv 4^{s^3} - 3^{s^3} \equiv 1 \pmod 2$.

## 2. Kernel-Verified Lean 4.36.0 Theorems (`ForceClosureMultiCut.lean`)

Hygiene audit (`verify.sh`): zero prohibited keywords, `set_option autoImplicit false`, `-j1 -DwarningAsError=true`. `exactOneChain_deriveFormula_choiceFree` depends strictly on `[propext, Quot.sound]` (**zero `Classical.choice`**); all remaining 33 audited theorems depend strictly on `[propext, Classical.choice, Quot.sound]`.

| Theorem (`ObeliskPvsNP.Cycle4.*`) | Statement & Complexity Consequence |
| :--- | :--- |
| `exactOneChainSat_iff` | For $s \ge 3$ and $x : \mathrm{Fin}(2s - 3) \to \mathrm{Bool}$, `exactOneChainSat hs x = true ↔ ∃ i : Fin s, x = oneHotChainAssign s i`. |
| `exactOneChain_deriveFormula_choiceFree` | **Choice-free (`[propext, Quot.sound]`):** `ObeliskDictionary.deriveFormula` synthesizes an explicit `ObeliskDictionary.Formula s` computing every wire `idx : Fin (2s - 3)` from the $s$ primary reads. |
| `exactOneChain_forceClosure_derives` | Couples `deriveFormula` synthesis with `LogicOfSigns.Derives S_prim (fun x => x.1 idx)` on `{ x // exactOneChainSat hs x = true }`. |
| `card_subsetIncidence_true` | $|\{(\alpha, u) \in (\{0,1\}^D)^2 \mid \mathrm{subsetIncidence}\;D\;\alpha\;u = \mathrm{true}\}| = 3^D$. |
| `sum_subsetIncidence_zmod2_eq_one` | $\sum_{(\alpha, u)} \mathrm{boolToZ2}(\mathrm{subsetIncidence}\;D\;\alpha\;u) = 1$ in `ZMod 2` ($3^D \equiv 1 \pmod 2$). |
| `sum_not_subsetIncidence_zmod2_eq_one` | For $D \ge 1$, $\sum_{(\alpha, u)} \mathrm{boolToZ2}(!\mathrm{subsetIncidence}\;D\;\alpha\;u) = 1$ in `ZMod 2` ($4^D - 3^D \equiv 1 \pmod 2$). |
| `subsetIncidence_rows_pairwise_separated` | Every pair of distinct rows $\alpha_1 \ne \alpha_2 \in \{0,1\}^D$ is separated by an explicit query $u$ for both `subsetIncidence D` and `!subsetIncidence D`. |
| `subsetIncidence_mixedRect_obstruction` | Every coordinate $e : \mathrm{Fin}\;D$ witnesses `Lane3.ObeliskFrontier.mixedRect = true`, refuting XOR-affine separability (`obelisk_mixed_rectangle_characterization_and_approval_obstruction`). |
| `eval_S_cubicQueryInst` | For $s \ge 3$, the 0-AND coordinate-copying embedding on $m = 7s - 9$ vertices satisfies `eval_S (cubicQueryInst hs α u) = !subsetIncidence (s^3) α u`. |
| `eval_L_cubicQueryInst` | `eval_L (cubicQueryInst hs α u) = true` for all $\alpha, u : \mathrm{Fin}(s^3) \to \mathrm{Bool}$. |
| `cardE_cubicQueryInst` | `cardE (cubicQueryInst hs α u) = 7s - 9` (100% vertex flip-sensitivity) for all $\alpha, u$. |
| `eval_K_cubicQueryInst` | For all $k < 7s - 9$, `eval_K k (cubicQueryInst hs α u) = subsetIncidence (s^3) α u`. |
| `eval_K_cubicForce_binom_lower_bound` | Any `Decider` computing `eval_K k` ($k < 7s - 9$) satisfies $2^{s^3} \le \sum_{j=0}^{2^\delta} \binom{s^3 + 1 + p}{j}$. |
| `eval_S_cubicForce_binom_lower_bound` | Any `Decider` computing `eval_S` on $7s - 9$ vertices satisfies $2^{s^3} - 1 \le \sum_{j=0}^{2^\delta} \binom{s^3 + 1 + p}{j}$. |
| `eval_S_no_poly_quadratic_exp_queryMixing_depth` | Superpolynomial `deciderFormulaChangeCount` lower bound for `eval_S` across all depths satisfying $2^\delta \le c_{\mathrm{mult}} s^2$ (covering $\delta = \lceil \log_2 m \rceil$ through $2\lceil \log_2 m \rceil$). |
| `eval_K_no_poly_quadratic_exp_queryMixing_depth` | Same superpolynomial `deciderFormulaChangeCount` lower bound for `eval_K k` ($k < 7s - 9$) whenever $2^\delta \le c_{\mathrm{mult}} s^2$. |
| `eval_S_and_K_no_poly_any_subcubic_exp_queryMixing_depth` | For **every** rational exponent $a/b < 3$ ($0 < b, a < 3b$), superpolynomial `deciderFormulaChangeCount` lower bound for both `eval_S` and `eval_K k` across all $2^\delta \le C_\delta t^a$ ($\delta \le (3 - \varepsilon)\log_2 m$). |
| `tightness_subset_decider_depth_log` | **Dead-Route C2 / Single-Cut Sharpness:** For $D = 2^k$, `subsetIncidence (2^k)` is computable by a `Decider (2 * 2^k)` with `formulaChangeCount = 0`, `changeCount = 2 * 2^k - 1`, and `mixDepth ≤ k`. |
| `unrestricted_depth_cubic_panelCost_lower_bounds` | **Unrestricted depth ($\delta = \infty$):** On `Instance (7s - 9)`, $2s^3 - 1 \le D.\mathrm{changeCount}$, $2s^3 - 1 \le \mathrm{PanelCost.J}\;1$, and $\mathrm{PanelCost.E}\;\mathrm{budget}\;w = 1$ whenever $0 < w$ and $\mathrm{budget} + 2^w < 2s^3$. |
| `unrestricted_depth_cubic_feedbackRank_ge` | **Unrestricted `{⊕, ∧, 1}` DAGs:** Every unique-solution `FactoredDAG` computing `eval_S` or `eval_K k` on `Instance (7s - 9)` satisfies $2s^3 - 2 \le p_{\mathrm{fb}} = \Omega(M)$. |
| `cubicForce_kills_Bc_rival_all_backgrounds` | **Rival $B_c(A)$ Elimination:** For all $c + 1 < s^3$ and every background $b_{\mathrm{bg}}$, constructs a $2(s^3 - c - 1)$-subcube at `tripleDist ≥ c + 1` from $b_{\mathrm{bg}}$ embedding `(!)subsetIncidence`, refuting every bounded-syndrome detector $B_c$. |
| `quadPoly_slice_rank_and_elimination` | **Rival $Q_s$ Elimination:** Fixed-$u$ slices of any degree-$\le 2$ `ZMod 2` polynomial have `finrank ≤ s^3 + 3` and full-cube sum $0 \ne 1$, refuting all quadratic polynomials $Q_s$. |
| `affine_subspace_card_zero_or_two_pow` | Every affine subspace $\{z : \mathrm{Fin}\;M \to \mathrm{ZMod}\;2 \mid \Lambda z = t\}$ has cardinality $0$ or $2^{\mathrm{finrank}(\ker \Lambda)}$. |
| `affine_subspace_indicator_cannot_compute_S_or_K` | **Dead-Route C1 ($F_{\mathrm{cocycle}}$) Elimination:** Neither `[H w = c]` nor `![H w = c]` (for any codimension $d$) can compute `eval_S` or `eval_K k` on `Instance (7s - 9)`, since $3^{s^3}$ and $4^{s^3} - 3^{s^3}$ are odd $> 1$. |
| `eval_S_cubicMajInst` · `eval_L_cubicMajInst` · `cardE_cubicMajInst` · `eval_K_cubicMajInst` | On `majN s = 12s - 18` vertices ($s \ge 4$), `cubicMajInst` embeds `!subsetIncidence (s^3)` in `eval_S` and `subsetIncidence (s^3)` in `eval_K k` ($k < 12s - 18$) with `eval_L = true` and `cardE = 12s - 18`. |
| `cubic_majority_cut_embeds_S_and_K` | Lifts `cubicMajInst` by $S_{12s - 18}$ vertex-permutation equivariance to **all** $L = \binom{12s - 18}{6s - 9}$ balanced majority triple-cuts $C \in \mathrm{majorityTripleCutFamily}(6s - 11)$ ($|C| = |C^c|$). |
| `eval_S_and_K_cubic_majority_cut_crossChange_ge` | Across **every** balanced majority cut $C$, any unrestricted-depth `Decider` computing `eval_S` or `eval_K k` satisfies $s^3 \le 2 \cdot c_{\mathrm{cross}}(C) + 1$ ($c_{\mathrm{cross}}(C) \ge \lfloor s^3 / 2 \rfloor = \Omega(M)$). |
| `eval_S_and_K_cubic_simultaneous_multicut_reuse_bound` | Under per-gate cut-reuse bound $\kappa$, $\binom{12s - 18}{6s - 9}(s^3 - 1) \le 2 \kappa \cdot D.\mathrm{changeCount}$ for any unrestricted-depth `Decider` computing `eval_S` or `eval_K k`. |
| `row_separated_cut_encoder_width_lt_forces_entropy_one` | Any row-separated $2^D \times 2^D$ operator forces `Asymptotic.E = 1` and `cutE budget w = 1` for all cross-cut widths $w < D$ and all internal `.change` budgets. |
| `cubic_majority_cut_panelCost_entropy_one` | Across **all** $\binom{12s - 18}{6s - 9}$ balanced majority triple-cuts and all internal budgets `budget : ℕ`, `cutE budget w = 1` for every width $w < s^3 = \Theta(M)$. |
| `cycle4_force_closure_master_synthesis` | End-to-end master synthesis joining choice-free force-closure synthesis, sub-cubic superpolynomial depth lower bounds, unrestricted-depth `PanelCost.J 1 ≥ 2s^3 - 1`, balanced multi-cut `cutE = 1` ($w < s^3$), and `UnifiedComplexityDuality.bridge1a_superpoly_panelCost_separates_ClassP_ClassNP`. |

## 3. Small-Case & Rival Falsification Receipts (`audit_cycle4_force_closure.out`)

1. **Exact-One Chain Determinism ($s = 3 \dots 7$):** Verified `#SAT = s / 2^{2s-3}`, zero twin collisions on all $s - 3$ prefix-OR auxiliaries, and `cardE = 2s - 3`.
2. **Full-Hypercube Brute-Force Verification ($s = 3, 4$):**
   - $s = 3$ ($N_v = 12, M = 1{,}760, D = 27$, all $2^{12} = 4{,}096$ assignments checked) and $s = 4$ ($N_v = 19, M = 7{,}752, D = 64$, all $2^{19} = 524{,}288$ assignments checked): `eval_S = !subsetIncidence`, `eval_L = 1`, `cardE = N_v`; on $D_0 = 6$ ($64 \times 64$), $\operatorname{rk}_{\mathbb{F}_2}(K) = 64$, $\operatorname{rk}_{\mathbb{F}_2}(S) = 63$, `#1(K) = 3^6 = 729` (odd), `#1(S) = 3{,}367` (odd).
   - Balanced majority cut at $s = 4$ ($m = 30, |C| = |C^c| = 2{,}030, D = 64$): zero cross-cut collisions, `eval_L = 1`, `cardE = 30/30`.
3. **Rival Elimination Receipts:**
   - **$B_c(A)$ ($c = 10$):** Minimum triple-Hamming distance $\ge 11$ across all-zero (`27`), random dense (`218`), and adapted-`(0,0)` (`11`) backgrounds; $B_c$ is constant on $4{,}096/4{,}096$ subcube points where $\operatorname{rk}_{\mathbb{F}_2}(\mathrm{eval}_K) = 64$.
   - **$Q_s$ (degree-$\le 2$ over $\mathbb{F}_2$):** Empirical slice-space rank on $D_0 = 6$ is $7 \le D_0 + 2 = 8$ against $\operatorname{rk}_{\mathbb{F}_2}(\mathrm{eval}_S) = 63$ and $\operatorname{rk}_{\mathbb{F}_2}(\mathrm{eval}_K) = 64$.
   - **Dead-Route C1 ($F_{\mathrm{cocycle}}$):** On $D_0 = 6$ ($4{,}096$ points), nearest power of two to $729$ ($512$ or $1{,}024$) forces $\ge 217$ errors for every affine-subspace indicator of any codimension $d$; nearest power of two to $3{,}367$ forces $\ge 729$ errors; `mixedRect = true` on $6/6$ coordinates.
4. **Concrete Formula-AND Lower Bounds $p_{\min}$ AT and ABOVE Cycle 3's $\delta = \lceil \log_2 m \rceil$ Barrier:**

| $s$ | $m = 7s - 9$ | $M = 8\binom{m}{3}$ | $D = s^3$ | $\delta$ | Regime vs $\lceil \log_2 m \rceil$ | Cycle-3 $p_{\min}$ | Cycle-4 $p_{\min}$ |
| ---: | ---: | ---: | ---: | ---: | :--- | ---: | ---: |
| 6 | 33 | 43,648 | 216 | 5 | $\delta = \lceil \log_2 m \rceil$ | 0 | 1,175 |
| 8 | 47 | 129,720 | 512 | 6 | $\delta = \lceil \log_2 m \rceil$ | 0 | 5,835 |
| 12 | 75 | 540,200 | 1,728 | 7 | $\delta = \lceil \log_2 m \rceil$ | 0 | 558,313 |
| 16 | 103 | 1,414,808 | 4,096 | 7 | $\delta = \lceil \log_2 m \rceil$ | 0 | 207,599,703,325 |
| 16 | 103 | 1,414,808 | 4,096 | 9 | $\delta = \lceil \log_2 m \rceil + 2$ | 0 | 44,759 |
| 24 | 159 | 5,258,872 | 13,824 | 8 | $\delta = \lceil \log_2 m \rceil$ | 0 | $1.721 \times 10^{18}$ |
| 32 | 215 | 13,066,840 | 32,768 | 8 | $\delta = \lceil \log_2 m \rceil$ | 0 | $\ge 2^{128.0}$ |
| 32 | 215 | 13,066,840 | 32,768 | 12 | $\delta = 2\lceil \log_2 m \rceil - 4$ | 0 | 355,508 |
| 64 | 439 | 112,036,312 | 262,144 | 14 | $\delta = 2\lceil \log_2 m \rceil - 4$ | 0 | 394,892,747 |

5. **Unrestricted-Depth ($\delta = \infty$) Multi-Cut Bounds vs $F_{\mathrm{conj}}$ & $F_{\mathrm{multi}}$:**
   Per-cut `c_cross ≥ ⌊s^3 / 2⌋` (`32` at $s = 4$, `256` at $s = 8$, `2,048` at $s = 16$) eliminates $O(m)$-AND $F_{\mathrm{conj}}$ for all $s \ge 4$ and $O(m^2)$-AND $F_{\mathrm{multi}}$ for $s \ge 190$, while `PanelCost.J 1 ≥ 2s^3 - 1` and `p_fb ≥ 2s^3 - 2` enforce $\Omega(M)$ unrestricted multiplicative complexity.

## 4. Dead-Route Update & Exact Cycle-5 Frontier

- **Dead-Route C1 Defeated, Dead-Route C2 Logged:** Cycle 3's C1 (`F_cocycle`) is eliminated across all codimensions $d$ by `affine_subspace_indicator_cannot_compute_S_or_K`. Cycle 4 logs **Dead-Route C2 (`tightness_subset_decider_depth_log`)**: across any single fixed $(A \mid u)$ cut of dimension $D \le M$, query-mixing rank saturates at $\delta = \lceil \log_2 D \rceil \le \lceil \log_2 M \rceil \approx 3\log_2 m$ with $2D - 1 = O(M)$ `.change` gates and `formulaChangeCount = 0`.
- **Exact Cycle-5 Target ($\Omega(M) \mapsto \omega(\mathrm{poly}(M))$ via Cut-Reuse Decay $\kappa / L \to 0$):**
  Cycle 4 upgrades every unrestricted-depth ($\delta = \infty$) lower bound—`PanelCost.J 1`, `FactoredDAG` feedback rank `p_fb`, per-cut `deciderCrossChangeCount`, and cross-cut width $w$ where `cutE budget w = 1`—from Cycle 2–3's $\Theta(M^{1/3})$ barrier to the **linear-in-$M$ barrier $\Theta(s^3) = \Theta(M)$** across all $L = \binom{12s - 18}{6s - 9}$ balanced majority cuts simultaneously. Because an unrestricted `.change` gate over arbitrary global XOR linear forms can currently contribute to up to $\kappa \le L$ cuts in `eval_S_and_K_cubic_simultaneous_multicut_reuse_bound` ($L(s^3 - 1) \le 2\kappa \cdot D.\mathrm{changeCount}$), dividing by the trivial worst-case $\kappa \le L$ yields $\Omega(M)$. Proving `PanelCost.J 1 > C_0 (M + 1)^k` (the exact hypothesis of `UnifiedComplexityDuality.bridge1a_superpoly_panelCost_separates_ClassP_ClassNP`) reduces cleanly in Cycle 5 to bounding effective per-gate multi-cut reuse $\kappa_{\mathrm{eff}} \ll L / \mathrm{poly}(M)$ (or superlinear `FactoredDAG` Jacobian/fibre magnification when a polynomial-size $\{ \oplus, \wedge, 1 \}$ DAG must simultaneously realize rank-$2^{\Theta(M)}$ mixed-rectangle operators across $2^{\Theta(M^{1/3})}$ incompatible balanced cuts).
