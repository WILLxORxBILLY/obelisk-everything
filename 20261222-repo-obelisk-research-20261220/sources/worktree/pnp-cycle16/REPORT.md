# Cycle 16 Report — All-Live Sink-Filtration (`18 → 17`), Wire-Transpose Duality & `2`-Block Separability for `HC_4 Dag 12 9` (`d = 0`)

## 1. Executive Summary

Cycle 16 advances the injective-matrix lower-bound program (`d = 0`, `ker D.M = {0}`) on `SinkTwo.Dag 12 9` for `HC_4`, uncovering **four foundational algebraic unifications** and cold-compiling **17/17 theorems** in pure `Init`-only Lean 4.36.0 (`HC4D0Cycle16.lean`, `1,200` lines, `-j1 -DwarningAsError=true`, `LEAN_RC=0`, `0` warnings, `0` `sorryAx`, `0` `native_decide`, `7/17` completely axiom-free `[]` and `8/17` choice-free):

1. **All-Live Sink-Filtration & Terminal Non-Sink Drop (`sink_wire_M_vanishes`, `sink_filtration_card_and_dimA`, `sink_set_nontrivial_constraint_span_drop`, `terminal_nonsink_wire_eq_sinks_only`, `injective_all_live_dim_le_17_sub`, `d0_ten_profiles_eliminated`)**:
   By `HC4Nine.Target.noEight`, every gate $i \in \{0..8\}$ of any `Dag 12 9` computing `HC_4` is live ($D.b_i = 1$ or $\exists j > i,\; r_{j, i} \ne (0,0)$). Consequently, every wire-sink $s \in \operatorname{Sinks}(D)$ has $D.b_s = 1$, defining $k_{\text{sink}} = |\operatorname{Sinks}(D)|$ linearly independent quotient functionals $\psi_s(w) = w(0, e_s)$ on $Q = (V_{12,9})^*/\operatorname{im}(D.M) \cong \mathbb{F}_2^3$ with $\psi_s(A) = \{0\}$ and $\psi_s(c_i) = \delta_{i, s}$. Therefore:
   - $k_{\text{sink}} \in \{1, 2\}$ (every `d = 0` `Dag 12 9` computing `HC_4` has **at least `7` internal wire-feeding gates**),
   - $\operatorname{Sinks}(D) \cap \bigcup_{v \in A} S_v = \emptyset$, and $k_{\text{sink}} = 2 \implies \dim A = 0$ ($A = \{v_0\}$, eliminating all $\dim A \ge 1$ profiles whenever $k_{\text{sink}} = 2$),
   - Letting $i_* = \max(\operatorname{NonSinks}(D))$, the homogeneous wire constraint $(D.M(A_{\text{lin}} x))(0, e_{i_*}) = 0$ on $x \in T_0$ reduces to a **nontrivial linear equation supported exclusively on $\operatorname{Sinks}(D)$**, dropping $\dim \operatorname{proj}_{\operatorname{Sinks}(D)}(A_{\text{lin}}(T_0)) \le 2 k_{\text{sink}} - 1$ and sharpening Cycle 15's `18`-bound universally to **`17`**:
     $$12 - \dim A \;\le\; 17 - \sum_{v \in A} a_v - |A| \iff \sum_{v \in A} a_v \;\le\; 5 + \dim A - |A| = 4.$$
   - **Unconditionally eliminates Profile `[5]`** (`dimA = 0, a_1 = 5`: `12 ≤ 11 → False`), sealing **`10 / 14`** valid `d = 0` profiles (`0 / 9` empirical survivors across `150,000` all-live trials) and pinning **`[3, 1]`** at exact **`0`-bit slack (`11 = 11`)**!

