# Volume 02 — Complete Mathematical Compendium: Definitions, Theorems 1–24, Full Proofs, Counterexamples & Conjectures

### 1. Exact Operational Definitions & Conventions (`arXiv:2306.12416v3`, Sections 2, 4, 5, 6)

Let $\mathcal{N} : \mathcal{L}(A) \to \mathcal{L}(B)$ be a finite-dimensional completely positive trace-preserving (CPTP) linear map with Stinespring dilation $U_{\mathcal{N}} : A \hookrightarrow B \otimes E$ ($\mathcal{N}(\rho) = \operatorname{Tr}_E(U_{\mathcal{N}}\rho U_{\mathcal{N}}^\dagger)$, complementary channel $\mathcal{N}^c(\rho) = \operatorname{Tr}_B(U_{\mathcal{N}}\rho U_{\mathcal{N}}^\dagger)$).

1. **Support Rank & Trace Distance (Section 2):** $|\omega| := |\operatorname{supp}\omega| = \operatorname{rank}(\omega)$, and $T(\rho, \sigma) := \frac{1}{2}\|\rho - \sigma\|_1 = \max_{0 \le P \le \mathbb{I}} \operatorname{Tr}(P(\rho - \sigma))$.
2. **Asymptotic Quantum Channel Resolvability Rate $R(\mathcal{N})$ (Definition 27, p. 14):** Rate $R \ge 0$ is $(n, \epsilon)$-achievable for $\sigma^{A^n} \in \mathcal{D}(A^{\otimes n})$ if $\exists \hat{\sigma}^{A^n} \in \mathcal{D}(A^{\otimes n})$ such that
   $$|\hat{\sigma}^{A^n}| \le 2^{n R} \quad (\text{at } R = 0,\ |\hat{\sigma}^{A^n}| \le 1 \implies \text{rank-}1\text{ pure state}) \qquad \text{and} \qquad \frac{1}{2}\big\|\mathcal{N}^{\otimes n}(\hat{\sigma}^{A^n}) - \mathcal{N}^{\otimes n}(\sigma^{A^n})\big\|_1 \le \epsilon.$$
   Setting $R_\epsilon^0(\mathcal{N}^{\otimes n}, \sigma^{A^n}) := \inf\{R \ge 0 : (n, \epsilon)\text{-achievable}\}$,
   $$R(\mathcal{N}) := \sup_{\epsilon > 0} \limsup_{n \to \infty} \sup_{\sigma^{A^n} \in \mathcal{D}(A^{\otimes n})} R_\epsilon^0(\mathcal{N}^{\otimes n}, \sigma^{A^n}).$$
3. **Quantum Capacity $Q(\mathcal{N})$ & Strong Converse Capacity $\widehat{Q}(\mathcal{N})$ (Definitions 28–30, pp. 14–15):** An $(n, \Theta, \epsilon)$ quantum transmission code consists of CPTP maps $E : \mathcal{L}(C) \to \mathcal{L}(A^{\otimes n})$ and $D : \mathcal{L}(B^{\otimes n}) \to \mathcal{L}(C)$ ($\dim C = \Theta$) satisfying worst-case purified entanglement error $\sup_{|\Phi\rangle \in C \otimes C_R} P\big(|\Phi\rangle\langle\Phi|,\, (\mathrm{id}_{C_R} \otimes (D \circ \mathcal{N}^{\otimes n} \circ E))(|\Phi\rangle\langle\Phi|)\big) \le \epsilon$, where $P(\psi, \omega) = \sqrt{1 - \langle\psi|\omega|\psi\rangle}$. Then $Q(\mathcal{N}) := \inf_{\epsilon \in (0,1)} \liminf_{n\to\infty} \frac{1}{n}\log_2 \Theta_{\max}(n, \epsilon)$ and $\widehat{Q}(\mathcal{N}) := \sup_{\epsilon \in (0,1)} \limsup_{n\to\infty} \frac{1}{n}\log_2 \Theta_{\max}(n, \epsilon)$, with $R(\mathcal{N}) \le \widehat{Q}(\mathcal{N}) = Q(\mathcal{N})$ universally (Corollary 32; `arXiv:2609.11771`).
4. **Worst-Source Petz Lossy Quantum Source Coding Rate $R_{\mathrm{RD}}(\mathcal{N}_W)$ (Section 4, Lemma 24 & Theorem 25):** Given reverse CPTP channel $W : \hat{A} \to A$ and Petz-type forward reference map $\mathcal{N}_W$, $R_{\mathrm{RD}}(\mathcal{N}_W)$ is the worst-source entanglement-fidelity compression rate over arbitrary CPTP encoders/decoders, while $R_{\mathrm{RD}}^{\mathrm{iso}}(\mathcal{N}_W)$ restricts decoders to isometric embeddings of $W^{\otimes n}$.
5. **General & Simultaneous Classical Identification Capacities $C_{\mathrm{ID}}(\mathcal{N}), C_{\mathrm{ID}}^{\mathrm{sim}}(\mathcal{N})$ (Section 6, Definitions 36–37, pp. 17–18):** An $(n, M, \lambda_1, \lambda_2)$ ID code $\{(\rho_i, D_i)\}_{i=1}^M$ ($\lambda_1 + \lambda_2 < 1$, $0 \le D_i \le \mathbb{I}_{B^{\otimes n}}$) satisfies $\operatorname{Tr}(\mathcal{N}^{\otimes n}(\rho_i)D_i) \ge 1 - \lambda_1$ and $\operatorname{Tr}(\mathcal{N}^{\otimes n}(\rho_i)D_j) \le \lambda_2$ ($i \neq j$), with $C_{\mathrm{ID}}(\mathcal{N}) := \inf_{\lambda \in (0,1/2)} \liminf_{n\to\infty} \frac{1}{n}\log_2\log_2 N_{\mathrm{ID}}(n, \lambda, \lambda \mid \mathcal{N})$. Simultaneous ID restricts $\{D_i\}$ to coarse-grainings $D_i = \sum_{y \in \mathcal{Y}_i} M_y$ of a single common POVM $\{M_y\}$.

## 2. Unabridged Derivation Highlights for Load-Bearing Proofs

### A. Why Both Non-Unital Partial Trace and Equal-Dimension Bistochastic Channels Refute Conjecture 33 (Theorem 1)
1. **Trace-Distance Isometry Reduction**: Define $\mathcal{J}_k : \mathcal{L}(\mathbb{C}^d) 	o \mathcal{L}(\mathbb{C}^d \otimes \mathbb{C}^k)$ by $\mathcal{J}_k(	au) = 	au \otimes rac{\mathbb{I}_k}{k}$. Since $\|	au \otimes rac{\mathbb{I}_k}{k}\|_1 = \|	au\|_1 \cdot \|rac{\mathbb{I}_k}{k}\|_1 = \|	au\|_1$, $\mathcal{J}_k^{\otimes n}$ is an exact trace-norm isometry and $\operatorname{Tr}_{E^n} \circ \mathcal{J}_k^{\otimes n} = \mathrm{id}_{B^n}$. Hence $\mathcal{U}_{\mathrm{depol},d,k} = \mathcal{J}_k \circ \mathcal{N}_{d,k}$ has the **exact same** $(n, \epsilon)$ achievable rank set on every input $\sigma^{A^n}$ and the **exact same** $(n, \Theta, \epsilon)$ quantum code existence predicate as $\mathcal{N}_{d,k}$.
2. **Isometric-Sector Strong Converse (`code_bound_of_isometric_sector`)**: Whenever a channel's Kraus operators factor as $K_s = \iota_s \pi_s$ through $\mathbb{C}^d$ with $\iota_s^\dagger \iota_s = \mathbb{I}_d$ (here $\mathcal{N}_{d,k}(ho) = \sum_{s=0}^{k-1}(\mathbb{I}_d \otimes \langle s|)ho(\mathbb{I}_d \otimes |sangle)$ has $\iota_s = \mathbb{I}_d$), every $(n, \Theta, \epsilon)$ quantum transmission code $(E, D)$ with decoder Kraus operators $\sum_{j=1}^r L_j^\dagger L_j = \mathbb{I}_{d^n}$ satisfies
   $$1 - \epsilon^2 \le \langle\Phi_\Theta|(\mathrm{id}_{C_R} \otimes D)(\omega)|\Phi_\Thetaangle \le \sum_{j=1}^r \operatorname{Tr}(\omega)\,\|(\mathbb{I}_{C_R} \otimes L_j^\dagger)|\Phi_\Thetaangle\|_2^2 = rac{1}{\Theta}\operatorname{Tr}(\mathbb{I}_{d^n}) = rac{d^n}{\Theta},$$
   proving $\widehat{Q} \le \log_2 d$ directly without invoking external strong-converse machinery, while $E_n(	au) = 	au \otimes |0angle\langle 0|^{\otimes n}$ achieves $\epsilon_n = 0$ at $\Theta_n = d^n$.
