# tracker #83: review of the research contract refresh for TC-025

```text
reviewer: starscream    owner: ratchet    lead: Obelisk head session    date: 2026-10-27
reviewed commit: 46c51e62421f60463ecbbf87e94e6a533c1e0a8d (HEAD of claude/obelisk-head-2-a53011; parent 3cbf925)
files under review: .github/scripts/research_contract.current-edition.json, .github/scripts/test_research.mjs,
  records/runs/20261027-contract-refresh-tc025/RESULTS.md
worktree .github/ equals HEAD (git diff --quiet HEAD -- .github); nothing committed by me; no tracker write.
probes: /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev83/
```

## Verdict: PASS WITH CHANGES (2 findings)

The contract change is right. I recomputed every value it pins with my own probes, and each one agrees with the committed block. The diff is limited to what the brief allowed. The checker and the tests pass. Every bad input I tried fails, except one weakness in the checker that was already there before this change (I3). Both findings are about wording in RESULTS.md. Neither one touches the contract or the test. No theory claim is adopted or changed: the block's `authority` says it "adopts nothing", and W-040's verbatim "The four" is in `theory/APPROVALS.jsonl` line 75.

## What I reproduced

1. **The theory values, computed my way** (`probe_values.mjs`). This probe reads THEORY.md from git objects, imports the checker's own `renderDocument`, splits sections with the checker's regular expression, and hashes `match[0].trim()`. It then applies the checker's newest-block rule to all eleven frozen sections.
   - At 7bd9dfc^: whole file 9f8f964f…, section 8 84e693fa…, math 164 / 4476eb85…
   - At 7bd9dfc and at HEAD: whole file **4ae95d90ec6fbe54…44c4**, section 8 **74509552789dfcae…4c67**, math 164 / 4476eb85…. The token list is identical (as lists) to 7bd9dfc^'s.
   - Every other section's digest at HEAD equals the digest the contract selects.
   - The committed `tc025Refresh` matches all of these: `theorySha256` predecessor and successor, `predecessorSections` and `sections` under the frozen key, and `theoryMath`.
2. **The documents pin, recomputed from the contract's prose definition** (`probe_pin.py`; my own code, not #61's `compute_pin.py`). It uses git trees, the scope prefixes, the four reading files and the run-folder pattern, sorts the paths, and appends a newline to each.
   - e6eae46 gives 111 / 7bb73aee… (the old pin).
   - 7bd9dfc, 0a7d9fe, fe6492f, 3cbf925 and 46c51e6 all give **112 / b6d1f408…66d1c9**, with theory at 89.
   - The one added path is `theory/changes/TC-025-the-four-drawings-stay-in-play.md`, and nothing was removed.
   - At 0a7d9fe there are 285 run-folder documents and 397 in all, as the new `note` says.
   - `atCommit` 0a7d9fe is an ancestor of HEAD, and the pin there equals the pin at HEAD.
   - #61 (e665ba5) re-pinned in place in the same way: `atCommit`, `count`, `sha256`, `byTopFolder.theory` and `note`. This change uses the same form.
3. **The diff against the parent** (`probe_blocks.py`).
   - 13 keys before and 14 after. Twelve blocks are byte-identical (compared by JSON serialisation).
   - `checkedDocuments` changed in exactly `atCommit`, `count`, `sha256`, `byTopFolder` (theory 88 → 89 only) and `note`.
   - `tc025Refresh` is new and last, with the same key set as `tc023Refresh`.
   - The file round-trips byte for byte at indent 2, and the frozen `research_contract.json` did not change.
   - `contract-refresh-tc025.patch` equals the commit's `.github/` diff (with index lines ignored), and its sha256 is 8bc3c9a0…, as stated.