2. **Exact Wire-Transpose Duality & Depth-1 Gate Full-Rank Law (`gate0_always_depth1`, `depth1_wire_transpose_zero`, `singleton_active_gate_zero_coords_on_T0`)**:
   Since $A_{\text{lin}}(T_0) = W_{\ker Y} = \ker(M_Y)$ ($\dim = 12 - \dim A$, $\operatorname{rank}(M_Y) = 6 + \dim A$), annihilator duality yields $\dim \operatorname{proj}_S(W_{\ker Y}) = 2|S| - \dim(\operatorname{im}(M_Y^\top) \cap L_S^*)$. On $\operatorname{Depth1}(D) = \{j \mid \forall u,\; D.\text{row}_j(0, u) = (0,0)\}$ ($0 \in \operatorname{Depth1}(D)$ always), $(M_Y^\top u)_j = (0,0)$ identically, proving
   $$2\,|S_v \cap \operatorname{Depth1}(D)| \;\le\; \dim \operatorname{proj}_{S_v}(W_{\ker Y}) \;\le\; a_v - 1.$$
   In particular, **no depth-1 gate (and never Gate `0`) can ever belong to any singleton active coset `a_v = 1`** (`[1]`, `[3, 1]`, `[1, 1]`), and at most `1` gate of any `a_v = 3` coset (`[3]`, `[3, 1]`) can be depth-1.

3. **`dimA = 1` Terminal Isotropic Collapse (`sp_8|_{T_0} ≡ 0`) & Exact Wire-Kernel Support (`isotropic_line_symp_collapse`, `dimA1_wire_kernel_support_iff_active`)**:
   Every `dimA = 1` circuit (`[3, 1]` and `[1, 1]`) forces $k_{\text{sink}} = 1$ ($\operatorname{Sinks}(D) = \{8\}$) and $r_{8, 7} \ne (0,0)$, confining $(A_{\text{lin}} x)_8$ to the `1D` isotropic line $r_{8, 7}^\perp \subset \mathbb{F}_2^2$ and forcing **complete terminal symplectic collapse**:
   $$\operatorname{sp}_2\!\big((A_{\text{lin}} x)_8,\, (A_{\text{lin}} y)_8\big) = 0 \qquad \forall x, y \in T_0.$$
   Moreover, $\operatorname{rank}(M_Y^\top) = 7$ implies $\ker(M_Y^\top) = \operatorname{span}(e_8, y_*)$ ($y_{*8} = 0$), where the unique complementary functional $\psi_{y_*}(w) = w(0, y_*)$ taking value `1` on $A = \{v_0, v_1\} \subset \ker(\psi_8)$ pins **`supp(y_*) = S_{v_0} ⊔ S_{v_1}`** (`|supp(y_*)| = 4` in `[3, 1]`, `2` in `[1, 1]`).

4. **Subgroup `H_3` Mask-Intersection, `2`-Block `(1,1,1,1) & (2,1,1)` Annihilation & Cross-Coset Polarization Matching (`subgroup_H3_avoids_A`, `feasible_mask_le3_non_active_at_most_2`, `two_block_diff4_vanishes_on_1111`, `two_block_diff4_vanishes_on_211`, `cross_coset_quadratic_iff_same_polarization`)**:
   In $\ker(\psi_8) \cong \mathbb{F}_2^2$, $H_3 = \{0, v_0 + v_1\}$ is an additive subgroup disjoint from $A = \{v_0, v_1\}$, forcing every feasible omission mask $m$ ($|m| \le 3$) to intersect $S_{v_0} \sqcup S_{v_1}$ and touch **at most `2` gates** in $J_0 \cup J_3$.
   - In **`[3, 1]`**, zero-margin rigidity (`11 = 2 + 0 + 8 + 1`) makes $A_{\text{lin}} : T_0 \xrightarrow{\sim} W_2 \oplus 0_{\{i_1\}} \oplus (B_1 \oplus B_2 \oplus B_3 \oplus B_4) \oplus \text{Line}_8$ a linear bijection (`|Depth1(D)| ≥ 4`) whose `8D` slice $U_8 = B_1 \oplus B_2 \oplus B_3 \oplus B_4$ is pairwise `pol`-orthogonal and annihilates all `(1, 1, 1, 1)` and `(2, 1, 1)` fourth differences of `H_target`.
   - In **`[1, 1]`**, freezing both singletons `{i_0, i_1}` on $T_0$ forces $\deg_{\mathbb{F}_2}(H|_{t_v + T_0}) \le 4$ on both `11D` cosets (`6 / 6` = `100%` verified across `50,000` targeted trials), while global quadraticity $\deg_{\mathbb{F}_2}(\text{Target.phase}) = 2$ on $\mathbb{F}_2^{12}$ forces $\operatorname{pol}(\delta_0)|_{T_0} \equiv \operatorname{pol}(\delta_1)|_{T_0}$ (`0 / 6` satisfied empirically).

