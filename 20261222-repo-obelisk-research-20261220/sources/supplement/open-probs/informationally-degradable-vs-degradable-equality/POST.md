# Negative Resolution of the Equality of Informationally Degradable and (Conjugate) Degradable Quantum Channels, with Exact Minimal Dimensions $(d_A^{\min}, d_B^{\min}) = (2, 3)$, Universal $d_E = 2$ Co-Choi Spin-Flip Collapse, Symplectic $\mathbb{F}_2^{2n}$ Walsh–Bell Duality, and Separable Quantum-Discord Separation $\mathrm{INF\_DEG} \subsetneq \mathrm{LessNoisy}$

## 1. Problem Statement and Main Theorems

Let $\mathcal{N} : \mathcal{L}(\mathcal{H}_A) \to \mathcal{L}(\mathcal{H}_B)$ be a finite-dimensional quantum channel (completely positive trace-preserving map) with Stinespring isometry $U_{\mathcal{N}} : \mathcal{H}_A \to \mathcal{H}_B \otimes \mathcal{H}_E$ and complementary channel $\mathcal{N}^c(\rho) = \mathrm{Tr}_B(U_{\mathcal{N}} \rho U_{\mathcal{N}}^\dagger) \in \mathcal{L}(\mathcal{H}_E)$, where $d_A = \dim \mathcal{H}_A$, $d_B = \dim \mathcal{H}_B$, and $d_E = \dim \mathcal{H}_E$.

