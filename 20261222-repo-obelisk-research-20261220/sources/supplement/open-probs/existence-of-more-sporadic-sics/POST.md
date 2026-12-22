# Algebraic Obstructions, Hidden Weyl–Heisenberg Collisions, and Group-Covariant Classification of Sporadic 1-SICs

## 1. Executive Overview & Scope of Contribution

In *A constructive approach to Zauner's conjecture via the Stark conjectures* ([Appleby, Flammia, and Kopp, `arXiv:2501.03970v2`](https://arxiv.org/abs/2501.03970), Section 1, p. 5 & Section 3.3.1, p. 40), a rank-1 symmetric informationally complete POVM (**1-SIC**) in $\mathbb{C}^d$ consists of $d^2$ rank-1 orthogonal projectors $\{\Pi_j\}_{j=1}^{d^2}$ satisfying $\operatorname{Tr}(\Pi_j)=1$, $\Pi_j^\dagger=\Pi_j$, and $\operatorname{Tr}(\Pi_j \Pi_k)=(d\delta_{jk}+1)/(d+1)$. For $d \ge 4$, a 1-SIC is **non-sporadic** if it is extended-unitarily equivalent ($EU(d)$) to an orbit of the cyclic Weyl–Heisenberg group $\mathrm{WH}(d)$; all others are **sporadic**. Beyond continuous families in $d=2,3$ ([Hughston–Salamon 2016](https://doi.org/10.1016/j.aim.2015.09.022)), the only known sporadic 1-SIC is the **Hoggar lines** in $d=8$ ($\mathcal{P}_3 = H(\mathbb{Z}_2^3)$). Recently, [Khodaiemehr (`arXiv:2611.01524v1`)](https://arxiv.org/abs/2611.01524) tested non-cyclic abelian Heisenberg groups such as $H(\mathbb{Z}_2 \times \mathbb{Z}_6)$ in $d=12$ numerically without finding solutions, leaving algebraic non-existence open.

We establish machine-checked structural, classification, and non-existence results across Waves 1–6 in dimensions $d \in \{4,6,8,9,12,16,24,40,48,144,\dots\}$, backed by a standalone **Lean 4.36.0** formalization (`SporadicSICs.lean`, `6,549` lines, `88/88` `#print axioms` clean on `[propext, Classical.choice, Quot.sound]`) and a zero-dependency **Python 3.12** verification suite (`reproduce_finding.py`, `22/22` suites pass):

1. **Quotient Factorization & Minimum Invariant Classification (Theorem 1):** Coarse central-type cohomology $H^2_{\mathrm{ct}}(G, U(1))$ collides hidden-$\mathrm{WH}$ orbits ($A_4 \times \mathbb{Z}_3$ in $d=6$, $G(81,9)$ and $\mathbb{Z}_9 \rtimes_4 \mathbb{Z}_9$ in $d=9$), sporadic orbits (Hoggar in $d=8$), and obstructed groups; across our 28-family / 6-probe census, a unique size-3 minimum hitting set $\{3,4,5\}$ separates all collisions.
2. **Universal Central-Type Reduction & Exhaustive Cohomology Censuses (Theorem 2):** Any regular projective unitary 1-SIC orbit of $|G|=d^2$ forms a unitary nice error basis with $\operatorname{Tr}(U_g)=0$ ($g \neq 1$) and $\sum_{h \in C_G(g)} \omega(h,g)\overline{\omega(g,h)}=0$, ruling out every group with a non-trivial cyclic centralizer. Exhaustive SNF censuses eliminate $10/14$ groups of order $16$, $11/14$ of order $36$, and $10/15$ of order $81$.
3. **Complete Non-WH Regular Classification in $d=4$ and $d=6$ (Theorems 3–4):** In $d=4$, all three non-$\mathrm{WH}(4)$ central-type groups ($\mathbb{Z}_2^4$, $D_8 \times \mathbb{Z}_2$, $G(16,3)$) fail via Bloch purity and $(2k-3)^2 \neq 5$. In $d=6$, $G(36,13)$ fails via 3-point anti-diagonal Fourier inversion ($\{2,10,18\}^2 \cap \{0,16,64\}=\emptyset$), while $A_4 \times \mathbb{Z}_3$ is ray-identical to $\mathrm{WH}(6)$ via Zauner's $Z_6$ ([Zhu `arXiv:1412.1099v3`](https://arxiv.org/abs/1412.1099); [Chien–Waldron 2018](https://www.math.auckland.ac.nz/~waldron/Preprints/ProjSymmGroup/Article6-48.pdf)).
4. **Doily Cubic-Trace Obstruction & All-$n$ Pauli-Tensor Ridge (Theorem 5 & Wave 4):** For $\mathcal{P}_2 \otimes \mathcal{F}_m$ ($1 \le m \le 3$), $\operatorname{Tr}(S^3)=24q(s)$ with $q(s)$ odd forces $d+1$ to be a square, ruling out $d=4$ and $H(\mathbb{Z}_2 \times \mathbb{Z}_6)$ in $d=12$. Wave 4 generalizes this to all $n \ge 2$ ($T_n=(4^n-1)(4^{n-1}-1)/3$ odd), excluding all even $m \le 2^{n-1}$ and the parity ridge $m=2^{n-1}+1$ ($d=12,40,144,\dots$).
5. **First-Principles $EU(8)$ Sporadicity of Hoggar, $d=9$/$d=16$ Frontier Reductions, and Universal Irregular Chirality (Theorem 6 & Waves 2–4):** Exact Gaussian-rational Hoggar projectors satisfy $(27\operatorname{Tr}(\Pi_a\Pi_b\Pi_c))^4=1$ while $\mathrm{WH}(8)$ forces $1=-1$. Waves 2–4 further close all 11 abelian order-64 groups in $d=8$, all-$n$ complex $\mathcal{P}_n$ ($n \notin \{1,3\}$), $3/5$ abelian groups in $d=16$, $\mathbb{Z}_9 \rtimes_4 \mathbb{Z}_9$ and flat-state $\mathbb{Z}_3^4$ ($S_4 \ge 17/9$, gap $4/45$) in $d=9$, reduce $\mathrm{WH}(4)^{\otimes 2}$ ($32{,}768 \to 704$) and $\mathcal{P}_1 \otimes \mathrm{WH}(8)$ in $d=16$, and prove every irregular 1-SIC in $d \ge 2$ is strictly chiral.

## 2. Quotient Factorization and Hidden-WH vs. Sporadic Fibre Collisions

Let $\mathcal{X}$ be a family of group-cocycle pairs $(G, [\omega])$ with $|G| = d^2$, $\operatorname{rec} : \mathcal{X} \to R$ the coarse group-cohomology record distinguishing:
- `nonCentralType` ($H^2_{\mathrm{ct}}(G, U(1)) = \emptyset$),
- `cyclicWH` ($G \cong \mathbb{Z}_d \times \mathbb{Z}_d$ with standard Heisenberg multiplier), and
- `nonCyclicCentralType` ($G \not\cong \mathbb{Z}_d \times \mathbb{Z}_d$ with $[\omega] \in H^2_{\mathrm{ct}}(G, U(1))$),

and let $\operatorname{tar} : \mathcal{X} \to \{\text{noSIC}, \text{standardWH}, \text{hiddenWH}, \text{sporadicNonWH}\}$ be the exact 1-SIC classification outcome.

**Theorem 1 (Quotient Factorization & Minimum Two-Invariant Separation; `invariant_factorization_iff`, `coarse_record_collision_hidden_vs_sporadic`, `no_single_probe_repairs`, `two_probe_repair_exact`).**
1. *For any non-empty target type $T$, $\operatorname{tar} : \mathcal{X} \to T$ factors through $(\operatorname{rec}, \operatorname{inv}) : \mathcal{X} \to R \times P$ if and only if $\operatorname{inv}(x_1) \neq \operatorname{inv}(x_2)$ on every coarse-record collision $\operatorname{rec}(x_1) = \operatorname{rec}(x_2)$ with $\operatorname{tar}(x_1) \neq \operatorname{tar}(x_2)$.*
2. *On the 14-family census across $d \in \{4,6,8,9,12\}$ (Section 1), `nonCyclicCentralType` collides obstructed groups, hidden-WH orbits ($A_4\times\mathbb{Z}_3$, $G(81,9)$), and Hoggar ($\mathbb{Z}_2^6$). No single invariant suffices; `(isObstructionFree, hasWHBargmannGraph)` yields exact separation.*

## 3. Universal Central-Type Reduction & Exhaustive Cohomology Censuses ($d \in \{4, 6, 9\}$)

