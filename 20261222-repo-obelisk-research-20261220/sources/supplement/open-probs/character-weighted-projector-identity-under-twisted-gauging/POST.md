# Emergent Mind Finding Draft (`character-weighted-projector-identity-under-twisted-gauging`)

## Proposed Attribution
`Will (with Lean 4 & exact microscopic lattice verification)` *(editable upon confirmation)*

## Summary (plain text, <= 2,000 chars)
We prove the twisted finite-group gauging projector identity of Cao, Miao, and Yamazaki (arXiv:2501.12514, Section 3.1, Eq. (eq:DDdagger)) and its companion sector-isomorphism conjecture for all finite groups G, all chain lengths L >= 1, and all finite-dimensional on-site unitary G-representations, and establish the exact Wilson-loop orientation law required for complex characters. Under forward Wilson loops Õ_r^(+) D^(g) = χ_r(g) D^(g), the exact identity carries the conjugated character D^(g)(D^(g))† = |C_G(g)| Π_{[g]} = ∑_r conj(χ_r(g)) Õ_r^(+), while the unconjugated sum equals D^(g⁻¹)(D^(g⁻¹))† and is strictly orthogonal to D^(g)(D^(g))† whenever g is not conjugate to g⁻¹ (e.g. Z_3, Z_4, A_4); the literal unconjugated formula holds under the contragredient orientation Õ_r^(-) = (Õ_r^(+))†, with exact centralizer scaling |C_G(g)| and no extra non-Abelian prefactor. Both claims are independently verified by exact microscopic matrices across 7 finite groups (Z_2, Z_3, Z_4, S_3, D_8, Q_8, A_4) and a zero-sorry Lean 4 proof for arbitrary finite groups G and arbitrary L >= 1.

## Body (Markdown + LaTeX, <= 50,000 chars)

## Main Result

We prove the conjectured character-weighted projector identity for twisted finite-group gauging in Cao, Miao, and Yamazaki (arXiv:2501.12514, Section 3.1, Eq. `(eq:DDdagger)`) together with the companion sector-isomorphism conjecture $\tilde{\mathscr{H}}^c \simeq \mathscr{H}_g^{\hat{1}}$ for **arbitrary finite groups** $G$ (Abelian and non-Abelian), **arbitrary periodic chain lengths** $L \ge 1$, and **arbitrary finite-dimensional on-site unitary $G$-representations**. We also establish the exact orientation / complex-conjugation law governing non-real group elements ($[g] \neq [g^{-1}]$), confirm that no extra non-Abelian prefactor arises for non-central $g$, and prove that purely axiomatically Eq. `(eq:DDdagger)` is equivalent to sector-dimension equality $\dim \mathscr{H}_g^{\hat{1}} = \dim \tilde{\mathscr{H}}^{[g]}$.

