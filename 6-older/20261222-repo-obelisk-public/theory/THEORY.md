# Obelisk: the current framework

Original public explanation, William Miller and Obelisk contributors. CC BY 4.0; see [license scope](../LICENSE.md). Editorial reading edition prepared from the October 28, 2026 source, not a new adoption of definitions. Historical private dialogue and superseded wording are retained separately.

## 1. Purpose and local reference

Obelisk represents a system relative to a fixed **local axiom**, A. Different axioms define different local spaces, although each uses the same reference-cone shape. The local axiom is not a parameter adjusted to improve a fit. Changing it changes the represented space. The model neither discovers A from observations nor establishes its universal truth.

One **invocation** is one use of the model on one such space over an ordered interval of moments. It fixes A, or records that no A is fixed. **L1** records operativity: 1 for operative, 0 for inoperative. Identifying an axiom and establishing its operativity are different empirical tasks; neither has an automatic detector in the theory.

The geometry describes a configuration. The State Law specifies whether observations across a window support a numerical reading. Neither is, by itself, a causal law of motion.

## 2. Cells, states and observations

A **cell** is the fundamental geometric unit. It has a label and, at each moment at which it is present, one position on or outside the reference cone's lateral surface, below A's height. A cell's height and azimuth can change over time; a turn does not create a new cell. Theory-level identity is by label. An application must independently declare how it tracks that identity in observations.

The earlier content/expression split and universal height-fixity rule are no longer the current units or motion restrictions. Some preserved Lean modules and older software scenarios encode that historical model: their results remain conditional mathematics, not automatic statements about unrestricted cells.

Cells are not restricted to language. Biological, textual and institutional applications need different mappings and evidence. Whether cells have their own size or capacity, whether coincident labelled cells are distinct geometrically, and whether zero activation implies absence remain open.

A **state** is predictively sufficient: conditional on it, earlier history adds nothing to prediction of the next moment. It need not be minimal. **Configuration** is the present-cell projection. **Trace** names what earlier moments leave behind. Configuration and trace are named readable parts, not an exhaustive decomposition of state. Explicit target and response variables can occupy other parts or be separately conditioned application inputs.

An **instance**, **record** or **snapshot** is an observation of state at a moment. It can be incomplete or inaccurate. Observation, estimate and underlying state are different objects. A reading compares records over a window; a single snapshot is not a reading.

What an **agent** is in the cell-based theory remains open. Earlier descriptions of agents as working on content lose their former referent when content and expression cease to be the primitive units. No replacement definition is silently supplied here.

## 3. Coordinates and reference geometry

Three primitive axis pairs structure the geometry:

- material / constitutive;
- local / global;
- input / output.

Height follows the material–constitutive continuum, from 0 at the material end to 1 at A. Azimuth expresses the local/global and input/output mix: global 0°, output 90°, local 180°, input 270°. Height, direction and departure are true scales within the model. Equal steps therefore have meaning in the representation; establishing a defensible observational scale is a separate measurement problem. Pole placement does not establish statistical or causal independence.

Moments are ordered, not a fourth geometric axis. Discrete and continuous application time are both possible.

Write a point as p = (x,h), with horizontal vector x in R², height h, and r = ||x||. The reference solid is

```math
C = {(x,h) : 0 ≤ h ≤ 1, ||x|| ≤ 1 − h}.
```

Its base radius and height are 1, its lateral angle is 45°, and its apex is A = (0,0,1). Its volume is π/3. Nothing is placed inside C. A cell satisfies h < 1 and

```math
d(p) = ||x|| − (1 − h) ≥ 0.
```

Departure d is measured horizontally from the lateral surface at the cell's current height. A is the measurement reference frame; a distance from the surface can be derived within that frame. The departure line is not thereby identified with a ray from A. Whether departure should instead be measured along an A-ray is not settled.

A point level with A but off-axis is not an occupant of A's space. Zero departure puts a valid cell on the lateral surface, not at the reserved apex.

Compatibility is full at zero departure and strictly decreases with increasing departure, but no compatibility formula is selected. Placeability and compatibility do not establish logical entailment from A.

