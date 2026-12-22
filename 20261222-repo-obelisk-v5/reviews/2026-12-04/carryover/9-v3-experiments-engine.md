# Audit: v3 `lab/` and `engine/` against v5

Path prefixes used below: **V3** = `/Users/will/Developer/obelisk-v3`, **V5** = `/Users/will/Developer/obelisk-v5`. I read working-tree files only and ran nothing. Ledger rows 53–72 and several engine files (`certified_finite_model.py`, most `verify_critical_*`) are other sessions' uncommitted work in V3; I read them as they stand.

## 1. What this body of work is, and how much v5 holds

- **Three layers.** The ledger of 52 v1/v2 suites is mostly real-data nulls plus a few exact fixtures. About 30 v3 lab folders split into geometry audits, proof certificates, mechanism diagnostics and sealed benchmarks. The engine is a large numerical implementation of one candidate dynamics (overlap Gram `G`, bridge `√G`, stiffness, apex boundary condition, constitutive memory) with exact stdlib reference geometry beside it.
- **What v5 already holds.** The primitive geometry is fully in Lean. v5 also has the four-cell profile energies from `native_cell_rival_geometry`, a two-cell `√G` port model, a shelved two-patch apex number, and a transport-law write/reset that is not v3's memory law.
- **What v5 lacks: three exact families.**
  - The Gram-blindness theorems: overlaps cannot see cone angle or cone versus volume-preserving cylinder.
  - Volume consequences of the primitives: the exponential scale law, the departure-tail volume, the pairing count.
  - Blind-subspace obstructions for the bridge law: sensor ranks, winding.
- **The one surviving positive geometry result is also missing.** Under its own gradient-energy budget the cone selects layout exponent 1 and the cylinder 0.
- **v5's cylinder host is weaker than v3's.** `MatchedCylinder` is a ring-weighted rectangle; v3's rival is the measure-preserving twin `(r, D) ↦ (R r/D, D³/3R²)`, which ties every overlap exactly.
- **Roughly two thirds of the engine by line count is tooling or application** (trainers, ontology, ZX compiler, viewer) and should stay behind.
- **The real-data benchmarks are honest FAIL/NULL results.** They are worth one obstruction line each, not replays.

## 2. Decision table

