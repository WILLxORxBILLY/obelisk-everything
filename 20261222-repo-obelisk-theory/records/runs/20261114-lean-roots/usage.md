# Which modules each module actually uses (tracker #222)

Agent-written 2026-11-14 (alpha-trion). From `audit/usage.txt`, the output of `audit/Usage.lean` (a read-only scan of the compiled environment: every Obelisk declaration a module's declarations depend on, through types and proof terms; shared auxiliary proofs not attributed by name). 'Imported, not used' are modules in the import closure whose declarations the module never uses. Limits (review-222 note 11): the scan sees term-level use only, the types and values of definitions, theorems and opaques; notation, macros, tactics and attributes declared in another module are not seen. 'Uses no declaration' means term-level use.

## Uses of history-group modules by modules of other groups

| module (group) | history modules whose declarations it uses |
|---|---|
| CastGeometry (candidate) | Interior, MoveKinds |
| CheckWavesInsideCone (candidate) | Interior, MoveKinds |
| ConeField (candidate) | Cells, ContentLink, CylinderModel, Expressionspace, InsideInfluence, Interior, MoveKinds, SlideLaw, VersionCandidates |
| DepartureMeasures (candidate) | Expressionspace, MoveKinds |
| FieldReadings (candidate) | Interior |
| FixedCells (candidate) | Cells, ContentLink, CylinderModel, DiminishingReturns, Expressionspace, FactSaturation, GatedSlide, InsideInfluence, InsideToOutside, Interior, MoveKinds, SlideLaw, VersionCandidates |
| InteriorDynamics (candidate) | CylinderModel, Expressionspace, Interior, MoveKinds |
| LatticeDynamics (candidate) | Interior |
| OutsideComplexity (candidate) | Cells, CylinderModel, Expressionspace, Interior, MoveKinds |
| PersuasionCoupling (candidate) | Cells, CylinderModel, Expressionspace, GatedSlide, Interior, MoveKinds, SlideLaw, VersionReadings2 |
| PixelNodes (candidate) | Interior |
| PlaceLattice (candidate) | InsideInfluence, Interior, MoveKinds, SlideLaw |
| RightAngleLaw (candidate) | Expressionspace, Interior, MoveKinds |
| SignalNoise (candidate) | Cells, CylinderModel, Expressionspace, GatedSlide, MoveKinds, SlideLaw |
| StaleFactspace (candidate) | Cells |
| TwoPartState (candidate) | CylinderModel, Expressionspace, Interior, MoveKinds |

## Every module

| module | group | uses | imported, not used (count) |
|---|---|---|---|
| AnyMedium | candidate | ArrivalProfile, ConeLitState, ConeSwitch, RoundTheAxis, SurfaceLoop | 26 |
| Aperture | history | CircleSegment, Geometry, Interior, Lipschitz | 2 |
| Arrangement | history | CircleSegment, Geometry, Interior, Lipschitz, RelDeparture | 2 |
| ArrivalProfile | candidate | Geometry, InteriorStore, MediumWalk, RightAngleLaw | 20 |
| ArrivalShare | candidate | InteriorStore, StoreRestRise | 0 |
| ArrowRate | core | ConeFolds, ConeSwitch, DriftDiffusion, RectangleSplit, TheWall | 65 |
| Attraction | history | CellRules, Geometry, Interior, NeverRaisesInstances, Wedges, WeekFacts | 9 |
| BalancedOrDriven | candidate | DriftDiffusion, DriftDiffusionConvergence | 0 |
| Boundary | history | CircleSegment, Geometry, Interior, Lipschitz, RelDeparture | 2 |
| CandidateLawFacts | candidate | - | 0 |
| CastGeometry | candidate | Geometry, Interior, MoveKinds, RightAngleLaw | 17 |
| CellAdmissibility | history | CellRules, Cells, Geometry, Interior, NeverRaisesInstances, WeekFacts | 8 |
| CellRules | history | Cells, CircleSegment, Geometry, Interior, Lipschitz, RelDeparture, RelDepartureRecovery, Residual | 3 |
| Cells | history | Arrangement, CircleSegment, DiminishingReturns, Geometry, Interior, Lipschitz, RelDeparture, RelDepartureRecovery, Residual | 1 |
| CheckBalancedLoops | candidate | BalancedOrDriven, DriftDiffusion, DriftDiffusionConvergence, RecordSharpenings | 4 |
| CheckLoopSwitch | candidate | SurfaceLoop | 1 |
| CheckRoundTrip | candidate | CastGeometry, CoupledMemory, Geometry, InteriorStore, RecordSharpenings, RightAngleLaw, SurfaceLoop, WholeSystem | 23 |
| CheckStoreMemoryMedium | candidate | CoupledMemory, InteriorStore, MediumWalk, RecordSharpenings | 0 |
| CheckWavesInsideCone | candidate | ConeField, DriftDiffusion, FieldReadings, Geometry, Interior, MoveKinds, PlaceLattice, RecordSharpenings, SurfaceBook, TwoPartState, WaveOnLattice | 41 |
| CircleSegment | history | Geometry, Interior | 2 |
| ConeDynamics | history | CellRules, CircleSegment, Geometry, Interior, NeverRaisesInstances, Wedges | 9 |
| ConeField | candidate | Cells, ContentLink, Core, CylinderModel, DepartureMeasures, Expressionspace, FixedCells, Geometry, InsideInfluence, Interior, MoveKinds, SlideLaw, StaleFactspace, VersionCandidates | 22 |
| ConeFlow | candidate | ArrivalProfile, ConeSwitch, ConeWithStores, CoupledMemory, InteriorStore, MemoryDivide, RecordSharpenings, RoundTheAxis, StoresRoundTheAxis, WholeSystem, WholeSystemExistence, WholeSystemFlow, WholeSystemRuns | 28 |
| ConeFolds | candidate | ArrivalProfile, ConeSwitch, ConeWithStores, CoupledMemory, InteriorStore, RecordSharpenings, StoresRoundTheAxis, WholeSystem, WholeSystemRuns | 29 |
| ConeLitState | candidate | ArrivalProfile, CheckLoopSwitch, ConeSwitch, RoundTheAxis, SurfaceLoop | 25 |
| ConeMirror | core | CastGeometry, ConeFolds, ConeSwitch, DriftDiffusion, Geometry, RectangleSplit, RightAngleLaw, TheWall | 62 |
| ConeStateSpace | core | Geometry | 0 |
| ConeSwitch | candidate | ArrivalProfile, SurfaceLoop | 25 |
| ConeWithStores | candidate | ArrivalProfile, ConeSwitch, CoupledMemory, InteriorStore, RecordSharpenings, SurfaceLoop, WholeSystem, WholeSystemRuns | 27 |
| Consequences | history | Geometry, Interior, Residual, RightAngleLaw | 1 |
| ContentLink | history | Cells, CylinderModel, Expressionspace, Geometry, InsideToOutside, Interior, MoveKinds, SlideLaw, StaleFactspace | 20 |
| Core | core | - | 0 |
| CoupledMemory | instrument | InteriorStore | 0 |
| Coverage | core | StateLaw | 0 |
| CylinderModel | history | CandidateLawFacts, Cells, Core, DepartureMeasures, Expressionspace, GatedSlide, Geometry, Interior, MoveKinds, SlideLaw, StaleFactspace, VersionCandidates, VersionReadings2 | 14 |
| DepartureMeasures | candidate | Expressionspace, Geometry, MoveKinds | 16 |
| DiminishingReturns | history | CircleSegment, Geometry, Interior, Lipschitz, RelDeparture | 2 |
| DriftDiffusion | candidate | - | 0 |
| DriftDiffusionConvergence | candidate | DriftDiffusion | 0 |
| Expressionspace | history | Attraction, CellRules, Cells, Geometry, Heredity, Interior, MoveKinds, NeverRaisesInstances, Wedges, WeekFacts | 8 |
| FactSaturation | history | Expressionspace, Geometry, InsideToOutside, Interior | 25 |
| FieldReadings | candidate | ConeField, DriftDiffusion, Geometry, Interior, LatticeDynamics, PlaceLattice, TwoPartState | 37 |
| FieldWave | candidate | - | 0 |
| FiniteSandwich | history | DiminishingReturns, Geometry, Interior | 5 |
| FixedCells | candidate | CandidateLawFacts, Cells, ContentLink, Core, CylinderModel, DepartureMeasures, DiminishingReturns, Expressionspace, FactSaturation, GatedSlide, Geometry, InsideInfluence, InsideToOutside, Interior, MoveKinds, PersuasionCoupling, SignalNoise, SlideLaw, StaleFactspace, VersionCandidates | 15 |
| FoldCondition | core | ConeFolds, ConeSwitch, DriftDiffusion, LandingKernel, RectangleSplit, TheWall | 64 |
| GatedSlide | history | CandidateLawFacts, CellRules, Cells, Core, Geometry, Heredity, Interior, MoveKinds, NeverRaisesInstances, SlideLaw, StateLaw, Wedges, WeekFacts | 8 |
| Geometry | core | - | 0 |
| Heredity | history | CellRules, Geometry, Interior, NeverRaisesInstances, WeekFacts | 9 |
| HiddenInformation | candidate | ConeFolds, ConeSwitch, DriftDiffusion, LandingKernel, OutAndBack, RectangleSplit, TheWall | 64 |
| InsideInfluence | history | Cells, Core, CylinderModel, DepartureMeasures, Expressionspace, Geometry, Interior, MoveKinds, SlideLaw, StaleFactspace, VersionCandidates | 17 |
| InsideToOutside | history | Cells, Core, CylinderModel, Expressionspace, Geometry, Interior, MoveKinds, SlideLaw, StaleFactspace | 19 |
| Interior | history | Geometry, Residual, StateLaw | 0 |
| InteriorDynamics | candidate | ConeField, CylinderModel, Expressionspace, FixedCells, Geometry, Interior, MoveKinds, StaleFactspace, TwoPartState | 29 |
| InteriorStore | candidate | - | 0 |
| KeepsTime | candidate | ConeSwitch, LandingKernel, MediumWalk | 60 |
| LandingKernel | candidate | AnyMedium, CheckWavesInsideCone, ConeSwitch | 59 |
| LatticeDynamics | candidate | ConeField, DriftDiffusion, DriftDiffusionConvergence, FixedCells, Geometry, Interior, PlaceLattice, TwoPartState | 35 |
| LevelMotionFacts | history | CellRules, Cells, CircleSegment, ConeDynamics, Geometry, Interior, Lipschitz, NeverRaisesInstances, RelDeparture, RelDepartureRecovery, Wedges, WeekFacts | 4 |
| Lipschitz | history | CircleSegment, Geometry, Interior | 2 |
| LitPatchRests | candidate | ConeFolds, ConeSwitch, ConeWithStores, CoupledMemory, InteriorStore, StoresRoundTheAxis, WholeSystem, WholeSystemRuns | 31 |
| MarginFacts | candidate | CoupledMemory, InteriorStore | 0 |
| MediumWalk | candidate | - | 0 |
| MemoryDivide | candidate | CoupledMemory, InteriorStore, RecordSharpenings, WholeSystem, WholeSystemExistence, WholeSystemFlow, WholeSystemRuns | 5 |
| Model | core | StateLaw | 1 |
| MoveKinds | history | Attraction, CellRules, Cells, CircleSegment, Geometry, Heredity, Interior, Lipschitz, NeverRaisesInstances, RelDeparture, RelDepartureRecovery, Residual, Wedges, WeekFacts | 3 |
| NeverRaisesInstances | history | CellRules, Geometry, Interior, WeekFacts | 9 |
| OutAndBack | candidate | CheckWavesInsideCone, ConeSwitch, LandingKernel, RectangleSplit | 60 |
| OutsideComplexity | candidate | CandidateLawFacts, Cells, CylinderModel, Expressionspace, Geometry, Interior, MoveKinds, PersuasionCoupling, StaleFactspace | 20 |
| PersuasionCoupling | candidate | CandidateLawFacts, Cells, Core, CylinderModel, Expressionspace, GatedSlide, Geometry, Interior, MoveKinds, SlideLaw, StaleFactspace, VersionReadings2 | 16 |
| PixelNodes | candidate | ConeField, FixedCells, Geometry, Interior, TwoPartState | 33 |
| PlaceLattice | candidate | ConeField, DepartureMeasures, FixedCells, Geometry, InsideInfluence, Interior, MoveKinds, RightAngleLaw, SlideLaw | 31 |
| ProductReply | candidate | ConeSwitch, CoupledMemory, InteriorStore, LandingKernel, WholeSystem | 59 |
| ReachInSweep | history | CellRules, Cells, Geometry, Interior, WeekFacts | 8 |
| RecordSharpenings | candidate | BalancedOrDriven, CoupledMemory, DriftDiffusion, InteriorStore, SurfaceLoop | 2 |
| RectangleSplit | candidate | BalancedOrDriven, ConeSwitch, DriftDiffusion, DriftDiffusionConvergence, LandingKernel | 58 |
| RelDeparture | history | CircleSegment, Geometry, Interior, Lipschitz | 2 |
| RelDepartureRecovery | history | CircleSegment, Geometry, Interior, Lipschitz, RelDeparture | 2 |
| ReplyConservation | instrument | AnyMedium, ConeLitState, ConeSwitch, ConeWithStores, CoupledMemory, InteriorStore, RecordSharpenings, ReplyCount, RoundTheAxis, SurfaceLoop, WholeSystem, WholeSystemRuns | 29 |
| ReplyCount | instrument | AnyMedium, ConeLitState, ConeSwitch, ConeWithStores, CoupledMemory, InteriorStore, RecordSharpenings, RoundTheAxis, SurfaceLoop, WholeSystem, WholeSystemRuns | 29 |
| Residual | core | Geometry | 1 |
| RightAngleLaw | candidate | Expressionspace, Geometry, Interior, MoveKinds | 15 |
| RoundTheAxis | instrument | ArrivalProfile, ConeSwitch, SurfaceLoop | 25 |
| ShadowKernel | candidate | - | 0 |
| ShapeNearSwitch | candidate | CheckLoopSwitch, ConeLitState, ConeSwitch, LandingKernel, RoundTheAxis, SurfaceLoop | 26 |
| SignalNoise | candidate | CandidateLawFacts, Cells, Core, CylinderModel, Expressionspace, GatedSlide, Geometry, MoveKinds, SlideLaw, StaleFactspace | 18 |
| SlideLaw | history | CellRules, Cells, Core, Geometry, Heredity, Interior, MoveKinds, NeverRaisesInstances, StateLaw, Wedges, WeekFacts | 8 |
| StaleFactspace | candidate | Cells, Geometry | 9 |
| StateLaw | core | - | 0 |
| StoreRestRise | candidate | InteriorStore | 0 |
| StoresRoundTheAxis | candidate | ConeSwitch, ConeWithStores, CoupledMemory, InteriorStore, LandingKernel, RoundTheAxis, SurfaceLoop, WholeSystem, WholeSystemRuns | 29 |
| SurfaceBook | candidate | - | 0 |
| SurfaceLoop | candidate | SurfaceBook | 0 |
| TheWall | candidate | ConeFolds, ConeSwitch, DriftDiffusion, LandingKernel, RectangleSplit, WaveOnLattice | 63 |
| Trunk | instrument | AnyMedium, ConeLitState, ConeSwitch, ConeWithStores, CoupledMemory, DriftDiffusion, InteriorStore, RecordSharpenings, ReplyConservation, ReplyCount, RoundTheAxis, StoresRoundTheAxis, SurfaceLoop, WholeSystem, WholeSystemExistence, WholeSystemFlow, WholeSystemRuns | 28 |
| TwoPartState | candidate | ConeField, CylinderModel, Expressionspace, FixedCells, Geometry, Interior, MoveKinds, StaleFactspace | 29 |
| VersionCandidates | history | CellRules, Cells, Core, Geometry, Heredity, Interior, MoveKinds, NeverRaisesInstances, SlideLaw, StaleFactspace, Wedges, WeekFacts | 9 |
| VersionReadings2 | history | CellRules, Cells, Core, Geometry, Heredity, Interior, MoveKinds, NeverRaisesInstances, SlideLaw, StaleFactspace, VersionCandidates, Wedges, WeekFacts | 9 |
| WaveOnLattice | candidate | - | 0 |
| WaveToFlow | candidate | DriftDiffusion, DriftDiffusionConvergence, FieldWave | 1 |
| WedgeLorentz | history | Geometry, Interior, Wedges, WeekFacts | 11 |
| Wedges | history | CellRules, Geometry, Interior, NeverRaisesInstances, WeekFacts | 9 |
| WeekFacts | history | CellRules, Geometry, Interior | 9 |
| WholeSystem | instrument | ArrivalProfile, CoupledMemory, InteriorStore, SurfaceBook | 1 |
| WholeSystemExistence | instrument | CoupledMemory, InteriorStore, RecordSharpenings, WholeSystem, WholeSystemFlow, WholeSystemRuns | 5 |
| WholeSystemFlow | instrument | CoupledMemory, InteriorStore, RecordSharpenings, WholeSystem, WholeSystemRuns | 5 |
| WholeSystemRuns | instrument | CoupledMemory, InteriorStore, RecordSharpenings, WholeSystem | 5 |
