# Obelisk

Original explanatory prose: Obelisk contributors, licensed under [CC BY 4.0](../LICENSES/CC-BY-4.0.txt).

This is an editorial explanation, not approval of new definitions. Read the [connected research](CONNECTED-RESEARCH.md) for external connections and their limits. The [integration note](RESEARCH-INTEGRATION.md) states the document boundary.

## 1. What the model represents

Obelisk is a formal geometric representation of a system relative to a fixed local reference. That reference is called its **axiom**, written $A$.

The model separates the reference from the system's expressed state. It also separates activation from measured change. A system can have high activation without a reduction in its geometric residual.

The representation has two related parts:

- A three-dimensional geometry describes cells relative to $A$.
- A State Law determines whether observations over a window support a numerical reading.

The geometry is not replaced by the reading. The reading is not a law that causes the system to change.

This document describes the current theory. It distinguishes definitions, conditional mathematical results, application choices, and open hypotheses. It is not an empirical validation or a proof package. On 2026-10-22 Will ruled that cells are the fundamental units, that expression and content are no longer units, that a cell's height and direction may differ between moments, that nothing can be placed inside the cone, that a point level with $A$ is not an occupant, that motion along a ray from $A$ is measured change, and that $L2$ is activation and a degree ([TC-020](changes/TC-020-cells-are-the-fundamental-units.md)). This edition applies those rulings. Sentences that rest on the earlier content/expression units are marked superseded where they stood; the open items that the rulings left (containment of every cell, what an agent is, whether $L2$ may be computed from cells, the drawing rule, and others listed in TC-020) are not decided here. *Note, 2026-10-29 (TC-026, W-054):* what an agent is has since been answered (Will: "3"; see §3). *Note, 2026-10-29 (TC-027, W-055):* whether the activation value may be computed from cells has since been answered: it stays given from outside (§5).

## 2. The local reference

### Axiom and local space

An axiom defines its local space. Different axioms define different spaces, although each space uses the same reference-cone shape.

The axiom is not a parameter that the model adjusts to improve a fit. If the axiom changes, the space it defines also changes. The model does not infer or select the axiom from the observed expressions.

One **invocation** is one use of the model on one local space over an ordered interval of moments. It names one fixed axiom, or records that no axiom is fixed.

The local axiom must be distinguished from the mathematical assumptions used to analyze the model. Using an axiom as a local reference does not establish its universal truth.

### Operativity: L1

$L1$ records whether $A$ is operative with respect to its local space:

- $L1=1$: $A$ is operative.
- $L1=0$: $A$ is not operative.

The identity of an axiom, its identification in an application, and its operativity are different matters. Naming an axiom does not establish that it is operative. The theory supplies no automatic detector for either identification or operativity.

$L1$ is defined relative to an axiom. When no axiom is fixed, the State Law reports **Absent**, not a measured zero.

## 3. Cells, state, and observation

A **cell** is the fundamental unit placed in the geometry (Will, 2026-10-22: "it's "cells" and those are the fundamental units."; TC-020, W-018). A cell carries a label, and at each moment at which it is present it has one position on or beyond the reference cone's lateral surface, below the level of $A$. It cannot occupy the apex, which is reserved for $A$, and a point level with $A$ is not an occupant of $A$'s space (TC-020, W-020). A cell's position may differ between moments in height, direction and departure (TC-020, W-017, W-024, W-025). A turned cell is the same cell: identity is by label at the level of the theory (TC-020, W-026).