3. **Zero-Error Euclidean Block Purification (`exists_low_rank_preimage_partialTrace`)**: Spectral-decomposing $ho = \operatorname{Tr}_{E^n}(\sigma^{A^n}) = \sum_{a=0}^{d^n-1} \lambda_a |u_aangle\langle u_a|$ and grouping indices $a = m k^n + s$ ($0 \le m < M_n := \lceil (d/k)^n ceil$, $0 \le s < k^n$) into $M_n$ pure states $|\psi_mangle = \sum_s \sqrt{\lambda_{m k^n + s}} |u_{m k^n + s}angle_B \otimes |sangle_E$ produces $\hat{\sigma}^{A^n} = \sum_{m=0}^{M_n-1} |\psi_mangle\langle\psi_m|$ with $\operatorname{rank}(\hat{\sigma}^{A^n}) \le \lceil (d/k)^n ceil$ and $\operatorname{Tr}_{E^n}(\hat{\sigma}^{A^n}) = ho$ ($\epsilon = 0$). Conversely, $\operatorname{rank}(\operatorname{Tr}_{E^n}(\hat{\sigma})) \le r k^n$ tested against the kernel projector of $\operatorname{Tr}_{E^n}(\hat{\sigma})$ on $rac{\mathbb{I}_{d^n}}{d^n}$ forces $\epsilon \ge 1 - rac{r k^n}{d^n}$.

### B. Low-Rank Cholesky-Grid Packing & Haagerup–GNS Standard-Form Duality (Theorems 6, 12, 16)
1. **Cholesky-Frobenius Lipschitz Inequality (`card_low_rank_separated_le`)**: For any rank-$\le r$ states $\sigma_i = W_i W_i^\dagger$ ($W_i \in \mathbb{C}^{D 	imes r}$, $\|W_i\|_F^2 = 1$) and Helstrom projector $P$ attaining $T(\sigma_i, \sigma_j) = \operatorname{Tr}(P(\sigma_i - \sigma_j))$, writing $\sigma_i - \sigma_j = (W_i - W_j)W_i^\dagger + W_j(W_i - W_j)^\dagger$ and applying Cauchy–Schwarz gives
   $$T(\sigma_i, \sigma_j) \le \|P(W_i - W_j)\|_F \|W_i\|_F + \|P W_j\|_F \|W_i - W_j\|_F \le 2\|W_i - W_j\|_F \implies \|W_i - W_j\|_F \ge rac{T(\sigma_i, \sigma_j)}{2}.$$
   Since every real/imaginary entry of $W_i$ lies in $[-1, 1]$, an $\ell_\infty$-cube grid of side $2/L$ with $L = \lfloor 32 D r / \delta^2 floor + 1$ has $\ell_2$-diameter $\sqrt{2Dr \cdot (2/L)^2} < \delta/2$, injecting $M$ $\delta$-separated states into $(L+1)^{2Dr}$ cells and proving $\limsup rac{1}{n}\log_2\log_2 N_{\mathrm{ID}} \le \log_2|A| + R(\mathcal{N})$.
2. **Haagerup–GNS Collapse**: For $\mathcal{E}_{\mathcal{A}}$ onto $\mathcal{A} \cong igoplus_{s=1}^S (M_{d_s}(\mathbb{C}) \otimes \mathbb{I}_{m_s})$, replacing gauge dimension $m_s$ by $d_s$ leaves the image $C^*$-algebra $\mathcal{A}$ channel-equivalent in 1 shot via trace-and-prepare maps $\mathcal{C} : igoplus (\mathbb{C}^{d_s}\otimes\mathbb{C}^{m_s}) \leftrightarrow igoplus (\mathbb{C}^{d_s}\otimes\mathbb{C}^{d_s}) : \mathcal{D}$, so $C_{\mathrm{ID}}(\mathcal{E}_{\mathcal{A}}) = C_{\mathrm{ID}}(\mathcal{E}_{\mathrm{GNS}})$. On $\mathcal{H}_{\mathrm{GNS}}$, $|\mathcal{H}_{\mathrm{GNS}}| = \sum_{s=1}^S d_s^2$ and $\max_s [\log_2(d_s / d_s)]_+ = 0 = R(\mathcal{E}_{\mathrm{GNS}})$, so Theorem 6 immediately yields the exact upper bound $C_{\mathrm{ID}}(\mathcal{E}_{\mathcal{A}}) \le \log_2(\sum_{s=1}^S d_s^2)$, matched by multi-sector Grassmannian Weingarten concentration!

### C. Unconditional Quantum Han–Verdú Smooth-Entropy Saddle-Point Squeeze (Theorem 22.1)
Define on $n$ copies:
$$f_n(\epsilon) := \sup_{ho^{B^n} \in \operatorname{Im}(\mathcal{N}^{\otimes n})} R_\epsilon^0(\mathcal{N}^{\otimes n}, ho^{B^n}), \qquad g_n(\epsilon) := \sup_{ho^{B^n} \in \operatorname{Im}(\mathcal{N}^{\otimes n})} \inf_{	au^{A^n} \in \mathcal{S}_\epsilon(ho^{B^n}, \mathcal{N}^{\otimes n})} rac{1}{n}ig[-H_{\min}^{\epsilon/16}(A_R^n | B^n)_{
u(	au)}ig]_+.$$
- **One-Shot Converse ($g_n(\epsilon) \le f_n(\epsilon)$)**: Any $\hat{\sigma}^{A^n}$ achieving $rac{1}{2}\|\mathcal{N}^{\otimes n}(\hat{\sigma}^{A^n}) - ho^{B^n}\|_1 \le \epsilon$ belongs to $\mathcal{S}_\epsilon(ho^{B^n}, \mathcal{N}^{\otimes n})$ and satisfies $\log_2|\hat{\sigma}^{A^n}| = \log_2 \dim A_R^n \ge -H_{\min}^0(A_R^n | B^n)_{
u(\hat{\sigma})} \ge -H_{\min}^{\epsilon/16}(A_R^n | B^n)_{
u(\hat{\sigma})}$ (since enlarging the smoothing ball from $0$ to $\epsilon/16$ only increases $H_{\min}^\delta$, decreasing $-H_{\min}^\delta$).
- **One-Shot Soft-Covering Achievability ($f_n(rac{17}{16}\epsilon) \le g_n(rac{\epsilon}{2}) + o_n(1)$)**: For any $ho^{B^n}$ and near-optimal $	au^{A^n} \in \mathcal{S}_{\epsilon/2}(ho^{B^n}, \mathcal{N}^{\otimes n})$, applying Theorem 14 Eq. (1) of `arXiv:2306.12416v3` to $	au^{A^n}$ with $\delta = \eta = rac{\epsilon}{32}$ produces $\hat{\sigma}^{A^n}$ of log-rank $\le [-H_{\min}^{\epsilon/32}(A_R^n|B^n)_{
u(	au)}]_+ + O(\log(1/\epsilon))$ within trace distance $16\delta + 2\eta = rac{9}{16}\epsilon$ of $\mathcal{N}^{\otimes n}(	au^{A^n})$, hence within $rac{\epsilon}{2} + rac{9}{16}\epsilon = rac{17}{16}\epsilon$ of $ho^{B^n}$!
- **$\epsilon$-Halving Monotone Squeeze**: Since both $\limsup_n f_n(\epsilon)$ and $\limsup_n g_n(\epsilon)$ are non-increasing as $\epsilon 	o \infty$ (hence non-decreasing as $\epsilon \downarrow 0$), $\limsup_n g_n(rac{17}{16}\epsilon) \le \limsup_n f_n(rac{17}{16}\epsilon) \le \limsup_n g_n(rac{\epsilon}{2})$ forces $\lim_{\epsilon \downarrow 0} \limsup_n f_n(\epsilon) = \lim_{\epsilon \downarrow 0} \limsup_n g_n(\epsilon)$ identically, and Tomamichel duality $-H_{\min}^\delta(A_R^n|B^n)_{
u(	au)} = H_{\max}^\delta(A_R^n|E^n)_{\Psi_	au}$ yields the dual max-entropy form!

