# P vs NP Cycle-3 Report: Query-Mixing Nonlinear Depth Superpolynomial Lower Bounds, Cocycle-Subspace Sharpness, and $\log_2 m$ Depth Tightness

**Workspace Folder:** `/workspace/pnp-cycle3/`

## Artifacts
- `audit_cycle3_pnp.py` · `audit_cycle3_pnp.out` — Small-case & adversarial verification script and saved output.
- `QueryMixingDepth.lean` · `QueryMixingDepth.lean.out` — 1,768 lines of Lean 4.36.0 (`leanprover/lean4:v4.36.0`, `-j1 -DwarningAsError=true`, exit code 0, 0 warnings, 51 theorems total, 19 headline theorems audited via `#print axioms`).

---

## 1. Kernel-Verified Lean 4.36.0 Theorems (`QueryMixingDepth.lean`)

Built directly on `ObeliskV6.Analysis.Information.SignCircuitCut` (`Prog`, `Decider`, `otherOp`, `changeOp`). Hygiene check: zero `sorry`, `admit`, `native_decide`, `unsafe`, `extern`, `implemented_by`, `csimp`, custom `axiom`, or check-skipping `set_option`. All 19 audited headline theorems depend strictly on `[propext, Classical.choice, Quot.sound]`:

| Theorem (`ObeliskPvsNP.Cycle3.*`) | Statement |
| :--- | :--- |
| `subsetMat_sq_eq_one` | The $2^m \times 2^m$ subset-incidence matrix $Z_{u,x} = [u \subseteq x]$ satisfies $Z^2 = I$ over `ZMod 2`. |
| `subsetMat_rows_span_top` | The rows of $Z$ span the entire space `(Fin m → Bool) → ZMod 2`. |
| `finrank_ge_of_subsetMat_rows` | Any `ZMod 2`-subspace containing all rows of $Z$ has `finrank ≥ 2^m`. |
| `finrank_ge_of_jXorSubsetMat_rows` | Any `ZMod 2`-subspace containing all rows of $J \oplus Z$ has `finrank ≥ 2^m - 1`. |
| `eval_S_queryEmbed_uniqueInst` | For $m \ge 3$, the 0-AND coordinate-copying wiring `queryEmbed hm A u : Instance (m + 1)` satisfies `eval_S (queryEmbed hm (uniqueInst x) u) = [u ⊆ x]`. |
| `eval_L_queryEmbed_uniqueInst` | `eval_L (queryEmbed hm (uniqueInst x) u) = true` for all $x, u$. |
| `cardE_queryEmbed_uniqueInst` | `m ≤ cardE (queryEmbed hm (uniqueInst x) u)` for all $x, u$. |
| `eval_K_queryEmbed_uniqueInst` | For all $k < m$, `eval_K k (queryEmbed hm (uniqueInst x) u) = ![u ⊆ x]`. |
| `finrank_monomialSpan_le` | `Module.finrank (ZMod 2) (monomialSpan B d) ≤ ∑ j ∈ range (d + 1), Nat.choose N j`. |
| `decider_queryMixing_basis_and_span` | Every `SignCircuitCut.Decider` evaluated through a coordinate-copying `(A, u)` wiring with `p = deciderFormulaChangeCount wMap D` formula-only `.change` gates and query-mixing depth `δ = deciderMixDepth wMap D` (unlimited `u`-only `.change` gates and unlimited `.other`/XOR gates are free) has all fixed-`u` slices inside `monomialSpan B (2^δ)` for a single `u`-independent basis `B` of size `nA + p`. |
| `eval_S_queryMixing_binom_lower_bound` | For $m \ge 3$, any `Decider` computing `eval_S (m + 1)` satisfies $2^m \le \sum_{j=0}^{2^\delta} \binom{8\binom{m}{3} + p}{j}$. |
| `eval_K_queryMixing_binom_lower_bound` | For $m \ge 3, k < m$, any `Decider` computing `eval_K k` on $m + 1$ variables satisfies $2^m - 1 \le \sum_{j=0}^{2^\delta} \binom{8\binom{m}{3} + p}{j}$. |
| `sum_choose_le_pow` | $\sum_{j=0}^d \binom{N}{j} \le (N + 1)^d$ for all $N, d \in \mathbb{N}$. |
| `eval_S_queryMixing_pow_lower_bound` | $2^m \le (8\binom{m}{3} + p + 1)^{2^\delta}$ for any `Decider` computing `eval_S (m + 1)`. |
| `eval_K_queryMixing_pow_lower_bound` | $2^m - 1 \le (8\binom{m}{3} + p + 1)^{2^\delta}$ for any `Decider` computing `eval_K k` ($k < m$). |
| `eval_S_no_poly_constant_queryMixing_depth` | For every `C deg δ : ℕ`, for all sufficiently large $m$, no `Decider` of query-mixing depth $\le \delta$ computing `eval_S (m + 1)` has $p \le C (8\binom{m}{3} + 1)^{\mathrm{deg}}$. |
| `eval_K_no_poly_constant_queryMixing_depth` | Same superpolynomial lower bound for `eval_K k` ($k < m$) at any constant query-mixing depth $\delta$. |
| `linear_subspace_indicator_decider` | **Sharpness / Dead-Route C1:** Any codimension-$d$ linear subspace indicator on $t$ bits is computable by a `Decider t` with `changeCount ≤ d`. |
| `tightness_identity_decider_depth_log` | **Depth Tightness Witness:** For every $k \in \mathbb{N}$ ($n = 2^k$), the full-rank $2^n \times 2^n$ identity matrix $(a, u) \mapsto [a = u]$ is computable by a `Decider (2 * 2^k)` with `formulaChangeCount = 0`, `changeCount = 2^k - 1`, and `mixDepth ≤ k = log₂ n`. |

