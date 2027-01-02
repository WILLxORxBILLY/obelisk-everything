# Protected Quantum Codes and Realization · a test on trapped ions

**Proposed experiment. No laboratory results or device job.** The concrete target is Quantinuum Helios, using programmable pair interactions, basis rotations, optical initialization and final binary readout. The original eight data rotations need four ions. The joint controller, reference and data test uses 28. A continuing circuit with general chart loading uses 29.

[Derivation](DEVICE.md) · [Protocol and decision rule](PROTOCOL.md) · [Noise calculations](NOISE.md) · [Continuation](CONTINUATION.md) · [Local lab](lab.html) · [Plate](ring.svg) · [Replay](replay.log) · [Cumulative archive](experiment.zip)

## Result for sibling lanes

1. In a real four-site Pauli representation with support at most two per actor, the comparison matrix forces a four-cycle with two actors per edge. Every actor is entangling, and each is implemented with a single calibrated RZZ plus local wrappers. The signed intertwiner is explicit. The first-turn stop becomes an ordinary angle request. No microscopic truncation of an ion trajectory is proposed.
2. Keeping all 19 raw label bits affinely readable, the exact K-only affine width is 24. Its action costs five CNOTs. Four quarter-angle RZZ and two further entanglers apply the conditional data operation. The result is **11 two-ion gates on the loaded chart**. The experiment adds four launch CNOTs. It retains the independent signed regular reference and allows superpositions. It does not implement a reader of nonorthogonal frame preparations.
3. Six local analysis settings lower-bound fidelity to the ideal joint probe. The sharp stabilizer ceiling is 9/16. Perfect dephasing drops the witness from 1 to 1/2 without changing either expected branch population. A coherent sign reversal drops it to zero. The experiment tests one coherent joint input, plus two complementary bases for every standalone actor and a nine-angle scan. It is not exhaustive experimental process tomography of K.
4. A transparent distributed-noise model at effective depth nine gives mean witness **0.803 on the ten active sites and 0.651 on all 28**. The planning line with sampling debit is 0.687. Consequently the smaller score looks accessible under those assumptions while the 28-site score could fail. The ten-site score traces out spectators without throwing away shots. The depth-nine case extrapolates published memory data. A successful active-only run cannot be reported as full-register certification.

The 74-wire ordinary affine chart, the 4,440-wire all-affine chart, and the new 24-wire K-only chart have different required updates. The [older pulse budget](../physical/HANDOFF.md) compiles a different basis and access model. The current hardware provides independently calibrated local controls and selectable rotation angles. The counts cannot be interpreted as a matched speedup over the previous protected implementation. The 28-ion experiment has no physical error-correcting code. Encoding each of the 28 wires independently in a seven-site block alone would need 196 sites, exceeding the 98-site target before meters and factories. These devices could test the access premise. No protected threshold or experimental validation follows from simulation.

## Laboratory packet

Extract experiment.zip. Start in protected-realization/device. Use [order.csv](order.csv) for the proposed randomized order and [manifest.json](manifest.json) for setting metadata and native gate lists. The 292 precompiled QIR files are in qir, their OpenQASM 2 hqslib1 equivalents and eleven measurement-free bodies in qasm, and 18 continuation templates in extra. [emit.py](emit.py) does no network job submission. The local backend identifier in circuits.py is only a machine-debug label. Confirm the current hardware designation, permitted bitcode profile, cost and accepted circuit through the actual provider before any experiment.

The protocol reserves **75,776 science shots** plus separately costed calibrations. For a [low-cost first test](pilot/README.md), the two S4 files alone require 2,048 shots. Their midpoint sum should be √2 ideally. This pilot has its own stated criterion and cannot substitute for the rest of the campaign. The estimator consumes an outcome count dictionary per key. Never confuse files labeled SYNTHETIC with observations. Use the full predeclared schedule for the combined pass rule.

## Verification and sources

* [model.py](model.py) generates [frame.json](frame.json), enumerates every normalized two-site real Pauli frame, checks the original ordering and all 245,760 joint label cases. [continuation.py](continuation.py) checks all 1,966,080 legal ordinary label updates. [verify_device.py](verify_device.py) parses emitted assembly and separately simulates the unitary factors, relative phases and probe statistics. There is no comparison with a device execution. Bitcode passed the local LLVM verifier with RZZ call-count checks.
* [native_ring.py](native_ring.py) runs actual Rust evaluation of 256 ordered ring words and 2,304 products. The observed signs feed [PairSign.obl](PairSign.obl). All five judgments and all five negative controls are checked, with source and payload digests. [Ring.lean](Ring.lean) proves eight component lemmas. The orbit enumeration, representation choice, rank bound, noise assumptions and confidence argument are separate from Lean and the native language.
* [Ransford et al., Helios](https://arxiv.org/abs/2511.05465) supplies the control and noise baseline. [Hofmann](https://doi.org/10.1103/PhysRevLett.94.160504) gives the complementary-basis method. The elementary two-basis argument and the branch witness are in the protocol. No publication priority claim is made.
* [Earlier source ledger](../SOURCES.md), [action theorem](../closure/ACTION.md), [physical access proof](../physical/INTERRUPT.md), [current branch snapshot](heads.tsv). Based on dbe852802157edddcc2008817ea43566478f0fc8. Current joint-acquisition head 7624feb6 discusses a separate grade 54/55 pair and Master 8b43c1e1 concerns the reference reader. Here the physical target remains the original 1,7 conditional. No change to their conventions is assumed.

## Rebuild

Use the [initial checkout and reader build](../HANDOFF.md) to obtain the archived Rust executable with the repository stand-in for the missing dependency. Use the versions pinned in requirements.txt, CPython 3.12, Lean 4.36.0 and Chromium at /usr/bin/chromium. The test environment used a separate Python virtual environment. No QPU credentials are needed.

```sh
cd device
reader="$scratch/build/reader/target/release/obelisk-lang"
python -m pip install -r requirements.txt
sh replay.sh "$scratch/experiment" "$reader" > "$scratch/device.log" 2>&1
cmp replay.log "$scratch/device.log"
python -B pack.py "$scratch/experiment" "$scratch/experiment.zip"
cmp experiment.zip "$scratch/experiment.zip"
```

Repack in the checkout. The cumulative archive embeds prior directories, omitting nested ZIPs. To verify after extraction run `sha256sum -c SHA256SUMS` at the extracted protected-realization root. The packet can be replayed using an existing reader binary. Use the checkout for the previous physical.zip when repacking. Plot rendering, compression libraries and compiler differences can affect bytes.
