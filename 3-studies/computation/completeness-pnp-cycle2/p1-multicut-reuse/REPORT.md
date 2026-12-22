# Priority 1 Report: Simultaneous Multi-Cut Reuse & Radical-Gluing Bound

## 1. Executive Summary

We executed **Priority 1 (`NEXT.md` items 1 & 3)** inside `/Users/will/Developer/obelisk-v6-wt/completeness-pnp-cycle2/p1-multicut-reuse/`:

1. **Full Kernel-Checked `eval_S` / `eval_K` Permuted Majority Triple-Cut Embedding (`MultiCutReuse.lean` §§2–5):**
   - Formalized the complete 3-uniform sign-template existential survival `eval_S`, local survival `eval_L`, flip-sensitive variable count `cardE`, and local-minus-global residual `eval_K` directly on `Fin m → Bool` and unordered 3-element subsets `Triple m = { T : Finset (Fin m) // T.card = 3 }` (`Fintype.card (Triple m) = Nat.choose m 3`).
   - Proved full vertex-permutation equivariance under `Equiv.Perm (Fin m)` (`eval_S_permInst`, `eval_L_permInst`, `cardE_permInst`, `eval_K_permInst`) and constructed the explicit family of **$L = \binom{m}{m/2}$ (`Nat.choose (2 * r + 4) (r + 2)`) pairwise distinct, exact-half balanced majority triple-cuts**
     $$\mathcal{T}_A(S) = \bigl\{ T \in \tbinom{[m]}{3} : |T \cap S| \ge 2 \bigr\}, \qquad \mathcal{T}_B(S) = \bigl\{ T \in \tbinom{[m]}{3} : |T \cap S| \le 1 \bigr\} \qquad (|S| = m/2 = r + 2).$$
   - Proved in Lean 4.36.0 (`majority_cut_embeds_S_and_K`, `card_majorityTripleCutFamily`) that **every single one** of the $L = \binom{2r+4}{r+2}$ balanced majority cuts satisfies $|\mathcal{T}_A(S)| = |\mathcal{T}_B(S)|$, embeds $I_{2^r}$ in `eval_S`, satisfies `eval_L = true` and `cardE = 2r + 4 = m`, and embeds $J_{2^r} \oplus I_{2^r}$ (`matJXorI (2^r)`) in `eval_K k` for all $k < m$.

2. **Structural Cross-AND Factorization & Simultaneous Multi-Cut Reuse Bound (`MultiCutReuse.lean` §§6–8):**
   - Directly on `SignCircuitCut.Prog` and `SignCircuitCut.Decider` (shared-wire `{const, other, change}` circuits with unlimited wire copying, unlimited cross-cut `other` (XOR) fan-out, and unlimited local `change` (AND) computation on both sides of the cut), proved `decider_factors_through_crossChange`: every circuit `D` with $c = c_{\mathrm{cross}}$ cut-active `.change` gates across any wire bipartition `isA` factors through at most $w = 2 c_{\mathrm{cross}} + 1$ Boolean summary wires from Alice.
   - Combined with `(J_{2^r} ⊕ I_{2^r})^2 = I_{2^r}` over `ZMod 2`, proved per-cut lower bounds (`eval_K_majority_cut_crossChange_ge`, `eval_S_majority_cut_crossChange_ge`) across all $L = \binom{2r+4}{r+2}$ cuts:
     $$r \le 2 c_{\mathrm{cross}}^{(S)} + 1 \implies \left\lfloor \frac{m - 4}{4} \right\rfloor \le c_{\mathrm{cross}}^{(S)} \quad \text{and} \quad m - 6 \le 4 c_{\mathrm{cross}}^{(S)}.$$
   - Proved the structural double-counting theorem `sum_crossChangeCount_le_mul_changeCount` and the end-to-end simultaneous multi-cut reuse theorem (`eval_K_simultaneous_multicut_reuse_bound`, `eval_S_simultaneous_multicut_reuse_bound`): if every `.change` gate in `D` is cut-active across at most $\kappa$ majority cuts, then
     $$\kappa \cdot D.\mathrm{changeCount} \ge \sum_{S} c_{\mathrm{cross}}^{(S)} \ge \binom{m}{m/2} \cdot \frac{m - 6}{4} \quad \text{and} \quad \kappa \cdot D.\mathrm{changeCount} \ge \binom{m}{m/2} \cdot \left\lfloor \frac{m - 4}{4} \right\rfloor,$$
     forcing superlinear size $s = D.\mathrm{changeCount} = \omega(M)$ whenever $\kappa / L = o(1 / m^2)$.