*Superseded 2026-10-22 (TC-020, W-018):* the earlier wording, "Content occupies the local space through its expressions" and "An expression is how content manifests relative to $A$ at a moment. It is the fundamental unit placed in the geometry", rested on content and expression as units. Neither is a unit of the theory now. The word "expression" is kept in this document only where a historical ruling is quoted. *Qualification, 2026-10-27 (TC-023):* that last sentence is not accurate as written. The noun "expression" also stands outside quotation marks in three kinds of place. First, sentences Will approved, kept word for word as history: the construction paragraph in §8 ("does not compute $A$ from the expressions", W-002), where it reads "cells", and items 2 and 4 of the list in §10 (W-010), which the note beneath that list addresses. Second, one sentence in §2 in this document's own wording, which predates the cell rulings and is left as written: "The model does not infer or select the axiom from the observed expressions", where it reads "the observed cells". Third, places that name the retired unit, or the containment condition named after it, in order to record the ruling: §1, this section, §5 and the note beneath the §10 list. Outside these places and quotations it does not occur.

The cell is not restricted to language. A text application and a biological application require different mappings and evidence. The shared term does not establish a shared measurement method. Whether cells have a size or capacity of their own, whether two cells may occupy one point, and whether a cell with zero activation is present in the configuration are open (TC-020, D8, D13, D14).

A **state** is predictively sufficient: given it, earlier history adds nothing to prediction of the next moment. Sufficiency does not require minimality. **Configuration** is its present-cell projection (the cells present at the moment, each at its position), and **trace** names what earlier moments leave behind; these named readable parts are not exhaustive. Target and response variables may occupy other parts of the full state, or be explicitly conditioned application inputs, without being equated with trace. Agents, $L1$, and $L2$ are not components of the configuration.

An **instance**, also called a **record** or **snapshot**, is a point-in-time observation of state. A record can be incomplete or inaccurate. Direct observations, indirect estimates and the underlying state are distinct; latent does not mean unmeasurable. An application declares its evidence and measurement rules. A forecast must not masquerade as an observed endpoint.

A **reading** describes a window between records. A single snapshot is not a reading.

An **agent** is what works on content such that, to some varying degree, that content is expressed. Its reference configuration is an attractor: a target pattern distinct from the present configuration and from the axiom. History-dependent response does not itself establish target change. Target dynamics, if used in an application, must be explicit; no universal adaptation law is selected and the fixed-target case remains. Agents can contain smaller agents. *Referent note, 2026-10-22 (TC-020):* the agent definition above is Will's (W-008) and is retained as his words, but content and expression are no longer units of the theory, so the definition has no referent until Will decides what an agent is now (D4: "Unsure"). Nothing here replaces it. *Answered, 2026-10-29 (TC-026, W-054):* asked what an agent is now that cells are the units, Will answered "3", choosing the reading put to him as: an agent "is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell". The definition above keeps its form with cells in place of content and expression as the things worked on. An agent is not one cell and not a cluster of cells; its reference configuration is the target pattern toward which the cells it moves tend and return when disturbed, distinct from the present configuration and from the axiom. The reading put to Will does not mention the clause "to some varying degree, that content is expressed"; whether it has a cell counterpart is not yet said. "Agents can contain smaller agents" stands as Will's words; what containment means for agents that are not sets of cells is not yet said. Nothing here selects a law of motion (W-050).

Whether an agent persists across moments is an empirical question. Each application also declares how it identifies the same cell across records; at the level of the theory, identity is by label (TC-020, W-026).

## 4. The reference geometry

### Axes and coordinates

The three primitive axis pairs are:

- **material/constitutive**;
- **local/global**;
- **input/output**.

Height follows the material/constitutive continuum. It runs from $0$ at the material end to $1$ at $A$, the constitutive end.

Direction around the vertical axis represents the local/global and input/output mix. The pole placement is:

- global: $0^\circ$;
- output: $90^\circ$;
- local: $180^\circ$;
- input: $270^\circ$.

Height, direction, and departure are true scales in the model. In particular, equal height steps represent equal amounts on the material/constitutive scale. Assigning observed cells to those scales is the application's measurement problem.

Pole placement does not establish statistical or causal independence. The input pole does not necessarily lean toward constitutive.

Moments are ordered, but they are not a fourth geometric axis. An application can use discrete or continuous moments.

### Cone and departure

Write a point as $p=(x,h)$, where $x\in\mathbb{R}^2$ is horizontal position and $h$ is height. Let $r=\lVert x\rVert$ be distance from the vertical axis.