1. **Exact Microscopic Twisted Projector Identity (All Finite $G$, All $L \ge 1$, Arbitrary On-Site Unitary Representations).**
   Let $\mathscr{H} = \bigotimes_{j=1}^L \mathcal{H}_j$ carry finite-dimensional on-site unitary $G$-representations $u_j : G \to U(\mathcal{H}_j)$ with global symmetry $\mathcal{O}_k = \bigotimes_{j=1}^L u_j(k)$. Gauge $G$ by introducing link spaces $\mathbb{C}[G]$ on bonds $(j, j+1)$ ($L+1 \equiv 1$) with local Gauss-law generators
   $$G_j(k) = u_j(k) \otimes L_{j,j+1}(k) \otimes R_{j-1,j}(k), \qquad L_e(k)|h\rangle = |kh\rangle,\quad R_e(k)|h\rangle = |hk^{-1}\rangle,$$
   Gauss-law projector $P_{\mathrm{Gauss}} = |G|^{-L} \sum_{\mathbf{k} \in G^L} \prod_{j=1}^L G_j(k_j)$, gauge-invariant dual Hilbert space $\tilde{\mathscr{H}} = \mathrm{Im}(P_{\mathrm{Gauss}})$, minimally coupled dual Hamiltonian $\tilde{\mathbf{H}}$, and twisted duality operators
   $$\mathcal{D}^{(g)} = |G|^{L/2}\, P_{\mathrm{Gauss}} \circ \bigl(\mathbb{I}_{\mathscr{H}} \otimes |1,\dots,1,g\rangle\bigr) : \mathscr{H}_g \to \tilde{\mathscr{H}}.$$
   Let $W(\mathbf{h}) = h_{1,2} h_{2,3} \cdots h_{L,1}$ denote the ordered ring holonomy, and define the forward and backward (contragredient) $\mathrm{Rep}(G)$ Wilson-loop operators on $\tilde{\mathscr{H}}$ by
   $$\tilde{\mathcal{O}}_{\hat{g}}^{(+)} = P_{\mathrm{Gauss}}\!\left(\mathbb{I}_{\mathscr{H}} \otimes \sum_{\mathbf{h} \in G^L} \chi_{\hat{g}}(W(\mathbf{h}))\,|\mathbf{h}\rangle\langle\mathbf{h}|\right)\!P_{\mathrm{Gauss}}, \qquad \tilde{\mathcal{O}}_{\hat{g}}^{(-)} = \bigl(\tilde{\mathcal{O}}_{\hat{g}}^{(+)}\bigr)^\dagger = \tilde{\mathcal{O}}_{\overline{\hat{g}}}^{(+)}.$$
   Then for **every** finite group $G$, **every** $L \ge 1$, **every** $g \in G$, and **every** $G$-symmetric lattice Hamiltonian $\mathbf{H}$ (with $g$-twisted Hamiltonian $\mathbf{H}^g$):
   - **Intertwining:** $\mathcal{D}^{(g)} \mathbf{H}^g = \tilde{\mathbf{H}} \mathcal{D}^{(g)}$.
   - **Original-side projector (Sec. 3.1, Eq. `(eq:DdaggerD)`):**
     $$\bigl(\mathcal{D}^{(g)}\bigr)^\dagger \mathcal{D}^{(g)} = \sum_{k \in C_G(g)} \mathcal{O}_k \in \mathrm{End}(\mathscr{H}_g).$$
   - **Twisted strong symmetry:** $\tilde{\mathcal{O}}_{\hat{g}}^{(+)} \mathcal{D}^{(g)} = \chi_{\hat{g}}(g)\,\mathcal{D}^{(g)}$ and $\tilde{\mathcal{O}}_{\hat{g}}^{(-)} \mathcal{D}^{(g)} = \overline{\chi_{\hat{g}}(g)}\,\mathcal{D}^{(g)}$.
   - **Dual-side character-weighted projector (resolving Sec. 3.1, Eq. `(eq:DDdagger)`):**
     $$\mathcal{D}^{(g)} \bigl(\mathcal{D}^{(g)}\bigr)^\dagger = |C_G(g)|\,\Pi_{[g]} = \sum_{\hat{g} \in \mathrm{Irr}(G)} \overline{\chi_{\hat{g}}(g)}\,\tilde{\mathcal{O}}_{\hat{g}}^{(+)} = \sum_{\hat{g} \in \mathrm{Irr}(G)} \chi_{\hat{g}}(g)\,\tilde{\mathcal{O}}_{\hat{g}}^{(-)},$$
     where $\Pi_{[g]}$ is the orthogonal projector onto the conjugacy-class holonomy sector $\tilde{\mathscr{H}}^{[g]}$.
   - **Sector isomorphism and kernel/cokernel:** $\frac{1}{\sqrt{|C_G(g)|}}\mathcal{D}^{(g)} : \mathscr{H}_g^{\hat{1}} \xrightarrow{\sim} \tilde{\mathscr{H}}^{[g]}$ is a unitary isomorphism, with $\ker \mathcal{D}^{(g)} = (\mathscr{H}_g^{\hat{1}})^\perp$ and $\ker (\mathcal{D}^{(g)})^\dagger = (\tilde{\mathscr{H}}^{[g]})^\perp$.
   - **Conjugacy covariance and completeness:** $\mathcal{D}^{(x g x^{-1})} = \mathcal{D}^{(g)} \mathcal{O}_x^{-1}$, hence $\mathcal{D}^{(x g x^{-1})}(\mathcal{D}^{(x g x^{-1})})^\dagger = \mathcal{D}^{(g)}(\mathcal{D}^{(g)})^\dagger$, and $\sum_{g \in G} \mathcal{D}^{(g)}(\mathcal{D}^{(g)})^\dagger = |G|\,\mathbb{I}_{\tilde{\mathscr{H}}}$.

