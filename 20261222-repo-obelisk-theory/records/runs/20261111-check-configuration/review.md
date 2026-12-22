# Review: check configuration (tracker #149)

Agent-written 2026-11-11 by starscream (independent reviewer) for the Claude Code session `e13cf057`. Owner of the work: ratchet. Nothing here adopts anything; a passing check adopts nothing.

## Verdict: pass with changes (3 findings to act on, 5 notes)

The changes do what RESULTS.md says, and I found no check that was made to pass by weakening it for any file outside the seven declared ones. Every result I could rerun matched. Two parts of the new mechanism are looser than they need to be: the fallback to a second folder, and the `elided` exemption. I built a bad input against each and both got through (findings 2 and 3). Neither lets anything through in the repository as it stands, but both should be closed before the mechanism is relied on. The documents re-pin is correct, and in my view it is bookkeeping (finding 6).

**What was reviewed.** Nothing is committed. HEAD and `main` are both `ada0dae`, so I reviewed the working tree of the shared checkout on branch `claude/session-e13cf057-20261111`. The diff is `git diff -- .github/scripts/` without `check_proofs.py`. This verdict applies only to these bytes (sha256):

| File | sha256 |
|---|---|
| `.github/scripts/LOCAL_CHECKS.md` | `21a8c254ce684b98a628d174fb8e85f8fd369e27b1b67fe230be26a3def4a2b7` |
| `.github/scripts/check_all.py` | `a8fb2bf6757e1439b514b4aaade7451745c040daf7044c656ddf62b1d6499d08` |
| `.github/scripts/check_docs.py` | `72a82f8a71ffedd7339561c181f3503781715d0cbe5766c304e39f1995e8d889` |
| `.github/scripts/check_research.mjs` | `d5c81d47616e435917efb2e573f3cb9c0389fc262f07df6acd0dacaea63472f1` |
| `.github/scripts/program_scope.json` | `055e4427fda8d5ecc17ee30810814bbfa31a6328d47d240c3fef4a09d2a6aa83` |
| `.github/scripts/research_contract.current-edition.json` | `f5dd09aba3cadefb39983166b60db1f5fb81af93667e1a2b9167f5f70e16067c` |
| `.github/scripts/test_check_all.py` | `391976ec0a79cc45c249953950dab09c40a920c0924b2dcd1f27ba3d5e52ece5` |
| `.github/scripts/test_check_docs.py` | `7bc53f490971bc96a57557bf7f8c8095631f1ed26001f58292084846bba2aaf9` |
| `.github/scripts/test_research.mjs` | `7e219def1e86d1590ab4a8ea89088a99c5213a322f40fcac8c8cbdc20e2b90f6` |
| `records/runs/20261111-check-configuration/RESULTS.md` | `902736f05043f5886bf236a244289ea25df094bcc6c862338d23a48fe9a3b2c6` |
| `records/runs/20261111-check-configuration/verify_refresh_blocks.py` | `8c4c55f5f387bf6bfd72b818fcd8d1cd13dccf0be6ee66388e74712a47ede845` |

## What I reran (results match RESULTS.md)

- `node .github/scripts/check_research.mjs`: exit 0.
- `python3 .github/scripts/check_docs.py`: `PASS: local file links in 942 tracked Markdown documents`, exit 0.
- In `.github/scripts`: `python3 -B -m unittest test_check_docs test_check_all` gave 34 tests OK. `node --test test_*.mjs` gave 19 pass, 0 fail.
- `make check`: exit 0 (241 package tests OK, 2 skipped; repository and operating-state verifiers passed).
- `python3 .github/scripts/check_all.py`: overall exit 1. The only failures were `register/statements`, `register/check` and `register-tests/unittest`. Every other lane passed, including core-python, worlds and viewer/reading. Evidence: `.arkenos/runs/20261111T215010187688-local-checks/`.
- `git diff --stat -- theory/CLAIMS.jsonl .github/scripts/claims_register.py .github/scripts/tests` printed nothing. `git status --short` on the three run folders printed nothing, so the run records are unmodified.
- I did not run `claims_register.py build`. I did no install or download and did not set `OBELISK_FETCH_CACHE`.