### D. Universal Composite-Modulus $\mathbb{Z}_D$ Pontryagin–Weyl Subsystem Conservation & Deligne's $\mathbb{Q}(h)$ Identity (Theorems 23 & 24)
- **Composite $\mathbb{Z}_D$ Weyl Conservation**: For any $D \ge 2$ and subgroup $H \le (\mathbb{Z}/D\mathbb{Z})^{2n}$, the alternating bicharacter $\chi_u(v) = \exp(rac{2\pi i}{D}\Omega(u, v))$ identifies $H^\perp = \ker(\mathbb{Z}_D^{2n} 	o \widehat{H})$, so Pontryagin duality for finite abelian groups gives $|H| \cdot |H^\perp| = D^{2n}$ even when $D$ has mixed prime-power torsion! The induced form $ar{\Omega}$ on $H / Z_H$ ($Z_H = H \cap H^\perp$) is non-degenerate, forcing $|H| / |Z_H| = m_{\mathrm{gauge}}^2$ and $|H^\perp| / |Z_H| = d_{\mathrm{log}}^2$, whence
  $$2^Q \cdot 2^{C_{\mathrm{ID}}^{\mathrm{sim}}} = d_{\mathrm{log}} \cdot (|Z_H| d_{\mathrm{log}}) = |Z_H| d_{\mathrm{log}}^2 = |H^\perp| = rac{D^{2n}}{|H|} = 2^{C_{\mathrm{ID}}} = 2^{C_{\mathrm{EA}}}.$$
- **Deligne's Rational $h^ee$ Identity**: Clearing denominators $(h+6)^2(h+12)$ in $1 + d_{\mathfrak{g}}(h) + d_{Y_2}(h) + d_{Y_2'}(h) + d_{X_2}(h) - d_{\mathfrak{g}}(h)^2$ reduces both sides to the exact quartic polynomial $4(5h-6)^2(h+1)^2(h+12) = (100h^4 + 40h^3 - 336h^2 + 144)(h+12)$? Let us state the exact cleared identity verified symbolically in Suite 21 and Lean 4.36.0:
  $$(h+6)^2(h+12)ig(1 + d_{\mathfrak{g}}(h) + d_{Y_2}(h) + d_{Y_2'}(h) + d_{X_2}(h)ig) = 4(5h - 6)^2(h + 1)^2(h + 12) = (h+6)^2(h+12)\, d_{\mathfrak{g}}(h)^2 \qquad orall h 
eq -6, -12.$$

## 3. Master Catalog of Theorems 1–24

### Theorem 1 — Exact Resolvability Rate vs. Quantum Capacity of Partial-Trace & Bistochastic Depolarizing Channels (Refutation of Conjecture 33)

- **Discovery Wave & Obelisk Stage**: Wave 1 (Obelisk Stage(s) 1, 2) | **Category**: *Refutation / Exact Closed Form*
- **Formal Statement**:
  $$Q(\mathcal{N}_{d,k}) = \widehat{Q}(\mathcal{N}_{d,k}) = Q(\mathcal{U}_{\mathrm{depol},d,k}) = \widehat{Q}(\mathcal{U}_{\mathrm{depol},d,k}) = \log_2 d,\quad R(\mathcal{N}_{d,k}) = R(\mathcal{U}_{\mathrm{depol},d,k}) = I_{\mathrm{cov}}^{(1)} = I_{\mathrm{cov}}^\infty = [\log_2(d/k)]_+.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Euclidean block-purification splits d^n eigenvectors across k^n orthogonal ancilla states at exact zero error (eps=0) with rank ceil((d/k)^n); Helstrom testing on kernel projector I_{d^n} - Pi gives eps >= 1 - r k^n / d^n; isometric-sector Kraus factorization gives 1 - eps^2 <= d^n / Theta.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityVsCapacity.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityVsCapacity.lean) (`refutation_conjecture33_partialTrace, refutation_equality_bistochasticDepol, strict_positive_gap_bistochasticDepol, resolvabilityRate_partialTraceChannel, capacities_eq_logb_of_retract_and_sector`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `1` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig01_fibre_saddle_vs_unconstrained_max.svg`](visualizations/fig01_fibre_saddle_vs_unconstrained_max.svg), [`fig10_session_bar_charts_panel_1_to_5.svg`](visualizations/fig10_session_bar_charts_panel_1_to_5.svg)

### Theorem 2 — Universal Multi-Letter Fibre-Minimized Coherent Information Lower Bound

- **Discovery Wave & Obelisk Stage**: Wave 1 (Obelisk Stage(s) 3) | **Category**: *Universal Sandwich Inequality*
- **Formal Statement**:
  $$I_{\mathrm{cov}}^\infty(\mathcal{N}) := \sup_{k \ge 1} \frac{1}{k} \max_{\rho^{B^k} \in \mathrm{Im}(\mathcal{N}^{\otimes k})} \min_{\omega^{A^k} \in \mathcal{S}(\rho^{B^k}, \mathcal{N}^{\otimes k})} [I_c(\omega^{A^k}, \mathcal{N}^{\otimes k})]_+ \le R(\mathcal{N}) \le \widehat{Q}(\mathcal{N}) = Q(\mathcal{N}).$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Araki-Lieb triangle inequality + environment entropy subadditivity + Fannes-Audenaert continuity + concavity of S o (N^{otimes k})^c on Cesaro average bar{sigma}^A + compactness of D(A^k).
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityVsCapacity.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityVsCapacity.lean) (`traceDist_cptp_le, resolvabilityRate_nonneg`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `2, 3` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig01_fibre_saddle_vs_unconstrained_max.svg`](visualizations/fig01_fibre_saddle_vs_unconstrained_max.svg), [`fig07_han_verdu_smooth_saddle_and_four_classes.svg`](visualizations/fig07_han_verdu_smooth_saddle_and_four_classes.svg)

### Theorem 3 — Corollary 3 — Three Broad Structural Equality Classes (R(N) = Q(N) = Q_hat(N))

- **Discovery Wave & Obelisk Stage**: Wave 1 (Obelisk Stage(s) 3) | **Category**: *Positive Structural Equality (Classes I, II, III)*
- **Formal Statement**:
  $$R(\mathcal{N}) = Q(\mathcal{N}) = \widehat{Q}(\mathcal{N}) \text{ whenever } \mathcal{N} \text{ is (I) linearly injective } (\ker\mathcal{N}=\{0\}),\text{ (II) degradable } (\mathcal{N}^c = \mathcal{T}\circ\mathcal{N}),\text{ or (III) PPT entanglement-binding } (J_{\mathcal{N}}^{T_B} \ge 0).$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Class I has singleton preimage fibres; Class II has fibre-constant coherent information S(rho) - S(T(rho)); Class III satisfies Horodecki reduction H_min(A_R|B^n) >= 0 so 1-shot soft covering uses constant O(1/eps^2) rank.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityVsCapacity.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityVsCapacity.lean) (`injective_preimage_unique, degradable_coherentInfo_constant_on_fibres, equality_bistochasticDeph, equality_completeDephasing, equality_isometricChannel`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `2, 4` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig07_han_verdu_smooth_saddle_and_four_classes.svg`](visualizations/fig07_han_verdu_smooth_saddle_and_four_classes.svg)

### Theorem 4 — Single-Letter Vanishing vs. Multi-Letter Parity Rigidity on Qutrit-to-Qubit Channel M_{3->2}

- **Discovery Wave & Obelisk Stage**: Wave 1 (Obelisk Stage(s) 4) | **Category**: *Multi-Letter Superadditivity of I_cov^(1)*
- **Formal Statement**:
  $$I_{\mathrm{cov}}^{(1)}(\mathcal{M}_{3\to 2}) = 0 < 1 = \sup_{k \ge 2}\frac{k-1}{k} \le I_{\mathrm{cov}}^\infty(\mathcal{M}_{3\to 2}) = R(\mathcal{M}_{3\to 2}) = Q(\mathcal{M}_{3\to 2}) = 1.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  At k=1, pure superposition sqrt(2*lambda-1)|u_0> + sqrt(2-2*lambda)|2> covers every qubit state; at k>=2, every computational basis state containing symbol |2> leaks weight >= 1/2 onto odd qubit parity P_odd, locking S(rho_even^(k)) to unique rank-2^{k-1} embedded state.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityVsCapacity.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityVsCapacity.lean) (`m32_single_copy_pure_preimage, m32_two_copy_even_parity_unique`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `3` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig02_m32_parity_rigidity_and_superactivation.svg`](visualizations/fig02_m32_parity_rigidity_and_superactivation.svg)

