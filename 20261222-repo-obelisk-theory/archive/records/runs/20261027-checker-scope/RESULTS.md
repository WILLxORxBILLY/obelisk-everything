# tracker #41: checker scope and the real node run (results)

```text
owner: ratchet    lead: Obelisk head session    date: 2026-10-27 (UTC 16:22 to 16:40)
worktree: .claude/worktrees/obelisk-head-handover-a8d468, branch claude/obelisk-head-handover-a8d468, HEAD 0ddb202 at start
files written: .github/scripts/check_research.mjs, test_research.mjs, program_scope.json,
  research_contract.current-edition.json (one new block), claims_register.py; this folder. Nothing committed.
  No theory/ or package/ file edited; nothing installed, downloaded or copied into the repository; the
  canonicle node_modules folder was only read.
node v26.12.0 (/opt/homebrew/bin/node); python3 3.9.6 (system) for the checkers; ~/.venvs/obelisk python 3.14.8 for pytest.
```

## Where the measurements were taken (read this first)

While I worked, other sessions edited and committed in this same worktree: uncommitted edits to `theory/THEORY.md` and `theory/CLAIMS.jsonl` appeared at about 16:24, and HEAD moved from 0ddb202 to 188195e (ten commits, among them 35e9bce, TC-022, which changes the THEORY.md §8 equation from `place(e)` to `place(c)`). So **every result below was taken in scratch clones**, not in the worktree: `git clone --shared` of this worktree into the scratchpad, checked out at 0ddb202, with my diff applied where the row says so. The clones were never pushed or fetched from anywhere; their remote was removed.

- **before**: clone at 0ddb202, committed scripts.
- **after**: clone at 0ddb202 + `checker-scope.patch` (byte-identical to `git diff -- .github/` of the worktree at 16:37).
- **after + proposed docs**: the same, plus `proposed-docs-delink.patch` (a proposal for four documents I may not edit; applied only in the clone).
- **after at 188195e**: the moved HEAD + `checker-scope.patch` (the patch applies cleanly). See "What changed under me" below.

## Part A: the real checker, read-only

### The packages

The folder `/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules/` was read only (`outputs/A1-package-versions.txt`).

- Its `package.json` and `package-lock.json` are **byte-identical** to ours (sha256 9a8c1f51… and 376ced43…).
- Each installed package's own `package.json` gives the version our pins and the lock name: **markdown-it 15.0.2, katex 0.19.0, github-slugger 2.0.0**. The seven transitive packages (argparse 3.0.2, commander 15.0.0, entities 8.1.0, linkify-it 6.1.0, mdurl 2.1.0, punycode.js 2.3.1, uc.micro 3.0.0) also agree with the lock and with `node_modules/.package-lock.json`, version, resolved URL and integrity string alike. No installed folder is outside the lock.
- Not checked: the installed files were not re-hashed against registry tarballs (that needs a download).

### How the scripts were run

`NODE_PATH` alone does not work: ESM ignores it, and node exits with `ERR_MODULE_NOT_FOUND` for `markdown-it` (`outputs/A0-node-path-attempt.txt`). A scratch copy of the scripts would not work either, because the CLI takes the repository root from its own location. So I used a resolve hook instead, `resolve_external_modules.mjs` (in this folder): it maps exactly the three bare names `markdown-it`, `katex` and `github-slugger` to that folder and nothing else. It is loaded with `NODE_OPTIONS="--import <hook>"`, which the child process of the CLI test inherits. `outputs/A2-resolution-trace.txt` shows where each name resolved (`.../node_modules/markdown-it/dist/markdown-it.mjs`, `.../katex/dist/katex.mjs`, katex.version 0.19.0, `.../github-slugger/index.js`).

The committed scripts ran in place. The CLI aborts here (below), so to give every check a real result anyway, `real_check_harness.mjs` runs the CLI's own main block with two recorded deviations: it skips each `external` prefix git rejects, and it uses an empty relocation map when `relocatedTargets()` throws. Everything else is the committed code.

### What the real run found at 0ddb202 (before)

| check | real result | file |
|---|---|---|
| CLI `node .github/scripts/check_research.mjs` | **FAIL, exit 1, aborts** before any check: `git ls-files -- ../experiments/README.md` exits 128 ("outside repository") | `outputs/before/01-cli.txt` |
| `relocatedTargets()` | **throws**: `research_link_targets.py` imports `oversight.records.checks.tools.relocation` from the canonicle layout (`ModuleNotFoundError: No module named 'oversight'`) | `04-harness.json.txt` |
| coverage (sections, phrases, bibliography, checkpoint, privacy, theory math) | **0 errors** | `04`, `05` |
| KaTeX 0.19.0, strict, on THEORY.md | **163 of 163 spans render** (and 134 of 134 at 21b654b^); 415 spans in all 245 checked documents, **no rendering failure in any document** | `04`, `06` |
| links (`checkLinks`, github-slugger 2.0.0 anchors) | **13 errors, all targets outside this repository** (list below); no missing heading, no duplicate anchor | `04` |
| documents the CLI would check | 245 (138 of them under `records/runs/`) | `04` |
| node tests, `test_research.mjs` | 10 of 13 pass. Fail: the CLI test (abort), the relocation test (python import), the PLANNED.md test (reads `../../../experiments/runs/PLANNED.md`, outside the repository: ENOENT) | `02` |
| all three `test_*.mjs` | 12 of 15 pass, the same 3 fail | `03` |
| register check | 3 errors: the two `../experiments/register/{hypotheses,lessons}/README.md: missing index`, and `theory/CLAIMS.jsonl is stale` | `07`; also `outputs/B0-register-check-before.txt` (worktree, 16:23) |
| `check_docs.py` | **crashes**: `git ls-files ... -- ../experiments/README.md*.md` exits 128 | `08` |
| Python checker tests (`unittest discover -s .github/scripts`) | 78 run, 2 failures, 18 errors | `09` |

The 13 links that leave the repository, all in documents I may not edit:

- `README.md`: 9 links, to `../experiments/` (`register/hypotheses/README.md`, `README.md` twice, `register/lessons/README.md`, `register/applications/README.md` twice, `guide/INSTALL.md`, `guide/USAGE.md`, `guide/DOCUMENTATION.md`). The README labels them "external" to the canonicle workspace.
- `design/PROGRAM-DESIGN-SOURCES.md`: 2 (`../../experiments/README.md`, `../../experiments/register/applications/README.md`).
- `package/src/README.md`: 1 (`../../../experiments/guide/USAGE.md`).
- `theory/RECONCILIATION-20261020.md`: 1 (`../../records/findings/audits/2026-10-20-obelisk-reconciliation/REVIEW.md`).

