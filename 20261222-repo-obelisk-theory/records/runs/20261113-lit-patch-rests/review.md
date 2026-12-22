# Review: a lit patch rests, N2 in Lean (tracker #208)

Agent-written 2026-11-13 (UTC) by starscream, the independent reviewer. I am not the owner (alpha-trion wrote the module and the run folder; the head session `b7231f99` did the registrations), and I changed none of the files reviewed. tracker #208.

**What was reviewed.** These files are uncommitted in the head's working copy `.claude/worktrees/head-b7231f99` (branch `claude/head-b7231f99-20261113`, HEAD `d6b238ae` = `main`). The module, its check file and this run folder are untracked. There was no commit to review, so this verdict is tied to the sha256 hashes at the end. It holds for a later commit only if that commit's files have the same hashes (finding 6).

## Verdict: pass with changes

The Lean passes on every count I could check without `lake build`:

- The module compiles with no errors and no warnings.
- The source has no `sorry`, `admit`, `native_decide`, `axiom` or `instance`.
- My environment scan of the module finds exactly 30 added declarations, all in `Obelisk.LitPatchRests` and none outside it. Those 30 are exactly the names in `check/LitPatchRestsAxioms.lean`.
- Each of the 30 depends only on `propext`, `Classical.choice` and `Quot.sound`. My axiom output is byte-identical to `axioms.log`.
- No existing Lean file changed. `ConeFolds.lean` is identical to `main`.

The main theorem says what the module's docstring and the claim-map note say it says. It says nothing about lasting, stability, runs, two-levelness or uniqueness. It matches the statement assessed for tracker #206 (READINESS.md section (b)) exactly, and adds `e = liftB … (patchNum … e)`. The three exact fractions in RESULTS.md are right, and so are the registrations. `check_proofs.py` passes.

The changes are all to plain words in RESULTS.md and the notes:

- RESULTS.md says no difference weakens N2. That is not right against the hand-off's own wording (1).
- One sentence claims progress on C-068's question about gains, which this result does not bear on (2).
- Two sentences drop the condition that ties the scale to the number of cells (3).
- One word suggests lasting (4).
- One explanatory sentence is wrong about where a dark cell's arrivals come from (5).

None of these touches the Lean.

## Findings

**1. Change. The result is narrower than the hand-off's N2 in one respect, and RESULTS.md says no difference weakens N2.**
- The hand-off's N2 says the two-level map sends the rectangle (Bs ∈ [9, 93/10], Bb ∈ [0, 1/100]) into itself, "so it has a fixed point there". A fixed point of the two-level map is a resting state with two levels.
- `lit_patch_rests` gives a resting state whose patch numbers lie in the n-cell box between `L` and `U`. It does not say that state has two levels. RESULTS.md says this itself under "Against the hand-off" and "What is not proved". The head's brief forbade claiming two levels.
- So the Lean is exactly the #206 statement and narrower than the hand-off's wording. RESULTS.md finding 4 ("none weakens N2") should say so.
- *Suggested, RESULTS.md finding 4:* "…; against the hand-off's wording the result is narrower in one respect: N2's fixed point is a fixed point of the two-level map, so the resting state it names has two levels, and this result does not say that. It is exactly the statement as assessed for tracker #206 (READINESS.md (b)), with `e = liftB … (patchNum … e)` added."
- The thirty-first count notes in `theory/proofs/CLAIM-MAP.md` and `theory/formalization/LEAN.md` say "its statement is item N2 of the second exploration's hand-off". Add "as assessed for tracker #206 (without N2's claim of two levels)".

**2. Change. The C-068 sentence claims progress on which gains have such states.**
- RESULTS.md, "Layers kept apart", says: "It answers part of C-068's limit 'which gains above four have such states': at gain 480/11 they exist on every lattice of 88 cells or more."
- Gain 480/11 is C-068's own gain. Its example `ex_fixed` and `ex_four` is at that gain, loss 120/7 and `kEff 4 (1/4) 1 = 1` (`ex_kEff`). So C-068 already shows that this gain has such states, and N2 says nothing about any other gain.
- What N2 adds is lattice size, at C-068's loss and gain with the scale tied to the cell count.
- *Suggested:* "It does not bear on C-068's limit 'which gains above four have such states': 480/11 is C-068's own gain. What it adds is that at C-068's loss and gain, with the scale tied to the number of cells (sc·n·κ = 1), such states exist on every lattice of 88 cells or more."
- The hand-off's N2 has the same sentence. That is for its owner (tracker #195) and outside this review.

