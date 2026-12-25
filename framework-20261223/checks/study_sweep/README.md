# Study proofs against the existing Obelisk corpus

Agent-written, Dec 25. `sweep.py` compiles every `.lean` file in the 25 study folders the chain cites (`targets.txt`, 331 files). It compiles them against the built v6 corpus (core and Analysis, Lean 4.36.0, Mathlib v4.36.0), resolving each import first to a sibling file and then to the nearest same-named file in the collection.

**Result:** 92 compile with no errors and no `sorry`. 78 fail and 161 have an import that cannot be resolved (`by_study.tsv`, `by_file.tsv`).
- The failures are missing names, not failed proof steps. Most are names from the v7 core: `Obelisk.Readings.*`, `Obelisk.One.Axiom`, `Obelisk.BinarySign`, `OneLaw` (v7's `UnaryOther`), `ObeliskV6.Bridges.ExchangeSelectors`, `ReturnRecovery`. Some come from a same-named file in another folder.
- The unresolved imports are mostly `StandardComplexity`, which needs v7's `ObeliskV6.Analysis.Record.PanelCost`, and modules that are not in the collection.
- The v7 core is not in the collection (only 7 of its files are, under `obl-foundations/sources/obelisk-v7`). It is probably on the Mac mini.

**Key study proofs that compile:**
- `gamma-half-01a2913b/Probe.lean` (the half law);
- `axiom-return-1220/Probe.lean` (the cone from two replies);
- `port-holonomy-3e80/Port.lean` (the First Mark Theorem);
- all four `gamma-necessity-01a2913b` files;
- `context-1220/Encounter.lean`, and the `wiring-01a290db`, `clocks-29078`, `interference-29078`, `five-01a290db` and `endogenous-285a9` proofs;
- 4 of 5 `gamma-reduction`, 3 of 6 `witness-29078`, and 27 of 48 `admissible-operations` files.

**Rerun:** `python3 checks/study_sweep/sweep.py WORK REPO`, after `checks/build_v6core.sh WORK` and `checks/build_v6root.sh WORK`.