4. **The checks at HEAD, in the worktree.**
   - CLI: PASS, exit 0, 0 errors, pinned 112 / b6d1f408…, math 164/15/15/0.
   - `test_research.mjs`: 16/16. All `test_*.mjs`: 18/18.
   - `check_docs.py`: PASS, with 401 documents, because the worktree holds more untracked run-folder files now.
   - `check_proofs.py`: PASS.
   - `check_all.py`: exit 2. proofs-structure, register, register-tests and docs pass. register/check is in the KNOWN state at 102a579c…, and the statement snapshot matches at cf97c224…. core-python, worlds tests, viewer reading/build and context-offline are UNAVAILABLE for the reasons RESULTS gives.
   - pytest (the brief's command): 181 passed, 1 failed (`test_installed.py`, the known failure), 2 skipped.
   - All of this agrees with RESULTS.
5. **Adversarial cases** (`probe_adversarial.py`, in a scratch clone at 46c51e6; the clone was clean afterwards):

| case | result |
|---|---|
| control | CLI PASS; test_research 16/16 |
| A: `tc025Refresh` removed | FAIL: section 8 and the whole file; test_research fails 5 tests |
| B: `tc025Refresh` moved before `tc023Refresh` | FAIL: the whole file is checked against tc023's value (so the order of the keys in the file matters, as the scope says) |
| C: section 8 keyed by its current heading instead of the frozen key | FAIL: section 8 |
| D: `bindsTheoryText` key deleted | FAIL: "carries theory values but is not marked" |
| E: one word added to the preamble | FAIL: the whole file |
| F: one sentence added to section 7 | FAIL: section 7 and the whole file |
| G: formula `$c$` added to the TC-025 note, **with both digests forged to match** | FAIL: "Original theory mathematics changed" only. The math pin holds by itself |
| H: section 8 digest planted in `checkedDocuments` | FAIL: "checkedDocuments carries theory values" |
| I: a new staged `theory/changes/TC-999-planted.md` | **CLI PASS** (113 / 436bf076…); test_research fails the CLI-counts test |
| J: `tc025Refresh` dropped from the test list only | CLI PASS; test_research fails the R1 test |
| K: `tc025Refresh.sections` gains a digest under a heading the frozen contract does not have | **CLI PASS** (see I3) |

The owner's six controls cover a changed hash, a cleared marker and an added formula. My cases cover the same three, plus forgery, ordering and placement. Case I behaves as RESULTS says: only `test_research.mjs` enforces the documents pin, and the CLI does not.

## Findings, ranked

**M1. RESULTS describes a "transient" that its cited evidence contradicts.** RESULTS line 113 says that in `outputs/18` "`git status` printed at the start and at the end of the run did not list my two modified files". The committed `outputs/18-check-all-fe6492f.txt` lists both ` M .github/scripts/research_contract.current-edition.json` and ` M .github/scripts/test_research.mjs` at the start (lines 4–5, 04:31:27) and again at the end (lines 46–47, 04:31:52). `outputs/12b` and `outputs/21` also list them. Whatever the owner saw, the file the paragraph cites does not show it. The speculation about "another session briefly changed the index" therefore rests on nothing in the record. This does not affect the contract: I confirmed the committed `.github/` files equal the patch and the worktree. *Change:* either withdraw the paragraph, or name the capture that showed the missing entries (it is not `outputs/18`) and keep it as unexplained.

**L1. The "not pinned" list is right about the contract but reads as if nothing guards CURRENT-POSITION.md line 271.**
- The research contract does not cover `theory/CURRENT-POSITION.md` or `theory/formalization/`. I confirmed this: both are `excluded` in `program_scope.json`, neither contract file names them, and the checker reads only the reading files and the scope.
- RESULTS states this plainly. But another check does guard line 271. `claims_register.py` reads `CURRENT-POSITION.md` and `formalization/RULES.md` (lines 67–68), and `check --statements` lists `refused theory/CURRENT-POSITION.md:271` with a line hash. In my clone, a one-word edit to line 271 moved the differences sha256 from cf97c224… to 2a6c9406…, so check_all's register lane would fail. fe6492f's re-pin of "the one refused-line hash" was exactly this.
- *Change:* add one sentence to "What is pinned and what is not". It should say that the contract does not cover line 271 or RULES, that the register statement snapshot does pin line 271's text as a refused-line hash, and that the TC-025 record's content is pinned by neither. I did not probe RULES 139, SIGNATURE 133 or LEAN 225.

**Notes (no change asked):**
- I1. The "departure from the brief" is disclosed correctly, and it is the form the code requires. The R1 test's comment (a2024ef, #41) says a new refresh block is added to the list together with its marker. #61 had no theory block, so it had no such edit. The lead can accept it as written.
- I2. The "bindsTheoryText set false" control and my case D (key deleted) give the same three errors.
- I3 (pre-existing, outside #83). The checker ignores a `sections` key that names no frozen heading (case K passes). A digest the checker never reads, with a misleading name, can sit in a refresh block unreported. This was not introduced here. It is for #41's owner if anyone wants it closed.

## What I did not check

- The GitHub workflow and node 22. I used node v26 locally, as the owner did.
- The full Python checker suite (`unittest discover -s .github/scripts`). check_all's guards and register-tests lanes ran parts of it.
- The UNAVAILABLE check_all lanes: core-python, worlds tests, viewer reading/build and context-offline.
- #41's original adversarial set. The checker code did not change in this commit.
- Whether the register snapshot also pins RULES 139, SIGNATURE 133 and LEAN 225 (L1 is probed for CURRENT-POSITION 271 only).
- I did not rerun the owner's `negative_controls.sh` itself. My cases overlap it and go further.
- Whether TC-025's theory text is correct. That is #80's review and out of scope here.
- `claims_register.py build`: never run.

## Recheck

```text
rechecked commit: f3a5ce28aeea34e90f733fba66c3958c863e13c6 (the latest commit touching this folder; parent 46c51e6)
```

**Verdict: CLOSED.**

**What changed.**
- `RESULTS.md` changed in two places: line 113 and the "Not pinned" bullet on CURRENT-POSITION.md.
- `review.md` and the `review-probe-*` files were added. The copied probe scripts and outputs are byte-identical to my scratchpad copies.
- Nothing under `.github/` or `theory/` changed between 46c51e6 and f3a5ce2 (`git diff --quiet`). The contract I reviewed is the contract at this commit.

**The findings.**
- **M1: closed.** The paragraph about a transient is replaced by a withdrawal. It cites `outputs/18` lines 4–5 and 46–47 and states that no index change is claimed. That matches the committed file.
- **L1: closed.** The bullet now says that CURRENT-POSITION.md line 271 is guarded by the register statement snapshot and that `check_all.py`'s register check would fail. It credits the measured hashes cf97c224… → 2a6c9406… to the reviewer, and those are my figures (`review-probe-reg_base.out` and `review-probe-reg_planted.out`). The content of the TC-025 record was already listed as pinned by neither check.

**One wording note, not blocking.** The next bullet, "The same holds for everything under `theory/formalization/`", now comes right after the new sentence about the register snapshot. It can be read as saying that RULES, SIGNATURE, LEAN and ONTOLOGY.json are also guarded by the snapshot. I probed only line 271 of CURRENT-POSITION.md. `claims_register.py` reads RULES.md, but I have not shown that the snapshot guards it or the other three. If the lead touches the line again, "is not covered by the research contract either" would be accurate. It does not reopen L1.