### Line by line against the #37 simulation

`compare_with_simulation.mjs` (`outputs/before/10-compare-with-simulation.txt`, and the same in `after/` and `after-with-proposed-docs/`):

| what #37 simulated or stubbed | #37 result | real result now | agreement |
|---|---|---|---|
| finished tree, coverage | 0 errors (simulated parts only) | 0 errors | same |
| negative control 1 (21b654b^ text) | 20 errors | 20 errors | same 20 errors, same order |
| negative control 2, adversarial (a) | 1: `empty replacement for: 1. **Constraints organize.**` | the same 1 | same |
| negative control 3, adversarial (b) | 2: `renamed heading still present: 9. …`, `heading target used twice: 2. …` | the same 2 | same, same order |
| negative control 4, adversarial (c) | 1: `renamed heading still present: 9. …` | the same 1 | same |
| theory math token list, 21b654b^ | 134, sha256 8f3b92a4…167d | 134, 8f3b92a4…167d | every token equal; display/inline flags equal (15 display) |
| theory math token list, HEAD | 163, sha256 6792afe9…9388 | 163, 6792afe9…9388 | every token equal; flags equal |
| per-file math counts | 163 / 15 / 15 / 0 | 163 / 15 / 15 / 0 | same |
| real JS with stubbed rendering (`realjs-stub-output.txt`) | stub error plus the guard errors | the guard errors only, word for word | same apart from the stub line |