2. **Sharp Complex-Character / Orientation Obstruction.**
   Under the forward Wilson-loop convention $\tilde{\mathcal{O}}_{\hat{g}}^{(+)} \mathcal{D}^{(g)} = \chi_{\hat{g}}(g)\,\mathcal{D}^{(g)}$, the **literal unconjugated** character sum evaluates to the *inverse* conjugacy-class projector:
   $$\sum_{\hat{g} \in \mathrm{Irr}(G)} \chi_{\hat{g}}(g)\,\tilde{\mathcal{O}}_{\hat{g}}^{(+)} = |C_G(g)|\,\Pi_{[g^{-1}]} = \mathcal{D}^{(g^{-1})} \bigl(\mathcal{D}^{(g^{-1})}\bigr)^\dagger.$$
   On the regular $G$-spin chain ($\mathcal{H}_j = \mathbb{C}[G]$), the unconjugated forward formula agrees with $\mathcal{D}^{(g)}(\mathcal{D}^{(g)})^\dagger$ **if and only if** $g$ is conjugate to $g^{-1}$ in $G$ (a real/ambivalent element). Whenever $[g] \neq [g^{-1}]$ (e.g. $g = 1, 2 \in \mathbb{Z}_3$; $g = 1, 3 \in \mathbb{Z}_4$; or all eight 3-cycles in $A_4$), the unconjugated forward formula fails maximally: its product with $\mathcal{D}^{(g)}(\mathcal{D}^{(g)})^\dagger$ vanishes identically. One cannot simultaneously have $\tilde{\mathcal{O}}_{\hat{g}}\mathcal{D}^{(g)} = \chi_{\hat{g}}(g)\,\mathcal{D}^{(g)}$ and $\mathcal{D}^{(g)}(\mathcal{D}^{(g)})^\dagger = \sum_{\hat{g}} \chi_{\hat{g}}(g)\,\tilde{\mathcal{O}}_{\hat{g}}$ for non-real $g$; precisely one of the two must carry $\overline{\chi_{\hat{g}}(g)} = \chi_{\hat{g}}(g^{-1})$.

3. **Non-Abelian Centralizer Scaling (No Extra Prefactor in Eq. `(eq:DDdagger)`).**
   For non-Abelian $G$ and non-central $g$ ($|[g]| > 1$, $C_G(g) \neq G$), **no** extra factor of $|G|/|C_G(g)|$ enters Eq. `(eq:DDdagger)`. Although $P_{\mathrm{Gauss}}$ automatically symmetrizes $|1,\dots,1,g\rangle$ across the entire conjugacy class $[g]$ so that $\mathcal{D}^{(g)}$ maps into the gauge-invariant space $\tilde{\mathscr{H}}$, the stabilizer of $(1,\dots,1,g)$ in $G^L$ is the constant centralizer subgroup $\{(k,\dots,k) : k \in C_G(g)\}$ of order $|C_G(g)|$. Thus:
   - $(\mathcal{D}^{(g)})^\dagger \mathcal{D}^{(g)} = \sum_{k \in C_G(g)} \mathcal{O}_k$ has nonzero eigenvalue $|C_G(g)|$,
   - every link configuration $\mathbf{h}$ with $W(\mathbf{h}) \in [g]$ has orbit-stabilizer multiplicity $|C_G(g)|$ in $\sum_{\mathbf{k} \in G^L} |\mathbf{k}\cdot\mathbf{h}^{(g)}\rangle\langle\mathbf{k}\cdot\mathbf{h}^{(g)}|$,
   - Schur's second orthogonality relation $\sum_{\hat{g} \in \mathrm{Irr}(G)} \overline{\chi_{\hat{g}}(g)}\,\chi_{\hat{g}}(h) = |C_G(g)|\,\mathbf{1}_{h \in [g]}$ matches the exact scalar $|C_G(g)|$, and
   - summing over all $g \in G$ gives $\sum_{c \in \mathrm{Conj}(G)} |c|\,|C_G(c)|\,\Pi_c = |G|\,\mathbb{I}_{\tilde{\mathscr{H}}}$ by the Orbit–Stabilizer theorem.