---

## 2. Updated `d = 0` Classification Table (`10 / 14` Profiles Unconditionally Eliminated)

| `dimA` | `|A|` | Profile `[a_v]` | `dim(T_0)` | Cycle 15 Ceiling (`18`) | Cycle 16 Ceiling (`17`) | Slack (`C16`) | Status | Elimination / Frontier Mechanism |
|---:|---:|:---|---:|---:|---:|---:|:---|:---|
| `0` | `1` | `[9]` | `12` | `8` | `7` | `-5` | **SEALED** | Cycle 14 `ker ψ_8` + Divided-Square + Cycle 15/16 Injectivity |
| `0` | `1` | `[7]` | `12` | `10` | `9` | `-3` | **SEALED** | Cycle 15/16 Universal Injectivity (`12 > 9`, all $f$) |
| `0` | `1` | **`[5]`** | `12` | `12` | **`11`** | **`-1`** | **SEALED (Cycle 16)** | **All-Live Sink-Filtration Drop (`12 ≤ 11 → False`)** |
| `0` | `1` | `[3]` | `12` | `14` | `13` | `+1` | Open (`+1` bit) | `|S_{v_0} ∩ Depth1| ≤ 1`; `0 / 80,000` random `2`-mod-`4` hits |
| `0` | `1` | `[1]` | `12` | `16` | `15` | `+3` | Open (`+3` bits) | `i_0 ∉ Depth1(D)` (`i_0 ≥ 2`); `7` remaining non-sink/sink gates |
| `1` | `2` | `[7, 1]` | `11` | `8` | `7` | `-4` | **SEALED** | Cycle 15/16 Injectivity + Global $L_2 = 0$ Polar-Rank Collapse |
| `1` | `2` | `[5, 3]` | `11` | `8` | `7` | `-4` | **SEALED** | Cycle 15/16 Injectivity + Global $L_2 = 0$ |
| `1` | `2` | `[5, 1]` | `11` | `10` | `9` | `-2` | **SEALED** | Cycle 15/16 Universal Injectivity (`11 > 9`, all $f$) |
| `1` | `2` | `[3, 3]` | `11` | `10` | `9` | `-2` | **SEALED** | Cycle 15/16 Universal Injectivity (`11 > 9`, all $f$) |
| `1` | `2` | `[3, 1]` | `11` | `12` | **`11`** | **`0`** | Open (`0`-slack!) | Exact bijection `11 = 2 + 0 + 8 + 1`, `sp_8 = 0`, `2`-block `U_8` |
| `1` | `2` | `[1, 1]` | `11` | `14` | `13` | `+2` | Open (`+2` bits) | `sp_8 = 0`, `deg_{11D}(H) ≤ 4`, `pol(δ_0) = pol(δ_1)` (`0/6`) |
| `2` | `4` | `[3, 3, 1, 1]` | `10` | `6` | `5` | `-5` | **SEALED** | Cycle 14 `ker ψ_8` (`|A| ≤ 3`) + Cycle 15/16 Injectivity |
| `2` | `4` | `[3, 1, 1, 1]` | `10` | `8` | `7` | `-3` | **SEALED** | Cycle 14 `ker ψ_8` (`|A| ≤ 3`) + Cycle 15/16 Injectivity |
| `2` | `4` | `[1, 1, 1, 1]` | `10` | `10` | `9` | `-1` | **SEALED** | Cycle 14 `ker ψ_8` (`|A| ≤ 3`) + Cycle 16 Sink Drop (`10 > 9`) |

