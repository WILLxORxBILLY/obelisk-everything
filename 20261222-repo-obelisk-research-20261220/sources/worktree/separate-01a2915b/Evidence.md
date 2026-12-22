# Evidence and reproduction

[Full result](Proof.md) · [General theorem](Roots.md) · [Interactive figure](index.html) · [Static preview](preview.png)

Run `bash verify.sh` in this directory with the existing read-only workspace. It checks the Lean source against the existing cache, enumerates permutations, runs the native programs and the data checks, regenerates the explorer, tests it and verifies links and certificates. The optional argument `full` first regenerates the canon queries, predecessor replays and language certificate. `bash inspect.sh` separately renders the preview using an isolated Chrome profile. No Lake builds or frozen source edits are used.

## Proof and evidence levels

1. [Lean](Probe.lean) and [axioms](proof/lean.log) check the translation of ShareLevel, triangle and bridge implications, mixed braid identities and the general classification in both directions, including arbitrary functions on pairs. The hand arguments for full grid placement, occupancy and return costs are in [the study](Proof.md). They are distinct from the kernel statements.
2. [Steps.obl](Steps.obl) runs the generated mixed-star profiles before and after C through the two gates. The eight prove/refute judgments test full joint decoding and recovery of each next projection. [Interpreter](Steps.json) · [Generated certificate](Steps.lean) · [Kernel result](Steps.cert.json). The certificate concerns finite observations. It supplies no physical activation premise.
3. [Predecessor receipts](proof/replays) record 474 checked replays of the selected lineage. [Enumeration](native/scan.py) derives C from the binary turns and checks the previous ordering. It sweeps all bijections, deduplicating their 3,360 motions for the autonomy equivalence. [Census](native/census.json). [Root census](native/roots.json) exhausts candidates with a positive power C. [Experiment](native/experiment.py) and [extensions](native/extra.py) check placements, minimum probes, trajectories and finite examples. [Run log](native/run.log) · [Extra checks](native/extra.log).
4. [Test harness](test.cjs) covers 1,296 left-panel transitions and 864 triple paths including displayed endpoints. The right panel uses the raw normalized update obtained by undoing the lead reflection, so it tests exactly the intended braid equation.

## Obelisk algorithm

The native finite operation used the read-only [core runner](../obelisk-core/obelisk), [local runner](../obelisk-local/obelisk) and [schema](proof/schema). [Launch code](native/launch.py) saves each request, response, pinned request and replay. The independent local compiler checks minimum probe counts. Identity actions are used in the static identification experiments. The first-return machines use their actual successor actions.

| Record and target | Exact result | Checked receipt |
|---|---|---|
| Constant over the 24 calibrated tables, target all C steps share a depth | 4 contact bits, one minimum subset | [one](native/one.receipt.json) |
| Same, target all C and C′ steps share a depth | 4 contact bits, 12 minimum subsets | [both](native/both.receipt.json) |
| Two valid roots and eight locally feasible alternating roots, target the type | 1 triple, six optimal choices in the full menu | [selection](native/selection.receipt.json) |
| All 32 roots, target full braid agreement | 2 triples, 33 optimal pairs | [triples](native/triples.receipt.json) |
| 16 shared-placement pairs, target 13 versus 21 | 1 reference bit, six choices | [total](native/total.receipt.json) |
| Nine public names and one common private blank, target future behavior | 48 machines, all 9+2b states distinct | [returns](native/returns.receipt.json) |

For contact bits, the variable sources in order are t0, ts, s0, st under C and t0, tt, s0, ss under C′. The rest are constant. The first four alone decide C. One joint optimum uses C at t0, ts and s0 and C′ at ss. These are nonadaptive tests within this calibrated population.

For the braid target the full 27-probe request exceeded the native array bound. Direct enumeration checked all 27 singletons and 351 pairs, found all 33 optimal pairs and verified that each uses only probes rejecting 24 rivals. The native request uses all 12 such probes. The separate table-selection experiment keeps just the six probes that work individually, after checking all 27. A single failed triple may also occur in a direct-type update with a bad action on fixed inputs. Only a pass on a separating triple excludes the alternating type. That experiment does not claim to classify arbitrary failed updates.

The key choices are the finite live chart, lossless calibrated outputs, single-meridian pair encoding, exact observation cut, admission of C and its reflection, and whether the same intermediate update is required on both placements. In particular the native and formal results make no assumptions about continuous geometry, amplitudes or an external clock. The analysis is a local mathematical derivation and self-check. No literature priority claim is made.