**3. Change. Two passages drop the condition that ties the scale to the number of cells.**
- The theorem needs `kEff n sc κ = 1`. At C-068's own `sc = 1/4` and `n = 88`, `kEff` is 22 and the theorem says nothing. READINESS.md (b) raised the same point against the hand-off.
- The module header's plain-words section states the condition, and so does the claim-map note.
- The first passage is RESULTS.md, "The picture first": "take any surface of 88 cells or more, at the same loss and gain". *Suggested:* add "with the scale tied to the number of cells (sc·n·κ = 1, for instance sc = 1/n)".
- The second is the module's title line, "on every lattice of 88 cells or more". *Suggested:* add "(the scale tied to the cell count)". This is a docstring edit and changes no statement.

**4. Change. "The shape that survives" reads as lasting.**
- RESULTS.md, "The picture first", line 49. The module, the brief and RESULTS.md's own "What is not proved" all say nothing is claimed about lasting.
- *Suggested:* "The resting shape is a bright patch on a nearly dark surface, not a level state".

**5. Change. "A dark cell hears almost only from other dark cells" is wrong about amounts.**
- It is true by count of places: at most one place in 88 is shared with a lit cell. It is not true of the amount arriving.
- I took the box's top resting state by iterating the two-level map from `U`. These are floats and my own check, not Lean. At f = 1/88 it is at about (9.1694, 0.00818), and about 54% of a dark cell's arrival comes through places it shares with lit cells. At f = 1/1000 it is about 98%.
- What keeps a dark cell below 1/100 is that its whole arrival is small and the family's reply is close to quadratic near zero. The lit contribution is not small next to the dark one.
- *Suggested:* "Most of a dark cell's places are shared with other dark cells, which answer almost nothing, and at most one in 88 is shared with a lit cell; together they keep its arrival so small that it sends back less than 1/100 (at most about 0.00993)."

**6. Note. The review is tied to hashes, not a commit.**
- My standing rule is to review committed versions only. The head's brief scoped this review to the uncommitted working copy, so the verdict is tied to the hashes below.
- When these files are committed, compare the committed files' sha256 with the list below and name the commit in the tracker's REVIEWED comment. Any file that differs needs a recheck of that file only. The fixes for 1 to 5 will change RESULTS.md, the two count notes and the module docstring. Those are prose changes, so a recheck of those lines is enough. Rebuild only if a Lean statement or proof line changes.

**7. Note. The module has not been through `lake build`, and the check file has not been compiled as a file.**
- Compiling with `lake env lean` against the main checkout's built oleans elaborates and kernel-checks every declaration. But no `.olean` exists for the module, `check/LitPatchRestsAxioms.lean` has never been run as a file, and the four new lines of `reproduce.sh` have never run.
- RESULTS.md says this (its item 5). No registration claims otherwise. No record should say "built" or "rebuilt here", as the C-077 STATUS bullet does for its module, until `lake build Obelisk.LitPatchRests` and `lake env lean check/LitPatchRestsAxioms.lean` have run.
- I tested `check_proofs.py` on a scratch copy of the tree:
  - Removing the `#print axioms` line for `surf_nonneg` fails it, as it should.
  - Removing the line for the generated `lit_patch_rests_of_kEff._proof_1_2` still passes, because the script requires theorems only.
- So the generated names are confirmed only by my environment scan until the first real run. A missing name would make that run fail loudly.

**8. Note. "Exactly one resting state … that is not level" undercounts C-068.**
- RESULTS.md, "The picture first", says that before this proof the records had exactly one such state. C-068 records four (`ex_four`), which are one state up to relabelling the cells.
- *Suggested:* "one example, up to relabelling the cells (C-068's four states)".