4. **Axiomatic Equivalence of Conjectures 1 and 2 (Why Strong Symmetry Alone Is Insufficient).**
   Purely algebraically, given any finite-dimensional operator $D : \mathscr{H}_g \to \tilde{\mathscr{H}}$, $k > 0$, and orthogonal projectors $P_0 \in \mathrm{End}(\mathscr{H}_g)$ and $P_1 \in \mathrm{End}(\tilde{\mathscr{H}})$ with $D^\dagger D = k\,P_0$ and $P_1 D = D$, we prove
   $$D D^\dagger = k\,P_1 \iff \mathrm{Tr}(P_0) = \mathrm{Tr}(P_1).$$
   Applied with $k = |C_G(g)|$, $P_0 = P_{\mathscr{H}_g^{\hat{1}}}$, and $P_1 = \Pi_{[g]}$, **Conjecture 1** (Eq. `(eq:DDdagger)` with matching orientation) is **logically equivalent** to **Conjecture 2** ($\dim \mathscr{H}_g^{\hat{1}} = \dim \tilde{\mathscr{H}}^{[g]}$). Without sector-dimension equality (surjectivity onto $\tilde{\mathscr{H}}^{[g]}$), strong symmetry and Eq. `(eq:DdaggerD)` alone do not imply Eq. `(eq:DDdagger)` (e.g., $D = (\sqrt{6}, 0)^\top : \mathbb{C} \to \mathbb{C}^2$ for $G = S_3, g = 1$ satisfies $D^\dagger D = 6$ and $\tilde{\mathcal{O}}_{\hat{g}} D = \dim(\hat{g}) D$, yet $D D^\dagger = \mathrm{diag}(6, 0) \neq 6\,\mathbb{I}_2$).

---

## Proof Method

### 1. General Gauss-Law Derivation (Arbitrary Finite $G$, $L \ge 1$, Arbitrary Unitary Reps)

Let $\mathbf{h}^{(g)} = (1,\dots,1,g) \in G^L$ and let $\mathbf{k} \in G^L$ act on links by $(\mathbf{k} \cdot \mathbf{h})_{j,j+1} = k_j h_{j,j+1} k_{j+1}^{-1}$.
- **Stabilizer:** $\mathbf{k} \cdot \mathbf{h}^{(g)} = \mathbf{h}^{(g)}$ forces $k_1 = \dots = k_L =: k$ on the $L-1$ identity links and $k g k^{-1} = g$ on link $(L, 1)$, i.e., $k \in C_G(g)$. Hence
  $$(\mathcal{D}^{(g)})^\dagger \mathcal{D}^{(g)} = |G|^L\, \iota_g^\dagger P_{\mathrm{Gauss}} \iota_g = \sum_{\mathbf{k} \in G^L} U(\mathbf{k})\,\delta_{\mathbf{k}\cdot\mathbf{h}^{(g)},\,\mathbf{h}^{(g)}} = \sum_{k \in C_G(g)} \mathcal{O}_k.$$
