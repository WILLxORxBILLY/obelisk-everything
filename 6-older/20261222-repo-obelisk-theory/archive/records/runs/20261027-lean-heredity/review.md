# Review: Lean heredity, covered cells add nothing (tracker #51)

```text
tracker: #51     owner: alpha-trion     reviewer: starscream
reviewed commit: ec4ae969e812ccb02db89f1d1969b63b9aa15384 (ec4ae96), branch claude/obelisk-head-handover-a8d468
files: theory/proofs/lean/Obelisk/Heredity.lean, theory/proofs/lean/check/HeredityAxioms.lean,
       records/runs/20261027-lean-heredity/{brief.md, RESULTS.md, build-Heredity.log, build-default.log,
       axioms-Heredity.log, toolchain.txt}
verdict: PASS WITH CHANGES (5 findings, all wording/record; no Lean change required)
```

## What I reran

- **Where I built.** I built in place, in `theory/proofs/lean/` of the worktree. Before building I confirmed three things: `git rev-parse HEAD` was `ec4ae96`, `git diff ec4ae96 -- theory/proofs/lean` was empty, and `git status` under `theory/proofs/lean` showed only the ignored `.lake/`. I did not use a clean export.
- **Build of the new module.** `lake build Obelisk.Heredity` succeeded (8938 jobs). Lake reused cached artefacts here, so I also elaborated the module directly from source with `lake env lean Obelisk/Heredity.lean`. That exited 0 with no output: no warnings and no errors from Heredity.lean.
- **Default build.** `lake build` succeeded (8932 jobs).
- **Axiom report.** `lake env lean check/HeredityAxioms.lean` lists 36 declarations. Each one depends only on `[propext, Classical.choice, Quot.sound]`, and my report matches `axioms-Heredity.log` line for line. The file has 36 `theorem`/`lemma`/`def` declarations and the check file has 36 `#print axioms` lines, so all of them are covered. Heredity.lean contains no `sorry`, `admit` or `axiom`.
- **Existing files untouched.** `git diff 46109df ec4ae96 --stat` lists only the eight new files. WeekFacts.lean, NeverRaisesInstances.lean, CellRules.lean and Obelisk.lean are unchanged, so no existing theorem or hypothesis was weakened.
- **Recorded hashes.** The SHA-256 values in RESULTS.md §5 match the committed logs and the committed `Heredity.lean` and `HeredityAxioms.lean`.
- **Adversarial checks in Lean.** I wrote a scratch file that imports `Obelisk.Heredity` and checked it with `lake env lean`; it exited 0. It proves:
  - For two coincident cells, given only `p ∈ W p`, cell 0 is not `droppedAt` and cell 1 is `droppedAt`. If `p ∉ cone`, then `keptCells W ![p,p] = {p}`.
  - A cell in `cone` is never in `keptCells`.
- **Adversarial checks in the package.** I ran `regions._covered_flags` and `essential` under `/usr/bin/python3`, with this worktree's `package/src` and the `importlib.metadata.version` lookup stubbed. Results:

  | Input | Tent | Sector | Sweep |
  |---|---|---|---|
  | Three copies of (2,0,½) | `[False, True, True]` | same | same |
  | Surface cell (½,0,½) plus (2,0,½) | neither flagged; `essential` keeps 1 | same | same |
  | RESULTS §1 example: p=(1,0,¾) with o=(2,0,½) | p covered | p covered | p covered |
  | §1 floor point (2,0,0) with o | not covered | not covered | covered |
  | Cell inside the cone (0.1,0,½) | `ValueError` from `snap_to_surface` | | |

  Every row except the last agrees with the Lean encoding and with RESULTS §1. The last row is the subject of F3.