## Findings

### 1. Must fix (process): the verdict covers uncommitted bytes; commit exactly these, together

The tracker rule asks for a committed version to be reviewed. Because Will has not yet said to commit, I pinned the reviewed bytes in the table above instead. Correction:
- (a) Commit these files unchanged, and compare their hashes with the table before closing. Any difference means a recheck of what changed.
- (b) Put the run folder in the same commit. The new pin note in `research_contract.current-edition.json` cites `records/runs/20261111-check-configuration/RESULTS.md` as its evidence, and that file is currently untracked.
- (c) Keep any other new Markdown outside `records/runs/` out of that commit. Such a file would change the pinned set and break the test again, which is how the 145 pin went stale. There is none right now: `git ls-files --others --exclude-standard -- '*.md' | grep -v '^records/runs/'` is empty.

### 2. Should fix: "own folder first, then the declared folder" lets a broken own-folder link pass when the declared folder happens to hold the same name

I tested this in a scratch copy of the repository (a fresh `git init` of `.github/scripts`, `theory/` and the three run folders) and, for the Node checker, against the real file list. I appended three Markdown links whose targets were the bare names README.md, THEORY.md and PROOFS.md to `records/runs/20261110-angle-test-out/FINAL-APPEND-BLOCK.md`. The run folder has none of these files, so all three links are broken there. **Both checkers passed them**, because `theory/README.md`, `theory/THEORY.md` and `theory/PROOFS.md` exist (`check_docs.py` lines 70-75; `declaredBaseTargets` in `check_research.mjs` around line 180).

The other cases behave correctly:
- A target missing from both folders still fails, in both checkers. For example `changes/TC-099-nope.md` gives "missing local target … (also missing relative to theory/)".
- The same theory-relative link in an undeclared run-folder file still fails, so the mechanism is limited to the listed files.
- An entry that names a missing file, a folder `../`, a folder `/etc/`, or a folder that is really a file (`theory/THEORY.md`) is an error.

There is no current exposure. I recomputed all 29 links in the seven files: 3 resolve from their own folder, 23 resolve only from the declared folder, and the 3 `...` resolve nowhere. The risk is any future edit or entry, and the mechanism is general.

Correction: in each `linkBases` entry, pin the sha256 of the declared file, and make both checkers report an error when the file no longer matches. Run records are immutable, so the pin costs nothing, and the per-file resolution that has been verified cannot then absorb a new link without notice. As an alternative, report a link in a declared file as an error when it resolves in both folders, and say in the description that the fallback cannot tell a broken own-folder link from a theory link with the same name.

### 3. Should fix: `elided` accepts any literal, so it can silence a real broken link

`link_elisions` (check_docs.py lines 74-88) only checks that `elided` is a non-empty list of non-empty strings. In the scratch copy I set `"elided": ["changes/TC-099-nope.md"]` on the `FINAL-APPEND-BLOCK.md` entry and added a Markdown link with the target changes/TC-099-nope.md to that file. **`check_docs.py` reported nothing for it.** `check_research.mjs` would still catch it outside a code span, since it ignores `elided`. Inside a code span neither checker would.

The stated limits do hold. `...` in another declared file still fails, and so does `...` in an undeclared file.

Correction:
- (a) Restrict the allowed values to elision marks: exactly `...` or `…`, and reject anything else.
- (b) Report an error when an elided target does not occur in its file, so a stale exemption is caught.
- (c) Or rely on the content pin from finding 2, which also freezes this.

### 4. Note: one entry is only a holder for `elided`; Node needs only two of the seven entries