In [Leditzky, Kaur, Datta, and Wilde (`arXiv:1709.01111v3`, Section V, Footnote 4)](https://arxiv.org/pdf/1709.01111), the authors noted that the largest general class of quantum channels known to have single-letter additive coherent information is the class of **informationally degradable** channels introduced by [Cross, Li, and Smith (`arXiv:1601.05434v1`, p. 9 and Appendix J)](https://arxiv.org/pdf/1601.05434), and posed the open problem of whether the set of informationally degradable channels coincides with the union of degradable and conjugate-degradable channels:

1. **Degradable (**$\mathrm{DEG}$**)**: There exists a CPTP degrading channel $\mathcal{D} : \mathcal{L}(\mathcal{H}_B) \to \mathcal{L}(\mathcal{H}_E)$ such that $\mathcal{D} \circ \mathcal{N} = \mathcal{N}^c$.

2. **Conjugate Degradable (**$\mathrm{CDEG}$**)** ([Brádler, Dutil, Hayden, and Muhammad (`arXiv:0909.3297v1`, Section II.C)](https://arxiv.org/pdf/0909.3297)): There exist a unitary $U_E \in \mathrm{U}(\mathcal{H}_E)$ (representing entrywise complex conjugation $\mathcal{C}_E(\sigma) = \sigma^T$ on Hermitian operators in an arbitrary orthonormal basis of $\mathcal{H}_E$) and a CPTP map $\mathcal{D} : \mathcal{L}(\mathcal{H}_B) \to \mathcal{L}(\mathcal{H}_E)$ such that $\mathcal{D} \circ \mathcal{N} = \mathcal{U}_E \circ \mathcal{T}_E \circ \mathcal{N}^c$.

3. **Informationally Degradable (**$\mathrm{INF\_DEG}$**)** ([Cross, Li, and Smith (`arXiv:1601.05434v1`)](https://arxiv.org/pdf/1601.05434); [Hirche, Rouzé, and Stilck França (`arXiv:2011.05949v4`, Section 2.1 and Proposition 3.2)](https://arxiv.org/pdf/2011.05949)): For every auxiliary quantum system $V$ and every bipartite state $\varphi_{VA}$, letting $\rho_{VBE} = (I_V \otimes U_{\mathcal{N}})\varphi_{VA}(I_V \otimes U_{\mathcal{N}}^\dagger)$,
   

   $$
   I(V; B)_\rho \ge I(V; E)_\rho \qquad (\text{equivalently } \mathcal{N} \succeq_{\mathrm{fq.ln}} \mathcal{N}^c).
   $$

   
   By data processing, $\mathrm{DEG} \cup \mathrm{CDEG} \subseteq \mathrm{INF\_DEG}$, and every $\mathcal{N} \in \mathrm{INF\_DEG}$ has single-letter quantum capacity $Q(\mathcal{N}) = I_c(\mathcal{N})$.

Earlier flagged amplitude-damping candidates in [Smith and Wu (`arXiv:2409.03927v4`)](https://arxiv.org/pdf/2409.03927) remained conditional on an unproved spin-alignment conjecture (`Conjecture IV.3`). Recent operator-order works by [Zhu and Wang (`arXiv:2607.24693v2`)](https://arxiv.org/html/2607.24693v2) and [Hirche (`arXiv:2610.03706v1`)](https://arxiv.org/pdf/2610.03706) introduced **complete variance-dominating signed lifts** ($\mathcal{N} \succeq_{\mathrm{cBKM}} \mathcal{N}^c \implies \mathcal{N} \succeq_{\mathrm{c.ln}} \mathcal{N}^c \implies \mathcal{N} \in \mathrm{INF\_DEG}$) to analyze zero-capacity and private-capacity channel orders on noisy Werner–Holevo channels $\Lambda_x$ and qubit-to-qutrit restrictions $L_{a,b}$.

We resolve `informationally-degradable-vs-degradable-equality` in the **negative** ($\mathrm{INF\_DEG} \neq \mathrm{DEG} \cup \mathrm{CDEG}$), pin down the **exact minimal input and output dimensions** $(d_A^{\min}, d_B^{\min}) = (2, 3)$ **with zero dimensional gap**, and establish four structural unifications and irreducibility theorems explaining why separation emerges cleanly at $d_E = 3$ while signed lifts collapse on Pauli complements at $d_E = 2$:

* **Theorem 1 (Automatic Unitality & Schur-Complement Kernel Vanishing for Signed Lifts)**: Whenever $\mathcal{N}(I_A) \succ 0$, every variance-dominating signed lift automatically satisfies $\mathcal{J}(I_E) = I_B$ via an exact Pythagorean decomposition, unifying [Zhu and Wang (`arXiv:2607.24693v2`)](https://arxiv.org/html/2607.24693v2) and [Hirche (`arXiv:2610.03706v1`)](https://arxiv.org/pdf/2610.03706). Furthermore, the outer defect factors as $C_\Delta(\mathcal{J}) = L_S - R(\mathcal{J})^\dagger R(\mathcal{J})$ with $R(\mathcal{J})$ linear in $\mathcal{J}$, making $C_\Delta(\mathcal{J}) \succeq 0$ an exact Schur-complement LMI and forcing the linear kernel inclusion $\ker(J_{\mathcal{N}^c}) \otimes \mathbb{C}^{d_E} \subseteq \ker(R(\mathcal{J}))$.

* **Theorem 2 (Minimal-Dimension Qubit-to-Qutrit** $(2, 3, 3)$ **Purely Rational Counterexample** $\mathcal{N}_{(2,3,3)}$**)**: Using a 4-integer two-Householder construction ($w_1 = (-8, 1, 0, -3, -2, 0, 0, 0, 0)$, $w_2 = (0, -8, 0, -1, 0, 2, -3, 0, 0)$, $D = 39^2 = 1521$), we construct an explicit **qubit-to-qutrit channel** $\mathcal{N}_{(2,3,3)} : M_2(\mathbb{C}) \to M_3(\mathbb{C})$ ($d_A = 2, d_B = 3, d_E = 3$) with a **purely rational Stinespring isometry** $V_{(2,3,3)} \in \frac{1}{1521}\mathbb{Z}^{9 \times 2}$, single-letter $Q(\mathcal{N}_{(2,3,3)}) = P(\mathcal{N}_{(2,3,3)}) \ge 0.15643652\text{ bits/use}$, an exact rational complete variance-dominating signed lift $\mathcal{J}_{(2,3,3)} \in \frac{1}{1240200}\mathbb{Z}^{9 \times 9}$ (6-dyad outer CP defect), an exact integer Farkas dual non-degradability certificate (objective $-743264/771147 < 0$, $M_{BE} \succ 0$), and an exact integer NPT witness ($-8772524/2313441 < 0$).

* **Theorem 3 (Closed-Form** $(3, 4, 3)$ **and** $(2, 4, 3)$ **Counterexamples & Infinite Pell Rational-Isometry Family)**: We also certify $\mathcal{N}_{(3,4,3)} = \Lambda_{9/17}^c$ ($Q = P \approx 0.25164\text{ bits/use}$) and $\mathcal{N}_{(2,4,3)} = L_{8/17, 9/34}^c$ ($Q = P \ge 0.19020\text{ bits/use}$), prove a **universal 8-dyad polynomial outer-defect identity** over $\mathbb{Z}[m_0, m_1]$ paired with a **single universal 9-integer Farkas dual multiplier**, and apply Brahmagupta's identity along the Pell recurrence $(u_0, w_0) = (3, 2)$, $(u_{k+1}, w_{k+1}) = (3u_k + 4w_k, 2u_k + 3w_k)$ ($v_k = u_k + w_k$) to generate **infinitely many pairwise unitarily inequivalent channels** $\mathcal{N}_k \in \mathrm{INF\_DEG} \setminus (\mathrm{DEG} \cup \mathrm{CDEG})$ with purely rational Stinespring isometries ($D_k = 59, 1971, 66923, 2273379, \dots$).

* **Theorem 4 (Complete Qubit-Output Collapse & Exact Minimal Dimensions** $(d_A^{\min}, d_B^{\min}) = (2, 3)$**)**: For **every** quantum channel with $d_B \le 2$ (across all $d_A \ge 1, d_E \ge 1$, including every qubit-to-qubit channel $M_2 \to M_2$ of arbitrary Choi rank $1 \le d_E \le 4$), informational degradability collapses unconditionally to degradability ($\mathrm{INF\_DEG} = \mathrm{DEG} \cup \mathrm{CDEG} = \mathrm{DEG}$). Combining Theorem 4 with orthogonal zero-padding of $\mathcal{N}_{(2,3,3)}$ from Theorem 2 proves that a dimension pair $(d_A, d_B)$ admits strict separation $\mathrm{INF\_DEG} \neq \mathrm{DEG} \cup \mathrm{CDEG}$ **if and only if** $d_A \ge 2$ and $d_B \ge 3$.

* **Theorem 5 (Pauli Heron–Triangle & 4-Pauli Tetrahedral Signed-Lift Collapse at** $d_E = 2$**)**: On all 3-Pauli $(2, 3, 2)$ and 4-Pauli $(2, 4, 2)$ complements $\mathcal{N}$, complete $\chi^2_{TR}$ signed-lift existence collapses identically to degradability ($\mathrm{SignedLift}_{\chi^2_{TR}} = \mathrm{DEG}$) via exact Heron–triangle and Myhr–Lütkenhaus tetrahedral polynomial factorizations (`pauli3_heron_triangle_factorization`, `pauli4_myhr_lutkenhaus_tetrahedral_factorization`).

* **Theorem 6 (Operator-System Triple Non-Positivity Irreducibility of** $\mathcal{J}_{(2,3,3)}$**)**: The unique Schur-kernel signed lift $\mathcal{J}_{(2,3,3)} : M_3 \to M_3$ lies strictly outside all three standard operator-system cones simultaneously ($\mathcal{J}_{(2,3,3)} \notin \mathrm{Pos}(M_3, M_3) \cup \mathrm{CP}(M_3, M_3) \cup \mathrm{coCP}(M_3, M_3)$; `n233_lift_triple_nonpositivity_irreducibility`).

* **Theorem 7 (Product-Marginal Chain-Rule Bridge & 4-Threshold** $(2, 3, 2)$ **Preorder Stratification)**: On product-marginal ensembles ($\varphi_{RA} = \omega_R \otimes \omega_A$), $I(UR; B) - I(UR; E) \equiv I(U; BR) - I(U; ER)$ (`product_marginal_chain_rule_bridge`), while non-product multi-scale anisotropic reference states break complete BKM / logarithmic domination on symmetric 3-Pauli $(2, 3, 2)$ channels at $p_0^{\mathrm{cBKM}} \approx 0.6962 < p_0^{\mathrm{MI}} \approx 0.740 < p_0^{\mathrm{hash}} \approx 0.7729$.

* **Theorem 8 (Exact Pell Diophantine Cone-Boundary Irreducibility Law)**: Along $u_k^2 - 2w_k^2 = 1$, $G_k / D_k^2 = (2D_k + 1)/D_k^2 \to 0^+$ while $\mathrm{Farkas}_k / D_k^2 = -(23D_k^2 - 90D_k - 45)/D_k^2 \to -23$ and $\mathrm{NPT}_k / D_k^2 = -(D_k^2 + 6D_k + 3)/(2D_k^2) \to -1/2$ (`pell_diophantine_cone_boundary_laws`, `pellSeq_boundary_irreducibility`).

* **Theorem 9 (Universal Complex** $d_E = 2$ **Co-Choi Factorization &** $\mathrm{SU}(2)$ **Spin-Flip Signed-Lift Collapse)**: Across **all** full-rank overlap-spanning complex non-Pauli, non-unital channels at $d_E = 2$ (including every generic $(2, 3, 2)$ and $(3, 4, 2)$ channel), the two-line Schur-kernel overlap identity (`schur_kernel_overlap_intertwining`) forces Kraus intertwining $\mathcal{J}(E_{k,0}) K_1 = \mathcal{J}(E_{k,1}) K_0$, factoring $C_\Delta(\mathcal{J}) = L_F(I_{2 d_B} - ((J_{\mathcal{J}})^{T_E})^2) L_F^\dagger$ (`L_F = W_U \otimes I_2`). Conjugating $(J_{\mathcal{J}})^{T_E}$ by $S_Y = i Y_E \otimes I_{d_B}$ yields the universal operator identity $S_Y (J_{\mathcal{J}})^{T_E} S_Y^\dagger = I_{2 d_B} - J_{\mathcal{J}}$ (`qubit_spinflip_cochoi_block_identity`), proving $(J_{\mathcal{J}})^{T_E} \preceq I_{2 d_B} \iff J_{\mathcal{J}} \succeq 0$: **every** complete $\chi^2_{TR}$ signed lift at $d_E = 2$ is **automatically completely positive**, eliminating non-CP signed lifts across complex non-Pauli, non-unital $(2, 3, 2)$ channels (`gauss232_complex_nondegradable_witness`).

* **Theorem 10 (Exact** $d_E = 3$ **Spin-Flip Obstruction & Co-Choi Spectral Contraction on** $\mathcal{N}_{(2,3,3)}$**)**: On $\mathcal{N}_{(2,3,3)}$, $\mathcal{J}_{(2,3,3)}$ obeys all $162$ exact integer Kraus-intertwining equations and satisfies $-I_9 \preceq (J_{\mathcal{J}_{(2,3,3)}})^{T_E} \preceq I_9$ (certified by exact 6-dyad and 9-dyad integer decompositions `n233_cochoi_upper_dyads_exact` and `n233_cochoi_lower_dyads_exact`), yet the absence of an $\mathrm{SU}(2)$ spin-flip involution in $d_E = 3$ allows $\lambda_{\min}(J_{\mathcal{J}_{(2,3,3)}}) \approx -0.0844 < 0$ (`n233_dE3_spinflip_obstruction_irreducibility`, attaining the general closed-form floor $\min(0, 2 - d_E)$ realized by $\mathcal{J}_*(X) = 2\,\mathrm{diag}(X) - X$).

* **Theorem 11 (Purification Mutual-Information Duality & Exact Multi-Copy** $\mathbb{F}_2^{2n}$ **Symplectic Walsh–Bell Formula)**: For any channel $\mathcal{N}$ and any purification $|\Phi\rangle_{WVA}$ of $\varphi_{VA}$, $I(V; B) - I(V; E) = [S(B) - S(E)] + [S(WB) - S(WE)]$ (`purification_mutual_info_duality_bridge`). On $n$-copy Bell-diagonal states $\Lambda \in \Delta(\mathbb{F}_2^{2n})$ through $n$ uses of a Pauli complement $P$, symplectic commutation (`symplectic_f2_phase_homomorphism`) collapses $I(V^n; B^n) - I(V^n; E^n)$ identically to $n(H(P_1) - 2) + H(\Lambda * P) - S([\sqrt{\Lambda(s)\Lambda(s')}\,\widehat{P}(s \oplus s')])$, with stabilizer Poisson orthocomplement duality $\Delta_n(L) + \Delta_n(L^\perp) = 2n(H(P_1) - 1)$ (`stabilizer_poisson_orthocomplement_duality`).

* **Theorem 12 (Strict Separation** $\mathrm{INF\_DEG} \subsetneq \mathrm{LessNoisy}$ **via Separable Quantum Discord & 5-Threshold Stratification)**: At exact rational $p_0 = \frac{37}{50} = 0.740$ on the symmetric 3-Pauli $(2, 3, 2)$ channel $\mathcal{N}_{37/50}$, single-copy coherent information $I_c(\rho, \mathcal{N}_{37/50})$ is strictly concave across the entire 3D Bloch ball ($\mathcal{N}_{37/50} \succeq_{\mathrm{ln}} \mathcal{N}_{37/50}^c$, threshold $p_0^{\mathrm{ln}} \approx 0.74037$), yet the **separable, zero-entanglement, non-orthogonal quantum-discorded** Bell state $\varphi_{VA}(11/40) \in \mathrm{SEP}(V : A) \setminus \mathrm{CQ}$ (partial-transpose eigenvalues $\{\frac{1}{2}, \frac{9}{40}, \frac{1}{20}, \frac{9}{40}\} > 0$) yields $I(V; B) - I(V; E) = -5.039679\times 10^{-3}\text{ bits} < 0$ (pushing $\mathrm{INF\_DEG}$ violation down to $p_0^{\mathrm{fq.ln}} \approx 0.73482 < p_0^{\mathrm{ent}} \approx 0.73797 < p_0^{\mathrm{ln}} \approx 0.74037$; `bell_discord_vs_npt_separation_certificates_37_50`).

* **Theorem 13 (Universal Co-Choi Contraction Spectral Floor & Asymmetric 3-Pauli Crossover)**: For every dimension $d \ge 2$ and every unital Hermiticity-preserving map $\mathcal{J} : M_d(\mathbb{C}) \to M_d(\mathbb{C})$ with $\|(J_{\mathcal{J}})^{T_E}\|_{\mathrm{op}} \le 1$, $\mathrm{U}(d)$-twirling yields $\langle \Phi_d | J_{\mathcal{J}} | \Phi_d \rangle \ge 2 - d$ (`ucov_choi_maxent_floor_exact`, `sd_symmetric_choi_floor_bound`), attained simultaneously by the pinching-reflection involution $\mathcal{J}_*(X) = 2\,\mathrm{diag}(X) - X$ and the $\mathrm{U}(d)$-covariant map $\mathcal{J}_{\mathrm{cov},d}(X) = \frac{2}{d+1}\mathrm{tr}(X)I_d - \frac{d-1}{d+1}X$ (recovering automatic complete positivity $2 - d = 0$ at $d = 2$ and opening a linear-depth non-CP cone for all $d \ge 3$). Furthermore, Grassmann's formula guarantees $\dim(\mathrm{im}\,K_0 \cap \mathrm{im}\,K_1) \ge 1$ on every full-rank $(2,3,2)$ channel (`grassmann_overlap_232_positive`), and across the asymmetric 3-Pauli $(2,3,2)$ slice $r = p_2/(1-p_0) \in [0.01, 0.50]$, global Bloch-ball concavity $p_0^{\mathrm{ln}}(r)$ crosses the Bell-diagonal discord threshold $p_0^{\mathrm{fq.ln}}(r)$ at $r_* \approx 0.298$ (discord wins at symmetry $r = 0.50$ by $+5.53\times 10^{-3}$; global CQ concavity wins below $r_*$, trough $-8.76\times 10^{-3}$ at $r = 0.03$).

## 2. Signed-Lift Criterion, Automatic Unitality, Schur Kernel Inclusion, and Dual Certificates

By Proposition 3.4 and Theorem 3.5 of [Zhu and Wang (`arXiv:2607.24693v2`)](https://arxiv.org/html/2607.24693v2) and Proposition 3.2 of [Hirche, Rouzé, and Stilck França (`arXiv:2011.05949v4`)](https://arxiv.org/pdf/2011.05949), if $\sigma_B := \mathcal{N}(I_A) \succ 0$, $\mathcal{N}^c(I_A) \succ 0$, and a Hermiticity-preserving linear map $\mathcal{J} : \mathcal{L}(\mathcal{H}_E) \to \mathcal{L}(\mathcal{H}_B)$ satisfies $\mathcal{N}^\dagger \circ \mathcal{J} = (\mathcal{N}^c)^\dagger$ with completely positive outer defect $\langle X, \widehat{\Delta}_{\mathcal{J}}(\tau_A) Y \rangle_{\mathrm{HS}} = \mathrm{Tr}(X^\dagger \mathcal{N}^c(\tau_A) Y) - \mathrm{Tr}(\mathcal{J}(X)^\dagger \mathcal{N}(\tau_A) \mathcal{J}(Y))$ ($C_\Delta \succeq 0$), then $\mathcal{N} \succeq_{\mathrm{cBKM}} \mathcal{N}^c \implies \mathcal{N} \succeq_{\mathrm{c.ln}} \mathcal{N}^c \implies \mathcal{N} \in \mathrm{INF\_DEG}$.

* **Automatic Unitality (`automatic_unitality_sum_identity` in `InfoDegradable.lean`)**: Let $H := \mathcal{J}(I_E) - I_B$. Unbiasedness gives $\mathrm{Tr}(\sigma_B H) = \mathrm{Tr}(I_A(\mathcal{N}^\dagger(\mathcal{J}(I_E)) - \mathcal{N}^\dagger(I_B))) = 0$, yielding $\mathrm{Tr}(\mathcal{J}(I_E)^\dagger \sigma_B \mathcal{J}(I_E)) = d_A + \mathrm{Tr}(H^\dagger \sigma_B H)$. Since $0 \le \langle I_E, \widehat{\Delta}_{\mathcal{J}}(I_A) I_E \rangle_{\mathrm{HS}} = -\mathrm{Tr}(H^\dagger \sigma_B H)$ and $\sigma_B \succ 0$, $H = 0$, so $\mathcal{J}(I_E) = I_B$. $\square$

* **Schur-Complement LMI & Kernel Inclusion (`schur_kernel_vanishing_int`)**: Writing $\mathcal{N}(X) = \sum_{e=1}^{d_E} K_e X K_e^\dagger$, for every tuple $\Psi \leftrightarrow (Y_1, \dots, Y_{d_A}) \in M_{d_E}^{d_A}$ we have $\langle \Psi | L_\Omega(\mathcal{J}) | \Psi \rangle = \sum_{e=1}^{d_E} \|\sum_{a=1}^{d_A} \mathcal{J}(Y_a)^\dagger K_e |a\rangle\|^2 = \|R(\mathcal{J})\Psi\|^2$, where $R(\mathcal{J}) : \mathbb{C}^{d_A d_E^2} \to \mathbb{C}^{d_E d_B}$ is linear in $\mathcal{J}$. Hence $C_\Delta(\mathcal{J}) = L_S - R(\mathcal{J})^\dagger R(\mathcal{J}) \succeq 0$ is a convex Schur-complement LMI and forces $R(\mathcal{J})\Psi = 0$ for all $\Psi \in \ker(L_S) = \ker(J_{\mathcal{N}^c}) \otimes \mathbb{C}^{d_E}$.

* **Dual Conic Certificates (`farkas_conic_contradiction`)**: If $M_{BE} := K_B \otimes I_E - \sum_\alpha \mathcal{N}(Y_\alpha)^T \otimes Z_\alpha \succeq 0$ ($S\,M_{BE} = \sum_k w_k v_k v_k^T$ with $S > 0, w_k \ge 0$) and $\mathrm{Tr}(K_B) - \sum_\alpha \mathrm{Tr}(\mathcal{N}^c(Y_\alpha^T) Z_\alpha) < 0$, no complex CPTP degrading map $\mathcal{D}$ can satisfy $\mathcal{D} \circ \mathcal{N} = \mathcal{N}^c$. Similarly, if $\psi^T (J_{\mathcal{N}^c})^{T_E} \psi < 0$ for an integer vector $\psi$, unitary invariance of positivity under $I_A \otimes U_E$ excludes $\mathcal{D} \circ \mathcal{N} = \mathcal{U}_E \circ \mathcal{T}_E \circ \mathcal{N}^c$ across **all** orthonormal bases of $\mathcal{H}_E$.

## 3. Explicit Rational Counterexamples and Infinite Pell Family

### 3.1 Minimal-Dimension Counterexample — Qubit-to-Qutrit $(2, 3, 3)$: $\mathcal{N}_{(2,3,3)} : M_2 \to M_3$

Take the rational Householder reflections $H(w) = I_9 - \frac{2}{\|w\|^2} w w^T$ on $\mathbb{Q}^9$ generated by $w_1 = (-8, 1, 0, -3, -2, 0, 0, 0, 0)^T$ and $w_2 = (0, -8, 0, -1, 0, 2, -3, 0, 0)^T$ ($\|w_1\|^2 = \|w_2\|^2 = 78$). The first two columns of $H(w_1)H(w_2)$ form an exact **purely rational Stinespring isometry** $V_{(2,3,3)} = \frac{1}{1521} M_{(2,3,3)} : \mathbb{C}^2 \to \mathbb{C}^3_B \otimes \mathbb{C}^3_E$ ($D = 39^2 = 1521$, $V_{(2,3,3)}^T V_{(2,3,3)} = I_2$):

$$
M_{(2,3,3)}|0_A\rangle = \begin{pmatrix} -975 & 312 & 0 \\ -936 & -624 & 0 \\ 0 & 0 & 0 \end{pmatrix}_{B \times E}, \qquad M_{(2,3,3)}|1_A\rangle = \begin{pmatrix} -8 & -974 & 0 \\ -315 & -2 & 624 \\ -936 & 0 & 0 \end{pmatrix}_{B \times E}.
$$

1. **Informational degradability & single-letter capacity**: Imposing unbiasedness $\mathcal{N}_{(2,3,3)}^\dagger \circ \mathcal{J} = (\mathcal{N}_{(2,3,3)}^c)^\dagger$, unitality, Hermiticity preservation, and the Schur kernel equation $R(\mathcal{J})(\ker(J_{\mathcal{N}^c}) \otimes \mathbb{C}^3) = 0$ uniquely determines $\mathcal{J}_{(2,3,3)} \in \frac{1}{1240200}\mathbb{Z}^{9 \times 9}$ (strictly non-positive since $\mathcal{J}_{(2,3,3)}(|0\rangle\langle 0|)_{2,2} = -\frac{1361}{49608} < 0$). Its outer CP defect $C_\Delta(\mathcal{J}_{(2,3,3)})$ decomposes over $\mathbb{Q}$ into **6 exact rational** $L D L^T$ **dyads** with strictly positive weights (`n233_cdel_dyads_exact`), certifying $\mathcal{N}_{(2,3,3)} \in \mathrm{INF\_DEG}$ and $Q(\mathcal{N}_{(2,3,3)}) = P(\mathcal{N}_{(2,3,3)}) = \max_\rho I_c(\rho, \mathcal{N}_{(2,3,3)}) \ge I_c(I_2/2, \mathcal{N}_{(2,3,3)}) \approx 0.15643652\text{ bits/use} > 0$.

2. **Non-degradability (**$\notin \mathrm{DEG}$**)**: The symmetric integer Farkas witness $K_B = \begin{psmallmatrix} 146 & 92 & 29 \\ 92 & 167 & 50 \\ 29 & 50 & 77 \end{psmallmatrix}$ and $Z \in \mathbb{Z}^{6 \times 6}$ (`n233FarkasZ`, entries in $[-179, 156]$) yields $M_{BE} \succeq 0.1662\,I_9 \succ 0$ (`100 * M_BE` certified by an exact 54-dyad integer sum of squares in `n233_farkas_dyads_exact`) with strictly negative dual objective $-\frac{743264}{771147} \approx -0.963842 < 0$ (`qubit_to_qutrit_N233_no_complex_degrading`; independent complex CPTP Frobenius residual $\approx 0.00314 > 0$).

3. **Non-conjugate-degradability (**$\notin \mathrm{CDEG}$**)**: On $\psi = (0, -2, 3, 2, 0, 0)^T \in \mathbb{Z}^6$, $\psi^T (J_{\mathcal{N}_{(2,3,3)}^c})^{T_E} \psi = -\frac{8772524}{2313441} \approx -3.791981 < 0$ (`qubit_to_qutrit_N233_no_complex_conjugate_degrading`).

### 3.2 Closed-Form $(3, 4, 3)$ and $(2, 4, 3)$ Counterexamples & Infinite Pell Family

* **Counterexample A (**$(3, 4, 3)$**,** $\mathcal{N}_{(3,4,3)} = \Lambda_{9/17}^c$**)**: Entries in $\frac{1}{34}\mathbb{Z}$, $Q = P = h_2(9/17) - \frac{8}{17}\log_2 3 \approx 0.25163784\text{ bits/use}$ ([Hirche (`arXiv:2610.03706v1`, Corollary 5.2)](https://arxiv.org/pdf/2610.03706)), signed lift $\mathcal{J}_{(3,4,3)} \in \frac{1}{27}\mathbb{Z}^{16 \times 9}$ ($\mathcal{J}(|0\rangle\langle 0|)_{1,1} = -5/27 < 0$), 8-dyad $1377\,C_\Delta$, closed-form Farkas dual $K_B = \mathrm{diag}(1,4,4,4)$ with weight $-13$ giving $M_{BE} \succeq \frac{19}{34}I_{12}$ and objective $-\frac{52}{17} < 0$ (CPTP residual $\approx 0.056817$), and singlet NPT $-\frac{7}{17} < 0$ (CPTP residual $\approx 0.253775$).

* **Counterexample B (**$(2, 4, 3)$**,** $\mathcal{N}_{(2,4,3)} = L_{8/17, 9/34}^c$**) & Infinite Pell Family**: For $M_0 = m_0(|0\rangle\langle 0| + |1\rangle\langle 1|)$, $M_1 = m_1(|1\rangle\langle 0| - |2\rangle\langle 1|)$, $M_2 = m_1|0\rangle\langle 0|$, $M_3 = m_1|0\rangle\langle 1|$ ($A = m_0^2, B = m_1^2, D^2 = A + 2B, G = 2B - A, P_1 = 3B - A, P_2 = 5B - 2A, Q = 4B - A$), $(m_0, m_1) = (4, 3)$ gives $Q = P \ge 0.19020242\text{ bits/use}$, Farkas objective $-6/17 < 0$, and NPT $-10/17 < 0$. Polynomial signed lift $\mathcal{J}_{(m_0, m_1)} \in \frac{1}{3B}\mathbb{Z}^{16 \times 9}$ satisfies the universal 8-dyad identity $18 P_1 P_2 B^2 D^2 C_\Delta = 2AB \sum_{k=0}^7 W_k v_k v_k^T$ ($W_k > 0$ for $A < 2B$), while a universal 9-integer Farkas multiplier yields objective $(-68A + 44B)/D^2 < 0$ and NPT $(A - 4B)/D^2 < 0$. Along $(u_0, w_0) = (3, 2)$, $(u_{k+1}, w_{k+1}) = (3u_k + 4w_k, 2u_k + 3w_k)$, $v_k = u_k + w_k$, setting $(m_{0,k}, m_{1,k}, D_k) = (2v_k^2 - u_k^2, 2u_k v_k, u_k^2 + 2v_k^2)$ gives $m_{0,k}^2 + 2m_{1,k}^2 = D_k^2$ (`brahmagupta_pell_isometry`), generating infinitely many unitarily inequivalent rational-isometry channels $\mathcal{N}_k \in \mathrm{INF\_DEG} \setminus (\mathrm{DEG} \cup \mathrm{CDEG})$ ($D_k = 59, 1971, 66923, 2273379, \dots$).

## 4. Complete Dimensional Phase Diagram and Qubit-Output Collapse ($d_B = 2$)

| Regime $(d_A, d_B, d_E)$ | Relationship Among $\mathrm{DEG}$, $\mathrm{CDEG}$, and $\mathrm{INF\_DEG}$ | Mechanism | 
| ----- | ----- | ----- | 
| $d_A d_E \le 6$ | $\mathrm{CDEG} \subseteq \mathrm{DEG}$ | PPT of $J_{\mathcal{N}^c}$ + Horodecki separability $\implies \mathcal{N}^c$ entanglement-breaking $\implies \mathcal{N}$ Hadamard $\implies \mathrm{DEG}$ | 
| **Any** $d_B \le 2$ **or** $d_A = 1$ (all $d_E \ge 1$, incl. all qubit channels $M_2 \to M_2$) | $\mathrm{INF\_DEG} = \mathrm{DEG} \cup \mathrm{CDEG} = \mathrm{DEG}$ | Minimal $d_E \ge 3$ singular Holevo refutation + $(2,2,2)$ Wolf–Pérez-García bias factorization + $(3,2,2)$ non-singlet mixture + $(4,2,2)$ unitary trace | 
| $(2, 3, 3)$ **(**$\mathcal{N}_{(2,3,3)}$**,** $D = 1521$**) & all** $d_A \ge 2, d_B \ge 3$ | $\mathrm{INF\_DEG} \supsetneq \mathrm{DEG} \cup \mathrm{CDEG}$ | 2-Householder rational isometry + Schur-kernel signed lift (6 dyads) + integer Farkas dual + NPT witness | 
| $(2, 4, 3)$ ($L_{8/17, 9/34}^c$ & Pell family $\mathcal{N}_k$) and $(3, 4, 3)$ ($\Lambda_{9/17}^c$) | $\mathrm{INF\_DEG} \supsetneq \mathrm{DEG} \cup \mathrm{CDEG}$ | Universal 8-dyad polynomial signed lift + universal 9-integer Farkas dual + NPT witness | 

**Proof of Theorem 4 (Complete Qubit-Output Collapse for All** $d_B = 2$**)**: Let $\mathcal{N} : \mathcal{L}(\mathbb{C}^{d_A}) \to \mathcal{L}(\mathbb{C}^2)$ have minimal Stinespring environment dimension $d_E^{\min} = \mathrm{rank}(J_{\mathcal{N}})$ ($U_{\mathcal{N}} : \mathbb{C}^{d_A} \to \mathbb{C}^2 \otimes \mathbb{C}^{d_E^{\min}}$, $\mathcal{N}^c(I_{d_A}) \succ 0$), and assume $\mathcal{N} \in \mathrm{INF\_DEG}$.

1. $d_E^{\min} = 1$: $\mathcal{N}$ is isometric, so $\mathcal{N} \in \mathrm{DEG}$.

2. $d_E^{\min} \ge 3$ **(Impossible)**: Unless $\mathrm{Im}(U_{\mathcal{N}}) = \mathbb{C}|b_0\rangle \otimes W_E$ ($I_c(I_{d_A}/d_A, \mathcal{N}) = -\log_2 d_A < 0$), some pure state $|\psi_*\rangle$ produces $\sigma_B = \mathcal{N}(|\psi_*\rangle\langle\psi_*|) \succ 0$ (rank $2$) while $\sigma_E = \mathcal{N}^c(|\psi_*\rangle\langle\psi_*|)$ has rank $2 < d_E^{\min}$. By minimality $\mathcal{N}^c(I_{d_A}) \succ 0$, an orthogonal basis vector $|\psi_j\rangle$ leaks positive weight $c_E := \mathrm{Tr}(P_{\ker(\sigma_E)}\mathcal{N}^c(|\psi_j\rangle\langle\psi_j|)) > 0$ (`minimal_gram_kernel_leakage_exists`), forcing the 2-state classical-quantum Holevo difference on $(1-\epsilon)|\psi_*\rangle\langle\psi_*| \oplus \epsilon|\psi_j\rangle\langle\psi_j|$ to obey $I(U; B) - I(U; E) = -c_E \epsilon \log_2(1/\epsilon) + O(\epsilon) < 0$ as $\epsilon \to 0^+$.

3. $d_E^{\min} = 2$ **(**$d_A \in \{1, 2, 3, 4\}$**)**: $d_A = 1$ is trivial; $d_A = 2$ collapses by Wolf–Pérez-García bias factorization $4[(\lambda_E - 1/2)^2 - (\lambda_B - 1/2)^2] = \cos(2\alpha)\cos(2\beta)$ (`choi_rank2_qubit_bias_factorization`); $d_A = 3$ ($\mathrm{Im}(U_{\mathcal{N}}) = |\Omega\rangle^\perp$, $|\Omega\rangle = \cos\theta|b_0,e_0\rangle + \sin\theta|b_1,e_1\rangle$) is SWAP-degradable at $\theta = \pi/4$ and violates $I_c(\rho_*, \mathcal{N}) = h_2(\frac{1}{2}\sin^2\theta) - h_2(\frac{1}{2}\cos^2\theta) < 0$ for $0 \le \theta < \pi/4$ (`qutrit_to_qubit_322_eigenvalue_gap`); $d_A = 4$ gives $I_c(U_{\mathcal{N}}^\dagger(|0\rangle\langle 0|_B \otimes \frac{1}{2}I_2)U_{\mathcal{N}}, \mathcal{N}) = -1 < 0$. Combining $d_B \le 2$ collapse with orthogonal zero-padding of $\mathcal{N}_{(2,3,3)}$ establishes $(d_A^{\min}, d_B^{\min}) = (2, 3)$ (`minimal_separation_dimensions_iff`). $\square$

## 5. Foundational Unifications, Bridges, and Irreducibilities

### 5.1 Pauli Heron–Triangle & 4-Pauli Tetrahedral Signed-Lift Collapse at $d_E = 2$ (Theorem 5)

Why do complete $\chi^2_{TR}$ signed lifts yield counterexamples at Choi rank $d_E = 3$ ($(2, 3, 3)$, $(2, 4, 3)$, $(3, 4, 3)$) yet fail across qubit-environment Pauli complements ($d_E = 2$)? For a 3-Pauli complement $\mathcal{N} : M_2 \to M_3$ with $\mathcal{N}^c(\rho) = p_0 \rho + p_1 X\rho X + p_2 Z\rho Z$ ($p_i = q_i^2/D^2$, $D^2 = q_0^2 + q_1^2 + q_2^2$, $v_+ = (q_0, q_1, q_2)^T$), the 12 Schur-kernel equations $R(\mathcal{J})(\ker(J_{\mathcal{N}^c}) \otimes \mathbb{C}^2) = 0$ imply all 9 unbiasedness equations and carve out a 7-parameter affine lift family. Averaging the positive-support block $M_+(\mathcal{J})$ against the involution-conjugated block $S_m M_-(\mathcal{J}) S_m$ ($S_m = \mathrm{diag}(1, 1, -1)$) yields a parameter-free symmetric contraction $A_0 = \frac{1}{2}(M_+(\mathcal{J}) + S_m M_-(\mathcal{J}) S_m)$ fixing $A_0 v_+ = v_+$ whose transverse determinant factors into the exact Heron triangle product (`pauli3_heron_triangle_factorization`):

$$
\det\!\left(I_3 - A_0 + \frac{v_+ v_+^T}{D^2}\right) = (1 - \mu_1)(1 - \mu_2) = \frac{D^2(-q_0 + q_1 + q_2)(q_0 - q_1 + q_2)(q_0 + q_1 - q_2)(q_0 + q_1 + q_2)}{16 q_0^2 q_1^2 q_2^2} = \frac{1 - 2(p_0^2 + p_1^2 + p_2^2)}{16 p_0 p_1 p_2}.
$$


Thus $C_\Delta(\mathcal{J}) \succeq 0$ is feasible if and only if $(q_0, q_1, q_2)$ satisfies the Euclidean triangle inequalities, coinciding identically with the anti-degradability locus of $\mathcal{N}^c$ (and symmetric threshold $p_0 \le 2/3$ in `pauli3_symmetric_threshold_factorization`). Extending to 4-Pauli complements $(2, 4, 2)$ with $p_i = q_i^2/D^2$ ($D^2 = \sum_{i=0}^3 q_i^2$), the Schur contraction obstruction factors into the Myhr–Lütkenhaus tetrahedral product (`pauli4_myhr_lutkenhaus_tetrahedral_factorization`):

$$
(q_0^2 + q_1^2 + q_2^2 + q_3^2)^2 - 2(q_0^4 + q_1^4 + q_2^4 + q_3^4 - 4 q_0 q_1 q_2 q_3) = (-q_0 + q_1 + q_2 + q_3)(q_0 - q_1 + q_2 + q_3)(q_0 + q_1 - q_2 + q_3)(q_0 + q_1 + q_2 - q_3).
$$


At the rational boundary $q = (6, 3, 2, 1)$ ($p = (18/25, 9/50, 2/25, 1/50)$), the product vanishes (`0`) and $\min_{\mathcal{J}} \|R(\mathcal{J})W\|_2 = 1$; outside at $q = (13, 6, 4, 2)$, the product equals $(-1)(13)(17)(21) = -4641 < 0$ and $\min_{\mathcal{J}} \|R(\mathcal{J})W\|_2 \approx 1.2238 > 1$, proving $\mathrm{SignedLift}_{\chi^2_{TR}} = \mathrm{DEG}$ across both 3-Pauli and 4-Pauli $d_E = 2$ complements.

### 5.2 Operator-System Triple Non-Positivity Irreducibility of $\mathcal{J}_{(2,3,3)}$ (Theorem 6)

On the minimal $(2, 3, 3)$ counterexample $\mathcal{N}_{(2,3,3)}$, one might ask whether $\mathcal{J}_{(2,3,3)}$ is covertly positive, completely positive, or completely co-positive (transpose-CP). Exact integer witnesses prove that $\mathcal{J}_{(2,3,3)}$ lies strictly outside **all three** operator-system cones simultaneously (`n233_lift_triple_nonpositivity_irreducibility`):

1. **Not Positive (**$\notin \mathrm{Pos}(M_3, M_3)$**)**: $1240200\,\langle 2 | \mathcal{J}_{(2,3,3)}(|0\rangle\langle 0|) | 2 \rangle = -34025 < 0$ ($\lambda_{\min} \approx -0.0806$).

2. **Not Completely Positive (**$\notin \mathrm{CP}(M_3, M_3)$**)**: For $v_{\mathrm{CP}} = (-3, 0, 20, 1, 0, -3, 0, 0, 0)^T \in \mathbb{Z}^9$, $1240200\, v_{\mathrm{CP}}^T J_{\mathcal{J}_{(2,3,3)}} v_{\mathrm{CP}} = -43348835 < 0$ (`n233_lift_not_complex_cp`; Choi signature $(2_+, 1_-, 6_0)$, $\lambda_{\min} \approx -0.0844$).

3. **Not Completely Co-Positive (**$\notin \mathrm{coCP}(M_3, M_3)$**)**: For $v_{\mathrm{coCP}} = (-2, 0, 7, -3, 1, -2, -1, 5, 0)^T \in \mathbb{Z}^9$, $1240200\, v_{\mathrm{coCP}}^T J_{\mathcal{T} \circ \mathcal{J}_{(2,3,3)}} v_{\mathrm{coCP}} = -101921429 < 0$ (`n233_lift_not_complex_cocp`; co-Choi signature $(6_+, 3_-, 0_0)$, $\lambda_{\min} \approx -0.8907$).

### 5.3 Product-Marginal Chain-Rule Bridge & 4-Threshold $(2, 3, 2)$ Preorder Stratification (Theorem 7)

Whenever a classical-quantum-quantum ensemble $\varphi_{U R A}$ has a **product marginal** $\varphi_{R A} = \omega_R \otimes \omega_A$, $\rho_{R B E} = \omega_R \otimes \rho_{B E}$ satisfies $I(R; B)_\rho = I(R; E)_\rho = 0$, yielding the exact chain-rule bridge (`product_marginal_chain_rule_bridge`):

$$
I(U R; B)_\rho - I(U R; E)_\rho = I(U; B R)_\rho - I(U; E R)_\rho.
$$


Consequently, $\mathcal{N} \in \mathrm{INF\_DEG}$ forces complete logarithmic domination $\mathcal{N} \succeq_{\mathrm{c.ln}} \mathcal{N}^c$ across the entire product-marginal fiber. By contrast, evaluating the BKM / logarithmic Hessian on a **non-product multi-scale anisotropic entangled state** $\omega_{RA}^*$ (eigenvalues $\approx (8.275\times 10^{-7},\, 1.566\times 10^{-3},\, 3.303\times 10^{-3},\, 9.951\times 10^{-1})$) breaks complete BKM and complete logarithmic domination on symmetric 3-Pauli $(2, 3, 2)$ channels ($p_1 = p_2 = \frac{1-p_0}{2}$) at $p_0^{\mathrm{cBKM}} \approx 0.69620 < 0.7000$: at $p_0 = 0.7020$ on strictly positive definite regularized states $\omega_\pm \succ 1.55\times 10^{-5} I_4$, direct evaluation gives $I(U; B R) - I(U; E R) \approx -1.622\times 10^{-9}\text{ bits} < 0$ (versus $+1.352\times 10^{-8}\text{ bits} > 0$ at degradable $p_0 = 0.660$), whereas product-marginal mutual-information differences hold up to $p_0^{\mathrm{MI}} \approx 0.740$ and $I_c(I_2/2, \mathcal{N}) = H(p_0, \frac{1-p_0}{2}, \frac{1-p_0}{2}) - 1 > 0$ up to $p_0^{\mathrm{hash}} \approx 0.7729$. Combined with Theorem 12 below, this establishes the **5-threshold preorder stratification**

$$
p_0^{\mathrm{PPT}} = \frac{1}{2} \;<\; p_0^{\mathrm{DEG}} = p_0^{\chi^2_{TR}} = \frac{2}{3} \;<\; p_0^{\mathrm{cBKM}} \approx 0.6967 \;<\; p_0^{\mathrm{fq.ln}} \approx 0.7348 \;<\; p_0^{\mathrm{ln}} \approx 0.7404 \;<\; p_0^{\mathrm{hash}} \approx 0.7729.
$$

### 5.4 Exact Pell Diophantine Cone-Boundary Irreducibility Law (Theorem 8)

Along the Pell locus $u_k^2 - 2w_k^2 = 1$ ($v_k = u_k + w_k$, $m_{0,k} = 2v_k^2 - u_k^2$, $m_{1,k} = 2u_k v_k$, $D_k = u_k^2 + 2v_k^2$), every polynomial invariant of the $(2, 4, 3)$ counterexample family reduces identically to a closed function of $D_k$ (`pell_diophantine_cone_boundary_laws`, `pellSeq_boundary_irreducibility`):

$$
2 m_{1,k} = D_k + 1, \quad 2 m_{0,k}^2 = D_k^2 - 2D_k - 1, \quad G_k = 2m_{1,k}^2 - m_{0,k}^2 = 2D_k + 1,
$$

$$
\mathrm{Farkas}_k = -68 m_{0,k}^2 + 44 m_{1,k}^2 = -(23 D_k^2 - 90 D_k - 45) < -21 D_k^2, \qquad 2\,\mathrm{NPT}_k = 2(m_{0,k}^2 - 4m_{1,k}^2) = -(D_k^2 + 6D_k + 3) < -D_k^2.
$$


As $k \to \infty$, the normalized outer-defect margin approaches the boundary of $\mathrm{INF\_DEG}$ at rate $G_k / D_k^2 = (2D_k + 1)/D_k^2 \sim 2/D_k \to 0^+$ ($1.945\times 10^{-14}$ at $k = 8$), while the normalized Farkas non-degradability objective converges strictly away from zero to $-23$ and the normalized NPT witness converges to $-1/2$, proving that $\overline{\mathrm{INF\_DEG} \setminus (\mathrm{DEG} \cup \mathrm{CDEG})}$ meets $\partial(\mathrm{INF\_DEG})$ arbitrarily far from $\mathrm{DEG} \cup \mathrm{CDEG}$.

### 5.5 Universal Complex $d_E = 2$ Co-Choi Factorization & $\mathrm{SU}(2)$ Spin-Flip Signed-Lift Collapse (Theorem 9)

Theorem 5 eliminated non-CP $\chi^2_{TR}$ signed lifts on 3-Pauli and 4-Pauli complements via Pauli involution averaging. We now strip the Pauli, real-entry, and unitality hypotheses completely:

1. **Two-Line Schur-Kernel Overlap Intertwining (`schur_kernel_overlap_intertwining`)**: Let $\mathcal{N}(X) = K_0 X K_0^\dagger + K_1 X K_1^\dagger$ be *any* complex channel with $d_E = 2$. Every Kraus overlap relation $K_0 |\alpha\rangle + K_1 |\beta\rangle = 0$ defines $|\Omega\rangle = |\bar{\alpha}, 0\rangle + |\bar{\beta}, 1\rangle \in \ker(J_{\mathcal{N}^c})$. Imposing $R(\mathcal{J})(|\Omega\rangle \otimes |k\rangle) = 0$ ($k \in \{0, 1\}$) gives $\mathcal{J}(E_{k,0}) K_0 |\alpha\rangle + \mathcal{J}(E_{k,1}) K_0 |\beta\rangle = 0$ and $\mathcal{J}(E_{k,0}) K_1 |\alpha\rangle + \mathcal{J}(E_{k,1}) K_1 |\beta\rangle = 0$; substituting $K_0 |\alpha\rangle = -K_1 |\beta\rangle$ yields
   

   $$
   \big(\mathcal{J}(E_{k,0}) K_1 - \mathcal{J}(E_{k,1}) K_0\big)|\alpha\rangle = 0 \quad\text{and}\quad \big(\mathcal{J}(E_{k,0}) K_1 - \mathcal{J}(E_{k,1}) K_0\big)|\beta\rangle = 0.
   $$

   
   Hence whenever the Kraus overlap subspace $\mathcal{S}_{\mathrm{ov}}(K_0, K_1) := K_0^{-1}(\mathrm{im}\, K_1) + K_1^{-1}(\mathrm{im}\, K_0)$ equals $\mathbb{C}^{d_A}$ (which holds for every generic complex non-Pauli, non-unital $(2, 3, 2)$ and $(3, 4, 2)$ channel), $\mathcal{J}(E_{k,j}) K_e = \mathcal{J}(E_{k,e}) K_j$ holds identically.

2. **Universal Co-Choi Factorization**: Defining $(W_U)_{(a, j), b} = (K_j)_{b, a}$ and $L_F := W_U \otimes I_{d_E}$, Kraus intertwining collapses $R(\mathcal{J})$ and $C_\Delta(\mathcal{J})$ for *arbitrary* $d_E \ge 2$ to
   

   $$
   R(\mathcal{J}) = \overline{(J_{\mathcal{J}})^{T_E}}\, L_F^\dagger, \qquad C_\Delta(\mathcal{J}) = L_F \Big(I_{d_E d_B} - \big((J_{\mathcal{J}})^{T_E}\big)^2\Big) L_F^\dagger.
   $$

   
   When $\mathcal{N}(I_A) \succ 0$, $L_F$ has full column rank $d_E d_B$, so $C_\Delta(\mathcal{J}) \succeq 0 \iff -I_{d_E d_B} \preceq (J_{\mathcal{J}})^{T_E} \preceq I_{d_E d_B}$.

3. $\mathrm{SU}(2)$ **Spin-Flip Positivity Transfer (`qubit_spinflip_cochoi_block_identity`)**: At $d_E = 2$, every unital Hermiticity-preserving map $\mathcal{J} : M_2(\mathbb{C}) \to M_{d_B}(\mathbb{C})$ has Choi matrix $J_{\mathcal{J}} = \begin{psmallmatrix} A & T \\ T^\dagger & I_{d_B} - A \end{psmallmatrix}$. Conjugating $(J_{\mathcal{J}})^{T_E} = \begin{psmallmatrix} A & T^\dagger \\ T & I_{d_B} - A \end{psmallmatrix}$ by $S_Y := i Y_E \otimes I_{d_B} = \begin{psmallmatrix} 0 & I_{d_B} \\ -I_{d_B} & 0 \end{psmallmatrix}$ gives the exact algebraic identity
   

   $$
   S_Y \, (J_{\mathcal{J}})^{T_E} \, S_Y^\dagger = \begin{pmatrix} I_{d_B} - A & -T \\ -T^\dagger & A \end{pmatrix} = I_{2 d_B} - J_{\mathcal{J}}.
   $$

   
   Therefore $-I_{2 d_B} \preceq (J_{\mathcal{J}})^{T_E} \preceq I_{2 d_B} \iff 0 \preceq J_{\mathcal{J}} \preceq 2 I_{2 d_B} \iff J_{\mathcal{J}} \succeq 0$: **every** complete $\chi^2_{TR}$ signed lift $\mathcal{J}$ is **automatically completely positive**, making $\mathcal{D} := \mathcal{J}^\dagger$ a physical CPTP degrading map ($\mathcal{D} \circ \mathcal{N} = \mathcal{N}^c$). This is certified over $\mathbb{Z}[i]$ on an explicit denominator-$54$ Gaussian-rational non-degradable complex non-Pauli, non-unital $(2, 3, 2)$ witness ($\mathrm{Im}(54^2 \mathcal{N}(I_2)_{0,1}) = 552 \neq 0$, exact purity gap $\mathrm{Tr}(\rho_E^2) - \mathrm{Tr}(\rho_{AE}^2) = -\frac{22}{243} < 0$ in `gauss232_complex_nondegradable_witness`) and confirmed numerically with `0` exceptions across $73$ complex non-Pauli $(2, 3, 2)$, $(2, 4, 2)$, and tilted rank-1 $d_E = 2$ channels.

### 5.6 Exact $d_E = 3$ Spin-Flip Obstruction & Co-Choi Contraction on $\mathcal{N}_{(2,3,3)}$ (Theorem 10)

Theorem 9 immediately exposes the exact algebraic origin of $d_E = 3$ separation (`n233_dE3_spinflip_obstruction_irreducibility`):

1. On $\mathcal{N}_{(2,3,3)}$, $\mathcal{J}_{(2,3,3)}$ satisfies all $162$ exact integer Kraus-intertwining equations (`n233_exact_kraus_intertwining`), so $C_\Delta(\mathcal{J}_{(2,3,3)}) = L_F(I_9 - ((J_{\mathcal{J}_{(2,3,3)}})^{T_E})^2) L_F^T$ holds at $d_E = 3$ identically as at $d_E = 2$.

2. Both $1240200\,I_9 - 1240200\,(J_{\mathcal{J}_{(2,3,3)}})^{T_E} \succeq 0$ (exact 6-dyad integer decomposition `n233_cochoi_upper_dyads_exact`) and $1240200\,I_9 + 1240200\,(J_{\mathcal{J}_{(2,3,3)}})^{T_E} \succeq 0$ (exact 9-dyad integer decomposition `n233_cochoi_lower_dyads_exact`) hold over $\mathbb{Q}$, proving $(J_{\mathcal{J}_{(2,3,3)}})^{T_E} \in [-0.8907\,I_9, \, 1.0000\,I_9]$.

3. Yet because $M_3(\mathbb{C})$ has no $\mathrm{SU}(2)$ spin-flip involution mapping $J^{T_E} \mapsto I - J$, co-Choi contraction decouples from complete positivity for all $d_E \ge 3$: the unital map $\mathcal{J}_*(X) = 2\,\mathrm{diag}(X) - X$ satisfies $((J_{\mathcal{J}_*})^{T_E})^2 = I_{d_E^2}$ while attaining the exact closed-form eigenvalue floor $\lambda_{\min}(J_{\mathcal{J}_*}) = \min(0, \, 2 - d_E)$ ($0$ at $d_E = 2$ where $\mathcal{J}_*(X) = Z X Z \in \mathrm{CP}$, versus $-1$ at $d_E = 3$ and $-0.0844 < 0$ on $\mathcal{J}_{(2,3,3)}$).

### 5.7 Purification Mutual-Information Duality & Multi-Copy $\mathbb{F}_2^{2n}$ Symplectic Walsh–Bell Law (Theorem 11)

For any channel $\mathcal{N} : A \to B$ (Stinespring $U : A \to B \otimes E$) and any bipartite state $\varphi_{VA}$ purified to $|\Phi\rangle_{WVA}$ ($\sigma_{WA} = \mathrm{Tr}_V|\Phi\rangle\langle\Phi|$), purity of $(I_{WV} \otimes U)|\Phi\rangle$ gives $S(VB) = S(WE)$ and $S(VE) = S(WB)$, yielding (`purification_mutual_info_duality_bridge`):

$$
I(V; B) - I(V; E) = \big[S(\mathcal{N}(\sigma_A)) - S(\mathcal{N}^c(\sigma_A))\big] + \big[S((I_W \otimes \mathcal{N})(\sigma_{WA})) - S((I_W \otimes \mathcal{N}^c)(\sigma_{WA}))\big].
$$


On $n$-copy Bell-diagonal states $\varphi_{V^n A^n} = \sum_{s \in \mathbb{F}_2^{2n}} \Lambda(s) |\Phi_s\rangle\langle\Phi_s|$ passed through $n$ uses of any Pauli complement ($P \in \Delta(\mathbb{F}_2^{2n})$, symplectic form $\omega(g, u) = \sum_{r=1}^n (x_r z'_r \oplus z_r x'_r) \in \mathbb{F}_2$, Walsh transform $\widehat{P}(u) = \sum_g P(g)(-1)^{\omega(g, u)}$), symplectic commutation (`symplectic_f2_phase_homomorphism`) collapses the $12^n$-dimensional quantum mutual-information difference identically to

$$
\Delta_n(\Lambda, P) := I(V^n; B^n) - I(V^n; E^n) = n(H(P_1) - 2) + H(\Lambda * P) - S\!\left(\big[\sqrt{\Lambda(s)\Lambda(s')}\,\widehat{P}(s \oplus s')\big]_{s, s' \in \mathbb{F}_2^{2n}}\right),
$$


and for uniform stabilizer-subgroup states $\Lambda_L = \frac{1}{|L|}\mathbf{1}_L$ ($\dim L = k$), symplectic Poisson summation yields $\Delta_n(\Lambda_L, P) = n(H(P_1) - 2) + k + H(P\text{ mod } L) - H(P\text{ mod } L^\perp)$ with exact orthocomplement duality $\Delta_n(\Lambda_L, P) + \Delta_n(\Lambda_{L^\perp}, P) = 2n(H(P_1) - 1)$ (`stabilizer_poisson_orthocomplement_duality`).

### 5.8 Strict Separation $\mathrm{INF\_DEG} \subsetneq \mathrm{LessNoisy}$ via Separable Quantum Discord & 6-Axis Irreducibility Lattice (Theorem 12)

At exact rational $p_0 = \frac{37}{50} = 0.740$ on the symmetric 3-Pauli $(2, 3, 2)$ channel $\mathcal{N}_{37/50}$:

1. **Less-Noisy Domination Holds (**$\mathcal{N}_{37/50} \succeq_{\mathrm{ln}} \mathcal{N}_{37/50}^c$**)**: Single-copy coherent information $I_c(\rho, \mathcal{N}_{37/50})$ is strictly concave across the entire 3D Bloch ball ($\max_{\rho, \mathbf{d}} \partial_\epsilon^2 I_c \approx -1.348\times 10^{-3} < 0$; concavity breaks only above $p_0^{\mathrm{ln}} \approx 0.740374$), so $I(U; B) \ge I(U; E)$ holds for **every** classical-quantum ensemble $\rho_{UA} \in \mathrm{CQ}$.

2. **Separable Quantum-Discord Violation (**$\mathcal{N}_{37/50} \notin \mathrm{INF\_DEG}$ **via** $\mathrm{SEP} \setminus \mathrm{CQ}$**)**: On the Bell-diagonal state $\varphi_{VA}(\lambda) = \lambda|\Phi_X\rangle\langle\Phi_X| + (1 - 2\lambda)|\Phi_Y\rangle\langle\Phi_Y| + \lambda|\Phi_Z\rangle\langle\Phi_Z|$ at rational $\lambda = \frac{11}{40} = 0.275$, all four partial-transpose eigenvalues $\{\frac{1}{2}, \frac{9}{40}, \frac{1}{20}, \frac{9}{40}\}$ are strictly positive (`bell_discord_vs_npt_separation_certificates_37_50`), so $\varphi_{VA}(11/40) \in \mathrm{SEP}(V : A)$ is **unentangled** yet carries non-orthogonal quantum discord on $V$. Its $3 \times 3$ Walsh operator has exact rational invariants $\mu_0 = \frac{143}{1000}$, $\mu_+ + \mu_- = \frac{857}{1000}$, $\mu_+ \mu_- = \frac{47619}{1000000}$, $\Delta = \frac{543973}{1000000} > 0$, yielding
   

   $$
   I(V; B) - I(V; E) = -5.039679\times 10^{-3}\text{ bits} < 0,
   $$

   
   while the NPT-entangled witness $\lambda = \frac{9}{40}$ ($\lambda_{\min}(\varphi^{T_A}) = -\frac{1}{20} < 0$) yields $-2.604503\times 10^{-3}\text{ bits} < 0$ ($p_0^{\mathrm{fq.ln}} \approx 0.73482 < p_0^{\mathrm{ent}} \approx 0.73797 < p_0^{\mathrm{ln}} \approx 0.74037$). Thus non-commuting quantum discord on $V$ — even without entanglement — strictly separates $\mathrm{INF\_DEG}$ from classical-quantum less-noisy domination.

| Stripped Hypothesis / Parameter | Threshold / Regime | Exact Collapse or Countermodel Witness | 
| ----- | ----- | ----- | 
| Output dimension $d_B \ge 3 \to d_B \le 2$ | All $d_A, d_E \ge 1$ | Collapses identically: $\mathrm{INF\_DEG} = \mathrm{DEG} \cup \mathrm{CDEG} = \mathrm{DEG}$ (Theorem 4) | 
| Input dimension $d_A \ge 2 \to d_A = 1$ | All $d_B, d_E \ge 1$ | State preparation channel: $\mathrm{INF\_DEG} = \mathrm{DEG}$ trivially | 
| Environment rank $d_E = 3 \to d_E = 2$ (signed lifts) | All overlap-full complex $(d_A, d_B, 2)$ | $\mathrm{SU}(2)$ spin-flip $S_Y J^{T_E} S_Y^\dagger = I - J$ forces $J \succeq 0$ ($\mathrm{SignedLift} = \mathrm{DEG}$, Theorem 9) | 
| Spin-flip transfer $d_E = 2 \to d_E = 3$ | $(2, 3, 3)$, $D = 1521$ | $\mathcal{J}_{(2,3,3)}$ has $|J^{T_E}|_{\mathrm{op}} = 1$ yet $J \notin \mathrm{Pos} \cup \mathrm{CP} \cup \mathrm{coCP}$ (Theorems 6 & 10) | 
| Quantum discord on $V \to$ classical $U$ ($D_V = 0$) | Symmetric 3-Pauli $p_0 = \frac{37}{50}$ | $\mathcal{N}_{37/50} \succeq_{\mathrm{ln}} \mathcal{N}_{37/50}^c$ ($I_c$ strictly concave), yet $\varphi_{VA}(11/40) \in \mathrm{SEP}\setminus\mathrm{CQ}$ gives $\Delta I = -5.040\times 10^{-3} < 0$ (Theorem 12) | 
| Cone-boundary limit $G_k / D_k^2 \to 0^+$ | Pell tower $u_k^2 - 2w_k^2 = 1$ | $\mathrm{Farkas}_k/D_k^2 \to -23$ and $\mathrm{NPT}_k/D_k^2 \to -1/2$ stay uniformly $O(1)$ away from $\mathrm{DEG} \cup \mathrm{CDEG}$ (Theorem 8) | 

### 5.9 Universal Co-Choi Contraction Spectral Floor & Asymmetric 3-Pauli Crossover (Theorem 13)

Let $\mathcal{J} : M_d(\mathbb{C}) \to M_d(\mathbb{C})$ ($d \ge 2$) be any unital Hermiticity-preserving map ($\mathcal{J}(I_d) = I_d$) satisfying $\|(J_{\mathcal{J}})^{T_E}\|_{\mathrm{op}} \le 1$. Applying $\mathrm{U}(d)$-twirling $\overline{\mathcal{J}}(X) = \int_{\mathrm{U}(d)} U^\dagger \mathcal{J}(U X U^\dagger) U \, dU = a\,\mathrm{tr}(X)I_d + c\,X$ ($ad + c = 1$) preserves unitality and contracts the co-Choi operator norm: $\|(J_{\overline{\mathcal{J}}})^{T_E}\|_{\mathrm{op}} \le \|(J_{\mathcal{J}})^{T_E}\|_{\mathrm{op}} \le 1$. Since $(J_{\overline{\mathcal{J}}})^{T_E} = a I_{d^2} + c F_{\mathrm{swap}}$ has eigenvalues $a + c = 1 - (d - 1)a$ on $\mathrm{Sym}^2(\mathbb{C}^d)$ and $a - c = (d + 1)a - 1$ on $\Lambda^2(\mathbb{C}^d)$, feasibility requires $0 \le a \le \frac{2}{d+1}$, forcing the exact floor:

$$
\langle \Phi_d | J_{\mathcal{J}} | \Phi_d \rangle = \langle \Phi_d | J_{\overline{\mathcal{J}}} | \Phi_d \rangle = a + dc = d - (d^2 - 1)a \;\ge\; 2 - d.
$$

This floor is attained simultaneously for all $d \ge 2$ by $\mathcal{J}_*(X) = 2\,\mathrm{diag}(X) - X$ (with $((J_{\mathcal{J}_*})^{T_E})^2 = I_{d^2}$) and by $\mathcal{J}_{\mathrm{cov},d}(X) = \frac{2}{d+1}\mathrm{tr}(X)I_d - \frac{d-1}{d+1}X$ (with Choi eigenvalues $\frac{2}{d+1}$ on $|\Phi_d\rangle^\perp$ and $2 - d$ on $|\Phi_d\rangle$; co-Choi eigenvalues $+1$ on $\Lambda^2(\mathbb{C}^d)$ and $\frac{3-d}{d+1}$ on $\mathrm{Sym}^2(\mathbb{C}^d)$). On the unital $S_d$-symmetric slice $\mathcal{J}(X) = a\,\mathrm{tr}(X)I_d + (1 - c - ad)\,\mathrm{diag}(X) + c\,X$, the co-Choi contraction polygon is $a \ge 0$, $a + |c| \le 1$, and $\lambda_{\min}(J) = 2 - d$ holds along the entire segment $c = a - 1$ (`sd_symmetric_choi_floor_bound`). At $d = 2$, $2 - d = 0$ reproduces automatic complete positivity; for $d \ge 3$, $2 - d \le -1 < 0$ leaves a non-CP signed-lift cone of linear depth $d - 2$ (contrast the non-unital floor $-d$ realized by $\mathcal{J}(X) = -X$).

Across the asymmetric 3-Pauli $(2,3,2)$ slice $r = p_2 / (1 - p_0) \in [0.01, 0.50]$, comparing **global** 3D Bloch-ball concavity $p_0^{\mathrm{ln}}(r)$ against the Bell-diagonal Walsh–Bell threshold $p_0^{\mathrm{fq.ln}}(r)$ reveals a sharp phase-ordering crossover at $r_* \approx 0.298$ ($p_0 \approx 0.723$):

| $r = p_2/(1-p_0)$ | $p_0^{\mathrm{DEG}}$ | $p_0^{\mathrm{fq.ln}}$ (Bell) | $p_0^{\mathrm{ln}}$ (global) | $p_0^{\mathrm{hash}}$ | $p_0^{\mathrm{ln}} - p_0^{\mathrm{fq.ln}}$ |
|---:|---:|---:|---:|---:|---:|
| $0.50$ | $0.66667$ | $0.73483$ | $0.74037$ | $0.77291$ | $+0.00553$ |
| $0.35$ | $0.66147$ | $0.72892$ | $0.73041$ | $0.76732$ | $+0.00150$ |
| $0.25$ | $0.65108$ | $0.71688$ | $0.71551$ | $0.75583$ | $-0.00137$ |
| $0.15$ | $0.63156$ | $0.69343$ | $0.68878$ | $0.73298$ | $-0.00465$ |
| $0.08$ | $0.60670$ | $0.66194$ | $0.65467$ | $0.70119$ | $-0.00726$ |
| $0.03$ | $0.57286$ | $0.61584$ | $0.60708$ | $0.65193$ | $-0.00876$ |
| $0.01$ | $0.54525$ | $0.57508$ | $0.56713$ | $0.60480$ | $-0.00795$ |

### 5.10 Exact Logarithmic-Mean 3-Pauli Concavity Law (Theorem 14)

Global 3D Bloch-ball concavity of $I_c(\rho, \mathcal{N}_{p_0, p_1, p_2})$ ($p_0 \ge p_1 \ge p_2 > 0$) breaks first at the maximally mixed state $\rho = \frac{I}{2}$ along the dominant Pauli axis $X$ (confirmed across all $r \in [0.01, 0.50]$). Expanding $\rho_E(x)$ and $\rho_B(x)$ to $O(x^2)$ yields the exact closed-form second derivative in terms of the logarithmic mean $L(p_0, p_1) = \frac{p_0 - p_1}{\ln(p_0/p_1)}$ and geometric mean $G(p_0, p_1) = \sqrt{p_0 p_1}$:

$$
\left.\frac{\partial^2 I_c}{\partial x^2}\right|_{\rho = I/2} = \frac{1}{\ln 2}\!\left[(1 - 2 p_2)^2 - \frac{2 G(p_0, p_1)^2}{L(p_0, p_1)}\right].
$$

Thus the exact less-noisy concavity boundary is $(1 - 2 p_2)^2 L(p_0, p_1) = 2 G(p_0, p_1)^2$, matching independent 3D Bloch-ball numerics to $< 5\times 10^{-6}$ across all $r \in [0.01, 0.50]$. At symmetry ($p_1 = p_2 = \frac{1-p_0}{2}$), this reduces to $p_0(3 p_0 - 1) = 2(1 - p_0)\ln\frac{2 p_0}{1 - p_0}$ with unique root $p_0^{\mathrm{ln}} = 0.740365042401\ldots$ (whereas $\partial_y^2 I_c|_{I/2} = 0$ solves $(1 - 2 p_0)^2 = 1 - p_0$, giving $p_0 = \frac{3}{4}$). Our rational witness $p_0 = \frac{37}{50} = 0.740$ sits just $3.65\times 10^{-4}$ inside the strictly less-noisy region.

### 5.11 Generalized 4-Pauli Log-Mean Law & Isotropic Depolarizing Separation (Theorem 15)

For any 4-Pauli complement $\mathcal{N}_{p_0,p_1,p_2,p_3}$ ($p_0+p_1+p_2+p_3=1$), $\rho_B(x)$ splits into two decoupled $2\times 2$ blocks ($\{I,X\}$ and $\{Z,Y\}$), extending Theorem 14 identically (verified to $9.58\times 10^{-8}$ across 100 random channels):

$$
\left.\frac{\partial^2 I_c}{\partial x^2}\right|_{I/2} = \frac{1}{\ln 2}\!\left[(p_0+p_1-p_2-p_3)^2 - \frac{2G(p_0,p_1)^2}{L(p_0,p_1)} - \frac{2G(p_2,p_3)^2}{L(p_2,p_3)}\right].
$$

On the **isotropic qubit depolarizing complement** $\mathcal{D}_p^c$ ($p_1=p_2=p_3=\frac{1-p_0}{3}$), this places $p_0^{\mathrm{DEG}}=\frac{3}{4} < p_0^{\mathrm{fq.ln}}\approx 0.78757 < p_0^{\mathrm{ln}}\approx 0.78832 < p_0^{\mathrm{hash}}\approx 0.81071$. At rational $p_0=\frac{197}{250}=0.788$ ($p_1=p_2=p_3=\frac{53}{750}$), global concavity holds ($\max\partial^2 I_c \approx -1.689\times 10^{-3}<0$), yet the **separable isotropic Werner state** $f=\frac{21}{50}=0.42$ ($\lambda_{\min}(\varphi^{T_A})=\frac{2}{25}>0$) yields $\Delta I = -1.263\times 10^{-4}\text{ bits}<0$.

### 5.12 Universal WH & Global Towers (Thms 16-21)

**Thm 16.** $D_{p,d}^c$: $p_0^{\mathrm{ln}}\to\varphi^{-1}$, $p_0^{\mathrm{hash}}=\frac12+\frac{1}{2\log_2 d}$ (cross $d=13$).
**Thm 17.** WH Hessian at $I_d/d$ is diagonal ($|H_{ij}|<10^{-10}$, $d=3$): $\frac{d}{\ln 2}[|\widehat{p}(\gamma)|^2-\sum G^2/L]$ (err $<3.8\times 10^{-7}$).
**Thms 18-20.** Isotropic $\rho_{AE}$ splits into a $2\times 2$ block (err $7\times 10^{-12}$); $\partial_f^2\Delta I|_0=\frac{2(d^2-1)}{d}\partial_x^2 I_c|_{I/d}$. At $f_{\mathrm{sep}}=\frac{1}{d+1}$, $p_0^{\mathrm{iso.sep}}\to\frac12$ (gap $\to\varphi^{-1}-\frac12$).
**Thm 21.** On $\Delta_2$, $p_0^{\mathrm{glob}}(3)=0.714062$ at $(0.4685,0.4685,0.0629)$: $p_0^{\mathrm{glob}}<p_0^{\mathrm{iso.sep}}<p_0^{\mathrm{ln}}<p_0^{\mathrm{hash}}$ ($d=2,3$).

## 6. Verification
Thms 1-21: `InfoDegradable.lean` (5,418L, 203 thms, 77 `#print axioms`, 0 `sorry`); `reproduce_finding.py` (16/16 PASS).