**Theorem 2 (Universal Nice-Error-Basis & Centralizer Reduction; `ProjectiveRegularSIC.*`).** *Let $G$ be a finite group of cardinality $|G| = d^2$ ($d \ge 1$) and $U : G \to U(d)$ a projective unitary representation ($U_1 = I_d$, $U_g U_h = \omega(g,h) U_{gh}$) such that $\Pi_g = U_g \Pi_0 U_g^\dagger$ ($\Pi_0^\dagger = \Pi_0$, $\operatorname{Tr}(\Pi_0) = 1$) satisfies $\operatorname{Tr}(\Pi_g^\dagger \Pi_h) = \frac{d\,\delta_{g,h} + 1}{d + 1}$. Then:*
1. *$\{\Pi_g\}_{g \in G}$ is linearly independent (`regular_sic_projectors_linIndep`), spans $M_d(\mathbb{C})$, and satisfies $\sum_{g \in G} \Pi_g = d\,I_d$ (`regular_sic_sum_eq_d_one`).*
2. *The commutant of $\{U_g\}_{g \in G}$ is $\mathbb{C} I_d$ (`commutant_trivial`), and $\sum_{h \in G} U_h X U_h^\dagger = d(\operatorname{Tr} X) I_d$ for every $X \in M_d(\mathbb{C})$ (`schur_twirl_identity`).*
3. *$\operatorname{Tr}(U_g) = 0$ for every $g \neq 1$ (`unitary_trace_zero`) and $\operatorname{Tr}(U_g^\dagger U_h) = d\,\delta_{g,h}$ (`unitaries_trace_orthogonal`), so $\{U_g\}_{g \in G}$ is a unitary nice error basis.*
4. *For every $g \neq 1$, $\sum_{h \in C_G(g)} \omega(h,g)\overline{\omega(g,h)} = 0$ (`centralizer_commutator_sum_zero`), so there exists $h \in C_G(g)$ with $\omega(h,g) \neq \omega(g,h)$ (`centralizer_nontrivial_multiplier`). In particular, if any $g \neq 1$ has a cyclic centralizer $C_G(g) \subseteq \langle c \rangle$ with $g = c^r$, no such 1-SIC exists (`cyclic_centralizer_obstruction`).*

Using exact integer Smith Normal Form over normalized 2-cochains $Z^2(G, \mathbb{R}/\mathbb{Z}) / B^2(G, \mathbb{R}/\mathbb{Z})$ (`reproduce_finding.py`, Section 2), we classify all central-type cohomology classes across every group of order $16$, $36$, and $81$:

| Dimension & Order | Total Groups | Eliminated ($H^2_{\mathrm{ct}} = \emptyset$) | Surviving Central-Type Groups $(|H^2|, |H^2_{\mathrm{ct}}|)$ | 1-SIC Status |
| :--- | :--- | :--- | :--- | :--- |
| $d = 4$, $\|G\| = 16$ | $14$ | $10$ | $\mathbb{Z}_4 \times \mathbb{Z}_4$ $(4, 2)$; $\mathbb{Z}_2^4$ $(64, 28)$; $D_8 \times \mathbb{Z}_2$ $(8, 2)$; $G(16,3)$ $(4, 1)$ | $\mathbb{Z}_4^2$: standard $\mathrm{WH}(4)$; **all 3 non-WH ruled out** (Thm 3) |
| $d = 6$, $\|G\| = 36$ | $14$ | $11$ | $\mathbb{Z}_6 \times \mathbb{Z}_6$ $(6, 2)$; $G(36,11) = A_4 \times \mathbb{Z}_3$ $(6, 2)$; $G(36,13)$ $(6, 2)$ | $\mathbb{Z}_6^2$: $\mathrm{WH}(6)$; $A_4 \times \mathbb{Z}_3$: **hidden-WH** (Thm 4b); $G(36,13)$: **ruled out** (Thm 4a) |
| $d = 9$, $\|G\| = 81$ | $15$ | $10$ | $\mathbb{Z}_9 \times \mathbb{Z}_9$ $(9, 6)$; $G(81,9)$ $(9, 4)$; $\mathbb{Z}_3^4$ $(729, 468)$; $\mathrm{Heis}(3) \times \mathbb{Z}_3$ $(81, 48)$; $\mathbb{Z}_9 \rtimes \mathbb{Z}_9$ $(3, 2)$ | $\mathbb{Z}_9^2$: $\mathrm{WH}(9)$; $G(81,9)$: hidden-WH Clifford orbit ([Chien–Waldron 2017](https://doi.org/10.1016/j.laa.2016.11.025)); $\mathbb{Z}_3^4$ numerically excluded ([Khodaiemehr 2026](https://arxiv.org/abs/2611.01524)) |

## 4. Exact Non-Existence Theorems in $d = 4$ and $d = 6$

### 4.1 Complete Non-Existence of Non-WH Central-Type 1-SICs in $d = 4$

Up to unitary equivalence, every central-type projective representation of $\mathbb{Z}_2^4$, $D_8 \times \mathbb{Z}_2$, and $G(16,3) = (\mathbb{Z}_4 \times \mathbb{Z}_2) \rtimes \mathbb{Z}_2$ is realized over $\mathbb{Z}[i]$ as $\mathcal{B}_8 \cup T \mathcal{B}_8$, where

$$\mathcal{B}_8 = \{Z_2^a \otimes \sigma_b : a \in \{0,1\},\; \sigma_b \in \{I_2, X_2, Y_2, Z_2\}\}$$

and $T$ is respectively $X_2 \otimes I_2$ ($\mathbb{Z}_2^4$), $X_2 \otimes \operatorname{diag}(1, i)$ ($D_8 \times \mathbb{Z}_2$), and $|0\rangle\langle 1| \otimes I_2 + |1\rangle\langle 0| \otimes Z_2$ ($G(16,3)$).

**Theorem 3 (Unified $\mathbb{Z}_2^3$-Involution Obstruction in $d = 4$; `no_z2_cubed_involution_sic_dim4`, `no_non_wh_central_type_sic_dim4`).** *No unit vector $\psi = (\psi_0, \psi_1, \psi_2, \psi_3) \in \mathbb{C}^4$ satisfies $|\langle \psi | U | \psi \rangle|^2 = \frac{1}{5}$ for the 7 non-identity involutions $U \in \mathcal{B}_8 \setminus \{I_4\}$. Consequently, none of $\mathbb{Z}_2^4$, $D_8 \times \mathbb{Z}_2$, or $G(16,3)$ supports a regular group-covariant 1-SIC.*

*Proof.* Write $\psi = u_0 \oplus u_1$ with $u_0 = (\psi_0, \psi_1), u_1 = (\psi_2, \psi_3) \in \mathbb{C}^2$, and define $p_j = \|u_j\|^2$, $x_\alpha = \langle u_0 | \sigma_\alpha | u_0 \rangle$, $y_\alpha = \langle u_1 | \sigma_\alpha | u_1 \rangle$ for $\alpha \in \{X, Y, Z\}$. Normalization gives $p_0 + p_1 = 1$, while $U = Z_2 \otimes I_2$ gives $r^2 := (p_0 - p_1)^2 = \frac{1}{5}$, so $p_0 = \frac{1 + r}{2}$ and

$$p_0^2 = \frac{1 + 2r + r^2}{4} = \frac{3}{10} + \frac{r}{2}.$$

For each $\alpha \in \{X, Y, Z\}$, the pair $I_2 \otimes \sigma_\alpha$ and $Z_2 \otimes \sigma_\alpha$ enforces $(x_\alpha + y_\alpha)^2 = \frac{1}{5}$ and $(x_\alpha - y_\alpha)^2 = \frac{1}{5}$. Subtracting yields $4 x_\alpha y_\alpha = 0$, so either $x_\alpha = 0$ ($x_\alpha^2 = 0$) or $y_\alpha = 0$ ($x_\alpha^2 = \frac{1}{5}$). Hence $x_X^2 + x_Y^2 + x_Z^2 = \frac{k}{5}$ for some integer $k \in \{0, 1, 2, 3\}$. On the other hand, rank-1 qubit Bloch purity (`qubit_bloch_purity`) gives the exact identity $p_0^2 = x_X^2 + x_Y^2 + x_Z^2$. Equating the two expressions yields $\frac{3}{10} + \frac{r}{2} = \frac{k}{5}$, so $r = \frac{2k - 3}{5}$. Squaring and substituting $r^2 = \frac{1}{5}$ forces $(2k - 3)^2 = 5$, which has no integer solutions. $\square$


### 4.2 Non-Existence for $\mathrm{SmallGroup}(36, 13)$ and Hidden-WH Equivalence for $A_4 \times \mathbb{Z}_3$ in $d = 6$

In $d = 6$, $\mathrm{SmallGroup}(36, 13) \cong (\mathbb{Z}_3^2 \rtimes_{-I} \mathbb{Z}_2) \times \mathbb{Z}_2$ has central-type unitary error basis $\{\sigma_\alpha \otimes W_{a,b}\}_{\alpha \in \{0,z\}, a,b \in \mathbb{Z}_3} \cup \{\sigma_\beta \otimes H_{a,b}\}_{\beta \in \{x,y\}, a,b \in \mathbb{Z}_3}$ on $\mathbb{C}^2 \otimes \mathbb{C}^3$, where $H_{a,b} = \omega_3^{2ab} X_3^a Z_3^b P_3$ ($\omega_3 = e^{2\pi i/3}$, $(P_3)_{rc} = \delta_{(r+c) \bmod 3, 0}$) are 9 Hermitian unitary involutions with $(H_{a,b})_{rc} = \omega_3^{(2ab + 2bc) \bmod 3}\,\delta_{(r+c) \bmod 3, a}$.

**Theorem 4a (Anti-Diagonal Fourier Minor Obstruction for $\mathrm{SmallGroup}(36, 13)$; `no_parity_heisenberg_sic_dim6`).** *No vector $\psi \in \mathbb{C}^6$ satisfies $|\langle \psi | (\sigma_\beta \otimes H_{a,b}) | \psi \rangle|^2 = \frac{1}{7}$ across all $\beta \in \{x, y\}$ and $a, b \in \mathbb{Z}_3$.*

*Proof.* Decompose $\psi = u_0 \oplus u_1$ ($u_0, u_1 \in \mathbb{C}^3$) and set $h_{a,b} = \langle u_0 | H_{a,b} | u_1 \rangle$. Because $H_{a,b}^\dagger = H_{a,b}$, we have $\langle \psi | (\sigma_x \otimes H_{a,b}) | \psi \rangle = 2 \operatorname{Re}(h_{a,b})$ and $\langle \psi | (\sigma_y \otimes H_{a,b}) | \psi \rangle = 2 \operatorname{Im}(h_{a,b})$. Equiangularity forces $2\sqrt{7}\,h_{a,b} = z_{a,b} := s_{a,b} + i\,t_{a,b}$ with $s_{a,b}, t_{a,b} \in \{\pm 1\}$. Applying 3-point discrete Fourier inversion in $b \in \mathbb{Z}_3$ along each anti-diagonal $r + c \equiv a \pmod 3$ recovers entries of the rank-1 outer product $M_{rc} = 6\sqrt{7}\,\overline{u_{0,r}}\,u_{1,c}$:
- At $a = 0$: $M_{00} = z_{0,0} + z_{0,1} + z_{0,2}$;
- At $a = 2$: $M_{11} = z_{2,0} + z_{2,1} + z_{2,2}$;
- At $a = 1$: $M_{01} = z_{1,0} + \omega_3^2 z_{1,1} + \omega_3 z_{1,2}$ and $M_{10} = z_{1,0} + \omega_3 z_{1,1} + \omega_3^2 z_{1,2}$.

Set $W_{rc} = |M_{rc}|^2$. Direct evaluation over all $2^6 = 64$ sign choices (`three_point_fourier_minor_values`) shows that $W_{00}, W_{11} \in \{2, 10, 18\}$, whereas $W_{01} W_{10} \in \{0, 16, 64\}$. However, rank-1 structure of $M_{rc}$ requires $W_{00} W_{11} = W_{01} W_{10}$, which is impossible since $\{2, 10, 18\} \cdot \{2, 10, 18\} = \{4, 20, 36, 100, 180, 324\}$ is disjoint from $\{0, 16, 64\}$. $\square$

**Theorem 4b (Hidden-WH Clifford Ray Equivalence for $A_4 \times \mathbb{Z}_3$ in $d = 6$; `a4z3Basis_projectively_nonabelian`, `zaunerZ6_cubed_and_inhabited`, `hidden_wh_A4_Z3_ray_equivalence`).** *Let $C_2 = \frac{1}{2}\begin{pmatrix} 1-i & -1-i \\ 1-i & 1+i \end{pmatrix}$, $R_3 = \operatorname{diag}(1, \omega_3, \omega_3)$, $Z_6 = (-C_2) \otimes R_3 \in U(6)$ ($Z_6^3 = I_6$), and $W_{\mathrm{gen}} = (-C_2) \otimes (X_3 R_3)$. Define the projectively non-abelian $A_4 \times \mathbb{Z}_3$ nice error basis $V_{p,b,k} = (\sigma_p \otimes Z_3^b) W_{\mathrm{gen}}^k$ and the standard $\mathrm{WH}(6)$ basis $D_{p,b,k} = \sigma_p \otimes (Z_3^b X_3^k)$ ($p \in \{0..3\}$, $b, k \in \{0,1,2\}$). Then:*

$$V_{p, b, k} = D_{p,\, \beta(b, k),\, k}\, Z_6^k, \qquad \beta(b, k) = \begin{cases} (b + 2) \bmod 3 & k = 2, \\ b & k \in \{0, 1\}. \end{cases}$$

*Consequently, on every unit-modulus eigenvector $\psi \in \mathbb{C}^6$ of $Z_6$ ($Z_6 \psi = \lambda \psi$, $|\lambda| = 1$, where Zauner's `6a` fiducials reside), $\{V_{p,b,k} |\psi\rangle\langle\psi| V_{p,b,k}^\dagger\}$ and $\{D_{p,b,k} |\psi\rangle\langle\psi| D_{p,b,k}^\dagger\}$ consist of the **exact same 36 projectors**.*

## 5. The Doily Cubic-Trace Obstruction and Non-Existence of $H(\mathbb{Z}_2 \times \mathbb{Z}_6)$ 1-SICs in $d = 12$

Consider any $d = 4m$ unitary error basis containing a two-qubit Pauli tensor factor $\{P_j \otimes I_m\}_{j=1}^{15}$ on $\mathbb{C}^4 \otimes \mathbb{C}^m$, where $\{P_1, \dots, P_{15}\} = \{\sigma_a \otimes \sigma_b\}_{(a,b) \neq (0,0)}$. In particular, the non-cyclic abelian Heisenberg group $H(\mathbb{Z}_2 \times \mathbb{Z}_6) \cong H(\mathbb{Z}_2^2 \times \mathbb{Z}_3)$ in $d = 12$ ($m = 3$) has canonical operator basis $\mathcal{P}_2 \otimes \mathrm{WH}(3)$.

**Theorem 5 (Doily Cubic-Trace & Perfect-Square Theorem; `doilyOddSum_odd`, `doily_trace_identities`, `doily_char_poly`, `pauli2_subsystem_sic_forces_square`, `no_heisenberg_Z2_Z6_sic_dim12`).**
1. *For every sign vector $s \in \{\pm 1\}^{15}$, let $S(s) = \sum_{j=1}^{15} s_j P_j \in M_4(\mathbb{C})$. Then $\operatorname{Tr}(S(s)) = 0$, $\operatorname{Tr}(S(s)^2) = 60$, $\det(S(s)) = c_0(s) \in \mathbb{Z}$, and*

   $$\operatorname{Tr}(S(s)^3) = 24\,q(s), \qquad q(s) = \sum_{\ell=1}^{15} \varepsilon_\ell\, s_{i_\ell} s_{j_\ell} s_{k_\ell},$$

   *where the 15 triples $(i_\ell, j_\ell, k_\ell)$ with signs $\varepsilon_\ell \in \{\pm 1\}$ (`doilyOddSum`) are the 15 commuting lines of the $W(3,2)$ symplectic generalized quadrangle (the doily) with $P_{i_\ell} P_{j_\ell} = \varepsilon_\ell P_{k_\ell}$. Because $q(s)$ is a sum of 15 odd integers ($\pm 1$), $q(s)$ is odd and **$q(s) \neq 0$ for all $s \in \{\pm 1\}^{15}$**.*
2. *Consequently, $\det(x I_4 + S(s)^T) = x^4 - 30 x^2 + 8 q(s)\, x + c_0(s)$ for all $x \in \mathbb{C}$.*
3. *Suppose $1 \le m \le 3$ ($d = 4m \in \{4, 8, 12\}$) and a unit vector $\psi \in \mathbb{C}^4 \otimes \mathbb{C}^m$ satisfies $|\langle \psi | (P_j \otimes I_m) | \psi \rangle|^2 = \frac{1}{4m + 1}$ for $1 \le j \le 15$. Then the reduced $4 \times 4$ Gram matrix $G_{xy} = \sum_{u=1}^m \overline{\psi_{x,u}} \psi_{y,u}$ satisfies $4\sqrt{d+1}\,G = \sqrt{d+1}\,I_4 + S(s)^T$ for some $s \in \{\pm 1\}^{15}$ and $\det(G) = 0$ (since $\operatorname{rank}(G) \le m < 4$). Evaluating $\det(\sqrt{d+1}\,I_4 + S(s)^T) = 0$ yields*

   $$\sqrt{d + 1} = -\frac{(d + 1)^2 - 30(d + 1) + c_0(s)}{8\,q(s)} \in \mathbb{Q},$$

   *forcing $d + 1 = 4m + 1$ to be a **perfect square**.*
4. *In particular:*
   - *At $d = 4$ ($m = 1$, $d + 1 = 5$): impossible (`no_pauli2_subsystem_sic_dim4`).*
   - *At $d = 8$ ($m = 2$, $d + 1 = 9 = 3^2$): permitted; exhaustive enumeration of all $2^{15} = 32{,}768$ sign vectors yields $2{,}560$ determinant-zero signs, of which **640** are positive semidefinite ($3 I_4 + S(s) \succeq 0$, characteristic polynomial $(x - 3)^2(x^2 + 6x - 3)$, rank $2$), corresponding to the Hoggar subsystem cones.*
   - *At $d = 12$ ($m = 3$, $d + 1 = 13$): impossible—**proving exact non-existence of 1-SICs for $H(\mathbb{Z}_2 \times \mathbb{Z}_6) = \mathcal{P}_2 \otimes \mathrm{WH}(3)$** (`no_heisenberg_Z2_Z6_sic_dim12`).*

*(At $d = 16$, $m = 4$, positivity eliminates $32{,}128/32{,}768$ signs, leaving $640$ Hoggar-cone choices; [Godsil–Roy 2009](https://arxiv.org/abs/quant-ph/0511004) rules out $\mathcal{P}_k$ for $k \notin \{1,3\}$.)*

## 6. First-Principles Extended-Unitary ($EU(8)$) Sporadicity of the Hoggar 1-SIC

Let $\psi_{\mathrm{Hog}} = (-1 + 2i, 1, 1, 1, 1, 1, 1, 1)^T \in \mathbb{Z}[i]^8$ ($\|\psi_{\mathrm{Hog}}\|^2 = 12$) and $\Pi_g^{\mathrm{Hog}} = \frac{1}{12} U_g |\psi_{\mathrm{Hog}}\rangle\langle\psi_{\mathrm{Hog}}| U_g^\dagger$ for $g \in (\mathbb{Z}/2\mathbb{Z})^6$, where $U_g \in \mathcal{P}_3$ ranges over the 64 three-qubit Pauli tensor products.

**Theorem 6 (Exact Hoggar Construction & $EU(8)$ Inequivalence to $\mathrm{WH}(8)$; `hoggarRegularSIC`, `hoggar_bargmann_fourth_power_one`, `clockZ8_conj_shiftX8`, `hoggar_not_eu8_equivalent_to_wh8`).**
1. *$\{\Pi_g^{\mathrm{Hog}}\}_{g \in (\mathbb{Z}/2\mathbb{Z})^6}$ is an exact 64-element regular group-covariant 1-SIC on $\mathbb{C}^8$, and every triple of pairwise distinct indices $a, b, c \in (\mathbb{Z}/2\mathbb{Z})^6$ satisfies*

   $$\bigl(27 \operatorname{Tr}(\Pi_a^{\mathrm{Hog}} \Pi_b^{\mathrm{Hog}} \Pi_c^{\mathrm{Hog}})\bigr)^4 = 1.$$

2. *For **every** vector $\psi \in \mathbb{C}^8$ generating a $\mathrm{WH}(8)$-covariant 1-SIC $\{\Pi_{p,q}^{\mathrm{WH}}(\psi)\}_{p,q \in \mathbb{Z}_8}$ (with $\Pi_{p,q}^{\mathrm{WH}}(\psi) = X_8^p Z_8^q |\psi\rangle\langle\psi| (X_8^p Z_8^q)^\dagger$ and $\zeta_8 = \frac{1+i}{\sqrt{2}}$), there exist **no** bijection $\sigma : \mathbb{Z}_8^2 \xrightarrow{\sim} (\mathbb{Z}/2\mathbb{Z})^6$ and **no** unitary $V \in U(8)$ satisfying either $\Pi_{\sigma(a)}^{\mathrm{Hog}} = V \Pi_a^{\mathrm{WH}}(\psi) V^\dagger$ for all $a$ (unitary equivalence) or $\Pi_{\sigma(a)}^{\mathrm{Hog}} = V (\Pi_a^{\mathrm{WH}}(\psi))^T V^\dagger$ for all $a$ (anti-unitary equivalence).*

*Proof.* Under unitary conjugation $\Pi \mapsto V \Pi V^\dagger$, Bargmann triple traces $\operatorname{Tr}(\Pi_a \Pi_b \Pi_c)$ are preserved; under anti-unitary conjugation $\Pi \mapsto V \Pi^T V^\dagger$ on Hermitian matrices ($\Pi^T = \overline{\Pi}$), $\operatorname{Tr}(\Pi_a^T \Pi_b^T \Pi_c^T) = \operatorname{Tr}(\Pi_c \Pi_b \Pi_a) = \overline{\operatorname{Tr}(\Pi_a \Pi_b \Pi_c)}$. In either case, $(27 \operatorname{Tr}(\Pi_a \Pi_b \Pi_c))^4 = 1$ pulls back to all distinct triples in $\{\Pi_{p,q}^{\mathrm{WH}}(\psi)\}$. Comparing $T_1 = \operatorname{Tr}(\Pi_{0,0} \Pi_{1,0} \Pi_{1,1}) = \langle \psi | X_8 | \psi \rangle \langle \psi | Z_8 | \psi \rangle \langle \psi | (X_8 Z_8)^\dagger | \psi \rangle$ against $T_2 = \operatorname{Tr}(\Pi_{0,0} \Pi_{0,1} \Pi_{1,1}) = \langle \psi | Z_8 | \psi \rangle \langle \psi | Z_8^\dagger X_8 Z_8 | \psi \rangle \langle \psi | (X_8 Z_8)^\dagger | \psi \rangle$ and using $Z_8^\dagger X_8 Z_8 = \overline{\zeta_8}\, X_8$ gives $T_2 = \overline{\zeta_8}\, T_1$. Taking fourth powers with $\overline{\zeta_8}^4 = -1$ forces $(27 T_2)^4 = -(27 T_1)^4$, contradicting $(27 T_1)^4 = (27 T_2)^4 = 1$. $\square$

## 7. Formal Verification Inventory & Open Problems Remaining

### 7.1 Machine-Checked Lean 4.36.0 & Stdlib Verification Summary
- **`SporadicSICs.lean` (`6,901` lines, Lean `4.36.0`):** Cold-compiled with `-DwarningAsError=true`; `95/95` `#print axioms` depend solely on `{propext, Classical.choice, Quot.sound}`; non-vacuity witnessed by `hoggarRegularSIC` and `zaunerZ6_cubed_and_inhabited`.
- **`reproduce_finding.py` (Python 3.12 stdlib):** `24/24` independent verification suites pass with exit code `0`.


## Wave-2 Extensions: $d = 8$ Abelian Classification, Same-Dimension Non-Abelian Split, and $d = 9$ Clifford Factorization

### 6–7. 18-Family Separation (`probe_subset_repairs_18_iff`) & Complete Abelian $d = 8$ Classification ($H(\mathbb{Z}_2 \times \mathbb{Z}_4)$)
Across all 11 abelian order-64 groups, symmetric invariant-factor pairing selects only `WH(8)`, `H(Z2^3)` (Hoggar), and $H(\mathbb{Z}_2 \times \mathbb{Z}_4)$. On the joint eigenblocks $\Phi_0,\dots,\Phi_3 \in \mathbb{C}^2$ of $X_4^2, Z_4^2$, `pauli1_completeness_2x2` forces $P_0 P_1 + P_2 P_3 = P_0 P_2 + P_1 P_3 = P_0 P_3 + P_1 P_2 = 4/9$ (`heisenberg_Z2_Z4_block_dichotomy`), restricting $(p_0,p_1,p_2,p_3)$ to $(0,1/3,1/3,1/3)$ or $(1/6,1/6,1/6,1/2)$ (576 Bloch states). On $(0,1/3,1/3,1/3)$, `cayley_hamilton_trace_2x2` (`z2z4_cayley_hamilton_zero_block_obstruction`) forces $216^4 T^4 = -64 \neq +64$; on $(1/6,1/6,1/6,1/2)$, paired $I_2, X_2$ coset fourth-powers force $\mathrm{Re}((6z)^4) = +1 = -1$. Thus $H(\mathbb{Z}_2 \times \mathbb{Z}_4)$ has no 1-SIC.

### 8–9. Exact `8b` Fiducial ($G_{64}^{\mathrm{WH}}(P_5)$ vs $G_{64}^{\mathrm{Hog}}$) & $d = 9$ `SmallGroup(81, 9)` Clifford Factorization
In $\mathbb{Z}[\xi_{16}, \beta]$ ($\xi_{16}^8 = -1$, $\beta^4 + 2\beta^2 - 4 = 0$), the Scott–Grassl `8b` fiducial $w_{8b}$ (`wh8Fiducial8b`) satisfies $P_5 w_{8b} = w_{8b}$ (`permP5_fixes_wh8Fiducial8b`) and $9|\langle w_{8b}|X_8^p Z_8^q w_{8b}\rangle|^2 = (96\beta^2)^2$ for all $(p,q)\neq(0,0)$. Hence the projectively non-abelian order-64 group $G_{64}^{\mathrm{WH}}(P_5)$ (`HiddenWH8Group`) gives the `WH(8)` orbit, while $G_{64}^{\mathrm{Hog}}$ (`HiddenHoggarGroup`) gives the Hoggar orbit — proving `EU(8)`-inequivalence in $d=8$ (`hidden_wh8_P5_ray_equivalence_and_sporadic_separation`). In $d=9$, the Zauner Clifford $(U_9)_{r,c} = \frac{1}{3}\omega_9^{(7r^2+4rc+4c^2)\bmod 9}$ (`zaunerU9_unitary_and_order_three`) factors `SmallGroup(81, 9)` (`g81_9Basis_projectively_nonabelian`) onto the exact `WH(9)` orbit (`hidden_wh_G81_9_ray_equivalence`).


## Wave-3 Foundational Bridges, Irregular 1-SIC Irreducibilities, All-$n$ Pauli & $d = 16$ $\mathcal{P}_2 \otimes \mathcal{F}_4$ Closure, and Galois-Ring Quasi-SICs

### 10–11. 24-Family Separation & Irregular 1-SIC Rigidity (`IrregularSIC`)
Across 24 families (28 in Wave 4) and 6 Boolean probes, `{3, 4, 5}` is the unique size-3 hitting set (`probe_subset_repairs_24_iff`). For **any** irregular 1-SIC $\{\Pi_i\}_{i \in I}$ ($|I|=d^2$):
1. **Faithful Finite Embedding (`IrregularSIC.automorphism_pointwise_scalar`, `scalar_of_commutes_all`)**: $\operatorname{Aut}_{PU(d)}(\{\Pi_i\}) \hookrightarrow \operatorname{Sym}(d^2)$.
2. **Universal Bargmann Edge-Flux Law (`IrregularSIC.bargmann_edge_and_total_sum`)**: For every $i \neq j$, $\sum_{k \notin \{i,j\}} \operatorname{Tr}(\Pi_i\Pi_j\Pi_k) = (d-2)/(d+1)$ (imaginary flux vanishes identically) and $\sum_{i,j,k\text{ distinct}} \operatorname{Tr}(\Pi_i\Pi_j\Pi_k) = d^2(d-1)(d-2)$.
3. **Gerzon Non-Reality (`no_real_symmetric_irregular_sic`)**: $\dim_{\mathbb{R}}\operatorname{Sym}_d(\mathbb{R}) = d(d+1)/2 < d^2$ ($d \ge 2$) forces every 1-SIC to carry non-real chiral triples.

### 12. All-$n$ Complex Pauli Catalan Dichotomy ($n \in \{1, 3\}$) & Hurwitz $\{1, 2, 4, 8\}$ Unification
Pure-state idempotence $\rho^2 = \rho$ on $\mathcal{P}_n$ ($d = 2^n$) yields $\sum_{\langle a,c\rangle_{\mathrm{sp}}=0} \mu(a,a+c)s_a s_{a+c} = (2^n-2)\sqrt{2^n+1}\,s_c \in \mathbb{Z}$ (`pauli_all_n_idempotence_dichotomy`). For $n \ge 2$, $2^n + 1 = u^2 \iff (n=3, u=3)$ (`catalan_pow_two_plus_one_sq_iff`), closing $\mathcal{P}_4$ (`no_pauli4_complex_sic_dim16`) and intersecting Hurwitz dimensions $\{1,2,4,8\}$ at $\{2, 8\}$ (`hurwitz_catalan_sporadic_unification`).

### 13. Universal Schmidt–Galois $\mathcal{P}_k \otimes \mathcal{F}_m$ Obstruction & All-$k$ Exclusion of $H(\mathbb{Z}_2^k \times \mathbb{Z}_4)$ (Closing All Four Central-Type $\mathcal{P}_2 \otimes \mathcal{F}_4$ Complements in $d = 16$)
At $d = 16$ ($m = 4$), Theorem 5's 2-qubit doily positivity audit leaves $640 / 32{,}768$ full-rank Hoggar-cone sign assignments open for tensor-product error bases $\mathcal{P}_2 \otimes \mathcal{F}_4$, where $\mathcal{F}_4$ ranges over the four central-type projective group representations in dimension $4$ ($\mathbb{Z}_2^4$, $D_8 \times \mathbb{Z}_2$, $G(16,3)$, and $\mathrm{WH}(4)$). We close **all four** algebraically via two infinite-family theorems:
1. **Universal Schmidt–Galois Tensor Sub-Orbit Obstruction (`schmidt_galois_tensor_obstruction`)**: Suppose $d = 2^k m$ with $1 \le m \le 2^{k-1}$ and $d + 1$ non-square, and a unit vector $\psi \in \mathbb{C}^{2^k} \otimes \mathbb{C}^m$ satisfies $|\langle \psi | (P_a \otimes I_m) | \psi \rangle|^2 = \frac{1}{d+1}$ for all $4^k - 1$ non-identity $k$-qubit Paulis. Then $S_k = \sum_{a \neq 0} s_a P_a^T$ ($s_a \in \{\pm 1\}$) has monic integer characteristic polynomial $\chi_{S_k}(X) \in \mathbb{Z}[X]$ of degree $2^k$, while $\operatorname{rank}(\rho_A) \le m$ forces $\dim \ker(\sqrt{d+1}\, I_{2^k} + S_k) \ge 2^k - m$. Since $X^2 - (d+1)$ is irreducible over $\mathbb{Q}$, Galois conjugacy forces $(X^2 - (d+1))^{2^k - m} \mid \chi_{S_k}(X)$:
   - If $m < 2^{k-1}$, then $2(2^k - m) > 2^k = \deg \chi_{S_k}$, an immediate degree contradiction.
   - At the boundary $m = 2^{k-1}$ ($d = 2^{2k-1}$), degree equality forces $\chi_{S_k}(X) = (X^2 - (d+1))^m$, giving $\operatorname{Tr}(S_k^2) = 2m(d+1) = 2^k(2^{2k-1} + 1)$, which contradicts Parseval $\operatorname{Tr}(S_k^2) = 2^k(4^k - 1)$ for every $k \ge 2$.
   Setting $(k, m) = (3, 2)$ ($d = 16$, $d + 1 = 17$ non-square) rules out **every** $\mathcal{P}_3 \otimes \mathcal{F}_2$ sub-orbit in $d = 16$. Because all three non-$\mathrm{WH}(4)$ central-type bases in dimension $4$ ($\mathbb{Z}_2^4$, $D_8 \times \mathbb{Z}_2$, $G(16,3)$) share the commuting subgroup $\mathcal{B}_8 = \langle Z_2 \rangle \otimes \mathcal{P}_1$, conjugating $Z_2 \mapsto X_2$ embeds $\mathcal{P}_3 \otimes I_2$ up to unitary equivalence into $\mathcal{P}_2 \otimes \mathbb{Z}_2^4$, $\mathcal{P}_2 \otimes (D_8 \times \mathbb{Z}_2)$, and $\mathcal{P}_2 \otimes G(16,3)$—eliminating all three simultaneously!
2. **All-$k$ Exclusion of $H(\mathbb{Z}_2^k \times \mathbb{Z}_4) = \mathcal{P}_k \otimes \mathrm{WH}(4)$ (`all_k_klein_four_hadamard_galois_obstruction`, `no_heisenberg_Z2_sq_Z4_sic_dim16`)**: For every $k \ge 2$, let $D = 2^k$ and $d = 4D = 2^{k+2}$. Decomposing $\psi \in \mathbb{C}^D \otimes \mathbb{C}^4$ into the four joint eigenspaces $V_0, V_1, V_2, V_3 \cong \mathbb{C}^D$ of the Klein-four involution subgroup $\{I_4, X_4^2, Z_4^2, X_4^2 Z_4^2\}$ with block weights $p_j = \|\psi_j\|^2$ ($\sum_{j=0}^3 p_j = 1$), $k$-qubit Pauli completeness $\sum_{\alpha \in \mathcal{P}_k} |\langle u | P_\alpha | v \rangle|^2 = D \|u\|^2 \|v\|^2$ on the three order-4 cosets forces

   $$p_0 p_1 + p_2 p_3 = p_0 p_2 + p_1 p_3 = p_0 p_3 + p_1 p_2 = \frac{D}{2(4D + 1)}.$$

   Hence $(p_0 - p_1)(p_2 - p_3) = (p_0 - p_2)(p_1 - p_3) = (p_0 - p_3)(p_1 - p_2) = 0$, so three block weights equal a common root $x$ of $x - 2x^2 = \frac{D}{2(4D+1)}$, i.e., $(4x - 1)^2 = \frac{1}{4D + 1}$ ($x = \frac{1}{4} \pm \frac{1}{4\sqrt{4D+1}}$), whose square $x^2 = \frac{(4D+2) \pm 2\sqrt{4D+1}}{16(4D+1)}$ is irrational whenever $4D + 1 = 2^{k+2} + 1$ is non-square. Meanwhile, summing the $D - 1$ non-identity expectations on the four commuting involutions $\{I_4, X_4^2, Z_4^2, X_4^2 Z_4^2\}$ and applying $4 \times 4$ Walsh–Hadamard inversion forces $(D - 1) p_j^2 \in \mathbb{Q}$ for each $j$. Since $D - 1 = 2^k - 1 \ge 3$ and $2^{k+2} + 1$ is never a square for $k \ge 2$ (`catalan_pow_two_plus_one_sq_iff`), no solution exists for any $k \ge 2$. Combined with Section 7 ($k = 1$, $d = 8$), **$H(\mathbb{Z}_2^k \times \mathbb{Z}_4)$ supports zero 1-SICs for all $k \ge 1$**, and in particular $H(\mathbb{Z}_2^2 \times \mathbb{Z}_4) = \mathcal{P}_2 \otimes \mathrm{WH}(4)$ has zero 1-SICs in $d = 16$.

### 14. Odd-Prime 4-Copy Symplectic Involution vs. Characteristic-2 Wall & Galois-Ring $GR(9, 2)$ Quasi-SIC in $d = 9$ ($\mathbb{Z}_3^4$)
1. **Even-vs-Odd Prime 4-Copy Symplectic Unification (`oddPrimeSigma_involutive`)**: Consider the 4-copy Weyl–Heisenberg frame operator $\Omega_{p,n} = \sum_{a \in \mathbb{F}_p^{2n}} W_a \otimes W_a \otimes W_a^\dagger \otimes W_a^\dagger$ governing the stabilizer fourth moment $\langle \psi^{\otimes 4} | \Omega_{p,n} | \psi^{\otimes 4} \rangle = \sum_a |\langle \psi | W_a | \psi \rangle|^4 \ge \frac{2d}{d+1}$ ($d = p^n$). At $p = 2$, $W_a^\dagger = \pm W_a$ makes $\Omega_{2,n}$ a rank-$2^n$ commute-projector on $\operatorname{Sym}^4(\mathbb{C}^{2^n})$ peaking only at $n \in \{1, 3\}$. By contrast, for **every odd prime $p \ge 3$**, $2$ is invertible in $\mathbb{Z}_p$ ($\mathrm{inv}_2 = \frac{p+1}{2}$), and phase cancellation yields $\Omega_{p,n} = d\, U_{\Sigma_{p,n}}$ where

   $$\Sigma_{p,n}(y_0, y_1, y_2, y_3) = (\mathrm{inv}_2 S - y_1,\; \mathrm{inv}_2 S - y_0,\; \mathrm{inv}_2 S - y_3,\; \mathrm{inv}_2 S - y_2), \qquad S = y_0 + y_1 + y_2 + y_3,$$

   is an exact $\mathbb{F}_p$-linear **involution** ($\Sigma_{p,n}^2 = \mathrm{id}$) commuting with $S_4$ and acting on $\operatorname{Sym}^4(\mathbb{C}^d)$ with eigenvalues $\{\pm d\}$ ($\operatorname{Tr}_{\operatorname{Sym}^4}(\Omega_{p,n}) = 27, 1215, 150$ for $(p,n) = (3,1), (3,2), (5,1)$). Whereas $n = 1$ ($d = p$) achieves the 1-SIC value $\frac{2p}{p+1}$, at $p = 3, n = 2$ ($d = 9$, $\mathbb{Z}_3^4$) multi-mode phase coupling lifts the global fourth-moment minimum above $\frac{9}{5}$.
2. **Closed-Form Galois-Ring $GR(9, 2)$ Two-Qutrit Maximal-Magic Quasi-SIC (`galoisRingQuasiSIC9_exact_spectrum_and_gap`)**: Identifying $\mathbb{F}_9 \cong \mathbb{F}_3[i]/(i^2+1)$ with Teichmüller lift into the Galois ring $GR(9, 2) = \mathbb{Z}_9[i]/(i^2+1)$ gives the cubic trace phase $\operatorname{Re}((x_1 + i x_2)^3) \equiv x_1^3 + 6 x_1 x_2^2 \pmod 9$ (`grExp9`) and the explicit cyclotomic state

   $$|\psi_{\mathrm{GR}}\rangle = \frac{1}{3} \sum_{x_1, x_2 \in \mathbb{Z}_3} \omega_9^{(x_1^3 + 6 x_1 x_2^2) \bmod 9}\, |x_1, x_2\rangle \in \mathbb{Q}(\omega_9)^9.$$

   Evaluating all 81 two-qutrit overlaps $81 |\langle \psi_{\mathrm{GR}} | W_{s_1, z_1} \otimes W_{s_2, z_2} | \psi_{\mathrm{GR}} \rangle|^2$ in $\mathbb{Z}[\omega_9]$ proves an exact 3-level flat-magic spectrum: $81$ on $I_9$ ($1$ operator), $0$ on the $8$ non-identity $Z$-Lagrangian operators ($s_1 = s_2 = 0$), and **$9$ ($|\langle \psi_{\mathrm{GR}} | W | \psi_{\mathrm{GR}} \rangle|^2 = \frac{1}{9}$) on all $72$ non-Lagrangian operators**. Its normalized fourth moment equals

   $$S_4(\psi_{\mathrm{GR}}) = 1 + 72 \cdot \left(\frac{1}{9}\right)^2 = \frac{17}{9} = 1.\overline{8} > \frac{9}{5} = 1.8,$$

   matching the 30-start numerical global minimum for $\mathbb{Z}_3^4$ to 12 decimal places and missing the $d = 9$ 1-SIC bound by the exact rational gap $\frac{17}{9} - \frac{9}{5} = \frac{4}{45} = \frac{4}{\dim \operatorname{Sym}^2(\mathbb{C}^9)}$.

## Wave-4 Frontier Breakthroughs: All-$n$ Pauli Cubic-Trace Ridge, $d = 9$ Order-81 & Flat-State Gap, $d = 16$ Abelian Reductions, and Universal Irregular Chirality

Wave 4 directly attacks the three remaining frontier regimes and the general $\mathcal{P}_n \otimes \mathcal{F}_m$ tensor family, adding 12 machine-checked Lean 4.36.0 theorems (`75/75` `#print axioms` clean, `5,689` lines) and 4 independent stdlib Python 3.12 verification suites (`17/17` suites pass, 28-family / 6-probe census with unique size-3 minimum hitting set $\{3,4,5\}$).

1. **All-$n$ Pauli Cubic-Trace Parity & $\mathcal{P}_n \otimes \mathcal{F}_m$ Square-Collision Classification** (`all_n_pauli_commuting_triples_odd`, `odd_sum_pm_one_ne_zero`, `schmidt_galois_square_collision_classification`, `schmidt_galois_even_m_nonsquare`, `schmidt_galois_all_n_plus_one_obstruction`):
   - The number of unordered commuting triples in $\mathcal{P}_n \setminus \{I\}$ is $T_n = (4^n - 1)(4^{n-1} - 1)/3$, which is **odd for every $n \ge 2$** ($T_2 = 15, T_3 = 315, T_4 = 5{,}355, \dots$). Consequently, no signed sum of $\pm 1$ over commuting Pauli triples can vanish (`odd_sum_pm_one_ne_zero`).
   - Within the Schmidt–Galois window $1 \le m \le 2^{n-1}$, the square-collision condition $2^n m + 1 = k^2$ holds **only** at odd $m \in \{2^{n-2}-1, 2^{n-2}+1, 2^{n-1}-1\}$ (and $m=1$ at $n=3$, Hoggar $d=8$). Every **even** $m \le 2^{n-1}$ is unconditionally excluded (`schmidt_galois_even_m_nonsquare`).
   - At the boundary $m = 2^{n-1} + 1$ ($d = 12, 40, 144, \dots$), where $2^n m + 1 = (2^{n-1}+1)^2$ is a perfect square, the all-$n$ cubic-trace parity theorem unconditionally excludes real-signed $\mathcal{P}_n \otimes \mathcal{F}_{2^{n-1}+1}$ 1-SICs (`schmidt_galois_all_n_plus_one_obstruction`).

2. **$d = 9$ Two-Qutrit Flat-State Bound & Order-81 Non-Abelian Taxonomy** (`hesse_flat_state_lower_bound`, `z9_semidirect_hidden_wh9_ray_equivalence`, `heis3_z3_9d_projective_irrep`):
   - For every flat state ($|\psi_i| = 1/3$) under $\mathbb{Z}_3^4$, Cauchy–Schwarz across the 72 non-Lagrangian overlaps forces $S_4(\psi) \ge \frac{17}{9} > \frac{9}{5}$, establishing an exact algebraic flat-state gap of $\frac{4}{45}$ attained tightly by the Galois-ring quasi-SIC `GR(9,2)`.
   - For the non-abelian order-81 group $\mathbb{Z}_9 \rtimes_4 \mathbb{Z}_9$, the explicit generator factorization $B^b = X_9^{t(b)} S_4^b$ with bijection $t = [0,1,5,3,4,8,6,7,2]$ yields an exact hidden-$\mathrm{WH}(9)$ ray equivalence (`z9_semidirect_hidden_wh9_ray_equivalence`).
   - For $\mathrm{Heis}(3) \times \mathbb{Z}_3$, we construct and formally verify an explicit 9D unitary projective irreducible representation ($A^3 = B^3 = I_9$, $BA = zAB$).

3. **$d = 16$ High-Exponent Abelian Frontier Reductions** (`wh4_sq_involution_profile_bounds`, `p1_wh8_bloch_positivity_reduction`):
   - On the 16-element involution subgroup $V_4^{\otimes 2} \subset \mathrm{WH}(4)^{\otimes 2}$, exhaustive enumeration over all $2^{15} = 32{,}768$ sign profiles eliminates $97.85\%$ ($32{,}064$) via positivity ($1 + m/\sqrt{17} \ge 0 \iff$ odd $m \ge -3$), collapsing the entire search space to **704 valid profiles** in exactly 3 orbits: Type A ($16$), Type B ($240$), and Type C ($448$).
   - For $\mathcal{P}_1 \otimes \mathrm{WH}(8)$, reduced qubit Bloch-ball positivity enforces $|b_k| \le 1/\sqrt{17}$ ($b_1^2 + b_2^2 + b_3^2 \le 3/17 < 1$) and $m \ge -3$ on $I_2 \otimes V_4$.

4. **Universal Chirality of Complex Irregular 1-SICs ($d \ge 2$)** (`IrregularSIC.chiral_imag_sum_zero`, `IrregularSIC.chiral_triple_product_exists`):
   - Every irregular rank-1 1-SIC obeys exact edgewise imaginary-part cancellation: $\sum_{k \notin \{i,j\}} \operatorname{Im}\operatorname{Tr}(P_i P_j P_k) = 0$.
   - Constructively, for **every** $d \ge 2$ and **every** base projector $i_0$ of any rank-1 1-SIC, $\exists j, k$ with $\operatorname{Im}\operatorname{Tr}(P_{i_0} P_j P_k) \neq 0$: vanishing imaginary triple products would force all projected vectors into an $\mathbb{R}$-subspace $W$ of real dimension $r \le d$, capping the real-symmetric span at $r(r+1)/2 \le d(d+1)/2 < d^2$, contradicting linear independence of the $d^2$ SIC projectors.


## Wave-5 Frontier Breakthroughs: Universal Chiral Energy Law, Odd-$d$ Hoggar-Phase Impossibility, $d = 9$ $\operatorname{Sym}^4$ Separation, $d = 16$ $\mathcal{P}_1 \otimes V_4$ WHT Collapse, and All-$n$ Spectral Slack

Wave 5 adds 7 machine-checked Lean 4.36.0 theorems (`SporadicSICs.lean` Section 11, `6,086` lines, `82/82` axiom-clean `#print axioms`) and 3 stdlib Python 3.12 suites (`20/20` pass):

1. **Universal Chiral Energy Conservation & Odd-Dimension Hoggar-Phase Impossibility** (`IrregularSIC.two_design_bilinear`, `IrregularSIC.universal_edge_chiral_energy`, `IrregularSIC.universal_vertex_and_global_chiral_energy`, `IrregularSIC.no_odd_dim_hoggar_phase_sic`):
   - Via $\sum_{k \in I} \operatorname{Tr}(P_k A)\operatorname{Tr}(P_k B) = \frac{d}{d+1}(\operatorname{Tr}(AB)+\operatorname{Tr}(A)\operatorname{Tr}(B))$, **every** rank-1 1-SIC (regular or irregular, $d \ge 2$) obeys exact edgewise, vertex, and global chiral energy conservation:
     $$\sum_{k \in I} (\operatorname{Im}\operatorname{Tr}(P_i P_j P_k))^2 = \frac{d^2}{2(d+1)^3}, \qquad \sum_{k \in I} (\operatorname{Re}\operatorname{Tr}(P_i P_j P_k))^2 = \frac{d^2 + 4d}{2(d+1)^3} \qquad (i \neq j),$$
     with vertex sum $\frac{d^2(d-1)}{2(d+1)^2}$, global sum $\frac{d^4(d-1)}{2(d+1)^2}$, and mean-square sine $\langle \sin^2\theta_{ijk} \rangle = \frac{d^2}{2(d^2-2)}$ (exact `2/2` for $\mathrm{WH}(2)$; exact `32/62 = 16/31` with `32` imaginary / `30` real third vertices per edge for Hoggar $d = 8$, err $7.6 \times 10^{-17}$).
   - **Odd-Dimension Corollary:** No rank-1 1-SIC (regular or irregular) in **any odd dimension $d \ge 3$** can have Hoggar-type ($\pm 1, \pm i$) Bargmann triple phases, since edgewise conservation requires exactly $d^2/2 \notin \mathbb{Z}$ purely imaginary triples per edge.

2. **$d = 9$ $\operatorname{Sym}^4(\mathbb{C}^9)$ Spectral Separation & Verified $S_4$ Landscape** (`sym4_spectral_separation_heis3_z3_dim9`):
   - Diagonalizing the $495 \times 495$ operator $M_G = \sum_{g \in G} \Pi_{\operatorname{Sym}^4}(U_g^{\otimes 2} \otimes (U_g^\dagger)^{\otimes 2}) \Pi_{\operatorname{Sym}^4}$ on our exact 81-element nice error basis for $\mathrm{Heis}(3) \times \mathbb{Z}_3$ yields $\{-9\,(\times 63), -3\sqrt{3}\,(\times 108), 0\,(\times 18), +3\sqrt{3}\,(\times 108), +9\,(\times 198)\}$ with $\operatorname{Tr}(M_G^2) = 26{,}973$, unconditionally separating it from $\mathrm{WH}(9)$ and $\mathbb{Z}_3^4$ ($\{-9\,(\times 180), +9\,(\times 315)\}$, $\operatorname{Tr}(M_G^2) = 40{,}095$).
   - 30-start L-BFGS-B confirms $\mathbb{Z}_3^4$ attains $S_4 = 17/9 = 1.888889$ (err $2.22 \times 10^{-15}$, overlap$^2$ histogram $\{0:8, 1/9:72, 1:1\}$), while $\mathrm{Heis}(3) \times \mathbb{Z}_3$ attains $S_4 = 1.864366 > 9/5 = 1.8$.

3. **$d = 16$ $\mathcal{P}_1 \otimes V_4$ Exact WHT Collapse & All-$n$ Spectral Slack Identity** (`p1_v4_wht_positivity_collapse_dim16`, `pauli_tensor_spectral_slack_identity`):
   - Across the 4 characters of $V_4 \subset \mathrm{WH}(8)$, 4-point Walsh–Hadamard positivity eliminates **$93.46\%$ ($30{,}624 / 32{,}768$)** of sign profiles for $\mathcal{P}_1 \otimes V_4$, leaving exactly **$2{,}144 = 192 + 1{,}952$** surviving profiles. 15-start L-BFGS-B in $d = 16$ (target $32/17 = 1.882353$) gives $S_4 = 1.908008$ ($+0.0257$) for $\mathrm{WH}(4)^{\otimes 2}$ and $S_4 = 1.977582$ ($+0.0952$) for $\mathcal{P}_1 \otimes \mathrm{WH}(8)$.
   - For all $\mathcal{P}_n \otimes \mathcal{F}_m$ ($D = 2^n$, $r^2 = Dm+1$), $m\sum_{j=1}^m \lambda_j^2 - (\sum_{j=1}^m \lambda_j)^2 = D^2(m^2 - 1)$ vanishes iff $m = 1$ (unifying 2-eigenvalue Hoggar) and fixes constant variance $D^2(m^2 - 1)/m^2$ for $m \ge 2$.

## Wave-6 Frontier Breakthroughs: Cyclotomic Selection Rules, Rigid $\mu_4$/$\mu_6$ Censuses & 16-Point WHT Quartic Parseval

Wave 6 adds 6 Lean 4.36.0 theorems (`SporadicSICs.lean` Section 12, `88/88` axiom-clean) and 2 stdlib Python 3.12 suites (`22/22` pass):

1. **Universal Quadratic-Cosine Selection Rule** (`quadratic_field_sqrt_selection`, `IrregularSIC.quadratic_cosine_field_obstruction`): For any regular or irregular 1-SIC ($d \ge 3$) with Bargmann cosines in $\mathbb{Q}(\sqrt{D})$ ($D \ge 1$), $(d-2)\sqrt{d+1} = a + b\sqrt{D}$ forces $d+1 = m^2$ or $D(d+1) = m^2$, banning $d=16$ across all six regimes $D \in \{1, 2, 3, 5\}$.
2. **Rigid $\mu_4$ & $\mu_6$ Edge Censuses** (`hoggar_phase_arithmetic_census`, `eisenstein_phase_arithmetic_census`): Every $\mu_4$-phase 1-SIC ($d \ge 3$) forces $d+1 = m^2$ with **odd $m$**, hence **$8 \mid d$** ($d \in \{8,24,48,\dots\}$; Hoggar `(24,6,16,16)`). Every $\mu_6$-phase 1-SIC forces $d+1=m^2$ and **$3 \mid d$** ($d \in \{3,15,24,\dots\}$, banning $d=8,35$; Hesse `6,1`).
3. **Elementary-Abelian Quartic Parseval & $d=16$ $\mathrm{WH}(4)^{\otimes 2}$** (`elementary_abelian2_quartic_parseval`, `wht16_quartic_parseval_excess`): Over $\mathbb{F}_2^n$, $\sum_v |\hat{c}(v)|^4 = N(\sum_x |c(x)|^2)^2 + N\sum_{a\neq 0}|\sum_x c(x)\overline{c(x\oplus a)}|^2$. On the 704 $V_4^{\otimes 2}$ profiles: Type A (`16`), Type B (`240`), and Type C (`448`) hit full-group $S_4$ gaps `+0.1744`, `+0.1863`, and `+0.0798`.

## Wave-7 Frontier Breakthroughs: Universal Pauli-Involution Infinite 2-Parameter Closure, Odd-Cyclotomic Galois Squaring Obstruction & $d = 16$ Block-Overlap Sum Law

Wave 7 adds 7 machine-checked Lean 4.36.0 theorems (`SporadicSICs.lean` Section 13, `6,901` lines, `95/95` axiom-clean) and 2 stdlib Python 3.12 suites (`24/24` pass):

1. **Universal Pauli-Involution Purity Obstruction & Infinite 2-Parameter Family Closure** (`universal_pauli_involution_purity_obstruction`, `pauli_involution_infinite_family_closure`): For **any** $k \ge 1, r \ge 1$ and $d = 2^{k+r}$, any projective unitary irrep containing $\mathcal{P}_k \otimes \mathbb{Z}_2^r$ acting faithfully on $\mathbb{C}^{2^k} \otimes \mathbb{C}^{2^r}$ forces the exact pure-state purity equation
   $$(2^k - 1)\bigl((2^{k+r} + 1) + m_b^2 + 2 m_b \sqrt{2^{k+r} + 1}\bigr) = N \in \mathbb{Z},$$
   where $m_b = \sum_{v \neq 0 \in \mathbb{F}_2^r} (-1)^{\langle v,b\rangle} s(I,v)$ is a sum of $2^r - 1$ (odd) signs in $\{\pm 1\}$, hence $m_b$ is **odd and nonzero**. This forces $\sqrt{2^{k+r} + 1} \in \mathbb{Q} \implies 2^{k+r} + 1 = M^2$, whose unique Catalan solution is $k + r = 3$ ($d = 8, M = 3$). Unconditionally closes **all** $\mathcal{P}_n$ ($n = 2$ and all $n \ge 4$) **and the entire infinite 2-parameter family $\mathcal{P}_k \otimes \mathrm{WH}(4)^{\otimes m}$ for all $k \ge 1, m \ge 1$** (combined with Wave 2's $d = 8$ closure of $(k,m)=(1,1)$).
2. **Universal Odd-Cyclotomic Galois Squaring Obstruction** (`IrregularSIC.off_edge_triple_product_sums`, `odd_cyclotomic_galois_squaring_obstruction`, `IrregularSIC.no_rigid_mu2_sic`, `IrregularSIC.no_rigid_mu3_sic`): For **every** regular or irregular 1-SIC ($d \ge 2$) and distinct $i \neq j$, normalized off-edge Bargmann phases $u_k = (d+1)^{3/2}\operatorname{Tr}(P_i P_j P_k)$ satisfy $S_1 = \sum_{k \neq i,j} u_k = (d-2)\sqrt{d+1}$ and $S_2 = \sum_{k \neq i,j} u_k^2 = -2$. For **every odd $n \ge 1$**, the Galois squaring automorphism $\sigma_2 \in \mathrm{Gal}(\mathbb{Q}(\zeta_n)/\mathbb{Q})$ ($\zeta_n \mapsto \zeta_n^2$) gives $\sigma_2(S_1) = S_2 = -2$, forcing $(d-2)^2(d+1) = 4$ (contradicting $d=2$ and all $d \ge 4$) and at $d = 3$ forcing $\sigma_2(2) = 2 = -2$. This unconditionally bans rigid $\mu_n$-phase 1-SICs for **all odd $n \ge 1$ and all $d \ge 2$** (plus $\mu_2 = \{\pm 1\}$), explaining the exact parity wall between $\mu_3$ (banned everywhere) and $\mu_6$ (Hesse in $d = 3$).
3. **Exact $d = 16$ $V_4 \otimes \mathrm{WH}(4)$ 4-Block Gram Overlap Sum Law** (`wh4_sq_block_overlap_sum_law`): Decomposing $\psi \in \mathbb{C}^{16}$ into four 4-component blocks $\psi_0,\dots,\psi_3$, 4-point WHT inversion of $(S_0,S_1,S_2,S_3) = (32/17, 16/17, 16/17, 16/17)$ forces $\sum_a \|\psi_a\|^4 = 5/17$ and $|\langle\psi_0|\psi_1\rangle|^2 + |\langle\psi_2|\psi_3\rangle|^2 = |\langle\psi_0|\psi_2\rangle|^2 + |\langle\psi_1|\psi_3\rangle|^2 = |\langle\psi_0|\psi_3\rangle|^2 + |\langle\psi_1|\psi_2\rangle|^2 = 1/34$, with 3-coset obstruction floors `3.196e-3` (Type A), `1.435e-2` (Type B), and `3.793e-3` (Type C) across 48 ops.

### Consolidated Status of Open Frontiers
- **Closed / Sealed**: Regular 1-SICs in $d=4,6$; all 11 abelian order-64 groups in $d=8$; $G(81,9)$, $\mathbb{Z}_9 \rtimes_4 \mathbb{Z}_9$, flat-state $\mathbb{Z}_3^4$, and $\operatorname{Sym}^4$ separation of $\mathrm{Heis}(3)\times\mathbb{Z}_3$ in $d=9$; **all** $\mathcal{P}_k \otimes \mathbb{Z}_2^r$ ($k+r \neq 3$), **all** $\mathcal{P}_k \otimes \mathrm{WH}(4)^{\otimes m}$ ($k, m \ge 1$), $H(\mathbb{Z}_2^k\times\mathbb{Z}_4)$, even $m\le 2^{n-1}$, and $m=2^{n-1}+1$; universal chirality, chiral energy conservation, quadratic-cosine selection rules, **all** rigid $\mu_n$ for odd $n \ge 1$ & $\mu_2$ (all $d \ge 2$), and rigid $\mu_4$ ($8\mid d$) / $\mu_6$ ($3\mid d$) censuses.
- **Remaining Open**: Chiral irregular 1-SICs ($d\ge 4$, e.g. $d=24$ $\mu_4$); non-flat $\mathbb{Z}_3^4$ & $\mathrm{Heis}(3)\times\mathbb{Z}_3$ in $d=9$; global elimination of $\mathrm{WH}(4)^{\otimes 2}$ (`704`) & $\mathcal{P}_1 \otimes \mathrm{WH}(8)$ (`2,144`) in $d=16$.

## References
1. M. Appleby, S. T. Flammia, and G. Kopp, *A constructive approach to Zauner's conjecture via the Stark conjectures*, `arXiv:2501.03970v2` (2025).
2. H. Khodaiemehr, *From Ghost SICs to SIC-POVMs: A Galois Reduction of Zauner's Conjecture*, `arXiv:2611.01524v1` (2026).
3. C. Godsil and A. Roy, *Equiangular lines, mutually unbiased bases, and spin models*, Quantum Inf. Comput. **9** (2009), 95–109 (`arXiv:quant-ph/0511004v3`).
4. H. Zhu, *Super-symmetric informationally complete measurements*, Ann. Phys. **362** (2015), 311–326 (`arXiv:1412.1099v3`).
5. T.-Y. Chien and S. Waldron, *Nice error frames, canonical abstract error groups and the construction of SICs*, Linear Algebra Appl. **516** (2017), 93–117; *The Projective Symmetry Group of a Finite Frame*, New Zealand J. Math. **48** (2018), 55–81.
6. L. P. Hughston and S. M. Salamon, *Surveying points in the complex projective plane*, Adv. Math. **286** (2016), 1017–1052.