`records/runs/20261110-angle-test-out/LINE-TABLE.md` contains no theory-relative link, only the three `(...)`. Its `linksRelativeTo: "theory/"` therefore has no effect. Its `why` text ("the quoted lines keep links relative to theory/", program_scope.json line 39) is inaccurate for this file. Suggested wording: "holds only elided links; no link resolves against theory/".

For `check_research.mjs`, only two entries matter: `20261111-cell-pixel-expression/CURRENT-POSITION.PROPOSED.md` (9 links) and `SUPERSEDED-ADDITIONS.md` (1). Those are the 10 errors. In the other five files the theory links sit in code spans, which the Markdown parser does not read as links. Nothing is wrong with that, but RESULTS.md finding 1 reads as if all seven entries serve both checkers.

### 5. Note: the four refresh blocks are of the listed kind; adding them changes no value the checker reads

I checked this independently rather than through the owner's script:
- The 12 marked blocks are in key order.
- The `theorySha256` chain is unbroken from `tc022CarrierRefresh` to `tc037Refresh`.
- `tc037Refresh`'s successor equals the sha256 of today's `theory/THEORY.md` (the file is clean against HEAD).
- All 11 frozen sections match the digest the checker selects, through the `tc020CarrierRefresh` heading map. The in-force sources are `tc034Refresh` (§1), `tc037Refresh` (§4), `tc036Refresh` (§8, §11) and `tc032Refresh` (§10).

I also confirmed the owner's limit. No commit on any branch holds a THEORY.md with `tc032Refresh`'s successor (`cc4c21eb…`) or `tc034Refresh`'s (`bad3949b…`). I hashed every THEORY.md in `git log --all`.

What this means:
- The allow-list in test 6 never constrained values; it only lists names. `checkCoverage` reads every block marked `bindsTheoryText` whether or not the test lists it. These blocks' values were therefore already in force before this change, and adding the names lets nothing new through.
- What the guard no longer does is fire for these four. It had been firing on `main` since they were committed.
- The unverifiable values are both intermediate whole-file hashes and `tc032Refresh`'s §4, §8 and §11 digests. All of them are superseded, so they are inert. They would come back into force only if a later block were removed.

I agree with adding all four. Correction (optional): add that one sentence to the test comment at `test_research.mjs` lines 80-82.

### 6. Note (the judgement asked for): the 145 -> 310 re-pin is bookkeeping under W-066

I verified every claim:
- My own recomputation from `git ls-tree` at `ada0dae`, with that commit's scope and readingFiles, gives 310 paths with sha256 `c1fe3cada4…aba`. At `9b54c62` it gives 145 with `e77bfdb7…c06ac04`. Both equal the pins.
- Nothing was removed. The 165 additions are research +157 and theory +8. By the commit that first added each file: `da48e2a` 138, `6860954` 12, `6dc5ee2` 9, `b296db0` 2, `de2e8b1` 2, `260eebb` 1, `ca8f29b` 1. All seven commits are on `main`.
- Between `d01d3a8` and `ada0dae`, `check_research.mjs` and `research_contract.json` are unchanged. `program_scope.json` only gained the two exclusions.
- On a fresh tree of `260eebb` the test fails only on the pin (`count: 146` against 145). On its parent `ef50064` all 16 tests pass.
- The two files carrying the 10 link errors were added in `de2e8b1`, which supports the claim that the pin failure was "hidden from `de2e8b1`".

My view is that the re-pin does not bless the 138 experiment files into the checked set. They have been rendered and link-checked as program documents since `da48e2a` landed on `main`, because `program_scope.json` does not exclude them. The pin is only a fingerprint of which files are members. Re-pinning to match what is on `main` is the case W-066 names ("re-pinning a fingerprint after an allowed change").

A separate question did go unasked when `da48e2a` landed, and the re-pin neither creates nor settles it. Should held-out application experiments (the commit itself labels them "application scenarios (not adopted theory)") sit in the program reading set at all, or be excluded the way `research/handoffs/` is? I suggest the lead records that as an open bookkeeping question. It does not block this work.

