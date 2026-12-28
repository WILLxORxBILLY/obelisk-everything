# Reproduction and scope

Everything here is local research against [5d1b7f05 on the consolidated branch](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d). No archive file, parser, evaluator, operator, selection rule or cost rule has changed. The four foundational preservation results and the restriction lemma in [Paths.lean](Paths.lean) reuse the initial generic portion of the earlier preservation study, with its unused bridge import removed. All new line and policy claims are in separate files.

## Reproduce

[verify.py](verify.py) reads the [45 pinned files](inputs.sha256) from the exact Git revision, or from the inputs directory in the ZIP. They include the reference receipts, five reference programs, Rust sources and Cargo lockfile, the repository's obelisk-core stand-in, and [20 Lean dependencies](modules.txt). Use Lean 4.36.0, rustc and Cargo 1.90.0, Python 3.12 and a Cargo cache or access to the locked crates. Supply a fresh destination.

```sh
python3 verify.py /tmp/obelisk-ends-run
node check-selection.cjs
```

Actual commands from new/two-ends with the toolchains on PATH

```sh
python verify.py /workspace/scratch/obelisk/ends/final
node check-selection.cjs
```

Both exited 0. [Command log with versions, paths, flags and exit codes](evidence/commands.log) · [verification summary](evidence/verification.log) · [counts and certificate digests](evidence/results.json) · [selector check](evidence/selection.log).

1. Built the reference Rust evaluator with cargo build --locked and the collection's stand-in. The dictionary and all five reference example payloads matched after excluding the recorded kernel annotation.
2. Compiled the 20 upstream modules in dependency order using Lean 4.36.0 core. Ran each program through obelisk-lang run. Every original returned 0. Inverting just one prove/refute at a time returned 2, with exactly that judgment unsatisfied in each run.
3. The raw certify calls each returned 2 because StandardComplexity is absent in the isolated build. Used the same omission as the [language walkthrough](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/obl-20261223/obl/check.py#L113). The verifier requires a single occurrence and removes only the unused import line. It saves the resulting certificates under evidence and verifies them directly with Lean. Hashes of both forms are recorded. The checked files and the four supplemental files all returned 0 with warnings fatal.
4. Audited all 176 printed declarations. Thirteen depended on no axioms. The rest used only subsets of propext, Quot.sound and Classical.choice. No sorryAx occurred in these reports. The verifier rejects new placeholder proofs, native_decide and local axioms in the audited files. Classical.choice in a proof dependency supplies no runtime selector.
5. The optional [JavaScript check](check-selection.cjs), run with Node v24.22.3, exhausts the HTML model's 27 candidate policies, all 16 possible binary questions per policy and the first 12 positive counts. It syntax-checks the interface script. The general induction and uniqueness checks are in Lean. The page is an illustration and can be opened offline.

| Source | Judgments | Opposite verdicts rejected | Printed declarations |
|---|---:|---:|---:|
| [Junction.obl](Junction.obl) | 25 | 25 | [25](evidence/Junction.log) |
| [Roles.obl](Roles.obl) | 17 | 17 | [17](evidence/Roles.log) |
| [Incidence.obl](Incidence.obl) | 25 | 25 | [25](evidence/Incidence.log) |
| [Continuing.obl](Continuing.obl) | 24 | 24 | [24](evidence/Continuing.log) |
| [Paired.obl](Paired.obl) | 13 | 13 | [13](evidence/Paired.log) |
| [Contact.obl](Contact.obl) | 10 | 10 | [10](evidence/Contact.log) |
| [PortRead.obl](PortRead.obl) | 12 | 12 | [12](evidence/PortRead.log) |
| [Paths.lean](Paths.lean) | | | [5](evidence/Paths.log) |
| [Ends.lean](Ends.lean) | | | [18](evidence/Ends.log) |
| [Lines.lean](Lines.lean) | | | [16](evidence/Lines.log) |
| [Policies.lean](Policies.lean) | | | [11](evidence/Policies.log) |

## What was checked

- [The author register](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) supplies D7, F15, F20 and F22. The [recovered architectural discussion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/recovery-20261228/reports/Codex-recovered-passages.md#L862-L990) separates the sovereign unit from an unordered attachment pair. Distinct launches can share the same geometry.
- In the pinned fundamental-9d56c052 source, rust/src/dictionary.rs lines 654–684 defines ordered endpoints and composition. Lines 688–735 implement the integer bracket and witness. rust/src/engine.rs lines 787–815 check the declared case domain under right compositions. Lines 1214–1231 use incidence for compare on line cases. Lines 2013–2052 check the coordinate guard and report both operands. Cases in these experiments are closed where required, use small integers, and all distinct declared port IDs have nonparallel directions. No general equivalence between arbitrary port IDs and coordinates is assumed.
- lean/UnifiedDots.lean contains state_exists_iff_active_two_ends, quadratic_port_compilation, borel_comm_preserves_port, commring_witness_shared_port_discriminant and Covers. The actual nonzero shared-junction condition matters. The zero-commutator control in Contact is deliberate. [The earlier language development](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/obl-20261223/checks/Obl.lean#L1860-L1882) supplies the fixed-port difference calculation. Ends rederives the identities on rational vectors with the pinned el and proves the converse and inverse.
- The emitter gives specialized certificates. A successful coordinate composition certifies the outer constructor and the quadratic identity. A refusal checks the mismatched IDs or one-end collapse. The witness certificates test the nested square. Some inputs are materialized as lists. These checks do not verify the compiler or prove that the identity itself caused a call. Lines additionally checks all 24 evaluated paths and the equal ordered Junction results. Policies uses the actual generated transition tables, permission masks, full records and case lists of Continuing and Paired. Its quantifiers range over enabled deterministic choices on the declared states. No actor, origin label or trace log is silently included in the decoder.
- Each proof states its own quantifiers. The rational vector experiment is a realization of the line algebra. Scalar sampling is an explicit mathematical test outside the dictionary. The right-composition bank tests only that existing operation. No assertion about every architectural move follows from a one-operation bank.
