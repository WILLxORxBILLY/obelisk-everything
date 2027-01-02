# Pack I-older-rest-009

## What this pack is

Machine output from one repository task in `obelisk-theory`, dated 2026-10-27. The task is "tracker #41": narrow what the document checker reads. The files are command logs: checker runs, test runs, tampering controls, before and after. All of it is AI or program output. Nothing is typed by Billy. It is before Nov 26, so take it with a huge grain of salt.

## What it says the algorithm is

It does not say. There is no procedure, loop, start condition or finish condition. Nothing on charge, otherness, the cone, force, recovery, the record test or the language turned up.

What it does show is the outline of the theory document at that date. Its sections cover what the model represents, a local reference, cells and state and observation, a reference geometry, "Activation: L2", the interior, and work and governing dynamics (004, 028). The checker required two statements in the reading text: an agent remains attractor-based, and a mean need not be an admissible cell position (003).

The one piece of math shown is the interior I(sigma): points where B(q, place(c)) is at least 0 for every cell c in sigma (005).

## What it adds, changes or corrects

- "Expressions" gave way to "cells" in section headings (001, 002). This is a possible origin point for later wording about cells.
- In the interior formula, place(e) was corrected to place(c) (005). This was a leftover from the rename.
- Section 3 was edited again later the same day (006). One math token was added. A first version failed its own test (026).
- A hypothesis list H-001 to H-017 existed, all unapproved in the register (008-016). Ideas include: no free shrink; stigmergy makes shrinking persist; a cycling reference makes L3 swing; enclosing agents change more slowly; a determining local axiom; Obelisk L3 optimal dynamics. H-016 is marked refuted. H-017 is marked insufficient evidence (015, 016). The log gives only file names and status, not the statements or the evidence.
- The checker was tightened after two review findings and one recheck (007, 024, 025). It still does not enforce the document pin from the command line (023).

## Does anything run

A Python package ran its tests: 181 passed, 1 failed, 2 skipped (021). The failure was an installed "window --example" command (022). The logs do not show what the package computes. All the other runs check documents: headings, hashes, links, math rendering. A PASS means the text is unchanged or well formed. It does not mean the theory is true (027).

## Failures that remain in these logs

- The claims register was stale (018).
- Two Lean files (NeverRaisesInstances) were present but unlisted on the shared worktree (017). They looked like another session's uncommitted work; that is my inference.
- Many Python checker tests errored because they needed `../experiments/register`, which is outside this repository.

## Contradictions

None of substance. Some old hashes "PASS" when tampered with. That is by design, because newer pins supersede them (027).

## Pointers to things not here

The hypothesis records under `experiments/register` in a separate "canonicle" checkout (029). Also `theory/THEORY.md`, `theory/CLAIMS.jsonl`, the Lean proofs, and run folders named flow-test-v5, ident-test-v5, lean-drawings, theory-place-fix, expression-residue and ratification-reader. Those names appear only in git status lines. Some may be in other packs.

## What I did not read

The pack is highly repetitive. I read lines 1-450 as written. For the rest I read a version with repeated lines removed after masking paths, times and hashes. Very long lines there were cut at about 900 characters; most are lists of checker error messages or git status entries. So repeated rows and the tails of long rows were not read one by one. I searched the raw pack for key terms and file paths.
