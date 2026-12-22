# MASTER COLD-VERIFIED AUDIT LEDGER (2026-12-19)

> **Strict Verification Standard:** Zero trust of static `0 sorry` scans. Every `COLD-VERIFIED PASS` below was compiled cold with `lean -j1 -M 8192 -DwarningAsError=true` on `leanprover/lean4:v4.36.0` (or fresh matching `.olean` with `mtime >= src`) and checked via `#print axioms` / `Lean.collectAxioms` requiring axioms `⊆ {propext, Classical.choice, Quot.sound}` with zero `sorryAx`.

## Executive Scorecard

| Metric | Count | Details |
|---|---:|---|
| **Full-Scale Pass Targets Discovered** | **185** | Deduplicated by SHA-256 to **151** unique `.lean` files |
| **Full-Scale `COLD-VERIFIED PASS`** | **116 / 151** | **5,344 verified theorems** strictly on standard axioms (`propext`, `Classical.choice`, `Quot.sound`) |
| **Prior Wave 2–4 Cycles 2–7 `COLD-VERIFIED PASS`** | **13 / 14** | **+354 verified theorems** (only `UnifiedComplexityDuality.lean` OOM `137`) |
| **Combined Machine-Wide Verified Theorems** | **5,698** | Across **129 COLD-VERIFIED PASS** `.lean` files |
| **Non-Pass Breakdown (`FAIL_COMPILE`)** | **35** | `MISSING_UPSTREAM_DEP`: 25, `REAL_TACTIC_OR_KERNEL_FAIL`: 2, `LEAN_OOM`: 2, `TIMEOUT`: 2, `KW_SYMLINK/WARN`: 4 |
| **Python / Exact-Integer Audits** | **5 / 5 PASS** | `verify_v8_disposition.py`, `verify_r98_exact_integer_sos.py`, `pnp-cycle8`, `pnp-cycle9`, `pnp-cycle10` |
| **Local Paper Packages (`local-paper-packages-2026-12-19`)** | **9 / 9 OK** | `shasum -a 256 -c SHA256SUMS` exit `0` (`paper-01`..`paper-09`) |
| **Online Publishing Audit** | **0 published** | All `findings.json` / `em_findings.json` files `<= 66` bytes (`{"results":[]}`); zero upload processes |

---

## Bucket A — COLD-VERIFIED PASS

### 1. Emergent Mind & Open-Probs (`open-probs/*` + `em-p1..p13`) (86 files, 4,844 theorems)