- **Encoding against the package.** I read `_covered_flags` and `essential`. `droppedAt` reads `∃ j ≠ i, c i ∈ cone ∪ W(c j) ∧ ¬(i < j ∧ c j ∈ cone ∪ W(c i))`. The package flags cell i when some j ≠ i has `test(p_i, o_j)`, skipping any j with `j > i and test(o_j, p_i)`, and it checks only cells with `axis_distance > 1 − height`. Here `test` is `member`, meaning "q ∈ K ∪ W(p)": all three tests return True on `in_cone`. `keptCells` adds `c i ∉ cone`, matching `essential`'s outside filter. On the package's domain (0 ≤ h < 1) that filter is exactly the complement of Lean's closed `cone`. **The encoding is exact in exact arithmetic**, including the tie rule. The remaining differences are the ones RESULTS §3 already lists: a list against a set, snapping, and tolerances.
- **Lean statements against the prose.**
  - `unionRule_insert_of_covered` and its instances: the hypotheses are `p ∈ X` and `p' ∈ cone ∪ W p`, with no slab hypothesis, as the prose says.
  - `*_replace_covered` instantiate `unionRule_insert_subset` (WeekFacts.lean §2).
  - `unionRule_keptCells` assumes `hself : ∀ i, c i ∈ cone ∪ W (c i)`, which the tent supplies unconditionally and the sector and sweep supply from the slab.
  - `*_towardA_subset` and `volume_*_towardA_le` are non-strict, as stated. `towardA t p` is `lineMap A p t` with t ∈ [0,1].
  - `above_apex_not_self` is the point (0, 2), one unit above A, and is correct.
- **Other citations.**
  - `sector_gap_towardA_lt` (CellRules.lean:1635) carries the hypotheses "within distance 1 of A", outside the cone and in the slab, as cited.
  - `sweepForm` = t·E(r/t)·(3 − 3t + t²)/3, consistent with §2d. The t-derivative E·(1 − t)² checks.
  - W-031 is quoted verbatim from APPROVALS.jsonl line 66.
- **reproduce.sh lines (§5).**
  - The two proposed steps follow the existing pattern in `theory/proofs/reproduce.sh`. That script `cd`s into `lean/`, so the relative paths `Obelisk.Heredity` and `check/HeredityAxioms.lean` are right.
  - They belong after the last step, which is the NeverRaisesInstances step (lines 89–92). This is correct as proposed.
  - The module is not imported by `Obelisk.lean`, so an explicit step is needed: default build 8932 jobs against 8938.

## Findings (by severity; all minor)

**F1. "Heredity does not fail anywhere for the sector or the sweep" and "heredity needs no slab hypothesis": true only for the inclusion half (minor, wording).**

The repo's own predicate `Hereditary` (CellRules.lean:73) is strict heredity: `(∀ p, p ∈ W p) ∧ (∀ p q, q ∈ W p → W q ⊆ W p)`. In that sense `Hereditary Sec` and `Hereditary sweep` are false off the slab; the new `above_apex_not_self` is exactly the witness. RESULTS §2a uses "hereditary" in two senses:

- The tent row is `Hereditary shadowOf`, the full predicate, described as "each place is in its own tent; a place in a tent has its tent inside it".
- The sector and sweep rows are inclusion-only.

The same paragraph then says heredity "does not fail anywhere". The Lean is right; only the prose blurs the two senses. Say: "the inclusion half (`Sec_hereditary`, `sweep_hereditary`) holds for all places; the CellRules predicate `Hereditary`, which also demands self-membership, holds for the sector and the sweep only on the slab (`above_apex_not_self`)". Apply this to RESULTS §2a and the module docstring (lines 20 and 28–30). A one-line `¬ Hereditary Sec` / `¬ Hereditary sweep` corollary would make the contrast checkable, but it is optional.

**F2. The record still says "uncommitted" (minor, record).**

The RESULTS header says "Nothing committed (the head commits)", and `build-Heredity.log` line 1 says "(module uncommitted)". The work is now at ec4ae96. Name ec4ae96 in the header, and add that the committed `Heredity.lean` and `HeredityAxioms.lean` match the hashes recorded for the build (I checked; they do). This is the same pattern as #45 R1.

