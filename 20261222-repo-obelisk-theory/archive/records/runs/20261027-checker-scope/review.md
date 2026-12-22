# Review: checker scope, real node run, TC-022 contract refresh, de-linking (tracker #41, with the #40 contract refresh)

tracker #41 (and the #40 contract refresh). Reviewer: starscream. Owner: ratchet. Reviewed commits: `9f7f9b8` and `ae05186` on `claude/obelisk-head-handover-a8d468`. Date 2026-10-27.

**Verdict: pass with changes (5 findings).** What the commits claim reproduces at `ae05186` in a clean clone: the real CLI passes, 14 of 14 node tests pass, the register check shows the one stale error, `check_docs.py` passes, and every adversarial contract fails through the CLI. The scope guard rejects outside paths. The documents pin recomputes independently to 109 / `de148824…77d1`. Every TC-022 value recomputes. The 13 de-linked links keep their words. Nothing found is a hold. Two findings are about what the checks do not see, and both should be written down before anyone relies on "PASS":

- the 17 hypothesis rows in the register that depend on files outside this repository (F1);
- the THEORY.md opening paragraphs, which no check pins (F2).

## How I ran it

- **Clean clone.** I made a `git clone --shared` of the worktree into my scratchpad, checked out at `ae05186` with the remote removed. The shared worktree has other sessions' uncommitted edits (to `theory/CLAIMS.jsonl`, the TC-022 record and two Lean files) and untracked run folders, so I did not run checks there. Nothing was written to the repository except this file.
- **Packages.** I read the packages from `/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules` through the owner's `resolve_external_modules.mjs`, without copying, installing or editing anything.
  - Each package's own `package.json` gives markdown-it 15.0.2, katex 0.19.0 and github-slugger 2.0.0. These equal our pins. The seven transitive versions match RESULTS.md.
  - That folder's `package.json` and `package-lock.json` are byte-identical to ours: sha256 `9a8c1f51…` and `376ced43…`.
  - node v26.12.0.
- **Register check.** I ran only `check`, never the `build` subcommand. To answer question 5, I imported the old (`0ddb202`) and new scripts in the scratchpad and called their in-memory `build()` function, which `check` itself calls. Nothing was written.

## Reproduced

| check | result at `ae05186` (clean clone, real packages) |
|---|---|
| CLI `node .github/scripts/check_research.mjs` | PASS, exit 0, 0 errors; documents 259, pinned 109 / `de14882477f7…77d1`, run-folder files 150; math 163/15/15/0 |
| `node --test test_research.mjs` | 14 of 14 pass |
| `claims_register.py check` | exit 1; one line: `theory/CLAIMS.jsonl is stale` |
| `check_docs.py` | PASS, 259 tracked Markdown documents |
| `unittest discover -s .github/scripts` | 78 run, **4 failures, 18 errors** (see F4) |
| owner's `cli_negative_controls.mjs` on my clone | control PASS. Every one of these FAILs, exit 1, with RESULTS.md's errors: negative control 1 (20 errors); (a), (b) and (c) as the #37 files, as `-v41` and as `-head`; the tc022 §8 digest flipped; the §5 digest flipped; the tc022 math sha flipped; the tc022 math count 162; the references sha flipped; a line inserted into §5. The tc020 math sha flipped passes (superseded). A wrong documents pin (count 107, or the sha flipped) passes the CLI and fails `test_research.mjs`. The clone was restored clean afterwards. |
| `-head` adversarial files | I regenerated them from HEAD's contract with a scratch copy of `make_adversarial_contracts_v41.py`. All three are byte-identical to the committed files. Each differs from the contract only inside `tc020CarrierRefresh`: (a) `requiredConcepts`; (b) and (c) `headings` and `sections` for §9 only. So the new tc022 precedence, which covers §8, cannot mask them. |

### Check 1: scope

`program_scope.json` lists only in-repository prefixes, and `external` is `[]`. I put each of these into `external` (and `../records/` into `excluded`): `../experiments/README.md`, `theory/../../x`, `/etc` and `./../x`. Each gives `{"status":"FAIL","errors":["program_scope.json path outside this repository: …"]}` with exit 1. With `../experiments/` in `external`, three node tests fail, the scope test among them. Pass.

