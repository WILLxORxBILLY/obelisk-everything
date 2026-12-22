# Extensions 2A & 2B: Weakly Symmetric Subgroup Gauging and Sandwiched Hecke Rings

This note documents two machine-verified mathematical extensions of the twisted gauging projector theorem for Cao–Miao–Yamazaki (`arXiv:2501.12514`, Sections 3.2 and 4.3), independently verified by:
1. Exact microscopic lattice-matrix tests in `verify_extensions.py` (zero external dependencies, tolerance $10^{-11}$).
2. Standalone Lean 4.36.0 proofs in `TwistedGaugingExtensions.lean` (`lean -j1 -DwarningAsError=true`, zero warnings/errors, all 22 audited theorems depending only on `[propext, Classical.choice, Quot.sound]`).

---

## Extension 2A: Unified Weakly Symmetric / Non-Invertible Subgroup Gauging (Sec. 4.3)

### Setup
Let $G$ be any finite group, $H \le G$ any subgroup (normal or non-normal), $g \in N_G(H)$ any twist in the normalizer of $H$, $L = m + 1 \ge 1$ any ring length, and $R : G^L \to U(\mathcal{H}_{\text{matter}})$ any finite-dimensional unitary matter representation. On the extended lattice Hilbert space $\mathcal{H}_{\text{matter}} \otimes \mathbb{C}[G]^{\otimes L}$, define:
- Full $G$-Gauss-law projector $P_{\mathrm{Gauss}}^G = |G|^{-L} \sum_{k \in G^L} G(k)$,
- Subgroup $H$-Gauss-law projector $P_{\mathrm{Gauss}}^H = |H|^{-L} \sum_{k \in H^L} G(k)$,
- Link coset projector $\Pi_{H^{L-1} \times H g}$ onto configurations with $h_0, \dots, h_{L-2} \in H$ and $h_{L-1} \in H g$,
- Twisted $H$-gauged sector projector $P_H^{(g)} := P_{\mathrm{Gauss}}^H \Pi_{H^{L-1} \times H g}$ (Hermitian idempotent whenever $g \in N_G(H)$),
- Unified $g$-twisted weakly symmetric gauging operator:
  $$\mathcal{D}_{H \to G}^{(g)} := \left(\frac{|G|}{|H|}\right)^{L/2} P_{\mathrm{Gauss}}^G P_H^{(g)}.$$

### Main Theorems
1. **Exact Intertwining & Factorization (`dualitySubgroup_intertwines`, `dualitySubgroup_factorization`):**
   - For any gauge-invariant Hamiltonian $\tilde{H}_G$ commuting with $P_{\mathrm{Gauss}}^G$ and $P_H^{(g)}$,
     $$\mathcal{D}_{H \to G}^{(g)} \bigl(P_H^{(g)} \tilde{H}_G P_H^{(g)}\bigr) = \bigl(P_{\mathrm{Gauss}}^G \tilde{H}_G P_{\mathrm{Gauss}}^G\bigr) \mathcal{D}_{H \to G}^{(g)}.$$
   - For every $h \in H$, the two-step gauging factors exactly:
     $$\mathcal{D}_{H \to G}^{(g)} \mathcal{D}_H^{(h g)} = \mathcal{D}_G^{(h g)}.$$

