# Forced or chosen: every join in `core/ObeliskV6/Bridges/` (11 December)

Audit of all 136 join modules on main (including `BoundaryCharacters`). Read-only; four
parallel auditors with one rule. Theorem names were checked with grep.

- **Forced:** a theorem derives the identification, or the module adds no identification of its own.
- **Forced up to symmetry:** a theorem shows every admissible choice is equivalent under a named symmetry.
- **Chosen:** a stated choice that no theorem fixes.
- **Chosen, derivable:** as chosen, but a uniqueness or equivalence statement looks provable from
  what is already in the repo.

## Tally

| | Count |
|---|---|
| Forced | 60 |
| Forced up to symmetry | 15 |
| Chosen, derivable | 34 |
| Chosen | 27 |
| **Total** | **136** |

So 75 joins (55%) are forced now. With the 34 derivable ones proved, that would be 109 (80%),
leaving 27 genuinely chosen.

## The spine: chosen identifications that many results rest on, in order of weight

1. **The nappe as a direct factor, `G = Q₈ × ⟨nappe⟩`** (`QuaternionDomainWall`, `QuaternionFourClass`,
   `BoundaryTwoCategory`). CHOSEN, not derivable as things stand. Only centrality is proved
   (`nappe_central`). The alternative is to take the nappe to be the central `−1` of `Q₈`, which also
   acts as the scalar `−1`. Given `G`, the twist `ω` is forced (`forced_twist`, `only_blind`,
   under cited Künneth). The whole 3+1D boundary group rests on this choice.
2. **The Galois dictionary, `x ↔ [t]`, `y ↔ [2]` (or `[−1]`)** (`SymmetryDictionary`,
   `BoundaryTwoCategory`, `DictionaryAnyField`, `QuaternionFieldAnomaly`). CHOSEN, DERIVABLE.
   `SymmetryDictionary` argues it in prose but states no theorem. The derivable statement: any
   homomorphism `G → Gal(k(√t, √2)/k)` in which the exchange acts as the nontrivial automorphism of
   the port field (`OneForm.isotropic_iff`) and conjugation flips `i` (`SquareClass.J_port_iff`) is
   the dictionary. Separately, `β` does not depend on the dictionary: the swap `i ↔ j` carries
   `x ∪ x ∪ y` to a cohomologous class (`sym_pairing`).
3. **The squared-modulus shadow `|V|²`** (`FlowShadow`, `DefectShadow`, `DefectShadowAll`,
   `FusionShadow`; inherited by `ReadingDivides`, `ReadingShadow`, `ShadowLemma`,
   `SharedPortShadow`, `UnitaryShadow`). CHOSEN, DERIVABLE for the indivisibility results: they hold
   for every shadow `f(|·|)` with `f(0) = 0` and `f > 0` elsewhere. The exact thresholds in
   `rot_divides_iff` and the kernel of `repS3_shadow_kernel` do depend on squaring.
4. **The meridian grid and the `ℤ/n ⊕ ℤ/n` labelling** (`Meridian`, `Exchange`, `CellKernel`).
   CHOSEN. The invariants give order only, not a group law. The theorems hold for every choice of
   levels; the group law on the labels is the free choice.
5. **Port transport, `μ = 1` per link** (`PortTransport`, 7 importers). CHOSEN, DERIVABLE in part:
   `triangle_sq` (`H² = −1`) holds for every `μ`, but the square curvature depends on `μ`.
6. **Sandwich-internal choices:** `OmegaExtension` (the extension `c̄` over the swap is not unique),
   `SwapTwist` (identification with Décoppet–Yu's `ξ_s` is a reading), `WilsonLift` (`b` rather than
   `a` acts as `e ↔ m`; 4 importers), `TwoCategoryDatum` (Klein rather than `D₄`; zero homotopy).
7. **Cone-side choices:** `ConeSign` (which of the two extensions), `ConeField` (links as congruences:
   derivable, since determinant-preserving maps of Hermitian forms are `s · gQg†`, possibly
   transposed), `DualityResponse` (the action on the doublet and the `XZ = S` reading).

## Defect found

**`Games/CHSH.optimum_anticommute` is vacuously true.** Its hypothesis is `S² = 8` with unit vectors
over `ℚ`. There `S` is rational, so the hypothesis never holds, and the theorem proves nothing.
Fix: state it over `ℤ[√2]`, or with Bob's vectors unnormalised (`|v|² = 2`), where value `8` forces
`v₀·v₁ = 0` and `u₀·u₁ = 0`. `CycleGame` and `GHZ` cite it.

## Stale header

`FormBoundary` still calls forcing the chart "an open target (T7)"; `ChartForced.chart_forced` has
closed it.

## Per-module verdicts

**Forced (60):** AbelianStokes, CausalCommutator, CutHolonomy, CycleHolonomy, ExcitationJoin,
FoldCone, FusionRings, HilbertCross, IsingExchange, KleinBackgrounds, KummerAnomaly,
LadderBoundaries, LadderFive, LadderSurface, Majority, ManyCells, ModularCover, NullVacuum, OneForm,
PermanentBridge, PlanarCode, PortStabiliser, QuaternionClass, QuaternionPartitionFunction,
QuaternionSandwich, QuaternionShaThree, QuaternionStateSpace, ReadingDivides, ReadingShadow,
RelationalCoordinate, ShadowLemma, ShadowReturn, SharedPortShadow, SpinBoundary, StarConformal
(diagonal metrics only), SwapFusion, TriangleSense, TwistDefects, UnitaryShadow, WindingReversal,
Games/{Commutator, Composition, CrossRatio, CycleGame, GHZ, LagrangianSquare, SharedParity,
ThreeCellBoundaries, ThreeStrategy, TwoCells}, Information/{AreaLaw, FoldDefect, FoldedWall,
MemoryInvariant, MemoryLadder, OneBit, OneBitHarmonic, PortCost, SeedClifford, TestLadder}. Several "forced" rows inherit `|V|²`
(spine item 3).

