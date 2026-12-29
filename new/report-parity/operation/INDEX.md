# Operation evidence

[Overview](README.md) · [Research index](../INDEX.md) · [Eight Claude pins](BRANCHES.tsv). This study continues `codex/report-parity-20261228-24d3d68` from `9f3354cfac913542a8dd9eb8fe0f952d71b1e78e`.

Run `python3 -IB verify.py /path/to/lean Fair` with Lean 4.36.0 and Python 3.10 or later. Omit the module for all top-level proofs. The [isolated runner](verify.py) takes prior modules from pinned Git objects, checks the mechanical [OnlyThoseTwo port](../access/FIRING.md), enforces warnings as errors, rejects placeholders and compares all dependency reports byte for byte. [Source comparison and proof scope](FAIR.md#source-comparison).

[Permission and eventual appearance](FAIR.md) · [Fair.lean](Fair.lean) · [15 reports](logs/Fair.log) · [rebuild](logs/fair.txt).
