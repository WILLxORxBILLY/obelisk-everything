# Reproduction and scope

This is a local, isolated research check against [the consolidated Obelisk repository](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d). The original register, language, and prior experimental files are untouched. See [README](README.md) for the actual claims.

## Inputs and procedure

[verify.py](verify.py) uses 46 pinned source files from the Git revision, or the same files under inputs/ in the ZIP. [inputs.sha256](inputs.sha256) identifies the exact bytes. [modules.txt](modules.txt) lists the 20 Lean dependencies in order. The package includes the project's obelisk-core stand-in and the Rust lockfile. It requires the listed toolchains and access to the locked Cargo crates or a local crate cache.

With Lean 4.36.0, Rust and Cargo 1.90.0, and Python 3.12 on PATH, use a fresh output directory.

```sh
python3 verify.py /tmp/obelisk-preservation-run
```

Command used here after selecting the toolchains, from new/preservation/

```sh
python verify.py /workspace/scratch/obelisk/preservation/final
```

Exit 0. [Full commands and exit codes](evidence/commands.log) · [counts and certificate digests](evidence/results.json) · [verification summary](evidence/verification.log).

1. Built the Rust reference evaluator using cargo build --locked. Matched the dictionary receipt and five reference program payloads.
2. Rebuilt the Lean dependency list and [PairBridge.lean](evidence/PairBridge.lean), the existing finite bilinearity proofs from framework-20261223/checks/OblBridge.lean, adapted from Mathlib syntax to the installed core. The extraction is in verify.py.
3. Ran each file with `obelisk-lang run FILE.obl`. Checked all judgments and then inverted prove/refute on one line at a time. Each altered program returned 2 and rejected precisely the changed judgment.
4. Ran `obelisk-lang certify FILE.obl FILE.raw.lean`. Each unmodified invocation returned 2 because this isolated build omits the imported StandardComplexity module. Following the repository language walkthrough, removed only the unused import. Checked the emitted statements with `lean -DwarningAsError=true -DmaxRecDepth=100000 -DmaxHeartbeats=4000000 -o MODULE.olean MODULE.lean`. Each returned 0. No complexity judgment is used. The JSON receipts record the evaluator runs. This is separate kernel verification of the adjusted certificates.
5. Built Principles.lean, Plane.lean and Checks.lean with the same flags. All returned 0. These files quantify over cases that a finite .obl program alone would not establish, using Covers, pairD, turnProfile and the compiler's own emitted machine, queries and masks.

| Program | Native judgments | Flipped and refused | Audited declarations |
|---|---:|---:|---:|
| [Original](Original.obl) | 20 | 20 | [22](evidence/Original.log) |
| [Survival](Survival.obl) | 22 | 22 | [24](evidence/Survival.log) |
| [Transfer](Transfer.obl) | 26 | 26 | [29](evidence/Transfer.log) |
| [MoreRoom](MoreRoom.obl) | 17 | 17 | [26](evidence/MoreRoom.log) |
| [Principles](Principles.lean) | — | — | [10](evidence/Principles.log) |
| [Plane](Plane.lean) | — | — | [9](evidence/Plane.log) |
| [Checks](Checks.lean) | — | — | [12](evidence/Checks.log) |

The 132 printed declarations include 101 from generated files and 31 additional results. Five print no axioms. The others use subsets of propext, Quot.sound and Classical.choice. No sorryAx in the audited outputs. Some generated decoder checks use Classical.choice. The 31 additional results use at most propext and Quot.sound. Branch outputs can be materialized as finite lists by the emitter. Four.native checks the larger selector directly against the generated masks, model comparison and word-independent turn operation. This does not certify a deployed autonomous runtime.

## Where these questions came from

- [D6–D7 and F12–F22](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) distinguish a question, a preservation judgment, an authorized operation, a trace and a selector. F15 and F18 supply the two equations used in the proofs.
- [The recorded corrections on sovereign expressions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/recovery-20261228/reports/Codex-recovered-passages.md#L878-L926) and [premise ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fa2e154f768a902073dda437edfacada6d2f1a4e/deep-pass-20261222/PREMISE-LEDGER.md) inform the separation of witnessed occurrence, present-state selection and an added duty to proceed.
- [23-Next.obl](https://github.com/WILLxORxBILLY/obelisk-everything/blob/11d7a01c67dc1a640438f6dc1b27eb2c3f091c64/obl-20261223/obl/23-Next.obl) gives the earlier unique-port result for one remaining reply. [Boundary.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/obl-a1-a2-derivation/Boundary.lean) includes the one-bit equivalence. Here a variable number of applications tests a different claim, with only a particular surviving probe.
- [EllisForced.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/framework-20261223/checks/EllisForced.lean#L170) contains the turn reading identity. [NoQueryTells.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/framework-20261223/checks/NoQueryTells.lean) treats what can be seen on a retained bank. [Firing analysis and later qualifications](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc753bae508a06e98b40684446f6cbc84b9d126f/framework-20261223/CHAIN.md) include the distinction between depth and occurrence. The present study does not adopt a firing schedule.
