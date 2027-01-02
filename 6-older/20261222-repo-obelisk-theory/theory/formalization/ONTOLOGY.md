# Obelisk — formal ontology (draft 1)

**Status: every item on this page is PROPOSED.** Only Will's words change a status. S52 approved the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where an item here restates a RULES.md item, that item's status is RULES.md's. This page restates the approved text and adds no theory. The current model is stated in plain words in [theory/current.md](../current.md) and, as approved, in [theory/CURRENT-POSITION.md](../CURRENT-POSITION.md).

The machine-readable version is `ONTOLOGY.json`: 42 node types, 54 edge types and 34 invariants, each with its source and basis. The JSON keeps, marked as history, the entries of earlier pictures that other entries reference (content, the interior construction, the drawing-rule candidates); the diagram below shows only what holds now, and it has three nodes (IF, ES, QB: the interior field, the expressionspace, the quasi boundary of W-105) and four edges (sitsAt, insideOf, boundaryOf, "is the exterior") that the JSON does not hold. This page is the diagram and a plain-English walk-through. Passages of earlier pictures once on this page, and the diagram's history nodes and edges, are kept word for word in [the history file](../history/FORMAL-PAGES-history-20261114.md), section "ONTOLOGY.md" ([TC-047](../changes/TC-047-formal-pages-state-the-current-model.md), tracker #233).

**In plain words:** an ontology is a map of the kinds of thing in the theory (boxes) and the ways they are connected (arrows), with rules about how many of each connection there must be. It is the shape the Lean definitions will follow.

## Diagram

All arrows are now supplied by a ruling, the approved text, or Will's answers of 2026-10-11 (G#). The drawing rule for the aggregate expression stays open (§12).

```mermaid
flowchart TB
  %% reference layer
  A[Axiom A]
  LS[Local space]
  C[Reference cone<br/>right cone]
  AP[Apex]
  B[Base]
  RS[Reference surface]
  X[Exterior<br/>space outside the cone]
  AX[Axis ×3<br/>material/constitutive<br/>local/global<br/>input/output]
  PO[Pole ×2 per axis]

  A -- defines 1:1 --> LS
  LS -- hasReference --> C
  AP -- apexOf --> C
  AP -- "denotes: the apex is A" --> A
  B -- baseOf --> C
  RS -- surfaceOf --> C
  X -- exteriorOf --> LS
  LS -- "hasAxis (exactly 3)" --> AX
  AX -- "hasPole (exactly 2)" --> PO
  PO -- "constitutive endAt" --> AP
  PO -- "material endAt" --> B

  %% cell layer
  CL[Cell<br/>the unit of space, one fixed spot, W-093<br/>the same point at every moment, W-090<br/>h < 1]
  E[Expression<br/>what sits at a cell, W-093<br/>not a unit]
  IF[Interior field of notional factspace<br/>own dynamics, W-105<br/>no law chosen]
  ES[Expressionspace, the exterior<br/>own dynamics, W-105<br/>no law chosen]
  QB[Quasi boundary<br/>forms naturally, W-105<br/>what had been called the surface]
  ST[State<br/>predictively sufficient, not necessarily minimal]
  AG[Aggregate expression]
  R[Residual space]
  RV((Residual volume))

  AGT[Agent<br/>drives what is expressed across cells, W-054, W-105;<br/>reference configuration<br/>as attractor]
  CMP((Compatibility<br/>falls with departure))
  CL -- "placedAt: one fixed point on or outside the cone, the same at every moment present" --> X
  E -- "sitsAt (W-093)" --> CL
  IF -- "insideOf" --> C
  QB -- "boundaryOf" --> IF
  ES -- "is the exterior" --> X
  CL -- "presentAt" --> T
  ST -- "config projection: the expressions present, each at a cell" --> CL
  CMP -- compatibilityOf --> CL
  AGT -- "drives what is expressed across" --> CL
  AGT -- "nestedIn" --> AGT
  AG -- aggregateOf --> ST
  R -- residualOf --> ST
  R -- "= state space minus cone (G08)" --> RS
  R -- "boundedBy (G08)" --> AG
  RV -- volumeOf --> R

  %% observation layer
  T[Moment]
  REC[Record<br/>= instance = snapshot]
  INV[Invocation]
  W["Window W = (t′, t]"]
  ST -- "configurationOf (space, time)" --> T
  REC -- observes --> ST
  REC -- recordedAt --> T
  INV -- "fixes 0..1 (G06)" --> A
  W -- within --> INV
  W -- "endpoints t′ < t" --> T

  %% quantity layer
  L1(("L1, 0 or 1"))
  L2((L2))
  L3(("L3, with values from −1 to 1"))
  V((V = L2 × L3))
  N[Normalization<br/>unselected]
  GD[Governing dynamics<br/>separate, unselected]
  L1 -- "operativity (A, time)" --> A
  L2 -- over --> W
  L3 -- over --> W
  L3 -- "normalizes change of" --> RV
  L3 -- uses --> N
  GD -- drives --> RV
  V -- productOf --> L2
  V -- productOf --> L3

  %% verdict layer
  RD[Reading<br/>has a number]
  NN[No-number report<br/>Absent · Inoperative · Unsigned]
  RD -- "verdictFor (exactly one per well-formed window: G01, G02)" --> W
  NN -- verdictFor --> W
  RD -- "usesRecords: 2, at t′ and t" --> REC
  RD -- "represents state over W" --> ST
  RD -- carries --> V

  %% interface + section 5
  APP[Application<br/>declares measurement]
  APP -- declaresMeasurement --> L2
  APP -- declaresMeasurement --> RV
  W5[Capacity · supplied work · required work · density<br/>distinct, no laws]
  W5 -- distinctFrom --> L2
```

