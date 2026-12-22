# Investigator lane (Investigations I–XI): exact statements and proof-dependency audit

Source: `02_INDEPENDENT_INVESTIGATOR/INVESTIGATOR_ARCHIVE/record/turns/turn_NNN.md` (cited below as `tNN:line`).
Every report was checked against its hidden duplicate in "In the record, not shown": for turns 10 and 11 the hidden copy is
identical to the shown report apart from blank lines (checked by `diff`). Quotes below keep the LaTeX as written; line breaks
inside long displays are sometimes joined. Text marked **[audit]** is this extractor's own check, not the chat's.

Classification used for proof steps: **(i)** standard cited result; **(ii)** proved in the message; **(iii)** asserted or
sketched; **(iv)** depends on a redacted tool output ("The output of this plugin was redacted.").

---

## 0. Common definitions (Investigations IX–XI)

**Lattice and generator** (t10:318–326; same in t09:291–305, t06:376–386):

```
(\mathcal L_Nf)(\eta) = \frac{N^2}{4\pi^2} \sum_{i=0}^{N-1} [f(\eta^{i,i+1})-f(\eta)].
```
Periodic ring of N sites (Z/NZ), x_i = 2πi/N, nearest-neighbour stirring (η^{i,i+1} swaps sites i, i+1), rate
κ_N = N²/(4π²) per bond. Hydrodynamics ∂_t u = ∂_x² u on T = R/2πZ. The particle number k = Σ η_i is arbitrary and
conserved; X and XI state constants independent of k (t10:901). Exact discrete eigenvalues (t10:679–686):
`\lambda_{N,n} = \frac{N^2}{\pi^2}\sin^2\left(\frac{\pi n}{N}\right)` (→ n²).

