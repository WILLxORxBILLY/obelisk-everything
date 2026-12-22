# Verification record

[Report](Report.md) · [Interactive device](FirstReturn.html) · [Axiom audit](Audit.log) · [Native pins](evidence/pins.json) · [Dependency pins](dependencies.sha256)

## Kernel checks

All three source files passed individually under the pinned [Lean 4.36.0 toolchain](version), with one worker, warnings as errors and local object output. No Lake build was run. The proof uses the existing read-only module cache. The audit rejects proof placeholders, custom axioms, unsafe code and native decision shortcuts. The axiom union is contained in propext, Classical.choice and Quot.sound.

| File | Printed results | Role |
|---|---:|---|
| [Probe.lean](Probe.lean) · [output](Probe.log) | 353 | 273 inherited inspections and 80 additions. Includes the recovery theorem, first-visit exchange, the selector, arbitrary-history rigidity, the original finite receiver family and sharp repairs |
| [Twin.lean](Twin.lean) · [output](Twin.log) | 13 | Two uniform physical comparators, clean uncomputation, every finite contact word and every closed contact boundary |
| [Veil.lean](Veil.lean) · [output](Veil.log) | 13 | A third comparator, complete boundary equivalence and an intervention separating the pair |

The first 273 axiom lines matched the independently replayed parent byte for byte. The 106 additions are named theorems and supporting lemmas. The proof and the finite replay have different scopes. In particular, the induction over every suffix and the logic of the collision come from Lean.

## Reproduction

Use a fresh copy in the writable study area. Run the following command inside the unpacked SignSource folder.

```sh
bash replay.sh
```

This local script uses the exact Mac workspace paths in [env.sh](env.sh), the Obelisk executables, local Python runtime, Palomar modules, and the read-only cached libraries. [Selected dependencies](dependencies.sha256) are pinned separately. The package omits object files, caches and temporary directories. For the Lean checks alone run these commands from the same folder.

```sh
mkdir -p tmp
. ./env.sh
lean -j1 -DwarningAsError=true -o Probe.olean Probe.lean >Probe.log
lean -j1 -DwarningAsError=true -o Twin.olean Twin.lean >Twin.log
lean -j1 -DwarningAsError=true -o Veil.olean Veil.lean >Veil.log
python3 -B audit.py
```

## Independent finite checks

[experiment.py](experiment.py) simulates the native mixed-write routines and their inverses. It checks the two one-port circuits for all six orientations, thirteen encoded rows, two inputs and eight ticks per input, giving 2,496 tested microsteps. The closed traces have 104 and 80 unique tick states, repeating from ticks 40 and 16 respectively. The third circuit is checked on the complete reachable early transition table and all eight raw sign comparisons. Its all-word and autonomous realization proofs are in Veil.lean.

A separate enumeration tests 65,536 binary assignments to the 17 representative rows with fixed initial vacancy. It finds 2,048 compatible with reuse, 46 satisfying the unsigned first-visit restriction, and one surviving selector pair. The universal first-return proof does not require this enumeration.

[receipts.sh](receipts.sh) reruns ten finite jobs, checks each native digest using the expected field, compares local recovery costs and byte-compares saved inputs, outputs, traces and pins. Repeated digests occur when the encoded finite jobs coincide. Probes are supplied to measure side information. The inserted vacant state is an additional intervention. The finite future vectors use suffixes of length through four, with all lengths handled separately in Lean. The thirteen-label finite job uses the signed pair itself as target, with the future equivalence proved separately.

[Experiment output](evidence/experiment.log) · [Stored jobs](evidence/native) · [Replay controls](evidence/controls.log) · [Prior result](evidence/prior.log) · [Parent receipt verification](evidence/unchanged.log)

[inspect.cjs](inspect.cjs) runs the self-contained diagram logic in Node, checks the traces and charge references, tests the buttons and slider, and independently recomputes 200 contacts and the three insertion cases. [Diagram output](evidence/diagram.log). The two square levels encode unsigned place and sign for display. No physical spatial metric is assumed.