| Suite | Module | Lines | Thms | Axioms | Vacuity | SHA256-12 |
|---|---|---:|---:|---|---:|---|
| `em-p1-24cell-contextuality` | `Probe` | 595 | 51 | `Classical.choice, Quot.sound, propext` | 0 | `892c6992be0f` |
| `em-p12-p13-css-kms` | `CSSPermGroups` | 5420 | 156 | `Classical.choice, Quot.sound, propext` | 3 | `f01458c81cd4` |
| `em-p12-p13-css-kms` | `CSSPermGroups_base` | 3064 | 132 | `Classical.choice, Quot.sound, propext` | 3 | `a426507e3470` |
| `em-p12-p13-css-kms` | `KMSRegularity` | 1016 | 142 | `Classical.choice, Quot.sound, propext` | 0 | `b48d8aecf7b2` |
| `em-p13-kms-local` | `P13_KMSRegularity` | 355 | 14 | `Quot.sound, propext` | 0 | `dc33ddc8624f` |
| `em-p3-fermionic-multi-entropy` | `GeneralBTraceOstrowski` | 444 | 4 | `Classical.choice, Quot.sound, propext` | 0 | `e7d4a6ade6dd` |
| `em-p4-pauli-quadrics` | `ObeliskProbe` | 999 | 68 | `Classical.choice, Quot.sound, propext` | 0 | `1fcd994c1117` |
| `em-p4-pauli-quadrics` | `PauliQuadricBounds` | 8845 | 150 | `Classical.choice, Quot.sound, propext` | 5 | `b2d7d96834a7` |
| `em-p5-fermionic-mre-bound` | `ExactFiniteNOptima` | 7603 | 216 | `Classical.choice, Quot.sound, propext` | 0 | `093813d238c1` |
| `em-p5-fermionic-mre-bound` | `FermionicMRETightness` | 10845 | 406 | `Classical.choice, Quot.sound, propext` | 7 | `0e81c2bb0c8b` |
| `em-p5-fermionic-mre-bound` | `ObeliskBreakthrough` | 474 | 18 | `Classical.choice, Quot.sound, propext` | 0 | `ede1272ac192` |
| `em-p5-fermionic-mre-bound` | `ObeliskProbe` | 565 | 23 | `Classical.choice, Quot.sound, propext` | 0 | `545dddf15d24` |
| `em-p7-sibson-chain-rule` | `Probe` | 1754 | 52 | `Classical.choice, Quot.sound, propext` | 0 | `ec03fd677503` |
| `em-p7-sibson-chain-rule` | `SibsonAdaptiveCascade` | 1352 | 18 | `Classical.choice, Quot.sound, propext` | 0 | `919c19b023a8` |
| `em-p7-sibson-chain-rule` | `SibsonCapacityPosterior` | 1522 | 19 | `Classical.choice, Quot.sound, propext` | 1 | `d0afcda6f9f4` |
| `em-p7-sibson-chain-rule` | `SibsonChainRule` | 3995 | 81 | `Classical.choice, Quot.sound, propext` | 0 | `ea33e9f1b8ef` |
| `em-p7-sibson-chain-rule` | `SibsonMatrixLoewner` | 435 | 6 | `Classical.choice, Quot.sound, propext` | 0 | `cc112792cf4a` |
| `em-p7-sibson-chain-rule` | `SibsonMixedOrder` | 4395 | 82 | `Classical.choice, Quot.sound, propext` | 0 | `a108547c25d7` |
| `em-p7-sibson-chain-rule` | `SibsonNonSibsonComparison` | 2313 | 19 | `Classical.choice, Quot.sound, propext` | 0 | `be9257bd8132` |
| `em-p7-sibson-chain-rule` | `SibsonPhaseDiagram` | 2765 | 51 | `Classical.choice, Quot.sound, propext` | 0 | `2faae4cf90e6` |
| `em-p9-p11-bell-udp-selftest` | `P10_UdpUdaObstruction` | 782 | 26 | `Classical.choice, Quot.sound, propext` | 1 | `92b2d2962ee9` |
| `em-p9-p11-bell-udp-selftest` | `P11_FourInvolutions` | 2096 | 45 | `Classical.choice, Quot.sound, propext` | 1 | `d73361550935` |
| `em-p9-p11-bell-udp-selftest` | `P9_QuadraticBellRigidity` | 770 | 21 | `Classical.choice, Quot.sound, propext` | 3 | `95754ec55a7f` |
| `em-p9-p11-bell-udp-selftest` | `Probe` | 500 | 25 | `Classical.choice, Quot.sound, propext` | 0 | `4cd0445134f6` |
| `em-p9-p11-bell-udp-selftest` | `QMinusSOS` | 461 | 16 | `Classical.choice, Quot.sound, propext` | 0 | `3beb0240ec01` |
| `open-probs/24-cell-contextuality-threshold-and-measurement-contextuality` | `TwentyFourCellContextuality` | 6254 | 41 | `Classical.choice, Quot.sound, propext` | 5 | `e219f358d174` |
| `open-probs/character-weighted-projector-identity-under-twisted-gauging` | `Probe` | 1882 | 79 | `Classical.choice, Quot.sound, propext` | 1 | `b0bfc0854b61` |
| `open-probs/character-weighted-projector-identity-under-twisted-gauging` | `Stage4DiscreteTorsion` | 1854 | 100 | `Classical.choice, Quot.sound, propext` | 1 | `3fa15facabee` |
| `open-probs/character-weighted-projector-identity-under-twisted-gauging` | `TwistedGaugingExtensions` | 2356 | 122 | `Classical.choice, Quot.sound, propext` | 1 | `d2d19f449b3b` |
| `open-probs/character-weighted-projector-identity-under-twisted-gauging` | `TwistedGaugingIdentity` | 1848 | 102 | `Classical.choice, Quot.sound, propext` | 1 | `ed6f28e07ecc` |
| `open-probs/closed-form-image-ind-dhr-g-dualities` | `IndDhrImage` | 2982 | 155 | `Classical.choice, Quot.sound, propext` | 2 | `4be0c5f52b50` |
| `open-probs/conceptual-proof-dual-polar-space-structure` | `Probe` | 7702 | 205 | `Classical.choice, Quot.sound, propext` | 3 | `e07fb8e44e4c` |
| `open-probs/determine-residual-paulis-c4-helix-clifford-operations` | `Probe` | 4031 | 108 | `Classical.choice, Quot.sound, propext` | 3 | `0692834038f2` |
| `open-probs/equality-probabilistic-variational-representation-finite-alpha` | `Probe` | 10688 | 180 | `Classical.choice, Quot.sound, propext` | 4 | `5294c0b61444` |
| `open-probs/equality-resolvability-rate-and-quantum-capacity` | `Probe` | 534 | 8 | `Classical.choice, Quot.sound, propext` | 0 | `50f91636f414` |
| `open-probs/equality-resolvability-rate-and-quantum-capacity` | `ResolvabilityVsCapacity` | 5406 | 181 | `Classical.choice, Quot.sound, propext` | 0 | `776b09e8a418` |
| `open-probs/equivalence-of-zested-pointed-category-at-g-crossed-level` | `ZestedGCrossed` | 2047 | 153 | `Classical.choice, Quot.sound, propext` | 0 | `9769cca09993` |
| `open-probs/equivalence-of-zested-pointed-category-at-g-crossed-level` | `ZestedGCrossedExtensions` | 3227 | 232 | `Classical.choice, Quot.sound, propext` | 0 | `c9f1a3d1506f` |
| `open-probs/equivalence-of-zested-pointed-category-at-g-crossed-level` | `ZestedGCrossedFrontier` | 1710 | 214 | `Classical.choice, Quot.sound, propext` | 3 | `f81af73eb310` |
| `open-probs/equivalence-of-zested-pointed-category-at-g-crossed-level` | `ZestedGCrossedPeak` | 1703 | 167 | `Classical.choice, Quot.sound, propext` | 2 | `2aa80f687833` |
| `open-probs/existence-and-constraints-of-additional-phantom-codes` | `FlagDescent` | 82 | 2 | `Classical.choice, Quot.sound, propext` | 0 | `d496b75d3558` |
| `open-probs/existence-and-constraints-of-additional-phantom-codes` | `IntervalLift` | 555 | 41 | `Classical.choice, Quot.sound, propext` | 0 | `0bd7655622e7` |
| `open-probs/existence-and-constraints-of-additional-phantom-codes` | `MinimumColumns` | 74 | 1 | `Classical.choice, Quot.sound, propext` | 0 | `a4ecd90991f2` |
| `open-probs/existence-and-constraints-of-additional-phantom-codes` | `PhantomCodes` | 732 | 15 | `Classical.choice, Quot.sound, propext` | 1 | `9b29abd6f81c` |
| `open-probs/existence-and-constraints-of-additional-phantom-codes` | `RankCoverage` | 367 | 20 | `Classical.choice, Quot.sound, propext` | 0 | `1fa7d9435caf` |
| `open-probs/existence-and-constraints-of-additional-phantom-codes` | `WeightFour` | 316 | 8 | `Classical.choice, Quot.sound, propext` | 0 | `699bbe1a77b1` |
| `open-probs/existence-and-constraints-of-additional-phantom-codes` | `Witness15` | 83 | 5 | `propext` | 0 | `248ee1b18ceb` |
| `open-probs/fermionic-gaussian-genuine-multi-entropy-n2-vanishing` | `GeneralBounds` | 1015 | 6 | `Classical.choice, Quot.sound, propext` | 0 | `8270a62336d7` |
| `open-probs/fermionic-gaussian-genuine-multi-entropy-n2-vanishing` | `GeneralDimensionReduction` | 532 | 0 | `(0-thm def module)` | 0 | `1df10ddc56cb` |
| `open-probs/fermionic-gaussian-genuine-multi-entropy-n2-vanishing` | `MaximallyMixedNonneg` | 310 | 4 | `Classical.choice, Quot.sound, propext` | 0 | `e7642dbde51f` |
| `open-probs/fermionic-gaussian-genuine-multi-entropy-n2-vanishing` | `MinOneReduction` | 357 | 3 | `Classical.choice, Quot.sound, propext` | 0 | `715f2f8b851f` |
| `open-probs/fermionic-gaussian-genuine-multi-entropy-n2-vanishing` | `NonGaussianWitness` | 157 | 3 | `Classical.choice, Quot.sound, propext` | 0 | `81734d532685` |
| `open-probs/fermionic-gaussian-genuine-multi-entropy-n2-vanishing` | `ObeliskFibreObstructions` | 269 | 4 | `Classical.choice, Quot.sound, propext` | 0 | `cc7d131cb554` |
| `open-probs/fermionic-gaussian-genuine-multi-entropy-n2-vanishing` | `Probe` | 1330 | 38 | `Classical.choice, Quot.sound, propext` | 0 | `289ee80f9e6d` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `BareFusion` | 65 | 3 | `Classical.choice, Quot.sound, propext` | 0 | `cf97a3391ea2` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `BoundaryMultiplicity` | 58 | 1 | `Classical.choice, Quot.sound, propext` | 0 | `61345b1df3a4` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `CoeffTest` | 16 | 1 | `Classical.choice, Quot.sound, propext` | 0 | `2c38f73ce3ea` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `History` | 62 | 6 | `Classical.choice, Quot.sound, propext` | 0 | `8074c2c9dce8` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `KramersWannierGauging` | 517 | 26 | `Classical.choice, Quot.sound, propext` | 2 | `6bda1b3e4488` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `Matching` | 371 | 18 | `Classical.choice, Quot.sound, propext` | 0 | `f3cf8eb66785` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `MobileOrigin` | 58 | 5 | `Classical.choice, Quot.sound, propext` | 0 | `c29d1a4e03da` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `MomentumZeroAlgebra` | 18 | 1 | `Classical.choice, Quot.sound, propext` | 0 | `371d2fab085b` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `PatchBound` | 56 | 2 | `Classical.choice, Quot.sound, propext` | 0 | `e9a79689f06d` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `Planar` | 421 | 33 | `Classical.choice, Quot.sound, propext` | 0 | `be4fb4c1f4fd` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `Probe` | 126 | 13 | `Classical.choice, Quot.sound, propext` | 0 | `4ec50ce05a29` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `Reciprocal` | 78 | 6 | `Classical.choice, Quot.sound, propext` | 0 | `6fd55768060b` |
| `open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model` | `Transport` | 186 | 4 | `Classical.choice, Quot.sound, propext` | 0 | `8940776ff562` |
| `open-probs/general-sandwiched-renyi-marginal-bound` | `ClassicalAffinity` | 366 | 5 | `Classical.choice, Quot.sound, propext` | 0 | `31d7441452eb` |
| `open-probs/general-sandwiched-renyi-marginal-bound` | `ColumnBoundStrictness` | 100 | 1 | `Classical.choice, Quot.sound, propext` | 0 | `36f2b752068f` |
| `open-probs/general-sandwiched-renyi-marginal-bound` | `ColumnEquality` | 147 | 3 | `Classical.choice, Quot.sound, propext` | 0 | `6f23e3cc0a8f` |
| `open-probs/general-sandwiched-renyi-marginal-bound` | `ColumnInequality` | 189 | 5 | `Classical.choice, Quot.sound, propext` | 0 | `5ad8a483fb54` |
| `open-probs/general-sandwiched-renyi-marginal-bound` | `MarginalNormalization` | 132 | 10 | `Classical.choice, Quot.sound, propext` | 0 | `003375d7bc71` |
| `open-probs/general-sandwiched-renyi-marginal-bound` | `PureTwo` | 63 | 4 | `Classical.choice, Quot.sound, propext` | 0 | `d3d51f399717` |
| `open-probs/general-sandwiched-renyi-marginal-bound` | `SandwichedRenyiMarginal` | 286 | 8 | `Classical.choice, Quot.sound, propext` | 0 | `146df6802415` |
| `open-probs/general-sandwiched-renyi-marginal-bound` | `SpectralHull` | 208 | 9 | `Classical.choice, Quot.sound, propext` | 0 | `849bcc8e2ba1` |
| `open-probs/general-sandwiched-renyi-marginal-bound` | `SplitWitness` | 52 | 3 | `Classical.choice, Quot.sound, propext` | 0 | `3446e0f9a88a` |
| `open-probs/general-sandwiched-renyi-marginal-bound` | `TwoCopyWitness` | 82 | 5 | `Classical.choice, Quot.sound, propext` | 0 | `2eca2d08b75c` |
| `open-probs/informationally-degradable-vs-degradable-equality` | `InfoDegradable` | 3913 | 127 | `Classical.choice, Quot.sound, propext` | 1 | `ca0220791c04` |
| `open-probs/quadratic-easy-coefficients-conjecture` | `GeneralECC` | 3142 | 63 | `Classical.choice, Quot.sound, propext` | 0 | `55b8d27c85a6` |
| `open-probs/quadratic-easy-coefficients-conjecture` | `ObeliskAttack` | 1842 | 39 | `Classical.choice, Quot.sound, propext` | 0 | `7795600054b1` |
| `open-probs/quadratic-easy-coefficients-conjecture` | `ObeliskPhase4` | 2606 | 43 | `Classical.choice, Quot.sound, propext` | 0 | `9088dfd359c0` |
| `open-probs/quadratic-easy-coefficients-conjecture` | `ObeliskPhase6` | 299 | 12 | `Classical.choice, Quot.sound, propext` | 0 | `18845afec2bf` |
| `open-probs/quadratic-easy-coefficients-conjecture` | `ObeliskPhase7` | 930 | 30 | `Classical.choice, Quot.sound, propext` | 0 | `1a8d2458497b` |
| `open-probs/quadratic-easy-coefficients-conjecture` | `Probe` | 1558 | 47 | `Classical.choice, Quot.sound, propext` | 0 | `c59a24172a7c` |
| `open-probs/quantum-ldpc-transversal-nonclifford-optimal-parameters-and-existence` | `QLDPCNonCliffordBounds` | 7605 | 117 | `Classical.choice, Quot.sound, propext` | 0 | `c9d903de085e` |
| `open-probs/subset-transversal-hadamard-on-phantom-codes-k-gt-2` | `SubsetTransversalHadamard` | 4556 | 156 | `Classical.choice, Quot.sound, propext` | 4 | `bcd15c3d43d9` |

