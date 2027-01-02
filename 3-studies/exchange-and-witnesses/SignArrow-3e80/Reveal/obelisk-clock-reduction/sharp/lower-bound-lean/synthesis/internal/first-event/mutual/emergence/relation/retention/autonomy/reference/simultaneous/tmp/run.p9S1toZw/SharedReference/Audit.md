# Verification and scope

[Report](Report.md) · [Complete source](SharedReference.lean) · [Replay procedure](Recheck.sh) · [Final replay status](recheck.log)

## What was checked by Lean

The combined source has SHA-256 `5e6a72fdf7dab5b988a42858963191efcf71291cfd8eb2e8117bee6aa59402c3`. It imports the shared Obelisk library. It contains the frozen 727 earlier propositions and 120 new lemma or theorem declarations. Its 858 axiom reports include 11 further checks. The reports use at most propext, Classical.choice and Quot.sound. The local certificate computations reduce in the kernel. The probe separately instantiates the guarded continuation equivalence. The integrated file is the proof entry point. The shorter namespace files are source fragments collected into Reference.lean, whose first import refers to the frozen parent module.

* [Probe and guarded imports](Probe.lean), [probe output](Probe.log), [combined axiom log](SharedReference.log), [new axiom log](Reference.log).
* [Kernel checks and native minima](audit.log) and [auditor](audit.py). The auditor checks the number of declarations and reports, the imported and new log concatenation, hashes, and the absence of placeholders. The kernel verifies the propositions.
* [Source of the maximal common record argument](Orbit.lean). The equality of two left readings is equality of the left frame and left bit. Similarly on the right. The chain need only vary the hidden choices across compatible worlds. It describes logical possibilities, without physical time steps.
* [Construction of the witnesses](Raw.lean), [transport of the finite certificate](Unlabelled.lean) and [admissibility of the four alternatives](Spectrum.lean).

The chain theorem holds for an arbitrary set T, including a vacuous empty world type. The report takes T nonempty. The proof of the three-image threshold uses the rational projective model. The independent placement theorem and the pointwise-stabilizer test use only their explicit general hypotheses. The group expression for the component, the general coset decoder, and the reversible continuation argument in the report are written deductions from the kernel statements. No axiom of dynamics, stochastic encoding, quantum implementation, or thermodynamic irreversibility is added. No optimality of the six and seven input sizes is claimed.

## What was replayed

The canon and closed-route query log is [here](queries). The control comparison began from the archived parent [BoundaryLaw.zip](BoundaryLaw.zip) verified against [its digest](upstream.sha256). [Prior replay](prior.log) covers the inherited 141 fixtures, 44 paired checks, four memory checks, the previously rejected dimension-nine case, and the 34 cases of the immediate parent. The parent archive includes its earlier proof logs, inputs, rejection text, and expected values. The parent digest checks [before](before) and [after](after) are identical across 673 entries. Explore the role of larger sets only after changing the one-root regime explicitly. The earlier counterexample for two fixed matchings survives.

The pinned native engine, launcher and local launcher are identified by [these digests](engines.sha256). Each new case runs the native finite operator and the local recovery engine. A second native call supplies the expected SHA-256 and must give the identical output. Recheck.sh copies the already pinned digest lists into new run directories before comparing every job and result byte by byte. Repeated finite inputs can share a digest. The count is of cases.

| Family | Cases | Scope |
|---|---:|---|
| [Calibration](computation/table.json) | 74 | Ordered controls, independent placements, dilation families of sizes 2, 3, 4, 6, 8, 12, 16 with every depth below the family size, and explicit singleton searches through 12 |
| [Unlabelled readings](rawrun/table.json) | 10 | 40 synchronized worlds and 16 private-choice and alternative combinations with a 53-point diagnostic |
| [Common records](orbitrun/table.json) | 24 | Connected components on aligned, two involution and three translation windows, all private choices, separate frame and alignment targets |

On the translation windows of 4, 8 and 16 left placements the right placements extend one step beyond the last left placement. They are open chains. No periodic boundary condition is imposed. The common class has 4, 8 and 16 possible left frames respectively. The relative map always has just two choices. The [16-frame collision](orbitrun/native/slide16common.checked.out) and the [joint control](orbitrun/native/slide16joint.checked.out) isolate the distinction.

For ordinary cases, the auxiliary probes are binary digits of the within-fibre target ranks. The lower bound is the number of different targets in a single fibre, maximized over readings. For point cases the probe list contains individual equalities. Its minimum counts questions and can exceed the number of bits in an unrestricted auxiliary tag. The [12-way example](computation/native/point12local.out) requires 11 equality questions or four unrestricted bits. The exact adaptive proof is in Binary.exactPrice. Component counts and rational arithmetic are computed independently of the finite engine.

The bounded computation records for [calibration](computation/manifest.json), [unlabelled sets](rawrun/manifest.json) and [component analysis](orbitrun/manifest.json) passed their manifest validators. Scripts in the package preserve all inputs. The [visual tests](test.cjs) simulated the controls, restoration and drawing commands at eight widths and matched the resulting data to the rational and component tables. They are DOM-level checks, without browser pixel inspection. The three display coordinates in the second illustration encode candidate, question and binary response. The geometry of the display supplies no mathematical distance.

## Reproduction

Inside the extracted study on the original workstation, run `sh Recheck.sh`. It uses the pinned Lean 4.36.0 installation and read-only Obelisk cache, the two existing engines, Python and Node. It writes only to the study's tmp directory. The proof invocations use `lean -j1 -DwarningAsError=true` with local outputs. No Lake command is involved. The archived scripts preserve workstation paths because the shared cache and engines are external dependencies. The package does not bundle the toolchains.
