---
title: Rotating Polarity, Even-Harmonic Blind Spots, and the Staircase Theorem
status: conditional-result
layer: acquisition
sources:
  - Independent theoretical continuation (2026-11-15, "Rotating polarity and the staircase theorem")
  - engine/canon_geom/tests/test_source_map_claims_7_12_A2_A7.py
  - engine/canon_geom/tests/test_source_map_claims_43_51.py
  - theory/dynamics/mediated-relations-and-reflection-memory.md
  - Nowak (Generalized Binary Search); Russo & Zou (2016); Massart (1990); Golovin & Krause (2011); Shalizi & Crutchfield (2001)
breaks_ceilings: []
---

# Rotating Polarity, Even-Harmonic Blind Spots, and the Staircase Theorem

**Plain words.** A rotating half-circle polarity instrument gives a genuine **exponential adaptive query speedup** on persistent angular states ($k$ adaptive queries vs. $\ge 2^k/2$ nonadaptive queries), but it has four sharp mathematical guardrails: (1) half-circle counts are permanently blind to **all nonzero even angular harmonics**; (2) optimal early routing queries can have **zero** immediate target mutual information (addressing), while synergy alone (parity) gives zero adaptive speedup; (3) cheap $O(\log N)$ interrogation does not imply cheap discovery of unknown response labels ($\ge N(1 - 2\delta)$ worst case); and (4) under matched conditional kernels and costs, 45° legs alone give no acquisition advantage over a generic instrument without a physical mechanism that makes a consequential query cheaper or newly accessible.

**Proof status.** Theorems 1–7 below have complete hand proofs from the 2026-11-15 continuation (with finite half-circle nullspace checks in [`test_source_map_claims_7_12_A2_A7.py`](../../engine/canon_geom/tests/test_source_map_claims_7_12_A2_A7.py) and [`test_source_map_claims_43_51.py`](../../engine/canon_geom/tests/test_source_map_claims_43_51.py)). None is Lean-checked and none is canon.

---

## 1. Access Models & Balanced Orientations (Theorems 1–3)

Fix a measurable $A$-space $\Omega_A$ with angular coordinate $\Theta(X) \in \mathbb{S}^1$ and half-open half-circle $H_\alpha = [\alpha - \pi/2, \alpha + \pi/2) \pmod{2\pi}$, $B_\alpha(X) = \mathbf{1}\{\Theta(X) \in H_\alpha\}$, $p_\mu(\alpha) = \mathbb{E}_\mu B_\alpha$. Keep four access models strictly separate: (1) single persistent-object queries, (2) fresh iid population sampling, (3) empirical/ideal population counts, and (4) conditional queries $\mu(\cdot \mid C)$ with context-reach cost explicitly charged.

- **Theorem 1 (Existence of balance):** If the angular marginal of $\mu$ is nonatomic, $p_\mu$ is continuous and $p_\mu(\alpha + \pi) = 1 - p_\mu(\alpha)$, so some $\alpha$ satisfies $p_\mu(\alpha) = 1/2$. (Balance need not be unique, and population balance does not imply hypothesis-space splitting.)
- **Theorem 2 (Exact 1-bit information):** For discrete hypothesis $Z$ with prior $\pi$, $p_z = p_{\mu_z}(\alpha)$, $\bar{p} = \sum_z \pi_z p_z$:
  $$I(Z; B_\alpha) = h_2(\bar{p}) - \sum_z \pi_z h_2(p_z) \le 1\text{ bit}.$$
  Under bit-flip noise $\eta < 1/2$, $I \le 1 - h_2(\eta)$.
- **Theorem 3 (Uniform estimation over all orientations — DKW/Massart):** From $n$ iid retained angles $\Theta_1, \dots, \Theta_n$,
  $$\Pr\!\left\{\sup_\alpha |\widehat{p}_n(\alpha) - p_\mu(\alpha)| > \epsilon\right\} \le 2 e^{-n\epsilon^2 / 2},$$
  and sweeping the $2n$ crossing events finds $\widehat{\alpha}$ with $|\widehat{p}_n(\widehat{\alpha}) - 1/2| \le \frac{1}{2n}$ in $O(n \log n)$ time. For adaptively chosen rare contexts $C$ with mass $\mu(C) > \epsilon_0$, conditional error is amplified by $\frac{2\epsilon_0}{\mu(C) - \epsilon_0}$.

---

## 2. Even-Harmonic Blind Spot (Theorem 4)

For $f \in L^2([0, 2\pi])$ and $p(\alpha) = \int_{-\pi/2}^{\pi/2} f(\alpha + t)\,dt$, Fourier coefficients satisfy:

$$\widehat{p}_0 = \frac{1}{2}, \qquad \widehat{p}_n = m_n \widehat{f}_n, \qquad m_n = \frac{2\sin(n\pi/2)}{n} \quad (n \neq 0).$$