**9. Note. "Greatest resting state" describes the proof's choice of state, not the theorem.**
- RESULTS.md, finding 4 and "Against the hand-off": "the resting state found is the box's greatest resting state". This is true of the state the proof constructs (`gfpBox`). The theorem's `∃` does not state it.
- *Suggested:* "the proof's witness is the box's greatest resting state; the theorem does not state this".
- If N2's two-level form is wanted later, there is a cheap route:
  - Relabelling cells within `S`, or within its complement, fixes the box and commutes with the surface map (`surf_perm`).
  - The greatest resting point in the box is unique, so relabelling must fix it.
  - So it has two levels.
- This is not proved here, and none of the findings asks for it.

**10. Note. "Where the patch sits and how its cells are spread is free" says less than it seems.**
- It is true. But it holds because the surface map treats every pair of cells alike (`surf_perm`; C-068's sum over all cells). In this encoding there is no neighbourhood on the surface, so it is not a finding about where patches sit on a real surface.
- *Suggested:* add "(the surface map treats every pair of cells alike, so position means nothing in this encoding)".

**11. Note. The claim-map note's "9/0" reads as a fraction.**
- `theory/proofs/claim-map.json`, the `Obelisk/LitPatchRests.lean` note: "between the sendings built from 9/0 and 93/10 and 1/100 on and off the lit cells".
- *Suggested:* "between the sendings built from 9 on and 0 off the lit cells and from 93/10 on and 1/100 off them".

**12. Note. Two pointers.**
- The hand-off is not on `main`. `claude/thought-experiments-2-93752d` is not an ancestor of `main`, and its tip is `da7178eb`. RESULTS.md and the module header name the branch but not the commit. The two count notes name neither.
- *Suggested:* add "(on branch `claude/thought-experiments-2-93752d` at `da7178eb`, not on `main`)".
- RESULTS.md, "Layers kept apart", says: "No file in `theory/` outside the two new Lean files was touched". That was true of this run. The head's registrations have since touched `theory/proofs/CLAIM-MAP.md`, `claim-map.json`, `reproduce.sh` and `theory/formalization/LEAN.md`.
- *Suggested:* add "by this run (the head's registrations are separate)".

## The substance, checked

**Not level for every admissible n, m, S: yes, proved.**
- From `1 ≤ m` and `88·m ≤ n`, `S` has a lit cell and misses a dark cell. The patch numbers are at least 9 on the lit cell and at most 1/100 on the dark one. `level_iff_patch_level` then rules out a level `e`.
- The hypotheses can all hold at once: in a scratch file I applied the theorem at n = 88, m = 1, S = {0}.
- A deliberately bad input fails: `m = 0` with `S = ∅` is rejected (the goal `1 ≤ 0` remains unsolved).
- The bound 88 is tight for this box. In exact fractions (mine), at f = 1/87 the high corner's dark cell is sent to about 0.0100427 > 1/100, and at f = 1/88 to 0.0099335. I did not check the hand-off's float critical fraction of 1 in 87.2.

**The exact fractions, recomputed from the definitions** (`answer γ x = γx/(x+1)` for x ≥ 0; `famBack 1 λ a = a²/(a+λ)`; Python `fractions`):

| Lemma | Exact value | Claimed bound | Holds |
|---|---|---|---|
| `num_low` | 272160/29887 ≈ 9.1063 | ≥ 9 | yes |
| `num_high_lit` | 198004766484/21512720801 ≈ 9.2041 | ≤ 93/10 | yes |
| `num_high_dark` | 32399968286/3261680960395 ≈ 0.0099335 | ≤ 1/100 | yes |

- All three equal RESULTS.md's fractions digit for digit.
- I recomputed the two-level corners at f = 1/88, 1/89, 1/1000 and 10⁻⁶. They match the hand-off's `patch_exists_check.py`, which I ran from a scratch copy taken from the branch with `git show`.
- RESULTS.md says the two high-corner numbers proved are the script's f = 1/88 values. Confirmed.

**Against C-068.**
- The module builds on `surf`, `liftB`, `patchNum`, `fam_surf`, `famBack`, `fixed_of_surface`, `surface_unique` and `level_iff_patch_level`. All are unchanged.
- The constants are C-068's example constants (`exK_pos`, `exLam_pos`, gain 480/11).
- RESULTS.md's float cross-check (upper level state about 10.7, middle above 1/35) agrees with my floats: about 10.7372 and 0.04098.

**Plain words against the Lean.**
- Stronger than the Lean: only 2, 3 and 5 above. Finding 4 is a word that suggests more than the Lean says.
- Nothing claims lasting, stability, runs, uniqueness or two levels apart from that word ("survives").
- Nothing is called adopted. The ledger row `dec-20261113-start-rechecks-and-n2-proof` exists, and it records that the transcript cannot tell whether "Yes, both" was typed or clicked.

**Held items and activation.**
- No meaning is given to the density line, the room around the cone, "approached but never reached", the 45° angle or A. "Density" is not used. The fraction of cells lit is called a fraction.
- Whether arrivals add: the summed arrival is C-068's encoding and is listed among the standing assumptions. It is not offered as a reading.
- "Lit", "dark" and "light that leaks" are the records' usual words for patch numbers (as in C-049's lit resting states). They are not activation, and nothing is read as activation.
- No application leaks in. No assumption from a simulation is presented as theory, and the floats are labelled as floats.