### Check 2: documents pin

- **Definition.** It is stated in `checkedDocuments.definition` and in RESULTS.md.
- **Independent recompute.** I wrote my own Python from `git ls-tree` and `program_scope.json`; it shares no code with the checker:

  | commit | checked | pinned | pinned sha256 |
  |---|---|---|---|
  | `0ddb202` | 245 | 108 | `6ab9dbc7…e341` |
  | `188195e` | 255 | 109 | `de148824…77d1` |
  | `9f7f9b8` | 257 | 109 | `de148824…77d1` |
  | `ae05186` | 259 | 109 | `de148824…77d1` |

  These equal the contract and RESULTS.md.
- **A wrong pin fails the test.** Count 107, or a flipped sha, makes `test_research.mjs` fail with "the pinned document set changed". The CLI does not enforce the pin, as RESULTS.md says. Pass.

### Check 3: TC-022 refresh

I recomputed every value from `theory/THEORY.md` at `ae05186`:

- **Whole file.** sha256 `8450c6ba5907aa5c80d3ab17f5305ccc7b81dffb294ea674da3c98976d909f9b`. At `35e9bce^` it is `c1d9b5e4…3f48`.
- **§8 digest.** `84e693fa…c88f` (predecessor `dc139f2c…6aaa`), from my own Python section split. Only §8 differs from `35e9bce^`, and §5 is unchanged at `630bdc53…`.
- **Math.** 163 tokens at both commits. sha256 `f07584ca…a8e6` at HEAD and `6792afe9…9388` before. Exactly one token differs: index 135, `\operatorname{place}(e)` → `\operatorname{place}(c)`.
- **The block's predecessor values** equal tc020's successor values.

**Side effect (superseded tc020 §8 and math values no longer read).** This is the same as every earlier replacement, not a new weakening:

- The digest chain was already `refresh || proofStatusCorrection || theoryClarification || frozen`, so a tc020 digest already made the older digests for that heading unread.
- `theoryMath` already used `refresh?.theoryMath?.successor ?? contract.theoryMath`.
- No `predecessor` or `predecessorSections` field in any block has ever been read by a check.

See F2 for what this leaves unchecked.

### Check 4: adversarial contracts

All fail through the CLI (table above). Pass.

### Check 5: register scope

See F1. The change silenced no enforcement: the check already failed, and `check_all.py`'s register lane now reports a fail instead of "unavailable". But it removed the only diagnostic that named a real dependency on outside records.

### Check 6: de-linking

- **Scope of the change.** `git diff 9f7f9b8 ae05186` on the four files changes 12 lines carrying 13 links.
- **Words kept.** With link markup stripped from the old lines and the inserted ` (canonicle `…`, not in this repository)` removed from the new ones, all 12 lines are identical. This includes the `theory/RECONCILIATION-20261020.md` line 112 sentence.
- **Paths.** Each canonicle path is the correct resolution of the old relative target from `oversight/obelisk/`.
- **Nothing left.** No pinned document at HEAD still has a relative link that leaves the repository.
- **No contract value covers the theory file.** I grepped: nothing hashes `RECONCILIATION-20261020.md`.

Pass, with a cosmetic nit (F5).

### Check 7: my adversarial cases on checkedDocuments

| case | result |
|---|---|
| new untracked `design/NEW.md` | not counted; tests pass. This is by definition, since the pin uses `git ls-files`. |
| the same file, `git add`ed | count 110; `test_research.mjs` fails on the pin |
| `design/ARCHITECTURE.md` renamed (count unchanged) | sha changes; the test fails (and the CLI fails on the now-broken links) |
| TC-022 moved into a run folder, plus a new `theory/changes/TC-099-x.md` (count unchanged at 109) | sha changes; the test fails |
| **`runRecordPattern` widened to `^(records/runs/[^/]+/\|theory/)`, count and sha re-pinned to the CLI's new output (23 / `c40b0963…`)** | **14 of 14 pass, CLI PASS.** All 86 theory documents leave the pin, while the prose definition still says only run-folder files are excluded. See F3. |

