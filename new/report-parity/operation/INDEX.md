# Operation evidence

[Overview](README.md) · [Research index](../INDEX.md) · [Eight Claude pins](BRANCHES.tsv). This study continues `codex/report-parity-20261228-24d3d68` from `9f3354cfac913542a8dd9eb8fe0f952d71b1e78e`.

Run `python3 -IB verify.py /path/to/lean Fair` with Lean 4.36.0 and Python 3.10 or later. Omit the module for all top-level proofs. The [isolated runner](verify.py) takes prior modules from pinned Git objects, checks the mechanical [OnlyThoseTwo port](../access/FIRING.md), enforces warnings as errors, rejects placeholders and compares all dependency reports byte for byte. [Source comparison and proof scope](FAIR.md#source-comparison).

[Permission and eventual appearance](FAIR.md) · [Fair.lean](Fair.lean) · [15 reports](logs/Fair.log) · [rebuild](logs/fair.txt).

[Paired runs](TOGETHER.md) · [Together.lean](Together.lean) · [Return.lean](Return.lean) · [7](logs/Together.log) and [4](logs/Return.log) reports · [combined replay with `Return`](logs/return.txt).

## Native checks

[Five-role example](native/SYNC.md) · [Sync.obl](native/Sync.obl) · [SyncRows.lean](native/SyncRows.lean) · [32 judgments, 32 reversal controls and 49 reports](native/sync.log). Run `python3 -IB native_replay.py /path/to/obelisk-lang` with Lean 4.36.0 on PATH and the [archived stand-in build](../FIRST-SESSION.md). [The runner](native_replay.py) rebuilds the pinned dictionary before replay. Raw `run` passes. Raw `certify` exits 2 for missing `StandardComplexity`. The [shared verifier](../six/native/replay.py) checks that only that unused import is removed before Lean checks the exported proofs and the independent bridge. [Fresh log](logs/native.txt). No compiler correctness claim.

[Full partner coverage](TEN.md) · [FiveSpace.lean](FiveSpace.lean) · [kernel certificate](Data.lean) · [Ten.lean](Ten.lean) · [5](logs/FiveSpace.log), [1](logs/Data.log) and [9](logs/Ten.log) reports · [replay with `Ten`](logs/tenCore.txt). Run `python3 -IB certificate.py` to reproduce the finite input data in memory. The [native check](native/GATES.md) uses [Gates.obl](native/Gates.obl) and all ten columns of product replies, checked by [ten judgments, ten negative controls and 21 reports](native/gates.log). The native runner above now checks both examples with the same export limitation.

[Size and discrepancy bounds](MINIMA.md) · [finite audit](pairs.py) · [output](logs/pairs.txt). The general minima are hand proofs.

[First-act boundary](BOUNDARY.md) · [Boundary.lean](Boundary.lean) · [7 reports](logs/Boundary.log) · [combined replay](logs/all.txt). The two-assignment equivalence and the impossibility of a reader in the ten-position example are formal. The criterion for families of assignments follows by the indicated set argument.

[Exact cost of distinguishing two inputs](COST.md) · [Distance.lean](Distance.lean) · [PathCost.lean](PathCost.lean) · [Walk.lean](Walk.lean) · [Exact.lean](Exact.lean) · [6](logs/Distance.log), [7](logs/PathCost.log), [8](logs/Walk.log) and [7](logs/Exact.log) reports · [combined replay](logs/all.txt). The path criterion and persistence are formal. The unbounded family and density interpretation are by hand.

[Only one independent choice remains](LAST.md) · [Last.lean](Last.lean) · [Prefix.lean](Prefix.lean) · [3](logs/Last.log) and [5](logs/Prefix.log) reports · [replay](logs/all.txt). [Finite elimination](rank.py) · [44 gates](logs/rank.txt) · [proof generator and recipe check](prove_rank.py). [Last.obl](native/Last.obl) · [replay and reversal controls](native/last.py) · [results](native/last.log). The [native runner](native_replay.py) now covers all three examples.

[Every individual is one act away](READY.md) · [Immediate.lean](Immediate.lean) · [Ready.lean](Ready.lean) · [6](logs/Immediate.log) and [6](logs/Ready.log) reports. The bound of seven and the two orders at every stage from 44 are formal. Uniform growth is a hand consequence.