**Registrations.** They follow `8f9b9596`'s pattern for `ArrivalShare` entry for entry:

- Two frozenset entries in `check_proofs.py`: 71 → 72 out-of-root modules, 92 → 93 axiom-report modules, no duplicates.
- Two `files` entries in `claim-map.json`.
- An inventory of `{"theorem": 17, "def": 1}`. My count of the source agrees.
- Two ruling/note entries.
- Four lines in `reproduce.sh`: 95 → 96 lines beginning `lake env lean check/`.
- The two thirty-first notes ("72 in all", "96 lines").

The one departure from the precedent is that the notes point to a run folder instead of a candidate record. That is right, since no candidate record was written.

## What I ran

All runs were read-only against the main checkout's Lean project. I did not run `lake build`, `lake update` or the cache.

- **Checks on the main checkout before compiling.** It is at `53c3a73b` on `claude/session-e13cf057-20261111`.
  - All 98 `Obelisk/*.lean` files there are byte-identical to the working copy's. The only file the working copy has in addition is the new module.
  - `lean-toolchain`, `lake-manifest.json` and `lakefile.toml` are identical.
  - The oleans for `ConeFolds`, `ConeWithStores` and `WholeSystem` are newer than their sources.
  - There is no `LitPatchRests.olean` in its `.lake`, so nothing was written there.
- `lake env lean …/head-b7231f99/theory/proofs/lean/Obelisk/LitPatchRests.lean`: exit 0, no output.
- A scratch copy of the module, with an environment scan (all of `env.constants.map₂`, no name filter) and the check file's 30 `#print axioms` lines appended (`scratchpad/starscream208/Scan.lean`).
  - Result: 30 declarations, all in the namespace.
  - The axiom lines are identical to `axioms.log`: 20 depend on the three axioms, 4 on `propext` and `Quot.sound`, and 6 on `propext` alone.
- A scratch adversarial file (`scratchpad/starscream208/Adv.lean`) did three things:
  - `#check @lit_patch_rests` with numeric types shown confirms the scale is the real `(1:ℝ)/↑n`, not division in ℕ.
  - The theorem applies at n = 88, m = 1, S = {0}.
  - `m = 0` fails as expected.
- `grep` of the module and check file for `sorry|admit|native_decide|axiom|instance|unsafe|implemented_by|extern|opaque|@[`. The only hits are prose ("axioms in", "for instance").
- `python3 .github/scripts/check_proofs.py` in the working copy: PASS.
- A scratch copy of `.github` and `theory`, used to test whether the script notices dropped axiom lines (finding 7).
- An independent recomputation of the corner fractions, the two-level corners at seven values of f, the level states, and the dark cell's split of arrivals at the top resting state of the box (`scratchpad/starscream208/fractions.py`; floats only for the level states and the split).
- `patch_exists_check.py` and `exact_tools.py` from `da7178eb`, copied with `git show` into a scratch folder and run with `python3 -I`.
- `git diff` on the five registration files, compared with `git show 8f9b9596` on the same files.