## Findings (ranked)

### F1 (medium). The register still holds 17 hypothesis rows that point outside the repository; the scope change removed the only diagnostic naming them

- **What the register holds.** `theory/CLAIMS.jsonl` at `ae05186` has 17 rows, `H-001` to `H-017`. Each has `source.path` `../experiments/register/hypotheses/H-0NN-….md`, a canonicle path. RESULTS.md and the new docstring say "No H-, L-, I- or E- record exists here". That is true of record files and not true of the register.
- **What the next `build` would do.** I compared the in-memory `build()` with the old and the new script. The rendered register is byte-identical: the folders were absent from this repository either way. Both would turn all 17 rows to `status: retired` with the note "no longer present in the carriers or records; the id stays reserved". That includes H-016 (record status "refuted") and H-017 ("insufficient-evidence"), whose records still exist in canonicle.
- **Why the scope change matters.** Before it, the two `missing index` lines said exactly this. Now it is folded into one "stale" line, together with 30 new CL rows and 66 changed rows that have other causes.
- **Fix.** Name the 17 rows in RESULTS.md and in the docstring. Hand the decision to the lead before anyone runs `build`: keep them as external rows, or retire them with an accurate note. This is register meaning, not checker plumbing (principle 1: a change to shared semantics comes back for integration).

### F2 (medium; pre-existing, but the TC-022 block suggests otherwise). Nothing pins THEORY.md above its first section, and the recorded whole-file hash is not enforced

- **What I did.** In the clean clone I changed the THEORY.md preamble sentence "This is an editorial explanation, not approval of new definitions." to "This is the approved statement of the definitions."
- **What passed.** The CLI passes. All 16 node tests pass. `check_docs.py` passes.
- **Why.** Section digests start at `## `, so nothing above the first `## ` is pinned. The math hash covers only formulas. `tc022CarrierRefresh.theorySha256` and both `predecessor` fields are recorded, but no check reads them.
- **Not new.** The section rule is unchanged since `0ddb202`, so #41 did not introduce the gap. But the block now records a whole-file hash that reads like a pin, and RESULTS.md's "hashes and math only" does not say it is documentary.
- **Fix.** Either enforce it (the THEORY.md sha256 equals `tc022.theorySha256.successor`, and each block's predecessor equals the previous block's successor), or label the fields as documentary in the block's `scope`. Then tell the lead the preamble is unpinned.

### F3 (low). `runRecordPattern` is not bound to its definition

The test checks that the pattern excludes at least the run-folder files, not at most. As shown in check 7, a widened pattern with a matching re-pin passes everything and drops all 86 theory documents from the pin. A re-pin is an explicit contract edit, so a reviewer would see it. But the machine field and the prose definition can drift silently.

Fix: in `test_research.mjs`, assert that the pattern is the literal `^records/runs/[^/]+/`. Or assert that every checked path outside `records/runs/<folder>/` is pinned.

### F4 (low). The Python checker-test account is out of date at HEAD

At `ae05186`, in a clean clone, the result is 4 failures and 18 errors. Not on #41: `test_repository_proofs_pass` and `test_circle_segment_is_proved_and_reproduced` now fail on `NeverRaisesInstances.lean` and its axiom check. Those files are **committed** in `7708f8a` (#42), not untracked as RESULTS.md says (that was true at `9f7f9b8` plus the diff). The other two failures, `test_committed_register_is_current` and `test_every_claim_map_id_has_a_row_or_a_reason` ("cells"), and the 18 errors are as before.

Fix: correct the RESULTS.md attribution. The lead should route the unlisted Lean files to #42.

### F5 (nit). Wording

- **Reading-file count.** The definition says "plus the five reading files". `contract.readingFiles` has four; `theory/README.md` is the fifth only inside `checkCoverage`. This has no effect at HEAD, since all are tracked.
- **Line count.** The brief and commit say "13 de-linked lines"; it is 12 lines carrying 13 links.
- **README rows.** In the E- row of `README.md`, the parenthetical now sits between "experiments/runs/ — external" and `<subject>/<yyyymmdd>-run-NN/`, which breaks the path. The I- row has nested parentheses.

