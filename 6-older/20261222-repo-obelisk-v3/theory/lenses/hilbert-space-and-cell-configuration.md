---
title: Hilbert Space Structure, Cell Configuration, and Soft Geometric Priors
status: candidate-model
layer: lenses
sources:
  - chatgpt:6b02fffa-993c-83e9-a2c0-1d6b75f3f0bc (Turns 154, 155-158)
  - engine/coherent_bridge/test_hilbert_structure.py
  - canon/geometry.md
  - canon/fields_and_state.md
  - canon/rulings.jsonl#R-033
  - theory/dynamics/coherent-polar-bridge.md
  - theory/dynamics/learned-hamiltonian-and-roughness.md
  - theory/dynamics/reciprocal-observer.md
---

# Hilbert Space Structure, Cell Configuration, and Soft Geometric Priors

**Plain words.** Two different spaces are doing two different jobs in Obelisk: the **geometric space** $\mathcal{K}$ holds the 45° cone, axes, and reference arms, while the **field-state Hilbert space** $\mathcal{H}_I = L^2(\Omega, \lambda; \mathbb{C})$ is one chosen representation of field patterns, not the interior field, and supplies norm, overlap, orthogonality, projection, and adjoints. $\Omega$ is the geometric domain. $\lambda$ is a declared spatial reference measure on $\Omega$, not canon $\mu$. The 45° reference-arm angle lives in $\mathcal{K}$; the Hilbert-space angle between two cells is set by how their spatial profiles overlap ($\cos\vartheta_{ij} = G_{ij}$), not automatically by 45°. Meanwhile, equal-norm isometric pairing $z = (Qa, a)$ in the joint space $\mathcal{H}_I \oplus \mathcal{H}_E$ produces an exact 45° angle to each sector for a separate algebraic reason. Finally, the canonical 45° rules fix how a cell maps to its two setpoints, but they do not by themselves choose cell count, spacing, or profile widths — those come from a declared picture of exterior-field support, not from the exterior field itself, with dynamics learned through a soft geometric prior $H_\theta = f_\theta(L) + E_\theta$.

**Proof status.** The core algebraic and statistical theorems below — $G$-weighted isometry $\langle Bc, Bd \rangle = \langle c, Gd \rangle$, decoding (`Q†`) vs. native readout (`B†`), exact joint-Hilbert-space 45° sector identity, whitened roughness $L$ positivity, and soft-prior bias–variance optimality & uniqueness of $\alpha^*$ — are **Lean-checked with 0 `sorry`** (only the 3 standard axioms) in [`lean/Mathlib/ObeliskMathlib/HilbertStructure.lean`](../../lean/Mathlib/ObeliskMathlib/HilbertStructure.lean), and all relations are checked numerically to `< 1e-13` in [`engine/coherent_bridge/test_hilbert_structure.py`](../../engine/coherent_bridge/test_hilbert_structure.py). None is canon. Source: `chatgpt:6b02fffa-993c-83e9-a2c0-1d6b75f3f0bc` (Turns 154 and 155–158), reconciled against `obelisk-v3` canon and engine (two explicit reconciliations are flagged in §4 and §8).

---

## 1. Two Distinct Hilbert Spaces ($\mathcal{K}$ vs. $\mathcal{H}_I$)

Do not conflate the ambient geometry, this chosen representation, or the interior field:

| Space | Object it holds | Inner product / structure | Job in Obelisk |
|---|---|---|---|
| **Geometric space** $\mathcal{K}$ | Points $q \in \Omega$, the 45° cone $\mathcal{C}$, axis, and 45° reference arms | Euclidean/metric geometry ($ds^2$, distances, angles between lines) | Defines where cells sit, where their two setpoints $(P_r, P_v)$ land, and the physical metric behind stiffness $A$ and roughness $L$. |
| **Field-state Hilbert space** $\mathcal{H}_I = L^2(\Omega, \lambda; \mathbb{C})$ | Chosen representation of field patterns $x(q)$ over the geometric domain $\Omega$, not the interior field | $\langle x, y \rangle = \int_\Omega \overline{x(q)}\,y(q)\,d\lambda(q)$ | Compares whole configurations in that representation; supplies norm $\|x\|$, profile overlap $G_{ij} = \langle \phi_i, \phi_j \rangle$, orthogonality, orthogonal projection $P_V = QQ^\dagger$, adjoints $B^\dagger$, and unitary/dissipative evolution. |
| **Cell-state space** $\mathcal{H}_E = \mathbb{C}^m$ | Retained cell coordinates $a \in \mathbb{C}^m$ (or native weights $c \in \mathbb{C}^m$) | Standard $\langle a, b \rangle = a^\dagger b$ (or $G$-weighted $\langle c, d \rangle_G = c^\dagger G d$) | Finite-dimensional representation of the cell sector. |

In short: **geometry ($\mathcal{K}$) locates points and measures spatial derivatives; Hilbert space ($\mathcal{H}_I$) is a chosen representation of whole field configurations, not the interior field.**

---

## 2. Four Distinct Objects Per Cell

Each cell $i \in \{1, \dots, m\}$ involves four separate objects that must not be collapsed into one:

1. **Cell address & setpoints (in $\mathcal{K}$):** Its fixed position $(r_i, \theta_i, h_i)$ in the exterior/boundary and its two canonical 45° setpoints $(P_{r,i}, P_{v,i})$ on the cone (`canon/geometry.md` §3.1–3.3).
2. **Spatial profile (in $\mathcal{H}_I$):** A normalized profile $\phi_i(q) = \sqrt{\rho_i(q)}$ with $\int_\Omega \rho_i(q)\,d\lambda(q) = 1$, forming column $i$ of the footprint operator $B$ (`[R-033]`).
3. **Retained state coordinate (in $\mathcal{H}_E$):** Either the whitened coordinate $a_i$ ($x = Qa$) or the native expansion coefficient $c_i$ ($x = Bc = \sum_i c_i \phi_i$, with $a = Sc$).
4. **Empirical population of expressions (data / domain):** The actual distribution of expressions arriving at that cell. Because this realization requires a *declared picture of exterior-field support first*, not the exterior field itself, cells are not arbitrary empty placeholders — their count, spacing, and profile widths must be supported by that picture.

---

## 3. Geometric 45° Arm Angle vs. Hilbert-Space Profile Angle

The 45° reference-arm angle lives in $\mathcal{K}$. The angle $\vartheta_{ij}$ between two normalized real cell profiles $\phi_i, \phi_j \in \mathcal{H}_I$ is determined by their **inner product**, i.e. their Gram entry:

$$\cos\vartheta_{ij} = \langle \phi_i, \phi_j \rangle_{\mathcal{H}_I} = G_{ij}.$$

**Two-cell example.** For two normalized real profiles with overlap $\gamma = \langle \phi_1, \phi_2 \rangle \in (-1, 1]$:

$$G = \begin{pmatrix} 1 & \gamma \\ \gamma & 1 \end{pmatrix}, \qquad \lambda_\pm(G) = 1 \pm \gamma.$$

- $\gamma = 0 \implies \vartheta_{12} = 90^\circ$ (orthogonal profiles, $G = I$).
- $0 < |\gamma| < 1 \implies G \succ 0$ (linearly independent, non-orthogonal; whitening $S^{-1}$ mixes the two profiles to orthogonalize them).
- $\gamma \to 1 \implies \lambda_- \to 0$ ($G$ becomes singular; the two cells carry redundant profiles and cannot be inverted independently).

**Key consequence:** Placing cells along 45° arms in $\mathcal{K}$ does **not** automatically fix $\vartheta_{ij}$ in $\mathcal{H}_I$. Profile overlap $G_{ij}$ is governed by the profile shapes, widths, and the declared spatial reference measure $\lambda$.

---