## 4. Drawing a configuration and measuring its exterior

A **drawing rule** maps a configuration to a geometric region S(σ). This region is not the full predictive state, the space of possible states, or the reachable set. Trace can affect later configurations through dynamics; no direct trace-sensitive drawing at an unchanged configuration is adopted.

The drawn region contains the reference cone, remains between heights 0 and 1, and has finite measurable volume. Whether it must contain every cell was reopened and remains unresolved; do not present cell containment as an unqualified settled requirement.

The **exterior residual** is R(σ) = S(σ) \ C. Its volume, or **gap**, is

```math
g(σ) = vol(S(σ)) − vol(C) = vol(R(σ)) ≥ 0.
```

The reference cone is fixed; the drawn region is not. Gap is not required effort: equal gap reductions can cost different amounts, and feasible improvements can be exhausted before zero gap.

Four drawing candidates remain in play:

- **Tent / shadow:** the union of C and each cell's individual convex hull with C. It does not fill all bridges between separate cells.
- **Sector / own-distance:** the appropriate directions from A between C and a cell, bounded by that cell's own distance from A.
- **Minkowski sweep / slid cone:** the region swept by a copy of C as its apex moves from A toward a cell, clipped to the height slab.
- **Fin / blade:** a family of bounded per-cell additions, not one fully specified implemented rule.

The package implements the first three. The tent is the working test default, not the selected universal rule. The convex hull of C and all cells together is no longer a candidate because of the bridges it fills. The straight-down **reach** cone remains a mathematical witness, not a candidate; in the slab it is contained in the sweep drawing as the sweep's final position. A rule whose gap is constant along A-rays cannot register the radial change that the current theory requires.

Selecting a drawing changes the measurement method. A successful simulation under one candidate does not select it for all applications.

## 5. Activation and signed change

**L2** measures activation as a **degree**, not an amount. A system of identical cells at activation x has L2 = x regardless of their number. It is one system-level scalar per window, known in [0,1] or missing. With an operative axiom, a known L2 must be positive.

The theory currently **receives** L2; it does not compute it from coordinates, agents or gap. Whether a declared cell aggregation may supply it is open. Application-specific measurement, weighting, calibration and detailed distributions must not be mistaken for a universal aggregation law.

Activation is not correctness, effort or achieved progress. High activation can coexist with shrinking, unchanged or growing residual. Known zero is not missing evidence. Activation's relation to shape and dynamics is unspecified; assume neither a chosen causal effect nor an adopted independence rule.

For a window W = (t′,t], t′ < t, let g_start and g_end be gaps readable from its endpoint records under a common declared method. Then

```math
Δg(W) = g_start − g_end,
L3(W) = n(Δg(W)).
```

An admissible n maps zero to zero, is strictly increasing, and returns values in [−1,1]. No universal normalization is selected. L3 is normalized signed endpoint change, **not** a derivative or division by elapsed time. Positive means gap reduction; negative means growth. Equal endpoint gaps do not prove that nothing happened between them.

Different drawing rules, measurement procedures or normalizations cannot be silently mixed across endpoints. A correct computation on inaccurate records remains an inaccurate account of the system.

## 6. The State Law

Windows must be well formed and lie within one invocation. Cut at every L1 change so L1 is constant over a window. For a fixed axiom, L1 = 1 with known L2 = 0, or L1 = 0 with known L2 > 0, is contradictory input: **no verdict**, not Unsigned or a numerical zero.

A numerical reading exists exactly when:

1. A is fixed over W;
2. L1 = 1 throughout W;
3. L2(W) is known and positive;
4. L3(W) is readable from two usable endpoint records.

Then

```math
V(W) = L2(W) L3(W),  −1 ≤ V(W) ≤ 1.
```

Because L2 is positive, V has the sign of L3 and V = 0 exactly when L3 = 0. L1 is a precondition, not a multiplication factor used to replace an undefined value with zero.

Otherwise, for well-formed noncontradictory input:

- **Absent:** no A is fixed.
- **Inoperative:** A is fixed, L1 is not operative over the window, and L2 is not known positive.
- **Unsigned:** A is fixed and operative, but L2 or endpoint-change evidence is missing or unreadable.