- **Orbit and cancellation of matter operators:** Using $G(\mathbf{k})^\dagger P_{\mathrm{Gauss}} = P_{\mathrm{Gauss}}$ and unitarity $U(\mathbf{k}) U(\mathbf{k})^\dagger = \mathbb{I}_{\mathscr{H}}$:
  $$\begin{aligned}
  \mathcal{D}^{(g)} (\mathcal{D}^{(g)})^\dagger
  &= |G|^L\, P_{\mathrm{Gauss}}\bigl(\mathbb{I}_{\mathscr{H}} \otimes |\mathbf{h}^{(g)}\rangle\langle\mathbf{h}^{(g)}|\bigr) P_{\mathrm{Gauss}} \\
  &= \sum_{\mathbf{k} \in G^L} G(\mathbf{k})\bigl(\mathbb{I}_{\mathscr{H}} \otimes |\mathbf{h}^{(g)}\rangle\langle\mathbf{h}^{(g)}|\bigr) G(\mathbf{k})^\dagger P_{\mathrm{Gauss}} \\
  &= \sum_{\mathbf{k} \in G^L} \bigl(\mathbb{I}_{\mathscr{H}} \otimes |\mathbf{k}\cdot\mathbf{h}^{(g)}\rangle\langle\mathbf{k}\cdot\mathbf{h}^{(g)}|\bigr) P_{\mathrm{Gauss}}.
  \end{aligned}$$
  For each $\mathbf{h} \in G^L$, $\mathbf{k} \mapsto k_1$ bijects $\{\mathbf{k} \in G^L : \mathbf{k}\cdot\mathbf{h}^{(g)} = \mathbf{h}\}$ with $\{x \in G : x g x^{-1} = W(\mathbf{h})\}$, whose cardinality is $|C_G(g)|\,\mathbf{1}_{W(\mathbf{h}) \in [g]}$. Because $W(\mathbf{k}\cdot\mathbf{h}) = k_1 W(\mathbf{h}) k_1^{-1}$, $\mathbb{I}_{\mathscr{H}} \otimes \Pi_{[g]}^{\mathrm{gauge}}$ commutes with $P_{\mathrm{Gauss}}$, yielding
  $$\mathcal{D}^{(g)} (\mathcal{D}^{(g)})^\dagger = |C_G(g)|\, P_{\mathrm{Gauss}} \bigl(\mathbb{I}_{\mathscr{H}} \otimes \Pi_{[g]}^{\mathrm{gauge}}\bigr) P_{\mathrm{Gauss}} = |C_G(g)|\,\Pi_{[g]}.$$
- **Schur's Second Orthogonality:** Substituting $\sum_{\hat{g} \in \mathrm{Irr}(G)} \overline{\chi_{\hat{g}}(g)}\,\chi_{\hat{g}}(W(\mathbf{h})) = \sum_{\hat{g} \in \mathrm{Irr}(G)} \chi_{\hat{g}}(g)\,\overline{\chi_{\hat{g}}(W(\mathbf{h}))} = |C_G(g)|\,\mathbf{1}_{W(\mathbf{h}) \in [g]}$ gives both orientation forms of Eq. `(eq:DDdagger)` identically on $\tilde{\mathscr{H}}$.
- **Gauge-fixed regular $G$-spin chain ($\mathcal{H}_j = \mathbb{C}[G]$):** The unitary gauge-fixing transformation $|a_1,\dots,a_L\rangle \otimes |\mathbf{h}\rangle \mapsto |a_1,\dots,a_L\rangle \otimes |a_1^{-1} h_{1,2} a_2, \dots, a_L^{-1} h_{L,1} a_1\rangle$ decouples all matter sites into $|+\rangle^{\otimes L}$, yielding $\tilde{\mathscr{H}} \cong \mathbb{C}[G]^{\otimes L}$ and the closed-form duality matrix
  $$\mathcal{D}^{(g)} |a_1,\dots,a_L\rangle = |a_1^{-1} a_2,\; a_2^{-1} a_3,\; \dots,\; a_{L-1}^{-1} a_L,\; a_L^{-1} g a_1\rangle,$$
  which intertwines every $G$-symmetric twisted Hamiltonian $\mathbf{H}^g$ with the $g$-independent dual Hamiltonian $\tilde{\mathbf{H}}$.

### 2. Axiomatic Trace-Equivalence Proof