### Theorem 5 — Tensor-Product Superactivation of Quantum Channel Resolvability R(N)

- **Discovery Wave & Obelisk Stage**: Wave 1 (Obelisk Stage(s) 4) | **Category**: *Non-Additivity / Superactivation (Tensor Product)*
- **Formal Statement**:
  $$R(\mathcal{N}_{H,10^{-4}}^{(4)}) = 0,\quad R(\mathcal{E}_{1/2}^{(4)}) = 0,\quad R(\mathcal{N}_{H,10^{-4}}^{(4)} \otimes \mathcal{E}_{1/2}^{(4)}) = Q(\mathcal{N}_1 \otimes \mathcal{N}_2) \ge 0.010348 > 0.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Depolarizing perturbation 10^{-4} D_{0.9}^{(4)} makes Horodecki 4D pbit channel strictly PPT (lambda_min = +3.125e-6 > 0 => Class III R=0) and full Liouville rank 16/16; paired with rank-16/16 symmetric 4D erasure E_{1/2}^{(4)} (Class II antidegradable R=Q=0), tensor product has Liouville rank 256/256 (Class I injective => R = Q >= I_c = 0.010348).
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityFoundationalBridges.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityFoundationalBridges.lean) (`injective_preimage_unique`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `4` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig02_m32_parity_rigidity_and_superactivation.svg`](visualizations/fig02_m32_parity_rigidity_and_superactivation.svg)

### Theorem 6 — Universal Resolvability Strong-Converse Bound on Classical Identification Capacity (Sharpening Theorem 40 & Unifying Corollary 39)

- **Discovery Wave & Obelisk Stage**: Wave 1 (Obelisk Stage(s) 5) | **Category**: *Operational Strong-Converse Sharpening*
- **Formal Statement**:
  $$C_{\mathrm{ID}}(\mathcal{N}) \le \limsup_{n\to\infty}\frac{1}{n}\log_2\log_2 N_{\mathrm{ID}}(n,\lambda_1,\lambda_2\mid\mathcal{N}) \le \log_2|A| + R(\mathcal{N}) \le \log_2|A| + \widehat{Q}(\mathcal{N}).$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Low-rank Cholesky-Frobenius Lipschitz bound (1/2||sigma_i - sigma_j||_1)^2 <= 4||W_i - W_j||_F^2 packs delta-separated rank-r states on C^D into (floor(32 D r / delta^2)+2)^{2Dr} l_infty-grid boxes; separates matched 4D bistochastic channels U_{depol,2,2} (C_ID=2) vs U_{deph,2,2} (C_ID=3 via Weingarten Grassmannian codes).
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityVsCapacity.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityVsCapacity.lean) (`card_low_rank_separated_le, idCode_card_le_of_worstCaseR0_lt, idCode_strongConverse_limsup_le, classicalIDCapacity_le_logb_card_add_resolvabilityRate, classicalIDCapacity_partialTrace_and_bistochasticDepol_eq_id, strict_sharpening_over_theorem40`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `5` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig10_session_bar_charts_panel_1_to_5.svg`](visualizations/fig10_session_bar_charts_panel_1_to_5.svg)

### Theorem 7 — Asymmetric Data Processing, Monoidal Non-Functoriality & Equal-Dimension 4D Indivisible-Memory Revival

- **Discovery Wave & Obelisk Stage**: Wave 2 (Obelisk Stage(s) 6) | **Category**: *Categorical / Monoidal Irreducibility*
- **Formal Statement**:
  $$R(\Phi \circ \Psi) \le R(\Psi)\text{ universally, whereas } R(\Phi \circ \Psi_1) = 0 < 1 = R(\Phi \circ \Psi_2)\text{ on }\mathbb{C}^4\text{ for equal-invariant components }(1,1,1,0,1,1).$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Pre-processing Psi_2(sigma) = M_{4->2}(sigma) x |0><0|_E severs entangled Bell-kernel escapes of Phi = U_{depol,2,2}: all 14 non-{0,1}^2 two-copy basis vectors leak weight 1/2 onto odd B_1 B_2-parity, reviving R = 1.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityFoundationalBridges.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityFoundationalBridges.lean) (`resolvability_left_postprocessing_le, four_dim_monoidal_revival_separation`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `8` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig03_serial_super_bottleneck_and_monoidal_revival.svg`](visualizations/fig03_serial_super_bottleneck_and_monoidal_revival.svg)

### Theorem 8 — Artin-Wedderburn / Fusion-Category Conditional Expectation Master Formula

- **Discovery Wave & Obelisk Stage**: Wave 2 (Obelisk Stage(s) 7) | **Category**: *Algebraic Master Formula*
- **Formal Statement**:
  $$C(\mathcal{E}_{\mathcal{A}}) = \log_2\!\Big(\sum_{s=1}^S d_s\Big),\quad Q(\mathcal{E}_{\mathcal{A}}) = \widehat{Q}(\mathcal{E}_{\mathcal{A}}) = \max_s \log_2 d_s,\quad R(\mathcal{E}_{\mathcal{A}}) = \max_s [\log_2 d_s - \log_2 m_s]_+.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Decoherence across superselection sectors s_1 != s_2 allows coherent superposition of sector Cholesky vectors |Psi_j> = sum_s |psi_{s,j}> with zero cross-term interference, compressing rank from sum_s ceil(d_s/m_s) down to max_s ceil(d_s/m_s) at eps = 0.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityFoundationalBridges.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityFoundationalBridges.lean) (`wedderburn_coherent_stacking_rank_le, wedderburn_resolvability_and_capacity`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `6` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig04_six_capacity_wedderburn_lp_hexagon.svg`](visualizations/fig04_six_capacity_wedderburn_lp_hexagon.svg)

### Theorem 9 — Universal All-N Catalan-Schur-Weyl SU(2) Sector Crossover & Fibonacci Anyon Reflection Phase

- **Discovery Wave & Obelisk Stage**: Wave 2 (Obelisk Stage(s) 8) | **Category**: *Gauge Symmetry & Topological Crossover Law*
- **Formal Statement**:
  $$\text{For }N=2t\ge 4,\ R(\mathcal{T}_{\mathrm{SU}(2),2t}) = \log_2 C_t\ (j=0) < \max_{j\ge 1}\log_2 d_j = Q(\mathcal{T}_{\mathrm{SU}(2),2t}),\quad \mathrm{argmax}_j R \cap \mathrm{argmax}_j Q = \emptyset.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Hook-Weyl absorption (t+j+1)d_j = (2j+1)C(2t,t-j) cancels m_j = 2j+1 so d_j/m_j peaks uniquely at j=0, while (t+2)d_1 = 3t d_0 forces Q onto j>=1 for all t>=2 (and odd N>=9 after exact N=7 tie 14=14). Fibonacci cuts give R=0 < log2 F_{N-k}=Q for all N <= 2k.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityFoundationalBridges.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityFoundationalBridges.lean) (`su2_even_hook_weyl_singlet_dominance, su2_even_permanent_sector_crossover, su2_odd_N7_tie_and_crossover, fibonacci_reflection_phase_vanishing`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `7` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig05_sud_catalan_and_brauer_o4_sp4_split.svg`](visualizations/fig05_sud_catalan_and_brauer_o4_sp4_split.svg), [`fig06_topological_fusion_trichotomy_ising_fib_haagerup.svg`](visualizations/fig06_topological_fusion_trichotomy_ising_fib_haagerup.svg)

### Theorem 10 — Stackelberg Fibre Game Duality (Max-Min vs. Cooperative Max)

- **Discovery Wave & Obelisk Stage**: Wave 2 (Obelisk Stage(s) 9) | **Category**: *Game-Theoretic Variational Principle*
- **Formal Statement**:
  $$V_{\mathrm{Stack}}(\pi, u) := \sup_{y \in Y}\inf_{x \in \pi^{-1}(y)} u(x) \le \sup_{x \in X} u(x) =: V_{\mathrm{Coop}}(u).$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Formalizes R(N) vs Q(N) as a sequential leader-follower fibre game where the adversary picks output rho = pi(sigma) and the compressor picks minimum-entropy preimage tau in pi^{-1}(rho); equality holds on fibre-constant u (Classes I-II).
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityFoundationalBridges.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityFoundationalBridges.lean) (`stackelberg_le_cooperative, stackelberg_eq_of_fibre_constant, stackelberg_revival_of_restriction`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `1, 8` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig01_fibre_saddle_vs_unconstrained_max.svg`](visualizations/fig01_fibre_saddle_vs_unconstrained_max.svg)

