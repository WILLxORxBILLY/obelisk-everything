# Obelisk proof and algorithm index

Before designing an attack, use the live checkout read-only. Replace the topic with the smallest relevant phrase. Repeat for the assumptions and known rivals.

```sh
cd /Users/will/Developer/obelisk-v7
export PYTHONDONTWRITEBYTECODE=1
python3 -m tools.obelisk canon overlap
python3 -m tools.obelisk closed overlap
python3 -m tools.obelisk canon --modules
```

[WALL.md](WALL.md) gives the exact Lean statements, binders and axiom lists. The last command lists every registered module with its source and registry line, including modules with only definitions. Search by theorem name or words from the signature. The other two commands include [OPEN.md](OPEN.md) and [STATUS.md §D](STATUS.md#d-closed-routes-counterexamples-and-overlaps). Read the actual counterexample and test every saved adversarial fixture for the route before trying a new construction. A hypothesis change needs an explicit explanation. The [ledger](ledgers/dec17.md) separates frozen studies, written proofs and live results.

## Assumption stripping and collision loop

Every result must answer four questions in order.

1. What is forced? Give the theorem and the smallest premises used. Remove each disputed assumption in turn and record whether the conclusion survives.
2. What is supplied? Name each choice. For each failed implication give admissible x and y with the same record and different targets. Specify the sensor, parameter range and allowed continuations.
3. What is the minimum repair? Prove a lower bound against every permitted rival and give an attaining construction at that cost. Mark unmatched bounds open.
4. What is the next irreducible reduction? State the remaining implication with its quantifiers and the obstruction that survives the repair.

Before registration, exhibit a concrete Lean inhabitant of each parametric structure and each certificate premise. Check the joint hypotheses, including dimensions, normalization and nonzero conditions. This applies to ClockDevice, ProfileTable and operator families. A conditional statement with an uninstantiated abstract model or an empty certificate class stays in research. A Probe.lean that checks only a literal table stays there too. Verify the actual declaration paths after building. An import alone does not justify a connection.

Use **three definitions with equal values** for the complete index. Keep the normalization and domain of each definition visible. In external drafts use standard mathematical terminology throughout. Remove private project names for mathematical objects and translate local shorthand into explicit definitions.

## Start from the record

Two fields meet at a boundary. The dualities emerge. Name the observations, allowed operations, possible inputs and required target. Declare any extra chart, dynamics, basis or selection rule.

- [Primitives](core/Obelisk/Primitives.lean) is hash-locked. `TwoSetpointAdmissible` requires both projections (r,1−r) and (1−h,h) in the finite cone. `IsCell` also requires an exterior site, 0 ≤ h < 1 and 1−h ≤ r.
- [FormBoundary.det_at](core/ObeliskV6/Bridges/FormBoundary.lean) uses the supplied rational reading r ≥ 0, r² = x² + z² to prove 4 det M = (1−h)² − r². Interpret the sign with the height and axis conditions intact.
- [Obelisk.recovery_iff_constant_on_fibres](core/Obelisk/Recovery.lean) gives a decoder on attained records exactly when equal reads force equal targets. Exhibit a collision, prove what every adequate refinement must separate, and give an attaining decoder at the minimum cost under the stated rules. The collision and exact minimum repair together are a positive result. If future operations are allowed, the target includes their whole response profile.

## Run from a side checkout

Use Lean 4.36.0 and **zero Lake builds**. Work in your own writable directory. Never generate output in the shared cache. Save the following as `Probe.lean` there.

```lean
import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.BinarySign.compiled_action
#check FormOverlap.minimum_overlap
#check ObeliskSearch.memory_iff
```

```sh
v7=/Users/will/Developer/obelisk-v7
export ELAN_TOOLCHAIN=leanprover/lean4:v4.36.0
export LEAN_PATH="$v7/.lake/build/lib/lean"
for lib in "$v7"/.lake/packages/*/.lake/build/lib/lean; do
  export LEAN_PATH="$LEAN_PATH:$lib"
done
lean -j1 -DwarningAsError=true Probe.lean
studies=/Users/will/Developer/obelisk-v6-wt
engine="$studies/obelisk-core"
"$engine/obelisk" run < "$engine/examples/force.json"
"$engine/obelisk" run < "$engine/examples/group-curvature.json"
"$studies/obelisk-local/obelisk" list
"$studies/obelisk-local/obelisk" schema core_compile
```

For Mathlib statements add the specific analysis import before the checks. Print axioms for each new conclusion. Only propext, Classical.choice and Quot.sound are allowed. A missing dependency goes to the main builder.

Use the full native engine first. The 12 Swift files include ForceGraph, GroupCurvature and PhaseFold. Its launcher checks the 549,248-byte bin/obelisk-core. Use the 84-tool obelisk-local suite alongside it. Inspect the selected schema, then pipe a JSON object with tool and input fields to its `run` command. Keep both installations read-only.

Native `run` returns a `sha256` receipt. Supply the digest as `expected` in the request and rerun the same steps and outputs. Preserve the request, result and checked receipt. The [saved native cases](research/codex-studies/obelisk-core/replay/self-v1/README.md) include controls. The older nine-source /Users/will/Developer/obelisk-core-frozen baseline is for reproducing pinned historical requests. The executable and the Lean proof are separate checks.

## Follow the guarded results

The core package exports `Obelisk`, including declared Readings and the Sums → Cocycles → Forms → Fusion → Tables → Cited → Bridges layers. Cited facts are named propositions with sources. The root adds `ObeliskV6.Analysis` on Mathlib and Physlib. Use `python3 -m tools.obelisk where <module>` for the guard and package. Read the hypothesis tags in WALL before quoting a theorem.

| Question | Entry points |
|---|---|
| One port-only sentence | [PortAxiom](core/Obelisk/Readings/PortAxiom.lean) defines Obelisk.One.Axiom as a proposition. axiom_iff and Axiom.fourth derive the exchange at any three distinct ports. [Derive](ObeliskV6/Analysis/Port/Derive.lean) proves free progression, rational equality and splitting. |
| Binary × sign compiler | [BinarySign](core/Obelisk/Readings/BinarySign.lean) proves crossing_eq_and, compiled_action and grouping for W(x,z,p) = iᵖ Xˣ Zᶻ. The extra phase is twice the binary dot product of the left z and right x. OneOther and UnaryOther give binary alternatives and the matrix reading. |
| Determinant overlap and repairs | ForceSwitch, EndpointRecords, OneSite, Overlap.supports, FormOverlap.cost_iff and minimum_overlap, TwoSides.both_change. The interior support is an intersection of two exact covers. GroupMarginals and SupportCurvature test losses of information. |
| Live memory and higher-order tests | Continuations gives ObeliskSearch.memory_iff for irredundant edges. [HigherOrder](ObeliskV6/Analysis/Record/HigherOrder.lean) proves the matching prefix bound. Realization proves the separate controlled-gate calibration collision. |
| Critical width and trajectory | [Critical](ObeliskV6/Analysis/Propagation/Critical.lean) gives propagation, lower and attains for the bounded menu. Threshold, Names and Saturation distinguish width and occupancy. Controls, Branch, Memory, Confinement, Price and Attain give the move laws and sweep cost. |
| Orthogonality to entropy | Perp → Calculus → Asymptotic treats finite derivation and eventual agreement. Entropy treats the weighted signs and binary tree. [PanelEntropy](ObeliskV6/Analysis/Record/PanelEntropy.lean) joins these through the maximum conditional entropy over opposite-answer pairs. |
| Recovery, transport and C76 | ReturnRecovery, PortRecovery, GluingRecovery, ControlledExchange, WitnessExchange, ComparisonTheorem, CosetLoops, CosetSquare, CosetTransport, ClosureMemory and ExchangeSelectors. ParityWynerTangent gives the unique transition. |
| Shared records and costs | SharedBoundary, BinaryRigidity, OddRouting, MixedWrites, RationalRecovery and ParityPrice. CalibratedPowers, AnchorExchange, DetectorTransfer, SeedExchange, CalibratedBound and TensorDevice give the calibrated dimension comparison. |
| Memory growth and choice | FiniteSupportPairing, OddPersistence, Adaptive, SixReads, Reciprocity, TwoBoundaryReadings and RadicalFlags. Check the supplied order bit, memory model and admissible control set. |
| Noisy records and Clifford moments | OppositePooling covers relay, monitored schedules and display index. ExteriorSite through ExteriorSharp give the Hermitian moments. ExteriorPositivity, ExteriorSchatten and ExteriorDual extend to complex even norms. The entropy differentiation and compression to C_Q are written deductions. |
| Three hidden bits and seven noisy answers | [ProperParity](ObeliskV6/Analysis/Record/ProperParity.lean) proves the coordinate recursion. [SevenRead](ObeliskV6/Analysis/Record/SevenRead.lean) proves the exact minimax value with and without a support-two parity. |
| Port restriction and Pauli signs | [PortRestriction](core/ObeliskV6/Bridges/PortRestriction.lean) uses the complementary pair. [PauliForm](ObeliskV6/Analysis/Propagation/PauliForm.lean) derives the split commutator on 2n binary coordinates. |
| Cost of a record | [PanelCost](ObeliskV6/Analysis/Record/PanelCost.lean) gives the AND threshold for positive width. [CriticalReports](ObeliskV6/Analysis/Propagation/CriticalReports.lean) gives the exact cut width and bounded-support test. |
| Formation and reuse | [FormationResult](core/ObeliskV6/Bridges/FormationResult.lean) tests quiet substitutions under supplied write rules. [Participation](core/ObeliskV6/Bridges/Participation.lean) treats the three-label handoff. |

After building, run `python3 -m tools.obelisk unify --compiled` in the main checkout. This reads declaration types and bodies from the Lean objects. The undirected graph must connect every module added since Wave 5 to Primitives. Historical membership comes from Guardrails.lean at `8cdd5b3e`, so this check uses local Git history. The build-free check also ignores unused imports of Recovery.

For an exhaustive list, use `canon --modules` above. For a claim, compare the exact guarded signature with the intended reading. A standalone calculation in research/ has its own replay and scope.