### 2. P vs NP Cycles 8-10 (`pnp-cycle8..10`) (4 files, 28 theorems)

| Suite | Module | Lines | Thms | Axioms | Vacuity | SHA256-12 |
|---|---|---:|---:|---|---:|---|
| `pnp-cycle10` | `GlobalWalshTwoAdic` | 294 | 4 | `Classical.choice, Quot.sound, propext` | 0 | `01c06449c0cc` |
| `pnp-cycle8` | `Cycle8ExplicitDisperserAndChromaticLift` | 1739 | 15 | `Classical.choice, Quot.sound, propext` | 1 | `6feadff18803` |
| `pnp-cycle8` | `WiedemannTowerAndInversion` | 552 | 4 | `Classical.choice, Quot.sound, propext` | 0 | `8d329bf60b2d` |
| `pnp-cycle9` | `NonlinearIdealFibreQuotient` | 358 | 5 | `Classical.choice, Quot.sound, propext` | 0 | `59ee03cf4ebe` |

### 3. Breakthrough Lanes (`lane1..lane4`) (7 files, 131 theorems)

| Suite | Module | Lines | Thms | Axioms | Vacuity | SHA256-12 |
|---|---|---:|---:|---|---:|---|
| `lane1-area-law-and-hexagon-cohomology` | `HexagonCohomologyIff` | 390 | 15 | `Classical.choice, Quot.sound, propext` | 0 | `06a4ed3b5246` |
| `lane1-area-law-and-hexagon-cohomology` | `PauliAreaLawN_Closed` | 1083 | 27 | `Classical.choice, Quot.sound, propext` | 0 | `99eb867b1543` |
| `lane4-analytic-positivity-harper-and-repair-d7` | `ObeliskCanonProbeAndFrontierPush` | 699 | 17 | `Classical.choice, Quot.sound, propext` | 0 | `06caeed993a1` |
| `lane4-analytic-positivity-harper-and-repair-d7` | `ObeliskWave3SpinorAndHarper64` | 1137 | 16 | `Classical.choice, Quot.sound, propext` | 0 | `9872bb7fae53` |
| `lane4-analytic-positivity-harper-and-repair-d7` | `ObeliskWave4KerK8Harper128AndLampEquiv` | 1203 | 16 | `Classical.choice, Quot.sound, propext` | 1 | `2439c50e58ef` |
| `lane4-analytic-positivity-harper-and-repair-d7` | `PhaseOddPositivityAndPolygonCutoff` | 861 | 19 | `Classical.choice, Quot.sound, propext` | 0 | `14e9fa849f83` |
| `lane4-analytic-positivity-harper-and-repair-d7` | `RationalIntervalBoundsAndHarperCerts` | 972 | 21 | `Classical.choice, Quot.sound, propext` | 0 | `19c8cce3b0bc` |