The reference cone is the solid region

$$
C=\{(x,h):0\leq h\leq1,\ \lVert x\rVert\leq1-h\}.
$$

Its base radius and height are both $1$. Its sides are at $45^\circ$, and its apex is $(0,0,1)$, the position of $A$.

At height $h$, the lateral surface has radius $1-h$. A cell's **departure** is

$$
d(p)=\lVert x\rVert-(1-h).
$$

A cell has $d\geq0$ and $h<1$. Zero departure places it on the lateral surface, except at the reserved apex. Nothing can be placed inside the cone (Will, 2026-10-22: "no, nothing can be placed inside the cone."; TC-020, W-016); the cone's interior is an accounted region (section 8), not a place cells are. A point at height $1$ off the axis is level with $A$ and is not an occupant of $A$'s space (TC-020, W-020).

*Superseded 2026-10-22 (TC-020, W-017, W-024, W-025):* the earlier rule "Content fixes a ray: its height and angular direction relative to $A$. That ray remains the same across moments. Expressions of the same content can differ in departure along it" is withdrawn. Will: "we're ditching the fixity of the height when measuring the departure ray.", read as "Different heights at different moments"; azimuth "Can change". A cell's height and direction may both differ between moments. Departure is still measured horizontally from the lateral surface at the cell's current height; the measuring frame is $A$, and distance from the surface is a measured quantity derived in that frame (TC-020, W-022, W-023). The departure line is not a ray from the apex; whether departure should instead be read along the ray from $A$ through the cell is not ruled (TC-020, reading (c)).

A cell's compatibility is full at zero departure and decreases strictly as departure increases. No compatibility formula is selected. A cell is compatible with $A$ when it can be placed in $A$'s space at all.

**Compatibility is not entailment.** A compatible statement need not follow logically from $A$. The geometry supplies no entailment relation.

### State space and exterior residual

A configuration does not itself select a drawing rule. A **drawing rule** maps the configuration to its enclosing geometric **state space**, written $S(\sigma)$ for state $\sigma$ through its configuration projection. This region is not the carrier of full predictive states or the set of reachable configurations. Trace can affect endpoint configurations and hence the reading indirectly, but does not directly change the measured geometry at a fixed configuration. No trace-sensitive geometry is adopted.

The state space must:

- contain the reference cone;
- contain every cell of the state (reopened 2026-10-22: Will's answer to "must the envelope contain every cell?" was "Idk yet"; the condition stays as ruled text, not as settled, until he decides; TC-020, W-029);
- remain between heights $0$ and $1$;
- have finite volume.

Measurability is required for the volume statements. The general theory does not select one drawing rule.

The **exterior residual** is the part of the state space outside the cone:

$$
R(\sigma)=S(\sigma)\setminus C.
$$

Its volume, also called the **gap**, is

$$
g(\sigma)=\operatorname{vol}(S(\sigma))-\operatorname{vol}(C)
          =\operatorname{vol}(R(\sigma))\geq0.
$$

The reference cone has volume $\pi/3$. Its shape is fixed; the observed state space is a different object.

A gap is not a measure of required effort. Different amounts of work can produce the same gap reduction. A system can also exhaust its feasible improvements without reaching the reference surface.

## 5. Activation: L2

Activation is what $L2$ is measuring (Will, 2026-10-22: "activation is what L2 is measuring."; TC-020, W-019), and $L2$ is a degree, not an amount ("L2 is a degree"; TC-020, W-027): a system of identical cells at activation $x$ has $L2=x$ whatever their number. Activation is the magnitude of $L2$. *Superseded 2026-10-22 (TC-020, W-019):* the earlier gloss "$L2$ represents the expression of the state of the content filling the space. Content that is not expressed is stateless in this representation" rested on content and expression as units and is withdrawn as a gloss. Whether a cell with zero activation is present in the configuration is open (TC-020, D13).

$L2$ is one system-level scalar per window. The theory receives that value, or receives missing evidence. It does not calculate $L2$ from agents, cell coordinates, or the gap. Whether $L2$ may instead be computed from cells by a declared aggregation is open (TC-020, D5: "Unsure"); until ruled, the received form stands. *Answered, 2026-10-29 (TC-027, W-055):* asked whether this value is given from outside or computed from the cells, Will answered "Keep it given from outside". The received form stands as ruled. An application may measure activation or break it down as it declares; the theory takes the value the application supplies.

Known values satisfy

$$
0\leq L2\leq1.
$$

When $A$ is operative, a known $L2$ must be positive:

$$
0<L2\leq1.
$$

An application declares its measurement, weighting, aggregation, and calibration. It can retain distributions and detailed patterns as additional evidence. Those patterns are not a replacement definition of the scalar $L2$.

Agents can be measurement units within an application. They are not a mandatory population from which the general theory computes $L2$. What an agent is, now that content and expression are not units, is open (TC-020, D4). *Answered, 2026-10-29 (TC-026, W-054):* an agent is whatever moves cells toward a target pattern and back to it when disturbed (§3); the general theory still does not compute activation from agents.

Activation is not correctness, effort, or achieved progress. High $L2$ can coexist with a shrinking, unchanged, or growing gap. Known zero and missing evidence are different cases.

## 6. Measured change: L3

A window is written

$$
W=(t',t],\qquad t'<t.
$$

It lies within one invocation. The operativity conditions apply after $t'$ through $t$, including $t$. The record at $t'$ supplies the starting gap.

Let $g_{\mathrm{start}}$ and $g_{\mathrm{end}}$ be the gaps readable from the two endpoint records. The raw signed change is

$$
\Delta g(W)=g_{\mathrm{start}}-g_{\mathrm{end}}.
$$

A shrinking gap therefore gives a positive raw change.

$L3$ is the normalized signed change:

$$
L3(W)=n(\Delta g(W)).
$$

An admissible normalization $n$ must:

- map zero to zero;
- be strictly increasing;
- return values in $[-1,1]$.

No particular normalization formula is selected. The definition is not a time derivative and does not divide by elapsed time.

$L3$ uses only the two endpoint records. Record accuracy is the application's measurement responsibility. A correct calculation on inaccurate records does not establish the true change in the system.

Zero net change does not establish that nothing happened between the records. Opposing changes can produce the same starting and ending gap.

## 7. The State Law

The State Law defines when a numerical reading exists. It is a calculation on well-formed windows, not an empirical law that drives change.

### Check consistency first

Windows are cut at every change of $L1$, so $L1$ is constant on each window.

For a fixed axiom, the following pairings are contradictory:

- $L1=1$ with a known $L2=0$;
- $L1=0$ with a known $L2>0$.

Such a window receives **no verdict** and is flagged as contradictory data. It must not be converted to **Unsigned** or a numerical zero.

### Conditions for a reading

For a well-formed window $W=(t',t]$ within one invocation, a reading is defined **if and only if**:

1. $A$ is fixed over $W$.
2. $L1=1$ throughout $W$.
3. $L2(W)$ is known and positive.
4. $L3(W)$ is readable from the records at $t'$ and $t$.

When all four conditions hold,

$$
V(W)=L2(W)\,L3(W),\qquad -1\leq V(W)\leq1.
$$

Since $L2$ is positive, $V$ has the same sign as $L3$, and

$$
V(W)=0\quad\Longleftrightarrow\quad L3(W)=0.
$$

$L1$ is a precondition, not an extra factor used to turn an undefined reading into zero.

### Outcomes without a number

For other well-formed windows, the report is:

- **Absent:** no $A$ is fixed.
- **Inoperative:** $A$ is fixed; $L1=0$ at some moment of $W$; $L2(W)$ is not known to be positive.
- **Unsigned:** $A$ is fixed; $L1=1$ throughout $W$; $L2$ or $L3$ evidence is missing or unreadable.

Fewer than two usable endpoint records cannot supply $L3$. When the other Unsigned conditions hold, the result is Unsigned.

Only a reading carries a number. Absent, Inoperative, Unsigned, contradictory data, and a measured zero are not interchangeable.

The product $V=L2\times L3$ does not determine what causes a change. It also does not make $L2$ and $L3$ statistically or causally independent.

## 8. The interior accounted for by cells

The cone's interior is not modeled as an independent collection of occupants. Its accounted part is determined by the cells through a fixed geometric pairing.

Measure horizontal distance and height in the same unit. For points $p=(x_p,h_p)$ and $q=(x_q,h_q)$, define

$$
B(q,p)=\langle x_q,x_p\rangle+(1-h_q)(1-h_p).
$$

This is the dot product of their vectors measured from $A$. A cell at $p$ **opposes** a cone point $q$ when $B(q,p)<0$. Their directions from $A$ are then more than a right angle apart. A zero pairing is not opposition.

These directions from $A$ must not be confused with the horizontal line along which departure is measured from the lateral surface at the cell's height. Because the pairing sees a cell only through its direction from $A$, a cell moving along a ray from $A$ changes nothing in the accounted interior; it does change $L3$ (TC-020, W-021), so the interior share can never stand in for $L3$.

The **dual interior** of state $\sigma$ is

$$
I(\sigma)=\{q\in C:\ B(q,\operatorname{place}(c))\geq0
\text{ for every cell }c\text{ in }\sigma\}.
$$

It contains the cone points that no cell in the state opposes. The **interior residual** is $C\setminus I(\sigma)$. Its volume and share are

$$
IRV(\sigma)=\operatorname{vol}(C\setminus I(\sigma)),\qquad
\iota(\sigma)=\frac{IRV(\sigma)}{\pi/3},\qquad 0\leq\iota\leq1.
$$

This construction uses the self-duality of the full 45° cone under the stated Euclidean pairing and common unit. The full cone extends from A beyond the base. The bounded reference solid is a truncation; it is not itself that self-dual cone. The construction adds no independent interior drawing rule and does not compute $A$ from the expressions. See the [exact geometric connection](CONNECTED-RESEARCH.md#8-exact-geometry-gives-connections-without-physical-identity).

### Consequences of the construction

For valid cell positions under this pairing:

- The interior residual is zero exactly when every cell has zero departure.
- One cell opposes at most half the cone's volume.
- Tilt dominance: at the same azimuth, a cell at a larger tilt from $A$ opposes every cone point that a cell at a smaller tilt opposes. Moving farther out on a horizontal line at fixed height is the special case in which the earlier "ray dominance" was stated (TC-020; Lean `exprInterior_tiltDom`).

*Superseded for cells, 2026-10-22 (TC-020, W-017, W-025):* "For a finite state with fixed content rays, only each content's outermost expression affects the dual interior" is vacuous for cells, which have one position per moment.

*Superseded for cells, 2026-10-22 (TC-020, W-017, W-024, W-025):* "An increase in interior residual requires some content to appear or move out; a decrease requires some content to cease or move in" is not a complete route list once height and azimuth are free:

- one cell moving from $(3,0,0)$ to $(0.05,0,0.99)$ raises the interior share while its departure falls, with no appearance or cessation;
- two cells at one tilt whose azimuths turn from equal to opposite double the share with no appearance, cessation or tilt change.

Both are witnesses in Lean (`Obelisk/Cells.lean`). The Lean theorems for the fixed-ray encoding stand; they are inapplicable to cells. Comparisons across records require a declared cell identity; at the level of the theory, identity is by label (TC-020, W-026).

A direction-containment certificate orders interior residuals. Let $D(\sigma)$ be the closed cone generated by the reference-cone and cell directions, all measured from $A$. If every cell direction of $\sigma$ lies in $D(\tau)$, then $IRV(\sigma)\leq IRV(\tau)$. This comparison requires no exterior drawing rule, and it is the ordering that survives for cells.

### Conditional links with the exterior

An exterior drawing rule is **dominance-respecting** when it preserves the ordering from moving farther out on a horizontal line at fixed height. The rule must also satisfy the relevant closure, measurability, and finite-volume conditions.

*Superseded for cells, 2026-10-22 (TC-020):* for the fixed-ray encoding, using the same such rule at both records gave the exterior gap necessary appearance, cessation and movement conditions, and strictly opposite changes of the two residuals required a mixed window with both a growth and a shrink event. For cells these claims fail under the hull and shadow rules: the single move $(3,0,0)\to(0.05,0,0.99)$ raises the interior share while the hull gap falls, with no appearance or cessation (Lean `Obelisk/Cells.lean`). The Lean theorems stand for the fixed-ray encoding and are inapplicable to cells.

Two candidate rules were named for finite states:

- The **hull rule** takes the convex hull of the cone and all cell points. On 2026-10-22 Will answered "no i don't believe so" to whether the space bridged between two cells on opposite sides counts as gap (TC-020, W-028); the hull is therefore no longer a candidate for the rule $L3$ is built on. It stays as mathematics and as the witness for the zero-set results below.
- The **shadow rule** takes the union of the cone and each cell's separate convex hull with the cone.

A convex hull is the smallest convex set containing the supplied points and regions. No candidate is selected as the general drawing rule. A rule whose gap is constant along rays from $A$ cannot be the rule $L3$ is built on (TC-020, W-021). Every remaining candidate (shadow, sector, Minkowski, fin) is a union of what each cell adds; the field is recorded in TC-020 and stays open. **TC-025 (2026-10-27, W-040):** to which drawings stay in play, Will answered "The four": the shadow (the tent), the sector (the own-distance drawing), the Minkowski sweep (the slid cone) and the fin (the blade) are the candidates. The reach rule (each place's own straight-down 45° cone) is not a candidate; it stays as a witness inside the proofs. For places in the slab the reach drawing lies inside the Minkowski drawing, the straight-down cone being the slid cone's last position (Lean `drawn_reach_subset_sweep`, Obelisk/ReachInSweep.lean). No candidate is selected (W-031).

Under the hull or shadow rule, with its stated volume conditions,

$$
g(\sigma)=0\quad\Longleftrightarrow\quad IRV(\sigma)=0
\quad\Longleftrightarrow\quad \text{every cell has zero departure}.
$$

This equivalence does not hold for every admissible drawing rule. The chosen rule therefore remains part of an application's declared method.

### What the interior share does not mean

**The interior share $\iota$ is never a reading.** It does not enter $L3$, $V$, or the State Law. It is not called compatibility. It can order cells differently from departure when heights differ.

The accounted interior does not supply an empirical interpretation of the cone's interior. Resource, physical, and other interpretations require their own application evidence.

## 9. Work and governing dynamics

The **governing dynamics** are the law that drives changes in the system. No particular driving law is selected by the definitions of $L3$ or $V$.

The following quantities remain distinct:

- activation, $L2$;
- available capacity;
- supplied work;
- required work;
- change in residual volume.
  *Applied 2026-10-29 (TC-028, W-011):* Will's revised wording of 2026-10-15 ("2. approve revision") is applied: "energy" is no longer in this list.

**Density** describes the energy required to reduce a unit of residual space. This definition does not select an energy unit, aggregation rule, or evolution law.

A reduction in required work does not itself reduce residual volume. A relation between activation, work, energy, and geometric change needs additional stated assumptions and evidence.

The geometry alone does not identify a cause such as exhaustion, inactivity, or shock. Historical hypotheses about residual forms are not an exhaustive classification or additional geometric primitives.

## 10. What an application must supply

The theory fixes relationships between its objects. An application supplies their domain interpretation and the evidence needed to use them.

An application must declare, as applicable to the result it seeks:

1. **Scope and reference:** the system represented, its fixed $A$, and evidence about operativity.
2. **Objects:** what counts as content and expression, and how content identity is tracked across records.
3. **Coordinates:** how observations map to height, direction, and departure without changing their defined meanings.
4. **State space:** the drawing rule and how it satisfies the cone-containment, expression-containment, height, and volume conditions.
5. **Records and windows:** what is observed, the ordering of moments, endpoint evidence, and cuts at changes of $L1$.
6. **Activation:** how the system-level $L2$ value is measured and when its evidence is missing.
7. **Normalization:** the function used for $L3$, its domain, calibration, and satisfaction of the normalization conditions.
8. **Evidence limits:** uncertainty, missing observations, sampling scope, and any additional assumptions used for conditional results.

An application can study only part of this structure. Sampling cells from part of a system represents only that part. Partial evidence must not be reported as a complete mapping or validation. The list above is Will's approved wording (W-010); since TC-020 (2026-10-22) item 2 reads "what counts as a cell, and how cell identity is tracked across records" (identity is by label at the theory level, W-026), and item 4's expression-containment condition is reopened (W-029).

Application vocabulary does not replace the general primitives. For example, inverse falsifiability is a causal-logical interpretation of height, not the general definition of height. Means/ends can be a text-application reading; it does not replace input/output in every domain.

An automated extraction or a successful calculation does not validate a coordinate mapping. Empirical work must test the declared mapping against the phenomena it claims to represent.

## 11. Results, hypotheses, and open questions

### Mathematical consequences are conditional

A mathematical result follows from its stated definitions and assumptions. A valid proof does not establish that an empirical system satisfies those assumptions.

The formal encoding makes choices such as Euclidean coordinates and measurable regions. Those choices support precise statements and volume calculations. *Applied 2026-10-29 (TC-028, W-006):* Will's word of 2026-10-15, "nix the last sentence", is applied: the sentence that followed here is removed.

Proofs, observations, hypotheses, and application choices must remain distinguishable. Historical proof acceptance does not automatically apply to changed definitions or a new empirical mapping.

### The asymptotic hypothesis

**H1:** the reference surface is an asymptotic limit.

H1 remains a hypothesis. The general definitions do not require that every trajectory approaches the surface or forbid zero gap.

Under the hull or shadow candidate, the formal never-zero condition for the exterior gap has an equivalent interior condition. That condition is that the interior residual is never zero. This equivalence does not prove approach to the surface or the full asymptotic hypothesis.

### Other open work

Open work includes:

- empirical coordinate mappings, measurement, and calibration;
- selection and evaluation of exterior drawing rules;
- governing dynamics and work/energy laws;
- the interpretation of the $45^\circ$ geometry;
- stigmergy: changes to a shared object or environment affecting subsequent work;
- proposed internal motion, directional circulation, and endogenous cycles;
- whether earlier conscious-receptor and Tenet conditions are required across all applications.

The conscious-receptor and Tenet conditions are retained scope questions, not requirements of the supplied general formal encoding. They do not establish a human-only domain or a measured population.

The circle-segment formula is Lean-proved for one occupant point at height below 1 with positive departure, and the sharp Lipschitz bound in nonnegative relative departure is proved; since every cell has height below 1 (TC-020, W-020), the formula's domain is the whole cell domain. Adoption remains separate and unruled (W-015); proof status does not replace the adopted interior construction or make its share a reading.

The theory's development draws on physics, thermodynamics, neural and collective systems, quantum mechanics, and system architecture. These connections have different statuses. A law from one field does not automatically transfer to every system represented by Obelisk.

The general language is intended to extend to any system. Which phenomena a particular application can represent remains an empirical question. Open questions do not authorize an invented measurement method or result merely to complete an application.

## Research connections

The [connected research companion](CONNECTED-RESEARCH.md) develops the intellectual connections without replacing these definitions. The [bibliography](REFERENCES.md) identifies the external works and the limits of each use. Mathematical correspondence, philosophical affinity, proposed mechanism, and empirical evidence remain different kinds of support.