- **Every nonzero even angular harmonic ($n = \pm 2, \pm 4, \dots$) has $m_n = 0$ and is permanently invisible.**
- The smooth positive laws $f_\pm(\theta) = \frac{1 \pm a\cos 2\theta}{2\pi}$ ($0 < a < 1$) give $p_\pm(\alpha) = 1/2$ at **every** orientation $\alpha$. By induction on the transcript, **no adaptive sequence of fresh half-circle Bernoulli readings can distinguish $f_+$ from $f_-$**.
- Breaking this blind spot requires an additional declared resource: variable-aperture sectors ($\beta / (2\pi)$ irrational), joint same-object readings $(B_\alpha(X), B_\beta(X))$, offset half-planes, conditional tags, or direct second-harmonic probes ($\mathbb{E}_{f_\pm}\cos 2\Theta = \pm a/2$).

---

## 3. Exact Staircase Theorem & Exponential Angular Adaptivity Gap (Theorems 5–6)

- **Theorem 5 (Exact adaptive depth — iff domain):** On a finite persistent state space $\mathcal{X}$ with noiseless binary queries $\mathcal{Q}$ and target $g: \mathcal{X} \to \mathcal{Y}$, finite-depth zero-error identification exists **if and only if** every target-discordant pair $(x, x')$ ($g(x) \neq g(x')$) is separated by some $q \in \mathcal{Q}$, with exact worst-case adaptive depth given by the minimax tree recurrence $D(S) = 1 + \min_{q \in \mathcal{Q}} \max_b D(S_b)$ ($D(S) = 0$ when $g$ is constant on $S$). Nonadaptive exact cover satisfies $N_{\text{fixed}} \le 2^{D(\mathcal{X})} - 1$.
- **Theorem 6 (Rotating axle staircase — exponential adaptivity gap):** For $N = 2^k \ge 2$ equally spaced persistent angular candidates under noiseless half-circle queries:
  1. **Adaptive worst-case depth is exactly $k = \log_2 N$** (halving the surviving arc at each step).
  2. **Nonadaptive exact identification requires $m \ge N/2$ orientations** (each orientation adds 2 endpoints, yielding at most $2m$ distinct signatures around the circle).
  3. Under a uniform index, nonadaptive randomized error $\le \delta$ requires $m \ge (1 - \delta) N / 2$.
  With independent flip noise $\eta < 1/2$, majority voting over $r \ge \frac{\ln(k/\delta)}{2(1/2 - \eta)^2}$ repeats per step gives total error $\le \delta$ at cost $kr$.

---

## 4. Routing vs. Synergy, Context Depletion, and Discovery Bounds

- **Addressing (routing with zero target MI):** For $m = 2^\ell$ fair bits $V_0, \dots, V_{m-1}$, uniform address $J$, and target $Y = V_J$, adaptive querying costs $\ell + 1$ even though **every address prefix has $I(Y; \text{prefix}) = 0$**; nonadaptive exact cost is $m + \ell$ (and error $\delta$ still needs $s \ge m(1 - 2\delta)$ data queries). Thus greedy target-MI maximization can fail badly.
- **Parity (synergy without adaptive gain):** For $Y = X_1 \oplus \cdots \oplus X_k$, both adaptive and nonadaptive exact complexity equal $k$. Synergy alone does not create an adaptive speedup.
- **Rare-context depletion:** A $k$-step chain with nested context probabilities $p_j = 2^{-j}$ still costs $O(2^k \log(k/\delta))$ raw passive draws under rejection sampling; weak margins $\Delta_j = 2^{-j}$ cost $O(4^k \log(k/\delta))$ accepted samples.
- **Discovery lower bound:** Even with $O(\log N)$ adaptive localization of $N$ angular states, learning an arbitrary unknown label map $g: \{1, \dots, N\} \to \{0, 1\}$ to error $\le \delta$ requires at least $s \ge N(1 - 2\delta)$ labeled states in the worst case.

---

## 5. Matched-Access Simulation Obstruction for 45° Setpoints (Theorem 7)

Both canonical setpoints $P_r = (D, \theta, h)$ and $P_v = (r, \theta, 1 - r)$ share the **same angle $\theta$**, so ordinary half-circle polarity queries duplicate identically: $B_\alpha(P) = B_\alpha(P_r) = B_\alpha(P_v)$.

- **Theorem 7 (Matched-access simulation obstruction):** If a generic instrument can simulate every conditional observation kernel of a cone instrument at no greater resource cost (including pilot acquisition, context filtering, noise, and setpoint access), then every adaptive cone strategy is simulated with identical transcript/error distribution and no greater expected cost.
- **Consequence for Obelisk:** The 45° geometry supplies exact relational coordinates $(a, b, \theta)$ and equal leg lengths, but a **cone-specific acquisition advantage** requires a physical or structural mechanism (e.g., native joint setpoint couplings, shared roughness prior $L$, or cheaper simultaneous access) that makes consequential queries cheaper, better conditioned, or newly accessible relative to the comparator.