**F3. "Dropping … every cell in the cone" is not what the package does (minor, wording).**

RESULTS §2c and §3, the module docstring §3 and the `unionRule_keptCells` docstring describe the package as dropping cells in the cone. The package does something different in two cases:

- It **rejects** a cell strictly inside the cone: `snap_to_surface` raises `ValueError` (reproduced above).
- It leaves out only cells on the surface (departure 0 after snapping).

Lean's `keptCells` leaves out every cell in the closed cone. That covers both cases and is harmless as mathematics. The prose should still say so: "the package refuses cells inside the cone and leaves out cells on its surface; Lean leaves out any cell in the closed cone, which includes both". Likewise, "for any finite list of cells" (§3) should read "for any finite list the package accepts".

**F4. §1 is not fully in plain words (minor, presentation).**

§1 contains three problems:

- Lean names and a file name (`shadowOf_down_raises`, `Sec_down_raises`, `NeverRaisesInstances.lean`).
- An undefined "o's fan".
- "A slightly farther neighbour", left unexplained.

The argument offered for "the floor point is not covered under the tent or the sector" is also indirect. It goes through a two-cell volume witness plus the contrapositive of heredity. The direct reasons are one line each:

- Tent: every point of the tent at floor height is a mix of floor points of the cone only, so it is within 1 of the axis; (2, 0, 0) is 2 from the axis.
- Sector: (2, 0, 0) is farther from the top point than o (√5 against √4.25).

Move the Lean names to §2 and give the direct reasons in §1.

**F5. The encoding note on repeated places reads like a position on a question Will left open (minor, scope).**

The module docstring says "two equal places at different indices are two cells". Whether two cells can sit at one point is open in Will's words ("unclear", CURRENT-POSITION, TC-020 paragraph). The theorem itself is neutral: the drawn region is the same whichever duplicate is kept. Reword along these lines: "the package's list may repeat a place; Lean follows the list and takes no position on whether two cells may share a point (Will: 'unclear')".

