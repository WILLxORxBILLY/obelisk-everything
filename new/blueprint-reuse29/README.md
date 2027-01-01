# Blueprints 29 and 30 · The price of reuse

Continuing [28](../blueprint-incidence/README.md) at `3715d7ccca74d20d581dd4c8623802b26e3f0c5d`. Start with the [compiler theorem](REPORT-30.md) or [the scalar α theorem](../blueprint-unary/proof/Reduction.md). [Replay instructions](REPLAY.md) · [downloads](delivery/) · [interactive wiring and conditioning](visual/index.html) · [interactive quota experiment](../blueprint-unary/visual/index.html).

**Two answers.** Exact complete cross-hit totals are #P-complete for unary quotas under nonadaptive polynomial-time Turing reductions. Independently selected binary labels with linear taps have a polynomial unweighted decoder even under persistent reuse. Three choices at a fixed interval suffice for parsimonious circuit counting when arbitrary saved choices can be reinstated. A single optional wiring link with charged retained labels realizes the same test.

**Working compiler.** [Discover](compiler/receiver.py) → [eliminate keyed periods](compiler/orbits.py) → [generate the shared trellis](compiler/shared.py) → [emit native arithmetic](compiler/native.py) → [recover the original labels](compiler/codec.py). A separate [constructor](compiler/gate.py) emits the hard family. The sufficient certificate is polynomial generated width. Canonical maximality concerns the stated period-removal operations. The hardware source, permission to replay held labels, finite control and observed targets are inputs.

| Obligation | Proof and checks |
|---|---|
| Original architecture, native archives and reconstruction limits | [Lineage](lineage/README.md), [comparison payloads](lineage/raw.sha256), [oldest native replay](lineage/archive.tsv) |
| Reproduce from attainable routes | [Exchange theorem](wiring/README.md), [cycles](wiring/cycles.json), [return plate](visual/wiring.svg) |
| Count, support, parity, exact mass and Force | [JSONL compiler](compiler/run.py), [comparison against literal playback](compiler/fixtures.log), [all-target replay](compiler/shared.log) |
| Adversarial controls | [Rust](rust/README.md), [gate](compiler/gate.log), [reversal](compiler/codec.log), [interval plate](visual/compiler.svg) |
| Kernel verification | [D1–D7](pins/), [F1–F22](../blueprint-transfer/pins/spec/), [Lean contracts](lean/README.md), [unique extension](compiler/Gate.lean), [Core wire log](evidence/core.json) |
| Execution and accounting | [Generated programs](native/), [measured costs](measurements.jsonl), [assumptions and asymptotics](REPORT-30.md#3--minimum-repair-and-resources) |

The book references, 1,597 supports and historical 452,954 comparisons have different provenance. The original 97/114-page editions and event list were not recovered in full. The new matched-size corpus and exhaustive checks are identified reconstructions. Physical activation is outside these finite programs.