## 4. Exact 1:1 Pairing Qualifications & Native $G$-Weighted Isometry

Let $B: \mathcal{H}_E \to \mathcal{H}_I$ have columns $\phi_1, \dots, \phi_m$, with Gram matrix $G = B^\dagger B$ and $S = G^{1/2}$.

- **Full-rank case ($G \succ 0$, as written in `chatgpt:6b02fffa` §5):** $Q = B S^{-1}$ is an isometry ($Q^\dagger Q = I$) onto the represented subspace $V = \operatorname{range}(B) \subset \mathcal{H}_I$, with orthogonal projector $P_V = Q Q^\dagger$.
- **Canon/engine reconciliation (singular $G$):** When $G$ is rank-deficient (such as `acceptance_layout` of rank 2), `obelisk-v3` generalizes $Q$ to the Moore–Penrose partial isometry $Q = B (G^+)^{1/2}$ (`coherent-polar-bridge.md` §1–2). Then $Q^\dagger Q = \Pi_{\text{cell}}$ (projector onto $\operatorname{supp}(G)$), $V = \operatorname{range}(B) = \operatorname{range}(Q)$, and $\ker(G) = \ker(Q)$ forms the dark kernel of $R$.

Three exact qualifications on the 1:1 correspondence:

1. **Exactness applies to whole states on $V = \operatorname{range}(B)$:** $x = Qa \iff a = Q^\dagger x$ holds for every $x \in V$ and $a \in \operatorname{supp}(G)$. Any field component in $V^\perp$ is projected out by $Q^\dagger$.
2. **Normalized modes mix original profiles:** Because $x = Bc = Q(Sc) = Qa$, the whitened basis vectors $Q e_i = \sum_j (S^+)_{ji} \phi_j$ generally combine several overlapping original profiles whenever $G \neq I$. The bijection is between **whole retained states**, not independent local profile amplitudes.
3. **Native $G$-weighted inner product (equivalent bookkeeping):** Instead of whitening to $a = Sc$, one can keep native expansion coefficients $c \in \operatorname{supp}(G)$ and equip $\operatorname{supp}(G)$ with the $G$-weighted inner product
   $$\langle c, d \rangle_G = c^\dagger G d.$$
   Then
   $$\langle Bc, Bd \rangle_{\mathcal{H}_I} = c^\dagger B^\dagger B d = c^\dagger G d = \langle c, d \rangle_G,$$
   so **$B$ itself is an exact isometry** from $(\operatorname{supp}(G), \langle \cdot, \cdot \rangle_G)$ onto $V$. Passing between $(B, c, \langle\cdot,\cdot\rangle_G)$ and $(Q, a, \langle\cdot,\cdot\rangle)$ is a lossless change of coordinates ($a = Sc$).

---

## 5. Exact Decoding (`Q†`), Native Readout (`B†`), and Calibrated Sensors (`F`)

Reading a field and decoding its retained state are **different operations** whenever $G \neq I$:

- **Exact state decoding:** $Q^\dagger x = a$ (for $x = Qa \in V$).
- **Native profile readout:** $B^\dagger x = S Q^\dagger x = S a$ (inner products of $x$ with the raw cell profiles $\phi_i$).
- **Phase qualification:** Probability densities $\rho_i = |\phi_i|^2$ alone do not determine complex phases; signed or complex phase structure enters through the complex field $x \in \mathcal{H}_I$ and its inner products.

In the reciprocal observer (`reciprocal-observer.md`), a selector $M$ reads the real signed return $\hat{y} = M\operatorname{Re}(B^\dagger x^-) = M\operatorname{Re}(S a^-)$, forms the residual $\nu = y - \hat{y}$, and applies the coupled correction:

$$v = (R + \eta M G M^\top)^{-1}\nu, \qquad a^+ = a^- + \eta S M^\top v, \qquad \delta x = Q(\eta S M^\top v) = \eta B M^\top v.$$