---

## 2. Small-Case & Adversarial Python Verification (`audit_cycle3_pnp.py` / `.out`)

- **Query-Mixing Embedding ($m = 3, 4, 5, 6$):** Exhaustively checked `eval_S = [u ⊆ x]`, `eval_L = 1`, `cardE = m`, `eval_K = 1 ⊕ [u ⊆ x]`, $Z^2 = I_{2^m}$, $\operatorname{rank}_{\mathbb{F}_2}(Z) = 2^m$, and $\operatorname{rank}_{\mathbb{F}_2}(J \oplus Z) = 2^m - 1$ (checked for $m = 1 \dots 8$).
- **Dead-Route C1 (`F_cocycle` on `SQS(m)` parity-cocycle subspace):** Verified on $m = 4, 6, 8$ that the parity-cocycle subspace $\{105, 150\}^t$ has $\dim(\operatorname{im} \partial_2^*) = m$ and codimension $t - m$, so a linear-size global-XOR-hash conjunction `F_cocycle` using $t - m - 1 < M / 8$ AND gates ($13$ ANDs at $m=6, M=160$; $47$ ANDs at $m=8, M=448$) matches $S_m$ on 100% of tested parity-cocycle instances ($16/16$ at $m=4$, $264/264$ at $m=6$, $456/456$ at $m=8$), while failing on the $m=3 \to 4$ unique-solution query-mixing family ($27/64$ agree).
- **Concrete Lower-Bound Numbers:** At $m = 128$ ($M = 2{,}731{,}008$), $\delta = 2$ forces $M + p \ge 9.51 \times 10^9$ ($3.48 \times 10^3 M$); at $m = 256$ ($M = 22{,}108{,}160$), $\delta = 3$ forces $M + p \ge 1.62 \times 10^{10}$ ($7.31 \times 10^2 M$).

---

## 3. Exact Remaining Gap for Cycle 4

1. **Unrestricted Query-Mixing Depth ($\delta \ge \lceil \log_2 m \rceil$):** `tightness_identity_decider_depth_log` proves that rank across the single $(A \mid u)$ cut cannot push past $\delta = \lceil \log_2 m \rceil$ (where $2^\delta \ge m$ and a single $(m-1)$-AND equality tree achieves full rank $2^m$). Any superpolynomial bound for unrestricted `SignCircuitCut.Decider` (needed to trigger `UnifiedComplexityDuality.bridge1a_superpoly_panelCost_separates_ClassP_ClassNP`) must break past $\delta = \Omega(\log m)$.
2. **Dead-Route C1 Logged:** `linear_subspace_indicator_decider` and `F_cocycle` prove that no superlinear bound can be extracted solely from evaluations of $S_m$ on the `SQS(m)` parity-cocycle subspace $\{105, 150\}^t$, despite its $2^{0.5874 m}$ simultaneous rank across all balanced block cuts.
3. **Sub-logarithmic Depth Schedule:** `eval_S_queryMixing_binom_lower_bound` already holds for all $\delta$ (including $\delta(m) = o(\log m)$); only the explicit asymptotic corollary was stated for constant $\delta$.