### Theorem 11 — Convex Mixture Subadditivity & Polynomial De Finetti Zero-Overhead Principle

- **Discovery Wave & Obelisk Stage**: Wave 2 (Obelisk Stage(s) 9) | **Category**: *Convex / Permutation-Symmetry Lemma*
- **Formal Statement**:
  $$\text{If }\sigma_\alpha\text{ is }\epsilon\text{-resolved at rank }\le r_\alpha,\text{ then }\sum_{\alpha\in\kappa} p_\alpha \sigma_\alpha\text{ is }\epsilon\text{-resolved at rank }\le |\kappa|\max_{\alpha\in\kappa} r_\alpha.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Triangle inequality on trace norm + matrix rank subadditivity; polynomial factor |kappa| <= C(n+|A|^2-1, |A|^2-1) contributes (1/n)log2|kappa| -> 0 asymptotically.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityFoundationalBridges.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityFoundationalBridges.lean) (`mixture_resolvability_rank_le`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `16` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig07_han_verdu_smooth_saddle_and_four_classes.svg`](visualizations/fig07_han_verdu_smooth_saddle_and_four_classes.svg)

### Theorem 12 — Two-Sided CPTP Factorization Monotonicity & Exact Haagerup-GNS Identification Capacity of C*-Expectations

- **Discovery Wave & Obelisk Stage**: Wave 3 (Obelisk Stage(s) 10, 11) | **Category**: *Exact Identification Capacity Formula*
- **Formal Statement**:
  $$C_{\mathrm{ID}}(\mathcal{E}_{\mathcal{A}}) = \log_2\!\Big(\sum_{s=1}^S d_s^2\Big) = \log_2 \dim_{\mathbb{C}}(\mathcal{A}) \le \log_2|A| + R(\mathcal{E}_{\mathcal{A}}) \le \log_2|A| + \widehat{Q}(\mathcal{E}_{\mathcal{A}}).$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Cross-gauge CPTP equivalence transfers E_A to Haagerup-GNS standard form H_GNS = bigoplus_s (C^{d_s} x C^{d_s}) where m_tilde_s = d_s => R(E_GNS) = 0, giving converse log2(sum d_s^2); multi-sector Grassmannian Weingarten concentration with weights p_s* = d_s^2 / sum d_r^2 proves matching achievability. Colliding 16D triple [(2,8)], [(2,4)^2], [(2,2)^4] splits C_ID into {2,3,4}.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityHigherRankAndIdentification.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityHigherRankAndIdentification.lean) (`idCode_pullback_pushforward, haagerup_gns_identification_bound, sixteen_dim_colliding_triple_separation`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `9` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig04_six_capacity_wedderburn_lp_hexagon.svg`](visualizations/fig04_six_capacity_wedderburn_lp_hexagon.svg), [`fig10_session_bar_charts_panel_1_to_5.svg`](visualizations/fig10_session_bar_charts_panel_1_to_5.svg)

### Theorem 13 — Temperley-Lieb Catalan Identification Law for All-N Collective SU(2) Twirling

- **Discovery Wave & Obelisk Stage**: Wave 3 (Obelisk Stage(s) 11) | **Category**: *Combinatorial / Algebraic Law*
- **Formal Statement**:
  $$C_{\mathrm{ID}}(\mathcal{E}_{\mathrm{SU}(2),N}) = \log_2\!\Big(\sum_j d_{N,j}^2\Big) = \log_2 C_N = \log_2 \dim_{\mathbb{C}} TL_N(2)\quad \forall N \ge 2.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Vandermonde convolution on squared Hook-Weyl multiplicities collapses both even and odd N identically to the N-th Catalan number C_N.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityHigherRankAndIdentification.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityHigherRankAndIdentification.lean) (`su2_gns_sum_sq_eq_catalan`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `9` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig05_sud_catalan_and_brauer_o4_sp4_split.svg`](visualizations/fig05_sud_catalan_and_brauer_o4_sp4_split.svg)

### Theorem 14 — Higher-Rank SU(d) Schur-Weyl Unification & Exceptionless Single-Baryon Crossover

- **Discovery Wave & Obelisk Stage**: Wave 3 (Obelisk Stage(s) 12) | **Category**: *All-Rank Lie Group Unification*
- **Formal Statement**:
  $$\frac{d_\lambda}{m_\lambda} = \frac{(dt)!\prod_{i=0}^{d-1} i!}{\prod_{i=0}^{d-1}(\lambda_{i+1}+d-1-i)!},\quad (t+d)d_{(t+1,t^{d-2},t-1)} = (d^2-1)t\,d_{(t^d)}\implies R < Q\ \forall d\ge 3,\ t\ge 1.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Frame-Robinson-Thrall hook product cancels Stanley's SU(d) hook-content denominator identically; discrete log-concavity / Karamata majorization puts R uniquely on rectangular singlet (t^d), while (d^2-1)t > t+d holds for ALL d>=3, t>=1 (at t=1, R=0 while Q ~ (d/2)log2 d -> infty).
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityHigherRankAndIdentification.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityHigherRankAndIdentification.lean) (`sud_hook_content_ratio_cancellation, sud_karamata_singlet_dominance, sud_adjoint_to_singlet_identity, sud_exceptionless_crossover_d_ge_3`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `10` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig05_sud_catalan_and_brauer_o4_sp4_split.svg`](visualizations/fig05_sud_catalan_and_brauer_o4_sp4_split.svg)

### Theorem 15 — Topological SymTFT Fusion-Category Trichotomy: Ising, Fibonacci Vajda-Cassini & Exotic Haagerup H_3

- **Discovery Wave & Obelisk Stage**: Wave 3 (Obelisk Stage(s) 13) | **Category**: *Categorical Symmetry Classification*
- **Formal Statement**:
  $$\det_{\mathrm{Fib}}(N,k) = F_{N-k-1}F_k - F_{N-k}F_{k-1} = (-1)^{k+1}F_{N-2k};\quad \mathcal{H}_3\text{ at }(7,3):\ R=2\ (\mathbf{1}) < \log_2 11 = Q\ (\rho),\ 2^{C_{\mathrm{ID}}}=397.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Ising has balanced ratios d_1/m_1 = d_psi/m_psi (zero crossover); Fibonacci alternates vacuum vs anyon dominance by boundary-cut parity k via Vajda-Cassini; non-modular Haagerup H_3 obeys Pell-Haagerup recurrence H_{m+2}=3H_{m+1}+H_m and separates vacuum R (4/1) from non-abelian Q (11/3).
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityHigherRankAndIdentification.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityHigherRankAndIdentification.lean) (`ising_balanced_zero_crossover, fibonacci_vajda_cassini_alternation, fibonacci_gns_independent_of_parity, haagerup_h3_pell_recurrence_and_7_3_crossover`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `11` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig06_topological_fusion_trichotomy_ising_fib_haagerup.svg`](visualizations/fig06_topological_fusion_trichotomy_ising_fib_haagerup.svg)

### Theorem 16 — Section-4/5/6 Operational Unification & Six-Capacity Wedderburn l_p-Norm Hexagon

- **Discovery Wave & Obelisk Stage**: Wave 4 (Obelisk Stage(s) 14, 15) | **Category**: *Grand Section-4/5/6 Unification*
- **Formal Statement**:
  $$(2^{R_{\mathrm{RD}}}=2^R,\ 2^Q=2^{\widehat{Q}},\ 2^C=2^{C_{\mathrm{ID}}^{\mathrm{sim}}},\ 2^{Q_{\mathrm{ID}}},\ 2^{C_{\mathrm{ID}}}=2^{C_{\mathrm{EA}}}) = (\max(1,\|\mathbf{d}/\mathbf{m}\|_\infty),\ \|\mathbf{d}\|_\infty,\ \|\mathbf{d}\|_1,\ \|\mathbf{d}\|_\infty^2,\ \|\mathbf{d}\|_2^2).$$
- **Proof Architecture & Load-Bearing Mechanism**:
  (1) Pairs Lemma 24, Sec 7.3 general CPTP converse, and Thm 14 Eq. (1) to drop Lemma 24's isometric-decoder assumption (R_RD(N_W) = R(N_W)); (2) simultaneous POVM pullback to bigoplus C^{d_s} proves C_ID^sim = C = log2 ||d||_1 (C_ID > C_ID^sim iff A non-commutative); (3) gauge entropy log2 m_s cancels in I(R:B) giving C_EA = 2 Q_EA = C_ID = log2 ||d||_2^2.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityBrauerAndCapacityHexagon.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityBrauerAndCapacityHexagon.lean) (`wedderburn_six_capacity_hexagon, simultaneous_id_lt_full_id_iff_noncommutative, sixteen_dim_hexagon_triple_split`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `12, 13` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig04_six_capacity_wedderburn_lp_hexagon.svg`](visualizations/fig04_six_capacity_wedderburn_lp_hexagon.svg), [`interactive_wedderburn_brauer_explorer.html`](visualizations/interactive_wedderburn_brauer_explorer.html)