**Slow modes / fluctuation field** (t10:328–343): "Select the first \(J\) nonconstant sine and cosine eigenspaces of the
discrete Laplacian."
```
F_N^a(\eta)= \frac1{\sqrt N}\sum_i\phi_a(x_i)\eta_i ,   \mathcal L_NF_N^a=-\lambda_{N,a}F_N^a .
```
a = 1..2J, φ_a real (√2 cos nx, √2 sin nx, n ≤ J; normalization √2 visible in the XI code, t11:137). F_N is
**uncentered** (IX insists: "The current values \(F_N^a(\eta_\tau)\) are part of the proposed predictive state. They are not
replaced by ensemble means." t09:340). |F_N| can be O(√N) (e.g. a half block).

**Future vector** (defined in IX, t09:355–372, inherited by X/XI without restatement): fixed times 0<t_1<…<t_L≤T,
`\mathsf P_N^\eta = \operatorname{Law}_{\eta}\left( F_N(t_1),\ldots,F_N(t_L) \right)`. In Theorem C the times are
τ+t_1,…,τ+t_L. L is the number of future times (it appears in XI's constant C_{J,L,T}; X writes C_{J,T}).

**Metric d_3** (t09:401–409, verbatim): "For two laws on the finite future-observation vector, use the smooth-test discrepancy
```
d_3(P,Q) = \sup_{\substack{\|g\|_\infty\le1\\ \|D^rg\|_\infty\le1,\ r=1,2,3}} \left|\int g\,dP-\int g\,dQ\right|.
```
" X uses it as "the finite-dimensional smooth-test distance \(d_3\) used in Investigation IX" (t10:389). The norm on D^r g
is not specified (constant-level only). XI: "What does not follow: Uniform total-variation approximation, relative entropy
convergence, approximation of arbitrary discontinuous observables, or a quantitative theorem for the entire continuous
trajectory." (t11:771)

**Heat evolution of the configuration** (t10:345–351): "For a deterministic starting configuration \(\xi\), let
`p_i^\xi(t)=\mathbb E_\xi[\eta_i(t)]` be its exact one-particle heat evolution." Exactly
`\dot p_i=\kappa_N(p_{i+1}+p_{i-1}-2p_i)` (t11:462–466): exact at finite N.

**Surrogate covariance** (t10:353–369, verbatim):
```
Q_{ab}^{N,\xi}(t) = \frac{2\kappa_N}{N} \sum_i \Delta_i\phi_a\,\Delta_i\phi_b \,p_i^\xi(t)(1-p_i^\xi(t)),   (1)
```
"where \(\kappa_N=N^2/(4\pi^2)\) and \(\Delta_i\phi=\phi(x_{i+1})-\phi(x_i)\)." Gaussian comparison process (t10:371–383):
```
dX_t=-\Lambda_NX_t\,dt+B_N^\xi(t)\,dW_t, \qquad X_0=F_N(\xi),   B_N^\xi(t)(B_N^\xi(t))^\top=Q^{N,\xi}(t).
```

**Exact microscopic carré-du-champ** (t10:422–431): `A_{ab}^N(\eta) = \frac{\kappa_N}{N} \sum_i \Delta_i\phi_a\,\Delta_i\phi_b (\eta_i-\eta_{i+1})^2.`
**[audit]** Checked: jump of F^a across bond i is N^{-1/2}Δ_iφ_a(η_i−η_{i+1}) at rate κ_N, so A is the exact quadratic
covariation rate d⟨M^a,M^b⟩/dt; per-bond weight O(1/N); N bonds ⇒ A = O(1).

**Encoder M_{N,K,b}** (t10:646–677, verbatim):
```
\rho_N(\eta)=\frac1N\sum_i\eta_i ,   h_n(\eta) = \frac1N\sum_i (\eta_i-\rho_N)e^{-inx_i}.
"Choose a cutoff \(K\ge4J\), with \(K\le N/8\)."
M_{N,K,b}(\eta)= \left( \rho_N(\eta),\ Q_bF_N^1(\eta),\ldots,Q_bF_N^{2J}(\eta),\ Q_bh_{J+1}(\eta),\ldots,Q_bh_K(\eta) \right),   (12)
"where \(Q_b\) is quantization to resolution \(b\), and each complex coefficient contributes two real coordinates."
```
So: K = Fourier cutoff of retained empirical density modes; b = quantization grid width. **[audit]** Each coordinate is
**linear in η before rounding** (for n≠0, h_n = (1/N)Σ η_i e^{-inx_i} since Σ_i e^{-inx_i}=0); Q_b is then a componentwise
(nonlinear, piecewise-constant) rounding. ρ_N is not rounded in X; XI: "The mean density \(\rho_N\) must be retained exactly or
with a separately controlled quantization error." (t11:843). Modes n ≤ J are omitted from the h-list because they are
recoverable from F (XI: error O(b/√N), t11:845). Real dimension 1+2J+2(K−J) = 2K+1.

**Decoder** (t10:688–702): reconstruct `p_t^{K}(x_i) = \rho_N+ \sum_{0<|n|\le K} e^{-\lambda_{N,n}t}\widehat h_ne^{inx_i}`,
insert in (1), "with a positive-semidefinite projection if needed", start the Gaussian at the recorded slow-mode values.
Output law: \(\widehat{\mathsf G}^{M_{N,K,b}(\eta)}\).

**Conditioning** (t10:860–878; t09:937–967): with σ-fields of η_τ and of M(η_τ),
```
\mathsf P_N^{\mathrm{full}} = \operatorname{Law}( \mathbf F_N^{\mathrm{future}} \mid\eta_\tau),   \mathsf P_N^{\mathrm{macro}} = \operatorname{Law}( \mathbf F_N^{\mathrm{future}} \mid M_{N,K,b}(\eta_\tau)).
```
By the Markov property P^full = P_N^{η_τ} "regardless of how the state \(\eta_\tau\) was prepared" (t11:940–949).
**[audit]** P^macro, unlike P^full, depends on the initial law μ_0 (it mixes P^{η_τ} over Law(η_τ | M) under μ_0).

**Waiting time τ**: macroscopic time (units where λ_{N,n}≈n²) between the preparation at time 0 (any law μ_0) and the
moment the full configuration η_τ is recorded and compressed; the forecast window is [τ, τ+T].

---

## 1. Investigation X (turn 10): verbatim theorem statements

### Theorem A (t10:385–414)
```
### Theorem A — Universal deterministic-start Gaussian prediction
Fix \(J\), a finite number of future times, and a finite forecast horizon \(T\).
For the finite-dimensional smooth-test distance \(d_3\) used in Investigation IX,
\[ \boxed{ \sup_{\xi\in\{0,1\}^N} d_3\!\left( \operatorname{Law}_\xi(\mathbf F_N^{\mathrm{future}}),
\operatorname{Law}(\mathbf X^{\mathrm{future}}) \right) \le C_{J,T}\left( N^{-1/2}+\frac{\log(2+N)}N \right). } \tag{2} \]
No hydrodynamic-profile convergence, local-equilibrium assumption, restriction on particle number, or regularity of the
initial configuration is required.
The Gaussian law is configuration-dependent through \(p^\xi\), so (2) is not yet a finite-dimensional closure theorem.
```

### Theorem B (t10:704–725)
```
### Theorem B — Uniform finite-\(N\) approximate sufficiency
For every deterministic current configuration \(\eta\),
\[ \boxed{ d_3\left( \operatorname{Law}_\eta(\mathbf F_N^{\mathrm{future}}), \widehat{\mathsf G}^{M_{N,K,b}(\eta)} \right)
\le C_{J,T} \left[ N^{-1/2} +\frac{\log(2+N)}N +b+K^{-2} \right]. } \tag{13} \]
This is uniform over all configurations, including deterministic configurations with no meaningful smooth hydrodynamic profile.
```
Consequence (t10:791–801): "A sufficient cutoff is \(K=O(\varepsilon^{-1/2})\) when \(N\) is large enough …"

### Theorem C (t10:854–903)
```
### Theorem C — Dynamically acquired conditional sufficiency
Let \(\mu_0^N\) be **any initial probability measure** on the microscopic configuration space. It may be a point mass, a
mixture of distant density profiles, or a correlated law that is not strongly Rayleigh.
Assume only that the subsequent SSEP clocks are independent of that initial preparation.
[P^full, P^macro as in §0]
Then
\[ \boxed{ \begin{aligned} \mathbb E_{\mu_0^N} d_3\left( \mathsf P_N^{\mathrm{full}}, \mathsf P_N^{\mathrm{macro}} \right)
\le C_{J,T}\bigg[ &N^{-1/2} +\frac{\log(2+N)}N+b\\ &+\frac{e^{-cK^2\tau}}{K^2} +\frac1{NK} \bigg]. \end{aligned} } \tag{19} \]
The constants are independent of the initial law, microscopic configuration, and conserved particle number.
This is the principal new theorem.
```
Acquisition law (t10:965–1013): `\mathcal E(N,K,b,\tau,T) = C_T[ N^{-1/2} +\frac{\log(2+N)}N+b +\frac{e^{-cK^2\tau}}{K^2} +\frac1{NK} ]` (21);
`\tau_{\mathrm{suff}}(K,\varepsilon) = \frac1{cK^2} \left[ \log\left(\frac{C}{\varepsilon K^2}\right) \right]_+` (22);
"For any fixed positive \(\tau\), a sufficient choice is `K\lesssim 4J+C_\tau\sqrt{\log(1/\varepsilon)}`" (23).
High probability (24): `\mathbb P_{\mu_0^N}[ d_3( \mathsf P_N^{\mathrm{full}}, \mathsf P_N^{\mathrm{macro}}) >a ] \le\frac{\Delta_N}{a}` (Markov).
X's intro gives the dimension as "\(O(\sqrt{\log(1/\varepsilon)/\tau})\) spectral coordinates … subject to the finite-system
error floor" (t10:270). X states its own limits: "Equation (22) gives a **sufficient** acquisition time. I have not proved a
matching minimax lower bound over every possible nonlinear macrostate." (t10:1021)

## 2. Investigation XI (turn 11): the certified form and verdict

### The bound (t11:367–389, verbatim)
```
\[ \boxed{ \begin{aligned} \mathbb E_{\mu_0^N} d_3\bigl( &\operatorname{Law}(\mathbf F_{\mathrm{future}}\mid\eta_\tau),\\
&\operatorname{Law}(\mathbf F_{\mathrm{future}}\mid M_{N,K,b}(\eta_\tau)) \bigr) \le C_{J,L,T}\left[ N^{-1/2}
+\frac{\log(2+N)}N +b +\frac{e^{-cK^2\tau}}{K^2} +\frac1{NK} \right]. \end{aligned} } \tag{1} \]
This holds for arbitrary initial probability laws on the finite configuration space, including point masses and correlated
mixtures, with constants independent of the initial law.
```
Four qualifications, verbatim (t11:393–396):
- "The forecast contains a **fixed finite number of future observations** of a fixed number of generator-selected slow modes. The proof does not establish an unrestricted continuous-path metric."
- "\(N\), \(J\), and \(K\) must satisfy the discrete spectral separation conditions, such as \(4J\le K\le N/8\)."
- "The result is an **averaged conditional-law estimate**, not uniform accuracy over every configuration reached at time \(\tau\)."
- "The reduced Gaussian dynamics constitute an **approximately autonomous predictive model**, not an exact Markov factor of the finite exclusion process."

XI restates A as (12) with C_{J,L,T} (t11:755–767) and B as (14) `\sup_\eta d_3( \mathsf P_N^\eta, \widehat{\mathsf G}^{M_{N,K,b}(\eta)}) \le C_{J,L,T} (N^{-1/2}+\frac{\log(2+N)}N+b+K^{-2})` (t11:863–873).

### Adversarial search in XI: what was tried
1. **Analytic: instantaneous mobility replacement** (t11:402–447). Q_N(η,0) = 0 for every 0/1 configuration, while exact A_N(η):
   alternating 1010… → λ_{N,1}→1; repeated 1100… → λ_{N,1}/2→1/2; contiguous half block `\frac N{\pi^2}\sin^2(2\pi/N)\sim4/N`;
   one particle ≤ C/N. Verdict: "These are **exact analytic counterexamples to uniform instantaneous mobility replacement**."
   They do not touch the time-integrated estimate. **[audit]** Rechecked: alternating gives A = 4κ_N sin²(π/N) = λ_{N,1} exactly.
2. **Numerical: exact finite-state generator** (t11:988–1003), N=8, t=0.005: alternating EA 0.93461 vs Q 0.02981; clustered
   0.40908 vs 0.01289; single particle 0.40259 vs 0.01015; repeated 1100 0.48233 vs 0.01515. **(iv)**: the code that prints
   these (t11:175–199, `record/code/t011_0408_7970ef16.unknown`) has a redacted output (t11:201–203); the first run failed
   ("Code execution state reset", t11:165–169). The "N=6 and N=8" exact-vs-Gaussian variance comparison (code t11:239–271)
   also has a redacted output (t11:273–275) and its numbers are never reported. **[audit, independent of the redacted
   output]** the alternating row agrees with first-order analysis: dEA/dt|₀ = −2κ_N A(0) gives 0.9497(1−2κ_N·0.005) ≈ 0.934;
   p_i = ½ ± ½e^{−4κ_N t} gives Q ≈ 2·0.9497·0.0157 ≈ 0.0298. The t=0 values A = 0.405 (block, single), 0.475 (1100)
   also bracket the reported numbers. This checks plausibility only.
3. **Near-Nyquist**: XI says this test "is algebraic" (t11:1005): an alias into low frequency needs two high frequencies,
   damped by λ ~ N². (The variables named `nearNy`/`near-nyq` in the code are the 1100 pattern, frequency N/4, not near N/2;
   the alternating pattern is the true Nyquist test.)
4. **Dilute** = single particle; **highly oscillatory** = alternating. No other families appear.

**Verdict** (t11:363–365, 1062–1093): "Outcome A: The central theorem survives, with qualifications … **I have not found a
counterexample to the finite-dimensional, smooth-test versions of Theorems A, B, or C**." Final: "**Theorem X survives the
adversarial audit in its restricted quantitative form.**" Readiness (t11:1039): "mathematically viable and sufficiently
justified to serve as a working theorem … not yet ready to submit as a claimed original result without an independently
checked manuscript formalizing the heat-kernel constants, multitime backward comparison, and discrete Fourier inequalities."
Corrections to X (t11:1011–1021): decoder "is not an exact finite-system Markov factor"; the acquisition law is "an **upper
bound on the information required by this particular encoder**"; result limited to "fixed finite-dimensional smooth tests".
Generalization conditions for other systems (t11:1049–1058): closed drift, self-averaging carré-du-champ, integrated
replacement, predictive spectral decay; "No generalization is proved here."

---

## 3. The structural SSEP fact: closed two-point equations (priority 2)

**X (t10:462–496), verbatim:**
```
c_{ij}(t) = \mathbb E_\xi[\eta_i(t)\eta_j(t)] - p_i^\xi(t)p_j^\xi(t), \qquad i\ne j.   At time zero, c_{ij}(0)=0.
The exact two-particle duality equation is
\partial_tc = L_N^{(2)}c - \kappa_N \mathbf1_{\{|i-j|=1\}} (p_i^\xi-p_j^\xi)^2,   (5)
where \(L_N^{(2)}\) is the two-particle exclusion generator. The source term is nonpositive.
```
**XI (t11:470–497)**: same equation with `\mathbf1_{\{i\sim j\}}`, "The sign, coefficient, and adjacency condition are
correct. In particular, \(c_{ij}(t)\le0\). This equation was rederived directly from the finite-state generator rather than
inferred from the previous proof." **[audit]** Verified: on an adjacent pair the independent-walk generator applied to p⊗p
contains κ_N[(p_{i+1})²−p_ip_{i+1}] + κ_N[p_i²−p_ip_{i+1}] = κ_N(p_{i+1}−p_i)², which the exclusion generator lacks. This is
standard SSEP self-duality (k-point functions evolve by k-particle exclusion); X/XI give no citation for it.

**Exact occupation identity** (XI t11:663–673): `\mathbb E_\xi(\eta_i-\eta_{i+1})^2 - 2p_i(1-p_i) ={}(p_{i+1}-p_i)(1-2p_i) -2c_{i,i+1}.`
(X's version, t10:565–575, only says the difference "is bounded by a one-site density gradient and a neighboring covariance".)

**How the future covariance depends on the initial configuration.** X's words (t10:268): "the future of a fixed set of slow
generator-selected modes is approximated by a Gaussian process whose drift is exact and whose covariance is determined by
the discrete heat evolution of that configuration." And (t10:410): "**from every deterministic microscopic state, the
collective stochastic forcing becomes approximately Gaussian, with a covariance determined by deterministic one-particle
diffusion.**" Exactness status:
- Drift: exact at finite N (L_N F = −Λ_N F; hence E_ξ F(t) = e^{−Λ_N t}F(ξ) exactly).
- p^ξ(t) = e^{tΔ_N}ξ: exact at finite N.
- Q^{N,ξ}(t) (1): exact as a **definition** from p^ξ, but it is only a surrogate. The true expected rate is
  E_ξA = Q^{N,ξ} + (κ_N/N)Σ_iΔφ_aΔφ_b[(p_{i+1}−p_i)(1−2p_i) − 2c_{i,i+1}]; the replacement error is integrated, not pointwise:
  `\sup_\xi \int_0^T \| \mathbb E_\xi A_N^N(\eta_t) - Q^{N,\xi}(t) \|_Fdt \le C_T\frac{\log(2+N)}N` (t10:577–591), and with the
  random fluctuation of A, `\sup_\xi \mathbb E_\xi\int_0^T \|A_N^N(\eta_t)-Q^{N,\xi}(t)\|_Fdt \le C_T( N^{-1/2}+\frac{\log(2+N)}N)` (11).
- **[audit, not stated in X/XI]** Because F has linear drift, the exact second moments are
  Cov_ξ(F(t)) = ∫_0^t e^{−Λ(t−s)} E_ξA(η_s) e^{−Λ(t−s)} ds and Cov_ξ(F(s),F(t)) = Cov_ξ(F(s)) e^{−Λ(t−s)}; with c(0)=0 and (5)
  driven only by p^ξ, the exact finite-N covariance of the future observed modes is a deterministic functional of the heat
  trajectory p^ξ(·). Only the *law* (beyond second moments) is approximate, and Q^{N,ξ} is the leading term of the covariance
  rate. The Gaussian is an asymptotic approximation with d_3 error C(N^{−1/2}+log N/N).

---

## 4. Proof skeleton of A, B, C with classification

| # | Step (location) | Class | Note |
|---|---|---|---|
| 1 | Point mass is strongly Rayleigh: generating polynomial `\prod_{i:\eta_i=1}z_i` is a real-stable monomial (t10:282–288) | (ii) | trivial |
| 2 | SSEP preserves SR, so Law_η(η_t) is SR for all t (t10:290–300) | (i) Borcea–Brändén–Liggett 2009 | X: "This is a known theorem, not a new discovery." Citation text from redacted web results |
| 3 | Lipschitz concentration for k-homogeneous SR: `\mathbb P(f-\mathbb Ef\ge a) \le e^{-a^2/(8k)}` (t11:581–591) | (i) Pemantle–Peres 2014, "Corollary 5.5" | the corollary number and wording come from a redacted web view (`turn147155view0`); not verifiable in the archive |
| 4 | Hamming-Lipschitz constant of A_ab is C_J/N (one bit touches two bonds) (t11:604–616) | (ii) | verified |
| 5 | `\operatorname{Var}_\xi(A_{ab}^N(\eta_t)) \le C_J/N`, `\operatorname{Var}_\xi(h_n(\eta_t))\le C/N`, uniform in ξ,t,n (t11:618–647) | (ii) from 3+4 using k ≤ N | verified |
| 6 | p^ξ solves the discrete heat equation (t11:462–466) | (i)/(ii) | exact |
| 7 | Gradient bound `|p_{i+1}^\xi(s)-p_i^\xi(s)| \le C\min(1,\frac1{N\sqrt s})` (t10:498–507; t11:501–512) | (iii) | standard (TV of adjacent heat-kernel translates); verified heuristically |
| 8 | Two-point equation (5) (t10:479–494; t11:480–497) | (i) standard duality; XI says rederived | source term verified (§3) |
| 9 | Reflected-separation bound `\sup_d\mathbb P_d(D_r\in\{1,N-1\}) \le C_T\min\{1,\frac1{N\sqrt r}\}` (t11:514–530; X's (7) at t10:511–525) | (iii) "follows … from the eigenfunction expansion" | X's (7) used `|X_r-Y_r|=1`; XI corrects to both endpoints {1,N−1} of the ring. C_T is T-dependent because the equilibrium mass ~1/N dominates late |
| 10 | Duhamel: `|c_{ij}(t)| \le \frac{C_T[1+\log(N^2t)]}{N\sqrt t}` for t ≥ N^{-2}; `\sup_{\xi,i\ne j}\int_0^T|c_{ij}(t)|\,dt \le C_T\frac{\log(2+N)}N` (t10:527–555; t11:536–569, split at s=N^{-2}, t/2) | (ii) | verified: the log comes from ∫_{N^{-2}}^{t/2} ds/s |
| 11 | Exact identity for E(η_i−η_{i+1})² (§3) and replacement estimate (10)/(11) | (ii) | verified; gradient term integrates to O(1/N) |
| 12 | Taylor expansion `\mathcal L_N g(F_N) = -\Lambda_NF_N\cdot\nabla g +\frac12A_N:\nabla^2g +R_N`, `\|R_N\|_\infty \le C_JN^{-3/2}\|D^3g\|_\infty` (t10:614–631; t11:704–731) | (ii) | verified: |ΔF| = O(N^{-3/2}), total rate O(N³) |
| 13 | Backward Gaussian semigroup keeps C³ bounds uniformly in start "because the drift is affine and the added Gaussian noise has covariance independent of the current state" (t11:735) | (ii)/(iii) | correct: D^k u = E[D^k g(e^{−Λs}x+Z)](e^{−Λs})^{⊗k}, contraction |
| 14 | Dynkin generator comparison, one time: `|\mathbb E_\xi g(F_N(t))-\mathbb E g(X_t)| \le C_{J,T}\|g\|_{C_b^3} [ \mathbb E_\xi\int_0^t\|A_N(\eta_s)-Q^{N,\xi}(s)\|_Fds +N^{-3/2} ]` (t11:737–749) | (i) standard semigroup-interpolation technique + (ii) | valid; only D² and D³ of g are used |
| 15 | Multi-time: "backward continuation between successive observation times gives the analogous estimate for joint tests" (t11:751) | (iii) | standard but not written; constant depends on L |
| 16 | Fourier truncation: weights have frequency support |ℓ| ≤ 2J; omitted pairs n+m ≡ ℓ (mod N) have both |n|,|m| > K−2J; `\int_0^T\|Q^{N,\eta}-Q^{N,\eta,K}\|_Fdt \le C_J\sum_{|n|>K-2J}\frac{|h_n(\eta)|^2}{\lambda_{N,n}} \le\frac{C_J}{K^2}` via λ_{N,n} ≥ cn² and Parseval `\sum_{n\ne0}|h_n|^2=\rho_N(1-\rho_N)\le1/4` (t10:727–781; t11:779–839) | (ii) | verified; linear term drops exactly since K > 2J; c = 4/π² works for λ ≥ cn² |
| 17 | Quantization contributes O(b), "uniformly in \(K\)", via `\sum_{n\ge1}\lambda_{N,n}^{-1}\le C` (t10:783; t11:841–855) | (iii) | plausible; detail not written |
| 18 | PSD projection nonexpansive relative to the true (PSD) covariance (t11:857–859) | (i) convex projection | correct |
| 19 | Dynamic acquisition: `\mathbb E_{\eta_0}h_n(\eta_\tau) = e^{-\lambda_{N,n}\tau}h_n(\eta_0)` (16), Var ≤ C/N (17), `\mathbb E_{\eta_0}|h_n(\eta_\tau)|^2 \le e^{-2\lambda_{N,n}\tau}|h_n(\eta_0)|^2 +\frac C N` (18), then (20) `\le C( \frac{e^{-cK^2\tau}}{K^2} +\frac1{NK})` (t10:819–931; t11:878–911) | (ii) | verified |
| 20 | Measurable-decoder step: conditional Jensen + triangle, `\mathbb E\,d_3( \mathsf P_N^{\mathrm{full}}, \mathsf P_N^{\mathrm{macro}}) \le 2\mathbb E\,d_3( \mathsf P_N^{\mathrm{full}}, \widehat{\mathsf G}^{M})` (t10:941–951; t11:951–978) | (ii) | valid (P^macro = E[P^full ∣ M]; Ĝ^M is M-measurable) |
| 21 | Arbitrary μ_0: average the uniform deterministic-start bound over ξ ~ μ_0, then apply step 20 under μ_0 (t11:928–982) | (ii) | valid in XI's order; see gap G1 for X's order |
| 22 | Numerical checks (t11:988–1003) | (iv) | redacted outputs |
| 23 | Prior-art/novelty (t10:1164–1178; t11:1027–1041) | (iv) | all citations come from redacted web searches ("Searched 18 websites", t10:208, etc.) |

X itself has no visible code; its five tool calls (t10:162–168, 192–194, 226–232) are redacted. None of its proofs cites a
number from them; the only figure is a chart labeled "Illustrative curve \(K^{-2}e^{-K^2\tau}\) at \(K=10\) … it depicts
the mechanism, not a measured SSEP error or a sharp theorem constant." (t10:1019).

### Gaps, unverified constants, circularity
- **G1 (ordering in X's Theorem C proof).** X writes: "This proves (19) for each deterministic initial configuration.
  Finally, integrate over any initial law \(\mu_0^N\)." (t10:953–955). Taken literally this is invalid: P^macro is computed
  under the initial law, and a mixture of the δ_{η_0}-versions of P^macro is not P^macro under μ_0. The valid route is XI §6:
  average E_ξ d_3(P^{η_τ}, Ĝ^{M(η_τ)}) over ξ (both objects are μ_0-independent), then apply Jensen/triangle under μ_0. The
  result stands; XI uses the correct order but does not flag X's wording.
- **G2 (constants).** None of c, C, C_T, C_{J,T}, C_{J,L,T}, C_τ is computed. **[audit]** From λ_{N,n} ≥ (4/π²)n² and
  |n| > K−2J ≥ K/2 (K ≥ 4J): e^{−2λ_{N,n}τ} ≤ e^{−(2/π²)K²τ}, so c = 2/π² is a valid (crude) choice; C_τ in (23) scales as
  (cτ)^{−1/2}. C_T in step 9 grows with T.
- **G3 (dominant term).** For N ≥ 2, log(2+N)/N and 1/(NK) are smaller than N^{−1/2}. The O(log N/N) correlation estimate
  only needs to be o(N^{−1/2}); it does not set the rate. The effective bound is C[N^{−1/2} + b + e^{−cK²τ}/K²], so accuracy
  ε needs N ≳ ε^{−2}, b ≲ ε.
- **G4 (upper bound only).** No lower bound on d_3(P^full, P^macro) is proved; the e^{−cK²τ}/K² term bounds this encoder's
  covariance-truncation error. X: "nonlinear covariance-response encoders could outperform direct spectral truncation"
  (t10:1023).
- **G5 (wording).** (23) says "a sufficient choice is K ≲ 4J+C_τ√log(1/ε)"; a sufficient choice needs K at least of that
  order (≳ or =). X's (7) one-endpoint slip corrected in XI. X writes C_{J,T}, omitting the L-dependence.
- **G6 (sketched steps).** Steps 7, 9, 15, 17 are asserted or sketched; XI itself lists "heat-kernel constants, multitime
  backward comparison, and discrete Fourier inequalities" as unformalized.
- **G7 (refined form of B used in C).** Theorem C needs B in the tail-sum form d_3 ≤ C[N^{−1/2}+log N/N+b+Σ_{|n|>K−2J}|h_n(η)|²/λ_{N,n}],
  not the stated K^{−2} form; X invokes (14) for this ("Apply the spectral-tail estimate (14) to the actual configuration").
  Linear in the tail sum, so expectation passes through. Implicit but sound.
- **G8 (independence of the audit).** XI's assignment asks that "A reviewer must work independently from the proposed proof"
  (t11:34). XI is the same model in the same conversation; no separate reviewer output is visible; its 18 tool outputs are
  redacted. The "independent refuter" is a self-audit.
- **Circularity:** none found. A uses only steps 1–15; B uses A plus 16–18; C uses B (tail form) plus 19–21. No step assumes
  a later conclusion.
- **Not claimed:** exact Markov closure; total variation or path-space convergence; pointwise (every η_τ) improvement; minimal
  dimension; any system other than 1D SSEP on the ring.

---

## 5. Investigation IX (turn 9): the base X corrects

Setting (t09:308–324): initial law `\bigotimes_i\operatorname{Bernoulli}(u_0(x_i))` with `\int_{\mathbb T}u_0=\frac12,\ \delta\le u_0\le1-\delta,\ \|u_0-\tfrac12\|_{H^s}\le R`,
s ≥ 6. Gaussian with `d\langle M_a,M_b\rangle_t = Q_{ab}(\tau+t)\,dt,\ Q_{ab}(s)= 2\int_{\mathbb T} \chi(u_s(x))\phi_a'(x)\phi_b'(x)\,dx`,
X_0 = F_N(η). **Theorem A** (t09:411–442): `\mathbb E_{\eta\sim\mu_\tau^N} d_3\!\left( \mathsf P_N^\eta, \mathsf G_{N,u_0}^{\eta} \right) \le\frac C{\sqrt N}`,
and `\mu_\tau^N\{ d_3(\mathsf P_N^\eta,\mathsf G_{N,u_0}^{\eta})>a \} \le\frac C{a\sqrt N}`. **Theorem B** (t09:969–990):
`\mathbb E_{\mu_\tau^N} d_3( \mathsf P_N^{\mathrm{full}}, \mathsf P_N^{\mathrm{macro}}) \le C[ N^{-1/2}+b + R^2(K+1)^{-(s+2)} e^{-(K+1)^2\tau}]`,
for the encoder `\mathcal M_{N,K,b}(\eta) = ( Q_bF_N(\eta),\ Q_b\widehat h_1(\eta),\ldots, Q_b\widehat h_K(\eta))` (t09:845–856),
with continuum eigenvalues e^{−n²r} in the decoder. Resource law (t09:1075–1126): `K\asymp \sqrt{\frac{\log(1/\varepsilon)}{\tau}},\ b\asymp\varepsilon,\ N\gtrsim\varepsilon^{-2}`,
`2J+2(K-J) = O(\sqrt{\log(1/\varepsilon)})` real coordinates, `B=O((\log(1/\varepsilon))^{3/2})` bits, plus O(J log N) bits for
the uncentered F if N grows. Mechanism: SR preservation + Pemantle–Peres for Var(A) ≤ C_J/N; pointwise `|c_{ij}(t)|\le\frac{C_{R,T}}N`
(t09:602–609), which **relies on smooth product initial marginals** (|p_{i+1}−p_i| ≤ C_R/N); X shows this fails for organized
deterministic starts and replaces it by the integrated O(log N/N) bound. IX also audited VIII: the conditional-resampling
coupling "does **not** extend unchanged to observations made at time \(\tau>0\), because the evolved occupations are
correlated" (t09:1244), and Gess–Konarovskyi path-space results do not give a theorem conditioned on the full configuration.
IX §7: no fixed finite set of coarse coordinates is exactly sufficient across a smooth preparation class (nonlinear χ).

---

## 6. Turns 4–8 (priority 3)

### (a) Turn 4, Investigation IV: unobserved density modes set the future noise of observed modes
Setting: continuum nonequilibrium SSEP fluctuation field `d\mathcal Y_t = \partial_x^2\mathcal Y_t\,dt + \partial_x\left(\sqrt{2\chi(u(t,x))}\,dW_t\right)`,
χ(u) = u(1−u), normalized dx/2π (t04:263–285; cited as established theory). Example: `u_0^{(k)}(x)=\frac12+a\cos(kx)`,
`u_0^{(\ell)}=\frac12+a\cos(\ell x)`, k,ℓ > 2J (t04:301–321). Projected means vanish for all t; identical initial laws
`(X_1(0),\ldots,X_{2J}(0)) \sim \mathcal N\left( 0, \left(\frac14-\frac{a^2}{2}\right)I_{2J} \right)` (2). First sine mode:
`q_k(t)=\frac12-a^2e^{-2k^2t}` (3), `V_k(t)= \frac14-\frac{a^2}{2}e^{-2t} - a^2\frac{e^{-2t}-e^{-2k^2t}}{2(k^2-1)}` (4), and for 1<k<ℓ
`V_\ell(t)-V_k(t) = a^2\int_0^t e^{-2(t-s)} \left(e^{-2k^2s}-e^{-2\ell^2s}\right)ds >0` at every t>0 (5). **[audit]** (3)–(5) rechecked.
**Theorem — Infinite-dimensional predictive-mobility obstruction** (t04:555–572): "For every finite \(d\), there is no
continuous mapping \(P:\mathcal U\to\mathbb R^d\) such that … The value \(P(u_0)\) [and] The complete initial joint probability
law of the selected fluctuation modes … determine a common future law for the selected fluctuation modes for every profile in
\(\mathcal U\)." Proof (ii): family `u_0^{\mathbf a}=\frac12+\sum_{r=1}^M a_r\cos(k_rx)` on a positive sphere Σa_r² = R²;
`q_{\mathbf a}(t) = \frac12-\sum_{r=1}^M a_r^2e^{-2k_r^2t}` (8); linear independence of exponentials makes P injective on an
(M−1)-manifold; invariance of domain gives a contradiction for M−1 > d. Missing information = spectral measure
`\nu_{\mathbf a} = \sum_{r=1}^M a_r^2\delta_{k_r^2}` with `q_{\mathbf a}(t) = \frac12-\int_0^\infty e^{-2\lambda t}\,\nu_{\mathbf a}(d\lambda)` (9)–(10),
i.e. a Laplace transform of the omitted power spectrum; moments obey `\dot M_r(t)=-2M_{r+1}(t)` (13), so the current mobility
does not close. Microscopic transfer rests on cited fluctuation theory (i); citations from redacted searches (iv).

### (b) Turn 5, Investigation V: affine mobility iff finite-dimensional (homogeneous case)
Setting (t05:237–310): Gaussian model (1) with χ ∈ C³(I), χ>0; `Q_{ij}(u_t) = 2\int_{\mathbb T} \chi(u_t(x))\phi_i'(x)\phi_j'(x)\,dx`;
P continuous in the C^∞ Fréchet topology. **Theorem A** (t05:315–339), verbatim core: "The following are equivalent: **(i)**
The mobility \(\chi\) is affine throughout \(I\): \(\chi(u)=a+bu.\) **(ii)** There exists a finite-dimensional continuous
profile statistic \(P(u_0)\), together with the observed fluctuation coordinates, that determines their complete future
Gaussian laws for every smooth \(u_0\in\mathcal U_\rho\). **(iii)** The entire future covariance response \(u_0\mapsto
\bigl(Q_{ij}(e^{t\Delta}u_0)\bigr)_{i,j,\ t\ge0}\) factors through a continuous map into some fixed finite-dimensional
Euclidean space." Proof idea: (⇐ affine) Q is affine in the density coefficients with |n| ≤ 2J, which evolve as
`\dot z_n=-n^2z_n` (exact finite Markov completion (3)–(4)). (⇒) Lemma 1: nonaffine χ on I has a background u_* with
`A_*=\int_{\mathbb T}w(x)\chi''(u_*(x))\,dx\ne0`, w = 1+cos 2x (curvature anywhere in I suffices, not only at ρ; explicit
case χ = χ_0+β(u−ρ)³ gives ∫wχ''(u_*) = 3βa ≠ 0, t05:660–698). Lemma 2: high-frequency perturbations
`u_*+\sum a_r\cos(Kn_rx)` sampled at t_j = τ_j/K² give Jacobian `\varepsilon A_* [e^{-2n_r^2\tau_j}] + O(\varepsilon^2)+o_K(1)` (7),
invertible; inverse function theorem + invariance of domain finish. All (ii). **Theorem B** (heterogeneous L = ∂_x(c∂_x),
affine χ with b ≠ 0, t05:786–797): finite completion "**if and only if** \(\dim\mathcal C<\infty\)", where
`\mathcal C = \operatorname{span} \left\{ E_\lambda w_{ij}: \lambda>0,\ 1\le i,j\le J \right\}`, w_ij = cφ_i'φ_j'. Counterexample
(t05:892–990): `c(x)= \frac{1+\varepsilon\cos x}{1+4\varepsilon\cos x}`, `\phi=\cos x+\varepsilon\cos(2x)` (∂_x(cφ') = −φ),
`w=\sin^2x(1+\varepsilon\cos x)(1+4\varepsilon\cos x)`; "L^mw has a pole of order 3m−1" at the complex zero of 1+4ε cos x, so
dim C = ∞. The unredacted tool output (`record/tool_outputs/t005_0217_8d96cafa.txt`) shows denominators (4ez+1)² and (4ez+1)⁵
for Lw, L²w, consistent with 3m−1 (verified pole-order recursion p → p+3).

### (c) Turn 6, Investigation VI: positive lower bound for 1D SSEP
**Theorem — Microscopic asymptotic predictive obstruction** (t06:555–598), verbatim core: "There exist two distinct smooth
nonequilibrium density profiles \(u_+,u_-\in\mathcal U\), both bounded away from zero and one, such that: **A.**
\(P(u_+)=P(u_-)\). **B.** Every retained microscopic slow-mode mean agrees asymptotically, and the complete joint initial
fluctuation vectors converge to exactly the same Gaussian law. **C.** At some \(t_*\in(\tau,T)\) …
`\lim_{N\to\infty} | \mathbb E_{\nu_{u_+}^N} \cos Y_N^{\phi_{1,s}}(t_*) - \mathbb E_{\nu_{u_-}^N} \cos Y_N^{\phi_{1,s}}(t_*) | \ge\delta_{d,J,\tau,T}>0.`
The strictly positive constant can be chosen independently of the particular continuous map \(P\)." Finite N:
`\delta_{d,J,\tau,T}-C_{u_+,u_-,T}N^{-1/2}` (8). Initial ensembles are product Bernoulli ν^N_{u_0} (not fixed particle number,
t06:421–423). Proof: M = d+2, k_r = rK (K>2J), `u_0^{\mathbf b}=\frac12+\sum_{r=1}^M\sqrt{b_r}\cos(k_rx)`, Σb_r = R²;
identical initial law `\mathcal N(0,(\frac14-\frac{R^2}{2})I_{2J})` by Lindeberg (10) (i); `V_{\mathbf b}(t) = \frac14-\frac{R^2}{2}e^{-2t} -\sum_{r=1}^M b_rH_{k_r}(t)`,
`H_k(t)= \frac{e^{-2t}-e^{-2k^2t}}{2(k^2-1)}` (12); H_{k_r} linearly independent ⇒ invertible A_{jr} = H_{k_r}(t_j), σ_* = σ_min(A);
Borsuk–Ulam on the unit sphere S^d of {Σv_r = 0} (i) gives b_± with P equal; `|V_{\mathbf b_+}(t_j)-V_{\mathbf b_-}(t_j)| \ge \frac{2r_0\sigma_*}{\sqrt M}`
(13); E cos X = e^{−V/2} gives the bound `\delta_{d,J,\tau,T} = \frac{e^{-1/8}r_0\sigma_*}{\sqrt M}` (14) (ii). Microscopic transfer:
Gess–Konarovskyi quantitative CLT, N^{−1/2} for smooth tests (i; citation from redacted search, iv). δ is positive but not
explicit (σ_* depends on chosen frequencies and times; t_* depends on P). Concrete certificate (t06:997–1048):
u = ½+0.2cos 3x vs ½+0.2cos 4x, V_3(0.1) ≈ 0.2319918, V_4(0.1) ≈ 0.2325881, cos-gap ≈ 0.00026545: matches the
**unredacted** output `t006_0246_e919a280.txt`. Stated limits: needs a stability/continuity assumption (injective one-mode code
for prime N, t06:327–351; small-digit loophole, t06:1118–1128); "does not supply a dimension-independent error floor"
(t06:1259).

### (d) Turn 7, Investigation VII: minimum predictive dimension
Limiting Gaussian model, `C^\tau_{u_0}(t) = \int_\tau^t e^{-\Lambda(t-s)} Q_{u_0}(s) e^{-\Lambda(t-s)}\,ds` (2),
metric `D_{\tau,T}(u,v)= \sup_{t\in[\tau,\tau+T]} \| C^\tau_u(t)-C^\tau_v(t) \|_F` (3), r = J(2J+1), and (4) d_ε = minimal d
over **continuous** encoders P: U→R^d with decoders achieving sup error ≤ ε (t07:425–562).
- **One fixed future time:** `d_0^{\mathrm{terminal}}\le r` (5); one real mode: ≤ 1 (exact; encoder = the terminal covariance).
- **Theorem 1, delayed (τ>0)** (t07:645–675): `c\sqrt{\log(1/\varepsilon)} \le d_\varepsilon(\tau,T;\mathcal U) \le C\sqrt{\log(1/\varepsilon)}` (6),
  equivalently `e^{-C(d+1)^2} \lesssim E_d(\tau,T) \lesssim e^{-c(d+1)^2}` (7), for U_δ, H^s balls and analytic balls.
  Upper: Fourier truncation, `D_{\tau,T}(u,\widehat u_K) \le C_JR_s^2 (K-2J)^{-2s} \frac{ e^{-[K^2+(K-2J)^2]\tau} }{ K^2+(K-2J)^2 }` (9), K = 2J+⌈C√log(C/ε)⌉.
  Lower (all continuous nonlinear encoders): M = d+r+2, band k_j = L(M+j), sampling spacing h = γ/(L²M²), Vandermonde in
  z_j = e^{−λ_jh} with |det V| ≥ e^{−CM²} (the factorial product cancels the M² log M loss, checked in VIII t08:409–417),
  diagonal factors ≥ cM^{−2}e^{−CτM²} from e^{−λ_jτ}, λ_j = 2k_j², so `\sigma_{\min}\ge M^{-2}e^{-C(1+\tau)M^2}` (13);
  Borsuk–Ulam on a sphere of dimension M−2 = d+r gives `E_d(\tau,T)\ge e^{-C(d+r+2)^2}` (ii). **[audit]** steps rechecked.
- **Theorem 2, from time 0** (t07:1008–1018): `c\log(1/\varepsilon) \le d_\varepsilon(0,T) \le C[\log(1/\varepsilon)]^2` (15).
  Upper: |Q_ij(z)| ≤ B_J on Re z>0 (16), cut at t_0 ≍ ε/B_J, O(log(1/ε)) dyadic intervals, Chebyshev degree p = O(log(1/ε))
  on each, `d=O_J([\log(1/\varepsilon)]^2)` (17). Lower (Proposition, t07:1151–1173): `E_d(0,T)\ge c(d+2)^{-5/2}e^{-C_s(d+2)}` (18),
  `d_\varepsilon(0,T) \ge c_s\log(1/\varepsilon) - O_s(\log\log(1/\varepsilon))` (19), from geometric frequencies k_j = R^j and a
  near-lower-triangular sampling matrix with stable inverse. "**The gap remains unresolved.**" Analytic class from 0:
  between √log and log (t07:1320). Direct Fourier from 0: `E_K^{\mathrm{Fourier}}(0,T) \le C_{J,s}R^2K^{-(2s+2)}` (20).
- **Theorem 3, total variation** (t07:1394–1434): `d_\varepsilon^{\mathrm{TV}}=\infty \qquad(0<\varepsilon<1/2)` (23), since distinct
  deterministic quadratic covariation makes continuous-path Gaussian laws mutually singular; noted as not transferable to
  finite N (laws mutually absolutely continuous, t07:1484–1486).
- Bits: delayed `B_\varepsilon = O\!\left(K\log(K/\varepsilon)\right) = O((\log(1/\varepsilon))^{3/2})` (24), lower `c\sqrt{\log(1/\varepsilon)}` (26).
- **Origin of √log:** upper, the Gaussian-in-frequency heat factor e^{−(K²+(K−2J)²)τ}, so error ε needs K²τ ≳ log(1/ε);
  lower, the same heat factor e^{−λ_jτ} on a band of M frequencies of size ~LM, plus Vandermonde conditioning e^{−CM²}, so
  E_d ≥ e^{−C d²}. All results are for the limiting Gaussian model; microscopic transfer is conditional on a uniform
  quantitative CLT (t07:1683–1710).

### (e) Turn 8, Investigation VIII: O(ε^{−2}) site observations, O(√log(1/ε)) coordinates
Experiment (t08:451–565): product Bernoulli start with u ∈ `\mathcal U_{s,R,\delta}` (s ≥ 12, chosen to meet the cited
path-space CLT's hypotheses); observe m equally spaced sites at time 0 (`\mathcal O_m`); target = conditional law of the
innovations `Z_{N,j}^{\tau}(t) = F_{N,j}(t) - e^{-\lambda_{N,j}(t-\tau)}F_{N,j}(\tau)` at fixed τ<t_1<…<t_L≤τ+T given `\mathcal O_m`;
risk `\mathcal R_{N,m}` = sup_u E_u sup_{g∈G} |E_u[g(Z)|O_m] − ∫g dP̂| with C³-bounded tests (4).
**Theorem — Sparse microscopic observation and learned stochastic closure** (t08:575–636), K < m/4, verbatim bound:
`\mathcal R_{N,m,K,b} \le C[ m^{-1/2} +Rm^{-s} +b + R^2K^{-s-2}e^{-cK^2\tau} + \sqrt{\frac mN} + N^{-1/2} ]` (5); lower bound
`\inf_{\widehat{\mathbb P}} \mathcal R_{N,m} \ge c_0m^{-1/2}` for N large relative to m² (6); hence `m_\varepsilon=\Theta(\varepsilon^{-2})` (7).
Sufficient scaling `K\asymp \sqrt{\frac{\log(1/\varepsilon)}{\tau}},\ b\asymp\varepsilon,\ m\asymp\varepsilon^{-2},\ N\gtrsim\varepsilon^{-4}` (8),
d = O(√log(1/ε)), B = O(log^{3/2}(1/ε)). Proof pieces:
- **ε^{−2}:** empirical DFT of m bits, `\operatorname{Var}(\widehat h_n)\le\frac1{4m}`, aliasing `|\mathbb E\widehat h_n-h_n| \le C_sRm^{-s}` (10);
  heat weighting makes `\mathbb E\sup_{t\ge\tau} \|\widehat h_t^K-h_t^K\|_2 \le C_\tau\left(m^{-1/2}+Rm^{-s}\right)` independent of K (12) (ii).
  Lower bound by Le Cam two-point (i): `u_\theta(x)= \frac12+(a_0+\theta)\cos(kx)`, KL ≤ C_δ m(θ_+−θ_−)² (20), θ_± = ±c/√m,
  variance `V_\theta^\tau(t) = \frac{1-e^{-2(t-\tau)}}4 - (a_0+\theta)^2 H_k^\tau(t)` (21) differs by ≥ c_1m^{−1/2} (needs a_0 > 0),
  test cos z; transfer `\ge \frac{c_2}{\sqrt m} - C\sqrt{\frac mN} - CN^{-1/2}` (23), so N ≥ C_0m² (hence N ~ ε^{−4} sufficient).
- **√(m/N) conditioning:** stirring coupling with resampled observed sites, `\mathbb E |F_N^\phi(\eta_t)-F_N^\phi(\eta'_t)|^2 \le C_\phi\frac mN` (16),
  "an **exact finite-\(N\)** inequality" (17) (ii; IX later notes it is valid only for time-0 product observations).
- **N^{−1/2}:** Gess–Konarovskyi October 2026 path-space preprint (arXiv 2610.13308) with "I=2, M_1=7, M_2=8" (t08:967–985):
  (i), but the parameter reading depends on redacted web views (iv).
- **√log origin:** the compression term R²K^{−s−2}e^{−cK²τ} (heat-semigroup tail of unresolved modes integrated through the
  innovation covariance, (15)); the polynomial factor is irrelevant at fixed τ, so K ~ √(log(1/ε)/τ).
- Also: noisy bits give `m_\varepsilon = \Theta\left( \frac1{(1-2p)^2\varepsilon^2} \right)` (28); finite bandwidth TV bound
  `\le C\sqrt L\,\frac{\gamma}{q_{\min}}` (29). Status table (t08:1452–1463): full-N conditioning "Not established" (later
  addressed by IX/X); minimal N "Not minimax-optimal".

---

## 7. Turns 1–3 (priority 4)

**Turn 1 (Investigation I).** For a compact metric space X with continuous semiflow U_t, define
`x\sim y \iff \lim_{t\to\infty}d(U_tx,U_ty)=0` (t01:621–627). Theorem 1 (t01:645–681): ∼ is a forward-invariant equivalence
relation, Q = X/∼ carries the induced evolution, and Q is compact Hausdorff metrizable "**if and only if** \(R\text{ is closed in
}X\times X\)" (stated as an application of quotient topology, not new). Theorem 2 (t01:787–811): for `\dot y=-y^q,\ \dot\theta=\omega+\varepsilon y^m`
on S¹×[0,1], a continuous autonomous phase quotient exists iff `m>q-1`; otherwise every continuous map to a Hausdorff space
identifying asymptotically equivalent states is constant. Controlling quantity: accumulated shear
`I(y_0)=\int_0^{y_0}\frac{h(y)}{g(y)}\,dy` (t01:1126); **[audit]** for h = εy^m, g = y^q it converges iff m > q−1, matching
Theorem 2. Conclusion: attraction, vanishing hidden influence and a continuous macroscopic quotient are distinct properties.

**Turn 2 (Investigation II).** Theorem (t02:380–411): for k-particle SSEP on a connected graph with n ≥ 3 vertices and
independent positive edge rates c, for Lebesgue-a.e. c the only strongly lumpable partitions (`T_t(f\circ P)=(\bar T_tf)\circ P`,
every initial law) are identity and one-state quotients if k ≠ n/2, plus the complement quotient `P(A)=\{A,V\setminus A\}` if
k = n/2. Positive part: `\mathcal L_cF_v=-F_{L_Gv}` and `\mathbb E[F_v(A_{t+s})\mid A_t] = e^{-\lambda s}F_v(A_t)` for Laplacian
eigenvectors (t02:567–600): autonomous conditional means, not autonomous laws. Unredacted outputs
(`t002_0090`, `t002_0101`) show small-graph scans consistent with the theorem (4 sites/2 particles: robust quotient sizes
[1,3,6]; 5 sites/2 particles: [1,10]).

**Turn 3 (Investigation III).** Theorem — Spectral-mode stochastic closure under delocalization (t03:514–640): weighted graphs
G_N, k_N/N → ρ ∈ (0,1), normalized eigenpair (λ_N, v_N), `\ell_N:=\frac{\max_i b_i}{W_N}\to0` (7) and
`d_N:= \frac{\max_{\{i,j\}\in E_N}|v_N(i)-v_N(j)|}{\sqrt N} \to0` (8). Under the uniform k_N-particle measure μ_N:
`\mathbb E_{\mu_N}a_N = \alpha_N := \frac{2k_N(N-k_N)}{N(N-1)}` (9), `\operatorname{Var}_{\mu_N}(a_N) \le \ell_N+\frac2N` (10); for OU
`dX_t=-X_t\,dt+\sqrt{2\chi}\,dB_t` (11), the averaged conditional bound
`\sup_{t\ge0} \mathbb E_{\mu_N} | \mathbb E_{\eta_0}[g(X_N(t))] -(K_tg)(F_N(\eta_0)) | \le \frac{\|g''\|_\infty}{4} ( \sqrt{\ell_N+\frac2N} +|\alpha_N-2\chi| ) + \frac{\|g'''\|_\infty}{18}d_N` (12);
and convergence to the OU limit for initial laws with bounded density relative to μ_N. Obstruction (t03:1015–): alternating vs
contiguous-block configurations have the same asymptotic coordinate but different noise strengths, so no fluctuation generator
is uniform over all microscopic initial states. This is the same generator-comparison template later used in IX–XI.

---

## 8. Origins of the two rates (for the synthesis)

- **e^{−cK²τ} (X/XI).** From the exact linear-statistic identity E_{η_0}h_n(η_τ) = e^{−λ_{N,n}τ}h_n(η_0) (one-particle heat
  semigroup on the ring; exact at finite N). In the covariance tail sum Σ_{|n|>K−2J}|h_n|²/λ_{N,n} the surviving initial
  amplitude enters squared, e^{−2λ_{N,n}τ} ≤ e^{−cK²τ} with c = 2/π² valid (see G2). The 1/K² is the time-integrated
  lifetime factor ∫_0^∞e^{−(λ_n+λ_m)t}dt ≤ 1/(λ_n+λ_m) plus Parseval Σ|h_n|² ≤ 1/4 (profile-free). The variance part
  (SR concentration, C/N per mode, Σ_{|n|>K−2J}1/λ_n ≲ 1/K) gives the 1/(NK) term. In IX the analogous term was
  R²(K+1)^{−(s+2)}e^{−(K+1)²τ} (Sobolev profile); X's gain is replacing R and s by Parseval.
- **√log(1/ε).** Everywhere (VII upper and lower, VIII, IX, X) it is the inversion of a Gaussian-in-frequency heat factor:
  e^{−cK²τ}/K² ≤ ε needs K ≳ √(log(1/ε)/(cτ)) (X (22)–(23); IX (24); VIII (8); VII (9)). Only VII proves a matching lower
  bound, and only for continuous encoders of the limiting Gaussian covariance trajectory (Borsuk–Ulam + Vandermonde e^{−CM²}
  + heat factor e^{−CτM²} on a frequency band of size ~M). For X/XI no lower bound is proved (G4).
- **O(ε^{−2}) site observations (VIII).** The parametric m^{−1/2} estimation error of heat-weighted empirical Fourier
  coefficients (variance 1/(4m) per coefficient, K-independent after heat weighting), matched by a Le Cam two-point lower
  bound. Separately, N^{−1/2} floors in VIII–XI require N ≳ ε^{−2} (IX, X) or the sufficient N ≳ ε^{−4} (VIII, from √(m/N)).