Here $M G M^\top$ couples overlapping profile readouts, while correlated measurement noise belongs separately in $R \succ 0$.

**Physical sensor calibration.** Real instruments do not necessarily measure $B^\dagger$ (a thermometer samples a point; a beam averages a ray; a Doppler lidar measures a directional line-of-sight projection). When the physical sensor operator is $F$, the retained-state observation operator is $F Q$, and its adjoint $(F Q)^\dagger$ drives the projected update into $V$. Calibrating $F$ aligns what the instrument actually measures with what the model updates.

---

## 6. Exact Joint-Hilbert-Space 45° Sector Angle (in $\mathcal{H}_J = \mathcal{H}_I \oplus \mathcal{H}_E$)

Form the joint Hilbert space $\mathcal{H}_J = \mathcal{H}_I \oplus \mathcal{H}_E$ with inner product $\langle (x_1, a_1), (x_2, a_2) \rangle = \langle x_1, x_2 \rangle_{\mathcal{H}_I} + \langle a_1, a_2 \rangle_{\mathcal{H}_E}$.

**Claim.** For any nonzero $a \in \operatorname{supp}(G)$, the paired vector $z = (Qa, a) = \sqrt{2}\,W a \in \mathcal{H}_J$ satisfies $\|Qa\|_{\mathcal{H}_I} = \|a\|_{\mathcal{H}_E}$ and $\|z\|_{\mathcal{H}_J} = \sqrt{2}\,\|a\|$, so its angle $\vartheta$ to the interior sector $\mathcal{H}_I \oplus \{0\}$ (and equally to the cell sector $\{0\} \oplus \mathcal{H}_E$) is **identically $45^\circ$**:

$$\cos\vartheta = \frac{\|P_{\mathcal{H}_I} z\|}{\|z\|} = \frac{\|Qa\|}{\sqrt{\|Qa\|^2 + \|a\|^2}} = \frac{\|a\|}{\sqrt{2}\,\|a\|} = \frac{1}{\sqrt{2}} \implies \vartheta = \frac{\pi}{4} = 45^\circ.$$

*Proof.* Since $a \in \operatorname{supp}(G)$ and $Q^\dagger Q = \Pi_{\text{cell}}$, $\|Qa\|^2 = a^\dagger Q^\dagger Q a = a^\dagger a = \|a\|^2 > 0$. Orthogonality of the two summands in $\mathcal{H}_I \oplus \mathcal{H}_E$ gives $\|z\|^2 = \|Qa\|^2 + \|a\|^2 = 2\|a\|^2$, whence $\cos\vartheta = 1/\sqrt{2}$. ∎

**Honest scope qualification:** This exact 45° Hilbert-space angle comes from **isometric equal-norm pairing** between $\mathcal{H}_I$ and $\mathcal{H}_E$ (it holds for any partial isometry $Q$ on $\operatorname{supp}(G)$). It is an algebraic consequence of the bridge $W = (Q; \Pi_{\text{cell}})/\sqrt{2}$, not a consequence of the cone's 45° boundary in $\mathcal{K}$.

---

## 7. Soft Geometric Prior (`H_θ = f_θ(L) + E_θ`), Bias–Variance Law, and Operational Role

From `chatgpt:6b02fffa` Turn 154, combining the roughness operator $L = S^{-1} A S^{-1}$ (`learned-hamiltonian-and-roughness.md` §2) with the pairing-preserving generator $K_H$ (§1) yields a **soft geometric prior** for learned dynamics:

$$H_\theta = f_\theta(L) + E_\theta,$$

where $f_\theta(L)$ is a low-parameter shared function of $L$ (e.g., low-degree polynomial) and $E_\theta$ is a separately regularized residual allowing departures from the geometric class.

### Exact calibration bias–variance law

In an isotropic calibration model where an unrestricted estimator in dimension $D$ has per-coordinate noise variance $\tau^2 = \sigma^2 / n$, a geometric subspace $P$ has dimension $d < D$, and the excluded true signal has squared energy $E_\perp = \|(I - P)\theta^*\|^2$:

$$R_{\text{full}} = D\tau^2, \qquad R_{\text{geom}} = E_\perp + d\tau^2.$$

Therefore, the hard geometric prior beats unrestricted estimation if and only if

$$E_\perp < (D - d)\,\frac{\sigma^2}{n}.$$

In plain words: **the signal lost by imposing the geometry must be smaller than the estimation noise avoided.** For a soft shrinkage estimator $\hat{\theta}_\alpha = P\tilde{\theta} + \alpha(I - P)\tilde{\theta}$ with $\alpha \in [0, 1]$, the exact risk is

$$R(\alpha) = d\tau^2 + (1 - \alpha)^2 E_\perp + \alpha^2(D - d)\tau^2,$$

uniquely minimized at $\alpha^* = \dfrac{E_\perp}{E_\perp + (D - d)\tau^2} \in (0, 1)$ whenever $E_\perp > 0$ and $D > d$, strictly improving on both the hard prior ($\alpha = 0$) and unrestricted estimation ($\alpha = 1$). In practice, residual regularization strength must be chosen on training/validation data, never from unknown mismatch or test results.

*Scope note on Turn 154's numerical demonstration:* Turn 154's `geometry_prior_experiment.py` tests this mechanism on a 32-coordinate discretized cone-annulus proxy (showing low-data gains at 0% mismatch, mismatch crossover at 5% and 25%, and coordinate-change invariance to `~1.3e-14`). As Turn 154 itself states, that experiment demonstrates the statistical mechanism on a controlled proxy; it does **not** exercise canon cells, two setpoints, missing observations, recurrent feedback, or full-Obelisk performance.

### Operational mapping and validation roadmap (Turn 154 §6, §9–10)

| Concept | Operational role in an estimator |
|---|---|
| Interior–exterior reciprocity | Predict observations, compute residuals, write coupled corrections into the same represented field. |
| Non-Markovian memory | Retain unresolved state components not visible in the latest measurement (Mori–Zwanzig reduced-order memory). Interior and exterior are paired, not two independent hidden banks; unresolved history lives in retained modes orthogonal to current observations. |
| Coarse-graining / renormalization | Allocate resolution under the metric roughness budget and model omitted detail. |
| Active acquisition | `estimate → choose measurement → observe → correct → improve next choice` under equal measurement budgets. |
| Evolutionary gating | Adapt mixture/gate weights from predictive performance under a defined loss. |
| Classical output | Forecast, probability, reconstruction, or decision read from the retained state. |

Five-experiment validation ladder (against matched-compute, matched-information baselines such as KalmanNet, Gated DeltaNet, Longhorn, Mamba-3, GINO/Geo-FNO, and causal GRIN):
1. Same-method operator learning (mechanism demonstrated on controlled proxy; open on actual canon cells).
2. Coupled correction under sensor outages vs. diagonal/untied updates.
3. Soft prior $f_\theta(L) + E_\theta$ across mismatch regimes.
4. Instrument and layout transfer to unseen sensor arrangements / scan sectors.
5. Active acquisition under fixed measurement count and cost.

First real-data gates proposed in Turn 154:
- **Sensor-field gate (not a cone test):** Intel Berkeley Lab 54-sensor temperature recovery under withheld readings and whole-sensor outages.
- **Conical instrument gate:** NOAA/DOE WFIP2 conical Doppler lidar held-out radial-velocity / scan-sector prediction using the physical directional beam operator $F$ and per-ray timing (requiring a vector/beam adapter beyond the scalar prototype).

---

## 8. What Determines Cell Configuration + 6-Step Pipeline from a Declared Exterior-Field Picture

