# Obelisk

Obelisk studies how a distinction becomes a computation, what a record must retain for reuse, and what each additional observation costs. The first example starts with four cases and asks whether a retained bit determines the answer after an allowed turn.

**[Start here](START-HERE.md)** · [Dependency atlas](canonical/ATLAS.md) · [Claims and proofs](canonical/registry/THEOREMS.md) · [Audit coverage](canonical/AUDIT.md)

[Continuous ports and higher fusion](canonical/PORTS-AND-FUSION.md) connects the original real transport and C76 proofs to the resolution walls and the eight-dimensional spin annulus.

## Run the four-case example

Install Git, Python 3.12, Rust/Cargo 1.88.0 and a system linker. For setup commands, see the [boot guide](canonical/BOOT.md).

```sh
git clone --branch main --filter=blob:none --sparse https://github.com/WILLxORxBILLY/obelisk-everything.git
cd obelisk-everything
git sparse-checkout set canonical 20261222-repo-obelisk-obl-foundations/fundamental-9d56c052
python3 -I canonical/tools/boot.py
```

The archived Rust engine finds two cases with the same record and different answers, synthesizes a repair using one additional bit, and derives three classes for reversible reuse. The build supplies two missing v8 interfaces through a documented substitute.

For the [109-return experiment](canonical/registry/THEOREMS.md#u26), run `python3 -I canonical/tools/temporal_probes.py`.

Follow [Core XCI through CXVII](canonical/CONTINUATIONS.md), the [J8 orbit check](canonical/registry/THEOREMS.md#u31) and earlier concordance results in the [claim registry](canonical/registry/THEOREMS.md). For a guided lookup by claim or research branch, see [Explore the registry](canonical/EXPLORE.md). The [audit](canonical/AUDIT.md) records the latest reviewed sources and remaining gaps.

For new work, start with [historical definitions and evaluator differences](canonical/FOUNDATION-REVIEW.md), [controllers and receiver access](canonical/RECEIVERS.md) or [recovering a Lean project](canonical/MODULES.md).