3. **Multi-Cut Radical, Gluing-Defect, & CMI Superadditivity (`MultiCutReuse.lean` §10):**
   - Formalized the concrete restricted bilinear isotropic radical `radSubspace B U` and `corePrice B U = dim U + dim rad(B|_U)`, proving `simultaneous_radical_core_price_diff` (concretizing `Comp4.simultaneous_core_price_diff`), `radical_superadditivity_of_isotropic_creation`, and `multicut_radical_gluing_and_cmi_theorem` unifying `CharacterNetGluing.gluingDefect` and `SeamShannon.cmi_nonneg`:
     $$\mathrm{corePrice}_B(T) - \mathrm{corePrice}_B(S_1) - \mathrm{corePrice}_B(S_2) = \mathrm{gluingDefect}(T, S_1, S_2) + \bigl(\dim\mathrm{rad}(B|_T) - \dim\mathrm{rad}(B|_{S_1}) - \dim\mathrm{rad}(B|_{S_2}) - \dim(S_1 \sqcap S_2)\bigr).$$

4. **Adversarial Rival Falsification & Exact Wire-Sharing Amortization Mechanism (`falsify_multicut.py` / `falsify_multicut.out`, `MultiCutReuse.lean` §9):**
   - **Separation from standard rivals:** Across simultaneous orthogonal majority cuts on $m = 8, 10, 12$, unweighted multi-cut $\mathbb{F}_2$-rank $\Phi_{\mathrm{rank}}(f) = \sum_\alpha \mathrm{rank}_{\mathbb{F}_2}(f|_\alpha)$ strictly separates $K_{m-1}$ and $S_m$ (`[16, 16, 16]`, sum `48` at $m=12$) from `L(A)` (`[1,1,1]`), `broadcast18` (`<= 4` per cut), `B(A)` (`[2,0,0]`), `B_c(A)` for $c = \lceil \log_2 m \rceil$ (`[12,0,0]`), `Q_s` (`[6,5,5]`), and `q8ClosedFourLoop` (`[4,5,5]`).
   - **Exact cut-crossing reuse ratio $\kappa / L$:** Both `B_c(A)` and `q8ClosedFourLoop` achieve **$\kappa_{\max} / L = 1.0000$** and **$\kappa_{\mathrm{avg}} / L = \Theta(1)$** (`0.5831` on the explicit 698-AND `B_2(A)` DAG at $m=6$, where all 337 GF(32) BCH syndrome/decoder ANDs cross `20/20 = 1.000 L` cuts while all 280 block-local mismatch/`L` ANDs cross `0/20 = 0.000 L` cuts; `0.9932 -> 0.9985` on `q8ClosedFourLoop`).
   - **New Sublinear Global-XOR-Hash Amortization Obstruction (`F_conj` / `F_multi`, certified in Lean by `global_xor_conj_mul_transpose_eq_one`):** Free global $\mathbb{F}_2$-linear XOR pre-hashing $\ell_i(A)$ allows a **single $(r-1)$-AND conjunction** $F_{\mathrm{conj}}(A) = \prod_{i=1}^r (1 \oplus \ell_i(A))$ (**only $s = 3$ AND gates** at $m = 12, M = 1760$!) to achieve **full exponential rank `[16, 16, 16]` (sum `48/48`)** across all 3 simultaneous orthogonal cuts at $m=12$, and full rank $2^r$ on $\gamma_r^2 > 8.34\%$ (`14.9%` at $m=8$, `9.9%` at $m=10$, single-seed up to `30.0%`) of **all $L = \binom{m}{m/2}$ cuts simultaneously** with $\kappa / L = 1.0$!
   - **Exact Extra Invariant Pinpointed (Co-Degree-3 Tensor $H_{M-3}$ + Conditional $K_4^{(3)}$ Core):**
     1. Conditioning on the $O(m^2)$ global linear hash forms of $F_{\mathrm{multi}}$ and the $O(c \log M)$ BCH syndrome forms of $B_c(A)$ collapses both $F_{\mathrm{multi}}$ and $B_c(A)$ to **constants** on an affine subspace of dimension $M - O(m^2)$, whereas $S_m, K_k$ retain $\Theta(m^3)$ coupled $K_4^{(3)}$ tetrahedral obstructions.
     2. Against the $(M-1)$-gate symplectic product rival $F_{\mathrm{symp}}$ (which defeated $H_{M-2}$ in Cycle 1), we computed the exact top-3 co-degree tensor $H_{M-3} = H_{29}$ across all $\binom{32}{3} = 4{,}960$ triples on $m = 4$ ($M = 32$): **$H_{29}(S_4)$ has `1,504` ones and $32 \times 496$ flattening $\mathbb{F}_2$-rank `31/32` (a 1D parity-conservation radical!), whereas $H_{29}(F_{\mathrm{symp}})$ has `3,784` ones, full flattening rank `32/32`, and disagrees on `3,128 / 4,960` (`63.1%`) triples!**

