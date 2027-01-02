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

This document describes the current theory. It distinguishes definitions, conditional mathematical results, application choices, and open hypotheses. It is not an empirical validation or a proof package. It restates the approved text ([CURRENT-POSITION.md](CURRENT-POSITION.md), with [TC-044](changes/TC-044-the-model-as-he-holds-it.md) applied under W-105) and adds nothing to it; the brought-up-to-date wording is [TC-045](changes/TC-045-carriers-restate-the-approved-text.md). In short: the cell is the unit of space, one fixed spot, the same point at every moment at which it is present (W-018, W-090, W-093); expression is what sits at a cell, and there is no content (W-093, W-105); the inside of the cone, the outside and the boundary are what Will says they are, with no law of either field or of the boundary chosen (W-105); there is no cylinder (W-092); the angle test from $A$ is out of the theory (W-091), except for the one self-duality condition among the proved results (W-103). The State Law, $L2$ and $L3$ are as approved.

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

A **cell** is the unit of space: one fixed spot, the same as a pixel or voxel (W-093; Will chose "1st" when asked whether each cell is one fixed spot, the same as a pixel or voxel). A cell is located at a point on or beyond the reference cone's lateral surface, with coordinates on the three axes, the same point at every moment at which it is present (W-018; Will: "cell is "a fixed place".", W-090). It cannot occupy the apex, which is reserved for $A$, and a point level with $A$ is not an occupant of $A$'s space: the cell domain is height below 1 (TC-020, W-020). Will, 2026-11-10: "i want to err on the side of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation which i want to make clear." (W-101)

**Expression** is the word for what sits at a cell. Will: "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space." (W-093). Expression is not a unit. Nothing fills a cell, and there is no content: "there is no more "content". Content is newtonian physics thinking. the space exists or does not. the space may have expression." (W-105). The cells do not move; an agent drives what is expressed across them (below). How what is expressed at cells changes is not said (W-050).

Will, 2026-11-13 and 2026-11-14, on what the inside, the outside and the boundary are: "what is spread over the system is an interior field of notional factspace with its own dynamics and quasi boundary (what you had been referring to as surface)."; "the exterior is the expressionspace with its own dynamics."; and, of the boundary, "in systems wherever you look there are boundaries that form naturally". He adds: ""fact" and "expression" are just analagous langusge." These sentences say what the things are. How the two fields and the boundary behave is not stated: it is to be derived from how such things work in the natural world and then tested (Will, 2026-11-14: "i'm not trying to create my own physics here i will be guided by the way things work in the natural world"). No law of either field or of the boundary is chosen (W-105).

What is expressed is not restricted to language: gene expression and verbal expression illustrate the intended scope of "expression"; they do not establish a common measurement instrument. A text application and a biological application require different mappings and evidence. The approved text leaves open, in Will's words, two cells at one point ("unclear"), coverage beside $L2$ ("i'm not sure on 2"), cell size and the presence of a cell with zero activation in the configuration ("i don't know these things."; TC-020, D8, D11, D13, D14).

A **state** is predictively sufficient: given it, earlier history adds nothing to prediction of the next moment. Sufficiency does not require minimality. **Configuration** names the expressions present at the moment, each at its position, and **trace** names what earlier moments leave behind; these named readable parts are not exhaustive. Target and response variables may occupy other parts of the full state, or be explicitly conditioned application inputs, without being equated with trace. Agents, $L1$, and $L2$ are not components of the configuration.

An **instance**, also called a **record** or **snapshot**, is a point-in-time observation of state. A record can be incomplete or inaccurate. Direct observations, indirect estimates and the underlying state are distinct; latent does not mean unmeasurable. An application declares its evidence and measurement rules. A forecast must not masquerade as an observed endpoint.

A **reading** describes a window between records. A single snapshot is not a reading.

An **agent** is whatever drives what is expressed across cells toward a target pattern and back to it when disturbed, and is not itself a cell. Its reference configuration is an attractor: the target pattern toward which what it drives tends and returns when disturbed, distinct from the present configuration and from the axiom. An agent is not one cell and not a cluster of cells. History-dependent response does not itself establish target change. Target dynamics, if used in an application, must be explicit; no universal adaptation law is selected and the fixed-target case remains. Agents can contain smaller agents; since an agent is not a set of cells, what one agent containing another means is not yet said. Will answered "3" on 2026-10-29, choosing this reading (W-054); the words "drives what is expressed across cells" are TC-044's under W-105, where the reading put to him was that an agent "is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell". Nothing here says how what is expressed at cells changes (W-050).

