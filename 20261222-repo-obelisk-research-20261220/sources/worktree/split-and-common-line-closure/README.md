# Split-Row & Degenerate Common-Line Closure (`split-and-common-line-closure`)

Self-contained, cold-compiled Lean 4.36.0 (`0` errors, `0` warnings, `0` `sorryAx`), full-block numerical matrix verification, and native `obelisk-core` / `obelisk-local` SHA-256 suite resolving and structurally narrowing the two remaining open branches of three-mode fermionic quadratic recovery ($F = S(A) - S(B) - c(3 - \langle H \rangle) \le 0$, $c = C_{\mathrm{occ}}\ln 2$) at reservoir ranks $(3, 4)$ documented in `../lowrank-three-reduction/remaining-branches/report.md` (with `../lowrank-three-reduction/`, `../lowrank-three-closure/`, and `obelisk-v7` kept strictly read-only).

---

## 1. Executive Summary of Proved Theorems

At reservoir ranks $(3, 4)$ ($U = \operatorname{supp} C \subset \mathbb{C}^4$, $\dim U = 3$, $e \in U^\perp$, $\|e\| = 1$), `../lowrank-three-closure/` reduced all non-Gaussian six-sector minimizers to two minimum-rank parity corners $(r_+, r_-) \in \{(4, 4), (2, 5)\}$ ($r_+^2 + r_-^2 \in \{32, 29\}$), where the signal partial trace $\operatorname{Tr}_B : \operatorname{Herm}(\mathcal{V}_+) \oplus \operatorname{Herm}(\mathcal{V}_-) \to \operatorname{Herm}(\mathbb{C}^4) \oplus \operatorname{Herm}(\mathbb{C}^4)$ ($32$ real dimensions) must be injective ($\operatorname{rank}_{\mathbb{R}} \operatorname{Tr}_B = r_+^2 + r_-^2$).

### Pillar I — Ground-State Resolvent Pinning & Dual Parity-Leakage Annihilation in the Split Case ($P_U A e = 0$)
1. **Exact $U(1)_e$ Block Decoupling**: Matched $SU(4)$ rotations $S(t) = e^{it} P_U + e^{-3it} P_e$ split the $28 \times 28$ compressed odd slack orthogonally into $M_{-, 0}$ ($19$D), $M_{-, +4}$ ($6$D), and $M_{-, -4}$ ($3$D).
2. **Ground-State Resolvent Positivity (`split_ground_state_resolvent_pinning`)**: Because $\operatorname{tr} X = \operatorname{tr} Y = 0$ identically on $M_{-, +4}$, $M_{\mathrm{odd}} \succeq 0$ upgrades the scalar determinant equation $\det(A_U + b I_3 - (C + d I_3)^{-1}) = 0$ of `remaining-branches/report.md` §1 to **operator positive semidefiniteness**:
   $$M_e := A_U + b I_3 - (C + d I_3)^{-1} \succeq 0, \qquad b = -\lambda_{\min}\!\left(A_U - (C + d I_3)^{-1}\right), \qquad d_4 := \dim\ker M_e \in \{1, 2, 3\},$$
   unconditionally excluding all excited determinant roots.
3. **Dual Parity-Leakage Annihilation (`split_charge_minus4_leakage_annihilation`, `split_even_row_e_annihilation`)**: Zero leakage ($\Pi_{U^\perp} X = x \Pi_{U^\perp}$ and $W(Q) \in \Lambda^2 U$) annihilates the entire odd charge-$-4$ kernel ($K_{-, -4} = \{0\}$), forces $\operatorname{tr}(X_{UU}) = 0$ on $K_{-, 0}$, forces **$e^* P = 0$ on every zero-leakage even kernel vector $(P, Q) \in K_+$**, and splits the $6 \times 6$ even Schur complement into $K_{\Lambda^2 U} \oplus K_{e \wedge U}$ with $K_{e \wedge U} \succ 0$ strictly positive definite.

### Pillar II — Universal $26 + 2 d_4$ Signal Partial-Trace Rank Theorem & $(3, 2)$ Cross-Block Deficit
1. **Universal Entangled Signal Rank Bound (`split_universal_signal_trace_rank_bound`)**: Because $e^* P = 0$ across all of $K_+$ (zero even contribution to the $6$-real-dimensional $(U, e)$ off-diagonal of $\rho_{A,+}$) and $P_U X e \in \ker M_e$ across all of $K_-$, **for ANY subspaces $\mathcal{V}_+ \subset K_+$ and $\mathcal{V}_- \subset K_-$** (without assuming $\dim K_- \ge 6$ or charge alignment):
   $$\operatorname{rank}_{\mathbb{R}}(\operatorname{Tr}_B) \le 20_{\text{neutral}} + 6_{\text{minus }(\bar U, \bar e)} + 2 d_4 = 26 + 2 d_4.$$