## What I did not check

- `lake build Obelisk.LitPatchRests`, `lake env lean check/LitPatchRestsAxioms.lean` as a file, and `reproduce.sh`, all of which were forbidden by the brief (finding 7).
- `make check`, `claims_register.py` and `check_research.mjs`.
- Whether the hand-off's other statements (N1, N3 to N6, P1 to P6) or its floats are right. The only one I checked is the corner check behind N2.
- The hand-off's float critical fraction (about 1 in 87.2) and the one-cell state on 96 to 4,096 cells.
- Whether alpha-trion's `brief.md` matches what the head sent. I read it as recorded.
- The head's other uncommitted changes (`CLAUDE.md`, the ledger, the history README), except where job 2 of this brief covers them.

## sha256 of the files reviewed (working copy, uncommitted, 2026-11-13T04:50Z)

```
ce0de2e6f975cdde2a241faf914177901f23ab423fd13690df8d7524ca8c1c7f  theory/proofs/lean/Obelisk/LitPatchRests.lean
2703dc790d68836dbc9bca65fcc2555d6ffc993c3638cd4f69764aada27f836c  theory/proofs/lean/check/LitPatchRestsAxioms.lean
04252ea8f0e7ef3671aab87305bb223ec8a2a4d453c3b90443227bc1e02cf906  records/runs/20261113-lit-patch-rests/brief.md
c8484b29c9f45326ede5918026bb5d32c31d48193986f494f0523df3b38790fe  records/runs/20261113-lit-patch-rests/RESULTS.md
b9489fbbcf4121f5b04211035f703daec1382dc978061c4d78a6965a45590d06  records/runs/20261113-lit-patch-rests/build.log
dde17d628453e35b7164b521f1cb5263b9dee1d86e6bc4bbd9439d61292498f1  records/runs/20261113-lit-patch-rests/axioms.log
086d095d2d83a6ec27fd25216953a888178f200aa353d7dd4b76d2d3d1f51186  .github/scripts/check_proofs.py
ad9d7192dc8e07c8a3ef0734250fe2e074075ce74cfb75c02ab8b60e7d7439ec  theory/proofs/claim-map.json
42d9acf65163775daff7c1d90dda35b9adba40b640ad0408272b516b49c07509  theory/proofs/reproduce.sh
d752ff4f7c25ee156bcae56bb53394e269dad7e30c86034f40b8439a9f4f8e08  theory/proofs/CLAIM-MAP.md
ebdb80c6ae6a27c9ade407f8e3d2840eacf2d36a385e2bc76a06291c72508066  theory/formalization/LEAN.md
cf181303e269dc1b0a9661dbdd8014bc038c3cd448907b231a2f731fe3de3895  records/runs/20261113-head-readiness/READINESS.md
f06011d2a9cfd8d90b0bb1c61236dfd88a3e00a95917844d7e9a78253feb085f  theory/proofs/lean/Obelisk/ConeFolds.lean
fbf6ac200a2f02a4812be6ef1da116f2221031a309ca8dd27d51e1b865076e80  HANDOFF.md at da7178eb (git blob d8e446a9cff756b21527c7b360358fd61b1adaef)
```

REVIEW: pass with changes (12 findings)

## Recheck of the head's application of findings 1 to 12

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer. I did not write the fixes; the head session `b7231f99` applied them. tracker #208. Everything is still uncommitted in `.claude/worktrees/head-b7231f99`, so this recheck is tied to the hashes at the end of this section.

**What I compared.** Of the fourteen files hashed above, five changed: the module, `RESULTS.md`, `claim-map.json`, `CLAIM-MAP.md` and `LEAN.md`. The other nine have the same hashes as before. For the module and the three registration files I diffed against my scratch copy of the tree taken for the review, whose copies hash to the values listed above (`ce0de2e6…`, `ad9d7192…`, `d752ff4f…`, `ebdb80c6…`). I kept no copy of the reviewed `RESULTS.md` (`c8484b29…`), so I read the current file in full and checked each wording against it. I cannot rule out that some other sentence in it changed.

