# Brief: the theorist's check of the candidate sharpenings (tracker #163)

Agent-written 2026-11-11 by the worker Claude Code session on branch `claude/activation-l2-answer-0de6a4`. This session is not lead and adopts nothing. It belongs to tracker #163 (the structure-methods exploration); a separate number is the lead's to file if it wants one.

## Whose word started it

Will, typed in this session after the findings were reported (not yet in the ledger): "do the theorist check now."

## What is to be checked

`records/runs/20261111-structure-methods/FINDINGS.md`, section 2 ("Candidate sharpenings of the records") and section 3, hold about twenty-five statements derived by literature sweeps. They are candidates. None has been checked by a theorist, and unless a Lean record is named none is in Lean. Your job is to check them as a theorist: decide which are true as stated, which are true only after correction, and which are false, and prove what is true.

Read first: that FINDINGS.md (whole), its two reviews (`review-A.md`, `review-B.md` in the same folder: they contain exact counterexamples and corrections already found), the sweep section behind each candidate (named in FINDINGS), and the conjecture records and Lean they concern, on branch `claude/session-e13cf057-20261111`: `git show "claude/session-e13cf057-20261111:theory/conjectures/<name>.md"` and `git show "claude/session-e13cf057-20261111:theory/proofs/lean/Obelisk/<Module>.lean"` (quote the ref exactly like that; record the commit with `git rev-parse claude/session-e13cf057-20261111`). Records: C-040 to C-047, C-049 (memory from the loop), C-050 (balanced or driven). C-049 and C-050 already prove some of this; do not redo what they prove, cite them and check the candidate against them.

## What a check must produce, for each candidate in your group

1. **The statement, made exact.** Objects, hypotheses, conclusion. If the candidate is vague, give the strongest exact statement that is true and say what was changed.
2. **A verdict**: TRUE AS STATED; TRUE WITH CORRECTION (give the corrected statement and what was wrong); FALSE (give an exact counterexample); or NOT CHECKABLE HERE (it rests on a cited theorem you cannot verify from first principles in reasonable length: say exactly which theorem and what would be needed).
3. **A proof.** On paper first, complete. Then in Lean wherever it is feasible in reasonable effort. Elementary statements about finite sets of places, real functions and matrices should be done in Lean. Where a Lean proof is not feasible, say why and leave the paper proof.
4. **An exact numerical check** where one applies (rational arithmetic; Python standard library only; no installs), kept as a small script beside your file.
5. **What it does and does not give the record**: the precise way the record's text could be sharpened, stated as a proposal for the lead and for Will. You change no record.

## Lean: how

- Write Lean files only in `records/runs/20261111-theorist-check/lean/`, one file per group named in your prompt. **Do not write anywhere under `theory/`.** These are candidate checks kept outside the theory tree; moving any into it is the lead's decision.
- Check a file with `sh records/runs/20261111-theorist-check/leancheck.sh records/runs/20261111-theorist-check/lean/<File>.lean`. It compiles against the library already built in the main checkout, reading it only (Lean 4.34.0 with Mathlib; the Obelisk modules available include SurfaceLoop, SurfaceBook, InteriorStore, DriftDiffusion, DriftDiffusionConvergence, MediumWalk, WaveOnLattice, FieldReadings, CastGeometry, PlaceLattice, LatticeDynamics, CoupledMemory, BalancedOrDriven). A compile takes about half a minute or more. Exit status 0 with no `error` lines means it checks. `lean/Smoke.lean` is a working example.
- You may `import Mathlib` pieces and `import Obelisk.<Module>` to state results on the theory's own definitions. Prefer the theory's definitions to fresh ones; where you add a definition, mark it `ADDED candidate encoding, adopts nothing`.
- No `sorry`, no `axiom`, no `native_decide`. End each file with `#print axioms` for every theorem you rely on; only `propext`, `Classical.choice` and `Quot.sound` may appear. Report the output.
- Do not run `lake` in any checkout. Do not build, edit, stash or commit in the main checkout; reading it is fine. No downloads, no installs.
- If the built library lacks a declaration you need because the main checkout is on a different commit from the branch, say so and work from what is there.

## Limits (binding)

- Nothing is read as activation or given as its measure. No meaning for the held items: the third reading (L3), its product with activation, the room around the cone, the density line, the "approached but never reached" hypothesis.
- No law of change is chosen or recommended. Where a candidate needs an added law (for example a relaxation law near the loop's switch), state the result as "if this law is added, then", and say the records have no such law.
- Nothing is built on a pairing or an angle between points taken from A. A cell is a fixed place. Nothing in the theory requires a human or financial domain; make no claim about any market.
- A result about another system is never evidence about the theory. A Lean proof here verifies only the stated proofs under the stated assumptions; it adopts nothing.
- No web. No commits. No edits to theory text, approvals, the claims list, `CLAUDE.md`, `.claude/agents/`, the ledger, `STATUS.md` or the tracker. Do not open other sessions' folders or any file whose name suggests a key.
- Subagents on Opus 5.5 or Sonnet 5.5 only.

## Output

One report per group: `records/runs/20261111-theorist-check/T<n>-<name>.md` (agent-written; tracker #163; the commit read), one section per candidate following points 1 to 5, then a summary table (candidate; verdict; proved on paper; proved in Lean with theorem name; not proved), then what you did not check. Lean in `lean/T<n>_<Name>.lean`. Scripts beside the report. End your report to the session with the verdicts in brief, every statement in FINDINGS.md that is false or needs correction, the `#print axioms` output, and `STATUS: done | done, not run: <what> | blocked: <on what>`.