---

## 2. Kernel-Checked Lean 4.36.0 Theorems (`MultiCutReuse.lean`)

All 47 exported theorems in `MultiCutReuse.lean` (21 headline theorems summarized below plus 26 supporting exported theorems) compile under `lean -j1 -DwarningAsError=true` (Lean 4.36.0, exit code 0) with zero `sorry`, zero `native_decide`, and standard axioms `[propext, Classical.choice, Quot.sound]` only (all 47 verified via `#print axioms` in `MultiCutReuse.lean.out`):

| Lean Theorem | Mathematical Statement |
| :--- | :--- |
| `matJXorI_sq_even` | $(J_n \oplus I_n)^2 = I_n$ over $\mathbb{F}_2$ for all even $n$. |
| `card_triple` | $|\mathrm{Triple}\; m| = \binom{m}{3}$. |
| `eval_S_baseInst`, `eval_L_baseInst`, `cardE_baseInst`, `eval_K_baseInst` | Base Theorem 1.1 embedding on `Fin (2r + 4)`: `eval_S = [u = v]`, `eval_L = true`, `cardE = 2r + 4`, `eval_K k = [u ≠ v]` ($k < 2r+4$). |
| `majCut_exact_balance` | Every majority triple-cut $|S| = k$ in `Fin (2k)` satisfies $|\mathcal{T}_A(S)| = |\mathcal{T}_B(S)|$ and $|\mathcal{T}_A(S)| + |\mathcal{T}_B(S)| = \binom{2k}{3}$. |
| `majCutA_inj_on_half` | Injectivity $\mathcal{T}_A(S_1) = \mathcal{T}_A(S_2) \iff S_1 = S_2$ for $|S_1| = |S_2| = k \ge 3$. |
| `card_majorityTripleCutFamily` | Exact family size $|\mathcal{F}_r| = \binom{2r+4}{r+2} = \binom{m}{m/2}$ ($r \ge 1$). |
| `majority_cut_embeds_S_and_K` | Every cut $C \in \mathcal{F}_r$ is exact-half balanced and embeds $I_{2^r}$ in `eval_S` and $J_{2^r} \oplus I_{2^r}$ in `eval_K k` ($k < 2r+4$) via `permInst`. |
| `decider_factors_through_crossChange` | Structural induction on `SignCircuitCut.Prog`: every `D : Decider n` factors across `isA` through $2 c_{\mathrm{cross}} + 1$ Alice summary bits. |
| `eval_S_majority_cut_crossChange_ge`, `eval_K_majority_cut_crossChange_ge` | Per-cut cross-AND bound $r \le 2 c_{\mathrm{cross}}^{(C)} + 1$ and $\lfloor r/2 \rfloor \le c_{\mathrm{cross}}^{(C)}$ on every $C \in \mathcal{F}_r$. |
| `sum_crossChangeCount_le_mul_changeCount`, `multicut_reuse_lower_bound` | Structural double-counting $\sum_{a \in \mathrm{cuts}} c_{\mathrm{cross}}^{(a)}(D) \le \kappa \cdot D.\mathrm{changeCount}$ under gate reuse $\mu(g) \le \kappa$. |
| `eval_K_simultaneous_multicut_reuse_bound`, `eval_S_simultaneous_multicut_reuse_bound` | End-to-end bounds $\binom{2r+4}{r+2}\lfloor r/2 \rfloor \le \kappa \cdot D.\mathrm{changeCount}$ and $\binom{2r+4}{r+2}(r - 1) \le 2 \kappa \cdot D.\mathrm{changeCount}$. |
| `global_xor_conj_mul_transpose_eq_one` | Global-XOR-hash conjunction matrix $P_{u,v} = [\varphi_A u = \varphi_B v]$ (realized by $r-1$ AND gates in `falsify_multicut.py`) satisfies $P P^T = I$ over $\mathbb{F}_2$ whenever $\varphi_A, \varphi_B : (\mathrm{Fin}\; r \to \mathbb{Z}/2) \simeq (\mathrm{Fin}\; r \to \mathbb{Z}/2)$ are bijective. |
| `simultaneous_radical_core_price_diff`, `radical_superadditivity_of_isotropic_creation` | Concrete bilinear radical formula $d_{\min}(U \sqcup V) - d_{\min}(U) - d_{\min}(V) = r(U \sqcup V) - r(U) - r(V) - \dim(U \sqcap V)$ and strict superadditivity. |
| `multicut_radical_gluing_and_cmi_theorem` | Exact decomposition of `corePrice B T - corePrice B S₁ - corePrice B S₂` into `CharacterNetGluing.gluingDefect T S₁ S₂` plus global radical creation, joined with `0 ≤ SeamShannon.cmi u w y P`. |