### Theorem 17 — Orthogonal Direct-Sum Resolvability Superactivation & Coproduct Irreducibility

- **Discovery Wave & Obelisk Stage**: Wave 4 (Obelisk Stage(s) 16) | **Category**: *Non-Additivity / Superactivation (Direct Sum)*
- **Formal Statement**:
  $$R(\mathcal{N}_1 \oplus \mathcal{N}_2) \ge \sup_{a,b \ge 1}\frac{R(\mathcal{N}_1^{\otimes a} \otimes \mathcal{N}_2^{\otimes b})}{a+b} \implies R(\mathcal{N}_{H,10^{-4}}^{(4)} \oplus \mathcal{E}_{1/2}^{(4)}) \ge 0.005174 > 0 = \max(R_1, R_2).$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Block-diagonal projection onto fixed duty-cycle sector A_1^{otimes ka} x A_2^{otimes kb} neither increases matrix rank nor increases trace-distance error beyond 2*eps/(1-2*eps), refuting R(N_1 oplus N_2) = max(R_1, R_2).
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityBrauerAndCapacityHexagon.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityBrauerAndCapacityHexagon.lean) (`direct_sum_duty_cycle_lower_bound, direct_sum_coproduct_superactivation`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `14` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig02_m32_parity_rigidity_and_superactivation.svg`](visualizations/fig02_m32_parity_rigidity_and_superactivation.svg)

### Theorem 18 — Classical Compact Groups: Brauer O(d), Sp(2r), Walled-Brauer SU(d) (p,q), & 256D O(4) vs. Sp(4) Split

- **Discovery Wave & Obelisk Stage**: Wave 4 (Obelisk Stage(s) 17) | **Category**: *Classical Compact Gauge Classification*
- **Formal Statement**:
  $$2^{C_{\mathrm{ID}}(\mathrm{O}(4),N)} = \binom{C_N+1}{2},\quad 2^{C_{\mathrm{ID}}(\mathrm{Sp}(4),N)} = C_N C_{N+2} - C_{N+1}^2 \implies 105\text{ vs. }84\text{ at }N=4\ (|A|=256, 2^R=3, 2^Q=6).$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Stable Brauer (2N-1)!! and Walled-Brauer (p+q)! obey universal 1-arc crossover d_{t-1}=t*d_singlet > d_singlet for t>=2; in non-semisimple low rank, symmetric vs skew-symmetric bilinear invariant splits O(4) spinor-parity C(C_N+1,2) from Sp(4) 2x2 Catalan-Hankel determinant.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityBrauerAndCapacityHexagon.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityBrauerAndCapacityHexagon.lean) (`brauer_arc_crossover, walled_brauer_plancherel_factorial, o4_vs_sp4_catalan_hankel_split_256d`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `15` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig05_sud_catalan_and_brauer_o4_sp4_split.svg`](visualizations/fig05_sud_catalan_and_brauer_o4_sp4_split.svg), [`interactive_wedderburn_brauer_explorer.html`](visualizations/interactive_wedderburn_brauer_explorer.html)

### Theorem 19 — Universal Serial Ancilla-Discard Rate-Shift Law, Super-Bottleneck Phase & Exchangeable De Finetti Collapse

- **Discovery Wave & Obelisk Stage**: Wave 5 (Obelisk Stage(s) 18) | **Category**: *Serial Composition Law & De Finetti Reduction*
- **Formal Statement**:
  $$R(\Phi \circ \operatorname{Tr}_E) = [R(\Phi) - \log_2|E|]_+,\ Q(\Phi \circ \operatorname{Tr}_E) = Q(\Phi);\quad R_{k\text{-exch}}(\mathcal{N}) = I_{\mathrm{cov}}^\infty(\mathcal{N})\ \forall\mathcal{N}.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Splitting rank-r covering state of Phi across k^n ancilla states shifts R down by log2 k while preserving Q, creating positive-capacity super-bottleneck phase R(E_p^(d) o Tr_{C^k}) = 0 < min(R(Phi), R(Psi), Q(Phi o Psi)) on p in [(1 - log_d k)/2, 1/2). Caratheodory on Sym^n(A) collapses permutation-invariant inputs to I_cov^infty.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilitySerialStabilizerAndExceptional.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilitySerialStabilizerAndExceptional.lean) (`serial_ancilla_discard_rate_shift, serial_super_bottleneck_witness, exchangeable_definetti_collapse`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `16` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig03_serial_super_bottleneck_and_monoidal_revival.svg`](visualizations/fig03_serial_super_bottleneck_and_monoidal_revival.svg)

### Theorem 20 — Symplectic Pauli Subsystem / Stabilizer Six-Capacity Hexagon Law

- **Discovery Wave & Obelisk Stage**: Wave 5 (Obelisk Stage(s) 19) | **Category**: *QEC Subsystem Code Classification*
- **Formal Statement**:
  $$(R,\ Q,\ C_{\mathrm{ID}}^{\mathrm{sim}},\ Q_{\mathrm{ID}},\ C_{\mathrm{ID}}) = ([n-c-2g]_+,\ n-c-g,\ n-g,\ 2(n-c-g),\ 2n-c-2g)\text{ bits}.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Symplectic Darboux decomposition over F_2^{2n} splits rank r = c + 2g into c central stabilizers (2^c sectors) and g gauge pairs (d = 2^{n-c-g}, m = 2^g), proving R = Q (>0) iff g = 0 and rank-invariant endpoint conservation under (c,g) -> (c-2,g+1); [[9,1,3]] Bacon-Shor gives (0,1,5,2,6).
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilitySerialStabilizerAndExceptional.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilitySerialStabilizerAndExceptional.lean) (`pauli_subsystem_hilbert_partition, pauli_subsystem_six_capacity_hexagon, pauli_subsystem_conjecture33_iff_isotropic, pauli_subsystem_cid_ea_rank_invariance, bacon_shor_9_1_3_capacities`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `17` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig08_composite_zd_weyl_conservation_and_hexit_fraction.svg`](visualizations/fig08_composite_zd_weyl_conservation_and_hexit_fraction.svg), [`fig10_session_bar_charts_panel_1_to_5.svg`](visualizations/fig10_session_bar_charts_panel_1_to_5.svg)

### Theorem 21 — Frobenius-GNS Doubling Duality, All-N SU(3) Gessel Law & Exceptional G_2 = Aut(O) Vacuum Law

