# Obelisk — formal ontology (draft 1, PROPOSED)

The machine-readable version is `ONTOLOGY.json`: 41 node types, 52 edge types and 32 invariants, each with its source and basis. This page is the diagram and a plain-English walk-through.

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

  %% filling layer
  CT[Content]
  E[Expression]
  ST[State<br/>configuration at a time]
  AG[Aggregate expression]
  R[Residual space]
  RV((Residual volume))

  AGT[Agent<br/>cluster of content;<br/>pattern with a reference<br/>state as attractor]
  CMP((Compatibility<br/>falls with departure))
  CT -- fills --> X
  AGT -- "clusterOf (1..*)" --> CT
  AGT -- "nestedIn" --> AGT
  E -- "locatedIn: a point on its content's ray" --> X
  E -- "expresses (G07)" --> CT
  ST -- "contains: expressions at its moment (G21)" --> E
  CMP -- compatibilityOf --> E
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
  L1((L1 ∈ 0,1))
  L2((L2))
  L3((L3 ∈ −1,1))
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
  RD -- "verdictFor (exactly one per window: G01, G02)" --> W
  NN -- verdictFor --> W
  RD -- "usesRecords: 2, at t′ and t" --> REC
  RD -- "represents state over W" --> ST
  RD -- carries --> V

  %% interior layer (G32, G33)
  PR[Pairing<br/>dot product measured from A]
  DI[Dual interior<br/>the cone part no expression opposes]
  IR[Interior residual]
  IRV((IRV))
  IO((ι = IRV / vol cone<br/>never a reading))
  AP -- "originOf" --> PR
  DI -- dualInteriorOf --> ST
  DI -- insideOf --> C
  DI -- "accountedBy (outermost per content)" --> E
  E -- "opposes (> right angle at A)" --> C
  IR -- interiorResidualOf --> ST
  IRV -- volume --> IR
  IO -- shareOf --> IRV
  DRC[Drawing rule candidates<br/>hull · shadow · reach<br/>not selected]
  DRC -. "condition for inside–outside links" .-> R

  %% interface + section 5
  APP[Application<br/>declares measurement]
  APP -- declaresMeasurement --> L2
  APP -- declaresMeasurement --> RV
  W5[Capacity · supplied work · required work · density<br/>distinct, no laws]
  W5 -- distinctFrom --> L2
```

Two things are deliberately **missing** from the diagram:
- No arrow leads *into* the Axiom from a state, expression, record, reading, quantity or application. That is invariant I02: the model does not select or set A (S41; Will 10-10).
- No arrow joins the input pole to height. That is I06: there is no necessary lean (S40).

## Walk-through

**Reference layer.** One axiom defines one local space, and a different axiom means a different space (I01; S10, S11, S23). The space has its reference cone. The cone's apex *is* A (S39). Its base is the material end and its apex the constitutive end (S40). There are exactly three axes, each with two poles (S13, S15–S17).

**Filling layer.** Content fills the space outside the cone, and an agent is a cluster of content whose expressions together form a pattern with a reference state as an attractor: the pattern tends toward that state and returns to it when disturbed (G27). An expression is how content manifests relative to A at a moment: a point on its content's ray, where only departure varies (G07, G24). Compatibility falls with departure. A state is the expressions present at its moment (G21). The residual space is the state space minus the cone (G08). How the aggregate is drawn around the points stays open (§12).

**Observation layer.** A record is a point-in-time observation of state, also called an instance or snapshot (S26, S28). A window W = (t′, t] lies inside one invocation (S42), so A cannot change inside a window.

**Quantity layer.**
- L1 is attached to an A and a time. There is no L1 without an A.
- L2 and L3 are attached to windows, and each may be missing.
- L3 is built from two residual volumes and the unselected normalization.
- The governing dynamics drive the residual volume, but they are a separate object from L3 (S27).
- V is the product.

**Verdict layer.** Every window gets one verdict: a reading, which carries a number, or a no-number report: Absent, Inoperative or Unsigned (S42). A reading uses two records, at t′ and at t. "Exactly one verdict per window" is the target theorem, and it waits on G01 and G02.

**Interior layer (G32, G33, research session, 2026-10-12).** The cone's inside is accounted for without any new primitive:
- Measured from A, an expression **opposes** every place of the cone more than a right angle away from it.
- The **dual interior** is what no expression opposes. The **interior residual** is the rest, and its share ι runs from 0 to 1.
- ι is zero exactly when every expression sits on the surface. Only each content's outermost expression counts.
- It can rise only if some content appeared or moved out, and fall only if some content ceased or moved in. This needs no drawing rule.
- ι is never a reading and never compatibility.
- The links to the outside gap hold only under a dominance-respecting drawing rule, such as the candidate hull or shadow rule. No rule is selected.
- Will's working ontology, "reality (interior) / representation (surface) / expression (outside)", is recorded as his explanation. Its wording is open (WILL-REMARKS.md).