---

## 3. Exact Numerical Tables from Adversarial Falsification (`falsify_multicut.out`)

### 3.1 Cut-Crossing Reuse Ratio $\kappa / L$ on Explicit Rival DAGs

1. **Explicit 698-AND, 1353-XOR `B_2(A)` BCH Syndrome-Decoding DAG ($m = 6, M = 160, L = \binom{6}{3} = 20$ cuts):**

| Stage in `B_2(A)` DAG | AND Gates | $\mu_{\min}$ | $\mu_{\max}$ | $\mu_{\mathrm{avg}}$ | $\mu_{\mathrm{avg}} / L$ | Mechanism |
| :--- | ---: | ---: | ---: | ---: | ---: | :--- |
| `local_mismatch` ($m_T$) | 140 | 0 | 0 | 0.00 | **0.000** | Purely intra-triple ($T \in \mathcal{T}_A$ or $\mathcal{T}_B$) |
| `adder_tree` ($h(A) \le 2$) | 61 | 8 | 20 | 16.98 | **0.849** | Binary tree merging $m_T$ across triples |
| `bch_syndrome_gf` ($\mathbb{F}_{32}$) | 337 | 20 | 20 | 20.00 | **1.000** | **0-AND XOR syndromes $S_1, S_3, Y_0, Y_1$ span all 20 triples** |
| `local_L` ($\ell_T$) | 140 | 0 | 0 | 0.00 | **0.000** | Purely intra-triple |
| `tree_L` ($\bigwedge_T \ell_T \wedge [h \le 2]$) | 20 | 8 | 20 | 18.20 | **0.910** | Global conjunction tree |
| **Total `B_2(A)` DAG** | **698** | **0** | **20** | **11.66** | **0.5831** | $\kappa_{\max}/L = \mathbf{1.0000}$, $\sum_g \mu(g) = 8{,}140$ |

2. **Scaling of $\kappa / L$ Across $m = 8, 10, 12$ ($L = \binom{m}{m/2}$):**

| $m$ | $M = 8\binom{m}{3}$ | $L = \binom{m}{m/2}$ | Rival Circuit | AND Gates $s$ | $\kappa_{\max} / L$ | $\kappa_{\mathrm{avg}} / L$ | Avg $c_{\mathrm{cross}}$ per Cut |
| --: | --: | --: | :--- | --: | --: | --: | --: |
| 8 | 448 | 70 | `B_3(A)` ($c = 3$) | 1,325 | **1.0000** | **0.3820** | 506.1 |
| 8 | 448 | 70 | `q8ClosedFourLoop` | 298 | **1.0000** | **0.9932** | 296.0 |
| 10 | 960 | 252 | `B_4(A)` ($c = 4$) | 2,936 | **1.0000** | **0.3981** | 1,168.9 |
| 10 | 960 | 252 | `q8ClosedFourLoop` | 640 | **1.0000** | **0.9966** | 637.8 |
| 12 | 1,760 | 924 | `B_4(A)` ($c = 4$) | 4,977 | **1.0000** | **0.3461** | 1,722.7 |
| 12 | 1,760 | 924 | `q8ClosedFourLoop` | 1,172 | **1.0000** | **0.9985** | 1,170.2 |

### 3.2 Simultaneous Orthogonal Multi-Cut Rank & Symplectic $\Delta^2$-Rank Audit ($m = 10, 12$)