Whether an agent persists across moments is an empirical question. Each application declares cell identity across records.

## 4. The reference geometry

### Axes and coordinates

The three primitive axis pairs are:

- **material/constitutive**;
- **local/global**;
- **input/output**.

Height follows the material/constitutive continuum. It runs from $0$ at the material end to $1$ at $A$, the constitutive end. On 2026-11-13 Will asked, in a pasted block, that this enter the approved text as his explicit ruling: "Material/constitutive is modal reachability, not is-and-isn't at once" (pasted text; W-104).

Direction around the vertical axis represents the local/global and input/output mix. The pole placement is:

- global: $0^\circ$;
- output: $90^\circ$;
- local: $180^\circ$;
- input: $270^\circ$.

Height, direction, and departure are true scales in the model. In particular, equal height steps represent equal amounts on the material/constitutive scale. Where expressions land on those scales is the application's mapping.

Pole placement does not establish statistical or causal independence. The input pole does not necessarily lean toward constitutive.

Moments are ordered, but they are not a fourth geometric axis. An application can use discrete or continuous moments.

### Cone and departure

Write a point as $p=(x,h)$, where $x\in\mathbb{R}^2$ is horizontal position and $h$ is height. Let $r=\lVert x\rVert$ be distance from the vertical axis.

The reference cone is the solid region

$$
C=\{(x,h):0\leq h\leq1,\ \lVert x\rVert\leq1-h\}.
$$

Its base radius and height are both $1$. Its sides are at $45^\circ$, and its apex is $(0,0,1)$, the position of $A$: the same for every $A$. Measure height and horizontal distance in one unit. The meaning of the 45° angles remains open. There is no outer wall and no cylinder: Will, "No cylinder. No need for it" (W-092).

At height $h$, the lateral surface has radius $1-h$. A cell's **departure** is

$$
d(p)=\lVert x\rVert-(1-h).
$$

A cell has $d\geq0$ and $h<1$. Zero departure places it on the lateral surface, except at the reserved apex. A point at height $1$ off the axis is level with $A$ and is not an occupant of $A$'s space (TC-020, W-020).

Departure is measured horizontally from the lateral surface at the cell's height; the measuring frame is $A$, and distance from the surface is a measured quantity derived in that frame (W-022, W-023). The departure line is not a ray from the apex; whether departure should instead be read along the ray from $A$ through the cell is not ruled (reading (c)).

A cell's compatibility is full at zero departure and decreases strictly as departure increases. No compatibility formula is selected. A cell is compatible with $A$ when it can be placed in $A$'s space at all.

**Compatibility is not entailment.** A compatible statement need not follow logically from $A$. The geometry supplies no entailment relation.

### State space and exterior residual

A configuration does not itself select a drawing rule. A **drawing rule** maps the configuration to its enclosing geometric **state space**, written $S(\sigma)$ for state $\sigma$ through its configuration projection. This region is not the carrier of full predictive states or the set of reachable configurations. Trace can affect endpoint configurations and hence the reading indirectly, but does not directly change the measured geometry at a fixed configuration. No trace-sensitive geometry is adopted.

The state space must:

- contain the reference cone;
- contain every cell of the state: not settled. Asked "must the envelope contain every cell?", Will: "Idk yet" (W-029); his three earlier approvals of the condition stand as history;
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

### The surface: an open conjecture, the cast and the top point

This subsection restates the approved text's open conjecture on the surface; nothing in it is a law of the theory.

Will, 2026-11-11: "i think, just broadly speaking, the "rule" would be something like a tie in to the conservation of energy: whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure" This is his intended meaning of absorption, work done on the interior, and not a stipulated law. The actual balance at the boundary, what is reflected, what is transmitted, what is dissipated there and what is stored, is to be derived from governing equations. Its formal integration and its test remain open (W-095; W-105).

Will, 2026-11-10: "there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone." (W-100). Asked whether the surface adds what arrives by the two arms, Will answered "Yes, it adds them" (the label of a reply button; typed or clicked not shown; W-097). The records' encoding also carries the surface counted all the way round the centre line, stores that respond to arrivals per unit of surface and an even split between the two arms: choices from a plan another assistant wrote, kept by a session in its words, which Will accepted ("Ok I accept your objections", W-098).