**The Lean.** The only line of the module that differs is line 6, inside the `/-!` block that opens at line 4. No statement or proof line changed. I recompiled anyway, read-only, from the main checkout's Lean project (still at `53c3a73b`; its `Obelisk/` sources, toolchain, manifest and lakefile are identical to the working copy's). `lake env lean …/head-b7231f99/theory/proofs/lean/Obelisk/LitPatchRests.lean` gave exit 0 and no output, 2026-11-13T04:58Z. Nothing was written in the main checkout, and it has no `LitPatchRests` olean. `claim-map.json` parses, and `check_proofs.py` passes in the working copy.

**Findings 1 to 12.**

- **1: closed, with one sentence left (R1 below).** RESULTS.md finding 4 (lines 29 to 32) carries my wording verbatim. Both count notes carry "as assessed for tracker #206 (without N2's claim of two levels)".
- **2: closed.** Lines 178 to 180 are verbatim.
- **3: closed.** RESULTS.md line 49 is verbatim. The module's line 6 reads "or more, the scale tied to the cell count". That is my parenthesis written as an appositive, with the same content.
- **4: closed.** Line 52 reads "The resting shape is a bright patch on a nearly dark surface, not a level state". "Survive" no longer appears in the file.
- **5: closed.** Line 57 is verbatim, with "review finding 5" added.
- **6: note, still applies.** The hashes below replace the earlier list for the files that changed.
- **7: note, still applies.** There has still been no `lake build`, and the check file has not been compiled as a file. My recompile was `lake env lean` only.
- **8: closed.** Line 45.
- **9: closed.** RESULTS.md finding 4 (line 35) is verbatim, and the phrase is gone from "Against the hand-off". R1 is a related sentence.
- **10: closed.** Line 54 is verbatim.
- **11: closed.** The `claim-map.json` note is verbatim. It is the only line of that file that changed.
- **12: partly closed.** RESULTS.md line 144 and both count notes now name the branch and `da7178eb`, and line 182 now says "by this run (the head's registrations are separate)". The module header (lines 11 and 12) still names the branch without the commit (R3).

**New or remaining.**

- **R1. Change. One sentence still says the Lean reaches the hand-off's resting state.** RESULTS.md, "Against the hand-off", "The space", line 153: "The conclusion is the same resting state of the whole cone, reached without the reduction." The hand-off's state is a fixed point of the two-level map. The Lean does not show that its witness is that state, or that it has two levels, and finding 4 now says so. I cannot tell whether this sentence was in the version I reviewed. If it was, I missed it.
  - *Suggested:* "The conclusion is a resting state of the whole cone in the same box, reached without the reduction; it is not shown to be the hand-off's two-level fixed point (finding 4)."
- **R2. Bookkeeping. The build record names the module's hash from before the edit.** RESULTS.md line 211 gives `ce0de2e6…`, and line 184 says the module compiles; the module is now `c03362e5…`. `build.log` is a correct record of the compile of `ce0de2e6…` and should stay as it is.
  - *Suggested:* add to "Build record": "After review, line 6 of the title docstring changed (review finding 3); the module is now `c03362e550b860511e917532d72ae01b6fa3b8689ec981b54f4b5fcac36377c8`, recompiled by the reviewer 2026-11-13T04:58Z with the same command, exit 0, no output (review.md, recheck)."
- **R3. Note. Finding 12's commit pointer is missing from the module header.** To close it, either add "at `da7178eb`, not on `main`" after the branch name on line 12 (a docstring edit, so no rebuild is needed but the hash changes again), or record that this part was declined.

**The four status lines rewritten after my rechecks of 240, 241 and B1.** These are the C-077 header (line 12), the C-077 bullet in STATUS.md (line 9), the C-077 sentence in the panel brief's header (line 3), and the STATUS line of the margin bridge's RESULTS-2.md (line 80).