### 4. V8/V9 Disposition Compendia (`Comp19..Comp20`) (2 files, 16 theorems)

| Suite | Module | Lines | Thms | Axioms | Vacuity | SHA256-12 |
|---|---|---:|---:|---|---:|---|
| `vigilant-disposition-v8` | `Comp19_PostV7Cycles6to7OpenProbs18AndReciprocalOrder` | 249 | 6 | `Classical.choice, Quot.sound, propext` | 0 | `1e89940d55bc` |
| `vigilant-disposition-v8` | `Comp20_PostV8HermesAndGeminiBreakthroughs` | 242 | 10 | `Classical.choice, Quot.sound, propext` | 0 | `68e53bb450bd` |

### 5. Standalone `obelisk-v7` Studies (`mutual-inscription`, `pair-motion`) (4 files, 77 theorems)

| Suite | Module | Lines | Thms | Axioms | Vacuity | SHA256-12 |
|---|---|---:|---:|---|---:|---|
| `obelisk-v7/mutual-inscription` | `Inscription` | 212 | 31 | `Classical.choice, Quot.sound, propext` | 0 | `d0ff9992714d` |
| `obelisk-v7/pair-motion` | `Flow` | 46 | 3 | `Classical.choice, Quot.sound, propext` | 0 | `1774fc4dcafa` |
| `obelisk-v7/pair-motion` | `Pair` | 253 | 35 | `Classical.choice, Quot.sound, propext` | 0 | `d12ecbd9c279` |
| `obelisk-v7/pair-motion` | `ThreeSplits` | 97 | 8 | `Classical.choice, Quot.sound, propext` | 0 | `c3e353679cef` |

