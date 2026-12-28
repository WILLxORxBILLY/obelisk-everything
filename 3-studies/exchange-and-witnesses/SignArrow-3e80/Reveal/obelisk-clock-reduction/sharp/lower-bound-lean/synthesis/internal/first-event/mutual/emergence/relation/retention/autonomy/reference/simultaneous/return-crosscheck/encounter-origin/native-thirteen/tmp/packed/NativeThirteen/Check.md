# Verification record

[Lean source](Probe.lean) · [Kernel output](Probe.log) · [Summary](Audit.log) · [Native SHA-256 pins](evidence/pins.json) · [Dependencies](dependencies.sha256)

This is a local replay for the specified Mac workspace. Use a fresh copy in a writable study directory. The existing read-only Lean caches, Palomar modules, Obelisk executables and local Python environment must be available at the paths in [env.sh](env.sh). They are external dependencies. The archive excludes object files and temporary directories.

```sh
bash replay.sh
```

The complete proof checks in a single invocation. For the Lean check alone use the following commands.

```sh
mkdir -p tmp
. ./env.sh
lean -j1 -DwarningAsError=true -o Probe.olean Probe.lean >Probe.log
python3 -B audit.py
```

The first 174 printed axiom results match the previous encounter-origin proof byte for byte. The combined file adds 99 theorem inspections. The output includes the image recovery theorem. The audit rejects proof placeholders, custom axioms, unsafe code and native decision shortcuts. The proof uses no generated external theorem files. The finite certificates in it are verified internally by kernel reduction or by direct proof.

[receipts.sh](receipts.sh) reconstructs the four finite certificates using the pinned encounter implementation and compares their contents with the combined proof. It also reruns ten jobs with both engines and byte-compares the results with the [stored records](evidence/native). Jobs with the same input have the same digest. The one-bit side-information probes are supplied to measure the finite repair cost. They do not establish physical availability. The Lean circuit provides the attaining physical mark separately.

The native job for 104 snapshots asks to retain the complete index among 104 distinct states, with a constant record. It does not measure the minimal memory of a binary observation stream. The 13-state minimum is a separate Lean theorem. [Physical replay](evidence/device.log) · [Control replay](evidence/neutral.log) · [Native costs](evidence/native.log) · [Diagram test](evidence/diagram.log)

The preflight files document earlier controls rechecked in this study. [Previous reduction](evidence/previous.log) · [Adjacent controls](evidence/controls.log) · [Previous feedback circuit](evidence/auto.log). These earlier runs are separate from the release replay. The local source and object pins cover selected dependencies. They are not a complete distribution of the toolchain.

[Thirteen.html](Thirteen.html) is self-contained. The diagram harness runs its JavaScript against the generated rows, controls, edges and rotation settings. The picture uses a coordinate assignment to discrete states for legibility and asserts no physical metric.
