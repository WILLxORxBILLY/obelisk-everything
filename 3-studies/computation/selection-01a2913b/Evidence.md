# Verification record

[Report](Report.md) · [Reading theorem](Reading.md) · [Two uses](Phase.md) · [Full interactive display](explorer.html) · [Wiring comparison only](reading.html) · [Static view](reading.png)

Run `bash verify.sh` in this directory on the original workspace. The [driver](verify.sh) uses Python 3 with NumPy, the two local Obelisk executables, Lean 4.36 with the existing v7 import cache and Node. It runs no Lake build. Scripts use the earlier [path representation](../frontier-01a290db/native/paths.py), [matrix helpers](../frontier-01a290db/native/matrices.py) and [launcher](../frontier-01a290db/native/launch.py). The launcher points its output to this study. The HTML display itself works offline with no libraries. [Latest completed run](verify.log)

## How Obelisk enters the argument

The previous [side-choice classification](../frontier-01a290db/Cycle.md) left exactly two composition laws. The [signed wiring study](../bsd-reading-01a2913b/Report.md) gave a reason to retain the actual pair readings across the contact. The [shared actor analysis](../origin-survival/synthesis/Shared.md) distinguishes existence of a separating probe from selection of its role. Here the physical endpoint pair is supplied and calibrated. The calculation discovers which sign works in that prepared code. This does not resolve the earlier symmetric selection problem. The arithmetic conclusions of the linked paper are not assumptions of any proof here.

* [discover.py](native/discover.py) passes the compiled matrices to the quantum operation. Using the resulting squared sector actions as targets, the finite operation finds a [collision and repair](native/guard.result.json) on the constant record. An [exhaustive binary menu](native/partitions.result.json) singles out the low bit. The [seven actual sign readings](native/sensors.result.json) locate a physical realization. The local compiler agrees on the minimum sizes. [Run](native/discover.log)
* The same script tests four basis states and six equal pairs for four interventions under each of two protocols, giving 80 exact output probabilities. The matrix proofs cover arbitrary complex inputs. The finite operation also finds costs 0,1,2,3,4 for reconstructing binary histories of lengths 1 through 5 from their sum modulo four with coordinate probes. In general n−1 such probes suffice by subtraction. Leaving any two unobserved gives the collision 01 versus 10 at those positions. This question supplies the sum as side information.
* [overlap.py](native/overlap.py) computes exact state overlaps and components for every four-letter word of lengths 1 through 5 under three wirings. It checks every fixed-high-bit basis and the conditional counts in the flip example. The finite operation tests first and last parities, with and without the total, from those component records at lengths [2](native/observable2.result.json), [3](native/observable3.result.json) and [4](native/observable4.result.json). [Run](native/overlap.log)
* [history.py](native/history.py) compares cyclic and XOR targets on the same four inputs, checks 12 strands, verifies full-space XOR reuse, and enumerates binary pairs through length nine. Its finite mixed-use check covers the local swap arithmetic and counting, with the unbounded argument in the report. [Run](native/history.log)

The [core launcher](../obelisk-core/obelisk) checks its pinned executable. For each of 27 requests the study saved the input, result, second input carrying the expected digest, and replay receipt. The verification checks the digest and result agreement. This establishes reproducibility of those inputs. The native kernel does not by itself prove the unbounded circuit theorems.

## Independent calculations

| Calculation | Source | Result |
|---|---|---|
| Projective closure and two shortest words | [minimum.py](native/minimum.py) | [11,520 matrices](native/minimum.log) |
| Interference against a fixed phase reference | [fringes.py](native/fringes.py) | [12 tests](native/fringes.log) |
| Raw intervention with measured spare | [contact.py](native/contact.py) | [Both initial signs](native/contact.log) |
| Coherent spare and real reset | [coherent.py](native/coherent.py) | [All four inputs](native/coherent.log) |
| Four-dimensional complex realization | [dense.py](native/dense.py) | [All four inputs](native/dense.log) |
| Formal recovery, carry and support argument | [Probe.lean](proof/Probe.lean) | [Printed dependencies](proof/verify.log) |

The Lean support theorem assumes the zero-entry implication derived from the isometries. The operator arguments, general readability classification, Gram bound and phase normal form are written proofs. The finite matrix checks validate constructions and examples. They use integer numerators, explicit scale factors and exact comparisons. The results give no independent physical identification of particles or a continuum, and make no claim about literature priority.

[display.cjs](display.cjs) embeds the interference and overlap data and exercises 5,460 ordered history comparisons, 192 overlap comparisons, 16 sizes and 12 interference settings. The [full preview](preview.png) and [reading preview](reading.png) are static views. Numeric projections in the display are explanatory. No proof depends on a rendered distance.