The top point, as the approved text has it since 2026-11-14: the boundary extends to $A$ without an imposed cutoff. Whether the incident flux or any field vanishes at $A$ remains to be derived. The State Law's $L1$ is not used in this statement (W-099; W-105).

## 5. Activation: L2

Activation is what $L2$ is measuring (Will, 2026-10-22: "activation is what L2 is measuring."; TC-020, W-019), and $L2$ is a degree, not an amount ("L2 is a degree"; TC-020, W-027): a system of identical cells at activation $x$ has $L2=x$ whatever their number. Activation is the magnitude of $L2$. What activation is, in Will's words (W-082): "how strongly the actors (cells agents whatev) across the system recognizes or observes A as existential, nontrivial to the system, recognized as being a guiding reference for co-actors withing the same system"; "it is about a cell or agent's friction against or contribution towards the salience of the A. low activation = something like apathy towards the A or not ever considering it in within-system engagement". And (W-083): "remember we're not necessarily talking about social systems here. nothing in the theory requires human domain". Whether a cell with zero activation is present in the configuration is open (TC-020, D13).

$L2$ is one system-level scalar per window. The theory receives that value, or receives missing evidence. It does not calculate $L2$ from agents, cell coordinates, or the gap: asked whether this value is given from outside or computed from the cells, Will answered "Keep it given from outside" (W-055). An application may measure activation or break it down as it declares; the theory takes the value the application supplies. No measurement method, actor unit, aggregation or formula for activation is approved.

Known values satisfy

$$
0\leq L2\leq1.
$$

When $A$ is operative, a known $L2$ must be positive:

$$
0<L2\leq1.
$$

An application declares its measurement, weighting, aggregation, and calibration. It can retain distributions and detailed patterns as additional evidence. Those patterns are not a replacement definition of the scalar $L2$.

Agents are where an application may break $L2$ down and measure it; $L2$ is never computed from agents in the theory. They are not a mandatory population from which the general theory computes $L2$. An agent is whatever drives what is expressed across cells toward a target pattern and back to it when disturbed (§3; W-054, W-105).

Activation is not correctness, effort, or achieved progress. High $L2$ can coexist with a shrinking, unchanged, or growing gap. Known zero and missing evidence are different cases.

## 6. Measured change: L3

A window is written

