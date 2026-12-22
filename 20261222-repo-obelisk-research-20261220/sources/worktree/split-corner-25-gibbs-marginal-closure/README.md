# Split Corner `(2, 5)`, `d_4 = 3`, `Z_e > 0` Gibbs-Marginal Closure

Complete local mathematical resolution, cold-compiled zero-`sorry` Lean 4.36.0 formalization (`SplitCorner25GibbsMarginalClosure.lean`, `19` theorems + `2` Obelisk canon checks = `21/21` `#print axioms` clean, `0` warnings under `-j1 -M 6144 -DwarningAsError=true`), pure-NumPy full-block `28×28` / `10×10` matrix & entangled-marginal cone verification (`verify_split_25_gibbs_marginal.py`), native `obelisk-core` two-pass checked SHA-256 receipt, and `obelisk-local` 5-probe 6-regime indispensability certificate closing the residual `Z_e = b + d > 0` Split Corner `(r_+, r_-) = (2, 5)`, `d_4 = 3` window in three-mode fermionic quadratic recovery (`P_U A e = 0`, reservoir ranks `(3, 4)`).

## Five Verified Foundational Pillars

1. **Exterior Marginal Pinning & Mandatory Nonzero-Trace Neutral Lift (`exterior_signal_plus_pins_neutral_trace`, `exterior_strict_gibbs_floor`, `exterior_gain_ratio_identity`)**:
   - Across `K_+` (`e^* P = 0`), `K_{-,+4}` (`e^* X^{(+4)} = 0`), and `K_{-,0}^{\mathrm{traceless}}` (`e^* X^{(0,\mathrm{tr})} = 0`), the exterior signal-plus projector `E_{A,+} \otimes I_B` vanishes identically, pinning `\mathbb{E}_{\rho_-}[|x|^2] = e^{c a_e}/a_{\mathrm{part}} > 0` and forcing a mandatory `x = X_{ee} = 1, \operatorname{tr}(X_{UU}) = 0` zero-leakage neutral lift.
   - Establishes the strict Gibbs floor `R = a_{\mathrm{part}}/b_{\mathrm{part}} \ge e^{c \sigma_e}` (`\sigma_e = a_e + b`) and the exact active-gain ratio law
     $$\frac{q_{Ue} + u_4}{q_{eU} + \tilde u_4} = \frac{R - e^{c\sigma_e}}{e^{c Z_e}} \in [\beta_-, \beta_+].$$

2. **Unconditional All-`Z_e`, All-`d_4`, All-Corner Exclusion of Simultaneously Diagonal Split Fields (`diagonal_split_zero_leakage_impossible`)**:
   - Eliminates `100%` of commuting/diagonal Split fields (`[C, D_U] = [C, B_U] = [A_U, C] = 0`) for **all** `Z_e \in \mathbb{R}` without invoking `M_{\mathrm{even}} \succeq 0` or Gibbs weights:
     - Zero entry (`X_i = 0`): `Q_4(0, 0, 0, 1) = -(r_j + r_k) < 0`.
     - Two positive, one negative (`X_1 > 0, X_2 > 0, X_3 = -(X_1 + X_2) < 0`): `Q_4(0, 0, 1, 1) = -\frac{r_1(1 + X_2) + r_2(1 + X_1)}{X_1 + X_2} < 0`.
     - One positive, two negative (`X_1 = u + v > 0, X_2 = -u < 0, X_3 = -v < 0`): `Q_4(0, u, v, u + v) = -\left[r_1(u + v) + r_2 v(1 + u + v) + r_3 u(1 + u + v)\right] < 0`.

3. **Non-Commuting `28×28` Even & `10×10 → 9×9` Neutral Odd Schur Reductions + Gibbs Spectral Compactness (`noncommuting_M10_completion_of_squares`, `even_kernel_P_weight_bounds`, `gibbs_partition_spectral_cap`)**:
   - Exact `28×28` even kernel parameterization (`\|M_{\mathrm{even},28} z\|_2 \le 1.17 \times 10^{-14}`) with universal `P`-weight bounds `\frac{1}{2}\|w\|_2^2 \le \|P\|_F^2 < \|w\|_2^2` (`\nu = 0`).
   - Exact `10×10 → 9×9` completion of squares at `\sigma_e = r_{\mathrm{sum}} + \langle w, M_9 w\rangle` and `M_9 w + b = 0`, plus universal denominator cap `b_{\mathrm{part}} < 7 \implies e^{c \lambda} < 7 R_{\max}`.

4. **Unified Coordinate-Resolved `U`-Block + Split-Exterior Master Gibbs-Marginal Obstruction (`seven_subblock_odd_free_balance`, `three_projector_U_depletion_bound`, `per_row_resolvent_yUU_cap`, `master_split_gibbs_marginal_obstruction`)**:
   - By exact `U(1)_e` orthogonality (`U_{B,-} \perp e_{B,-}` and `U_{A,-} \perp e_{A,-}`), all cross-sector coherences between `K_{-,0}` and `K_{-,+4}` vanish identically in the 7 sub-block and coordinate-resolved `U_{A,+}, U_{B,+}` marginal projections, yielding `(p_+ - q_{UU}) - (q_{Ue} + q_{eU}) = B_1 - A_3 - A_4`.
   - At `\nu = 0` (`Q_{UU} = 0`), combining the Three-Projector `U`-Block Depletion Dual `\mathcal{W}_{U,S}(\gamma) = I_A \otimes P_{U,B+} + \gamma I_A \otimes P_{S,B+} - P_{U,A-} \otimes I_B` (which cancels `\|Y_{UU}\|_F^2` identically on `K_{-,0}`), even column depletion `q_{Ue} \le \min(B_{0,e-} - A_{0,e+},\, \eta_S \sum_{j \in S} (B_{0,U+})_{jj})`, and per-row resolvent contraction `y_{UU} \le \min(\operatorname{Tr} B_{0,U+},\, \sum_{i=1}^3 \frac{(A_{0,U+})_{ii}}{(x_{\min} + u_i - Z_e)^2})` yields a strictly positive global Master Violation across the entire `22`D non-commuting complex manifold (`0.5267` under global Differential Evolution on active `W_2`, `0.1128` subspace-independent on full `\mathbb{C}^3`, `0.1998` on the 11-subblock outer LP; `\nu = 1` separated at `0.5417`).

5. **Native `obelisk-core` & `obelisk-local` 5-Probe 6-Regime Certificates (`obelisk_5probe_split25_menu_sufficient`, `obelisk_5probe_split25_menu_irreducible`, `obelisk_continuation_memory_iff_split25`)**:
   - Native `obelisk-core` two-pass checked SHA-256 receipt: `941181cec74b41a7c42105de2cca7dd8f186434f23ee62fc6288ead7f9e0e96e` (`replay_verified = true`, `split_25_SAT = false`).
   - Native `obelisk-local` 5-probe 6-regime search: `sufficient = true`, `minimum = 5`, `optimal_count = 1`, `indispensable_count = 5`.

## Deterministic Replay

```bash
python3 -B replay_split_25_closure.py --lean
```