2. **Unified Weakly Symmetric Character-Weighted Master Identity (`dualitySubgroup_mul_conjTranspose_eq_sum_wilsonFwd`, `dualitySubgroup_mul_conjTranspose_eq_sum_wilsonBwd`):**
   Define the subgroup-averaged twisted character
   $$\chi_{\hat{g}}^{(H)}(g) := \frac{1}{|H|} \sum_{h \in H} \chi_{\hat{g}}(h g) = \mathrm{Tr}_{V_{\hat{g}}^H}\bigl(\rho_{\hat{g}}(g)\bigr).$$
   Then for all finite $G$, all $H \le G$, all $g \in N_G(H)$, all $L \ge 1$, and all local unitary representations $R$:
   $$\mathcal{D}_{H \to G}^{(g)} \bigl(\mathcal{D}_{H \to G}^{(g)}\bigr)^\dagger = \sum_{\hat{g} \in \mathrm{Irr}(G)} \overline{\chi_{\hat{g}}^{(H)}(g)}\, \tilde{\mathcal{O}}_{\hat{g}}^{(+)} = \sum_{\hat{g} \in \mathrm{Irr}(G)} \chi_{\hat{g}}^{(H)}(g)\, \tilde{\mathcal{O}}_{\hat{g}}^{(-)},$$
   where $\tilde{\mathcal{O}}_{\hat{g}}^{(\pm)} = P_{\mathrm{Gauss}}^G \tilde{\mathcal{O}}_{\text{ext},\hat{g}}^{(\pm)} P_{\mathrm{Gauss}}^G$ are the forward/backward dual $\mathrm{Rep}(G)$ Wilson loops.
   - **Special case $H = \{1\}$:** recovers the strongly symmetric twisted projector theorem (Sec. 3.1, Eq. `(eq:DDdagger)`).
   - **Special case $g = 1$:** $\chi_{\hat{g}}^{(H)}(1) = \dim(V_{\hat{g}}^H) = m_{\hat{g}}(\mathrm{Ind}_H^G(\mathbf{1}_H))$, recovering untwisted Frobenius-subalgebra gauging (e.g. $\mathcal{A} = \mathbf{1} \oplus \mathbf{S}$ for $G = S_3, H = \mathbb{Z}_2$, Eq. `(eq:DIzzIRL2)`).
   - **Orientation obstruction (`dualitySubgroup_unconjugated_fwd_eq_inv`):** under forward Wilson loops, omitting complex conjugation yields $\mathcal{D}_{H \to G}^{(g^{-1})} (\mathcal{D}_{H \to G}^{(g^{-1})})^\dagger$, which disagrees with $\mathcal{D}_{H \to G}^{(g)} (\mathcal{D}_{H \to G}^{(g)})^\dagger$ whenever $H g$ and $H g^{-1}$ are not conjugate in $G$ (verified for $\mathbb{Z}_6 / \mathbb{Z}_2$ and $(S_3 \times \mathbb{Z}_3)/(\mathbb{Z}_2 \times \{1\})$).

3. **Normal vs. Non-Normal Projector Dichotomy (`subClassCoeff_normal_eq_quotient_centralizer`, `s3_z2_subClassCoeff_three_values`):**
   On the conjugacy class $[w]$ of dual holonomy $w$, the eigenvalue of $\mathcal{D}_{H \to G}^{(g)} (\mathcal{D}_{H \to G}^{(g)})^\dagger$ is
   $$\lambda_{[w]}(H, g) = \frac{1}{|H|} \#\{x \in G \mid x^{-1} w x \in H g\} = \frac{|C_G(w)|}{|H|} \bigl|[w] \cap H g\bigr|.$$
   - When $H \trianglelefteq G$ is **normal**, $\lambda_{[w]}(H, g) = |C_{G/H}(g H)|\,\mathbf{1}_{w H \sim_{G/H} g H}$, so $\mathcal{D}_{H \to G}^{(g)} (\mathcal{D}_{H \to G}^{(g)})^\dagger$ is **always a scaled orthogonal projector**.
   - When $H \not\trianglelefteq G$ is **non-normal**, $\lambda_{[w]}(H, g)$ can take multiple distinct nonzero values across conjugacy classes, making $\mathcal{D}_{H \to G}^{(g)} (\mathcal{D}_{H \to G}^{(g)})^\dagger$ genuinely non-proportional to a projector. For $G = S_3$, $H = \mathbb{Z}_2$, $g = 1$, we formally prove $\lambda_{[1]} = 3$, $\lambda_{[(012)]} = 0$, $\lambda_{[(01)]} = 1$.

### Numerical Verification Summary (Ext 2A)

