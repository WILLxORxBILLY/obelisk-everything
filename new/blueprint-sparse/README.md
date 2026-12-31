# Blueprint 14 · Issuing an interaction and remembering where it occurred

[Report](REPORT-14.md) · [Execution and undo atlas](visual/index.html) · [Cost ledger](ACCESS.md) · [Replay](REPLAY.md) · [Field and rank proofs](moments/README.md) · [Lean](lean/README.md)

A returned bit controls a preissued follow-up. The same live state also admits termination. Fixed linear measurements of one unknown positive displacement need ten bits for 63 independent sites. Direct paired access to the before and after values needs six for the site alone. Neither authenticates substituted wiring.

|Study|Programs and source|Evidence|
|---|---|---|
|Return, agency and stopping|[Stop](native/Stop.obl), [Act](native/Act.obl), [Halt63](native/Halt63.obl), [cuts](cuts.py)|[Flips](evidence/cuts.log), [schedule proof](lean/Schedule.lean)|
|Installed capture and feedback|[Machine](machine.py), [native compiler](native.py), [Rust executor](check.rs)|[Ten cases](evidence/native.log), [tape](evidence/tape.bin)|
|Packet handoff|[Linker](bridge.py), [placement](placement.py), [Rust](installed.rs)|[Native checks](evidence/bridge.log), [placement](evidence/installed.log)|
|Paired monitor and two-site decoder|[Circuits](extra.py), [field program](moments/moments.rs)|[Grid and moments](evidence/extra.log), [decoder](evidence/decoder.bin), [Rust](evidence/rust.log)|
|All components|[Verification](verify.py), [program directory](native)|[Full native replay](evidence/recomputed.log), [Lean dependencies](lean/axioms.txt)|

This directory is the isolated change from [Blueprint 13](../blueprint-reference/REPORT-13.md) at `4612506b8e35fbcd73c82e186bb8be203c27221f`. The original grammar, compiler and foundational files are unchanged.