From $D^\dagger D = k P_0$ ($k > 0$), $(D(I - P_0))^\dagger (D(I - P_0)) = k(I - P_0)P_0(I - P_0) = 0 \implies D P_0 = D$. Thus $Q := k^{-1} D D^\dagger$ satisfies $Q^\dagger = Q = Q^2$ and $P_1 Q = Q P_1 = Q$, so $R := P_1 - Q$ is also an orthogonal projector. Hence $\mathrm{Tr}(R^\dagger R) = \mathrm{Tr}(R) = \mathrm{Tr}(P_1) - \mathrm{Tr}(P_0)$, which vanishes iff $R = 0$, i.e., $D D^\dagger = k P_1$.

---

## Independent Verification Evidence

### Verification 1: Exact Microscopic Matrix Computation Across 7 Finite Groups (Zero-Dependency Python)

The attached standalone Python 3 script (standard library only, tolerance $10^{-11}$) explicitly constructs and checks every matrix identity across:
- **Abelian real:** $\mathbb{Z}_2$ ($L = 1, 2, 3$; dim $2, 4, 8$).
- **Abelian complex:** $\mathbb{Z}_3$ ($L = 1, 2, 3$; dim $3, 9, 27$) and $\mathbb{Z}_4$ ($L = 1, 2, 3$; dim $4, 16, 64$) — confirming exact agreement with $\overline{\chi_{\hat{g}}(g)}\,\tilde{\mathcal{O}}_{\hat{g}}^{(+)}$ and $\chi_{\hat{g}}(g)\,\tilde{\mathcal{O}}_{\hat{g}}^{(-)}$, and exact orthogonal failure of the unconjugated forward sum on all non-real elements ($2/3$ elements in $\mathbb{Z}_3$, $2/4$ in $\mathbb{Z}_4$).
- **Non-Abelian real:** $S_3$ ($L = 1, 2, 3$; dim $6, 36, 216$), $D_8$ and $Q_8$ ($L = 1, 2, 3$; dim $8, 64, 512$) — confirming exact centralizer scaling $|C_G(g)|$ with no extra prefactor.
- **Non-Abelian complex:** $A_4$ ($L = 1, 2$; dim $12, 144$) — simultaneously verifying non-Abelian centralizer scaling and orthogonal failure of the unconjugated forward sum on all $8$ non-real 3-cycles.
- **Non-regular on-site unitary representations (full Gauss-law projector $P_{\mathrm{Gauss}}$):** nontrivial 1D irreps of $\mathbb{Z}_2, \mathbb{Z}_3, \mathbb{Z}_4$ ($L = 1, 2, 3$), 2D irreps of $S_3, D_8, Q_8$ ($L = 1, 2$), and 3D irrep of $A_4$ ($L = 1$).
- **Audit of explicit examples in arXiv:2501.12514:**
  - *Section 4.1 ($\mathbb{Z}_3$, XXZ $\to$ 3-state AFM, $L = 4$, $\dim \mathscr{H}_{\mathbb{Z}_3} = 18 = 2^L + 2(-1)^L$):* The dual shift $\mathsf{X}_{\mathbb{Z}_3}$ shifts $|s\rangle \mapsto |s-1 \pmod 3\rangle$, giving the backward eigenvalue $\mathsf{X}_{\mathbb{Z}_3}\mathcal{D}_{\mathbb{Z}_3}^{(a^x)} = \omega^{-x}\mathcal{D}_{\mathbb{Z}_3}^{(a^x)}$ (error $1.86 \times 10^{-15}$), explaining why the unconjugated formula $\mathbb{I}_{\mathbb{Z}_3} + \omega^x \mathsf{X}_{\mathbb{Z}_3} + \omega^{-x}\mathsf{X}_{\mathbb{Z}_3}^2$ holds. However, $\mathcal{D}_{\mathbb{Z}_3}^{(a^x)}$ as written with $\omega^{-x s_L}$ intertwines $\mathbf{H}_{\mathrm{XXZ},(\omega^{-x}, Z)}$ (error $2.20 \times 10^{-15}$) rather than $\mathbf{H}_{\mathrm{XXZ},(\omega^{+x}, Z)}$ (error $12.0$); correcting $\omega^{-x s_L} \to \omega^{+x s_L}$ restores intertwining with $\mathbf{H}_{\mathrm{XXZ},(\omega^{+x}, Z)}$ and flips the projector weights to $\overline{\chi_{\hat{g}}(a^x)}$.
  - *Section 3.2 (global sandwiched operator sum):* For non-Abelian $G$ ($S_3, D_8, Q_8, A_4$), summing $\sum_{g \in G} \frac{1}{|G_g|}\mathcal{D}^{(g)}\mathcal{O}_s(\mathcal{D}^{(g)})^\dagger$ over all $g \in G$ (evaluated at $s = 1$) equals $\mathrm{diag}(|[W(\mathbf{h})]|)$, overcounting non-central conjugacy classes by $|[g]| = |G|/|C_G(g)|$; summing over conjugacy-class representatives $\sum_{c \in \mathrm{Conj}(G)} \frac{1}{|G_{g_c}|}\mathcal{D}^{(g_c)}\mathcal{O}_s(\mathcal{D}^{(g_c)})^\dagger = \frac{1}{|G|}\sum_{g \in G}\mathcal{D}^{(g)}\mathcal{O}_s(\mathcal{D}^{(g)})^\dagger$ yields the exact global identity.