- **Discovery Wave & Obelisk Stage**: Wave 5 (Obelisk Stage(s) 20) | **Category**: *Representation-Theoretic Duality & Exceptional Law*
- **Formal Statement**:
  $$d_{\mathbf{1}}(\mathcal{E}_{V\otimes V^*}) = Z_{\mathrm{GNS}}(\mathcal{E}_V);\quad 2^{C_{\mathrm{ID}}(\mathrm{SU}(3),N)} = |\mathrm{Av}_N(1234)|;\quad R(\mathcal{E}_{G_2,N}) = \log_2 s_N(G_2)\ \forall N\ge 2.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Cup-bending Hom_G(V x V*, 1) = End_G(V) equates 2N-copy vacuum resolvability to N-copy GNS identification dimension; RSK equates SU(d) GNS to (d+1)-increasing-subsequence avoidance; octonion 3-form phi in Lambda^3(V_7*)^{G_2} gives odd-N singlets and all-parity vacuum dominance for G_2, plus the 2,3,4,5 N=2 Hurwitz-Deligne ladder.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilitySerialStabilizerAndExceptional.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilitySerialStabilizerAndExceptional.lean) (`frobenius_gns_doubling_duality, su3_gessel_1234_avoidance, g2_all_parity_vacuum_dominance, exceptional_hurwitz_deligne_2_3_4_5_ladder`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `18` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig05_sud_catalan_and_brauer_o4_sp4_split.svg`](visualizations/fig05_sud_catalan_and_brauer_o4_sp4_split.svg), [`fig09_albert_jordan_f4_and_deligne_rational_curve.svg`](visualizations/fig09_albert_jordan_f4_and_deligne_rational_curve.svg)

### Theorem 22 — Exact Quantum Han-Verdu Smooth-Entropy Saddle-Point Squeeze, Rank-1 CQ Superposition Advantage & Class IV Non-PPT Antidegradable Closure

- **Discovery Wave & Obelisk Stage**: Wave 6 (Obelisk Stage(s) 21, 22) | **Category**: *Exact Asymptotic Characterization & Class IV Discovery*
- **Formal Statement**:
  $$R(\mathcal{N}) = \lim_{\epsilon\downarrow 0}\limsup_{n\to\infty}\sup_{\rho^{B^n}}\inf_{\tau\in\mathcal{S}_\epsilon(\rho^{B^n})}\frac{1}{n}[-H_{\min}^{\epsilon/16}(A_R^n|B^n)_{\nu(\tau)}]_+ = \dots [H_{\max}^{\epsilon/16}(A_R^n|E^n)_{\Psi_\tau}]_+;\ R(\mathcal{N}_{\mathrm{cq}})=0;\ R(\mathcal{N}_{\mathrm{IV}})=Q(\mathcal{N}_{\mathrm{IV}})=0.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Monotone eps-halving squeeze g(17eps/16) <= f(eps/2) <= g(eps/2) at delta=eta=eps/32 + Tomamichel duality closes Theorem 31 unconditionally; pure diagonal-root superposition |Psi_sigma> = sum sqrt(<x^n|sigma|x^n>)|x^n> gives eps=0 at rank 1 on all CQ channels; N_IV = E_{1/4}^{(3)} o W_3 o Tr_{C^2} is non-injective (rank 9/36), non-degradable (I_c = -/+ 1/4 log2 3), and strictly NPT (trace-1 Choi PT -1/8 < 0), yet antidegradable (R=Q=0).
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityCompositeWeylAndAlbertDeligne.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityCompositeWeylAndAlbertDeligne.lean) (`epsilon_halving_saddle_squeeze, cq_diagonal_root_zero_error_rank_one, class_iv_npt_antidegradable_disjointness`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `19` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig07_han_verdu_smooth_saddle_and_four_classes.svg`](visualizations/fig07_han_verdu_smooth_saddle_and_four_classes.svg)

### Theorem 23 — Universal Composite-Modulus Z_D Pontryagin-Weyl Subsystem Hexagon, Conservation Law & Single-Hexit Fractional Split