$$
W=(t',t],\qquad t'<t.
$$

It lies within one invocation. The operativity conditions apply after $t'$ through $t$, including $t$. The record at $t'$ supplies the starting gap.

The raw signed change is the gap readable from the record at $t'$ minus the gap readable from the record at $t$. A shrinking gap therefore gives a positive raw change.

$L3$ is the normalized signed change in residual volume:

$$
L3(W)=n(\text{gap at }t'-\text{gap at }t).
$$

If the gap has shrunk, $L3$ is positive. Formal $L3$ is bounded to $[-1,1]$.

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

Only a reading carries a number. Absent, Inoperative, Unsigned, contradictory data, and a measured zero are not interchangeable. In the approved text's words: "Zero net change is a valid reading. With positive L2, a measured V of zero corresponds to L3 of zero. It does not establish that no dynamics occurred. Absence has no number. Missing evidence, inoperation, and measured zero remain distinct." Whether $A$ is operative ($L1$), a measured zero (a reading with positive activation and no net change), and no reading at all are three different things.

The product $V=L2\times L3$ does not determine what causes a change. It also does not make $L2$ and $L3$ statistically or causally independent.

## 8. The inside of the cone

The cone and its interior are theoretical reference geometry. What is spread over the system is, in Will's words, "an interior field of notional factspace with its own dynamics and quasi boundary (what you had been referring to as surface)." (W-105; §3). How the two fields and the boundary behave is not stated in the approved text: it is to be derived from how such things work in the natural world and then tested. No law of either field or of the boundary is chosen (W-105). Beyond what the inside is, what it holds and how it moves are open: TC-044 lists "How the inside moves, and how the outside moves." as open (TC-044, "What stays open", item 3).

Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091). Measure height and horizontal distance in one unit. The meaning of the 45° angles remains open. A remains the apex and is not computed from the expressions. Among the proved results, item 5 states one condition on the cone and the pairing: "the cone, continued without end below A, is its own dual under the pairing that weights depth by c", and "With height and horizontal distance in one unit (c = 1), all four hold exactly at 45°." For that one point Will's yes "sets aside his ruling "the angle test from A has no meaning. it does not belong in the theory." (W-091); no meaning is given here to the pairing." (W-103, item 5).

The construction of the interior that stood in this section is history, ended by W-091 (TC-036): [THEORY-section-8-archived-20261114.md](history/THEORY-section-8-archived-20261114.md).

## 9. Work and governing dynamics

The **governing dynamics** are the law that drives changes in the system. No particular driving law is selected by the definitions of $L3$ or $V$.

The following quantities remain distinct:

- activation, $L2$;
- available capacity;
- supplied work;
- required work;
- change in residual volume.
  *Applied 2026-10-29 (TC-028, W-011):* Will's revised wording of 2026-10-15 ("2. approve revision") is applied: "energy" is no longer in this list.

**Density** describes the energy required to reduce a unit of residual space. This definition does not select an energy unit, aggregation rule, or evolution law. Will's energy sentence for the surface is his intended meaning of absorption, not a stipulated law; the balance at the boundary is to be derived (§4, the surface conjecture; W-095, W-105).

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

*Reading, 2026-11-14 (TC-046; agent-written):* item 2 is read with Will's "there is no more "content"" (W-105) and the approved text's "Each application declares cell identity across records."; item 4's drawing rule is read with the approved text's "Its drawing rule stays open" (TC-032).

An application can study only part of this structure. Sampling cells from part of a system represents only that part. Partial evidence must not be reported as a complete mapping or validation.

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

### Open in the approved text

These are open in the approved text, or recorded beside it and not decided; no pick is made here.

- **What $L3$ reads.** The approved definition (§6) is unchanged: $L3$ compares the records at $t'$ and $t$. Beside it (TC-044, "What stays open") stands Will's sentence of 13 November, recorded, not approved: "L3 is the measure of the state's departure from the cone surface boundary. if that departure is zero there is no state". They are different kinds of quantity: one compares two records; the other is read off one configuration (TC-044, "What stays open"). See also the candidate record on V as a shadow, C-095 (`theory/conjectures/C-095-the-reading-v-as-a-shadow.md`, tracker #221; on the head branch at this writing).
- **His question on $A$.** Whether $A$ "measures whether the system has state or not" sits beside the approved $L1$, which is whether $A$ is operative for the mapped space (TC-044, "What stays open"). Recorded; nothing changed.
- **What the inside holds, and how the fields behave.** The interior field, the expressionspace and the boundary have their own dynamics, to be derived from the natural world and tested; no law is chosen (W-105).
- **The meaning of the 45° angles** remains open; none of the proved results says what they mean.

### Proved results under stated encodings

The approved text carries six proved results, each a Lean theorem under the encodings stated with it, none a law of the theory (W-103). Items 1 to 3 are results about one instrument: each place's sending landing wholly where its two arms reach, and a row of stores on the surface that fill and reply; they are not results about two fields meeting at a boundary (W-105). Items 4 to 6 are in one flat slice through the centre line. They are stated in full, with their encodings, in [CURRENT-POSITION.md](CURRENT-POSITION.md), "Proved results under stated encodings", and are not repeated here.

### Other open work

Open work includes:

- empirical coordinate mappings, measurement, and calibration;
- governing dynamics and work/energy laws, including the energy balance at the boundary;
- the interpretation of the $45^\circ$ geometry;
- stigmergy: changes to a shared object or environment affecting subsequent work;
- proposed internal motion, directional circulation, and endogenous cycles;
- whether earlier conscious-receptor and Tenet conditions are required across all applications.

The conscious-receptor and Tenet conditions are retained scope questions, not requirements of the supplied general formal encoding. They do not establish a human-only domain or a measured population.

The theory's development draws on physics, thermodynamics, neural and collective systems, quantum mechanics, and system architecture. These connections have different statuses. A law from one field does not automatically transfer to every system represented by Obelisk.

The general language is intended to extend to any system. Which phenomena a particular application can represent remains an empirical question. Open questions do not authorize an invented measurement method or result merely to complete an application.

## Research connections

The [connected research companion](CONNECTED-RESEARCH.md) develops the intellectual connections without replacing these definitions. The [bibliography](REFERENCES.md) identifies the external works and the limits of each use. Mathematical correspondence, philosophical affinity, proposed mechanism, and empirical evidence remain different kinds of support.