### Verification 2: Machine-Checked Lean 4.36.0 Proof (Arbitrary Finite Groups $G$, Arbitrary $L \ge 1$)

Independently of the finite-group computations, the complete general proof was formalized and machine-checked in Lean 4.36.0 with Mathlib (`lean -j1 -DwarningAsError=true`, zero `sorry`, zero `admit`, zero `native_decide`, zero warnings). Every theorem depends exclusively on the standard axioms `[propext, Classical.choice, Quot.sound]`:
- `exists_wedderburnSystem`, `schur_first_orthogonality`, `schur_second_orthogonality`: Wedderburn–Artin decomposition of $\mathbb{C}[G]$, Weyl's unitarian conjugation identity $\chi_i(g^{-1}) = \overline{\chi_i(g)}$, and Schur's first and second orthogonality relations for arbitrary finite groups $G$.
- `dualityOp_intertwines`, `dualityOp_conjTranspose_mul_self`, `dualityOp_mul_conjTranspose_eq_sum_wilsonFwd`, `dualityOp_mul_conjTranspose_eq_sum_wilsonBwd`, `unconjugated_fwd_eq_iff_isConj_inv`, `unconjugated_fwd_orthogonal_of_not_real`, `sum_dualityOp_mul_conjTranspose`: full regular $G$-spin chain theorem for all finite $G$ and all $L = m + 1 \ge 1$.
- `dualityExt_conjTranspose_mul_self`, `dualityExt_mul_conjTranspose_eq_sum_wilsonFwd`, `dualityExt_mul_conjTranspose_eq_sum_wilsonBwd`: full Gauss-law theorem for arbitrary finite-dimensional unitary representations of $G^L$.
- `projector_eq_iff_trace_eq`, `zmod3_unconjugated_fwd_ne`, `zmod4_unconjugated_fwd_ne`: axiomatic equivalence theorem and explicit $\mathbb{Z}_3, \mathbb{Z}_4$ forward-orientation obstruction proofs for all $L \ge 1$.

---

## Open Directions

The strongly symmetric finite-group gauging conjecture of Section 3.1 is completely settled. The remaining generalization noted in arXiv:2501.12514 is **weakly symmetric** gauging of non-invertible Frobenius subalgebras $\mathcal{A}$ inside general spherical fusion categories $\mathscr{C}$ (such as $\mathcal{A} = 1 + s \subset \mathrm{Rep}(S_3)$ in Section 4.3), where twisted sectors are indexed by objects of the Drinfeld center $\mathcal{Z}(\mathscr{C})$ and half-braiding eigenvalues replace finite-group characters.