Small inaccuracy: RESULTS.md says da48e2a added "127 Markdown files" under `system-cycles-20261031/` and 13 under `obelisk-experiments-20261012/`, which sums to 140, not 138. At `ada0dae` the set holds 123 and 13 from those folders; the rest of the 127 are presumably the `inputs/theory/` files excluded later. Correct the sentence.

### 7. Note: the interpreter default changes where, and therefore which lanes actually run

`check_all.py` lines 417-429. The tests in each lane are the same. What changes is that three lanes which used to report UNAVAILABLE now run and pass: core-python, worlds and viewer/reading. That adds coverage and removes none.

- `--python` remains an ordinary argparse override (I read the code but did not run it).
- The guard against a stale install is `PACKAGE_PROBE` (lines 112-131). It hashes every checkout `.py` file against the installed copy, and it passed. It compares in one direction only: extra installed files and non-`.py` data are not compared. That gap predates this work.
- "UNAVAILABLE now means a real absence" is true only narrowly. It now means "no satisfying interpreter at that one fixed path, or the invoking interpreter fails". Other installed interpreters are not searched, which is by design.

### 8. Note: the Windows branch is untested in substance

`test_default_package_python_is_the_package_venv_when_present` builds its expected path with the same `os.name` expression as the code it tests. It therefore cannot catch a wrong Windows path. RESULTS.md already says so.

## Things changed that RESULTS.md does not mention

None found. The diff matches the change table, including the edit to the `program_scope.json` description and the extension of the scope test.

## What I did not check

- `python -m pytest package/tests`.
- The Windows path.
- An actual run with `--python` pointing elsewhere.
- `test_research.mjs` at `6dc5ee2` or `de2e8b1`; I ran it only at `260eebb` and its parent.
- The content of the 138 experiment files.
- The logic of `verify_refresh_blocks.py`; I read its log and recomputed the in-force values myself.
- Other sessions' uncommitted edits in the checkout.
- `check_proofs.py` (out of scope).

All scratch copies are in my session scratchpad. Nothing was left in the repository except this file.

REVIEW: pass with changes (3 findings)

## Recheck, 2026-11-11 (tracker #149)

Agent-written by starscream. Only what changed was rechecked.

### Verdict: pass

Findings 2, 3, 4 and 8 are closed, and the corrections to RESULTS.md for finding 6 are closed. Finding 1 is still the lead's, at commit time. Finding 5 was optional and was not acted on. Neither blocks. There is one new note, below.

**Hashes verified.** I hashed the files myself and they match the values ratchet reported:

| File | sha256 (prefix) |
|---|---|
| `check_docs.py` | `d0ad87a1` |
| `check_research.mjs` | `af84f4c1` |
| `program_scope.json` | `36c168c8` |
| `test_check_docs.py` | `48ec2464` |
| `test_research.mjs` | `e5908931` |
| `test_check_all.py` | `5ba91d10` |
| `RESULTS.md` | `60b876d0` |

`check_all.py` (`a8fb2bf6`), `LOCAL_CHECKS.md` (`21a8c254`) and `research_contract.current-edition.json` (`f5dd09ab`) are unchanged from the table above. Finding 1 now applies to these new bytes.

### Findings

**Finding 2 (content pin): closed.**
- All seven `sha256` pins in `linkBases` equal both the committed blob at HEAD (`git show HEAD:<file>`) and the working-tree file.
- I rebuilt the scratch copy with the new scripts and repeated my earlier attack: three links to the bare names README.md, THEORY.md and PROOFS.md appended to `FINAL-APPEND-BLOCK.md`.
  - `check_docs.py` now reports "content differs from its sha256 pin". The file also loses its declared folder, so all of its theory-relative links fail, the three new ones included.
  - `check_research.mjs` (`declaredBaseTargets` with `checkLinks`, against the real file list) reports the same pin error and the three missing targets.