### 6. ArkenOS Harvest (`qntm-oblsk/.arkenos/harvest`) (13 files, 248 theorems)

| Suite | Module | Lines | Thms | Axioms | Vacuity | SHA256-12 |
|---|---|---:|---:|---|---:|---|
| `arkenos-harvest/approval-automaton` | `Approval` | 165 | 11 | `Classical.choice, Quot.sound, propext` | 0 | `7879f09ccac6` |
| `arkenos-harvest/even-n-self-calibration` | `SelfCalEven` | 513 | 33 | `Classical.choice, Quot.sound, propext` | 0 | `b9f3c09628bb` |
| `arkenos-harvest/noisy-fiber-recovery` | `NoisyRecovery` | 485 | 41 | `Classical.choice, Quot.sound, propext` | 0 | `7f9da3822877` |
| `arkenos-harvest/noisy-fiber-recovery` | `NoisyTightness` | 169 | 2 | `Classical.choice, Quot.sound, propext` | 0 | `12bbf0aa8aa8` |
| `arkenos-harvest/pauli-area-law` | `PauliAreaLawN` | 627 | 45 | `Classical.choice, Quot.sound, propext` | 0 | `7202363824d5` |
| `arkenos-harvest/t06-hankel` | `T06Hankel` | 238 | 14 | `Classical.choice, Quot.sound, propext` | 0 | `57752ff0a872` |
| `arkenos-harvest/t06-hankel` | `T06Rank` | 102 | 3 | `Classical.choice, Quot.sound, propext` | 0 | `0585508183fe` |
| `arkenos-harvest/t08-polygon` | `T08Rational` | 66 | 8 | `Classical.choice, Quot.sound, propext` | 0 | `d2916c38d2d7` |
| `arkenos-harvest/t09-coset-index` | `T09` | 134 | 10 | `Classical.choice, Quot.sound, propext` | 0 | `4ee1cd6650da` |
| `arkenos-harvest/t110-port-witnessing` | `T110` | 288 | 16 | `Classical.choice, Quot.sound, propext` | 1 | `e98ac9490988` |
| `arkenos-harvest/t49-phase` | `CoupledTrace` | 322 | 7 | `Classical.choice, Quot.sound, propext` | 0 | `e880e2bf6319` |
| `arkenos-harvest/t49-phase` | `OddSector` | 356 | 49 | `Classical.choice, Quot.sound, propext` | 0 | `5922ca25969d` |
| `arkenos-harvest/t60-chromatic-cuts` | `T60` | 116 | 9 | `Classical.choice, Quot.sound, propext` | 0 | `09339467afc5` |