Only a reading has a number. These statuses, invalid input and measured zero are distinct. The product law does not identify causation or establish independence between L2 and L3.

## 7. The accounted interior

Cells determine an accounted region inside the cone; no separate population occupies it. With horizontal distance and height in the same unit, define

```math
B(q,p) = ⟨x_q,x_p⟩ + (1 − h_q)(1 − h_p).
```

This is the Euclidean pairing of vectors measured from A. Cell p opposes a cone point q when B(q,p) < 0: their directions from A are more than a right angle apart. Equality is not opposition.

The dual interior I(σ) consists of cone points opposed by no present cell:

```math
I(σ) = {q ∈ C : B(q,place(c)) ≥ 0 for every present cell c},
IRV(σ) = vol(C \ I(σ)),
ι(σ) = IRV(σ)/(π/3),  0 ≤ ι ≤ 1.
```

The underlying unbounded 45° cone is self-dual under this pairing and common unit; the truncated bounded solid C is not itself that self-dual cone.

The accounted interior depends on cell directions from A, not radial distance along those rays. A cell can therefore move along an A-ray with unchanged interior share while exterior gap changes. **Interior share is not L3, V, compatibility or a State Law reading.**

Conditional mathematical results include: interior residual is zero exactly when valid cells all have zero departure; one cell opposes at most half the cone; at the same azimuth, increasing tilt enlarges the opposed region; direction containment orders residuals without selecting an exterior drawing.

Height and azimuth freedom matter. A cell moving from (3,0,0) to (0.05,0,0.99) can raise interior share while decreasing departure. Two same-tilt cells changing from equal to opposite azimuth change joint interior coverage without a tilt change. Historical fixed-ray appearance/movement route lists are not complete for current cells. The source Lean modules retain both the older conditional statements and the newer counterexamples.

Under stated hull or shadow conditions, zero exterior gap, zero interior residual and all cells having zero departure are equivalent. This is not a theorem for every possible drawing rule. Geometric accounting also supplies no automatic physical, resource or psychological interpretation of the interior.

## 8. Dynamics, work and hypothesis

Governing dynamics drive a system; L3 and V describe a measured window. No universal dynamics, target adaptation, state-to-Gaussian map or activation-driven motion law follows from the definitions.

Keep activation, available capacity, supplied work, required work, energy and residual-volume change distinct. **Density** describes energy required to reduce a unit of residual space; it selects neither energy units nor a universal evolution equation. A lower cost of work is not itself geometric progress.

The synthetic flow explorer declares steepest shrinking of a candidate region as its motion law and compares consequences under that law. This tests implementation and conditional behavior, not whether real systems choose such motion.

**H1:** the reference surface is an asymptotic limit. This remains a hypothesis. The definitions neither force every trajectory toward the surface nor prohibit zero gap. A never-zero condition or conditional zero-set equivalence is not a proof of asymptotic approach.

## 9. Applying—and testing—the framework

An application must declare the scope and fixed reference; operativity evidence; what counts as a cell and how identity is tracked; coordinate mappings; drawing rule and its domain; records, time ordering and window cuts; L2 measurement and missingness; normalization and calibration; and uncertainty and additional assumptions. A study can use only part of this structure, but must identify that restricted scope.

Inverse falsifiability and means/ends can be particular application interpretations; they do not replace the general material/constitutive and input/output meanings. An automated reader or valid calculation does not validate its own mapping. Conditional mathematics, measurement fidelity, empirical prediction and replication are separate achievements.

Important unresolved matters are the drawing, cell containment, agent definition, aggregation of activation, zero-activation presence, cell capacity/coincidence, empirical coordinate instruments, governing dynamics, and the meaning of the 45° geometry. Stigmergy, circulation, endogenous cycles, energy laws and conscious-receptor conditions are retained research questions rather than universal requirements silently added to the formal encoding.

For the actual recent experiments, including negative and inconclusive outcomes, read [research status](../docs/RESEARCH.md). For formal statements and their domains, read [proofs](proofs/README.md). Intellectual connections are in [connected research](CONNECTED-RESEARCH.md).