- **Discovery Wave & Obelisk Stage**: Wave 6 (Obelisk Stage(s) 23) | **Category**: *Composite Abelian Duality & Fractional Resolvability*
- **Formal Statement**:
  $$Q(\mathcal{E}_H) + C_{\mathrm{ID}}^{\mathrm{sim}}(\mathcal{E}_H) = C_{\mathrm{ID}}(\mathcal{E}_H) = \log_2(D^{2n}/|H|)\ \forall H\le\mathbb{Z}_D^{2n};\quad D=6, H_2\cong\mathbb{Z}_2^2 \implies 2^{R(\mathcal{E}_{H_2})} = \frac{3}{2} \notin \mathbb{Z}.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Pontryagin duality |H|*|H^perp|=D^{2n} and non-degenerate alternating quotient H/Z_H give |Z_H| sectors of uniform d_log = D^n/sqrt(|H||Z_H|) and m_gauge = sqrt(|H|/|Z_H|); cancelling |Z_H| proves Q + C_ID^sim = C_ID and torsion-invariance of R and C_ID; CRT subgroup H_2 on C^6 gives d=3, m=2 => 2^R = 3/2 (2-copy rank 3 < 4 on C^36 at eps=0).
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityCompositeWeylAndAlbertDeligne.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityCompositeWeylAndAlbertDeligne.lean) (`composite_weyl_pontryagin_hexagon, composite_weyl_capacity_conservation, composite_weyl_isotropic_equality_iff, hexit_fractional_resolvability_witness`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `20` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig08_composite_zd_weyl_conservation_and_hexit_fraction.svg`](visualizations/fig08_composite_zd_weyl_conservation_and_hexit_fraction.svg), [`fig10_session_bar_charts_panel_1_to_5.svg`](visualizations/fig10_session_bar_charts_panel_1_to_5.svg)

### Theorem 24 — All-N Exceptional Albert Jordan F_4 = Aut(J_3(O)) Vacuum-Singlet Law & Deligne's Universal Rational h^v Identity

- **Discovery Wave & Obelisk Stage**: Wave 6 (Obelisk Stage(s) 24) | **Category**: *Exceptional Jordan / Deligne Series Unification*
- **Formal Statement**:
  $$R(\mathcal{E}_{F_4,N}) = \log_2 s_N(F_4)\ \forall N\ge 2;\quad 1 + d_{\mathfrak{g}}(h) + d_{Y_2}(h) + d_{Y_2'}(h) + d_{X_2}(h) \equiv d_{\mathfrak{g}}(h)^2\in\mathbb{Q}(h),\ d_{Y_2'}(2)=d_{X_2}(2)=0.$$
- **Proof Architecture & Load-Bearing Mechanism**:
  Symmetric Freudenthal-Jordan cubic determinant det in Sym^3(V_26*)^{F_4} (|W(F_4)|=1152) seeds odd-N singlets s_N=[1,0,1,1,5,15,70,330,1820] and all-parity vacuum dominance on V_26^{otimes N} with R < Q for all N>=3 (N=3: Z_GNS=70 vs O(26)'s 15); Deligne's rational dual-Coxeter polynomials sum identically to d_g(h)^2 over Q(h) and vanish doubly at h=2 (SO(3)), collapsing Z_GNS: 5 -> 3.
- **Formal & Computational Anchors**:
  - **Lean 4.36.0 Module**: [`ResolvabilityCompositeWeylAndAlbertDeligne.lean`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/ResolvabilityCompositeWeylAndAlbertDeligne.lean) (`f4_albert_jordan_vacuum_dominance_n3_n4, deligne_universal_rational_identity, deligne_so3_double_root_collapse`)
  - **Two-Way Stdlib Python Suite(s)**: Suite(s) `21` in [`reproduce_finding.py`](file:///Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/reproduce_finding.py) / [`artifacts/python_verification/reproduce_all_21_suites.py`](artifacts/python_verification/reproduce_all_21_suites.py)
  - **Visual Figures**: [`fig09_albert_jordan_f4_and_deligne_rational_curve.svg`](visualizations/fig09_albert_jordan_f4_and_deligne_rational_curve.svg), [`fig10_session_bar_charts_panel_1_to_5.svg`](visualizations/fig10_session_bar_charts_panel_1_to_5.svg)


## 4. Complete 15-Family Counterexample, Witness & Gauge-Algebra Atlas

| ID | Channel / Algebra Family | Dim (`A -> B`) | Unital? | Injective? | Structural Regime / Class | Exact $R(\mathcal{N})$ | Exact $Q(\mathcal{N}) = \widehat{Q}(\mathcal{N})$ | Exact / Bound $C_{\mathrm{ID}}(\mathcal{N})$ | Verdict on $R = Q$ |
|---|---|---|---|---|---|---|---|---|---|
| `Ch-01` | Partial Trace N_{d,k} = Tr_{C^k} | `dk -> d` | `False` | `False` | Counterexample (Strict Gap) | `[log2(d/k)]_+` | `log2 d` | `2 log2 d` | **FALSE (for k >= 2)** |
| `Ch-02` | Bistochastic Depolarizing Replacement U_{depol,d,k} | `dk -> dk` | `True` | `False` | Counterexample (Bistochastic Gap) | `[log2(d/k)]_+` | `log2 d` | `2 log2 d` | **FALSE (for k >= 2)** |
| `Ch-03` | Matched Bistochastic Dephased Product id_d x Delta_k | `dk -> dk` | `True` | `False` | Class II (Degradable) | `log2 d` | `log2 d` | `2 log2 d + log2 k` | **TRUE** |
| `Ch-04` | General Classical-Quantum Channel N_cq (incl. Delta_k) | `|X| -> |B|` | `Varies` | `False` | Class II / Rank-1 Diagonal-Root | `0 (vs R_diag >= C)` | `0` | `<= log2|X| (exact on Delta_k)` | **TRUE (R = Q = 0)** |
| `Ch-05` | Qutrit-to-Qubit Parity-Lock Channel M_{3->2} | `3 -> 2` | `False` | `False` | Multi-Letter Superadditive Witness | `1` | `1` | `2 <= C_ID <= log2(3)+1` | **TRUE (Multi-letter)** |
| `Ch-06` | Qudit Erasure / Depolarizing / Amplitude-Damping (p, gamma < 1) | `d -> d (or d+1)` | `Varies` | `True` | Class I (Linearly Injective) | `Q(N)` | `Q(N)` | `<= log2 d + Q(N)` | **TRUE** |
| `Ch-07` | Horodecki-Smith-Yard PPT Private Channel N_{H,1e-4}^(4) | `4 -> 4` | `False` | `True` | Class III (Strictly PPT, P > 0) | `0` | `0` | `<= 2` | **TRUE (R = Q = 0)** |
| `Ch-08` | Class IV Non-PPT Antidegradable N_IV = E_{1/4}^(3) o W_3 o Tr_{C^2} | `6 -> 4` | `False` | `False` | Class IV (NPT Antidegradable, rank 9/36, PT -1/8) | `0` | `0` | `<= log2 6` | **TRUE (Disjoint Class IV)** |
| `Ch-09` | Tensor & Direct-Sum Superactivated Pairs N_{H,1e-4}^(4) x/+ E_{1/2}^(4) | `16->20 / 8->9` | `False` | `Yes (x) / No (+)` | Superactivated Witnesses | `>=0.010348 (x) / >=0.005174 (+)` | `>=0.010348 / >=0.005174` | `<= log2|A| + Q` | **TRUE (Superactivated from 0+0)** |
| `Ch-10` | Serial Super-Bottleneck Cascade E_p^(d) o Tr_{C^k} (p in [(1-log_d k)/2, 1/2)) | `dk -> d+1` | `False` | `False` | Serial Super-Bottleneck Phase | `0 < min(R(Phi), R(Psi))` | `(1-2p) log2 d > 0` | `C_ID(E_p^(d))` | **FALSE (R = 0 < Q)** |
| `Ch-11` | 4D Indivisible-Memory Revival Cascade U_{depol,2,2} o (M_{4->2} x |0><0|) | `4 -> 4` | `False` | `False` | Monoidal Non-Functoriality Witness | `1 (revived from R(Phi)=0)` | `1` | `2` | **TRUE (Revived)** |
| `Ch-12` | 16D Colliding Wedderburn Expectations [(2,8)], [(2,4)^2], [(2,2)^4] | `16 -> 16` | `True` | `False` | Haagerup-GNS C_ID Split Triple | `0` | `1` | `2, 3, 4 bits` | **FALSE (R = 0 < 1 = Q)** |
| `Ch-13` | Composite Z_D Heisenberg-Weyl Twirls (Z_4^2 Torsion & Z_6 Hexit H_2) | `D^n -> D^n` | `True` | `False` | Pontryagin-Weyl Subsystem Codes | `log2(3/2) on Z_6 H_2!` | `log2(D^n/sqrt(|H||Z_H|))` | `log2(D^{2n}/|H|) = Q + C_ID^sim` | **TRUE iff H <= H^perp** |
| `Ch-14` | Classical Lie & Brauer Twirls (SU(d), O(d), Sp(2r), O(4) vs Sp(4) at N=4) | `d^N -> d^N` | `True` | `False` | Compact Gauge Expectations | `log2 3 (on 256D O(4)/Sp(4))` | `log2 6 (disjoint sector)` | `log2 105 (O(4)) vs log2 84 (Sp(4))` | **FALSE (Permanent crossover)** |
| `Ch-15` | Exceptional G_2(V_7), Albert Jordan F_4(V_26), & Deligne Adjoint Series | `7^N / 26^N / d_g(h)^2` | `True` | `False` | Exceptional Gauge & Jordan Expectations | `log2 s_N(F_4) (all N>=2!)` | `log2 5 (F_4 N=3); 0 (Deligne N=2)` | `log2 70 (F_4 N=3); log2 5 (Deligne h>=3, -> log2 3 at h=2)` | **FALSE for N>=3; TRUE (0=0) on Deligne N=2** |

## 5. Complete Conjecture & Open-Problem Ledger

| Conjecture / Hypothesis | Source / Origin | Final Status | Resolving Theorem & Witness |
|---|---|---|---|
| **Conjecture 33**: $Q(\mathcal{N}) \le R(\mathcal{N})$ for every quantum channel $\mathcal{N}$ | Atif–Pradhan–Winter (`arXiv:2306.12416v3`, p. 16) | **REFUTED** | **Theorem 1** ($\operatorname{Tr}_{\mathbb{C}^k}$ and bistochastic $\mathcal{U}_{\mathrm{depol},d,k}$, $R = [\log_2(d/k)]_+ < \log_2 d = Q$ for all $k \ge 2$) |
| **Isometric-Decoder Requirement in Worst-Source Petz Rate-Distortion** | `arXiv:2306.12416v3`, Sec. 4, Lemma 24 | **REMOVED (Proved Unconditional)** | **Theorem 16.1** ($R_{\mathrm{RD}}(\mathcal{N}_W) = R_{\mathrm{RD}}^{\mathrm{iso}}(\mathcal{N}_W) = R(\mathcal{N}_W)$ over arbitrary noisy CPTP decoders) |
| **Theorem 40 Tightness on Bistochastic Channels**: $C_{\mathrm{ID}}(\mathcal{N}) \stackrel{?}{=} \log_2|A| + \widehat{Q}(\mathcal{N})$ | `arXiv:2306.12416v3`, Sec. 6, Thm. 40 | **SHARPENED TWICE** | **Theorem 6** ($C_{\mathrm{ID}} \le \log_2|A| + R$) & **Theorem 12** ($C_{\mathrm{ID}}(\mathcal{E}_{\mathcal{A}}) = \log_2\sum_s d_s^2$) |
| **Monoidal Functoriality of Resolvability**: $R(\Phi \circ \Psi) \stackrel{?}{=} F(R(\Phi), Q(\Phi), R(\Psi), Q(\Psi))$ | Compositional Channel Theory (Wave 2/5) | **REFUTED** | **Theorem 7** (revival $R=1$) vs. **Theorem 19** (super-bottleneck collapse $R=0$) |
| **Coproduct Max-Additivity**: $R(\mathcal{N}_1 \oplus \mathcal{N}_2) \stackrel{?}{=} \max(R(\mathcal{N}_1), R(\mathcal{N}_2))$ | Classical-Switch Channel Theory (Wave 4) | **REFUTED** | **Theorem 17** ($\mathcal{N}_{H,10^{-4}}^{(4)} \oplus \mathcal{E}_{1/2}^{(4)}$ has $R_1 = R_2 = 0 < 0.005174 \le R(\mathcal{N}_1 \oplus \mathcal{N}_2)$) |
| **Integer Exponential Resolvability of Abelian Weyl Twirls**: $2^{R(\mathcal{E}_H)} \stackrel{?}{\in} \mathbb{Z}$ | Prime-Power Stabilizer Intuition (Wave 6) | **REFUTED** | **Theorem 23** (single-hexit $D=6$, $H_2 \cong \mathbb{Z}_2^2$ gives $2^{R(\mathcal{E}_{H_2})} = rac{3}{2} 
otin \mathbb{Z}$) |
| **Exchangeable vs. General Multi-Letter Saddle Equality**: $R(\mathcal{N}) \stackrel{?}{=} R_{k	ext{-exch}}(\mathcal{N}) = I_{\mathrm{cov}}^\infty(\mathcal{N})$ | Narrowed Replacement Question (Waves 1, 5, 6) | **OPEN (Sharp Residual)** | **Theorems 2, 19.2, 22.1** pin $I_{\mathrm{cov}}^\infty = R_{k	ext{-exch}} \le R = 	ext{Han–Verdú smooth saddle}$; open solely for non-exchangeable cross-block input entanglement |