| Pair $(G, H)$ | Normal? | $L$ | $\dim \tilde{\mathscr{H}}_G$ | Cosets in $N_G(H)/H$ | Forward unconj. failures | Class eigenvalues $\lambda_{[w]}(H, g)$ |
|---|---:|---:|---:|---:|---:|---|
| $(S_3, \mathbb{Z}_2)$ | No | 2 | 5 | 1 | 0 | $g = 1$: `[3, 0, 1]` |
| $(D_8, \langle s \rangle)$ | No | 2 | 8 | 2 | 0 | $g = 1$: `[4, 0, 0, 2, 0]`; $g = r^2$: `[0, 0, 4, 2, 0]` |
| $(A_4, \mathbb{Z}_3)$ | No | 1 | 2 | 1 | 0 | $g = 1$: `[4, 1, 1, 0]` |
| $(\mathbb{Z}_6, \mathbb{Z}_2)$ | Yes | 2 | 6 | 3 | 2 | $g = 0$: `[3, 0, 0, 3, 0, 0]`; $g = 1$: `[0, 3, 0, 0, 3, 0]` |
| $(S_3 \times \mathbb{Z}_3, \mathbb{Z}_2 \times \{1\})$ | No | 1 | 3 | 3 | 2 | $g = (1,0)$: `[9, 0, 0, 0, 0, 0, 3, 0, 0]`; $g = (1,1)$: `[0, 9, 0, 0, 0, 0, 0, 3, 0]` |

---

## Extension 2B: Sandwiched Hecke Ring, Exact Global Sum, and Automorphism Sector-Exchanging Symmetries (Sec. 3.2)

### Setup
Let $G \le \mathsf{S}$ be a finite symmetry subgroup inside a larger finite group $\mathsf{S}$ acting unitarily by $O_s$ on matter, and let $K := G_g = C_G(g)$ be the centralizer of twist $g \in G$.