- In each file I put back ", not yet rechecked" in place of " and found closed on recheck". Every file then hashes exactly to the value my earlier recheck recorded (`03d08f49…`, `0b63163a…`, `14c9275b…`, `9e93bcd4…`). So each file differs from the version I rechecked in that phrase only.
- My rechecks found 240 and 241 closed (formal-edition `review.md`, "Recheck of the head's application of 240 and 241") and B1 closed (margin-bridge `review.md`, "Recheck of the head's application of B1"). The new phrase says that and no more.
- `FORMAL-STATEMENT.md`, `SOURCES.md` and `SOURCES-2.md` are unchanged since those rechecks.

**What I did not check.**
- `lake build`, the check file compiled as a file, and `reproduce.sh`.
- Whether any sentence of RESULTS.md that no finding touched changed since `c8484b29…`, since I had no copy to diff against.
- The other uncommitted changes in the working copy (`CLAUDE.md`, the ledger, the history README, and the two other review files beyond my own sections).

```
c03362e550b860511e917532d72ae01b6fa3b8689ec981b54f4b5fcac36377c8  theory/proofs/lean/Obelisk/LitPatchRests.lean
f3673fdbf23af1d41124b70feb6b2897c93dcec161f0b98a9976a23cdfd7bbc0  records/runs/20261113-lit-patch-rests/RESULTS.md
f97b3a85a978e7e73c150aa72cb6559007ed33599655eb2100a7d739e08f9e59  theory/proofs/claim-map.json
3f39efeaeebd80894c82f9520f4ccecbadba17b9a92fef62fb2317c510dd2bad  theory/proofs/CLAIM-MAP.md
38bbc9a153c9d7b04e8fe4d6f42fc5357fc01daa954fa5eddc4689178564d40b  theory/formalization/LEAN.md
66768cf663977aed844b282480b4af4c814bf68bbbc09c23db0ac17bc5c9e059  theory/conjectures/C-077-a-share-that-hears-the-arrival.md
35fe534296df9ac09396421e18efb0c98c5d15634e599bacd64aad1f96e69d74  STATUS.md
d6daebdfaafb6d41c901c4d26980b31b8bfe5bf9b35ddb0b9c7aa58bc00ec6c9  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
3412990c28453e112acefbcd0c9d3e84e6d7d35f4a1f7ad4f59cf59165fdd68c  records/runs/20261112-margin-bridge/RESULTS-2.md
```

Unchanged since the list above: the check file (`2703dc79…`), `brief.md`, `build.log`, `axioms.log`, `check_proofs.py`, `reproduce.sh`, `READINESS.md` and `ConeFolds.lean`.

RECHECK: 3 open

## Recheck of R1 to R3 (tracker #211, tracker #208)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer; I wrote none of the fixes. Reviewed at commit `7c7d7fef` (equal to `main`). tracker #211. No Lean compiled.

**Verdict: all three closed; nothing open.**
- **R1: closed.** RESULTS.md lines 154 and 155 now read "The conclusion is a resting state of the whole cone in the same box, reached without the reduction; it is not shown to be the hand-off's two-level fixed point (finding 4)." That is my wording verbatim.
- **R2: closed.** The build record (line 217) says the title docstring changed twice and no statement or proof line changed, gives the module's present hash `6eefe26c…`, names my compile of the intermediate `c03362e5…` at 04:58Z, and leaves `build.log` as the record of `ce0de2e6…`. It covers one edit more than my suggestion did (the R3 pointer), and it is accurate. The C-078 review (formal-edition `review.md`) found the module differing from my #208 scratch copy only in lines 6 and 12, both inside the opening comment. The committed `reproduce.log` builds this module and its 30 axiom lines equal `axioms.log`.
- **R3: closed.** The module header (line 12) now reads "on branch `claude/thought-experiments-2-93752d` at `da7178eb`, not on `main`". That is inside the opening `/-!` block.

**What I did not check.** No `lake build` and no `lake env lean` of my own. The hand-off at `da7178eb` was not reread.

```
0ec969dcf2906eec8c6fd1a5d16b5fb4e11e1e07b7bf25b311b49e205587eaaf  records/runs/20261113-lit-patch-rests/RESULTS.md
6eefe26c15df0197d2462c506f5bf2cc2e517f8de070fed41a088cfb94c8b448  theory/proofs/lean/Obelisk/LitPatchRests.lean
```

RECHECK: 0 open
