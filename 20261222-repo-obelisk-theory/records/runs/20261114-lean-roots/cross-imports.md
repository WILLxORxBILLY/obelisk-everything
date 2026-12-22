# Imports that cross groups (tracker #222)

Agent-written 2026-11-14. Direct imports only (`audit/audit.json`), one row each. An import into `history` means the mathematics is reused; the picture it was built for is not. Nothing here is refactored.

## Into core (4)

| importing module (group) | imports |
|---|---|
| ConeDynamics (history) | Geometry |
| Interior (history) | Residual |
| SlideLaw (history) | Core |
| SlideLaw (history) | StateLaw |

## Into instrument (12)

| importing module (group) | imports |
|---|---|
| AnyMedium (candidate) | RoundTheAxis |
| CheckRoundTrip (candidate) | WholeSystem |
| CheckStoreMemoryMedium (candidate) | CoupledMemory |
| ConeLitState (candidate) | RoundTheAxis |
| ConeWithStores (candidate) | WholeSystemRuns |
| MarginFacts (candidate) | CoupledMemory |
| MemoryDivide (candidate) | WholeSystemExistence |
| ProductReply (candidate) | CoupledMemory |
| ProductReply (candidate) | WholeSystem |
| RecordSharpenings (candidate) | CoupledMemory |
| ShapeNearSwitch (candidate) | RoundTheAxis |
| StoresRoundTheAxis (candidate) | RoundTheAxis |

## Into candidate (17)

| importing module (group) | imports |
|---|---|
| ArrowRate (core) | TheWall |
| ConeMirror (core) | CastGeometry |
| ConeMirror (core) | TheWall |
| CoupledMemory (instrument) | InteriorStore |
| CylinderModel (history) | DepartureMeasures |
| FoldCondition (core) | TheWall |
| GatedSlide (history) | CandidateLawFacts |
| ReplyCount (instrument) | AnyMedium |
| ReplyCount (instrument) | ConeWithStores |
| RoundTheAxis (instrument) | ArrivalProfile |
| RoundTheAxis (instrument) | ConeSwitch |
| RoundTheAxis (instrument) | SurfaceLoop |
| VersionCandidates (history) | StaleFactspace |
| WholeSystem (instrument) | InteriorStore |
| WholeSystem (instrument) | SurfaceBook |
| WholeSystem (instrument) | SurfaceLoop |
| WholeSystemRuns (instrument) | RecordSharpenings |

## Into history (10)

| importing module (group) | imports |
|---|---|
| CastGeometry (candidate) | WedgeLorentz |
| CheckWavesInsideCone (candidate) | MoveKinds |
| DepartureMeasures (candidate) | Expressionspace |
| FixedCells (candidate) | ContentLink |
| FixedCells (candidate) | FactSaturation |
| FixedCells (candidate) | InsideInfluence |
| PersuasionCoupling (candidate) | CylinderModel |
| RightAngleLaw (candidate) | Expressionspace |
| SignalNoise (candidate) | CylinderModel |
| StaleFactspace (candidate) | Cells |