**Canon reconciliation (Turn 158 §8 vs. `canon/geometry.md` §3.1–3.3):** Turn 158 §8 illustrated cell anchoring using only a *single* horizontal radial arm (`r = z` cone $\to s_i = (z_i\cos\theta_i, z_i\sin\theta_i, z_i)$) and noted that two cells at different radii with the same $(\theta, z)$ would share that anchor. In `obelisk-v3` canon, every cell has **two** orthogonal 45° setpoints — radial $P_r = (D, \theta, D)$ and vertical $P_v = (r, \theta, 1 - r)$ — which give a **unique 1:1 bijection** $(r, h) \leftrightarrow (a, b)$ ($0 \le b \le a < 1$) and derive the implicit cylinder $r \le 1$ automatically without an ad-hoc bounding cylinder. Turn 158's broader point still holds: the 45° rules fix the cell-to-setpoint map, while cell count, placement density, and profile widths come from the domain and modeling choices.

### Dependency table: what determines each piece

| Piece | Fixed by canon 45° geometry? | Determined by |
|---|---|---|
| Cone boundary & axis in $\mathcal{K}$ | Yes | `canon/geometry.md` §1–2 |
| Cell-to-setpoint map $(r, h) \leftrightarrow (P_r, P_v)$ and $r \le 1$ | Yes | `canon/geometry.md` §3.1–3.3 (two-setpoint bijection) |
| Geometric domain $\Omega$ & declared spatial reference measure $\lambda$ | Partly (cone shape) | Declared with this representation. Not canon $\mu$. |
| Number of cells $m$ and their spacing | No | Supported resolution of the declared exterior-field picture, and budget |
| Profile family & width $\phi_i = \sqrt{\rho_i}$ | Partly (anchored at $P_r, P_v$) | `[R-033]` density construction + domain resolution / learning |
| Footprint $B$, Gram $G$, whitening $S$, partial isometry $Q$ | Derived | Determined once cells, profiles $\phi_i$, and $\lambda$ are fixed |
| Stiffness $A$ and whitened roughness $L = S^{-1} A S^{-1}$ | Derived (uses $\mathcal{K}$ metric) | Determined once profiles $\phi_i$, $\lambda$, and metric $g$ are fixed |
| Bridge pairing $W$ and 45° sector angle in $\mathcal{H}_J$ | Derived | Isometric pairing $W = (Q; \Pi_{\text{cell}})/\sqrt{2}$ |
| Dynamics generator $H_\theta = f_\theta(L) + E_\theta$ | Softly constrained | Learned from data / task objective (preserving $K_H W = W H$) |
| Physical sensor operator $F$ | No | Instrument calibration |
| Per-cell activation $I_i = \mathrm{Tr}(R E_i)$, read from the state; replaces the gate $\alpha_i$. An amount per cell, not canon `L2` (`Q_used/Q_capacity`, a fraction of the system's excitation capacity, `[R-041]`) | No | Which cells are active (`[R-026]`, `[R-037]`) |

### Six-step pipeline from a declared exterior-field picture

1. **Define the populated expression domain** — establish what expressions actually occur before placing cells.
2. **Specify the declared spatial reference measure $\lambda$ and metric/relationships** — what counts as density, overlap, and spatial roughness in this representation. $\lambda$ is not canon $\mu$.
3. **Choose fixed cells at supported resolution** — cell count and placement matched to where the declared exterior-field picture has support. That picture is not the exterior field.
4. **Assign canonical setpoints $(P_r, P_v)$ and normalized profiles $\phi_i = \sqrt{\rho_i}$** — consistent with `canon/geometry.md` and `[R-033]`.
5. **Derive the Hilbert-space and metric operators** — compute $B$, $G = B^\dagger B$, $S = G^{1/2}$, $Q = B(G^+)^{1/2}$, stiffness $A$, and roughness $L = S^{-1} A S^{-1}$.
6. **Learn/select soft dynamics and calibrated readout** — fit $H_\theta = f_\theta(L) + E_\theta$ (with pairing-preserving $K_H$) and couple observations through the calibrated operator $F Q$ (or $B^\dagger$ when native profile readout applies).