- Further cases:
  - A one-byte change (a trailing space) to `20261110-fixed-cells/SUPERSEDED-ADDITIONS.md` fails its pin in `check_docs.py`.
  - The same one-byte change to `CURRENT-POSITION.PROPOSED.md` fails its pin in `check_research.mjs`.
  - A missing pin and a malformed pin (`ABC`) are each an error in both checkers.

**Finding 3 (`elided`): closed.**
- `"elided": ["changes/TC-020-cells-are-the-fundamental-units.md"]` is rejected: "'elided' must be a non-empty list of elision marks ('...' or '…')".
- `["..."]` on a file that has no `(...)` is rejected, and so is `["…"]` on a file without it: "elided target does not occur in the file".
- The real entry on `20261110-angle-test-out/LINE-TABLE.md` passes.

**Finding 4: closed.** The `why` text of the LINE-TABLE entry now says the file holds only elided links and that none resolves against `theory/`. RESULTS.md no longer implies that all seven entries serve both checkers.

**Finding 6 (RESULTS.md wording): closed.**
- RESULTS.md line 47 now gives 123 + 13 + 2 = 138 for `da48e2a`. That matches my earlier recount.
- RESULTS.md line 101 records the open question of whether `research/experiments/` belongs in the program reading set, without deciding it.

**Finding 8: closed.** `test_default_package_python_is_the_package_venv_when_present` now writes the expected paths literally for `posix` and `nt` (`package/.venv/bin/python3`, `package/.venv/Scripts/python.exe`). It replaces only `check_all`'s own `os` module, and the code under test reads only `os.name`.

### New note: elisions still apply while a file fails its pin

In `check_docs.py`, `link_elisions` does not consult the pin, so a declared file that has changed keeps its `elided` exemption. The run still fails on the pin error itself, so nothing gets through. A one-line tidy-up would skip elisions for a file that fails its pin. This is a note, not something to act on.

### My own file

`check_docs.py` read four link-shaped test inputs inside code spans in this file (finding 2: README.md, THEORY.md, PROOFS.md; finding 3: changes/TC-099-nope.md). I reworded them as plain text with the same meaning; `grep -c '](' review.md` now gives 0.

RESULTS.md line 90 still says docs/links fails on this file. That is now out of date: docs/links passes. The owner should correct the sentence.

### Reruns after the rewording

- `python3 .github/scripts/check_docs.py`: PASS on 957 documents, exit 0.
- `node .github/scripts/check_research.mjs`: exit 0.
- `python3 -B -m unittest test_check_docs test_check_all`: 36 tests OK.
- `node --test test_*.mjs`: 20 pass, 0 fail.
- `make check`: exit 0.
- `python3 .github/scripts/check_all.py`: overall exit 1, evidence `.arkenos/runs/20261111T220902653275-local-checks/`. The failing lanes are exactly:

| Lane | Cause | Related to this work? |
|---|---|---|
| `register/statements` | Claims register, tracker #48 | No; failed before this work |
| `register/check` | Claims register, tracker #48 | No; failed before this work |
| `register-tests/unittest` | Claims register, tracker #48 | No; failed before this work |
| `proofs-structure/check` | See below | No |
| `proofs-structure/guards` | See below | No |

Every other lane passes, docs/links included.

The two proofs-structure lanes are a new failure, and it has nothing to do with this work. The log says "Unlisted Lean files: Obelisk/SurfaceBook.lean … Obelisk.lean does not import SurfaceBook"; the guards lane has 29 failures carrying the same message. `theory/proofs/lean/Obelisk/SurfaceBook.lean` is an untracked file written at 16:10 today by another session, after my first review run, where proofs-structure passed. No file in #149's diff touches proofs. It needs to be filed with whichever session owns that file.

REVIEW (recheck): pass
