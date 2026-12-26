# Open work, best first

Agent-written, Dec 25, 2026. Each item says what to do, why, and what "done" looks like.

1. **Rerun against the real `obelisk-core` when the Mac mini is back (about Jan 1).** Replace `tools/obelisk-core-standin` with `obelisk-v8/rust/crates/obelisk-core`. Then run `tools/run_all.sh`. Done when every `.obl` file passes on the real crate, or each difference is explained.
2. **Fold in the Mac mini's newer work.** That machine holds material newer than the collection. Read it newest first and update `FRAMEWORK.md`, `CHAIN.md` and `STATUS.tsv` wherever it moves a step. Done when every newer file has been read and either cited or marked as not bearing on the chain.
3. **Build the rest of the existing Lean corpus and map it to the chain.** Done Dec 25: the v6 core and Analysis layer build in full, and 94 of the 331 cited study proof files compile against them (95 with one added import). Next: get the v7 core from the Mac mini (most remaining study files need it), then rerun `checks/study_sweep/sweep.py`; also sweep the remaining (uncited) study folders. Palomar done Dec 25 (18 of 18 modules). For each, record whether it builds and which chain steps its theorems prove. Done when every Lean package in the collection has a build result and a row in `STATUS.tsv`, or a stated reason it cannot build.
4. **Done Dec 25:** the last two candidate rows are recomputed (`checks/Extension.lean`): the repeated crossing passes on 0 of 119 first moves, and the least wiring extension picks policy 31, with every source number matched.
5. **Partly done Dec 25:** 14 `#eval` results are now kernel theorems (`checks/*Kernel.lean`, `decide +kernel`, at most `propext`). Wiring's viable set and 29 classes are now proved by certificate (`checks/WiringCert.lean`). The 3-input cost spectrum is proved too (`checks/CostCert.lean`), and the group closure is covered by `Symplectic.lean`. Fpolicy and Candidates are proved too (`checks/PolicyCert.lean`, Dec 26). The sensor count in Reduce is proved too (`checks/SensorCert.lean`). Still only `#eval`: step 19 on 4 and 5 points (all permutations), which needs a general proof, not a bigger computation.
6. **Done Dec 25:** `sign_antisymmetry` is now proved with no axioms at all, by reducing it to a 4 × 4 × 2 × 2 table the kernel decides (`sign_core`).
7. **State more steps in `.obl`.** Step 22 could be partly stated with `compile` and `turn` transforms on profile spaces, and step 36 with a message column. Done when each "outside" step in `chain-obl/README.md` is either written in `.obl` or has its reason confirmed.
8a. **The open datum is A1, not the start (steps 56–59).** In the pure fragment the start is one pair and stays one pair. A second pair, and with it the quarter turn, comes exactly when an admitted interaction discloses a trace (F13 O13.1; F21's `view` belongs to the formulation, F12). Step 60 forces the bare case: the witness is a record (F15, F20), so one pair. What remains is whether a formulation supplies `view` (F12, F21). That belongs to a formulation, not to the bare frame. The physics steps that need two pairs are statements about such formulations.
8. **Done Dec 26:** the other session's firing-rule Lean files are rechecked (`checks/firing/`), and `CHAIN.md` steps 50–55 restate the rule on Billy's decisions 1–4. Open: the order in which positive pairs fire, since other turns do not commute.
8b. **Settle the open register questions with Billy.** Which `.obl` words are final (31 or 32; whether `model` stays); whether the constant is primitive, as the language treats it, or derived, as step 2 allows; and what supplies the firing (step 50). These are his calls.
9. **Watch the Drive.** New syntheses kept arriving through Dec 23. The newest read is `PUBLIC-RECORD-AND-INVARIANT-RECOVERY.md` (Dec 23 21:15 UTC); nothing newer existed at Dec 24 12:20 UTC.

## Standing rules for anyone continuing

- Cite every claim with the exact quote, file path and date. Mark your own reading as yours.
- Write each new check as a file under `checks/` or `chain-obl/` with its log, add a row to `STATUS.tsv`, and make sure `tools/run_all.sh` runs it.
- Never edit collected files. Scratch work goes outside the repo.
- Prefer stating a step in `.obl` and having `obelisk-lang` decide it. Use Lean for what the language cannot state, and say so.
