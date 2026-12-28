# Proposal & Design Spec: Minimal Polarity Ontology and *Catuṣkoṭi* Horizontal Geometry for Obelisk

> **Standing Notice:** **UNADOPTED PROPOSAL / DESIGN SPECIFICATION** (prepared 2026-11-12 for review by Will and Obelisk's head theory agent).  
> Changes **no** approved theory text ([CURRENT-POSITION.md](../../theory/CURRENT-POSITION.md)), **no** rulings ledger ([APPROVALS.jsonl](../../theory/APPROVALS.jsonl)), **no** claims register ([CLAIMS.jsonl](../../theory/CLAIMS.jsonl)), and **no** tracked Lean or other repository files.  
> **Session Transcript (Companion Record):** [polarity-catuskoti-transcript-2026-11-12.md](polarity-catuskoti-transcript-2026-11-12.md) (full turn-by-turn record of the session producing this proposal).

---

## Executive Summary

This specification formalizes Will's proposal to replace Obelisk's current primitive horizontal ontology — **local/global** and **input/output** placed at `global 0°, output 90°, local 180°, input 270°` — with a **single primitive generator (`Polarity`: `Is` / `Isn't`)** whose uncollapsed two-channel realization generates **Nāgārjuna's fourfold (*catuṣkoṭi*: `Is`, `Is both`, `Isn't`, `Is neither`)** around the vertical cone axis:

1. **Primitive economy ($2 \text{ axes} \to 1 \text{ generator}$):** Instead of postulating two unrelated domain-tinged axes (`local/global` and `input/output`) with no internal guarantee of commensurability, cross-domain necessity (`W-083`), or metric origin, take **uncollapsed polarity** as the sole horizontal primitive: each locus carries an affirmative degree (`Is`-mode) and a negative degree (`Isn't`-mode) of one shared predicate without enforcing the classical complementarity constraint ($\alpha + \beta = 1$).
2. **Exact mathematical generation of the 4 *koṭis* and two continuums:** Diagonalizing the $\mathbb{Z}_2$ polarity-reversal involution (`Is` $\leftrightarrow$ `Isn't`) splits the horizontal space into two canonical orthogonal coordinates — **Polar Bias $x$** ($\tau$-odd: `Is` $0^\circ$ $\leftrightarrow$ `Isn't` $180^\circ$) and **Determination / Saturation $y$** ($\tau$-even: `Is both` $90^\circ$ $\leftrightarrow$ `Is neither` $270^\circ$). Transitions between `Is` and `Isn't` that avoid the central singularity $(0,0)$ traverse either the **overdetermined arc** (`90° Is both`, co-presence/collision) or the **underdetermined arc** (`270° Is neither`, evacuation/suspension).
3. **Why radiality becomes determinable *only after* Polarity symmetry is defined:** Before fixing the Klein-four ($\mathbb{Z}_2 \times \mathbb{Z}_2$) symmetries of Polarity and Conflation, two arbitrary horizontal labels have neither a canonical neutral origin nor a shared metric scale — making $r = \sqrt{x^2 + y^2}$ gauge-dependent. Once polarity reversal ($\tau: x \mapsto -x$) and conflation ($\kappa: y \mapsto -y$) are fixed alongside the cone's unit base radius ($r_{\text{cone}}(0) = 1$), both the **invariant center $(0, 0)$** and **radial distance $r$** (hence departure $d = r - (1 - h)$) become geometrically canonical.
4. **Zero core Lean breakage & strict constraint compliance:** All core Lean modules are $SO(2)$-rotationally invariant in azimuth; existing pole constants in [Geometry.lean](../../theory/proofs/lean/Obelisk/Geometry.lean) (lines 58–63) are either unused (`outputDir`) or dummy slice witnesses (`globalDir`, `localDir`, `inputDir`). The proposal strictly preserves `W-083` (domain-generality), `W-082` (salience includes opposition), `W-090`/`W-093` (fixed-place canvas + expression field), `S31`/`G24` (compatibility graded by departure; **no logical entailment** inside the cone), and explicitly leaves the open semantics of `height` (`MISSED b2`) decoupled.

---

## 1. Diagnosis of the Current Horizontal Ontology

In the current approved text ([CURRENT-POSITION.md](../../theory/CURRENT-POSITION.md), lines 39–51), formal signature ([SIGNATURE.md](../../theory/formalization/SIGNATURE.md), lines 58–72), and Lean root ([Geometry.lean](../../theory/proofs/lean/Obelisk/Geometry.lean), lines 58–63):

- Three primitive axis pairs are listed (`S40`, `CL-013`): **material/constitutive** ($h$), **local/global**, and **input/output**.
- Four horizontal poles sit a quarter-turn apart (`S49`, `G29`, `CL-017`): `global 0°`, `output 90°`, `local 180°`, `input 270°`.

Direct repository inspection reveals five structural weaknesses in that ontology:

1. **No semantic formalism or commensurable metric (`"appendage problem"`):** Saying *"This is a placement, not a claim of independence"* ([CURRENT-POSITION.md](../../theory/CURRENT-POSITION.md), line 51) acknowledges that nothing in the mathematics relates `local/global` to `input/output`. Computing Euclidean radius $r = \sqrt{x^2 + y^2}$ and departure $d = r - (1 - h)$ implicitly equates 1 unit of "globality" with 1 unit of "outputness" and treats $(0,0)$ as a privileged origin, without an underlying symmetry or shared unit justifying either.
2. **Complete decoupling in Lean proofs:** Grep audit across `theory/proofs/lean/Obelisk/*.lean` verifies that:
   - `outputDir` (`π / 2`) in [Geometry.lean](../../theory/proofs/lean/Obelisk/Geometry.lean) (line 61) has **zero** external call sites anywhere in the proof tree.
   - `inputDir` (`-(π / 2)`) in [Geometry.lean](../../theory/proofs/lean/Obelisk/Geometry.lean) (line 63) is used only once as an existential witness in `input_at_every_height` (lines 169–171), which merely instantiates the angle-blind lemma `applicable_of_height`.
   - `localDir` (`π`) in [Geometry.lean](../../theory/proofs/lean/Obelisk/Geometry.lean) (line 62) appears only in antipodal counterexample witnesses (`wOpp` in [Arrangement.lean](../../theory/proofs/lean/Obelisk/Arrangement.lean) line 221 and `turnModel_turned` in [Cells.lean](../../theory/proofs/lean/Obelisk/Cells.lean) lines 867–870), where only `π ≠ 0` matters.
   - `globalDir` (`0`) in [Geometry.lean](../../theory/proofs/lean/Obelisk/Geometry.lean) (line 60) acts purely as a dummy `0`-angle slice coordinate in canonical slice constructions ([FieldReadings.lean](../../theory/proofs/lean/Obelisk/FieldReadings.lean) line 133, [PlaceLattice.lean](../../theory/proofs/lean/Obelisk/PlaceLattice.lean) line 230, [Lipschitz.lean](../../theory/proofs/lean/Obelisk/Lipschitz.lean) line 51).
3. **Domain leakage vs. `W-083`:** Both `input/output` (cybernetic/computational) and `local/global` (spatial/mereological) are contingent architectural projections rather than universal cross-domain primitives required by `W-083` (*"nothing in the theory requires human domain"*). Earlier `S17` already demoted `means/ends` from primitive status to *"an essay-domain reading against A"* — leaving `input/output` exposed to the same domain-specificity criticism.
4. **Why naive deontic logic cannot be the core fix:** Postulating deontic modalities (`ought`, `permitted`, `forbidden`) directly in core violates both `W-083` (introduces normative/social agency into the primitive geometry) and `S31`/`G24` (*"the geometry supplies no entailment relation"*).
5. **Friction in dynamical modeling:** External/exploratory boundary-cone dynamics attempts ([Obelisk_Part4_Closed_Governing_Law_Package.md](../handoffs/boundary-cone-dynamics-20261112/Obelisk_Part4_Closed_Governing_Law_Package.md), lines 16–46) had to overlay constructive (`+`), oppositional (`-`), contested (`hot seam`), and withdrawn (`silent decoupling`) regimes artificially on top of `global / output / local / input` because the horizontal pole names had no intrinsic relation to polarity, contention, or quiescence.

---

## 2. Core Ontological Proposal: Polarity $\longrightarrow$ *Catuṣkoṭi* Geometry

### 2.1 One Primitive Distinction, Uncollapsed

> **Epistemic Tag:** **[PROPOSAL — Will's Conceptual Move + Formal Construction]**

Classical binary logic/probability collapses a single distinction $P$ onto a **1D line segment** by enforcing an additive conservation law (Law of Excluded Middle + Non-Contradiction):

$$
\alpha + \beta = 1 \quad \Longrightarrow \quad \text{a single scalar } x = \alpha - \beta \in [-1, +1]
$$

where moving from `Is` ($\alpha=1, \beta=0$) to `Isn't` ($\alpha=0, \beta=1$) **must collide head-on with the zero singularity $(\alpha, \beta) = (1/2, 1/2)$**. There is no circularity because contradiction (`Is both`) and gap (`Is neither`) are excluded.

Drop $\alpha + \beta = 1$. Treat **uncollapsed Polarity** relative to the local axiom/distinction as the single ontological primitive: every locus carries two commensurate polar channels of the same kind — an affirmative weight (`Is` channel) and a negative/contrary weight (`Isn't` channel) — related by one fundamental **$\mathbb{Z}_2$ polarity-swap involution**:

$$
\tau : (\text{Is-degree}, \text{Isn't-degree}) \longmapsto (\text{Isn't-degree}, \text{Is-degree}).
$$

*(Rigorous precision note: One **ontological** primitive (`Polarity`) without the classical conservation axiom $\alpha+\beta=1$ carries **two** real degrees of freedom — equivalently one $\mathbb{Z}_2$-symmetric pair $(\alpha, \beta)$ — rather than one scalar parameter.)*

### 2.2 Canonical Decomposition into Four *Koṭis* (`S¹`)

Because $\tau$ swaps two commensurate modes of one polarity, Euclidean representation theory forces the $45^\circ$ orthogonal eigenspace split (matching the truth/knowledge axes of Belnap–Dunn $\mathcal{FOUR}$ / Fitting bilattices):

1. **Horizontal Axis $x$ ($\tau$-antisymmetric / Polar Bias, truth order $\le_t$):**
   - **$0^\circ$ (`Is`, $+x$, $y=0$):** pure affirmative commitment / dominance of `Is` over `Isn't` within neutral capacity.
   - **$180^\circ$ (`Isn't`, $-x$, $y=0$):** pure negative/contrary commitment / dominance of `Isn't` over `Is`.
2. **Orthogonal Axis $y$ ($\tau$-symmetric / Determination–Saturation, information order $\le_k$):**
   - **$90^\circ$ (`Is both`, $+y$, $x=0$):** **overdetermination / coincidence** — both `Is` and `Isn't` co-intensify above neutral equilibrium (paraconsistent overlap / mutual contention).
   - **$270^\circ$ (`Is neither`, $-y$, $x=0$):** **underdetermination / evacuation** — both `Is` and `Isn't` fall below neutral equilibrium (paracomplete suspension / gap / dual withdrawal).

```mermaid
flowchart TD
    ISBOTH["90° : Is both (alpha = beta > 1/2, overdetermined / overlap)"]
    IS["0° : Is (alpha > beta, alpha + beta = 1)"]
    ISNT["180° : Isn't (beta > alpha, alpha + beta = 1)"]
    ISNEITHER["270° : Is neither (alpha = beta < 1/2, underdetermined / void)"]
    CENTER["Origin (0, 0) : Symmetrically balanced center; h = 1 Apex A = singular 5th corner"]

    IS -->|"Upper Continuum: y > 0 (addition / co-presence before subtraction)"| ISBOTH
    ISBOTH -->|"Upper Continuum: y > 0"| ISNT
    IS -->|"Lower Continuum: y < 0 (evacuation / suspension before negation)"| ISNEITHER
    ISNEITHER -->|"Lower Continuum: y < 0"| ISNT
    IS -.->|"Degenerate classical line y = 0 hits center"| CENTER
    CENTER -.-> ISNT
```

Thus, around the excluded neutral center $(0, 0)$ (for $h < 1$, on/outside the cone $r \ge 1 - h > 0$), transitioning between `Is` ($0^\circ$) and `Isn't` ($180^\circ$) generates **exact topological circularity (`S¹`)** via two structurally distinct continuums:
- **Upper Semicircle ($\sin\theta > 0$, through `90° Is both`):** transition by **co-presence / addition before subtraction** (holding the new pole before releasing the old).
- **Lower Semicircle ($\sin\theta < 0$, through `270° Is neither`):** transition by **evacuation / subtraction before addition** (releasing the old pole into indeterminacy before asserting the new).

---

## 3. Mathematical Formalization: Four Candidates & Avoiding the `Is neither` Radial Trap

A head theory agent will immediately ask how `(Is-weight, Isn't-weight)` maps cleanly to Obelisk's unbounded horizontal plane $\mathbb{R}^2$ (`EuclideanSpace ℝ (Fin 2)` in [Geometry.lean](../../theory/proofs/lean/Obelisk/Geometry.lean) line 175). Here is the exact comparison — **including a crucial negative theorem against the naive linear map**.

### 3.1 Candidate M0 (REJECTED TRAP): Naive Additive Shift on $[0, \infty)^2$

Suppose one tries linear non-negative weights $m_+, m_- \in [0, \infty)$ with shift $c_0 > 0$:

$$
x = m_+ - m_-, \qquad y = m_+ + m_- - c_0.
$$

At $[0, c_0]^2$, the vertices sit at $(+c_0, 0), (0, +c_0), (-c_0, 0), (0, -c_0)$. **However, this fails catastrophically for unbounded exterior departure ($d > 0$):** because $m_+, m_- \ge 0$, every reachable point satisfies

$$
y + c_0 = m_+ + m_- \ge |m_+ - m_-| = |x| \quad \Longrightarrow \quad y \ge |x| - c_0.
$$

Consequently, **no point anywhere in the cone exterior with $y < |x| - (1-h)$ — in particular, zero departure $d > 0$ along `270° Is neither` ($x=0, y < -(1-h)$) — can ever exist** (verified across 1,000 random samples: 0 points violate $y \ge |x| - c_0$). **Do not adopt M0.**

### 3.2 Candidate M1 (RECOMMENDED CONSTRUCTIVE LIFT): Bounded Bilattice Logit–Hadamard Map

Let $(\alpha, \beta) \in (0, 1)^2$ be Fitting's **continuous bilattice truth-and-falsity pair** ($\alpha =$ affirmative degree, $\beta =$ negative degree). Apply the canonical symmetric logit transform and $45^\circ$ Hadamard rotation:

$$
a = \ln\!\left(\frac{\alpha}{1-\alpha}\right) \in \mathbb{R}, \qquad b = \ln\!\left(\frac{\beta}{1-\beta}\right) \in \mathbb{R}
$$

$$
\begin{pmatrix} x \\ y \end{pmatrix} = \frac{1}{\sqrt{2}} \begin{pmatrix} 1 & -1 \\ 1 & 1 \end{pmatrix} \begin{pmatrix} a \\ b \end{pmatrix} = \frac{1}{\sqrt{2}} \begin{pmatrix} a - b \\ a + b \end{pmatrix} \in \mathbb{R}^2
$$

with exact inverse $\alpha(x, y) = \sigma\!\left(\frac{y + x}{\sqrt{2}}\right)$, $\beta(x, y) = \sigma\!\left(\frac{y - x}{\sqrt{2}}\right)$ where $\sigma(u) = (1 + e^{-u})^{-1}$.

**Proven algebraic properties (checked numerically to $5.02 \times 10^{-14}$ max error):**
1. **Global diffeomorphism $(0, 1)^2 \xrightarrow{\sim} \mathbb{R}^2$:** Covers the entire ambient horizontal plane $\mathbb{R}^2$ with arbitrarily large radial departure $d = r - (1-h) \ge 0$ in **every** angle $\theta \in [0, 2\pi)$, including `270° Is neither` as $(\alpha, \beta) \to (0, 0)$.
2. **No arbitrary scale constant:** $(0, 1)^2$ fixes its neutral center canonically at $(\alpha, \beta) = (1/2, 1/2) \mapsto (0, 0)$.
3. **Exact partition by the classical simplex $\alpha + \beta = 1$:**
   - $\alpha + \beta = 1 \iff b = -a \iff y = 0$ (horizontal equator: `Is` $\leftrightarrow$ `Isn't`).
   - $\alpha + \beta > 1 \iff a + b > 0 \iff y > 0$ (upper half-plane: `Is both` overdetermined continuum).
   - $\alpha + \beta < 1 \iff a + b < 0 \iff y < 0$ (lower half-plane: `Is neither` underdetermined continuum).
4. **Exact corner limits:** $(1-\varepsilon, \varepsilon) \to 0^\circ$ (`Is`), $(1-\varepsilon, 1-\varepsilon) \to 90^\circ$ (`Is both`), $(\varepsilon, 1-\varepsilon) \to 180^\circ$ (`Isn't`), $(\varepsilon, \varepsilon) \to 270^\circ$ (`Is neither`).
5. **Exact bilattice symmetry group $V_4 \subset D_4 \subset O(2)$:**
   - **Negation involution $\tau(\alpha, \beta) = (\beta, \alpha)$** maps $(x, y) \mapsto (-x, y)$ (`Is` $\leftrightarrow$ `Isn't`).
   - **Conflation involution $\kappa(\alpha, \beta) = (1-\beta, 1-\alpha)$** maps $(x, y) \mapsto (x, -y)$ (`Is both` $\leftrightarrow$ `Is neither`).
   - **Quarter-turn $R_{90}(\alpha, \beta) = (1-\beta, \alpha)$** maps $(x, y) \mapsto (-y, x)$ (`Is` $\to$ `Is both` $\to$ `Isn't` $\to$ `Is neither` $\to$ `Is`), generating $D_4$.
6. **Isometric radial norm:** $r^2 = x^2 + y^2 = a^2 + b^2$.

### 3.3 Candidate M2 (Unbounded Intensity Variant): Positive Ratio Log-Polar Map

For strictly positive unbounded intensities $(m_+, m_-) \in (0, \infty)^2$ with a reference scale $m_0 > 0$:

$$
a = \ln\!\left(\frac{m_+}{m_0}\right), \quad b = \ln\!\left(\frac{m_-}{m_0}\right), \qquad x = \frac{1}{\sqrt{2}}\ln\!\left(\frac{m_+}{m_-}\right), \quad y = \frac{1}{\sqrt{2}}\ln\!\left(\frac{m_+ m_-}{m_0^2}\right).
$$

Shares M1's exact global geometry, symmetry group ($\tau: m_+ \leftrightarrow m_-$, $\kappa: m_\pm \mapsto m_0^2 / m_\mp$), and radiality, and connects naturally to log-lattice / product-pattern invariants (`OutAndBack` / `TheWall`), at the cost of requiring a scale constant $m_0$.

### 3.4 Candidate M3 (Abstract Geometric Core): Direct $\mathbb{Z}_2 \times \mathbb{Z}_2$ Order-Parameter Plane

In the **core formal theory / Lean**, treat the horizontal space directly as `EuclideanSpace ℝ (Fin 2)` equipped with the $V_4$-action $\tau(x, y) = (-x, y)$ and $\kappa(x, y) = (x, -y)$ naming the four cardinal rays:
- `isDir := (0 : ℝ)` ($+x$)
- `bothDir := (π / 2 : ℝ)` ($+y$)
- `isntDir := (π : ℝ)` ($-x$)
- `neitherDir := (-(π / 2) : ℝ)` ($-y$)

### 3.5 Design Recommendation for M1–M3

| Role | Recommended Choice | Why |
|---|---|---|
| **Core theory & Lean `Place`** | **M3** (direct Euclidean $(x, y)$ with $(\tau, \kappa)$ symmetries and $0, \frac{\pi}{2}, \pi, -\frac{\pi}{2}$ poles) | Zero disruption to `EuclideanSpace ℝ (Fin 2)`, preserves linear metric scale (`G29`), keeps application measurement rules outside core (`§8`, `W-083`). |
| **Canonical Bilattice Bridge / Derivation** | **M1** (with **M2** documented as multiplicative-channel counterpart) | Proves mathematically how **one polarity primitive** generates `(x, y)` globally onto $\mathbb{R}^2$, avoids the M0 floor trap, and provides the standard application lift for bounded `(α, β)` evidence. |

---

## 4. Structural Derivation: Why Polarity Symmetry Determines Radiality

### 4.1 Gauge-Fixing Lemma for Radiality

> **Status:** **[CANDIDATE THEOREM / MATHEMATICAL DERIVATION — proved in structure below, ready for Lean formalization]**

Consider any candidate 2D horizontal coordinate chart $(u, v) \in \mathbb{R}^2$:

1. **Before fixing polarity symmetry:** If $u$ and $v$ come from two distinct, uncoupled concepts (`local/global` and `input/output`), the group of admissible coordinate reparameterizations includes arbitrary independent axis shifts and anisotropic rescalings $(u, v) \mapsto (\lambda_1 u + c_1, \lambda_2 v + c_2)$ ($\lambda_1, \lambda_2 > 0$). Under that freedom, Euclidean radius $\sqrt{u^2 + v^2}$ is **not invariant (gauge-undetermined)** — changing measurement units between the two concepts alters both angle $\theta$ and relative radii $r_1 / r_2$.
2. **Once the $\mathbb{Z}_2 \times \mathbb{Z}_2$ Polarity–Conflation symmetries $(\tau, \kappa)$ are required:**
   - **Unique invariant origin:** The fixed-point locus $\{p \in \mathbb{R}^2 : \tau(p) = p \land \kappa(p) = p\}$ is a singleton, pinning $(0, 0)$ without arbitrary translation freedom ($c_1 = c_2 = 0$).
   - **Canonical orthogonal split:** Requiring $\tau$ and $\kappa$ to act as orthogonal reflections uniquely determines the horizontal/vertical axes up to sign ($x$ odd under $\tau$, $y$ odd under $\kappa$).
   - **Commensurate scale:** Because the two primitive polar modes $(\alpha, \beta)$ are exchanged by $\tau$ ($\alpha \leftrightarrow \beta$), any $\tau$-invariant Euclidean metric forces equal unit weight on both channels ($\lambda_1 = \lambda_2 = \lambda$). Only a single overall isotropic scale $\lambda > 0$ remains free.
3. **Cone normalization fixes the remaining scalar:** Fixing the cone base radius at $h = 0$ to $r_{\text{cone}}(0) = 1$ (from [Geometry.lean](../../theory/proofs/lean/Obelisk/Geometry.lean) lines 8–10, `G10`) eliminates $\lambda$.

**Conclusion:** Only *after* `Is / Isn't` symmetry and conflation symmetry are defined does radiality $r = \sqrt{x^2 + y^2}$ become a coordinate-invariant measure of **polar symmetry-breaking magnitude** away from the balanced origin, and only then does **departure** $d = r - (1 - h)$ measure excess polar differentiation beyond the cone's horizon at height $h$.

### 4.2 Disambiguating Center, `270° Is neither`, Apathy (`L2 = 0`), and Apex `A`

A common semantic pitfall is conflating `(0, 0)`, `Is neither`, and `apathy`. Under the `W-090` / `W-093` fixed-place separation (*`Cell`/`Place` = canvas pixel; `Expression`/`L2` = activity sitting on the canvas*), all four are strictly distinct:

| Locus / Quantity | Formal Coordinates / Status | Exact Meaning under Polarity $\to$ *Catuṣkoṭi* |
|---|---|---|
| **Neutral Axis `(0, 0, h)`** ($h < 1$, $r = 0$) | $(x, y) = (0, 0)$; $\theta$ **undefined** | Unique $V_4$-invariant equilibrium ($\alpha = \beta = 1/2$ in M1): zero polar symmetry breaking at height $h$. Deepest interior center of the cone. |
| **Apex `A` `(0, 0, 1)`** ($h = 1$, $r = 0$) | $r_{\text{cone}}(1) = 0$; `h < 1` excludes occupants (`W-020`) | Pre-polar / non-polar reference point `A` beyond all four directional *koṭis* — exact structural counterpart of Graham Priest's **5th corner `e`** in $\text{FDE}^e$. |
| **Ray `270°` (`Is neither`)** ($r \ge 1 - h > 0$) | $(x, y) = (0, -r)$; $d = r - (1 - h) \ge 0$ | **Active underdetermination / dual-refusal posture:** $\alpha = \beta < 1/2 \to 0$. At $d = 0$, compatible suspension aligned with $A$; as $d \gg 0$, extreme detached refusal / negative-space divergence from $A$. |
| **Apathy / Quiet Pixel** ($L2 = 0$ or $\phi(p) = 0$) | Zero scalar excitation / activation (`W-082`) | **Absence of salience/activity** at places across the canvas — *not* geometric placement at `270°`. An occupied `270°` pixel with high $L2$ actively realizes "neither-nor" relative to $A$. |

---

## 5. Dynamics Interface, Compatibility (`S31`), Height (`MISSED b2`), and Domain Projections

### 5.1 Static Symmetry vs. Non-Invertible / Dynamical Asymmetry (`#194`, `#195`)

1. **Static geometry remains $SO(2)$-invariant (`S31` / `G24` preserved):** Compatibility `compat` remains strictly a function of departure $d = r - (1 - h)$ (full at $d = 0$, strictly decreasing with $d$). Nothing in the core cone imposes logical entailment rules ($p \vdash q$) between directions (`S31` strictly satisfied).
2. **Non-invertible 1D coarse-graining splits `90°` from `270°`:**
   - Any signed 1D polarity projection $\Pi_x(x, y) = x$ (net balance) is **non-invertible**: its kernel collapses the entire $y$-axis, rendering **`Is both` $(0, +r)$**, **`(0, 0)`**, and **`Is neither` $(0, -r)$** indistinguishable at $x = 0$ (mirroring the non-invertible kernel of `Dn`/`Ac` projections in recent lattice work).
   - A total-intensity / co-presence observable $\propto e^{\sqrt{2} y}$ breaks the conflation symmetry $\kappa(x, y) = (x, -y)$ dynamically: traversing the upper arc (**`Is both`**, high overlap/interference/heat) differs physically and hysteretically from traversing the lower arc (**`Is neither`**, evacuation/decoupling). Thus while $\tau$ (`Is` $\leftrightarrow$ `Isn't`) can remain an exact dynamical symmetry under symmetric `W-082` salience, $\kappa$ (`Is both` $\leftrightarrow$ `Is neither`) is generically broken by dissipative/interactive dynamics.

### 5.2 Interface with `height` ($h \in [0, 1]$) and `45°` (`G10`, `MISSED b2`) — Kept Explicitly Open

Will questioned the current prose label `"material/constitutive"` for `height` on 2026-11-11 (`MISSED b2` in [MISSED.md](../../records/runs/20261111-seal/MISSED.md) line 90: *"why does z 'height'? ???? constitutive???? what are you thinking"*) and again raised height's systematic role in this thread. **This spec keeps height's prose semantics explicitly open and decoupled**, recording only two exact geometric facts:

1. At height $h$, vertical depth below $A$ is $D = 1 - h$, and the $45^\circ$ cone surface $r_{\text{cone}}(h) = 1 - h$ sets the **1:1 aspect threshold** ($r / D = 1$): the cone surface is where horizontal polar symmetry-breaking amplitude $r$ equals depth $D$ from $A$, shrinking monotonically to the $r = 0$ apex singularity as $h \to 1$.
2. Replacing the *horizontal* axes (`local/global, input/output`) with Polarity $\to$ *Catuṣkoṭi* does **not** depend on choosing a new vertical label for `h`; height (`S15` vs `MISSED b2`) can be decided independently or paired cleanly once the horizontal transition is settled.

### 5.3 Domain Specializations (`W-083` Preserved)

The general core requires no human, linguistic, or social referent (`W-083`). Domain frameworks enter as **application-level specializations** of `(Is, Is both, Isn't, Is neither)` (mirroring `S17`'s placement of `means/ends` in essays):

- **Socio-physical / Deontic specialization:** `Is` = obligatory/enacted norm; `Isn't` = forbidden/opposed norm; `Is both` = normative dilemma / contested overlap; `Is neither` = unregulated indifference / void; higher $d$ = increasingly incompatible divergence from reference $A$.
- **Boundary-Cone dynamical specialization (`O1` / `Spin-1`):** `Is` = constructive activation ($u^+$); `Isn't` = oppositional activation ($u^-$); `Is both` = contested hot seam ($E^+ E^- \neq 0$); `Is neither` = uncontested decoupling/silence.
- **Systems / Architectural specialization (`local/global, input/output`):** If an application still tracks spatial scope (`local/global`) or causal boundary (`input/output`), it declares them as **application-level observables or projections**, not Obelisk's universal primitive coordinates.

---

## 6. Verified Carrier, Register, and Lean Impact Inventory

All file paths, line ranges, claim IDs, and Lean declarations below were directly inspected against the current workspace:

| Layer | File & Exact Target | Current Content | Proposed Change if Adopted |
|---|---|---|---|
| **Approved Text** | [CURRENT-POSITION.md](../../theory/CURRENT-POSITION.md) (lines 39–45, 49–51) | `local/global`, `input/output`; `global 0°, output 90°, local 180°, input 270°` (`S40`, `S49`) | Replace horizontal axes with uncollapsed `Polarity` (`Is` / `Isn't`) generating `Is 0°, Is both 90°, Isn't 180°, Is neither 270°`; move `local/global, input/output` out of primitive core; mark `S40`/`S49` horizontal clauses superseded via new `TC-*`. |
| **Theory Prose** | [THEORY.md](../../theory/THEORY.md) (lines 67–84) | `Axes and coordinates` mirrors `S40`/`S49` | Sync with new `CURRENT-POSITION` change record. |
| **Formal Signature** | [SIGNATURE.md](../../theory/formalization/SIGNATURE.md) (`Σ-C6` line 58, `Σ-F3` line 72) | `localGlobal ↦ (global, local)`, `inputOutput ↦ (output, input)`, quarter-turn notes | **Choice point:** either replace `Axis ×3, Pole ×2` in `Σ-C6` with `Polarity` + 4 *koṭi* poles (`isDir`, `bothDir`, `isntDir`, `neitherDir`) OR represent `(biasAxis, detAxis)` as derived $\tau/\kappa$ eigen-axes of one `Polarity` primitive. |
| **Formal Ontology** | [ONTOLOGY.md](../../theory/formalization/ONTOLOGY.md) (lines 23–37, line 132) & [ONTOLOGY.json](../../theory/formalization/ONTOLOGY.json) | `LocalSpace -- "hasAxis (exactly 3)" --> AX`, `hasPole (exactly 2)` | Update graph cardinality: 1 vertical axis (`height`, label open) + 1 horizontal `Polarity` generator inducing $(x, y)$ / 4 cardinal *koṭis* (not two independent primitive axis objects). |
| **Claims Register** | [CLAIMS.jsonl](../../theory/CLAIMS.jsonl) rows `CL-013`, `CL-014`, `CL-016`, `CL-017`, `CL-105`, `CL-112`, `CL-140`, `CL-180` | Index `S40`/`S49` and `local/global, input/output` statements | Mark retired/superseded with dated `tc_applied` provenance and insert new rows on Will's approval. |
| **Lean Core Poles** | [Geometry.lean](../../theory/proofs/lean/Obelisk/Geometry.lean) (`globalDir`, `outputDir`, `localDir`, `inputDir` lines 58–63; `input_at_every_height` lines 169–171; line 175) | 4 angle constants `(0, π/2, π, -π/2)` and docstrings | Rename or add aliases (`isDir`, `bothDir`, `isntDir`, `neitherDir`); update docstrings; prove new module/section for M3 ($\tau, \kappa, R_{90}$ $V_4/D_4$ actions, unique fixed origin, M1 `logit`–Hadamard diffeomorphism & radiality gauge lemma). |
| **Downstream Lean** | [Arrangement.lean](../../theory/proofs/lean/Obelisk/Arrangement.lean), [Cells.lean](../../theory/proofs/lean/Obelisk/Cells.lean), [FieldReadings.lean](../../theory/proofs/lean/Obelisk/FieldReadings.lean), [PlaceLattice.lean](../../theory/proofs/lean/Obelisk/PlaceLattice.lean), [Lipschitz.lean](../../theory/proofs/lean/Obelisk/Lipschitz.lean), [LatticeDynamics.lean](../../theory/proofs/lean/Obelisk/LatticeDynamics.lean), [LevelMotionFacts.lean](../../theory/proofs/lean/Obelisk/LevelMotionFacts.lean), [MoveKinds.lean](../../theory/proofs/lean/Obelisk/MoveKinds.lean), [Interior.lean](../../theory/proofs/lean/Obelisk/Interior.lean) | Use `globalDir` as canonical `0`-slice angle or `localDir` as antipodal `π` witness | **0 algebraic/mathematical theorem breakages.** Every core cone, State Law, [RightAngleLaw.lean](../../theory/proofs/lean/Obelisk/RightAngleLaw.lean), [WedgeLorentz.lean](../../theory/proofs/lean/Obelisk/WedgeLorentz.lean), [WholeSystem.lean](../../theory/proofs/lean/Obelisk/WholeSystem.lean), and [RoundTheAxis.lean](../../theory/proofs/lean/Obelisk/RoundTheAxis.lean) theorem holds identically under `isDir`/`isntDir` (`0`/`π`) or any angle. |

---

## 7. Adversarial Stress-Tests & Open Decisions Ballot

### 7.1 Six Questions an Adversarial Reviewer Should Check

1. **Invariant-of-Domain Check:** Does "just polarity" sneak 2 dimensions from 1 real number? **Pass (scoped accurately):** Classical polarity is 1D *only* because $\alpha + \beta = 1$ is imposed as an axiom; uncollapsed polarity $(\alpha, \beta)$ without $\alpha + \beta = 1$ is **one** conceptual/relational primitive carrying two commensurate degrees of freedom swapped by $\tau$.
2. **Unbounded Exterior Check (M0 vs M1/M3):** Can every direction $\theta \in [0, 2\pi)$ — specifically `270° Is neither` — attain arbitrarily large departure $d = r - (1-h) > 0$? **Fails under M0** ($y \ge |x| - c_0$ blocks `Is neither` exterior); **Passes cleanly under M1 and M3.**
3. **`W-083` Domain-Generality Check:** Do `Is`, `Isn't`, `Is both`, `Is neither` force human, linguistic, or social concepts into core? **Pass:** purely structural polarity statuses applicable equally to physical spin/field overlap, chemical activation/inhibition, logical/epistemic evaluation, or social norms.
4. **`S31` Non-Entailment Check:** Does referencing *catuṣkoṭi* / Belnap $\mathcal{FOUR}$ smuggle logical entailment ($\vdash$) into cone compatibility? **Pass:** only the state-space lattice geometry is used to generate `(x, y, r, θ)`; compatibility stays graded strictly by departure $d$ with no entailment relation.
5. **Dual-Void Disambiguation Check:** Is `270° Is neither` confused with `apathy` ($L2 = 0$) or the neutral center $(0, 0)$? **Pass:** strictly separated by radiality ($r \ge 1 - h > 0$ vs $r = 0$) and by `W-093` canvas vs excitation separation.
6. **Lean Regression Risk:** Would renaming/replacing the four pole constants invalidate proved core theorems? **Pass:** zero non-docstring proofs depend semantically on `global/output/local/input` (`outputDir` has 0 downstream callers).

### 7.2 Open Decisions Ballot (Requires Will / Head Theory Agent Word Before Editing Core Carriers)

1. **D-1 (Scope of Replacement):** Adopt `Polarity -> Catuṣkoṭi` as a **clean replacement** of `(local/global, input/output)` in `CURRENT-POSITION.md` / `SIGNATURE.md`, or stage it first as a **candidate Lean + proposal module** alongside existing text?
2. **D-2 (Formalization Choice M3 vs M1):** Adopt **M3** (direct $(x, y) \in \mathbb{R}^2$ with $\mathbb{Z}_2 \times \mathbb{Z}_2$ symmetries in core Lean) + **M1** (logit–Hadamard diffeomorphism from $(0, 1)^2$) as canonical bilattice derivation, or bake M1/M2 directly into core types?
3. **D-3 (Disposition of `local/global` and `input/output`):** Demote both to **application/domain projections** (exact `S17` precedent for `means/ends`) vs. retain as optional non-primitive architectural tags?
4. **D-4 (`ONTOLOGY.md` Axis Count Revision):** Replace *"There are exactly three axes, each with two poles"* with *"one vertical axis (`height`, open label) + one horizontal `Polarity` generator splitting orthogonally into Polar Bias ($x$) and Determination ($y$)"*?
5. **D-5 (`height` Coordination, `MISSED b2`):** Keep `height` ("material/constitutive") strictly decoupled and open for now, OR open a follow-up pass uniting `h` with the critical polar horizon $r_{\text{cone}}(h) = 1 - h$?
6. **D-6 (Conflation Asymmetry $\kappa$):** Keep core cone geometry strictly $SO(2)$-symmetric (fixing all $\kappa$ breaking inside candidate **Governing Dynamics** modules only), matching `S27`?

---

## 8. References

### Repository Evidence Checked
- [CURRENT-POSITION.md](../../theory/CURRENT-POSITION.md) (lines 39–102), [THEORY.md](../../theory/THEORY.md) (lines 67–115), [SIGNATURE.md](../../theory/formalization/SIGNATURE.md) (lines 53–73), [ONTOLOGY.md](../../theory/formalization/ONTOLOGY.md) (lines 1–155), [GAPS.md](../../theory/formalization/GAPS.md) (lines 81–280), [TRACE.md](../../theory/formalization/TRACE.md) (lines 1–100), [APPROVALS.jsonl](../../theory/APPROVALS.jsonl) (lines 125–141)
- [Geometry.lean](../../theory/proofs/lean/Obelisk/Geometry.lean) (lines 58–176), [RightAngleLaw.lean](../../theory/proofs/lean/Obelisk/RightAngleLaw.lean) (lines 181–214), [Arrangement.lean](../../theory/proofs/lean/Obelisk/Arrangement.lean) (lines 217–313), [Cells.lean](../../theory/proofs/lean/Obelisk/Cells.lean) (lines 815–898), [WedgeLorentz.lean](../../theory/proofs/lean/Obelisk/WedgeLorentz.lean) (lines 101–200)
- [MISSED.md](../../records/runs/20261111-seal/MISSED.md) (lines 1–100), [HANDOFF.md](../../records/runs/20261111-seal/HANDOFF.md) (lines 1–100), [Obelisk_Part4_Closed_Governing_Law_Package.md](../handoffs/boundary-cone-dynamics-20261112/Obelisk_Part4_Closed_Governing_Law_Package.md) (lines 1–100)
- **Session Transcript:** [polarity-catuskoti-transcript-2026-11-12.md](polarity-catuskoti-transcript-2026-11-12.md) (Turns 1–14, 2026-11-12)

### External Mathematical & Logical Literature (Verified via Search)
- **Belnap–Dunn Four-Valued Logic (`FOUR` / FDE):** N. Belnap, four-valued epistemic logic; J. M. Dunn, algebraic semantics for First-Degree Entailment.
- **Bilattices, Negation & Conflation ($\le_t$, $\le_k$, $V_4$), and Continuous Bilattices $[0, 1]^2$:** M. Ginsberg (1988), bilattices; M. Fitting, bilattice negation/conflation and logic programming semantics; O. Arieli & A. Avron, logical bilattices.
- **Nāgārjuna's *Catuṣkoṭi*, Non-Implicative Negation (*Prasajya*), and Fifth Corner ($\text{FDE}^e$):** G. Priest (2018), *The Fifth Corner of Four: An Essay on Buddhist Metaphysics and the Catuṣkoṭi*; J. Westerhoff, *Nāgārjuna's Metaphysics*.
- **Discrete Symmetry Breaking ($\mathbb{Z}_4 / \mathbb{Z}_2 \times \mathbb{Z}_2 \to U(1)$) & Two-Component Order Parameters:** Clock-model / multi-component Landau-Ginzburg amplitude ($r$) and phase ($\theta$) decomposition.
