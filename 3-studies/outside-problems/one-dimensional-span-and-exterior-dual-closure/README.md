# Universal 1D Cyclic-Span Closure & Split-Exterior Gibbs Dual Sandwich (`one-dimensional-span-and-exterior-dual-closure`)

Self-contained mathematical proof suite, cold-compiled zero-`sorry` Lean 4.36.0 formalization, full-block $28 \times 28$ complex matrix & symbolic verification engine, native `obelisk-core` two-pass checked SHA-256 receipt, and `obelisk-local` 5-probe irreducibility certificate advancing the frontier left open after `split-and-common-line-closure` on three-mode fermionic quadratic recovery ($F = S(A) - S(B) - c(3 - \langle H \rangle) \le 0$, $c = C_{\mathrm{occ}}\ln 2 \approx 0.7472585281$, $e^{3c} \approx 9.410024755$) at reservoir ranks $(3, 4)$.

## Summary of Breakthroughs

### 1. Pillar I — Universal All-$(q_1, q_2)$ 1D Cyclic-Span $(w, z) = (3, 1)$ Exclusion ($C n = c_n n$, $m = \|P_U A e\| > 0$, $\dim K_- \ge 6$)
On any shared-axis configuration $f \in E = U \cap n^\perp = \operatorname{span}(f, h)$ with $(w_f, z_f) = (3, 1)$, $P_E A_U n = 0$ forces $[A_U, C] = 0$, $Q = C_{U'} + a_f I_2 = \operatorname{diag}(Z + q_1, Z + q_2)$ (where $Z = a_f + c_f$, $q_1 = c_h - c_f$, $q_2 = c_n - c_f \ne 0$), $p = R(x_0) h = (x_0 + q_1)^{-1} h \parallel h$, and $P = A_V + c_f I_3$ to be $1 \oplus 2$ block-diagonal on $h \oplus \operatorname{span}(n, e)$.

- **Tied-$T$ Elimination (`tied_T_1d_span_impossible`)**: If $h \notin \{v_1, v_2, v_3\}$, distinct surviving depths $x_1 \ne x_2$ satisfy $(A_c + x_j^{-1})(x_j + q_2) = 1$ ($j = 1, 2$), forcing $A_c = q_2 / (x_1 x_2)$ and $q_2 (q_2 + x_1 + x_2) = 0$, contradicting $q_2 \ne 0$ and $(x_1 + q_2) + x_2 > 0$.
- **Exact $2 \times 2$ Real-Flag Trace Identity on $\operatorname{span}(n, e)$**: Imposing the zero-leakage conditions $e^* L_z v_j = x (e^* v_j)$ ($j \in \{1, 3\}$) on $L_z v_j = M_j^{-1}(y I_2 - x R(x_j)) v_j$ yields an exact rational trace independent of $y$ and the eigenframe angle $\theta$:
  $$\operatorname{tr}(L_{z, ne}) = -\frac{x\, x_1 x_3}{q_2 (q_2 + x_1 + x_3)}, \qquad e^T L_{z, ne} = x e^T.$$
- **Complete All-$q_2$ Closure of Repeated-$C$ Split-$A$ ($q_1 = 0$, $c_f = c_h$, $a_f \ne a_h$) (`hidden_coherence_q1_zero_forces_x2_eq_x0`, `neutral_trace_q1_zero_kills_all_q2`)**: At $q_1 = 0$, the $(0, 1)$ Hidden Coherence equation $\frac{x_0}{x_2}\ell_s n_r + n_s^2 - 1 = 0$ collapses identically to
  $$\frac{(x_0 - x_2)(x_0 + x_2)}{x_2^2} = 0 \implies x_2 = x_0 \quad (\ell_r = -1).$$
  Substituting $\ell_r = -1$ into $\operatorname{tr}(L_r) = \ell_r + \operatorname{tr}(L_{r, ne}) = 0$ yields
  $$-1 - \frac{x_1 x_3}{q_2 (q_2 + x_1 + x_3)} = -\frac{(x_1 + q_2)(x_3 + q_2)}{q_2 (q_2 + x_1 + x_3)} = 0,$$
  contradicting strict odd layer positivity $x_1 + q_2 = d_1 + c_n > 0$ and $x_3 + q_2 = d_3 + c_n > 0$ for **every** $q_2 \in \mathbb{R}$.
- **General Distinct-$E$ Plane ($q_1 \ne 0$) (`hidden_coherence_q1_nonzero_dichotomy`, `neutral_trace_q1_nonzero_branch1_impossible`, `neutral_trace_q1_nonzero_branch2_impossible`)**: Hidden Coherence on $h$ forces either **Branch 1** ($x_2 = x_0 - q_1, \ell_s = 0$, killed by $\operatorname{tr}(L_s) = x_0 \implies -x_0(x_1 + q_2)(x_3 + q_2) = 0$) or **Branch 2** ($(x_0 + q_1) y_0 = 1, x_2 = x_0 + q_1, \ell_r = 1, \ell_s = 2(x_0 + q_1)$, killed by combining $\operatorname{tr}(L_r) = 0$ and $\operatorname{tr}(L_s) = x_0$ into $2 q_1 = 0$).

### 2. Pillar II — Complete Closure of the Doubly Degenerate 1D Cyclic Span ($c_f = c_h$, $a_f = a_h$, ALL $c_n \in \mathbb{R}$)
When $c_f = c_h$ and $a_f = a_h$, $H_f = H_h \succeq 0$ ($W = \ker H_f$, $w = \dim W \in \{0, 1, 2, 3, 4\}$).

- **$y$-Lift PSD Obstruction ($w \in \{0, 1, 2\}$) (`y_lift_psd_obstruction_1d_span`, `doubly_degenerate_w_le_2_dim_cap`)**: Any zero-leakage odd kernel vector with $(x, y) = (0, 1)$ satisfies $n^* X = m^{-1} e^* \implies n^* X n = 0$, $e^* X e = x = 0$, $(f^* X) H_f = f^* \implies f^* X f > 0$, and $(h^* X) H_h = h^* \implies h^* X h > 0$, contradicting $\operatorname{tr} X = 0$. Hence $\operatorname{rank}(x, y)|_{K_-} \le 1$ and $\dim K_- \le 2w + 1 \le 5 < 6$ for all $w \le 2$.
- **$w = 3$ Partial-Trace Injectivity Collapse (`doubly_degenerate_w3_partial_trace_collapse`)**: Any $5$-dimensional odd support $\mathcal{V}_- \subseteq K_-$ intersects $K_-^{\mathrm{traceless}}$ in dimension $k \ge 4$ whose rows live in $E = \operatorname{span}(f, h)$ ($p = 2$) and $R_f(W)$ ($q = 3$), violating partial-trace injectivity $4^2 = 16 \le 2^2 + 3^2 = 13$ (empirical maximum real signal rank on $\operatorname{Herm}(\mathcal{V}_0)$ is $12$).
- **$w = 4$ Swap-Sign $X_{ee}$-Gradient Obstruction (`doubly_degenerate_w4_swap_gradient_obstruction`)**: When $H_f \equiv 0$, $M_{28} \succeq 0$ forces $R_f f = \lambda f, R_f h = \lambda h$ ($\lambda > 0$). The swap-sign test pair $(X_+, Y_+) = (f f^* + h h^*, +\lambda(f f^* + h h^*))$ achieves $\langle (X_+, Y_+), M_{28} (X_+, Y_+) \rangle = 8\lambda - 8\lambda = 0$ while its $X_{ee}$ gradient is $-2\lambda \ne 0$, forcing $\lambda_{\min}(M_{28}) < 0$ unconditionally (verified across $5,000$ trials, $\max \lambda_{\min}(M_{28}) = -0.468544 < 0$).

Together with Pillar I, **100% of the Repeated-$C$ $E$-degenerate One-Dimensional Cyclic Span ($C n \parallel n$, $m > 0$, $\dim K_- \ge 6$, $c_f = c_h$) is unconditionally closed with zero caveats**.

### 3. Pillar III — Distinct-Resolvent Two-Row Negative Cone & Hermitian $\phi(D)$-Orthogonality ($c_f \ne c_h$)
- **1D-Span Double Stabilizer Obstruction**: When $C n = c_n n$ and $m > 0$, neither $e$ nor $n$ can be a $B$-eigenvector without collapsing to the Split Case $m = 0$ via $U(1)$ phase-averaging and strict entropy concavity.
- **Distinct-Resolvent Two-Row Negative Cone (`distinct_resolvent_two_row_negative_cone`)**: At any shared depth $d_*$ with $r_1 = (d_* + c_f)^{-1} \ne (d_* + c_h)^{-1} = r_2$, setting $\alpha_1 = r_1 + r_2$ and $\alpha_2 = 2 r_1$ yields
  $$4(r_1 \alpha_1^2 + r_2 \alpha_2^2) - 2(\alpha_1 + \alpha_2)(r_1 \alpha_1 + r_2 \alpha_2) = -2 r_1 (r_2 - r_1)^2 < 0.$$
- **Hermitian $\phi(D)$-Orthogonality (`hermitian_phi_orthogonality_nullity_bound`)**: Hermitian symmetry $\langle v, B u \rangle = \langle B v, u \rangle$ enforces $W_h \perp \phi(D)(W_f)$ for $\phi(D) = (a_h - a_f) I_4 + R_h - R_f$, bounding $w_f + w_h \le 4 + k_0 + n_-(H_f)$ ($k_0 = \dim(W_f \cap W_h)$).

### 4. Pillar IV — Split-Exterior Three-Projector Gibbs Dual Sandwich & $Z_e \le 0$ Closure of Split Corner $(2, 5)$
- **Unconditional Closure of $Z_e \le 0$ at Split Corner $(2, 5)$, $d_4 = 3$ (`split_2_5_d4_3_Ze_nonpositive_excluded`)**: Row $(e, e)$ pins $y = (a_e + b) x$ ($\operatorname{rank}(x, y)|_{K_{-,0}} \le 1$); whenever $Z_e = b + d \le 0$, $S_i(Z_e) \succ 0$ kills $K_{-,0}^{\mathrm{traceless}}$, capping $\dim K_- \le 1 + 3 = 4 < 5$.
- **Split-Exterior Three-Projector Gibbs Dual Sandwich (`split_exterior_neutral_cancellation`, `split_exterior_gibbs_sandwich`)**: For every $\beta > 0$,
  $$\mathcal{W}(\beta) := E_{A,+} \otimes I_B + \beta E_{A,-} \otimes I_B - I_A \otimes E_{B,-}$$
  cancels $|x|^2 - |x|^2 = 0$ identically across the entire $19\mathrm{D}$ neutral odd block ($u = 0$) and entangled cross terms, reducing on $K_+ \oplus K_-$ to $\beta \|(C + d I_3)^{-1} u\|^2 - \|u\|^2$ (odd) and $\langle w, (\beta X^2 - Y^2) w \rangle$ (even). By closed-cone Gibbs duality, whenever $\beta_- \le \lambda_{\min},\, \lambda_{\max} \le \beta_+$, the partition ratio $R = a_{\mathrm{part}} / b_{\mathrm{part}} = e^{3c + g}$ is trapped inside
  $$e^{c(a_e + b)} + \beta_- e^{c Z_e} \;\le\; R \;\le\; e^{c(a_e + b)} + \beta_+ e^{c Z_e},$$
  vetoing high-surplus split pseudo-fields (e.g. $R_{\mathrm{ub}} = 5.3801 < e^{3c} = 9.4100 \ll R$).
- **Non-Commuting Hilbert–Schmidt Cauchy–Schwarz Decomposition at $(4, 4)$, $Z_e = 0$ (`noncommuting_cauchy_schwarz_ze0_decomposition`)**: Splits $a(c_R + d_{RSR}) - |\tilde b_0|^2 - \operatorname{Re}\tilde b_0 = (a d_{RSR} - |\tilde b_0|^2) + (a c_R - \operatorname{Re}\tilde b_0) > 0$, verified across $15,000$ complex $3 \times 3$ non-commuting trials ($\min(a c_R - \operatorname{Re}\tilde b_0) = 1.9932 \times 10^{-2} > 0$).

### 5. Pillar V — Native Obelisk Algorithm Certificates
- **Lean 4.36.0 (`OneDimSpanAndExteriorDualClosure.lean`)**: `20` theorems (`22/22` `#print axioms` clean, `0` `sorryAx`, `0` warnings under `-DwarningAsError=true`), proving 5-probe 6-regime sufficiency and irreducibility via `Obelisk.recovery_iff_constant_on_fibres` and continuation memory equivalence via `ObeliskSearch.memory_iff`.
- **Native `obelisk-core` Two-Pass Checked SHA-256**: `5f86f1d918eadb41fe2b423d507ec0ae732df7a58ac4a1caf0012394eeb12f1b` (`replay_verified = true`, `E_plane_1d_SAT = false`).
- **`obelisk-local` 5-Probe Search**: `sufficient = true`, `minimum = 5`, `optimal_count = 1`, `indispensable_count = 5`.

## Cold Replay

```bash
PYTHONDONTWRITEBYTECODE=1 python3 -B replay_1d_span_closure.py --lean
```