### Main Theorems
1. **Sandwiched Double-Coset Hecke Algebra (`sandwichedOp_doubleCoset_invariant`, `sandwichedOp_mul`, `heckeStructConst_dvd`, `heckeBasisOp_one`, `heckeBasisOp_mul`):**
   - For any strongly $K$-symmetric $D$ ($D O_k = D$ for $k \in K$) with $D^\dagger D = \sum_{k \in K} O_k$, the sandwiched operators $\tilde{O}_s := D O_s D^\dagger$ depend only on the double coset $K s K \in K \backslash \mathsf{S} / K$ and obey:
     $$\tilde{O}_{s_1} \tilde{O}_{s_2} = \sum_{k \in K} \tilde{O}_{s_1 k s_2}.$$
   - Defining the standard Hecke basis element $T_D := |K|^{-2} \sum_{x \in D} \tilde{O}_x = (|D|/|K|^2)\,\tilde{O}_s$:
     - **Exact unit:** $T_K = |K|^{-1} D D^\dagger = \Pi_{[g]}$.
     - **Exact integer structure constants:** $|K|$ divides $\#\{(x, y) \in D_1 \times D_2 \mid x y = s_3\}$ for every $s_3 \in D_3$, so
       $$c_{D_1, D_2}^{D_3} := \frac{\#\{(x, y) \in D_1 \times D_2 \mid x y = s_3\}}{|K|} \in \mathbb{N}, \qquad T_{D_1} T_{D_2} = \sum_{D_3 \in K \backslash \mathsf{S} / K} c_{D_1, D_2}^{D_3}\, T_{D_3}.$$

2. **Corrected Global Sandwiched Symmetry Operator (`globalSymOp_one`, `globalSymOp_mul`, `globalSymOp_comm_of_sector_eigenvalue`):**
   For any $s \in C_{\mathsf{S}}(G) = \bigcap_{g \in G} C_{\mathsf{S}}(g)$, define
   $$\tilde{\mathcal{O}}_s^{\text{global}} := \frac{1}{|G|} \sum_{g \in G} \mathcal{D}^{(g)} O_s (\mathcal{D}^{(g)})^\dagger = \sum_{c \in \mathrm{Conj}(G)} \frac{1}{|C_G(g_c)|}\, \mathcal{D}^{(g_c)} O_s (\mathcal{D}^{(g_c)})^\dagger.$$
   - $\tilde{\mathcal{O}}_1^{\text{global}} = P_{\text{dual}}$ (exact identity on the dual Hilbert space).
   - $\tilde{\mathcal{O}}_{s_1}^{\text{global}} \tilde{\mathcal{O}}_{s_2}^{\text{global}} = \tilde{\mathcal{O}}_{s_1 s_2}^{\text{global}}$ for all $s_1, s_2 \in C_{\mathsf{S}}(G)$ (exact unital group homomorphism).
   - $\tilde{\mathcal{O}}_s^{\text{global}}$ commutes with every dual $\mathrm{Rep}(G)$ Wilson loop.
   - All abstract hypotheses (`hD_cov`, `hD_orth`, `hDdagD`) are formally verified on the microscopic regular-chain operator `dualityReg` (`dualityReg_cov`, `dualityReg_orth`, `dualityReg_conjTranspose_mul`).

3. **Exact Characterization of the Sec. 3.2 Unnormalized Sum (`sec32_unnormalized_sum_eq_diag`, `sec32_unnormalized_sum_eq_one_iff_abelian`):**
   On the $L$-site regular chain, the unnormalized sum from Sec. 3.2 of `arXiv:2501.12514` evaluates to
   $$\sum_{g \in G} \frac{1}{|C_G(g)|} \mathcal{D}^{(g)} (\mathcal{D}^{(g)})^\dagger = \mathrm{diag}\bigl(h \mapsto |[W(h)]|\bigr),$$
   which equals the identity operator $\mathbb{I}$ **if and only if $G$ is Abelian**. For non-Abelian $G$ (e.g. $G = S_3$ or $D_8$), every conjugacy class $[h]$ of size $|[h]| > 1$ is overcounted by $|[h]|$.

4. **Unitary Automorphism / Normalizer Sector-Exchanging Symmetries (`autDual_eq_linkAut`, `autDual_unitary`, `autDual_conj_classProj`):**
   For any automorphism $\sigma \in \mathrm{Aut}(G)$ (in particular, conjugation $\sigma_n(g) = n g n^{-1}$ by $n \in N_{\mathsf{S}}(G)$),
   $$\tilde{\mathcal{U}}_\sigma := \frac{1}{|G|} \sum_{g \in G} \mathcal{D}^{(\sigma(g))} O_\sigma (\mathcal{D}^{(g)})^\dagger = L_\sigma$$
   collapses to the unitary dual link-automorphism operator $L_\sigma |h_0, \dots, h_{L-1}\rangle = |\sigma(h_0), \dots, \sigma(h_{L-1})\rangle$, satisfying $\tilde{\mathcal{U}}_\sigma^\dagger \tilde{\mathcal{U}}_\sigma = \tilde{\mathcal{U}}_\sigma \tilde{\mathcal{U}}_\sigma^\dagger = \mathbb{I}$ and exact conjugacy-class exchange $\tilde{\mathcal{U}}_\sigma \Pi_{[g]} \tilde{\mathcal{U}}_\sigma^\dagger = \Pi_{[\sigma(g)]}$.

### Numerical Verification Summary (Ext 2B)

| Embedding $G \le \mathsf{S}$ | $L$ | $|C_{\mathsf{S}}(G)|$ | $|N_{\mathsf{S}}(G)|$ | $G$ Abelian? | Sec. 3.2 unnormalized sum $= \mathbb{I}$? | Hecke ring, corrected global hom., & normalizer unitaries |
|---|---:|---:|---:|:---:|:---:|:---:|
| $\mathbb{Z}_2 < S_3$ | 1, 2 | 2 | 2 | Yes | Yes | PASS |
| $\mathbb{Z}_3 \trianglelefteq S_3$ | 1, 2 | 3 | 6 | Yes | Yes | PASS |
| $\mathbb{Z}_2 < D_8$ | 1 | 4 | 4 | Yes | Yes | PASS |
| $\mathbb{Z}_2 < A_4$ | 1 | 4 | 4 | Yes | Yes | PASS |
| $S_3 < S_3 \times \mathbb{Z}_3$ | 1 | 3 | 18 | No | **No** | PASS |
| $D_8 < D_8 \times \mathbb{Z}_2$ | 1 | 4 | 16 | No | **No** | PASS |