2. **Unconditional Elimination of Simple Ground States at $(2, 5)$ (`split_corner_2_5_excludes_simple_ground_state`)**: When $d_4 = 1$, $\operatorname{rank}_{\mathbb{R}}(\operatorname{Tr}_B) \le 28 < 29 = 2^2 + 5^2$. Every simple ground-state split field is unconditionally excluded.
3. **Charge-Split Cross-Block Collapse Eliminates $(d_0, d_4) = (3, 2)$ at $(2, 5)$ (`split_charge_cross_block_invisible_deficit`)**: For any charge-split odd support $\mathcal{V}_0 \oplus \mathcal{V}_{+4}$ ($d_0 + d_4 = 5$), the $2 d_0 d_4$-real-dimensional cross block maps into at most $6 + 2 d_4$ off-diagonal signal coordinates. At $(d_0, d_4) = (3, 2)$, $2(3)(2) = 12 > 10 = 6 + 2(2)$ caps odd signal rank at $9 + 4 + 10 = 23 < 25$ and total rank at $27 < 29$, **uniquely forcing $(d_0, d_4) = (2, 3)$** ($A_U = (C + d I_3)^{-1} - b I_3$).
4. **Unconditional Pinning of $d_4 = 3$ at Corner $(4, 4)$ (`split_corner_4_4_forces_d4_eq_3`)**: Both $d_4 = 1$ ($28 < 32$) and $d_4 = 2$ ($30 < 32$) violate $4^2 + 4^2 = 32$, uniquely forcing $d_4 = 3$ ($A_U = (C + d I_3)^{-1} - b I_3$).

### Pillar III — Complete Zero-Gap Dichotomy & Lagrange–Cauchy Closure of Split Corner $(4, 4)$
At $(4, 4)$ with $d_4 = 3$ ($u_i := c_i + d > 0$, $Z_e := b + d$), $r_+ = 4$ requires $K_{\Lambda^2 U} \equiv 0$ ($X^{-1} + Y^{-1} = \operatorname{diag}(t_1, t_2, t_3)$ for $X = D_U + b I_3 \succ 0$, $Y = B_U + d I_3 \succ 0$) together with one aligned zero-gap product in $\ker D_0$:
1. **Layer-1 $U \times U$ Zero Gap (`split_4_4_layer1_zero_gap_forces_triple_degeneracy`)**: $a_i + c_i = u_i^{-1} + u_i - Z_e = 0$ with nonnegative cross gaps $u_j - u_i \ge 0$ and $u_j^{-1} - u_i^{-1} \ge 0$ forces $u_1 = u_2 = u_3$, creating $9 > 1$ simultaneous zero-gap products — **impossible**.
2. **Layer-2 $\bar U \times \bar U$ Zero Gap (`split_4_4_layer2_U_zero_gap_factor_two_contradiction`)**: A common unit zero-gap vector $w \in U$ ($x_w + y_w = Z_e$) traps $y_w < u_j < x_w^{-1}$ ($\forall j$), forcing $t_i < \frac{1}{2}(x_w^{-1} + y_w^{-1})$ (empirical max ratio $0.4015 < 0.50$) and contradicting $w^*(X^{-1} + Y^{-1})w = x_w^{-1} + y_w^{-1} \le \max_i t_i$ by **more than a factor of $2$** — **impossible**.
3. **Layer-2 $\bar e \otimes \bar e$ Zero Gap $Z_e = 0$ (`split_4_4_Ze_nonpositive_schur_strict_positivity`, `split_4_4_Ze_zero_lagrange_cauchy_trace_obstruction`, `split_4_4_equal_spectrum_trace_cross_strict`)**: At $Z_e = 0$, $S_i^T = Y + u_i^{-1} I_3 - (X + u_i I_3)^{-1} \succ Y \succ 0$ kills all traceless neutral odd kernel vectors, while any nonzero-trace zero-leakage neutral vector requires $y_{\mathrm{eval}} := (a/b_0)(c_R + d_{RSR}) - b_0 = 1$. By the exact 3-coordinate Lagrange–Cauchy identity,
   $$a(c_R + d_{RSR}) - b_0^2 - b_0 = \sum_{i \ne j} \frac{r_j}{s_i} + \sum_{i < j} \frac{(r_i - r_j)^2}{s_i s_j} > 0 \implies y_{\mathrm{eval}} > 1$$
   unconditionally for all commuting $(X, Y)$ (`min = 1.1084` across $25{,}000$ samples) and for all non-commuting $X, Y \succ 0$ at $C = c_0 I_3$ (`min = 9.0000`, and `min = 6.0484 > 1` across $10{,}000$ general non-commuting complex $3 \times 3$ samples).