**Forced up to symmetry (15):** BoundaryCharacters (GL₃(𝔽₂)), ChartForced, DualityOrientation,
EnergyOrientation, FormBoundary, HermitianBoundary, HermitianStrata, KramersWannierSeams (global
flip), LiftVariation, LorentzCone, Meridian (levels; the grid itself is chosen), RefinementTable,
SpinFactor, WindingCondensate (e ↔ m), Games/MagicSquare.

**Chosen, derivable (34):** BoundaryTwoCategory, ClassicalCrossing, ConeField, CrossedJunction,
DefectShadow, DefectShadowAll, DictionaryAnyField, FlowShadow, FourStates, FusionShadow,
GaugedMirror, HubThreshold, JunctionPair, MirrorFusion, MirrorTwoCategory, NullEnergy,
OneFormSandwich, PortTransport, QuaternionFieldAnomaly, SelfDualHolonomy, SignedCycleHolonomy,
SignedWords, SpinorTwoForms, SwapExtension, SymmetryDictionary, ToricAction, ToricDatum, TwistIsing,
Games/{CHSH, ComplexPorts, TwoPortGluing}, Information/{EntropicOrder, SharedSeed, VacuumWords}.
Most are a finite `decide` check (labellings unique up to the swap `e ↔ m` or `X ↔ Z`).

**Chosen (27):** BranchCharacters (the Gysin values), CellKernel, ConeSign, DualityResponse,
Exchange, Ladder, LocalTomography (the composite rule), LosslessHolonomy, MirrorExtension,
OmegaExtension, PairingGram, QuaternionBoundaries, QuaternionDomainWall, QuaternionFourClass,
QuaternionSETBoundaries, SeamClasses, SharedPortMemory, SwapShadow, SwapTwist, TwoCategory,
TwoCategoryDatum, WilsonLift, Games/{ResponseGame, SquareCocycle}, Information/{ChiSquare,
CrossRatioOdds, ResponseScale}.

## Certainty (second pass, 11 December)

- **Kernel-certain:** `optimum_anticommute` is vacuous. `CHSH-vacuous-proof.lean` (next to this
  file) proves `optimum_anticommute_vacuous`: its hypothesis has no solution, because no rational
  squares to 8. Axioms: `propext`, `Classical.choice`, `Quot.sound`.
- **Certain from the source text:** `QuaternionDomainWall` (line 13) and `QuaternionFourClass`
  (line 15) each call `G = Q₈ × ⟨nappe⟩` "the stated choice"; only `nappe_central` is proved.
  `SymmetryDictionary` has no theorem stating `x ↔ [t]`, `y ↔ [2]` (its theorems are `tt_iff_tm1`,
  `hamilton_iff`, `ordered_no_hamilton`, `rat_no_hamilton`, `rat_two_ne_minus_one`, `f11_*`).
- **Chosen rows whose header states the choice (21 of 27):** BranchCharacters, CellKernel,
  ConeSign, DualityResponse, Exchange, LocalTomography, LosslessHolonomy, MirrorExtension,
  PairingGram, QuaternionBoundaries, QuaternionDomainWall, QuaternionFourClass,
  QuaternionSETBoundaries, SeamClasses, SharedPortMemory, SwapShadow, SwapTwist, TwoCategory,
  TwoCategoryDatum, WilsonLift, Games/ResponseGame.
- **Chosen rows that are the auditor's inference only (5):** Ladder, OmegaExtension,
  Information/CrossRatioOdds, Information/ResponseScale, Games/SquareCocycle.
- **Disputed (1):** Information/ChiSquare. Its header says "It is not a chosen probe"; the auditor
  says the uniform reference law is the choice (`weighted_margins_break`).
- **Not certain:** the forced verdicts and the 34 "derivable" claims. Only proofs would make those certain.

## Later the same night

- **CHSH:** landed on main as `Bridges.Games.CHSHDefect` (d4de18c), with `optimum_hyp_empty` and a
  non-empty equality case (`derivation_attains`).
- **The operational reconstruction (T5)** is on branch `operational-reconstruction` (03d0829): eight
  modules from the ChatGPT REP-001 session plus `OperationalWitness`, which shows the segment
  `[−1, 1]` with response `(1 + px)/2` satisfies every axiom of `AffineReciprocalModel`. Each module
  builds against main, the guards pass, and the axioms are the standard three. This makes the quadratic
  law forced by the operational axioms, which are now known to be consistent.
- **The Cursor agent's hypothesis pass (PR #12) missed a known vacuous theorem.** It reported
  0 impossible out of 7720 on a branch that still contained `CHSH.optimum_anticommute`, whose hypothesis
  is kernel-proved empty. Its 6223 undecided theorems are not cleared.
- **The Cursor agent's `NappeChoice` (PR #12) does not settle the nappe.** It proves the nappe acts as
  `−1` on the forms, so it is not the spin `−1`, which acts trivially, and that the two readings pair
  differently (`−3/2` against `0`). It compares only those two readings. The linear group
  `⟨F, c, nappe⟩ ≅ (ℤ/2)³` has other lifts containing `Q₈` over `⟨F, c⟩`. In one the nappe lifts to an
  element of order 4 squaring to `−1`, the central product `Q₈ ∘ ℤ/4`. In another its lift
  anticommutes with a generator. Excluding those is the open step.