## Not checked

- **Package integrity.** I did not re-hash the installed packages against registry tarballs (that needs a download).
- **Other runtimes.** Not Node 22 (the workflow's version), not the GitHub workflow, not `check_all.py` end to end, and not `pytest package/tests`.
- **The #37 comparison.** I did not re-derive the line-by-line comparison myself. I reproduced only its negative-control verdicts and error counts.
- **The theory change itself.** I did not judge TC-022's theory edit; that is #40's review. The contract refresh is only as sound as #40's acceptance. #40's review is untracked in the worktree at the time of writing.
- **Shared worktree.** I did not run checks in the shared worktree. The CLI also accepts **untracked** files as link targets (`ls-files --others`; pre-existing), so a PASS there can depend on files nobody has committed. My PASS is from a clean clone.
- **Out of scope.** I did not check whether `check_all.py`, `LOCAL_CHECKS.md`, `research_link_targets.py` and `test_claims_register.py` should be updated; RESULTS.md lists them as left over.

REVIEW: pass with changes (5 findings)

---

## Recheck of `4da24fb` (review findings 2-5 applied; finding 1 recorded and filed as tracker #48), 2026-10-27

tracker #41. Reviewed commit: `4da24fb` on `claude/obelisk-head-handover-a8d468`. As before, I ran everything in a clean `git clone --shared` checked out at `4da24fb`, with the remote removed. I used the same resolve hook and the same canonicle packages (read only), and did not run the register `build` subcommand. I rechecked only what changed: `check_research.mjs` (the whole-file check), `test_research.mjs`, the contract's `definition` and `scope` text, the `claims_register.py` docstring, two `README.md` rows, `cli_negative_controls.mjs`, and RESULTS.md.

**Recheck verdict: pass.** All five findings are closed: F2 to F5 are fixed, and F1 is recorded accurately and handed to Will as #48.

| item | result at `4da24fb` |
|---|---|
| CLI | PASS, exit 0; documents 264, pinned 109 / `de148824…77d1`, run-folder files 155 |
| `test_research.mjs` | 15 of 15 pass (14 plus the new whole-file test) |
| all `test_*.mjs` | **17 of 17** pass (this is the "17/17" in the brief; `test_research.mjs` alone is 15) |
| register check (`check` only) | exit 1, one line: `theory/CLAIMS.jsonl is stale` |
| `check_docs.py` | PASS, 264 |
| Python checker tests | 78 run, 2 failures (`test_committed_register_is_current`, `test_every_claim_map_id_has_a_row_or_a_reason`), 18 errors. This matches the corrected account. The #42 Lean failures are gone since `e78b461`. |

- **F2 (THEORY.md checked whole): closed.**
  - My preamble edit ("…not approval of new definitions." → "This is the approved statement of the definitions.") now fails through `checkCoverage` and through the CLI (`FAIL`, exit 1). The only error is `Theory file changed: THEORY.md sha256 differs from tc022CarrierRefresh.theorySha256.successor`.
  - My own extra case, removing the final newline of THEORY.md, also fails with that error.
  - The contract's `scope` now says the successor is enforced and the predecessor fields are documentary.
  - Remark, not a finding: the checker picks "the last block in key order that records `theorySha256`", but the new test names `tc022CarrierRefresh` directly. So the next refresh must update that test, which is a safe direction to fail in.
- **F3 (run-folder exclusion tied to its definition): closed.**
  - The widened pattern `^(records/runs/[^/]+/|theory/)`, with count and sha re-pinned to the CLI's output (23 / `c40b0963…`), still passes the CLI. It fails `test_research.mjs` on "the checked set is exactly its definition".
  - My own opposite case also fails that test: a pattern that matches nothing (`^nothing/`), re-pinned.
  - The test now writes out the rule and requires the pattern to agree with it on every checked path.
- **Adversarial set: still fails.** I ran a scratch copy of the updated `cli_negative_controls.mjs` on my clone. Every negative case gives FAIL, exit 1:
  - negative control 1, now 21 errors (the whole-file error added);
  - (a), (b) and (c) as the #37 files, as `-v41` and as `-head`. The `-head` versions fail with their guard errors only, plus the whole-file error for (c), which edits THEORY.md;
  - the tc022 §8, §5, tc022 math sha, math count and references-sha cases;
  - the line inserted into §5;
  - the F2 preamble case.

  The wrong-pin and F3 cases pass the CLI and fail `test_research.mjs`, as designed. The superseded tc020 math hash passes, as designed. The clone was restored clean.
- **F1 facts (RESULTS.md "Review finding 1", and the docstring): correct.** I checked each against the committed register and the canonicle checkout (read only):

  | RESULTS.md says | what I found |
  |---|---|
  | `theory/CLAIMS.jsonl` has exactly 17 hypothesis-type rows | 17, ids `H-001` to `H-017`; no L-, I- or E- row |
  | all are `unapproved` | all 17 |
  | each points at `../experiments/register/hypotheses/H-0NN-….md` | all 17 |
  | canonicle's `oversight/experiments/register/hypotheses/` has 17 records | 17 `H-0*` files |
  | record statuses: H-001 to H-015 "proposed", H-016 "refuted", H-017 "insufficient-evidence" | as stated |
  | the in-memory build retires all 17 | 17 retired |

  No register row changed. The docstring says there are no record *files* here, that the 17 rows remain, that a rebuild would retire them, and that the decision is Will's. RESULTS.md attributes the retirement measurement to this review. #48 is the lead's tracker entry; I did not read the tracker.
- **F4: closed.** The corrected account matches what I measured: 4 failures and 18 errors at `ae05186`, and 2 and 18 now.
- **F5: closed.** "Four readingFiles" in the definition; "12 lines carrying 13 links". The E- row now reads "experiments/runs/`<subject>/<yyyymmdd>-run-NN/` — external (…)" with every word kept, and the I- row has no nested parentheses.

**Not rechecked:** anything that did not change in `4da24fb`. As before, I did not run Node 22, the GitHub workflow, `check_all.py` or `pytest package/tests`. The CLI still accepts untracked files as link targets (pre-existing; my PASS is from a clean clone).

REVIEW: pass

---

## Recheck of `76ac3ea` (tc023Refresh; newest-block precedence; pin 110), 2026-10-27

tracker #41 (contract refresh for TC-023, #47). Reviewed commit: `76ac3ea` on `claude/obelisk-head-handover-a8d468`. As before, I ran everything in a clean `git clone --shared` at `76ac3ea` with the remote removed, using the same resolve hook and the canonicle packages read only. I did not run the register `build` subcommand.

**Recheck verdict: pass with changes (1 finding, low).**
- The three new values recompute.
- On every value in the pre-TC-023 contract, the new rule gives the same verdict as the old one.
- At HEAD, the only values now unread are the ones tc023Refresh replaces, and every tc023Refresh value fails when wrong.
- The one finding (R1) concerns what a *future* contract edit could do. No current value is affected.

### The three new values, recomputed from THEORY.md at `76ac3ea`

- **Whole-file sha256.** `9f8f964ff57026aaf0999012d0b47dd2dcffc3db0dbab38a25a98159b7aa652e`. At `298ef8a^` it is `8450c6ba…`, which equals the block's predecessor and tc022's successor.
- **§3 digest.** `889b82ec…f562`, from my own Python section split. The predecessor is `8abd9bf5…`, tc020's §3 value. Only §3 differs from `298ef8a^`.
- **Math.** 164 tokens, sha256 `4476eb85…c03e`; the predecessor is 163 / `f07584ca…`. Exactly one token is inserted, `"A"` at index 18. Removing it gives back the old list in order.
- **What changed between `4da24fb` and `76ac3ea`.** In THEORY.md, only the line-49 qualification. In the contract, only the new block and the re-pinned `checkedDocuments`.

### Documents pin

- **Independent recompute.** My Python from `git ls-tree 76ac3ea` gives 269 checked and **110 pinned, `c3245c4bc153abdef182164bcf75ece48a22464596ab994d1f3d22c1433694ce`**, equal to the contract.
- **What changed.** The one added path outside the run folders is `theory/changes/TC-023-expression-outside-quotation-and-register-notes.md`.
- **Minor.** `atCommit` is `9dc19f7`; the pin is unchanged from there to `76ac3ea`.

### Does the newest-block rule weaken anything?

I wrote a driver that changes one contract value at a time (one hex digit, or the count plus 1) and runs `checkCoverage` in a fresh process. It covers every section digest, every math successor and every whole-file successor, in every block.

- **Pre-TC-023 contract and THEORY.md (`4da24fb`), old checker against new checker: identical verdicts on all 18 cases** (the control plus 17 changes).
  - The new rule reads the same chain as before: tc022, tc020, proofStatusCorrection, theoryClarification, then the frozen values.
  - No other block (`predecessor`, `currentEdition`, `controls`, `formattingCorrection`, `bibliographySuccessor`, `checkedDocuments`) carries `sections`, `theoryMath` or `theorySha256`.
- **HEAD contract, new checker.**

  | outcome when wrong | values |
  |---|---|
  | fail | every tc023Refresh value (§3, math sha, math count, whole file); tc022 §8; tc020 §1, §4, §5, §10, §11 |
  | pass, already unread at `4da24fb` | theoryClarification §3 and §4; proofStatusCorrection §11; tc020 §8; tc020 math |
  | pass, newly unread | tc020 §3, tc022 math (sha and count), tc022 whole-file |

  The newly unread values are exactly the ones tc023Refresh supersedes. That is the same pattern as tc022 over tc020, and I accept it.

### Other reruns

| check | result |
|---|---|
| CLI | PASS, exit 0; documents 269, pinned 110 / `c3245c4b…`, THEORY.md math 164 |
| `test_research.mjs` | 15 of 15 |
| all `test_*.mjs` | **17 of 17** |
| register check (`check` only) | exit 1, one line: `theory/CLAIMS.jsonl is stale` |
| `check_docs.py` | PASS, 269 |
| Python checker tests | 78 run, 2 failures, 18 errors, as at `4da24fb` |
| `-tc023` adversarial files | regenerated from HEAD's contract with a scratch copy of the generator: byte-identical to the committed files |
| owner's `cli_negative_controls.mjs` on my clone | listed below; the clone was restored clean |

What the control script showed:
- **Control:** PASS.
- **Fail, exit 1:**
  - negative control 1 (21 errors);
  - (a), (b) and (c) in all four forms: the #37 file, `-v41`, `-head` and `-tc023`. The `-tc023` versions fail with only their guard errors, plus the whole-file error for (c);
  - each wrong tc023 value (§3, math sha, math count 163, whole file);
  - tc022 §8; §5; the references sha; the line inserted into §5; the F2 preamble edit.
- **Pass, as designed:** the superseded tc020 and tc022 math values. The F3 widened pattern and the two wrong-pin cases pass the CLI and fail `test_research.mjs`.

The whole-file test now selects the block by the checker's own rule, so it names no block. It still asserts that the preamble edit fails, and it is no weaker.

### Finding

**R1 (low). The newest-block rule lets any contract block override a section digest, including blocks whose authority says they bind no theory text.**

- **What the rule does.** `newest()` reads `sections` and `theoryMath.successor` from *every* object-valued block in key order. The old code named the four refresh blocks.
- **My adversarial case.** In the clean clone I added a line to §5 and put the matching §5 digest into the `checkedDocuments` block. That block's authority reads "administrative only, it binds no theory text and adopts nothing", and it sits after tc020 in key order.
- **Result.** The "Theory section changed: 5" error disappeared. Only the whole-file check still failed, because tc023Refresh is last and pins the whole file.
- **Why it is low.** No current value is affected, the change needs a contract edit, and the whole-file pin catches it today.
- **Why it still matters.** The section check is now backed only by that pin, and a block appended later could hold both values.
- **Fix (one line or one test).** Restrict `newest()` to refresh blocks, for example blocks carrying `sourceCommit`. Or add a test that lists exactly which blocks may carry `sections`, `theoryMath` or `theorySha256`.

**Not rechecked:** anything `76ac3ea` did not change. TC-023's theory edit belongs to #47's review. As before, I did not run Node 22, the GitHub workflow, `check_all.py` or `pytest package/tests`.

REVIEW: pass with changes (1 finding)

---

## Recheck of `a2024ef` (R1 applied: `bindsTheoryText` marker), 2026-10-27

tracker #41. Reviewed commit: `a2024ef` on `claude/obelisk-head-handover-a8d468`. As before, I ran everything in a clean `git clone --shared` at `a2024ef` with the remote removed, using the same resolve hook and the canonicle packages read only. I did not run the register `build` subcommand.

- **What changed:** `check_research.mjs`, `test_research.mjs`, and five `"bindsTheoryText": true` markers in the contract.
- **What did not:** nothing under `theory/` changed since `76ac3ea`.

**Recheck verdict: pass.** R1 is closed.

| check | result at `a2024ef` |
|---|---|
| CLI | PASS, exit 0; documents 269, pinned 110 / `c3245c4b…` (my Python recompute agrees), THEORY.md math 164 |
| `test_research.mjs` | 16 of 16 |
| all `test_*.mjs` | **18 of 18** |
| register check (`check` only) | exit 1, one line: `theory/CLAIMS.jsonl is stale` |
| `check_docs.py` | PASS, 269 |
| Python checker tests | 78 run, 2 failures, 18 errors (unchanged) |
| my value-flip driver (21 cases: every section, math and whole-file value in every block, changed one at a time) | verdicts **identical** to `76ac3ea`. The marker changes nothing for the real blocks. |

### My planted-digest case, through the CLI

Each case adds a line to §5 and plants the matching §5 digest in the `checkedDocuments` block.

| variant | CLI | `test_research.mjs` |
|---|---|---|
| `checkedDocuments` unmarked (my R1 case) | **FAIL**, three errors: `Contract: checkedDocuments carries theory values but is not marked bindsTheoryText`, **`Theory section changed: 5. Activation: L2`**, and the whole-file error | fails, including the new list test |
| `checkedDocuments` also marked `bindsTheoryText` | **FAIL**, whole-file error only (the marked block is now read for §5) | fails on "only the listed refresh blocks may carry theory values" |
| marked, **plus** a new marked block placed last that carries the edited file's whole-file hash | **PASS** | fails on that same list test |

The third variant is my own further case. It shows that the last line of defence is the list of five refresh blocks in `test_research.mjs`. Getting past it takes edits to both the contract and the test. That is the intended "re-pin on purpose" route, and a reviewer would see it, so it is not a finding.

### Adversarial set

I ran a scratch copy of the updated `cli_negative_controls.mjs` on my clone (restored clean afterwards). Every negative case is FAIL, exit 1:
- negative control 1 (21 errors);
- (a), (b) and (c) in every form;
- every wrong tc023 value; tc022 §8; §5; the references sha; the line inserted into §5; the F2 preamble edit;
- both R1 cases.

The older forms of the adversarial contracts (#37, `-v41`, `-head`, `-tc023`) now fail with many more errors. They have no markers, so their refresh blocks are reported and not read.

The new `-r1` forms fail with exactly the #37 guard errors:
- (a): empty replacement;
- (b): renamed heading still present, and heading target used twice;
- (c): renamed heading still present, plus the whole-file error, because (c) edits THEORY.md.

I checked each `-r1` file directly. It differs from the current contract only inside `tc020CarrierRefresh`, and that edit is identical to its `-tc023` counterpart apart from the marker.

As designed, the superseded tc020 and tc022 math values pass. The F3 case and the two wrong-pin cases pass the CLI and fail `test_research.mjs`.

**Not rechecked:** anything `a2024ef` did not change. As before, I did not run Node 22, the GitHub workflow, `check_all.py` or `pytest package/tests`. Finding 1 (the 17 hypothesis rows) is Will's decision under #48, not this review's.

REVIEW: pass