### Pillar IV — Degenerate Repeated-$C$ One-Dimensional Cyclic Span ($C n \parallel n$, $m = \|P_U A e\| > 0$, $\dim K_- \ge 6$)
1. **All-Multiplicity Commutativity `[A_U, C] = 0` (`common_line_1d_span_traceless_rank1_impossible`, `common_line_2d_shared_eigenvector_implies_commuting`)**: Removes the distinct-$C$ assumption of `remaining-branches/report.md` §2: $P_E A_U n \ne 0$ caps traceless odd kernel matrices $X = u_0 z^*$ at complex dimension $3 < 4$, forcing $P_E A_U n = 0$ and $[A_U, C] = 0$ on all of $U$ for arbitrary repeated $C$ spectra.
2. **Odd-Inertia Classification (`repeated_C_doubly_degenerate_plane_psd`, `repeated_C_split_A_forces_unique_3_1_nullity`)**: Under $n_-(H_f) + n_-(H_h) \le 1$, $(c_f = c_h, a_f = a_h)$ forces $H_f = H_h \succeq 0$, whereas $(c_f = c_h, a_f < a_h)$ uniquely pins $(r_T, w_f, w_h, n_-(H_f), n_-(H_h)) = (0, 3, 1, 1, 0)$ ($W_f = f^\perp$, $W_h = \mathbb{C} f$).
3. **2D Trace-Plane Collapse & Unconditional Triple-Repeated / $c_n = c_f$ Exclusion (`repeated_C_2d_plane_orthogonality_forces_scalar_G`, `triple_repeated_C_q_zero_excludes_nonsplit_m`)**: Block-diagonalization onto $h \oplus \operatorname{span}(n, e)$ forces $\lambda = g_n$ on $\operatorname{span}(n, e)$, and at $q = c_n - c_f = 0$ (including triple-repeated $C = c_0 I_3$) the trace-plane system $1 - Z(t_3 - Z^{-1}) = 1 - Z(t_1 - Z^{-1}) = 0$ forces $t_1 = t_3 = 2/Z \implies m = 0$, **unconditionally excluding all $c_n = c_f$ 1D cyclic-span fields**.

### Pillar V — Obelisk 4-Probe Indispensability & Continuation Memory
- Connected directly to `Obelisk.recovery_iff_constant_on_fibres` (`obelisk_4probe_split_common_menu_sufficient`, `obelisk_4probe_split_common_menu_irreducible`) and `ObeliskSearch.memory_iff` (`obelisk_continuation_memory_iff_branch_status`), backed by two-pass checked native `obelisk-core` receipt `1a445f3a5b7f4b7876a08518f9f99c3b5e095c6dd750617ff6ed02a5850cc8ce` (`replay_verified = true`, $(4, 4)$ zero-gap trichotomy `satisfiable = false`) and `obelisk-local` probe search (`minimum = 4`, `optimal_count = 1`, `indispensable = 4/4`).

---

## 2. Exact Narrowed Residual Boundary After This Closure

| Original Open Branch (`remaining-branches/report.md`) | Sub-Regime | Status After `split-and-common-line-closure` |
| :--- | :--- | :--- |
| **1. Split Case ($P_U A e = 0$)** | Excited roots $b \ne -\lambda_{\min}(A_U - (C+dI)^{-1})$ | **CLOSED** (`split_ground_state_resolvent_pinning`) |
| **1. Split Case ($P_U A e = 0$)** | Simple ground state $d_4 = 1$ at $(2, 5)$ and $(4, 4)$ | **CLOSED** (`28 < 29`, `28 < 32`) |
| **1. Split Case ($P_U A e = 0$)** | Double ground state $d_4 = 2$ at $(4, 4)$ | **CLOSED** (`30 < 32`) |
| **1. Split Case ($P_U A e = 0$)** | Charge-split / $\dim K_- = 5$ double ground state $(d_0, d_4) = (3, 2)$ at $(2, 5)$ | **CLOSED** (odd rank `23 < 25`, total `27 < 29`) |
| **1. Split Case ($P_U A e = 0$)** | Corner $(4, 4)$ ($d_4 = 3$): Layer-1 $U\times U$, Layer-2 $\bar U\times\bar U$, and $Z_e = 0$ (commuting or equal-$C$) | **CLOSED** (`9 > 1` zeros; factor-of-2 contradiction; Lagrange–Cauchy $y_{\mathrm{eval}} > 1$) |
| **1. Split Case ($P_U A e = 0$)** | Corner $(2, 5)$ at $d_4 = 3$ (or charge-entangled $\dim K_- \ge 6$ at $d_4 = 2$) | Narrowed residual sub-locus |
| **2. Degenerate 1D Span ($C n \parallel n, m > 0$)** | Non-commuting $[A_U, C] \ne 0$ at repeated $C$ | **CLOSED** (`P_E A_U n = 0`, `[A_U, C] = 0` for all $C$) |
| **2. Degenerate 1D Span ($C n \parallel n, m > 0$)** | Triple-repeated $C = c_0 I_3$ and all $c_n = c_f$ ($q = 0$) split-$A$ planes | **CLOSED** (`t_1 = t_3 = 2/Z => m = 0`) |
| **2. Degenerate 1D Span ($C n \parallel n, m > 0$)** | Two-fold $c_f = c_h \ne c_n$ ($q \ne 0$) or doubly degenerate $a_f = a_h$ | Narrowed 1D scalar locus (`(w_f, w_h) = (3, 1)`, $\lambda = g_n$) |

---

## 3. Reproducible Verification

```bash
PYTHONDONTWRITEBYTECODE=1 python3 -B replay_split_closure.py --lean
```