| Function | AND Gates ($m=10$ / $m=12$) | $m=10$ (6 orth cuts, $2^r=8$) Per-Cut Ranks | $m=10$ $\sum \mathrm{rk}$ | $m=12$ (3 orth cuts, $2^r=16$) Per-Cut Ranks | $m=12$ $\sum \mathrm{rk}$ |
| :--- | :--- | :--- | --: | :--- | --: |
| **`K_{m-1}(A)` [target]** | $\ge M - O(\log m)$ | `[8, 8, 8, 8, 8, 8]` | **48** | `[16, 16, 16]` | **48** |
| **`S_m(A)` [target]** | $\ge M - 1$ | `[8, 8, 8, 8, 8, 8]` | **48** | `[16, 16, 16]` | **48** |
| `L(A)` | `959` / `1759` | `[1, 1, 1, 1, 1, 1]` | 6 | `[1, 1, 1]` | 3 |
| `broadcast18` | `1` / `1` | `[3, 4, 3, 4, 2, 4]` | 20 | `[4, 3, 3]` | 10 |
| `B(A)` [cut0-adapted] | $O(M)$ | `[1, 0, 0, 0, 0, 0]` | 1 | `[2, 0, 0]` | 2 |
| `B_4(A)` [cut0-adapted] | $O(M \log M)$ | `[6, 0, 0, 0, 0, 0]` | 6 | `[12, 0, 0]` | 12 |
| `Q_s` (deg-2 global) | `960` / `1760` | `[4, 5, 3, 4, 4, 5]` | 25 | `[6, 5, 5]` | 16 |
| `q8ClosedFourLoop` | `640` / `1172` | `[3, 1, 2, 3, 1, 4]` | 14 | `[4, 5, 5]` | 14 |
| **`F_conj` (XOR-hash!)** | **`2` / `3` ANDs (!)** | `[4, 4, 2, 2, 4, 2]` | 18 | **`[16, 16, 16]` (!)** | **48 (!)** |
| **`F_multi` (XOR-hash!)** | **`60` / `108` ANDs** | `[6, 7, 7, 6, 5, 6]` | **37** | `[13, 14, 14]` | **41** |

---

## 4. Key Adversarial Findings & Exact Invariant Needed for Cycle 2 Synthesis

1. **Why Multi-Cut Rank Alone Cannot Force $\omega(M)$ Without Bounding Global XOR Pre-Hashing ($\kappa$):**
   Although $\Phi_{\mathrm{rank}}$ defeats `L(A)`, `broadcast18`, `B(A)`, `B_c(A)` ($c = o(m/\log m)$), `Q_s`, and `q8ClosedFourLoop`, **free global $\mathbb{F}_2$-linear `other` (XOR) compression** enables $(r-1)$ AND gates in $F_{\mathrm{conj}}(A) = \prod_{i=1}^r (1 \oplus \ell_i(A))$ to act across $\kappa = L$ cuts simultaneously (`global_xor_conj_mul_transpose_eq_one`), achieving full rank $2^r$ whenever the induced $r \times r$ matrices $(M_A^{(S)}, M_B^{(S)})$ lie in $\mathrm{GL}_r(\mathbb{F}_2) \times \mathrm{GL}_r(\mathbb{F}_2)$ (probability $\gamma_r^2 > 0.0834$, matching the measured `14.9%` at $m=8$ and `9.9%` at $m=10$, and hitting `[16, 16, 16]` across all 3 orthogonal cuts at $m=12$ with **3 AND gates**).
2. **Exact Extra Invariants That Block Amortization and Hybrid Rivals ($F_{\mathrm{symp}} \oplus F_{\mathrm{multi}} \oplus B_c$):**
   - **Affine-Kernel Conditioning + Dense $K_4^{(3)}$ Coupled Core:** Conditioning on the $d = O(m^2)$ global linear forms of $F_{\mathrm{multi}}$ and the $O(c \log M)$ BCH syndrome forms of $B_c(A)$ kills both $F_{\mathrm{multi}}$ and $B_c(A)$ to **constants** on an affine subspace of dimension $M - O(m^2)$, leaving $\Theta(m^3) = \Theta(M)$ coupled $K_4^{(3)}$ Steiner tetrahedra intact on $S_m$ and $K_k$.
   - **Top-3 Co-Degree Tensor $H_{M-3}$ Separation Against Symplectic Product Rivals (`falsify_multicut.out` §5):** On $m = 4$ ($M = 32$), the 31-AND symplectic product rival $F_{\mathrm{symp}}$ matches $\deg 32 = 1$, $\deg 31 = 0$, and all $496$ entries of $H_{30}(S_4)$, **but fails catastrophically at co-degree 3 ($H_{29}$)**: $H_{29}(S_4)$ has `1,504 / 4,960` ones and flattening rank **`31 / 32`** (a nontrivial 1D radical!), whereas $H_{29}(F_{\mathrm{symp}})$ has `3,784 / 4,960` ones, full flattening rank **`32 / 32`**, and **`3,128 / 4,960` mismatches** (`63.1%`).