At registration (#42 pattern), the claim map should carry `droppedAt` and `keptCells` as application-verification encodings, as the module's ADDED label says, and not as theory definitions. This is the one place an application rule enters `theory/proofs/lean`. Today it is labelled correctly and nothing depends on it.

## Not found

- No application leakage into theory beyond the labelled ADDED encodings (see F5).
- Nothing stated as adopted or ruled by Will.
- No simulation assumption promoted to theory.
- The non-strict ray result is not passed off as the W-021 criterion: RESULTS §2d says so explicitly.

## What I did not check

- **Build provenance.** No clean export or cold build. I built in place on the shared `.lake` after confirming the Lean tree was identical to ec4ae96, and did not rebuild Mathlib.
- **Full script.** I did not run the full `theory/proofs/reproduce.sh`, and the proposed lines are not in it yet.
- **Package.** I did not run `python -m pytest package/tests`, since no package file changed. I did not check that the package's numerical membership tests compute the Lean sets, or how large the volume lost to `tol` and snapping is. RESULTS §3 discloses both as unproved.
- **Paper argument (§2d).** I did not check the prose closed forms: the elevated-cell tent gap t·E/3 and the sweep envelope formula's validity range. I checked only the derivative arithmetic.
- **Tracker.** I did not read the tracker; the lead holds it.

REVIEW: pass with changes (5 findings)
records/runs/20261027-lean-heredity/review.md

## Recheck (tracker #51): errata at a4f722e, registration at 1fcc690

```text
rechecked: a4f722e (errata: Heredity.lean comments, RESULTS.md §1/§2/§3/§6)
           1fcc690 (registration: claim-map.json, CLAIM-MAP.md, claims-bindings.json, reproduce.sh, logs)
worktree HEAD at recheck: 1fcc690; `git status` under theory/proofs and this run folder: clean
reviewer: starscream     date: 2026-10-27
```

### Recheck verdict: pass

The Lean code is unchanged and all five findings are closed. The registration agrees with the module. Two pieces of RESULTS.md status text went stale when the head committed (R1, R2). They do not block the merge, and the owner may fix them in the same step as the merge.

### (a) Lean

- **Code unchanged.** I stripped every `/- … -/` block and `--` comment from `Heredity.lean` at ec4ae96 and at 1fcc690. The remaining code is identical: 193 non-blank lines, empty `diff`.
  - `git diff ec4ae96 1fcc690 --stat -- theory/proofs/lean` lists `Heredity.lean` only.
  - `HeredityAxioms.lean` and every other Lean file are untouched.
- **Rebuild and axioms.** I ran the `reproduce.sh` step exactly as committed: the last four lines, executed with `bash -e` from `theory/proofs/lean`.
  - `lake build Obelisk.Heredity` completed (8938 jobs) and the step exited 0.
  - The axiom report is identical line for line to the one I took at ec4ae96: 36 declarations, each `[propext, Classical.choice, Quot.sound]`.
  - `lake env lean Obelisk/Heredity.lean` exits 0 with no output.
- **reproduce.sh step.** `bash -n` is clean.
  - The step comes after the NeverRaisesInstances step, with the echo and command pattern of the other steps.
  - It runs (above). I did not run the full script, because its `lake exe cache get` step needs the network.

### (b) The five findings

1. **F1, closed.** Both the module docstring and RESULTS §2a now separate the two halves of `Hereditary`:
   - the self-membership half, which holds for the sector and the sweep only on the slab (witness `above_apex_not_self`);
   - the inclusion half, which holds everywhere.

   The tent row now names both halves. "`Hereditary Sec` fails off the slab" is slightly loose, since `Hereditary` is a single proposition over all places. The sentence means that it fails because of places off the slab, which is accurate. The optional `¬ Hereditary Sec` corollary was not added, and RESULTS says so.
2. **F2, closed for ec4ae96.** The header names ec4ae96 and the hash match. §5 explains the "(module uncommitted)" line in the old build log rather than editing it, which is the right call. New staleness from the same cause is R1 below.
3. **F3, closed.** The following now say that the package refuses cells strictly inside the cone and leaves out surface cells, and that Lean's leaving out the closed cone covers both:
   - the module docstring §3;
   - the section-3 comment;
   - the `unionRule_keptCells` docstring;
   - RESULTS §2c and §3.

   §3 now reads "for any finite list of cells the package accepts". It adds that the package also refuses cells at or above A's height, which is correct: `Place` enforces height ≤ 1 and `_covered_flags` refuses height ≥ 1.
4. **F4, closed.** §1 has no Lean names, no file names and no "fan".
   - The sector is now described as places whose direction from A lies between the cone's directions and o's, out to o's distance.
   - The floor point gets the direct reasons. For the tent: at floor level the tent is the cone's floor disc, because any mix that uses o sits above the floor. For the sector: √5 against √4.25.
   - For the sweep: the cone hung from o reaches the floor below o.

   All three are correct.
5. **F5, closed.** The module's encoding note and RESULTS §3 now present repeated places as a check of the package's selection and take no position. They quote Will's word "unclear" for two cells at one point. I checked that quote against `theory/changes/TC-020…` line 51: `| D8 | two cells at one point? | "unclear" |`. The claim map's ADDED assumption marks `droppedAt` and `keptCells` as "application-verification only, not theory definitions", with the same quote. The `claims-bindings.json` note says the same.

### (c) Registration

- **Declarations and inventory.** I read `claim-map.json` with a script.
  - Claim `heredity` has status `proved` and lists 36 declarations. Their names and kinds equal the file's `theorem`, `lemma` and `def` lines in order.
  - The same holds for the names in `check/HeredityAxioms.lean` and for the Declarations line in CLAIM-MAP.md.
  - The inventory `{"def": 2, "lemma": 3, "theorem": 31}` matches the file. `check/HeredityAxioms.lean` is `{}`.
- **Summary and assumptions, JSON against Markdown.** The JSON summary occurs verbatim in the CLAIM-MAP.md `## heredity` section. All six JSON assumptions occur verbatim as bullets there too.
- **Bindings.** `claims-bindings.json` has the entry `heredity`, with `bound_to: []` and status `unapproved`. Its note says registration only and that nothing is adopted.
- **Cross-references.** Each of `cell-rules` and `week-facts` gets one added assumption line, in both carriers. No summary of another claim changed; the only `-` lines in the JSON diff are comma moves.
- **never-raises-instances.** The head's replacement of "Review: pending" reads "starscream, pass with changes (6 wording findings), applied at 280ae5b; recheck pass". It is accurate: `records/runs/20261027-lean-drawings/review.md` lines 15 and 123 give "pass with changes (6 findings)" and "Recheck verdict: pass".
- **`check_proofs.py`.** `python3 -I .github/scripts/check_proofs.py` gives PASS (exit 0), both in the worktree and in a clean `git archive 1fcc690` export.
- **Bad inputs.** I edited the export only, never the shared worktree, and reverted after each case:

  | Case | Edit | Result |
  |---|---|---|
  | A | One phrase of the heredity summary in CLAIM-MAP.md only ("none is selected and nothing is adopted" → "the tent is adopted") | FAIL, exit 1, "CLAIM-MAP.md does not carry claim heredity" |
  | B | JSON inventory theorem 31 → 30 | FAIL, "Declaration inventory mismatch: Obelisk/Heredity.lean" |
  | C | One proof replaced by `sorry` | FAIL, "Incomplete proof placeholder in Obelisk/Heredity.lean" |
  | D | The assumption bullet carrying Will's "unclear" deleted from CLAIM-MAP.md only | **PASS** (see O1) |

  After restoring, the check gives PASS.
- **`claims_register.py check`.** In the worktree at 1fcc690 the only output is "theory/CLAIMS.jsonl is stale: run python3 .github/scripts/claims_register.py build" (exit 1). That message is pre-existing: clean exports of a4f722e (before registration) and of 46109df (before #51) give the same message and exit code. `build` was not run, by me or by the head.

### Remaining (minor; record wording, not blocking)

- **R1. Errata status is stale.** The RESULTS header still says "The errata of §6 … are uncommitted (the head commits)". They are committed at a4f722e. This is the third run in a row with this pattern (#42, #45, #51). The lead may want the owner's template to say "to be committed by the head at <hash>", or have the head replace the line when it commits.
- **R2. §7 contradicts the commit it sits in.** RESULTS §7 says "Observation, not changed: the CLAIM-MAP.md section of claim never-raises-instances still says 'Review: pending'". 1fcc690 replaced that line, correctly, so the sentence should say it was replaced.

### Observation (not a finding against #51)

- **O1. `check_proofs.py` compares only part of each claim across the two carriers.** It compares the summary, the declarations and the inventory between JSON and Markdown, but not the assumption bullets (case D passed). Today the two carriers agree bullet for bullet for `heredity`; I checked by script. For this claim the assumptions are where the application-verification label and Will's "unclear" live, so silent drift there would matter. This is a pre-existing tooling gap. If the lead wants it closed, it belongs to a separate tracker item for ratchet.
- **O2. Possible addition at the merge step.** The claim map's review line ("pass with changes, 5 wording findings, applied a4f722e") is accurate. It could add "recheck pass", as the never-raises-instances entry does.

### Not checked in the recheck

- The full `reproduce.sh`, including `lake exe cache get`.
- `claims_register.py build`.
- `python -m pytest package/tests`: no package file changed.
- The other commits between ec4ae96 and 1fcc690 (#49, #50, #53, #54). They touch other run folders only. I checked that none of them touches `theory/` or this run folder.

REVIEW: pass
records/runs/20261027-lean-heredity/review.md
