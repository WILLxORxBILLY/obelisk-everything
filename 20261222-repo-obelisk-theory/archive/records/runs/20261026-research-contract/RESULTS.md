# tracker #37: research-contract refresh after 21b654b (results)

```text
owner: ratchet    lead: Obelisk head session    date: 2026-10-26 (UTC 2026-10-27T00:2x)
worktree: .claude/worktrees/obelisk-head-handover-a8d468, branch claude/obelisk-head-handover-a8d468
committed tree read: HEAD 9900b07 at start. The head committed the first two passes as ee243e4, the review as
  b41fc4f, the review errata as e83add1 and the recheck as 7530403; HEAD 7530403 at the final run. Apart from
  ee243e4 and e83add1 (this work), no commit in that range touches the five reading files or .github/scripts/; the
  reading files and both contracts in the working tree equal HEAD. THEORY.md at HEAD is
  byte-identical to 21b654b.
files written: .github/scripts/research_contract.current-edition.json (one new top-level block, nothing else
  changed); .github/scripts/check_research.mjs (proposed-check_research.patch, then hardening-check_research.patch);
  .github/scripts/test_research.mjs (two stale pins); and this folder. No theory file edited. The review errata
  are committed in e83add1; the recheck errata (guard A and the record fixes, errata-applied.md second part) are
  uncommitted on top of 7530403. I commit nothing.
not run: check_research.mjs and the node tests, including the edited test_research.mjs (node_modules absent:
  markdown-it 15.0.2, katex 0.19.0 and github-slugger 2.0.0 are not installed in this checkout; nothing was installed).
```

## What changed

