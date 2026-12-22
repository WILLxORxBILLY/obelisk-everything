# Obelisk Boundary-Cone Dynamics — Part 4: The Closed Governing Law & Handoff Package

> [!NOTE]
> **Status:** Complete, verified local package ready for delivery to the Obelisk head research agent.  
> **Scope:** Strictly synthetic and dimensionless (`W-083`). No empirical holdout data was opened or fitted.  
> **Verification:** Executed locally via Python 3.13 on [`obelisk_testbed_v3.py`](file:///Users/wrm/Downloads/obelisk_testbed_v3.py) (32 ring and 64-patch cone runs; maximum energy residual $5.2 \times 10^{-16}$; zero constraint violations).

---

## 1. Executive Summary & Synthesis Across Parts 1–4

This package closes the theoretical and numerical investigation into how Obelisk boundary dynamics move beyond the classical 1925 binary Ising model on the $A$-cone surface ($\partial A$).

1. **Part 1 (Mathematical Landscape):** Established the Gram overlap kernel $\mathcal{K}$, the Kernel Ridge Regression equivalence (dissipation $= \lambda$), the free-riding trap under linear reflection, and the proof that pure cooperative loops cannot cycle on their own.
2. **Part 2 (Geometry & Bridging, `A+`):** Locked in the 3D Euclidean cone surface ($\tan\alpha = 1$, $D = 1 - y \in [0, 2]$) while preserving Minkowski standing levels $\tau$, reconciled the repository loop orientation ($0^\circ \to 270^\circ \to 180^\circ \to 90^\circ$), and established broad-tent neighborhood bridging ($B$).
3. **Part 3 (`W-082` Opposition & Cone Normalization):** Proved that Spin-1 opposition ($O_1$: constructive $+1$, oppositional $-1$, apathy $0$) is the unique mechanism producing all three $L_2\text{-}L_3$ regimes (build-up, deadlock, active erosion), introduced the cone-normalized one-sided log-ratio vertical band keeping the apex alive, and measured the 6.25% apex bridge span jump.
4. **Part 4 (Closed Governing Law — This Deliverable):** Incorporates the owner's conceptual rulings on **seam contestation**, **plastic vs. crystal structure**, and **exhaustion-driven silent decoupling**. Opposition nucleates at exposed boundary seams rather than attacking the solid core; contested ground stays plastic and high-temperature while uncontested ground crystallizes; when one side is outworked, it silently decouples and migrates energy toward higher-return margins. This removes the need for arbitrary global budgets or external moment fields to sustain boundary activity.

---

## 2. Owner Rulings Registry (2026-11-07 through 2026-11-12)

All governing design decisions in this specification trace directly to explicit rulings by Billy:

| Date | Ruling | Mathematical Consequence |
| :--- | :--- | :--- |
| 2026-11-07 | **3D Euclidean cone boundary** for wave casting; Minkowski inner product preserved for standing $\tau$. | Surface metric distance $d_{pq}$ and area $d\mu = \sqrt{2}\, D\, dD\, d\varphi$; exact foot-point link $\xi^2 = 2\sqrt{2}\, d\, D_s$. |
| 2026-11-09 | **Loop orientation** is $0^\circ \to 270^\circ \to 180^\circ \to 90^\circ$ (outer $\to$ input $\to$ inner $\to$ output). | Rotating wave angular velocity $\omega < 0$ in standard polar angle $\varphi$. |
| 2026-11-11 | **Domain independence (`W-083`)** and **shared activation (`W-082`)**. | All variables dimensionless; $L_2 = (M^+ + M^-)/N$ counts both constructive and oppositional casts. |
| 2026-11-12 | **The Boundary Wedge:** Opposition declines to amplify shared core facts and instead pulls on shaky threads at adjacent margins. | Oppositional return $R^-$ reflects off the **plastic fraction $\pi_p = p_p / (\sigma_p + s_0)$** only, never off settled crystal $c_p$. |
| 2026-11-12 | **The Hot Seam:** Defenders contest the attacked seam, creating high-temperature zones where both camps collide to shape plastic ground. | Collision heat $H_p = E^+_p E^-_p$ suppresses crystallization gate $q_p$ and drives local fatigue $h^{\pm}$. |
| 2026-11-12 | **No White Flags / Silent Decoupling:** Ceremonious surrender draws fatal attention to remaining cores; outworked sides quietly pivot away to higher-return ground. | Conserved migration $\text{flow}_{ij} \propto \max(0, m_i - m_j)$ shifts cast energy away from exhausted seams; uncontested ground freezes into crystal $c_p$. |

---

## 3. The Closed Unified Governing Law (`W-083` Dimensionless)

Implemented and verified in [`obelisk_testbed_v3.py`](file:///Users/wrm/Downloads/obelisk_testbed_v3.py).

### 3.1 State Space
- **Lattice Sites $i$** (distributed uniformly in spatial area across departure shells $d_i \in \{0.15, 0.50\}$):
  - $u_i^+ \in [0, 1]$: Constructive activation.
  - $u_i^- \in [0, 1]$: Oppositional activation, subject to the **Spin-1 simplex invariant**:
    $$u_i^+ + u_i^- \le 1$$
    where $\text{free}_i = 1 - u_i^+ - u_i^-$ is the uncommitted/apathetic fraction.
  - $h_i^+, h_i^- \ge 0$: Local fatigue / exhaustion reservoirs.
- **Surface Patches $p \in \partial A$** (64 patches: 8 depth rings $\times$ 8 azimuthal sectors):
  - $p_p \ge 0$: **Plastic structure** (new, contested, malleable, directly erodible).
  - $c_p \ge 0$: **Crystal structure** (consolidated, low-maintenance, shielded from direct oppositional erosion).
  - Total structure $\sigma_p = p_p + c_p$, with plastic fraction $\pi_p = \frac{p_p}{\sigma_p + s_0}$.

### 3.2 Optics, Irradiance & Cone Normalization
1. **Gaussian Footprint Kernel:**
   $$a(d_i) = a_0 + d_i \tan\beta, \qquad K_{0, ip} = \frac{\exp\!\big(-d_{\text{cone}}(i,p)^2 / (2 a(d_i)^2)\big)\, \text{area}_p}{\max\!\big(\sum_q \exp(\dots)\,\text{area}_q,\; 2\pi a(d_i)^2\big)}$$
   Footprints that spill past the apex or base lose power rather than artificially concentrating at the tip.
2. **Bidirectional Irradiance:**
   $$E_p^{\pm} = \frac{1}{\text{area}_p} \sum_i e^{-\kappa d_i} n_i\, u_i^{\pm}\, K_{0, ip}$$
   where $n_i = \text{area}_{\text{foot}(i)} / \bar{\text{area}}$ enforces uniform spatial density.
3. **Hill Reflectance & One-Sided Vertical Band:**
   $$\rho(\sigma_p) = \rho_{\min} + (\rho_{\max} - \rho_{\min}) \frac{\sigma_p^2}{\sigma_p^2 + 1}$$
   To preserve the cone's natural $D$-taper without killing the apex, a one-sided log-ratio penalty activates only when a ring exceeds its neighbor beyond tolerances ($\tau_{\text{up}} = 0.2$, $\tau_{\text{dn}} = 0.5$):
   $$\text{ex}_p = \max\!\big(0, \ln(\sigma_p + s_0) - \ln(\sigma_{\text{below}} + s_0) - \tau_{\text{up}}\big) + \max\!\big(0, \ln(\sigma_p + s_0) - \ln(\sigma_{\text{above}} + s_0) - \tau_{\text{dn}}\big)$$
   $$\rho_{\text{eff}, p} = \frac{\rho(\sigma_p)}{1 + (\text{ex}_p / g_V)^{m_V}} \cdot \chi_p$$
   where $\chi_p$ is the optional broad-tent bridging factor (span form $\chi_p = \chi_0 + (1 - \chi_0)\,\text{span}^2\,\mathbb{I}[E^+_p > E_{\text{on}}]$).

### 3.3 Seam Contestation, Return & Marginal Return
1. **Collision Temperature (Heat):**
   $$\text{heat}_p = E_p^+ E_p^-, \qquad H_i = \sum_p K_{0, ip}\, \text{heat}_p$$
2. **Asymmetric Own-Cast Return (The Wedge Law):**
   $$R_i^+ = e^{-2\kappa d_i} \sum_p K_{0, ip} \frac{\rho_{\text{eff}, p}}{1 + \zeta E_p^-}, \qquad R_i^- = e^{-2\kappa d_i} \sum_p K_{0, ip} \frac{\rho_p\, \pi_p}{1 + \zeta E_p^+}$$
   Opposers receive return **only** where plastic ground exists ($\pi_p$) and are damped by active defense ($\zeta E_p^+$).
3. **Marginal Return & Fatigue Accumulation:**
   $$m_i^+ = R_i^+ \big(a^+ + w\,(K_0 E^+)_i\big) - \theta - \eta^+ h_i^+ + b_c (\sigma_{\text{up}} - \sigma)_{i}$$
   $$m_i^- = R_i^- \big(a^- + w\,(K_0 E^-)_i\big) - \theta - \eta^- h_i^-$$
   $$\dot{h}_i^{\pm} = \frac{z_h H_i u_i^{\pm} - h_i^{\pm}}{T_h}$$

### 3.4 Activation & Energy-Seeking Migration
$$\dot{u}_i^{\pm} = \frac{1}{\varepsilon}\Big[\text{free}_i\, S\!\Big(\frac{m_i^{\pm}}{\Delta}\Big)\, \text{cap}^{\pm} - u_i^{\pm}\Big(1 - S\!\Big(\frac{m_i^{\pm}}{\Delta}\Big)\Big)\Big] + \frac{1}{n_i}\sum_j \big(\text{flow}_{ij}^{\pm} - \text{flow}_{ji}^{\pm}\big)$$
where:
- $\text{cap}^{\pm} = \max\!\big(0,\, 1 - \frac{\sum_j n_j u_j^{\pm}}{C^{\pm}\sum_j n_j}\big)$ bounds each side's total capacity.
- Conserved migration flows along the adjacency graph $A_s$ up the marginal-return gradient:
  $$\text{flow}_{ij}^{\pm} = \mu\, A_{s, ij} \max(0, m_i^{\pm} - m_j^{\pm})\, n_j u_j^{\pm}\, \text{free}_i$$

### 3.5 Plasticity, Crystallization & Softening PDEs
1. **Uncontested Hold Gate:**
   $$\text{hold}_p = \frac{E_p^+}{E_p^+ + E_h}, \qquad q_p = \frac{\text{hold}_p}{1 + (E_p^- / E_q)^2}$$
2. **Abandonment & Neighbor Exposure Softening:**
   $$\text{expo}_p = \frac{\sum_{j \in N(p)} \max(0, \sigma_p - \sigma_j)}{\deg(p)\,(\sigma_p + s_0)}, \qquad \text{soft}_p = \mu_s (1 - \text{hold}_p) + \mu_x\, \text{expo}_p$$
3. **Structure Evolution:**
   $$\partial_t p_p = k\,(1 - \rho_{\text{eff}, p})\, E_p^+ - k_-\, (1 - \rho_p)\, E_p^-\, p_p - p_p - k_c\, q_p\, p_p + \text{soft}_p\, c_p + D_\sigma \Delta_{\partial A} p_p$$
   $$\partial_t c_p = k_c\, q_p\, p_p - \text{soft}_p\, c_p - \mu_c\, c_p$$

---

## 4. Verified Numerical Results (`obelisk_testbed_v3.py`)

Executed locally on 2026-11-12 with Python 3.13. All 32 runs conserved energy to $\le 5.2 \times 10^{-16}$ with $0.0 \times 10^{00}$ constraint violations.

### 4.1 64-Patch Cone Runs (Start: $+$ on sectors 0–3, $-$ seeded on sector 0)

| Case | Outcome | $L_2$ | $M^+$ | $M^-$ | Net | Heat | Seam Width | $\omega$ | Period | $\sigma$ | Crystal Share | Apex/Base Ratio | Max Residual |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| No opposition | Pulsing (+ only) | 1.00 | 1.00 | 0.00 | 1.00 | 0.00 | 0.00 | +0.01 | — | 7.68 | 0.87 | 0.98 | $3.9 \times 10^{-16}$ |
| Seam law only | Pulsing (+ only) | 1.00 | 1.00 | 0.00 | 1.00 | 0.00 | 0.00 | 0.00 | — | 7.42 | 0.87 | 0.98 | $3.5 \times 10^{-16}$ |
| **Seam law + vertical band** | **Hot seam, cycling** | **0.43** | **0.39** | **0.04** | **0.83** | **0.02** | **0.24** | **0.00** | — | **1.46** | **0.48** | **1.26** | $4.1 \times 10^{-16}$ |
| Seam law + band + span tent | Collapse | 0.01 | 0.00 | 0.00 | -0.03 | 0.00 | 0.00 | 0.00 | — | 0.04 | 0.04 | 0.97 | $3.4 \times 10^{-16}$ |
| **Seam law + band + bias 1.0** | **Rotating (repo order)** | **0.94** | **0.83** | **0.11** | **0.77** | **0.03** | **0.04** | **-0.75** | **8.39** | **3.82** | **0.68** | **1.18** | $3.6 \times 10^{-16}$ |
| Seam law + bias 1.0 | Rotating (repo order) | 0.93 | 0.81 | 0.12 | 0.74 | 0.03 | 0.06 | -0.77 | 8.20 | 3.66 | 0.67 | 1.20 | $2.8 \times 10^{-16}$ |
| **Seam law, + outworked ($\eta^+ = 8$)** | **Hot seam, cycling** | **0.84** | **0.82** | **0.02** | **0.95** | **0.01** | **0.06** | **0.00** | — | **3.66** | **0.67** | **1.17** | $3.6 \times 10^{-16}$ |

### 4.2 Perimeter Ring Key Findings ($D = 1.5$ and Depth Scan $D \in \{0.5, 1.0, 3.0\}$)
- **Seam Pinning vs. Migration:** Under symmetric fatigue without bias, opposition pins to a steady hot seam ($L_2 = 0.41\text{--}0.54$, heat $0.02\text{--}0.03$, crystal share $53\%\text{--}59\%$).
- **Asymmetric Fatigue Collapse:** Raising constructive fatigue sensitivity ($\eta^+ = 8$) causes the constructive side to be outworked and silently collapse ($L_2 \to 0.01$, $\sigma \to 0.05$). Mirroring the seed flips the drift sign cleanly ($\pm 0.49$ at $a^- = 5$; $\pm 1.06$ at $a^- = 4$).
- **Perimeter Rotation:** Directed bias $b_c = 1.0$ yields stable repo-direction rotation ($\omega = -0.61$, period $10.29$, $-3.1$ turns) without any global budget or external moment field.

---

## 5. Diagnostic Observables & Empirical Readiness

To distinguish mechanisms on future empirical time series without fitting parameters here:

### 5.1 Three Separation Tests
1. **Phase Test:** Measure activity at $\ge 4$ azimuthal positions. Fixed quarter-cycle lags in order $0^\circ \to 270^\circ \to 180^\circ \to 90^\circ$ confirm rotation; $0^\circ$ lag indicates pulsation or seam struggle.
2. **Erosion Test:** Structure loss exceeding the passive decay rate ($\dot{\sigma}/\sigma < -1$) proves a negative work term (active opposition $O_1$).
3. **Trough Test:** During a cycle trough, activation ($L_2$) falls alongside structure in $C_1$ threshold pulsation, whereas $L_2$ stays elevated in $O_1$ hot-seam struggle.

### 5.2 Separating $L_2\text{-}L_3$ Regimes
Where $G = \langle 1 - \rho(\sigma)/\rho_{\max} \rangle_{\partial A}$ and $L_3 = -\frac{d}{dt}\ln G$:
- **High $L_2$, $L_3 > 0$:** Constructive build-up (high structure per activation).
- **High $L_2$, $L_3 = 0$ (Healthy Lock-In):** Net alignment $\approx 1.0$, high crystal share ($> 65\%$).
- **High $L_2$, $L_3 = 0$ (Deadlock):** Net alignment $\approx 0.0$, suppressed structure, elevated collision heat.
- **High $L_2$, $L_3 < 0$:** Active erosion transient on plastic seams.
- **Low $L_2$:** Apathy or post-exhaustion collapse.

---

## 6. Obelisk Seam & Lean Formalization Readiness

For direct integration with the Lean proof stack (`SignalNoise`, `InsideInfluence`, `Persuasion`):

1. **Minimal Verified State Tuple:**
   $$\mathcal{S} = \big(u^+, u^-, h^+, h^-, p, c\big) \in [0,1]^N \times [0,1]^N \times \mathbb{R}_{\ge 0}^N \times \mathbb{R}_{\ge 0}^N \times \mathbb{R}_{\ge 0}^P \times \mathbb{R}_{\ge 0}^P$$
2. **Core Invariants Proven Numerically & Ready for Formalization:**
   - **Spin-1 Simplex Invariant:** $\forall i,t:\; u_i^+(t) \ge 0,\; u_i^-(t) \ge 0,\; u_i^+(t) + u_i^-(t) \le 1$.
   - **Energy Balance Conservation:** Total node-emitted attenuated cast power equals total area-integrated surface irradiance $\big|\sum_i n_i (u_i^+ + u_i^-) e^{-\kappa d_i} \sum_p K_{0,ip} - \sum_p (E_p^+ + E_p^-)\frac{\text{area}_p}{\bar{\text{area}}}\big| = 0$ (observed residual $\le 5.2 \times 10^{-16}$).
   - **Crystal Shielding Theorem:** Oppositional cast $E^-$ enters $\partial_t c_p$ only through suppression of the crystallization gate $q_p$, never as a direct erosion term on $c_p$.
   - **Zero-Surrender Attractors:** Under bounded capacity $C^{\pm}$, active conflict resolves via conserved migration flow out of high-fatigue patches rather than equilibrium consensus.

---

## 7. Artifact & Code Provenance

| File | Role | Location |
| :--- | :--- | :--- |
| **`obelisk_testbed_v3.py`** | **Closed governing law testbed (32 runs verified)** | [`obelisk_testbed_v3.py`](file:///Users/wrm/Downloads/obelisk_testbed_v3.py) |
| `obelisk_testbed_v2.py` | Part 3 opposition, moment fields, vertical band, bridge testbed | [`obelisk_testbed_v2.py`](file:///Users/wrm/Downloads/obelisk_testbed_v2.py) |
| `obelisk_testbed.py` | Part 2 `A+` formulation & cycle proof testbed | [`obelisk_testbed.py`](file:///Users/wrm/Downloads/obelisk_testbed.py) |
| Part 1 Research Report | Cross-field mathematical map & stress tests | [`Obelisk Boundary-Cone Dynamics_ Cross-Field Mathematical Map, Candidate Formulations, and Stress-Tests.md`](file:///Users/wrm/Downloads/Obelisk%20Boundary-Cone%20Dynamics_%20Cross-Field%20Mathematical%20Map%2C%20Candidate%20Formulations%2C%20and%20Stress-Tests.md) |
| Part 2 Research Report | Formulation `A+`, broad-tent bridging, cycle proof | [`Obelisk Part 2 Formulation (A+), Broad-Tent Bridging, and the Cycle Question.md`](file:///Users/wrm/Downloads/Obelisk%20Part%202%20Formulation%20%28A%2B%29%2C%20Broad-Tent%20Bridging%2C%20and%20the%20Cycle%20Question.md) |
| Part 3 Research Report | Complete Part 3 report (archived in session scratch) | [`part3_full_user_request.txt`](file:///Users/wrm/.gemini/antigravity/brain/92d163e7-c010-4aeb-b847-30c09a3da5d1/scratch/part3_full_user_request.txt) |