**Now real that #37 only simulated or could not run:**
- the markdown-it 15.0.2 math extraction (token list and order, not just a Python reproduction);
- KaTeX 0.19.0 strict rendering of all 163 THEORY.md spans (#37 used KaTeX 0.16.47), and of all 415 spans across the 245 checked documents;
- github-slugger 2.0.0 heading anchors: 2,069 heading anchors, 2,201 anchors in all, and the duplicate-anchor check over 245 documents (`after/12-link-stats.txt`);
- `checkLinks` over 301 local links, 123 of them with a fragment. It found exactly the 13 out-of-repository links above, and no missing heading;
- the four #37 negative controls through the real checker. Each fails with exactly the simulation's errors (`05-negative-controls.txt`).

## Part B: the checks scoped to this repository

### What changed (`checker-scope.patch`)

1. **`program_scope.json`.** `external` is now `[]`, and the two `../experiments/runs/...` entries are gone from `excluded`. The description says why.
2. **`check_research.mjs`.**
   - **Scope guard.** The CLI now rejects any `program_scope.json` path that is absolute or starts with `..` ("program_scope.json path outside this repository").
   - **No `../obelisk/` alias.** `checkLinks` resolves a link with `posix.normalize`, so a target that leaves the repository keeps its `../` and matches no listed file. The old canonicle alias, which let `../obelisk/theory/...` count as `theory/...`, is gone. No document used it.
   - **No relocation.** `relocatedTargets()` returns an empty map. This repository has no relocation table, and the old helper imported Python code from outside the repository (`ROOT.parents[1]/oversight/...`). This only makes the check stricter: every link must resolve directly. `research_link_targets.py` is now unused; I left it in place.
   - **New output fields.** The CLI also reports `pinnedDocuments {count, sha256}` and `runRecordDocuments` beside `documents`. If the contract lacks the definition block, it adds the error `Contract: checkedDocuments.runRecordPattern missing` rather than throwing, so the other errors stay visible.
3. **`research_contract.current-edition.json`.** One new block, `checkedDocuments`, holds the definition (below), `runRecordPattern` `^records/runs/[^/]+/`, `atCommit` 0ddb202, **count 108** and **sha256 6ab9dbc7…e341**, a per-folder breakdown and a note. Every earlier key is unchanged; I loaded the file and compared each key.
4. **`test_research.mjs`.**
   - **CLI test.** It now asserts `errors: []`, PASS and exit 0. It checks `pinnedDocuments` against the contract block (no more literal 201), and checks that documents = pinned + run records.
   - **New: the checked set equals its definition.** It recomputes the set from `git ls-files` and `program_scope.json` and compares count and sha256 with the CLI's. This is the old pin's purpose ("link targets must not expand the checked set") tested directly.
   - **New: scope paths stay inside the repository.**
   - **Rewritten: a link that leaves the repository is rejected**, the old `../obelisk/` alias included. This replaces the test of that alias.
   - **Rewritten: no relocation table.** `relocatedTargets` is empty and a link only a relocation could resolve fails. `checkLinks` still honours an explicit map and still validates the mapped target. This replaces the canonicle relocation test.
   - **Removed: the PLANNED.md test.** That file is in canonicle's `../experiments/runs/` and is not in this repository.
5. **`claims_register.py`.** `RECORD_FOLDERS` keeps only `theory/conjectures` (C-) and `theory/changes` (TC-). `APPLICATION_FOLDERS` and `EXPERIMENT_FOLDERS` are empty. The docstring says why. **The two missing-index errors were scope only**: no H-, L-, I- or E- record *file* exists anywhere in this repository (`git ls-files` has none), and the folders were canonicle's sibling `../experiments/`. [Corrected after review finding 1: the register itself still holds 17 H- rows that point at those canonicle files; see "Review finding 1" below.] A C- or TC- header that links to an H-/L- id now fails as an unresolved link; none does today. The `approvals` command still reads `SOURCE_AUDIT_PATH` from the canonicle layout; `check` does not read it. I did not run `build`.

### The documents pin: definition

> The pinned document set is every Markdown file the research checker renders and link-checks, except Markdown inside a run folder. Checked means: each path `git ls-files` lists at the checked commit (plus the four reading files of `research_contract.json`'s `readingFiles`) [wording corrected after review finding 5] that ends in `.md` and does not start with a `program_scope.json` `excluded` prefix (an `included` prefix re-admits it). Not pinned means: a checked path matching `^records/runs/[^/]+/`, a file inside a `records/runs/<folder>/` run folder; `records/runs/README.md` itself is pinned. Run-folder Markdown is still rendered and link-checked, only not counted. `count` is the number of pinned paths; `sha256` is over the pinned paths sorted in JavaScript's default order, each followed by a newline.

At 0ddb202 that is 108 pinned (theory 85, .claude 6, design 5, package 4, .github 2, records 2, CLAUDE.md, LICENSE.md, README.md, tools 1 each) plus 137 run-folder files, 245 checked in all. I computed the 108 and the sha256 independently in Python from `git ls-files` before writing them, and the CLI reproduces both. The CLI does not enforce the pin; `test_research.mjs` does, as before.

### Before and after (all in clones at 0ddb202; real packages)

| check | before | after | after + proposed docs (clone only) |
|---|---|---|---|
| CLI | FAIL, exit 1: aborts on `../experiments` (git 128) | **FAIL, exit 1: exactly the 13 out-of-repository links**; coverage 0 errors; documents 245, pinned 108 / 6ab9dbc7…, run records 137; math 163/15/15/0 | **PASS, exit 0**, 0 errors |
| `test_research.mjs` | 10/13 pass | **13/14 pass**; only the CLI test fails, on the 13 links | **14/14 pass** |
| all `test_*.mjs` | 12/15 | 15/16 | **16/16** |
| real negative controls (`checkCoverage`) | all 11 negative cases FAIL, control passes | the same | the same |
| CLI end-to-end negative controls | not runnable (the CLI aborts) | not run (the CLI already fails on links) | every negative case FAILs; control PASS (table below) |
| KaTeX 0.19.0, THEORY.md spans | 163/163 | 163/163 | 163/163 |
| register check | 3 errors (2 missing index + stale) | **1 error: `theory/CLAIMS.jsonl is stale`** (pre-existing, not mine) | the same |
| `check_docs.py` | crashes (git 128) | runs: FAIL with the same 13 links ("link outside the repository") | PASS, 245 documents |
| Python checker tests | 78 run: 2 failures, 18 errors | **the same 20, same names** | the same |
| `pytest package/tests` | not rerun | 1 collection error (`No module named 'oversight'`, `package/tests/repository/`); with that folder ignored: 181 passed, **1 failed** (`test_installed.py::...test_console_example_writes_a_synthetic_reading`, the known baseline failure), 2 skipped | not rerun |

End-to-end through the CLI, on the clone where the CLI passes (`outputs/after-with-proposed-docs/11-cli-negative-controls.txt`). Each case edits that clone's contract or reading files, runs the CLI, and restores them:

| case | CLI | errors |
|---|---|---|
| control | PASS, exit 0 | none |
| negative control 1 (the five reading files from 21b654b^) | FAIL, exit 1 | the 20 of the simulation |
| adversarial (a), #37 file as is | FAIL | the guard error + `checkedDocuments.runRecordPattern missing` (the #37 files predate the new block) |
| adversarial (b), #37 file as is | FAIL | both guard errors + the missing-block error |
| adversarial (c), #37 file as is | FAIL | the guard error + the missing-block error |
| adversarial (a), (b), (c) rebased (`-v41`: the #37 edit plus the new block, nothing else; `make_adversarial_contracts_v41.py` asserts that) | FAIL each | exactly the #37 guard errors |
| wrong hash: §5 digest | FAIL | `Theory section changed: 5. Activation: L2` |
| wrong hash: theory-math sha256 | FAIL | `Original theory mathematics changed` |
| wrong hash: references sha256 | FAIL | `Current bibliography source changed` |
| contract unedited, one line added to THEORY.md §5 | FAIL | `Theory section changed: 5. Activation: L2` |
| wrong documents pin (count 107; or sha256 flipped) | CLI PASS (it does not enforce the pin) | `test_research.mjs` exit 1, CLI test fails with "the pinned document set changed" |

A first version of the patch threw a TypeError on the #37 adversarial files, because they lack the new block. That still failed, but for the wrong reason, and it hid the guard errors. Its outputs are kept in `outputs/after-v1-missing-block-threw/` and `outputs/after-with-proposed-docs-v1-missing-block-threw/`. The first before-run, from before the `-v41` cases were added, is `outputs/before-v1-first-run/`.

## What remains failing or unverified

1. **The CLI and its test fail in this repository on the 13 out-of-repository links.** They point at canonicle's `experiments/` and `records/` folders, in `README.md`, `design/PROGRAM-DESIGN-SOURCES.md`, `package/src/README.md` and `theory/RECONCILIATION-20261020.md`, none of which I may edit. `proposed-docs-delink.patch`, made by `make_docs_delink.py`, turns each link into plain text naming the canonicle path. With it, the CLI, all node tests and `check_docs.py` pass (shown in the clone only). Accepting declared external links in the checker instead would mean it reports dead links as fine, so I did not do that. The doc owners' choice; the theory file needs its owner.
2. **What changed under me: at the current HEAD 188195e the checker fails on coverage.** TC-022 (35e9bce) fixed the §8 equation without a contract refresh. As #37 predicted, the real checker reports `Theory section changed: 8. …` and `Original theory mathematics changed` (`outputs/after-at-188195e/`). Three node tests fail there: the CLI test, the coverage test and the proof-status test. A refresh of the §8 digest and the math sha256 is needed; the count stays 163. That is its own deliverable and I did not do it. At 188195e the pinned set is **109** (TC-022's file), sha256 `de14882477f7329f38bd2e69813e8fc75bf218bce6b4f237a89f33ce534877d1`, with 146 run-folder files. The pin catches the new program document as designed, and needs a re-pin to those values if this lands on 188195e.
3. **Not edited, now stale or dead** (all in `.github/scripts/`, left for a follow-up so this diff stays reviewable):
   - **`check_all.py`.** `EXTERNAL_INDEXES` and the register lane's "unavailable/external" allowance can no longer match, so that lane will now report a failure (the stale register), not unavailable. Its docs-lane probe will find "full scope available" and run `check_docs.py`, which fails on the 13 links.
   - **`LOCAL_CHECKS.md`** still describes the external closure.
   - **`research_link_targets.py`** is unused.
   - **`check_docs.py`** still looks for canonicle's relocation module outside the repository (`_sealed_link_resolves`; it is gated on that file existing).
   - **`test_claims_register.py`.** Its fixture copies `../experiments/register` and `../experiments/runs`, so 17 fixture tests error in `setUp`, before and after (the 18th error is the whitespace test, which asks git about canonicle paths). Two of them test H- records, a kind with no home here.
4. **Not run:** the GitHub workflow (no GitHub). KaTeX rendering is verified only for the documents the checker selects. Fragments into excluded, unselected targets are existence-checked only, by design. I did not run the checks under node 22, the workflow's version.

## For Will: what the documents pin now means

The research checker reads every document in the program and makes sure its formulas display and its links lead somewhere real. The "documents pin" is a number the test expects that count to equal. Before, the number was 201: that was a count from the old combined workspace, and it never matched this repository. Even a corrected count would have crept up each time someone filed a run folder, so it pinned nothing. Now the pin counts only the program's own documents (the theory, the design notes, the package and team notes, the read-me files), and not the run folders, which grow with every piece of work. Run folders are still checked, just not counted. Today that is 108 documents; the pin also records a fingerprint of exactly which 108. If a program document is added, removed or renamed, the test stops and asks for the pin to be updated on purpose. That happened during this work: the new theory change record added today makes it 109.

## How to reproduce

```sh
R=/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468
D=$R/records/runs/20261027-checker-scope; S=<an empty scratch folder>
git clone -q --shared --no-checkout $R $S/before && git -C $S/before checkout -q --detach 0ddb202
git clone -q --shared --no-checkout $R $S/after  && git -C $S/after  checkout -q --detach 0ddb202 && git -C $S/after apply $D/checker-scope.patch
git clone -q --shared --no-checkout $R $S/docs   && git -C $S/docs   checkout -q --detach 0ddb202 && git -C $S/docs apply $D/checker-scope.patch $D/proposed-docs-delink.patch
sh $D/run_all.sh $S/before before $S/out-before $S/t1        # steps 01-10, one file each
sh $D/run_all.sh $S/after  after  $S/out-after  $S/t2
sh $D/run_all.sh $S/docs   docs   $S/out-docs   $S/t3
export OBELISK_NODE_MODULES=/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules
export NODE_OPTIONS="--import $D/resolve_external_modules.mjs"
node $D/cli_negative_controls.mjs $S/docs                    # end-to-end controls (refuses a non-scratch path)
node $D/link_stats.mjs $S/after
python3 -I $D/make_adversarial_contracts_v41.py $R           # rewrites the three -v41 files from the current contract
python3 -I $D/make_docs_delink.py $S/docs                     # how proposed-docs-delink.patch was made (on a clean clone + checker patch)
```

First pass (committed by the head as 9f7f9b8): ran the committed checker, its node tests and the four #37 negative controls with the real markdown-it 15.0.2 / katex 0.19.0 / github-slugger 2.0.0 (versions verified against our pins and both lockfiles). All #37 simulated verdicts and math tokens agree line for line, and KaTeX 0.19.0 renders all 163 THEORY.md spans. Changed program_scope.json, check_research.mjs, test_research.mjs, the contract (checkedDocuments: 108 pinned at 0ddb202, run folders excluded from the pin) and claims_register.py (in-repository record folders only; the two missing-index errors gone). Every adversarial contract and every wrong hash still fails. Still failing: the CLI and its test, on 13 links in four documents I may not edit that point outside the repository (proposed-docs-delink.patch makes all node tests pass in a clone); the stale CLAIMS.jsonl (pre-existing); 20 Python checker test failures (unchanged); and, at the moved HEAD 188195e, the coverage check on TC-022's §8 edit, which needs its own contract refresh plus a re-pin to 109.

## Follow-up after 9f7f9b8 (2026-10-27, UTC 16:40 to 16:50)

The head committed the first pass as 9f7f9b8 and asked for three follow-ups (in `brief.md`, verbatim). This time the work and every run below are **in the shared worktree itself**, at HEAD 9f7f9b8, with my uncommitted diff. `followup.patch` is that diff for `.github/` and the four documents. Other sessions' untracked files were present: two run folders, two Lean files under `theory/proofs/lean/`, and `records/runs/20261027-theory-place-fix/review.md`, which appeared during the run. I touched none of them.

### 1. The four documents: links made plain text

`proposed-docs-delink.patch` applies unchanged; the four files had not changed since 0ddb202. It rewrites 12 lines carrying 13 links [line count corrected after review finding 5]: 9 links in `README.md`, 2 in `design/PROGRAM-DESIGN-SOURCES.md`, 1 in `package/src/README.md` and 1 in `theory/RECONCILIATION-20261020.md`. Each keeps its link text and is followed by "(canonicle `oversight/…`, not in this repository)".

**Why the theory file may be edited (the head's reason, recorded as asked):** turning a link into plain text that names the canonicle path changes no theory content. The sentence in `theory/RECONCILIATION-20261020.md` line 112 keeps every word. Only the link markup around "edition-binding review — external historical source-workspace path" becomes that text plus the canonicle path `oversight/records/findings/audits/2026-10-20-obelisk-reconciliation/REVIEW.md`. That file is not one of the five reading files, and no contract value covers it.

### 2. TC-022 refresh

A new block, `tc022CarrierRefresh`, is appended to `research_contract.current-edition.json` in the style of `tc020CarrierRefresh`. **It covers hashes and math only.**

- **Authority:** "head session, tracker #40 (contract refresh recorded under tracker #41), 2026-10-27: refresh after 35e9bce (TC-022, THEORY.md section 8 place(e) -> place(c) under TC-020); no theory text changed by this block, and it adopts nothing".
- **References:** `record` (this file), `change` (`theory/changes/TC-022-theory-place-symbol-and-register-notes.md`) and `sourceCommit` 35e9bce….
- **`theorySha256`:** predecessor c1d9b5e4…3f48, successor **8450c6ba5907aa5c80d3ab17f5305ccc7b81dffb294ea674da3c98976d909f9b**. The successor equals the value in the head's message and `shasum` of HEAD's THEORY.md.
- **Section 8:** `predecessorSections` → `sections`, keyed by the frozen heading "8. The interior accounted for by expressions" (current heading "8. The interior accounted for by cells"). The digest goes from dc139f2c…6aaa to **84e693facebd179d4d217168c09c24093f7a7616b40635e27fa3743cdf93c88f**.
- **Theory math:** `theoryMath` predecessor 163 / 6792afe9…9388, successor **163 / f07584ca673aea98af9691a75de04e5944eb90992294b0d5357826e7dd08a8e6**.

How the values were computed: `compute_tc022_values.mjs` uses the real markdown-it and katex and the checker's own section rule (`outputs/followup/F1-tc022-values.txt`). At 35e9bce^ every section and the math equal the tc020 values. At 35e9bce and HEAD, only §8 differs, and exactly one math token changes: index 135, the display equation at THEORY.md line 273, `\operatorname{place}(e)` → `\operatorname{place}(c)`. The count stays 163. No heading, phrase, bibliography or other section changes.

**Checker change (3 lines in `check_research.mjs`):** `checkCoverage` reads `tc022CarrierRefresh.sections` ahead of `tc020CarrierRefresh.sections`, and `tc022CarrierRefresh.theoryMath.successor` ahead of tc020's. Nothing else is read from the block.

**Consequence, intended but worth knowing:** tc020's §8 digest and tc020's theory-math value are now superseded and no longer read. A wrong value there passes, as the two "superseded" control rows below show. This is the same as for every older digest a later block replaces. The effective values, in tc022, fail when wrong.

### 3. The documents pin, re-pinned

Recomputed independently in Python from `git ls-tree HEAD` (the index equals HEAD) and the definition:

| commit | checked | pinned | run-folder files | pinned sha256 |
|---|---|---|---|---|
| 0ddb202 | 245 | 108 | 137 | 6ab9dbc7…e341 |
| 188195e | 255 | 109 | 146 | de148824…77d1 |
| 9f7f9b8 (HEAD) | 257 | **109** | 148 | **de14882477f7329f38bd2e69813e8fc75bf218bce6b4f237a89f33ce534877d1** |

**What counts:** the one pinned path added since 0ddb202 is `theory/changes/TC-022-theory-place-symbol-and-register-notes.md`. It is a change record outside the run folders, so it counts, and the pin is 109. None was removed. Every other Markdown file added since (13 files, in `20261022-ratification-reader`, `20261027-change-request-advice`, `20261027-checker-scope`, `20261027-lean-drawings`, `20261027-real-motion-scope` and `20261027-theory-place-fix`) is inside `records/runs/<folder>/` and does not count. The pin covers paths, not contents, so later edits to a pinned file (for example another session's current uncommitted edit of the TC-022 record) do not move it. The fingerprint did not change from 188195e to 9f7f9b8.

`checkedDocuments` now has `atCommit` 9f7f9b8, count 109, the sha256 above and theory 86 in `byTopFolder`, and its note records the old values and why the pin moved. The definition is unchanged.

### Results in the worktree (`outputs/followup/`; HEAD 9f7f9b8 + the uncommitted diff)

| check | target | result |
|---|---|---|
| CLI `node .github/scripts/check_research.mjs` | passes | **PASS, exit 0, 0 errors**; documents 257, pinned 109 / de148824…, run-folder files 148, THEORY.md math 163 (`01-cli.txt`) |
| `node --test test_research.mjs` | 14 of 14 | **14 of 14 pass** (`02`) |
| all `test_*.mjs` | | 16 of 16 pass (`03`) |
| register check | 1 error (stale) | **1 error: `theory/CLAIMS.jsonl is stale`**, exit 1 (`07`) |
| `check_docs.py` | | **PASS**, 262 documents (it also lists untracked Markdown) (`08`) |
| KaTeX 0.19.0 on THEORY.md | | 163 of 163 render (`04`, `06`, `F1`) |
| harness | | 0 coverage errors, 0 link errors, no rendering failure, no deviation (`04`) |
| four adversarial contracts (`checkCoverage`, `05`) | every one fails | **all fail**; see below |
| the same, end to end through the CLI (`11`, run on a scratch clone of 9f7f9b8 + `followup.patch`, because that script edits files) | every one fails | **all fail**; see below |
| Python checker tests | | 78 run: 5 failures, 17 errors (`09`); see note |

The four adversarial contracts are negative control 1 (the pre-TC-020 reading files) and adversarial (a), (b) and (c).

- **Rebased onto the follow-up contract** (`-head` files, made by `make_adversarial_contracts_v41.py <root> -head`): the #37 edit, with every other key equal to the current contract. These fail with exactly the #37 guard errors, through `checkCoverage` and through the CLI:
  - (a): `empty replacement for: 1. **Constraints organize.**`
  - (b): `renamed heading still present: 9. …` and `heading target used twice: 2. …`
  - (c): `renamed heading still present: 9. …`
- **Negative control 1** fails with the same 20 errors as the simulation.
- **The #37 files as is, and the earlier `-v41` files:** they also fail, with their guard errors plus the §8 and math errors (they lack the TC-022 block), and for the #37 files the missing `checkedDocuments` error. That is why `10-compare-with-simulation.txt` now shows extra errors for (a), (b) and (c), and math index 135 differing at HEAD: the #37 simulation predates TC-022.

Wrong values, end to end:
- **Fail with the expected error:** tc022 §8 digest flipped; §5 digest flipped; tc022 math sha256 flipped; tc022 math count 162; references sha256 flipped; one line added to §5 with the contract unedited.
- **Pass (expected; the value is superseded):** tc020 math sha256 flipped, and tc020 math count 162.
- **Documents pin wrong** (count 107, or sha256 flipped): the CLI passes and `test_research.mjs` fails ("the pinned document set changed").

The first follow-up run of `05` had only the tc020 math cases. Its output is kept as `05-negative-controls-v1-tc020-math-cases-only.txt`.

**Python checker tests:** they differ from the clone runs, and not because of this diff.
- Two new failures, `test_check_proofs` `test_repository_proofs_pass` and `test_circle_segment_is_proved_and_reproduced`, report "Unlisted Lean files: Obelisk/NeverRaisesInstances.lean, check/NeverRaisesInstancesAxioms.lean". **[Corrected after review finding 4]** I called these another session's untracked files. They were untracked when I ran at 9f7f9b8 plus the diff, but they are #42's files: committed in 7708f8a (#42), then registered in the claim map in e78b461 (#42). The account is in "Review fixes" below.
- `test_preserved_source_whitespace` fails here rather than erroring; git's answer for the canonicle paths it asks about differs between the worktree and a clone.
- The 17 claims-register fixture errors and the stale-register failure are unchanged.

### Follow-up: not done or not verified
- Nothing committed.
- `check_all.py`, `LOCAL_CHECKS.md`, `research_link_targets.py` and `test_claims_register.py` are unchanged; see item 3 above.
- The GitHub workflow and Node 22 were not run.
- The tc020 math and §8 values are superseded and unchecked, by design (above).

Follow-up finished (committed by the head as ae05186): follow-up in the worktree at HEAD 9f7f9b8. Applied the de-link to the four documents (13 links made plain text naming the canonicle path; no theory content changed). Added tc022CarrierRefresh (TC-022 / tracker #40: section 8 digest 84e693fa…, theory math 163 / f07584ca…), read by check_research.mjs ahead of tc020. Re-pinned checkedDocuments to 109 / de148824… at 9f7f9b8 (TC-022's change record counts; run folders do not). Ran with the real packages: CLI PASS; test_research.mjs 14/14; all node tests 16/16; register check 1 error (stale CLAIMS.jsonl, pre-existing); check_docs.py PASS. Every adversarial contract, negative control 1 and every effective wrong hash fails, through checkCoverage and through the CLI. Superseded tc020 math values pass by design. Python checker tests still fail (5 failures, 17 errors), two of them because of another session's untracked Lean files. Not committed.

## Review fixes (starscream, `review.md`: pass with changes, 5 findings), 2026-10-27, UTC 16:52 to 17:05

These were applied in the worktree and not committed. HEAD was bc95b42 when I ran the checks; it moved twice while I worked (280ae5b, bc95b42). `review-fixes.patch` is my diff for `.github/` and `README.md`. Outputs are in `outputs/review-fixes/`:
- **`clean-clone/`**: a `git clone --shared` of bc95b42 plus the patch. The review asked for this, because the worktree holds other sessions' edits and untracked files.
- **`worktree/`**: the shared worktree itself.

### Review finding 1: the register still holds 17 hypothesis rows that point at canonicle

The H- rows have been left unchanged and `build` was not run. **The fact:** `theory/CLAIMS.jsonl` at HEAD holds 17 rows with ids **H-001, H-002, H-003, H-004, H-005, H-006, H-007, H-008, H-009, H-010, H-011, H-012, H-013, H-014, H-015, H-016, H-017**. All are `unapproved`, and each has `source.path` `../experiments/register/hypotheses/H-0NN-….md`. That is canonicle's experiments home, which is not part of this repository. No other H-, L-, I- or E- row exists.

**Records in canonicle:** all 17 have a record file in the canonicle checkout at `/Users/founder/Developer/canonicle/oversight/experiments/register/hypotheses/`, which I read only (`outputs/review-fixes/F1-hypothesis-rows.txt`). The record headers give these statuses:
- H-001 to H-015: "proposed";
- H-016: "refuted";
- H-017: "insufficient-evidence".

I could not read that checkout's commit: git refuses it ("dubious ownership"), and I changed no git setting.

**What a rebuild would do:** a register rebuild (`claims_register.py build`) in this repository would mark all 17 `retired`, with the note "no longer present in the carriers or records". That is the reviewer's measurement, and it is the same with the old and the new script, because the folders were never in this repository. The two "missing index" lines that named this dependency are gone with the scope change. It now sits inside the one "stale" line.

**The decision is Will's:** keep the 17 as external references to canonicle's records, or retire them. The head files it. I corrected the docstring of `claims_register.py` to say this: there are no record files here, the 17 rows remain, a rebuild would retire them, and the decision is Will's. No row changed.

### Review finding 2: THEORY.md checked whole

- **Checker.** `check_research.mjs` (`checkCoverage`) now compares the sha256 of the whole THEORY.md with `theorySha256.successor` of the newest contract block that records one. Newest means the last such block in the file's key order; today that is `tc022CarrierRefresh`, 8450c6ba…. A mismatch gives `Theory file changed: THEORY.md sha256 differs from tc022CarrierRefresh.theorySha256.successor`. Text above the first `## ` heading is now pinned.
- **Contract.** The `tc022CarrierRefresh.scope` sentence now says the successor hash is enforced and the predecessor fields are documentary.
- **Node test.** New: "THEORY.md is pinned whole: a preamble edit fails". It checks that the file's sha256 equals the contract value. It then makes the reviewer's edit and asserts exactly that one error: "This is an editorial explanation, not approval of new definitions." → "This is the approved statement of the definitions.", which sits above the first section.
- **Negative control.** The reviewer's edit, with the contract unedited, is now a control in both scripts. It **fails** through `checkCoverage` (`05`) and through the CLI (`11`, exit 1) with that error. Before this fix it passed (review, F2).
- **Effect on other controls.** Controls that edit THEORY.md now also report this error: negative control 1 now has 21 errors (it had 20), (c) `-head` has 2 (it had 1), and the inserted line in §5 has 2. Each still fails.

### Review finding 3: the run-folder exclusion tied to its definition

The test "the checked set is exactly its definition" no longer uses the contract's pattern to compute the expected set. It writes the definition out: the pinned set is the checked set (tracked `.md` files outside the `excluded` prefixes) minus the paths under `records/runs/<folder>/`, and nothing else.
- It compares count and sha256 with the CLI's output, and `runRecordDocuments` with the number of run-folder files.
- It requires the contract's `runRecordPattern` to agree with that rule on every checked path.

**The reviewer's case now fails:** `runRecordPattern` widened to `^(records/runs/[^/]+/|theory/)`, with count and sha256 re-pinned to the CLI's new output. The CLI still passes, since it does not enforce the pin. `test_research.mjs` fails (exit 1) on "the checked set is exactly its definition" (`11`). Before this fix it passed.

### Review finding 4: the Python checker-test account

- **At ae05186 (the reviewer's clean clone):** 78 run, 4 failures, 18 errors.
  - Two of the failures (`test_repository_proofs_pass`, `test_circle_segment_is_proved_and_reproduced`: "Unlisted Lean files: Obelisk/NeverRaisesInstances.lean, check/NeverRaisesInstancesAxioms.lean") belong to **#42's committed files** (7708f8a). They are not another session's untracked files, as my follow-up section said; that is corrected in place above.
  - #42 has since registered the files in the claim map (e78b461).
- **At bc95b42 (HEAD) plus the patch, clean clone:** 78 run, **2 failures, 18 errors** (`clean-clone/09`).
  - The failures are `test_committed_register_is_current` (stale `CLAIMS.jsonl`) and `test_every_claim_map_id_has_a_row_or_a_reason` ("cells").
  - The errors are the 17 claims-register fixture errors and `test_preserved_source_whitespace`.
  - None of these is from #41's diff.
- **In the worktree:** 3 failures, 17 errors. The whitespace test fails there instead of erroring, because git answers differently for the canonicle paths it asks about.

### Review finding 5: wording

- **Reading files.** The contract's `checkedDocuments.definition` and RESULTS now say "the four readingFiles of research_contract.json". `theory/README.md` is read only inside `checkCoverage`.
- **Line count.** The de-link is "12 lines carrying 13 links".
- **The two README rows.**
  - E- row: now "experiments/runs/`<subject>/<yyyymmdd>-run-NN/` — external (canonicle `oversight/experiments/README.md`, not in this repository)". The path is whole again and every word is kept.
  - I- row: now "(applications — external: canonicle `oversight/experiments/register/applications/README.md`, not in this repository)", with no nested parentheses.

### Reruns after the fixes

| check | clean clone (bc95b42 + patch) | worktree |
|---|---|---|
| CLI | **PASS**, exit 0; documents 263, pinned 109 / de148824…, run folders 154 | **PASS**, exit 0; 264 / 109 / 155 |
| `test_research.mjs` | **15 of 15 pass** (14 plus the new whole-file test) | 15 of 15 |
| all `test_*.mjs` | 17 of 17 | 17 of 17 |
| register check (`check` only) | **1 error**: `theory/CLAIMS.jsonl is stale` | the same |
| `check_docs.py` | PASS, 263 | PASS, 266 (it also lists untracked files) |
| adversarial contracts, `checkCoverage` (`05`) | **every negative case fails**. Two cases pass, by design: the superseded tc020 math sha256 and count. | the same |
| adversarial contracts, end to end through the CLI (`11`, clean clone) | **every negative case fails**. The superseded tc020 math hash passes. The widened-pattern and wrong-pin cases pass the CLI and fail `test_research.mjs`. | not run (the script edits files) |

The four adversarial contracts are negative control 1 plus (a), (b) and (c). Each fails as the #37 file, as `-v41` and as `-head`. The `-head` versions fail with only their guard errors, plus the whole-file error for (c), whose case rewrites a THEORY.md sentence.

`10-compare-with-simulation.txt` now differs from the #37 simulation for the cases that edit THEORY.md, by the added whole-file error, and in math index 135 (TC-022). The #37 simulation predates both.

Review fixes finished (committed by the head as 4da24fb): review fixes applied in the worktree, not committed. F2: check_research.mjs now pins THEORY.md whole against the newest theorySha256 (tc022CarrierRefresh), with a new node test; the reviewer's preamble edit now fails through checkCoverage and the CLI. F3: the pin test computes the set from its definition (checked minus records/runs/<folder>/ files only); a widened pattern with a matching re-pin now fails test_research.mjs. F4: Python account corrected (4 failures and 18 errors at ae05186, the two Lean failures being #42's committed files; 2 failures and 18 errors at bc95b42). F5: wording and the two README rows fixed. F1: the 17 H- rows (H-001 to H-017, all with records in canonicle) are recorded, unchanged; keeping or retiring them is Will's decision. Reran at bc95b42, clean clone and worktree: CLI PASS; test_research.mjs 15/15; register check 1 error (stale); check_docs.py PASS; every adversarial contract and every effective wrong value fails. Superseded tc020 math values pass, by design.

## TC-023 refresh (tracker #47, recorded under tracker #41), 2026-10-27, UTC 17:20 to 17:35

These were applied in the worktree and not committed; `tc023-refresh.patch` is the diff for `.github/`. I ran after #47's errata commit (9dc19f7, `CLAIMS.jsonl` only). The five reading files are unchanged since 298ef8a, and THEORY.md's sha256 is 9f8f964f…. Outputs are in `outputs/tc023/`:
- `worktree/`: the shared worktree.
- `clean-clone/`: a clean clone of 9dc19f7 plus the patch; it also holds the end-to-end CLI controls in `11`.
- `P1`: the precedence equivalence check (below).
- `P2`: the computed values.

### The block

`tc023Refresh` is appended to `research_contract.current-edition.json` in the style of `tc022CarrierRefresh`. **It covers hashes and math only.**
- **Authority:** tracker #47, recorded under #41.
- **References:** `change` (`theory/changes/TC-023-expression-outside-quotation-and-register-notes.md`) and `sourceCommit` 298ef8a….
- **`theorySha256`:** 8450c6ba… → **9f8f964ff57026aaf0999012d0b47dd2dcffc3db0dbab38a25a98159b7aa652e**. The successor is enforced; the predecessor fields are documentary.
- **Section 3:** keyed by the frozen heading "3. Content, expression, state, and observation" (current heading "3. Cells, state, and observation"). The digest goes from 8abd9bf5… to **889b82ecc3f5779806038db97ebc43b375d54e6e6b9eb12e742485b768d5f562**.
- **`theoryMath`:** 163 / f07584ca… → **164 / 4476eb858cd22c73948cbc1a8b62721916567772406842c7cc1d75807f3ac03e**.

How the values were computed (`P2-tc023-values.txt`, `compute_tc023_values.mjs`, real markdown-it and katex, the checker's own section rule):
- At 298ef8a^ every value equals the contract.
- At 298ef8a only §3 differs.
- The math changes by exactly one inserted inline token, `A`, at index 18 (the `$A$` in the line 49 qualification). Every other token is unchanged and in order.

### The checker: newest block wins, without naming blocks

`checkCoverage` used to name its blocks: section digests came from `tc022 || tc020 || proofStatusCorrection || theoryClarification || frozen`, and the math from `tc022 ?? tc020 ?? frozen`. It now takes, for each, **the newest block that carries a value: the last in the contract's key order.** That is the same rule the whole-file check already used.
- **Same chain as before for the existing blocks.** With the pre-TC-023 contract, at 4da24fb, the generalized checker gives the same verdicts and the same errors in all 19 negative-control cases as the explicit chain did at bc95b42. `test_research.mjs` passes 15/15 there (`P1-precedence-equivalence.txt`).
- **Effect.** `tc023Refresh` needed no code change, and neither will the next hash-only refresh. Headings and required phrases are still read from `tc020CarrierRefresh` only.

### The tests

- **Whole-file test.** It now reads the newest contract block that carries `theorySha256` and checks THEORY.md against it. It expects the preamble edit's error to name that block. It names no block itself, so the next refresh needs no test edit; today it resolves to `tc023Refresh`.
- **The THEORY.md math count literal in the CLI test** (it was 163) failed at 164 in the first run, which is kept as `outputs/tc023/*-v1-math-pin-163/`. I set it to **164** with a comment citing TC-023. I left it a literal on purpose: it is an independent, hand-set witness, like the bibliography counts 101 and 83. If you would rather it follow the contract like the whole-file test, it is a one-line change, and then a math change would need no test edit either.

### The re-pin

Recomputed at HEAD 9dc19f7 in Python from `git ls-tree` and the definition: **110** pinned, sha256 **c3245c4bc153abdef182164bcf75ece48a22464596ab994d1f3d22c1433694ce**, theory 87. 269 are checked and 159 sit in run folders.
- **What counts:** the one path added since 9f7f9b8 is `theory/changes/TC-023-expression-outside-quotation-and-register-notes.md`. It is a change record outside the run folders, so it counts, and nothing was removed.
- **What does not count:** #47's own files are in `records/runs/20261027-expression-residue/`, a run folder.

The block's `note` records the pin history: 108 at 0ddb202, 109 at 9f7f9b8, 110 at 9dc19f7.

### Results (HEAD 9dc19f7 + the patch; real packages through the resolve hook)

| check | worktree | clean clone |
|---|---|---|
| CLI | **PASS**, exit 0, 0 errors; documents 269, pinned 110 / c3245c4b…, run folders 159; math 164/15/15/0 | the same |
| `test_research.mjs` | **15 of 15** | 15 of 15 |
| all `test_*.mjs` | 17 of 17 | 17 of 17 |
| register check (`check` only) | **1 error**: `theory/CLAIMS.jsonl is stale` | the same |
| `check_docs.py` | PASS, 273 (it also lists untracked files) | PASS, 269 |
| KaTeX 0.19.0, THEORY.md | 164 spans render (`04`) | the same |
| Python checker tests (not asked; recorded) | 3 failures, 17 errors (the whitespace test fails here instead of erroring) | 2 failures, 18 errors, as at bc95b42 |

**Adversarial set:**
- **The four adversarial contracts** (negative control 1 and (a), (b), (c)) fail in every version: as the #37 file, `-v41`, `-head` and the new `-tc023` (rebased onto the current contract, the #37 edit only). This holds through `checkCoverage` (`05`, both checkouts) and end to end through the CLI (`clean-clone/11`). The `-tc023` versions fail with only their guard errors, plus the whole-file error for (c), which rewrites a THEORY.md sentence.
- **Wrong values that fail:** the tc023 §3 digest; the tc023 math sha256; the tc023 math count 163; the tc023 whole-file sha256; the tc022 §8 digest (still the effective value for §8); the §5 digest; the references sha256; the preamble edit; and a line added to §5.
- **Superseded values that pass, as expected:** the tc020 and tc022 math values. In the CLI script one label still says "tc022 … flipped" without "superseded"; the result line is what matters. A widened run-folder pattern and a wrong pin pass the CLI and fail `test_research.mjs`.

TC-023 refresh finished (committed by the head as 76ac3ea): TC-023 refresh in the worktree, not committed. tc023Refresh added (TC-023 / tracker #47: whole file 9f8f964f…, section 3 889b82ec…, math 164 / 4476eb85…). The checker takes section digests, math and the whole-file hash from the newest block in key order, so later refreshes need no code change; this is equivalent to the old explicit chain on all 19 controls. The whole-file test reads the newest block; the math literal is now 164. checkedDocuments re-pinned to 110 / c3245c4b… at 9dc19f7 (TC-023's change record counts). Worktree and clean clone: CLI PASS; test_research.mjs 15/15; all node tests 17/17; register check 1 error (stale); check_docs.py PASS. Every adversarial contract and every effective wrong value fails, through checkCoverage and through the CLI. Superseded tc020 and tc022 math values pass, by design.

## Recheck R1: only refresh blocks may carry theory values, 2026-10-27

These changes are in the worktree and not committed; `tc023-r1.patch` is the diff for `.github/`. I ran at HEAD fe284ce. Outputs are in `outputs/tc023-r1/`, both `worktree/` and `clean-clone/` (a clean clone of fe284ce plus the patch, with the end-to-end CLI controls in `11`).

**The finding.** The newest-block rule read section digests, the math and the whole-file hash from *any* block. The reviewer planted a §5 digest in `checkedDocuments`, the documents-pin block whose authority says it "binds no theory text". That silenced the section error and left only the whole-file pin to catch the change.

**Both fixes are applied.**
1. **Marker.** The five refresh blocks now carry `"bindsTheoryText": true` as their first key: `theoryClarification`, `proofStatusCorrection`, `tc020CarrierRefresh`, `tc022CarrierRefresh` and `tc023Refresh`. Before marking, I checked that these are exactly the blocks carrying `sections`, `theoryMath` or `theorySha256`. Nothing else in those blocks changed. I used the explicit marker rather than `sourceCommit`, because `theoryClarification` and `proofStatusCorrection` have no `sourceCommit`.
2. **Checker.** `checkCoverage` reads section digests, the math and the whole-file hash only from marked blocks. If any other block carries `sections`, `theoryMath` or `theorySha256`, it adds the error `Contract: <block> carries theory values but is not marked bindsTheoryText`. `checkCoverage(documents, edition)` also accepts an explicit contract copy now (it defaults to the committed one), so the node test can check a planted contract in-process.
3. **Node test.** New: "only the listed refresh blocks may carry theory values".
   - It lists the five blocks by name. It asserts that exactly those are marked and exactly those carry theory values.
   - It runs the reviewer's case in-process: a line is added to §5, and its digest is planted in `checkedDocuments`. It asserts `Theory section changed: 5. Activation: L2` and the not-marked error.
   - A future refresh block must be added to that list on purpose, together with its marker.
   - The whole-file test now picks the newest *marked* block that carries a whole-file hash.

**Negative controls**, in both scripts (`05` through `checkCoverage`, `11` end to end through the CLI):
- **The reviewer's case, R1:** a line added to §5 with its digest planted in the unmarked `checkedDocuments`. It now **fails at the section check**, with 3 errors: the not-marked error, `Theory section changed: 5. Activation: L2`, and the whole-file error.
- **The variant:** the same, but `checkedDocuments` is also marked. The checker then reads the planted digest, so only the whole-file error remains. `test_research.mjs` fails on "only the listed refresh blocks may carry theory values", among others.
- **The four adversarial contracts:**
  - New `-r1` copies, made by `make_adversarial_contracts_rebase.py`, carry only the #37 edit. That edit is found by comparing each #37 file with the contract it was made from (0ddb202), so it is `requiredConcepts` for (a), and `headings` and `sections` for (b) and (c). The `-r1` copies fail with exactly their guard errors, plus the whole-file error for (c).
  - The older copies (the #37 files, `-v41`, `-head` and `-tc023`) lack the markers. They still fail, now with many more errors (12 to 16 each), because their refresh blocks are unmarked.
  - Negative control 1 fails with 21 errors.

### Results (HEAD fe284ce + the patch; real packages through the resolve hook)

| check | worktree | clean clone |
|---|---|---|
| CLI | **PASS**, exit 0, 0 errors; documents 269, pinned 110, run folders 159, math 164 | the same |
| `test_research.mjs` | **16 of 16** (15 plus the allowlist test) | 16 of 16 |
| all `test_*.mjs` | 18 of 18 | 18 of 18 |
| register check (`check` only) | **1 error**: `theory/CLAIMS.jsonl is stale` | the same |
| `check_docs.py` | PASS, 273 (it also lists untracked files) | PASS, 269 |
| adversarial set | every negative case fails, apart from the superseded tc020 and tc022 math values, which pass by design | the same, through `checkCoverage` and the CLI; the widened pattern and a wrong pin pass the CLI and fail `test_research.mjs` |

FINISHED: recheck R1 applied in the worktree, not committed. Theory values (section digests, math, whole-file hash) are now read only from blocks marked "bindsTheoryText": true, which are the five refresh blocks. Any other block carrying them is a checker error. A node test lists exactly those five blocks and runs the planted-digest case. The reviewer's planted §5 digest now fails at the section check, through checkCoverage and through the CLI. Reran at fe284ce, worktree and clean clone: CLI PASS; test_research.mjs 16/16; all node tests 18/18; register check 1 error (stale); check_docs.py PASS. Every adversarial contract fails, including the new -r1 rebased set. Superseded tc020 and tc022 math values pass, by design.
