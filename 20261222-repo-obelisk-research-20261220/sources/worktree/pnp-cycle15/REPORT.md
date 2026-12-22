# Cycle 15 Report — Foundational Algebraic Unifications & `d = 0` Stratum Reduction for `HC_4 Dag 12 9`

## 1. Executive Summary

Cycle 15 attacks the injective-matrix stratum (`d = 0`, `ker D.M = {0}`) of `SinkTwo.Dag 12 9` via discrete exterior/symplectic algebra over `𝔽₂` and dimension-free annihilator duality, uncovering **three foundational algebraic unifications** and cold-compiling **9/9 theorems** in pure `Init`-only Lean 4.36.0 (`HC4D0Closure.lean`, `-j1 -DwarningAsError=true`, `LEAN_RC=0`, `0` warnings, `0` `sorryAx`, `0` `native_decide`, 5/9 completely axiom-free):

1. **Universal Odd-Coset Symplectic Self-Cancellation (`gate_pol_eq_symp2`, `odd_coset_symplectic_self_cancellation`)**:
   Every quadratic gate indicator $z_i(x) = (u_i(x) \oplus c_i)(v_i(x) \oplus d_i)$ has Boolean polarization equal to the $2\times 2$ symplectic pairing $\operatorname{sp}_2((u_i x, v_i x), (u_i y, v_i y))$, independent of $(c_i, d_i)$. Consequently, on every active coset $v \in A$, the mod-4 series parity condition $\bigoplus_{i \in S_v} z_i(t) = 1$ on $T_v$ forces
   $$\bigoplus_{i \in S_v} \operatorname{sp}_2\big((u_i x, v_i x),\, (u_i y, v_i y)\big) \;=\; 0 \quad \forall x, y \in T_0,$$
   identically canceling **all $\sum_{v \in A} a_v$ active singleton gates** out of $\operatorname{pol}(Q)|_{T_0 \times T_0}$.

2. **The Universal Odd-Cover Dimension Drop Law (`odd_cover_dim_le_pred`, $\forall a \ge 1, \forall k \ge 0$)**:
   Proved by two-hyperplane strong induction ($W_{\text{off}} = \{u_0 = c_0\}$ and $W_{\text{on}} = \{u_0 = c_0 \oplus 1\}$) combined with dead-gate linear dependence (`dead_gate_on_subspace`), $b \wedge b = b$ affine collapse on $K_0$, and dimension-free annihilator duality (`annihilator_in_span_mod`):
   $$\bigoplus_{i=1}^a (u_i(x) \oplus c_i)(v_i(x) \oplus d_i) = 1 \;\; (\forall x \in S) \implies \dim\operatorname{span}_S\{u_1, v_1, \dots, u_a, v_a\} \le a - 1.$$
   Every odd-active coset $S_v$ of size $a_v$ loses **at least $a_v + 1$ linear dimensions** out of $2 a_v$ coordinates in $L\,9$ (independently confirmed 100% exhaustively & unpruned on $\mathbb{F}_2^4$ across all $171$ nonempty $\operatorname{codim} \le 2$ subspaces for $m = 1..4 \mapsto 0,1,2,3$ and on $\mathbb{F}_2^5$ across all $683$ subspaces for $m = 5 \mapsto 4$).

3. **Concrete Finite-Cardinality Injectivity Elimination (`injective_into_spanned_coords_dim_le`, `d0_nine_profiles_eliminated`)**:
   Because $D.M(A_{\text{lin}} x) = (x, 0)$ with $\ker D.M = \{0\}$ forces $A_{\text{lin}} : T_0 \to L\,9$ to be injective ($\dim T_0 = 12 - \dim A$), summing `odd_cover_dim_le_pred` over $v \in A$ yields the target-independent inequality
   $$12 - \dim A \;\le\; \sum_{v \in A} (a_v - 1) + 2\!\left(9 - \sum_{v \in A} a_v\right) \;=\; 18 - \sum_{v \in A} a_v - |A| \iff \sum_{v \in A} a_v \le 6 + \dim A - |A|.$$
   Together with Cycle 14f's Terminal-Gate Acyclicity Functional $\psi(w) = w(0, e_8)$ ($A \subseteq \ker(\psi)\setminus\{0\}$, $|A| \le 3$, $\sum a_v \le 8$), this unconditionally eliminates **9 / 14** valid `d = 0` odd-coset profiles — with **`[7]`, `[7, 1]`, `[5, 3]`, `[5, 1]`, `[3, 3]` impossible for *every* Boolean function $f : \mathbb{F}_2^{12} \to \mathbb{F}_2$**!