Codes: P primitives (Will's sign-off), L Lean core, A arena replay/certificate, C candidate law, O obstruction, R research-map lead, X leave.

| # | Item | Source path | Question asked | Rival | Result and firmness | In v5? | Code | Why it bears load, or not |
|---|---|---|---|---|---|---|---|---|
| 1 | Exact reference geometry | V3/engine/canon_geom/obelisk_canon/canon_model.py, scale_model.py, tests/test_swap.py | Do cells, setpoints, swap and volumes obey canon in exact fractions? | none | Exact (Fractions) | Yes, V5/Obelisk/Geometry.lean; missing `Φ∘T_c = T_c∘Φ`, `d + D + b = 1`, scale coordinate `s = −log(1−h)` | L | Small gaps only; the scale coordinate is what rows 2, 7 and 11 are stated in |
| 2 | Exponential sampling law | V3/engine/canon_geom/obelisk_canon/sampling_law.py; V3/theory/acquisition/sampling-exponential-law.md | Under uniform 3D volume, what law does `log(r/D)` follow outside, inside and after the mirror? | reflected exterior vs uniform interior | Exact closed form: Exp(1) outside, Exp(2) inside, KL `1 − log 2`, Bayes accuracy 5/8 | No | L | Zero-parameter consequence of primitive 2; puts a number on v5's "mirror copy changes L² norm" |
| 3 | Departure-tail volume, `d↔D` involution | V3/engine/checks_2031/check_order_capacity_and_sampling_volume.py, check_four_channel_symmetry.py | How much cell volume has departure ≥ z; which map swaps departure and depth? | none | Exact identities, quadrature-checked: `vol{d ≥ z} = (2π/3)(1−z)²(2+z)/2`; `h' = 2−r−h` swaps `d`, `D`; mirror Jacobian `−D/r` | No | L | Immediate consequences of the primitives, absent from the Wall |
| 4 | Pairing count from endpoint sets | V3/engine/checks_2031/check_order_capacity_and_sampling_volume.py (`test_ghost_pairing_combinatorics`) | How many cell sets share the same endpoint lists? | brute-force enumeration | Exact at k ≤ 6: count is `∏(nᵢ − i + 1)`; unique iff monotone spans are disjoint; untyped `(2k−1)!!` | No (v5 has one two-table witness) | L | Turns part 1 of the first open question from an example into a count |
| 5 | Measurement layer `L1`, gap, `D = L2(1−L3)` | V3/engine/canon_geom/obelisk_canon/measurement_model.py; V3/engine/coherent_bridge/l3_mpc.py; V3/lab/operable_dynamism_probe | Does the single readout behave on prepared states (rest, ground, moving, fragmented)? | fragmented vs contiguous footprint | Numerical on one 18-cell fixture: `D` = 0, 0, 0.19, 0.67, 0.04 | No | P | Nothing in v5 rests on it; it is v3 canon (R-046), so only Will can place it |
| 6 | Orientation design, half-circle cuts | V3/engine/canon_geom/obelisk_canon/orientation_design.py, synchronized_cuts.py | Which angular designs give rotation-invariant contrast? | orthogonal pair | Exact Fourier identity plus finite checks; antipodal-symmetric measures are blind | No | R | Same family as v5's half-turn obstruction; no open question needs it |
| 7 | Qubit chart and setpoint ledger | V3/engine/quantum/bridge.py; V3/engine/checks_2031/check_setpoint_ledger.py | Does a cell act as a binary symmetric relay with correlation `D/r`? | none | Exact algebra plus sampled checks: `4\|ρ₀₁\|² = r² − D²`; relays compose, log spans add | Lead only (V5/research-map.md) | C | A chart, not a law; the multiplicative `D/r` composition is the same quantity as row 2 |
| 8 | Bit fold, surface-code lift | V3/engine/canon_geom/obelisk_fold; V3/engine/quantum/surface_code.py | Can one bit be folded on boundary intervals; does it lift to a CSS code? | none | Exact GF(2) | No | X | Standard construction; nothing depends on the cone |
| 9 | Polar bridge `B = Q√G` | V3/engine/coherent_bridge/bridge.py | Does overlap dynamics pair interior and exterior exactly; does a snapshot fail to predict? | Markov-divisible process | Algebra Lean-checked in v3 Mathlib; two-cell collision exact | Partly (V5/arena/shared_setpoint uses it; `snapshot_cannot_predict`) | C | v5's two-cell replay rests on it without a declared law file |
| 10 | Reciprocal observer R1–R4, certified ranks | V3/engine/coherent_bridge/reciprocal.py; V3/lab/arb_sensor_rank_certificate | What can sensors at given cells never see, at any time or frequency? | float SVD with tolerance | Exact ℚ(√2) upper bound plus Arb lower bound: ranks 10, 10, 14, 16 on the 8-ring; general `G` hand-proved | No | A (upper bound rational-exact; lower bound interval only) | Any eigenvector of `G` vanishing on the sensors is invisible; the lemma is Lean-portable |
| 11 | Gram-blindness N1, N2, generalized Theorem 6 | V3/engine/coherent_bridge/roughness.py, density_pyramid.py; V3/theory/dynamics/native-cell-profiles.md | Can any overlap reading tell cone angle, or cone from cylinder? | 30°/60° cones, volume-preserving twin | Hand proof plus 1e-15 numerics; chart version Lean-checked in v3 (`gram_cone_eq_gram_chart`) | No | O (port the chart theorem as L) | Every overlap-only candidate is a guaranteed tie; needs the cell-profile choice only weakly (any profile carried along) |
| 12 | Density pyramid three-arm probe | V3/lab/density_pyramid_probe | Does the equal-area pyramid or partner-anchored profile give a Gram a cylinder cannot? | cylinder with fitted height map | NULL, numerical: one exponent `z ∝ D^1.2711` absorbs it to 3e-16; residual 3e-3 not a proven bound | No | O | Records two dead routes; shows `m ∝ D²` is the worst layout |
| 13 | Gradient-budget layout exponent | V3/lab/gradient_budget_probe; V3/lab/fem_energy_check | Under equal per-cell gradient energy, which layout does each geometry pick? | area-matched cylinder, same `G` | Numerical with independent FEM check (2.7e-6): cone picks α = 1, cylinder α = 0; worst cell 122 vs 5290; leading-order argument, not a theorem | No | A (float) | Only v3 result where the metric, not the measure, separates cone from cylinder; depends on cell profile and the equal-budget premise |
| 14 | Native cells on four hosts | V3/lab/native_cell_rival_geometry | Can the construction identify its generating geometry? | 30°, 60°, twin, `√G`-only | Controlled synthetic: own host wins 40/40; 30° is the nearest rival | Partly (V5/arena/profile_energy) | A (float) | v5 already has a stronger rival (one directional material coefficient) |
| 15 | Apex reference extension (R-038) | V3/engine/coherent_bridge/apex_reference.py, apex_engine.py, README_apex.md | How can A enter the interior operator? | Friedrichs condition (apex invisible) | Analytic from standard theory, numerically tested: deficiency (1,1), one parameter α, one negative mode, only the axisymmetric sector feels A | Shelved (V5/candidates/two-setpoint) | C | Only construction anywhere in which primitive 1 changes a reading |
| 16 | Certified finite model 96 → 62 | V3/engine/coherent_bridge/certified_finite_model.py; V3/lab/native_finite_model_certificate | How far can one apex-enabled configuration be reduced within a proved error budget? | 62 → 60 | Numerical certificate on one fixture; 60 aborts at 1.074e-3 > 1e-3 | No | X | Engineering bound on row 15's implementation |
| 17 | Constitutive memory, conditional write | V3/engine/coherent_bridge/constitutive_memory.py; V3/lab/conditional_relationship_write | Can a relation be written, held, returned and read? | independent wells; reset arm | Numerical; 337,496 reads sufficient by Arb on one fixture; uniform certificate not established | Lead (V5/research-map.md) | C | Depends on v5's open contact and "what fields store" choices |
| 18 | Noisy memory diagnostic | V3/engine/coherent_bridge/noisy_memory.py; V3/lab/noisy_memory_diagnostic | Does the memory survive noise; is stationary centering stable? | fixed-reference centering | MIXED; explicit 2×2 instability counterexample; write-but-not-erase case | No | R | Only matters if row 17 is carried |
| 19 | Winding invisible to Gram | V3/engine/coherent_bridge/topological_polarity.py | Can overlaps see angular handedness? | three maps with identical `G` | Exact algebra on a ring: winding 0, +1, −1 share one `G` | Lead | O | Angular analogue of row 11; complements v5's half-turn theorem |
| 20 | Mirror on interior-only modes | V3/engine/coherent_bridge/mode_mirror.py, test_typed_geometry_maps.py | Does the mirror act on a field stored only inside the cone? | amplitude, density and pullback maps | Exact: compression is zero; no parity sectors | Partly (cited, not ported) | O | Stops a one-sided model from claiming mirror symmetry |
| 21 | Difference-only readout cost | V3/engine/coherent_bridge/coactivity_overhead.py, probability_fold.py, verify_eta3_three_mode.py, verify_four_level_witness.py; V3/lab/coactivity_overhead_search, four_mode_gap, full_pair_estimator, port_likelihood_comparison | What does keeping only the sum/difference contrast cost against the best single port? | full pair; frozen best direction | Two-mode law `1 + η²` proved; exceeded with three modes above `η = 2√2` (search); exact Bernstein certificates at fixed sizes; critical case in progress | No | R | Speaks to v5's open readout choice (mean versus signed difference), but in an abstract Gaussian port model with no cone |
| 22 | Sign of a hidden coupling | V3/engine/coherent_bridge/temporal_fold.py; V3/lab/transfer_ratio_convergence | Which reading is odd in the coupling sign? | phase-0 reading | Exact: phase 0 is even, phase π/2 is odd, zero rotation is blind | No | R | Same shape as v5's "equal equilibrium, different dynamics" |
| 23 | Persistent constraint field | V3/engine/constraint_field; ledger rows 12–14 | Does an evidence-holding loop move a disjoint cell? | write-once loop; flat footprints | Exact Gaussian, 61/61: settles at (3/7, −1/7), variance drop 1/28, equals sequential Kalman; NULL 0/4 on umpire data | No | O | Loop is Kalman inference, so smooth Gaussian tasks tie |
| 24 | Low-rank complement acquisition | V3/engine/acquisition | How many scalar reads recover a rank-r complement? | dense reads | Exact theorem: `n + rn − r(r+1)/2` | No | X | No geometry in it |
| 25 | System wrapper, trainers, ontology, ZX, viewer | V3/engine/coherent_bridge/obelisk_system.py, gaussian_zx.py, quantum_ontology.py; V3/engine/learned_map; V3/engine/hilbert_viewer | tooling | n/a | n/a | No | X | Implementation and application code |
| 26 | Remaining 2031 checks | V3/engine/checks_2031 | Do the theory notes' finite examples hold? | n/a | Exact finite examples; six scripts no longer run in v3 | No | X | They follow their theory notes, which another reader covers |
| 27 | Intel sensor outage and port forecast | V3/lab/intel_sensor_outage, intel_port_forecast | Does the engine beat tuned baselines on real temperature data? | GP Kalman, kernel, per-mote Kalman | Sealed FAIL: `J` 1.485 vs 0.883; the forecast run was not a valid Obelisk run by its own audit | No | O | One line, so it is not repeated |
| 28 | Web of Science ontology runs | V3/lab/wos_quantum_ontology, wos_dpl_zx_stack | Does adaptive homodyne routing beat fixed and tree routing? | hard tree, fixed schedule, grep | Sealed PASS against its own baselines; grep has higher recall. *(5 December: v3's quantum-ontology protocol records a prose and docstring correction after the scored run, so the current seal does not hash the scored `run.py`. Grep's 87.3% hit@3 depends only on its ranking, not on how much text it serves, so the routed arm's token saving comes with lower recall, 64.3%; this is an inference from the ranking, not a separate run.)* | No | X | Application result, not mathematics |
| 29 | Pluto and Trends/Wiki | V3/lab/pluto_reference, pluto_blind_reading, trends_wiki_bridge, population_swings | Does prior state help read an unseen passage? | same reader without state | NULL: identical on all 30 labels | No | X | Engineering demonstration |
| 30 | Blocked or invalid | V3/lab/hysteretic_relation (scored since: see 30a), native_action_response, V3/lab/_invalid | n/a | n/a | Not scored | No | X | Nothing established |
| 30a | Hysteretic memory, held out *(corrected 5 December: row 30 read a stale local tree)* | V3/lab/hysteretic_relation at v3 `ee2f2aa` | Does the active memory law beat matched rivals on held-out write–return–probe episodes? | controlled Kalman, echo-state, refitted frozen Obelisk | Sealed FAIL (seal `be523e3` before results `1cd3e43`): beat frozen Obelisk 5/5, lost to Kalman and echo-state 5/5 | No | O | The only sealed matched-rival test of v3's memory law; see [research map](../../../research-map.md) |
| 31 | Flat-sector isometry ceiling | ledger rows 3, 28, 40 | Does one meridian give any cone advantage? | flat sector | Nulls; agrees with v5's exact flat tie | Yes (`FlatMeridian`) | X | Duplicate |
| 32 | Hand-tuned coordinate nulls | ledger rows 1, 4, 35, 38, 39, 41, 42 | Do hand-set cone coordinates beat baselines on real data? | regression, HAR, geographic model | NULL throughout | No | O | One line |
| 33 | Order-3 blind spot | ledger rows 16, 19, 20 | Can pairwise reads see a three-footprint relation? | 136 pairwise reads | Ledger reports a theorem: all identical on the kernel; fixtures not re-read by me | No | R | Order-3 analogue of v5's endpoint-totals kernel; needs v2 source checked |
| 34 | Mirror spin echo, relay contrasts | ledger rows 6, 7, 27, 37 | Does mirror reversal cancel dephasing; does a one-site relay penalize coherence? | dephased, single-hop | Ledger PASS 83.9% vs 3.5%; assertion at my level | No | R | Needs a phase law v5 has not chosen |
| 35 | Height-band capacity flip | ledger row 10 | Where does exterior/interior sampling capacity flip? | none | Exact: `h* = 1 − 1/√2` | No | R | One-line volume corollary |
| 36 | Configuration census | ledger rows 11, 34 | Does a scalar gap separate spatial structure? | scalar gap alone | Exhaustive 6,561 cases | No | X | Belongs with row 5 |
| 37 | Unverified Codex rows | ledger rows 43–52 | various | various | Unverified transcript figures | No | X | No fixtures |
| 38 | Humanize benchmark | V3/lab/_benchmarks/humanize | n/a | n/a | Fixture only | No | X | Tooling |

## 3. Carry first

1. **Gram-blindness (row 11) and the twin host.** Without it v5 can keep proposing overlap readings that tie by theorem, and its cylinder control stays weaker than v3's.
2. **Exponential sampling law (row 2).** Without it v5 has no exact statement of how 3D volume distributes scale, and the mirror's asymmetry stays qualitative.
3. **Gradient-budget exponent (row 13).** It is the only metric-based cone/cylinder separation, and it has never met v5's directional-material rival.
4. **Apex extension facts (row 15).** Without the deficiency and sector statements, v5 holds one two-patch number and no account of how A can act at all.
5. **Blind-eigenvector ranks (row 10).** Without it "which cells can never recover a preparation" is unanswerable for the bridge law v5 already uses.
6. **Pairing count (row 4).** Part 1 of the first open question stays a single example.
7. **Departure-tail volume and `d↔D` involution (row 3).** Exact primitive consequences missing from the Wall.
8. **Constraint field equals Kalman, plus the sealed benchmark failures (rows 23, 27, 32).** Unrecorded, the same real-data runs get repeated.
9. **Winding invisible to Gram (row 19).** v5 lists polarity as a lead without the exact negative statement.

## 4. Needs Will

- **A's realization.** Does the apex boundary parameter (R-038) stand as adopted in v5, or stay a shelved candidate?
- **Cell profile.** Is the peak rule (peaks at both setpoints, inward reach set by the partner, R-034) a primitive consequence or a candidate definition? Rows 11–14 rest on it.
- **Measurement layer.** Do `L1`, `L2`, `L3` and `D = L2(1−L3)` belong in v5?
- **Bridge law.** Is `√G` a declared candidate law with its own file, given v5 already uses it?
- **Benchmarks.** Should real-data FAIL/NULL results appear in v5 at all, or only in the research map?
- **Activation.** Is state-derived activation with silent unactivated cells (R-037, R-026) carried, or left open with contact?

## 5. Contradictions with v5

**Status of A's apex realization.**
- V3/theory/dynamics/apex-reference-extension.md: "Will authorized this as the supported realization of `A` in the engine (2026-11-23)." It also says the negative mode "is a Hamiltonian property, separate from damping stability and from operativity."
- V5/README.md: "shelved because both assume the field operator and readout that remain open here."
- V5/first-open-question.md lists under "Ruled out": "The shelved model lets some heat or wave signals grow without bound."
- v3 treats the negative mode as the mark of A; v5 files it as a defect.

**Whether stiffness identifies the geometry.**
- V3/lab/native_cell_rival_geometry/README.md: "Overlap carries no geometry for native cells; stiffness carries all of it."
- V5/OPEN.md: "A flat fixture exactly matches the cone's two-cell overlap and projected stiffness."
- V5/arena/profile_energy/README.md: "a single coefficient on the 45° host matches **all four absolute energies**."
- v3's claim survives only for a fixed profile family and isotropic material. Its own limits section admits no flat rival was tested.

**Not a contradiction, but a mismatch.** v5's "cylinder" (ring-weighted rectangle) and v3's "cylinder twin" (measure-preserving image of the cone interior) are different rivals under one name.
