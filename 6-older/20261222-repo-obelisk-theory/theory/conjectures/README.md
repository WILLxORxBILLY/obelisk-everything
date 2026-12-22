# Conjectures

**Navigation note — 2026-10-21:** program-design links below now point to
`design/PROGRAM-DESIGN.md` at the repository root, not the former root-level file.
This path correction changes no conjecture status.

A conjecture is a claim inside the formal model. A proof or a countermodel settles it. Lean proofs live in [proofs](../proofs/README.md); proof claim ids are in [claim-map.json](../proofs/claim-map.json).

- File: `C-NNN-<slug>.md`, from [TEMPLATE.md](TEMPLATE.md) ([PROGRAM-DESIGN.md Appendix A.5](../../design/PROGRAM-DESIGN.md#a5-conjecture-theoryconjecturesc-nnn-slugmd)).
- Statuses: `open`, `proved`, `disproved`, `withdrawn`, `adopted`. Only Will moves `proved` to `adopted`.
- The `C-NNN` form is distinct from the `C01`-style draft keys in `current-source/CLAIMS.jsonl`.
- A conjecture is a claim, so it has a row in [CLAIMS.jsonl](../CLAIMS.jsonl). The row is `unapproved` until the header names a Will approval.

Identifiers follow [PROGRAM-DESIGN.md section 4.2](../../design/PROGRAM-DESIGN.md#42-identifiers): `C-NNN`, never reused. The slug in the file name can change; the identifier cannot. A record that is withdrawn stays in this folder and in the index.

The check `python3 .github/scripts/claims_register.py check` validates the header fields, the identifier, the index row and every typed link.

*Note, 2026-11-11 (agent-written, session `e13cf057`, tracker #160): for C-040 to C-047, `proved` means that the numbered statements in the record are Lean theorems under the record's stated assumptions, in modules outside the core build. None is adopted, and none has a row in the claims list yet (the list has not been rebuilt).*

*Note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211): the last clause no longer holds. The claims list now has a row for each of C-040 to C-078, as an unapproved claim, added by hand as the builder emits it (tracker #211, workstream A). The list is still not rebuilt (tracker #48). Since W-098 (TC-041) the theory counts the cone all the way round the centre line: each record whose results are stated for one flat slice carries a dated note saying which of its items are worked examples and which are on the theory's chosen branch. `proved` keeps its meaning above; nothing is adopted.*

*Note, 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5): the 2026-11-11 note's "in modules outside the core build" no longer holds for all of C-040 to C-047. Since 2026-11-13 the trunk (C-080) is in the build root, and with it the modules it uses, among them `SurfaceBook` (C-040), `CastGeometry` and `RightAngleLaw` (C-041), `MediumWalk` (C-042), `SurfaceLoop` (C-044), `InteriorStore` (C-045), and `DriftDiffusion` and `DriftDiffusionConvergence` (two of C-046's four); `WaveOnLattice` (C-043), `FieldReadings` (C-047), `PlaceLattice` and `LatticeDynamics` stay outside it (`theory/proofs/lean/Obelisk.lean`; each record from C-040 to C-070 whose module moved carries a dated note). Being in the root adopts nothing. The claims list is now its own rebuild (tracker #211, workstream P3, `records/runs/20261113-register-sync/RESULTS.md`), so the previous note's "still not rebuilt" is overtaken; the resync of workstream P5 adds the rows for C-079 and C-080, as unapproved claims.*

*Note, 2026-11-13 (agent-written; an alpha-trion subagent of the head session `b7231f99`, tracker #213): C-081 to C-085 state the five Lean modules of tracker #203 and are proved, not adopted. On Will's typed answer "yes with the fourth 45° equivalence added too" (W-103, TC-043), six results stand in the approved text as proved results under their stated encodings, in the subsection "Proved results under stated encodings" of `theory/CURRENT-POSITION.md`: three from C-080 (with C-079 as the reason for the reply), and C-083's mirror, C-085's four 45° conditions with the fold's condition (C-082 item 4 as the round-cone form of the fourth) and C-084's arrow in one flat slice. Being named there does not make a record `adopted`: each result is carried as proved under its encodings, none as a law of the theory, and every record keeps its status `proved`.*

## Index

| ID | Title | Status | Claim-map ids | Lean |
|---|---|---|---|---|
| C-001 | H1, formal never-zero form | open | h1 | — |
| C-002 | An agent's reference may be a repeating cycle | open | — | — |
| C-003 | A distance between configurations | open | — | — |
| C-004 | Candidate drawing rules for the state space | open | — | — |
| C-005 | A sufficient condition for H1 | open | — | — |
| C-006 | Stigmergy, stated formally | open | — | — |
| C-007 | Directional circulation as winding around the axis | open | — | — |
| C-008 | Theorems the rulings already imply | open | — | — |
| C-009 | A reference that drifts | open | — | — |
| C-010 | Stigmergy | open | — | — |
| C-011 | Internal motion, circulation and endogenous cycles | open | — | — |
| C-012 | Conscious-receptor and Tenet condition (scope) | open | — | — |
| C-013 | Interior ontology: what the interior and its residual represent | open | — | — |
| C-014 | The reconciled conjecture (CONJECTURE.md Q1-Q10) | open | — | — |
| C-015 | MODEL.md M22-M30: scaffold, metric and application proposals | open | — | — |
| C-016 | Six lanes (2026-09-24): founder anchors and dispositions | open | — | — |
| C-017 | Reconciliation open items (2026-10-13) | open | — | — |
| C-018 | October 12 research brief and deep-pass plan | open | — | — |
| C-019 | First deep pass: candidate dossiers, attacks and synthesis | open | — | — |
| C-020 | Second deep pass: candidate results and attacks | open | — | — |
| C-021 | Kant session: remaining correspondence questions | open | — | — |
| C-022 | Kant session m143548: does Seth belong generally? | open | — | — |
| C-023 | Kant session m145366: scope of probabilistic reasoning | open | — | — |
| C-024 | Kant session m145383: Hoffman, Markovian spaces and probability | open | — | — |
| C-025 | Canon objects as a theory of the author: method and checker | open | — | — |
| C-026 | Obeliscal semantics, second pass: names, continuous variables, and the formal audit | open | — | — |
| C-027 | Obeliscal semantics: a three-layer theory of meaning for canon objects | open | — | — |
| C-028 | Scaffolding shape — conceptual seal | open | — | — |
| C-029 | Potential uses for Jev and other computational models: the 3D map, the company case, and t | open | — | — |
| C-030 | Surface generation and placement: what a point on the cone is, at fixed height | open | — | — |
| C-031 | Relational geometry in Obelisk | open | — | — |
| C-032 | #114 ledger: carried theory topics | open | — | — |
| C-033 | Institutional voice, attribution, and authority | open | — | — |
| C-034 | Retrieval frontmatter and the ex ante ontology | open | — | — |
| C-035 | Markov on state, not on configuration | open | — | — |
| C-036 | Quiescence is maintained configuration (loops all the way down) | open | — | — |
| C-037 | Cells as loops, factions as locked clusters, charge as a coupling catalyst | open | — | — |
| C-038 | The envelope as a field of nested loops: pulsation, regime shifts, asymmetry | open | — | — |
| C-039 | Second-order envelope: a Gaussian scale-space of the gap | open | — | — |
| C-040 | The surface ledger | proved | — | Obelisk/SurfaceBook.lean |
| C-041 | The cast: straight down and straight across | proved | — | Obelisk/CastGeometry.lean, Obelisk/RightAngleLaw.lean |
| C-042 | The medium between a place and the surface | proved | — | Obelisk/MediumWalk.lean |
| C-043 | Waves on the lattice: a walk that runs from wave to averaging | proved | — | Obelisk/WaveOnLattice.lean, Obelisk/MediumWalk.lean |
| C-044 | The loop: when a pattern switches on | proved | — | Obelisk/SurfaceLoop.lean, Obelisk/SurfaceBook.lean |
| C-045 | The interior's store: hardening, rest, and the barrier | proved | — | Obelisk/InteriorStore.lean |
| C-046 | Expression on fixed places: what a field does to it | proved | — | Obelisk/PlaceLattice.lean, Obelisk/DriftDiffusion.lean, Obelisk/DriftDiffusionConvergence.lean, Obelisk/LatticeDynamics.lean |
| C-047 | What the outside can learn of the inside | proved | — | Obelisk/FieldReadings.lean, Obelisk/ConeField.lean |
| C-048 | A wave that carries a field | proved | — | Obelisk/FieldWave.lean, Obelisk/WaveOnLattice.lean |
| C-049 | Memory from the loop: a hardening patch with a place that answers it | proved | — | Obelisk/CoupledMemory.lean, Obelisk/InteriorStore.lean |
| C-050 | Balanced or driven: what the settled pattern cannot show and a current round a loop can | proved | — | Obelisk/BalancedOrDriven.lean, Obelisk/DriftDiffusion.lean, Obelisk/DriftDiffusionConvergence.lean |
| C-051 | Sharpenings of the records: the loop's size, the store's test, the fold, and what a field must do to balance | proved | — | Obelisk/RecordSharpenings.lean, Obelisk/SurfaceLoop.lean, Obelisk/CoupledMemory.lean, Obelisk/BalancedOrDriven.lean |
| C-052 | The whole system at rest: many places, many patches, and an ordered set of resting states | proved | — | Obelisk/WholeSystem.lean, Obelisk/SurfaceBook.lean, Obelisk/SurfaceLoop.lean, Obelisk/InteriorStore.lean, Obelisk/CoupledMemory.lean |
| C-053 | The wave and the first-order law joined: what is left when headings carry no memory | proved | — | Obelisk/WaveToFlow.lean, Obelisk/FieldWave.lean, Obelisk/BalancedOrDriven.lean, Obelisk/DriftDiffusion.lean |
| C-054 | Where the cast lands: the arrival profile along the surface, and what the medium does to it | proved | — | Obelisk/ArrivalProfile.lean, Obelisk/CastGeometry.lean, Obelisk/InteriorStore.lean, Obelisk/MediumWalk.lean |
| C-055 | The theorist's check of the research findings: what is newly proved, by the record it sharpens | proved | — | Obelisk/CheckLoopSwitch.lean, Obelisk/CheckRoundTrip.lean, Obelisk/CheckStoreMemoryMedium.lean, Obelisk/CheckBalancedLoops.lean, Obelisk/CheckWavesInsideCone.lean |
| C-056 | Runs of the whole system: order kept in time, and where runs go | proved | — | Obelisk/WholeSystemRuns.lean, Obelisk/WholeSystem.lean, Obelisk/RecordSharpenings.lean |
| C-057 | The cone's own switch: what the cast geometry makes of the round trip, and the first pattern to light | proved | — | Obelisk/ConeSwitch.lean, Obelisk/SurfaceLoop.lean, Obelisk/ArrivalProfile.lean |
| C-058 | The cone with its stores: at an even split the whole cone is the memory example | proved | — | Obelisk/ConeWithStores.lean, Obelisk/ConeSwitch.lean, Obelisk/WholeSystem.lean, Obelisk/WholeSystemRuns.lean, Obelisk/RecordSharpenings.lean |
| C-059 | Round the axis: no threshold as the surface is divided, and what restores one | proved | — | Obelisk/RoundTheAxis.lean, Obelisk/ConeSwitch.lean, Obelisk/ArrivalProfile.lean, Obelisk/SurfaceLoop.lean |
| C-060 | The whole system in continuous time: order kept without a step size, and what it needs | proved | — | Obelisk/WholeSystemFlow.lean, Obelisk/WholeSystemRuns.lean, Obelisk/WholeSystem.lean, Obelisk/CoupledMemory.lean |
| C-061 | Stores round the axis: silence always rests, and whether a threshold returns depends on what a store counts | proved | — | Obelisk/StoresRoundTheAxis.lean, Obelisk/RoundTheAxis.lean, Obelisk/ConeWithStores.lean, Obelisk/WholeSystem.lean, Obelisk/ConeSwitch.lean |
| C-062 | The cone's lit state: one, lit everywhere, level at an even split, and where it sits | proved | — | Obelisk/ConeLitState.lean, Obelisk/ConeSwitch.lean, Obelisk/RoundTheAxis.lean, Obelisk/CheckLoopSwitch.lean, Obelisk/SurfaceLoop.lean |
| C-063 | Solutions of the whole system exist and are determined by their starts | proved | — | Obelisk/WholeSystemExistence.lean, Obelisk/WholeSystemFlow.lean, Obelisk/WholeSystemRuns.lean, Obelisk/WholeSystem.lean, Obelisk/CoupledMemory.lean |
| C-064 | The lit state's shape near the switch: it takes the leading pattern's, at a rate set by the distance past the switch | proved | — | Obelisk/ShapeNearSwitch.lean, Obelisk/ConeLitState.lean, Obelisk/CheckLoopSwitch.lean, Obelisk/ConeSwitch.lean, Obelisk/RoundTheAxis.lean, Obelisk/SurfaceLoop.lean |
| C-065 | The memory example's divide: every run converges, and the line between the two fates | proved | — | Obelisk/MemoryDivide.lean, Obelisk/WholeSystemExistence.lean, Obelisk/WholeSystemFlow.lean, Obelisk/WholeSystemRuns.lean, Obelisk/CoupledMemory.lean |
| C-066 | The cone with its stores in continuous time: one run from every start, and which starts end lit or silent | proved | — | Obelisk/ConeFlow.lean, Obelisk/MemoryDivide.lean, Obelisk/WholeSystemExistence.lean, Obelisk/WholeSystemFlow.lean, Obelisk/ConeWithStores.lean, Obelisk/StoresRoundTheAxis.lean |
| C-067 | The switch for any medium: the threshold is at most two, and two exactly when arrivals are level | proved | — | Obelisk/AnyMedium.lean, Obelisk/ConeLitState.lean, Obelisk/ConeSwitch.lean, Obelisk/RoundTheAxis.lean, Obelisk/ArrivalProfile.lean, Obelisk/SurfaceLoop.lean |
| C-068 | The cone folds: one profile used twice, and resting states that are not level | proved | — | Obelisk/ConeFolds.lean, Obelisk/ConeWithStores.lean, Obelisk/StoresRoundTheAxis.lean, Obelisk/WholeSystem.lean, Obelisk/ConeSwitch.lean |
| C-069 | What the landing keeps and what it destroys | proved | — | Obelisk/LandingKernel.lean, Obelisk/ConeSwitch.lean, Obelisk/CheckWavesInsideCone.lean, Obelisk/AnyMedium.lean |
| C-070 | The reply's count: heard in full, per unit of surface, or shared out | proved | — | Obelisk/ReplyCount.lean, Obelisk/AnyMedium.lean, Obelisk/ConeSwitch.lean, Obelisk/RoundTheAxis.lean, Obelisk/ConeWithStores.lean, Obelisk/SurfaceLoop.lean |
| C-071 | Sums on the surface, products in the bulk: the rectangle | proved | — | Obelisk/RectangleSplit.lean, Obelisk/DriftDiffusion.lean, Obelisk/BalancedOrDriven.lean, Obelisk/LandingKernel.lean |
| C-072 | The 45° wall: where the two arms are tied, and the fold | proved | — | Obelisk/TheWall.lean, Obelisk/RectangleSplit.lean, Obelisk/LandingKernel.lean, Obelisk/ConeFolds.lean, Obelisk/WaveOnLattice.lean, Obelisk/DriftDiffusion.lean, Obelisk/ConeSwitch.lean |
| C-073 | The product reply: silence at every gain, and the least start that lights | proved | — | Obelisk/ProductReply.lean, Obelisk/LandingKernel.lean, Obelisk/WholeSystem.lean, Obelisk/CoupledMemory.lean |
| C-074 | Out and back as a product: the one pattern the two readings single out | proved | — | Obelisk/OutAndBack.lean, Obelisk/LandingKernel.lean, Obelisk/RectangleSplit.lean, Obelisk/ConeSwitch.lean |
| C-075 | A surface that keeps time: what recording arrival times would recover | proved | — | Obelisk/KeepsTime.lean, Obelisk/MediumWalk.lean, Obelisk/LandingKernel.lean, Obelisk/ConeSwitch.lean |
| C-076 | A store that closes late: how little the rest curve can rise | proved | — | Obelisk/StoreRestRise.lean, Obelisk/InteriorStore.lean |
| C-077 | A share that hears the arrival: the rate, and the kind | proved | — | Obelisk/ArrivalShare.lean, Obelisk/StoreRestRise.lean, Obelisk/InteriorStore.lean |
| C-078 | A lit patch rests: a resting state that is not level on every lattice of 88 cells or more, the scale tied to the cell count | proved | — | Obelisk/LitPatchRests.lean, Obelisk/ConeFolds.lean, Obelisk/ConeWithStores.lean, Obelisk/WholeSystemRuns.lean, Obelisk/WholeSystem.lean, Obelisk/CoupledMemory.lean |
| C-079 | The reply that conserves: among replies split by link, only the shared-out one hears back what the cone reflects, and the threshold under it | proved | — | Obelisk/ReplyConservation.lean, Obelisk/ReplyCount.lean, Obelisk/AnyMedium.lean, Obelisk/RoundTheAxis.lean, Obelisk/ConeSwitch.lean, Obelisk/SurfaceLoop.lean, Obelisk/WholeSystem.lean, Obelisk/WholeSystemRuns.lean, Obelisk/CoupledMemory.lean, Obelisk/RecordSharpenings.lean |
| C-080 | The trunk: the cone counted round the axis with Will's choices, what holds, what is not proved and what fails | proved | — | Obelisk/Trunk.lean, Obelisk/ReplyConservation.lean, Obelisk/WholeSystemExistence.lean, Obelisk/WholeSystemFlow.lean, Obelisk/WholeSystemRuns.lean, Obelisk/WholeSystem.lean, Obelisk/RoundTheAxis.lean, Obelisk/ReplyCount.lean, Obelisk/CoupledMemory.lean |
| C-081 | Hidden information: out-and-back is the nearest product, separate steps never raise shared information, and the all-at-once step does | proved | — | Obelisk/HiddenInformation.lean, Obelisk/OutAndBack.lean, Obelisk/TheWall.lean, Obelisk/RectangleSplit.lean |
| C-082 | The cone as the shadow of three-outcome tables, departure as a smallest value, and self-duality at 45° under the pairing from the top point | proved | — | Obelisk/ConeStateSpace.lean, Obelisk/Geometry.lean |
| C-083 | The mirror in one flat slice: swapping distance from the centre line with depth below the top carries the outside where both arms land onto the inside | proved | — | Obelisk/ConeMirror.lean, Obelisk/CastGeometry.lean, Obelisk/RightAngleLaw.lean, Obelisk/ConeSwitch.lean, Obelisk/ConeFolds.lean, Obelisk/TheWall.lean |
| C-084 | The arrow in one flat slice: under the fold's law in continuous time, hidden information never rises | proved | — | Obelisk/ArrowRate.lean, Obelisk/TheWall.lean, Obelisk/RectangleSplit.lean, Obelisk/DriftDiffusion.lean |
| C-085 | The 45° conditions in one metric, and the fold's condition exactly | proved | — | Obelisk/FoldCondition.lean, Obelisk/TheWall.lean, Obelisk/RectangleSplit.lean, Obelisk/DriftDiffusion.lean |
| C-086 | What the flat landing cannot see: arrival is a running total, and the blind patterns are exactly the circulations | proved | — | Obelisk/ShadowKernel.lean |
| C-087 | The blind sets of the two landings and their overlap: what both miss is exactly the (+, −, −, +) squares | proved | — | Obelisk/ShadowKernel.lean, Obelisk/LandingKernel.lean |
| C-088 | A round trip forgets what the landing cannot see; resting states depend only on what lands | proved | — | Obelisk/TheWall.lean, Obelisk/SurfaceLoop.lean |
| C-089 | The instrument rebuilt under both landings: why the two-point threshold drifts, and where the spread thresholds settle | open | — | Obelisk/Trunk.lean, Obelisk/ReplyConservation.lean |
| C-090 | Two numbers per band are enough at equal paces: the closure on arrivals and stores, and how it fails at unequal paces | proved | — | Obelisk/WholeSystemFlow.lean, Obelisk/WholeSystemExistence.lean, Obelisk/Trunk.lean |
| C-091 | The reflected share of one model boundary: one formula, its sharp limit, and how it moves with contrast and thickness | open | — | — |
| C-092 | One resting state unless reflection falls steeply: the one-rest condition, and the two routes to two states | proved | — | Obelisk/ReplyConservation.lean |
| C-093 | Winding empties the axis; the cone's shape alone does not empty the top point | proved | — | — |
| C-094 | An interior field meeting the outside at the boundary, in a scratch model: reflecting more as the inside builds settles; reflecting less tips | open | — | — |
| C-095 | The reading V as a shadow: the cone as the state space of one yes-or-no question, and what one reading hides | open | — | Obelisk/ConeStateSpace.lean |