4. **Global $L_2 \equiv 0$ Collapse & Dual `[7, 1]` Polar-Rank Proof (`ker_psi_full_8_global_L2_zero`, `single_gate_symp_vanishes_on_ker`)**:
   When $a_1 + a_2 = 8$ inside $\ker(\psi) \cong \mathbb{F}_2^2$ (`[7, 1]` and `[5, 3]`), all $8$ non-terminal gates $\{0..7\}$ satisfy $c_i \in \{v_0, v_1\}$, so $c_a + c_b \in \{0, v_0 + v_1\} \cap A = \emptyset$, forcing **$L_2(t) = 0$ across all $4,096$ points of $\mathbb{F}_2^{12}$**. On $T_{v_1}$ in `[7, 1]` ($a_2 = 1$), $\operatorname{pol}(\text{Target.phase})|_{T_0 \times T_0}$ collapses onto the single terminal gate $\operatorname{sp}_8$ ($\operatorname{rank} \le 2$), contradicting $\operatorname{rank}(\operatorname{pol}|_{T_0}) \in \{4, 6\}$ across all $4,095$ hyperplanes $T_0 \subset \mathbb{F}_2^{12}$.

---

## 2. Exact `d = 0` Classification Table (`14` Valid Odd-Coset Profiles)

*(Note: Corrects Cycle 11's enumeration script bug that emitted even second entries `[7,2], [5,4], [5,2]` instead of valid odd `[7,1], [5,3], [5,1]`.)*

| `dimA` | `|A|` | Profile `[a_v]` | `dim(T_0)` | `max dim(im A_lin)` | `in ker(ψ)?` | Status | Elimination Mechanism(s) |
|---:|---:|:---|---:|---:|:---:|:---|:---|
| `0` | `1` | `[9]` | `12` | `8` | No | **SEALED** | Terminal-Gate `ψ` + `ℤ`-Cubic Divided-Square (`rk₄ ≠ 30`) + Odd-Cover Injectivity (`12 > 8`) |
| `0` | `1` | `[7]` | `12` | `10` | Yes | **SEALED** | Universal Odd-Cover Injectivity (`12 > 10`, all $f : \mathbb{F}_2^{12} \to \mathbb{F}_2$) |
| `0` | `1` | `[5]` | `12` | `12` | Yes | Open (`margin 0`) | Tight direct-sum isomorphism $A_{\text{lin}}(X\,12) \cong W_4 \oplus L\,4$ |
| `0` | `1` | `[3]` | `12` | `14` | Yes | Open (`margin 2`) | Low-activity $\sum a_v \le 5$ frontier (`pol(Q)` on `6` gates) |
| `0` | `1` | `[1]` | `12` | `16` | Yes | Open (`margin 4`) | Bipartite $J_1 \times J_2$ capacity verified on $4,929$ trials (`rk₄ \le 15 < 30` at boundary) |
| `1` | `2` | `[7, 1]` | `11` | `8` | Yes | **SEALED** | Universal Odd-Cover Injectivity (`11 > 8`) + Global $L_2 = 0$ Polar-Rank Collapse (`2 < 4`) |
| `1` | `2` | `[5, 3]` | `11` | `8` | Yes | **SEALED** | Universal Odd-Cover Injectivity (`11 > 8`) + Global $L_2 = 0$ on all $4,096$ points |
| `1` | `2` | `[5, 1]` | `11` | `10` | Yes | **SEALED** | Universal Odd-Cover Injectivity (`11 > 10`, all $f : \mathbb{F}_2^{12} \to \mathbb{F}_2$) |
| `1` | `2` | `[3, 3]` | `11` | `10` | Yes | **SEALED** | Universal Odd-Cover Injectivity (`11 > 10`, all $f : \mathbb{F}_2^{12} \to \mathbb{F}_2$) |
| `1` | `2` | `[3, 1]` | `11` | `12` | Yes | Open (`margin 1`) | Low-activity $\sum a_v \le 5$ frontier |
| `1` | `2` | `[1, 1]` | `11` | `14` | Yes | Open (`margin 3`) | Both singleton gates frozen on $T_0$ ($L\,9 \to L\,7$); `J_0 × J_3` cross-triple remains |
| `2` | `4` | `[3, 3, 1, 1]` | `10` | `6` | No | **SEALED** | Terminal-Gate `ψ` (`|A| ≤ 3`) + Universal Odd-Cover Injectivity (`10 > 6`) |
| `2` | `4` | `[3, 1, 1, 1]` | `10` | `8` | No | **SEALED** | Terminal-Gate `ψ` (`|A| ≤ 3`) + Universal Odd-Cover Injectivity (`10 > 8`) |
| `2` | `4` | `[1, 1, 1, 1]` | `10` | `10` | No | **SEALED** | Terminal-Gate `ψ` (`|A| ≤ 3`) |

---

## 3. Exact `HC_4` Fourth-Difference & Hyperplane Census (`cycle15_d0_closure.json`)

- **Full Space $\mathbb{F}_2^{12}$**: $\ker(\Delta_4 H_{\text{target}}) = \{0\}$ (`0 / 4,095` nonzero vectors have vanishing 4th-difference 3-form).
- **All $4,095$ Codimension-1 Hyperplanes $T_0 = \ker(h) \subset \mathbb{F}_2^{12}$**:
  - `3,996` hyperplanes: $\operatorname{rk}(\operatorname{pol}|_{T_0}) = 6$, $\dim R_0 = 5$, $\dim \ker_{\text{joint}} = 0$ ($\min 2g = 16$).
  - `54` hyperplanes: $\operatorname{rk}(\operatorname{pol}|_{T_0}) = 4$, $\dim R_0 = 7$, $\dim \ker_{\text{joint}} = 0$ ($\min 2g = 18$).
  - `36` hyperplanes: $\operatorname{rk}(\operatorname{pol}|_{T_0}) = 6$, $\dim R_0 = 5$, $\dim \ker_{\text{joint}} = 1$ ($\min 2g = 14$).
  - `9` hyperplanes: $\operatorname{rk}(\operatorname{pol}|_{T_0}) = 4$, $\dim R_0 = 7$, $\dim \ker_{\text{joint}} = 3$ ($\min 2g = 12$).

---

## 4. Lean 4.36.0 Verification Receipt (`HC4D0Closure.lean`)

Compiled cleanly with `/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean -j1 -DwarningAsError=true HC4D0Closure.lean` (`LEAN_RC=0`):

- `gate_pol_eq_symp2`: **no axioms**
- `odd_coset_symplectic_self_cancellation`: **no axioms**
- `dead_gate_on_subspace`: `[propext, Classical.choice, Quot.sound]`
- `annihilator_in_span_mod`: `[propext, Classical.choice, Quot.sound]`
- `odd_cover_dim_le_pred`: `[propext, Classical.choice, Quot.sound]`
- `injective_into_spanned_coords_dim_le`: `[propext, Classical.choice, Quot.sound]`
- `d0_nine_profiles_eliminated`: **no axioms**
- `ker_psi_full_8_global_L2_zero`: **no axioms**
- `single_gate_symp_vanishes_on_ker`: **no axioms**