One new block, `tc020CarrierRefresh`, appended after `bibliographySuccessor` in `.github/scripts/research_contract.current-edition.json`. All earlier keys are unchanged (checked by loading HEAD's and the edited file and comparing every earlier key). It has the shape of the earlier successor blocks: authority, record, predecessor values, successor values, scope.

- **authority**: "head session, tracker #37, 2026-10-26: refresh after 21b654b (TC-020 carrier text, Will's rulings of 2026-10-22); no theory text changed".
- **record**, **sourceCommit** (21b654b83ae4ec2e5f3e7080d442bd0999e0c540).
- **headings.** 21b654b renamed two THEORY.md sections. The checker looks a section up by its heading text, so a new digest alone cannot match them; the block maps the frozen heading to the current one. Both current headings are copied from the committed text; nothing is renamed here.

  | frozen heading (research_contract.json) | current heading (THEORY.md at 21b654b and HEAD) |
  |---|---|
  | 3. Content, expression, state, and observation | 3. Cells, state, and observation |
  | 8. The interior accounted for by expressions | 8. The interior accounted for by cells |

  No tracked Markdown file links to the old anchors (`git grep` for `3-content-expression-state-and-observation` and `8-the-interior-accounted-for-by-expressions`: no hits).

- **predecessorSections → sections** (sha256 of the trimmed section text, as `checkCoverage` computes it). The predecessor is the digest the committed checker selects today (proofStatusCorrection, then theoryClarification, then the frozen value):

  | section | predecessor (source) | successor |
  |---|---|---|
  | 1. What the model represents | 9157c1c6…4678e (frozen) | 683c7047…7dbcf |
  | 3. Content, expression, state, and observation | 7b88baad…53326 (theoryClarification) | 8abd9bf5…2f92c |
  | 4. The reference geometry | 871e551d…1fcaa (theoryClarification) | e5e4be12…871e3 |
  | 5. Activation: L2 | 2435e5ee…ad7ed (frozen) | 630bdc53…25c24 |
  | 8. The interior accounted for by expressions | 090d345d…f71 (frozen) | dc139f2c…6aaa |
  | 10. What an application must supply | 5e2e7fb3…03974 (frozen) | 3f547107…a49c |
  | 11. Results, hypotheses, and open questions | 7e687647…1b158 (proofStatusCorrection) | eceb3533…504a7c |

  Sections 2, 6, 7 and 9 still match their frozen digests and are not listed. Full hashes are in the JSON and in `simulation-output.txt`.

- **theoryMath**: predecessor count 134, sha256 8f3b92a4be43e5c80e726014f261cb3e20169b59aa2893833dd123357915167d → successor count 163, sha256 6792afe9c4cf2b2b496980d327740dd4e3a3b44c6d80224faf3c396b884b9388. `theory-math-diff.txt` lists the difference token by token: 29 inline tokens inserted (25 in plain insertions, 4 immediately before the second changed equation), and two display equations changed ("for every expression e" → "for every cell c"; "every expression has zero departure" → "every cell has zero departure").
- **requiredConcepts**: `replacements` maps the two frozen phrases that 21b654b reworded to the head's chosen replacements (see "Head's follow-up" below), with `replacementLocations` and a `note`. The other 52 required phrases are present unchanged. (In the first pass `replacements` was empty and both phrases were listed under `absentWithoutReplacement`; that list was removed when the head chose the replacements.)

## First pass: two required phrases were genuinely absent (now resolved by the head)

21b654b reworded both sentences. In the first pass I set no replacement phrase and stopped on both, as the brief required.

1. **"attractor-based cluster of content"**. The contract expects it in CONNECTED-RESEARCH.md, §3 "Organization links present structure with future capacity", under "Persistence can occur through renewal". It was line 114 before 21b654b. That sentence now reads: "A theory-level agent remains attractor-based; since TC-020 (2026-10-22) its referent is open, because content and expression are no longer units (D4)." The concept itself changed, from a cluster of content to an open referent. This is more than a change of wording.
2. **"mean need not be an admissible expression position"**. The contract expects it in §7 "Probability can describe dynamics as well as uncertain estimates", under "Uncertainty can have a separate geometry". It is now at line 268, which reads: "Thus, a mean need not be an admissible cell position: nothing can be placed inside the cone (TC-020, W-016)."

## Head's follow-up (2026-10-26), applied

1. **Replacement phrases: the head's choice.** 21b654b reworded the two sentences the frozen phrases pinned, so the contract follows the current text. `replacements` maps "attractor-based cluster of content" → "A theory-level agent remains attractor-based" and "mean need not be an admissible expression position" → "mean need not be an admissible cell position". Both are copied exactly from the committed CONNECTED-RESEARCH.md, and each occurs there once (`git show HEAD:theory/CONNECTED-RESEARCH.md | grep -cF`). The choice is the head's, not the owner's.

   **What the phrases pin (reworded after review finding 3).** They pin the current text, not a ruling.
   - "mean need not be an admissible cell position" comes from the sentence 21b654b wrote under TC-020.
   - "A theory-level agent remains attractor-based" is wording 21b654b **kept from before the ruling**. TC-020 left what an agent is open (D4; Will: "Unsure"). Pinning the phrase adopts nothing about agents. It does mean the checker will flag any later edit that drops "attractor-based" from that sentence; whoever settles D4 should expect to refresh this phrase.
   - The first replacement pins less than the frozen phrase did ("cluster of content" is gone), which matches the current text.
2. **Patch applied.** `proposed-check_research.patch` is applied to `.github/scripts/check_research.mjs` on this branch (repository tooling; starscream reviews next). The applied diff's changed lines are byte-identical to the patch file, which stays here as the record. `node --check` passes on the edited script.
3. **Node test pins.** `.github/scripts/test_research.mjs`: `bibliographySources` 85 → 101 and THEORY.md math 134 → 163. `status: 'PASS'`, `documents: 201` and `frozenBibliographySources: 83` are unchanged. `node --check` passes. **The node tests were not run** (node_modules absent).

   **The node CLI test cannot pass in this repository, whatever its pins (review finding 1).** This predates tracker #37, and the 101/163 edits do not make that test pass.
   - **The CLI aborts.** Its main block lists `program_scope.json`'s `external` paths (`../experiments/…`, `../records/obelisk/…`, `../records/findings/…`) with `git ls-files`. Those paths are outside this repository, and `git ls-files -z -- <path>` exits 128 for each of the seven (checked). So `execFileSync` throws and the CLI prints `FAIL`.
   - **The documents pin is from another layout.** `documents: 201` is the count from the earlier canonicle layout. With the externals left aside, the in-scope Markdown count here is 96 at import (02536b9), 239 at ee243e4 (the reviewer's count) and 243 at 6c4b9b9 (mine, same `inProgram` rule). It grows with each run folder, because `records/` is not excluded, so re-pinning it would drift.
   - **What stays reliable.** Only the two re-pinned values (101, 163) are correct values. The head files the scope and layout question as its own issue.
4. **Simulation rerun on the finished tree.** It gives zero errors (see Runs below). Earlier outputs are kept as `simulation-output-v1-before-followup.txt` (first pass) and `simulation-output-v2-before-review-errata.txt` (after the follow-up, before the review errata) and `simulation-output-v3-before-recheck-errata.txt` (after the review errata, before guard A).

## Why the checker needed the change

`check_research.mjs` as committed before this change reads `proofStatusCorrection.sections` and `theoryClarification.sections` from this file, and nothing more for the theory checks. It takes `theoryMath` and `requiredConcepts` only from the frozen `research_contract.json`. That file cannot be edited without tripping "Frozen bibliography contract changed", because its sha256 is pinned in `predecessor.sha256`. The #35 record said the same of `bibliographySuccessor`.

So without a checker change the contract refresh has **no effect on the real checker**. The run "AFTER, pre-patch checker" below shows this: all ten errors remain.

- **The fix (now applied).** `proposed-check_research.patch` makes the checker read the block, with a small change to `checkCoverage`:
  - the new block's section digests take precedence over the two older blocks;
  - sections are looked up under `headings`;
  - `theoryMath.successor` replaces the frozen value;
  - `requiredConcepts.replacements` (frozen phrase → new phrase) is honoured when filled.
- **Status of the patch.** In the first pass it was not applied (outside the brief). It was applied on the head's instruction (follow-up item 2) and committed by the head in ee243e4.
- **Hardening (review finding 2, the head's instruction).** The first patch opened two ways to silence a check without touching a digest:
  - (a) an **empty replacement** turns a required phrase into `""`, which every companion "includes";
  - (b) a **heading map onto another section** (for example §9 → §2 with §2's digest) drops a frozen section's check.

  `hardening-check_research.patch` is the final diff of `check_research.mjs` from ee243e4 to the working tree. Its first part was committed in e83add1; guard A, from the recheck, is uncommitted on top of 7530403. It adds these cheap guards to `checkCoverage`:
  - **headings:** every `headings` key must be a frozen heading, and every target must be an existing heading. Over all frozen headings, with unmapped ones resolving to themselves, no two may resolve to the same current heading;
  - **guard A, renamed heading gone (recheck finding A):** for each mapped heading whose target differs from it, the old heading must no longer occur in THEORY.md. Without it, case (c) passed: §9 mapped onto the existing, unfrozen "Research connections" section with that section's digest left §9's own text unpinned, and it could be rewritten freely;
  - **replacements:** each replacement must be a non-empty string that occurs exactly once in the companion (`split(...).length - 1`), for a phrase in the frozen list.

  The errors start with `Contract refresh:`. `node --check` passes, and the patch reverse-applies.
- **Correction.** Earlier, RESULTS said the reviewer's two further guards would catch nothing that silences a check. **That was wrong for the heading guard:** case (c) above is a silencing route that only it catches. It is now added as guard A. The phrase-side guard ("frozen phrase absent") is not about silencing and stays omitted.
- **What the hardening rejects (recheck finding B).** These all fail closed: nothing passes that should not, but a legitimate future refresh of these kinds will need a checker or schema change alongside its new digests.
  - **A genuine merge** of two frozen sections under one heading: `heading target used twice` (the reviewer's L1).
  - **A pinned phrase quoted a second time:** a later carrier that quotes a replacement phrase verbatim again gives `must occur exactly once (found 2)` (L3). 21b654b's own carrier style quotes superseded wording verbatim, so this can happen.
  - **A frozen section removed outright** (for example by a ruling): its heading target cannot exist.
- **What it lets through.** A plain rename, and a refresh like this one, pass. **A split passes with the new half unchecked:** the checker has never pinned sections outside the frozen list (the reviewer's L2/L2b). That gap predates #37.
- **The guard against an unruled refresh is procedural (review item 8).** The checker does not read `authority`, `record`, `sourceCommit` or the predecessor values. A block of the same shape could be written for any THEORY.md edit, and the checker would pass it. What stops that is procedural: the tracker issue, review, and the rule that only the lead merges, on Will's word. A passing check adopts nothing.

## Simulation

`simulate_research_check.py` extends the #35 `simulate_bibliography_check.py`, which is left untouched, in five ways.

- **The math token list is now covered.** Markdown-it's `math_inline` and `math_block` rules are reproduced together with the constructs that decide where a `$` counts: fenced and indented code, headings, paragraphs, list items, code spans, backslash escapes, inline HTML and autolinks, and the unpaired-price rule. Any construct it does not model aborts the run if that construct carries a `$`, rather than being guessed at. Count and sha256 are computed as in `hash(JSON.stringify(math))`.
- **JS regex semantics.** `\d`, `\w` and `\b` are ASCII, and `\s` is the JS whitespace set. The trim is JS `trim()`.
- **The heading rename** is honoured under the refresh semantics.
- **Four semantics.** `as-is` is the checker before tracker #37. `refresh-v1` is the checker at ee243e4, with the first patch only. `refresh-v2` is the checker at e83add1, with the first hardening. `refresh` is the checker now on this branch, with guard A.
- **Theory edit.** `--theory-old/--theory-new` rewrite one text in THEORY.md before the checks; case (c) uses it.
- **Companion deletion.** `--delete-from-companion TEXT` removes a phrase before the checks; it is used by adversarial case (a).
- **Contract file.** `--contract-file` points the run at the edited current-edition file. Theory files and the frozen contract are always read from git.

**Validation.**
- **The pinned values reproduce.** On `21b654b^` the simulation reproduces the frozen contract's `theoryMath` **count (134) and sha256 (8f3b92a4…) exactly**. The sha256 covers every token's text and order, so the extraction matches markdown-it on that document.
- **The renderDocument cases.** `selftest_render_math.py` runs the math cases from `test_research.mjs` (lines 172-198) against the Python extractor, and all 11 pass (`selftest-output.txt`). The KaTeX-only assertions cannot be run here.
- **What that leaves unproven.** For HEAD's text, the evidence is that 21b654b added no new construct type. It brought no `$` in code, tables, blockquotes, HTML or link destinations, and no multi-line inline math; the guards would have aborted otherwise.

**Runs on the finished tree** (`simulation-output.txt`, produced by `sh run_simulations.sh <repo root>` at 2026-10-27T00:55:25Z, HEAD 7530403; the "# exit" lines are the simulator's process exit, always 0; the verdict is the `status` field). "wt contract" is the working-tree contract with the reworded note; the adversarial contracts are written from it by `make_adversarial_contracts.py`.

| run | theory | contract | checker | result |
|---|---|---|---|---|
| control | 21b654b^ | 21b654b^ | pre-#37 | PASS (simulated parts); math 134 = contract |
| **BEFORE** | ee243e4~1 | ee243e4~1 | pre-#37 | FAIL, 10 errors: sections 1, 3, 4, 5, 8, 10, 11; "Original theory mathematics changed" (163 vs 134); the two phrases |
| AFTER, pre-#37 checker | HEAD | wt | pre-#37 | FAIL, the same 10 errors (that checker ignores the block) |
| AFTER, ee243e4 checker | HEAD | wt | refresh-v1 | PASS (simulated parts only), 0 errors |
| **AFTER, finished tree** | HEAD | wt | refresh (hardened) | **PASS (simulated parts only), 0 errors**: sections, math (163, 6792afe9…), headings, required phrases and their guards, bibliography, citations, checkpoint and privacy |
| negative control 1 | 21b654b^ | wt | refresh | FAIL. The pre-TC-020 text no longer passes: 2 heading-target-missing, 2 renamed-heading-still-present, the 7 sections, the math, 2 replacement-not-found guards, the 2 replacement phrases. Plus the **4** bibliography errors expected for the pre-#35 references (source changed, IDs, URLs, citation coverage). |
| adversarial (a), hole | HEAD, "1. **Constraints organize.**" deleted from the companion | empty replacement for it | refresh-v1 | **PASS**: the hole the review found |
| **negative control 2** | same | same | refresh | **FAIL**: `Contract refresh: empty replacement for: 1. **Constraints organize.**` |
| adversarial (b), hole | HEAD | §9 mapped onto §2 with §2's digest | refresh-v1 | **PASS**: the hole the review found |
| **negative control 3** | same | same | refresh | **FAIL**: `renamed heading still present: 9. Work and governing dynamics` and `heading target used twice: 2. The local reference` |
| adversarial (c), hole | HEAD with one prose sentence of §9 rewritten | §9 mapped onto "Research connections" with that section's digest | refresh-v2 (e83add1 checker) | **PASS**: the hole the recheck found (R1) |
| **negative control 4** | same | same | refresh | **FAIL**: `Contract refresh: renamed heading still present: 9. Work and governing dynamics` |

The first pass gave 2 errors on the refresh run, both the then-unset phrases (`simulation-output-v1-before-followup.txt`).

**Real JS with stubbed rendering.** `realjs_stub_check.mjs` imports the working-tree `check_research.mjs` from a scratch folder. That folder holds three throwing stub modules for markdown-it, katex and github-slugger; nothing was installed. The script then calls the real `checkCoverage` (`realjs-stub-output.txt`). Every case reports "Theory math: stub …"; that part is covered by the Python simulation instead.
- **Finished tree:** that is the only error.
- **Adversarial (a):** adds `Contract refresh: empty replacement for: 1. **Constraints organize.**`.
- **Adversarial (b):** adds `Contract refresh: renamed heading still present: 9. Work and governing dynamics` and `Contract refresh: heading target used twice: 2. The local reference`.
- **Adversarial (c):** adds `Contract refresh: renamed heading still present: 9. Work and governing dynamics`.

So the guards fire in the real JS, and the error text matches the simulation's. The run before guard A is kept as `realjs-stub-output-v1-before-recheck-errata.txt`.

**KaTeX (auxiliary).** `katex_render_check.mjs` rendered every THEORY.md math token with the checker's options (`strict: 'error'`, `throwOnError`, display mode per token). The KaTeX it used is the copy of **0.16.47** already present at `/Users/agent/.hermes/hermes-agent/node_modules/katex`; this is not the pinned 0.19.0, and nothing was installed. The results were 134/134 at 21b654b^ and 163/163 at HEAD, with 0 failures (`katex-render-output.txt`).

## What remains uncovered

- **The real checker and node tests.** `check_research.mjs` (now patched) and its node tests (now with updated pins) were not run, because node_modules is not installed. The zero-error result is the simulation's, not the checker's.
- **`checkLinks`.** The simulation does not cover link resolution, duplicate or missing heading anchors (github-slugger), or `relocatedTargets` / `research_link_targets.py`.
- **KaTeX at the pinned version.** Rendering under KaTeX 0.19.0 was not checked; only 0.16.47 was tried, and only on THEORY.md tokens.
- **The CLI and its test.** The CLI aborts in this repository on the out-of-repository `external` scope paths. `test_research.mjs`'s CLI test cannot pass here, whatever its pins; see follow-up item 3. The head files this as its own issue.
- **Tables and similar constructs** (tables, blockquotes, HTML blocks, reference definitions) are not modelled by the math extractor. None carries a `$` in THEORY.md, but they would abort the run if they did.
- **Guard A** was not rechecked (the head: no further recheck tonight).

## A known defect this refresh freezes (theory text, not changed)

The changed display equation in THEORY.md §8 (line 274) binds a different variable from the one it uses. It reads `B(q,\operatorname{place}(e))\geq0 \text{ for every cell }c\text{ in }\sigma`: the quantifier binds `c`, but the formula still uses `e`. This came from 21b654b, replacing "for every expression e". I made no edit; it is for the carrier owner, on tracker #40.

**The refresh pins this defect** (review finding 4). Both the new §8 digest (dc139f2c…) and the new theory-math sha256 (6792afe9…) cover that equation as written. The fix under tracker #40 will therefore fail the checker until it is accompanied by another contract refresh of the §8 digest and the math sha256. The math count stays 163 if only `e` → `c` changes.

## Tests

The command was `PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -m pytest package/tests -q -p no:cacheprovider` (`tests-output.txt`). The working tree also holds other sessions' uncommitted edits to `package/`; tracker #37 touched no package file.
- **Plain run.** Collection error in `package/tests/repository/test_retained_obelisk_integrity.py`: `ModuleNotFoundError: No module named 'oversight'`. The run was interrupted with exit 2.
- **With `--ignore=package/tests/repository`.** 181 passed, **1 failed**, 2 skipped (exit 1). This holds in every run: first pass, after the follow-up (HEAD dcc2ac1) and after the review errata (HEAD 6c4b9b9; the fourth run in `tests-output.txt`). The failure is `test_installed.py::InstalledWindowTests::test_console_example_writes_a_synthetic_reading` ("Cannot read or write the window file"). It is the same editable-install example failure as the 2026-10-21 baseline and earlier runs.

## How to reproduce

```sh
R=/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468
D=$R/records/runs/20261026-research-contract
python3 -I $D/make_adversarial_contracts.py $R               # adversarial contracts from the working-tree contract
sh $D/run_simulations.sh $R > $D/simulation-output.txt     # the twelve runs above
node $D/realjs_stub_check.mjs $R <empty scratch dir>         # real checkCoverage, stubbed rendering
python3 -I $D/simulate_research_check.py $R --rev HEAD --emit-refresh-values   # recompute block values
python3 -I $D/selftest_render_math.py
python3 -I $D/dump_math_tokens.py $R                         # writes theory-math-tokens.json
python3 -I $D/display_flags.py $R                            # writes theory-display-flags.json
node $D/katex_render_check.mjs <path to an existing katex.mjs> $D/theory-math-tokens.json
git -C $R apply --check -R $D/hardening-check_research.patch  # final diff from ee243e4 (which holds proposed-check_research.patch) to the working tree
```
