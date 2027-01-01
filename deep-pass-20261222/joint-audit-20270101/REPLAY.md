# Replay bundle for the joint audit

Every command below is read-only on the repository except the logs it writes. Run from the repository root unless a step says otherwise. The committed logs in `../tools/` are the runs this audit reports; each ends with PASS.

1. **Fetch the pinned commits.** `git fetch origin` the commits the handoff names (the list is in `../tools/joint_audit_sources_check.log`, section 1), and the peer branches `refs/heads/claude/*`, `research/joint-acquisition-frontier-20261231` and `research/correspondences-d92abba-9cb43c`.
2. **Source coverage.** `python3 -I deep-pass-20261222/tools/joint_audit_sources_check.py > deep-pass-20261222/tools/joint_audit_sources_check.log` (about a minute). Sections 1 to 4 are fixed by the pins; section 5 lists the peer heads at run time, so it changes as peers push.
3. **Contact algebra.** `cd deep-pass-20261222 && python3 -I tools/coherent_contact_check.py > tools/coherent_contact_check.log` (about 2.5 minutes; exact integers, no randomness beyond a fixed seed for the local signs in part 5).
4. **Lean.** Install the toolchain with elan (`elan toolchain install leanprover/lean4:v4.15.0`), then `python3 -I deep-pass-20261222/tools/joint_lean_replay.py ~/.elan/toolchains/leanprover--lean4---v4.15.0/bin/lean <an empty scratch folder>` (about 3 minutes). It takes each Lean file from its pinned commit with `git show`, screens it, compiles it and prints every theorem's axioms.
5. **Quotes.** `cd deep-pass-20261222 && python3 -I tools/joint_audit_quotes_check.py > tools/joint_audit_quotes_check.log`. The records it relies on are checked at their sources by `tools/backfill_quotes_check.py`, which needs `BACKFILL_DRIVE_DIR` set to a folder with copies of the Drive files that `DRIVE-SOURCES-FOR-QUOTES.tsv` and `backfill-20261231/EVENING-DRIVE-FILES.tsv` list.
6. **Rebuild the pages.** `cd deep-pass-20261222/joint-audit-20270101 && python3 -I build_dag.py && python3 -I finalize.py`, then `sha256sum -c SHA256SUMS`.

**Not part of this replay:** no `.obl` program is run (every native run in the releases is reported by its release); the proofs' own JavaScript replays are not run (step 3 reproduces their numbers with separate code); Lean files that need Mathlib are not built.