Two things are deliberately **missing** from the diagram:
- No arrow leads *into* the Axiom from a state, cell, expression, record, reading, quantity or application. That is invariant I02: the model does not select or set A (S41; Will 10-10). A cell level with A is excluded from the occupant domain (I33); that exclusion is not an arrow into the Axiom.
- No arrow joins the input pole to height. That is I06: there is no necessary lean (S40).

## Walk-through

**Reference layer.** One axiom defines one local space, and a different axiom means a different space (I01; S10, S11, S23). The space has its reference cone. The cone's apex *is* A (S39). Its base is the material end and its apex the constitutive end (S40). There are exactly three axes, each with two poles (S13, S15–S17).

**Cell layer.** The cell is the unit of space: one fixed spot, the same as a pixel or voxel (W-093), at a point on or outside the lateral surface below A's level, the same point at every moment at which it is present (W-018, W-090; Will, W-101: "i want to err on the side of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation which i want to make clear."). Expression is what sits at a cell (W-093); it is not a unit. There is no content: "there is no more "content". Content is newtonian physics thinking. the space exists or does not. the space may have expression." (W-105). What is spread over the system is, in Will's words, "an interior field of notional factspace with its own dynamics and quasi boundary (what you had been referring to as surface)."; "the exterior is the expressionspace with its own dynamics."; and of the boundary, "in systems wherever you look there are boundaries that form naturally". How they behave is to be derived from the natural world and tested; no law of either field or of the boundary is chosen (W-105). An agent is whatever drives what is expressed across cells toward a target pattern and back to it when disturbed, and is not itself a cell (W-054; TC-044's words under W-105). Its reference configuration is a target pattern distinct from the present configuration and A; history-dependent response does not establish target change. State is predictively sufficient but need not be minimal. Configuration and trace are named readable parts, not an exhaustive decomposition. The diagram's edge "config projection" (`contains` in ONTOLOGY.json) denotes the configuration projection, not all parts of state. Observations and estimates are distinct from the state observed. Geometric aggregate and residual constructions use configuration only; no trace-sensitive geometry or universal response law is adopted (TC-016; S54).

**Observation layer.** A record is a point-in-time observation of state, also called an instance or snapshot (S26, S28). A window W = (t′, t] lies inside one invocation (S42), so A cannot change inside a window.

**Quantity layer.**
- L1 is attached to an A and a time. There is no L1 without an A.
- L2 and L3 are attached to windows, and each may be missing.
- L3 is built from two residual volumes, the gap at t′ and the gap at t, and the unselected normalization; L3(W) = n(gap at t′ − gap at t), with L3 ∈ [−1, 1]. Whether A is operative (L1), a measured zero (a reading with positive L2 and no net change) and no reading at all stay distinct: "Absence has no number. Missing evidence, inoperation, and measured zero remain distinct." (approved §4).
- The governing dynamics drive the residual volume, but they are a separate object from L3 (S27).
- V is the product.

**Verdict layer.** Every well-formed window gets one verdict; a window whose data contradict each other (an incompatible pairing) "gets no verdict and is flagged" (G02). The verdict is a reading, which carries a number, or a no-number report: Absent, Inoperative or Unsigned (S42). A reading uses two records, at t′ and at t. "Exactly one verdict per well-formed window" is the target theorem T1; G01 and G02, on which it waited, were ruled on 2026-10-11.

**Inside the cone.** The approved text says what the inside is, in Will's words (the cell layer above), and chooses no law of it (W-105). The interior layer of 2026-10-12 built on the angle test from A, which W-091 ended (Will: "the angle test from A has no meaning. it does not belong in the theory."); it is kept word for word in the history file, with Will's working ontology of that time, and its Lean names stay as mathematics.