### Prior Wave 2–4 Cross-Referenced Suites (`pnp-cycle2..cycle7` — 13 PASS, 1 OOM)

- **Cycle 2 (`completeness-pnp-cycle2`)**: `FeedbackRankFibre`, `MultiCutReuse`, `Top3AndSQS`, `Orbit9222Walsh`, `HC4Cycle2`, `QuadraticReuseAndBargZemor` (**6/7 PASS**; `UnifiedComplexityDuality.lean` OOM `EXIT 137`).
- **Cycles 3–5**: `QueryMixingDepth.lean` (**PASS**), `ForceClosureMultiCut.lean` (**PASS**), `ObeliskNativeAlgorithms.lean` (**PASS**).
- **Cycles 6–7**: `SharedLiftDimensionAndReuse.lean`, `GovernorMod8AndCollisionReuse.lean`, `ObeliskBreakthroughs.lean`, `StandaloneComplexityBridge.lean` (**4/4 PASS, 43 thms**).

---

## Bucket B — REAL FAILURES, TIMEOUTS & DEFECTS

### B1. Genuine Lean Tactic, Kernel, OOM & Timeout Failures (6 active research files + 1 prior)

| Suite / File | Lines | Class | Exact Observed Error |
|---|---:|---|---|
| `em-p2-c4-helix-paulis/CarbonHelixProbe.lean` | 4539 | `TIMEOUT_600` (TIMEOUT_600) | `Exceeded 600s` |
| `em-p7-sibson-chain-rule/SibsonMeasureGaussian.lean` | 1866 | `REAL_TACTIC_OR_KERNEL_FAIL` (FAIL_1) | `/Users/will/Developer/obelisk-v6-wt/em-p7-sibson-chain-rule/SibsonMeasureGaussian.lean:1104:15: error: `simp` made no progress / /Users/will/Developer/obelisk-v6-wt/em-p7-sibson-ch` |
| `lane4-analytic-positivity-harper-and-repair-d7/ObeliskWave5Golay24Harper256AndRank17.lean` | 816 | `LEAN_OOM_MEMORY_EXCEPTION` (FAIL_-6) | `libc++abi: terminating due to uncaught exception of type lean::memory_exception: excessive memory consumption detected at 'interpreter' (potential solution: increase memory consump` |
| `open-probs-filed/P02-c4-helix-paulis-ext/CarbonHelixProbe.lean` | 9629 | `TIMEOUT` (TIMEOUT) | `Exceeded 480s` |
| `open-probs/existence-of-more-sporadic-sics/SporadicSICs.lean` | 4149 | `REAL_TACTIC_OR_KERNEL_FAIL` (FAIL_1) | `/Users/will/open-probs/existence-of-more-sporadic-sics/SporadicSICs.lean:2600:4: error: Tactic `simp` failed with a nested error: / maximum recursion depth has been reached / use `` |
| `open-probs/quadratic-easy-coefficients-conjecture/ObeliskPhase5.lean` | 4340 | `LEAN_OOM_MEMORY_EXCEPTION` (FAIL_-6) | `libc++abi: terminating due to uncaught exception of type lean::memory_exception: excessive memory consumption detected at 'interpreter' (potential solution: increase memory consump` |
| `completeness-pnp-cycle2/UnifiedComplexityDuality.lean` | 2414 | `OOM_137` | Exceeded `-M 8192` in Wave 2 |

### B2. Known Non-Lean / Prose Defect Verified
- `open-probs/closed-form-image-ind-dhr-g-dualities/IndDhrImage.lean` itself **COLD-VERIFIED PASS** (`2982L`, `155` thms), while `POST.md:66-71` (earlier revision note) had a known $g^2 h$ vs $gh$ reverse-inclusion dimension mismatch (`4 != 2` at $g=2,h=1$).

### B3. Missing Upstream `codex-grand-synthesis` Dependencies (25 files in `lane1..lane3`)
- `lane1-area-law-and-hexagon-cohomology` (`7` files: `Lane1_MonoidalAreaLawSpine`..`Lane1_Rung5` + `Probe`) failed in `0.1–0.6s` with `unknown module prefix 'FutureRecord'` (from unbuilt `codex-grand-synthesis` root).
- `lane2-chromatic-cuts-and-universal-selfcal` (`4` files) & `lane3-dynamic-ports-noisy-synthesis-and-approval` (`14` files) failed in `0.1–1.4s` with `unknown module prefix 'CutRecovery'` / `'FutureRecord'`.
- Note: `lane1/{HexagonCohomologyIff, PauliAreaLawN_Closed}`, `lane4/{ObeliskCanonProbeAndFrontierPush, ObeliskWave3SpinorAndHarper64, ObeliskWave4KerK8Harper128AndLampEquiv, PhaseOddPositivityAndPolygonCutoff, RationalIntervalBoundsAndHarperCerts}`, and `pnp-cycle8/{Cycle8ExplicitDisperserAndChromaticLift, WiedemannTowerAndInversion}` **ALL COLD-VERIFIED PASS**.

### B4. Minor `open-probs/gauging-kramers-wannier` Symlink/Warning Artifacts (4 tiny files)
- Broken symlinks (`ENOENT`): `adjoint-sewing-no-go/AdjointSewing.lean`, `momentum-zero/MomentumZeroFullTest.lean`.
- `-DwarningAsError=true` on deprecated `Mathlib.Data.Real.Basic`: `momentum-zero/{Check.lean, MomentumZeroMatrix.lean}`.

---

## Bucket C — OPEN RESEARCH FRONTIER & NEXT HIGH-LEVERAGE MOVES

1. **Fix the 4 real Lean proof/memory breaks in Bucket B1**: `SporadicSICs.lean:2600` (`maxRecDepth`), `SibsonMeasureGaussian.lean:1104` (`simp` progress), `ObeliskPhase5.lean` & `ObeliskWave5Golay24Harper256AndRank17.lean` (split/opaque heavy `decide`/`eval` terms causing `lean::memory_exception`).
2. **Build `FutureRecord.olean` / `CutRecovery.olean` / `RepeatCap.olean` in `codex-grand-synthesis`** if full cold verification of `lane1` (`Rung1..Rung5`), `lane2`, and `lane3` Lean modules is desired.
3. **P vs NP Cycles 8–10**: All Python audits passed (`cycle8` 1.23s, `cycle9` 0.39s, `cycle10` 0.94s) and all 4 Cycle 8–10 Lean files (`Cycle8ExplicitDisperserAndChromaticLift`, `WiedemannTowerAndInversion`, `NonlinearIdealFibreQuotient`, `GlobalWalshTwoAdic`) **COLD-VERIFIED PASS** — next mathematical bottleneck remains pushing unconditional quadratic/cubic-reuse circuit lower bounds past the $O(n)$ / $3n - o(n)$ barrier.
