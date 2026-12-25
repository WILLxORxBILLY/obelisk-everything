# Study proofs against the existing Obelisk corpus

Agent-written, Dec 25. `sweep.py` compiles every `.lean` file in the 25 study folders the chain cites (`targets.txt`, 331 files). It compiles them against the built v6 corpus (core and Analysis, Lean 4.36.0, Mathlib v4.36.0), resolving each import first to a sibling file and then to the nearest same-named file in the collection. Each study folder gets its own cache, so two folders' different `Persistent.lean` cannot collide.

**Result:** 94 compile with no errors and no `sorry`. 76 fail and 161 have an import that cannot be resolved (`by_study.tsv`, `by_file.tsv`).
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

**One more with one added import.** `gamma-logic-01a2913b/Probe.lean` uses `OneLaw.Law`, `OneLaw.shift` and others but imports only `Obelisk`. These names are defined in `3-studies/otherness/Obelisk-Logical-Calculus/one-law/Other.lean`, which imports only v6 modules. In a scratch copy with `import Other` added, the probe compiles with no errors. All 11 of its theorems check; `generates`, `intrinsic` and `no_unary` use no axioms. So 95 of 331 compile once that one import is added.

**What blocks the rest.** I searched the five Codex recovery zips (MASTER, the 1.69 GB and 3.26 GB additions, `Obelisk-Otherness-Collected-2148`, `obelisk-theory-main`). None has `Obelisk.Readings.*`, `UnaryOther`, `ExchangeSelectors`, `ReturnRecovery`, `BinarySign` (v7), `One.Axiom` or `PanelEntropy`. `StandardComplexity` needs `PanelCost`, which is in the collection. But `PanelCost` needs `Obelisk.Readings.OneOther` and `PanelEntropy`, which are not. So the remaining files wait for the v7 core.