---

## 3. Exact `4,095`-Hyperplane `11D` Fourth-Difference & Joint-Tensor Census (`cycle16_d0_sink_and_duality.json`)

Across all $4,095$ codimension-1 hyperplanes $T_0 \subset \mathbb{F}_2^{12}$ of `HC_4` ($E_{\text{HC}_4} = \operatorname{four}(H_{\text{target}}) \oplus \gamma_2(\operatorname{pol} \delta_{\text{target}})$):

- `(rk_pol = 4, rk_55(four H) = 16, rk_55(E_HC4) = 12)`: **`9`** hyperplanes (`0.22%`)
- `(rk_pol = 4, rk_55(four H) = 22, rk_55(E_HC4) = 18)`: **`54`** hyperplanes (`1.32%`)
- `(rk_pol = 6, rk_55(four H) = 24, rk_55(E_HC4) = 12)`: **`36`** hyperplanes (`0.88%`)
- `(rk_pol = 6, rk_55(four H) = 26, rk_55(E_HC4) = 18)`: **`540`** hyperplanes (`13.19%`)
- `(rk_pol = 6, rk_55(four H) = 30, rk_55(E_HC4) = 18)`: **`3,456`** hyperplanes (`84.40%`)
- **Global Hyperplane Floors**: $\min_{T_0} \operatorname{rk}_{55}(\operatorname{four} H_{\text{target}}|_{T_0}) = \mathbf{16}$, $\min_{T_0} \operatorname{rk}_{55}(E_{\text{HC}_4}|_{T_0}) = \mathbf{12}$.

---

## 4. Lean 4.36.0 Verification Receipt & SHA-256 Digests

Cold-compiled with `/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean -j1 -DwarningAsError=true HC4D0Cycle16.lean` (`LEAN_RC=0`, `1,200` lines, `17/17` `#print axioms` checks clean, `0` `sorryAx`):

- **Zero-Axiom Theorems (`does not depend on any axioms`, `7/17`)**:
  - `d0_ten_profiles_eliminated`
  - `gate0_always_depth1`
  - `depth1_wire_transpose_zero`
  - `singleton_active_gate_zero_coords_on_T0`
  - `isotropic_line_symp_collapse`
  - `dimA1_wire_kernel_support_iff_active`
  - `subgroup_H3_avoids_A`
- **Choice-Free Theorems (`propext` / `Quot.sound` only, `8/17`)**:
  - `sink_wire_M_vanishes`
  - `sink_filtration_card_and_dimA`
  - `one_bit_line_span_single_functional`
  - `terminal_nonsink_wire_eq_sinks_only`
  - `feasible_mask_le3_non_active_at_most_2`
  - `two_block_diff4_vanishes_on_1111`
  - `two_block_diff4_vanishes_on_211`
  - `cross_coset_quadratic_iff_same_polarization`
- **Standard Axiom Theorems (`[propext, Classical.choice, Quot.sound]`, `2/17`)**:
  - `sink_set_nontrivial_constraint_span_drop`
  - `injective_all_live_dim_le_17_sub`

### SHA-256 Receipts
- `HC4D0Cycle16.lean`: `748b612a790472c08e2723743dffb0ab946adea9cdefa8bbbfa93200b4806ad2`
- `HC4D0Cycle16.lean.out`: `d24506d3ae72e01eb60afd2e7140a9fa3ee682a8704e7cd1586feed62a7b0e57`
- `cycle16_d0_sink_and_duality.json`: `a1ed5081db946364c4c25107de33f1f39f9393376a604e0f61b12a077737a70f`
