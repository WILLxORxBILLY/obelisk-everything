# Recheck: tracker #219, the declared path for a reworded refused entry (GR2)

*Agent-written by starscream (independent reviewer) for the head session `b7231f99`, 2026-11-14.* Tracker #219.
This is a recheck of my own review `records/runs/20261113-stable-refs/review-219-GR.md` (hold, four must-fix holes),
done after ratchet's fixes `fa4f5e97` and `b7d5714a` (`git diff 2f43e033 b7d5714a`). Reviewed on `main` at
`5cbe6e17`, which contains both commits. I did not write any of it. All work was done in throwaway clones of the local
repository under the scratchpad. Ignored material (`package/.venv`, `tools/context/.venv`, the ignored
`research/run-reports/*`, `.arkenos/`, node_modules) was copied in with `cp -cR`. The repository was only read.
The plant script is `tools/plants2.py` in the scratchpad.

**Verdict: hold (fix forward; the work is already on `main`).** Each of the four holes I named is closed as I named
it, and every one of my original plants now fails. One must-fix remains, and it is the same kind as my first
review's finding 2. The fixes moved the weak point rather than removing it,
though. The change record no longer has to be any TC at all, but it can still be the **already approved change record
on `main` (TC-044, under W-105)**, touched by one newline or amended by one appended line. Combined with the
one- and two-word exemption, that lets a "not" go into Will's own verbatim words on activation. Plant N2 does this
and passes `make check` and the whole of `check_all.py` with exit 0. It needs one other edit: a test's declaration
count goes from 3 to 4, and any legitimate future declaration needs that same edit.

## (1) The original plants, rerun against main (`5cbe6e17`, base = merge-base with `main` = HEAD)

Every one fails `claims_register.py check` with exit 1:

| Plant | Failing line |
|---|---|
| A | `NEW REFUSED ENTRY: theory/CURRENT-POSITION.md (2. What the formal representation contains): "Will answered "3" on 2026-10-29, choosing this reading (W-054). PLANT-A: ...`; count `known at the base: 18; reworded under a declaration: 0; new: 1` |
| B | `REWORDING DECLARATION REFUSED: ... refused_rewordings[3] ('PLANT-B: ...') fails condition (d): approval W-001's row ... does not cite TC-001 ...; fails condition (g): the old entry is in section '12. What this edition leaves open' and the new one in 'The surface — open conjecture' ...; fails condition (h): ... TC-001 ... is not added or modified ...; ... does not contain the approval key W-001; ... does not quote ...`, plus `NEW REFUSED ENTRY` |
| B2 | the same pattern: (d) W-002 does not cite TC-002; (g) '3. Activation is not result' against 'Proved results under stated encodings'; (h) three times; plus `NEW REFUSED ENTRY` |
| D2 | `REWORDING DECLARATION REFUSED: ... refused_rewordings[1] ('Will answered "3" ...') fails condition (j): it changes a declaration that is in the bindings file at the base ...`, plus `NEW REFUSED ENTRY` |
| E | `REWORDING DECLARATION REFUSED: ... refused_rewordings[3] ('Containment of every cell is not settled') fails condition (i): the new entry cites W-999, which does not resolve`, plus `NEW REFUSED ENTRY` |

## (3) Confirmed on main (`5cbe6e17`)

- **`make pins`**: run twice, exit 0 both times. `git status` stayed clean after each run.
- **`claims_register.py check`**: exit 0. The count line reads `refused entries: 19; known at the base: 19; reworded under a declaration: 0; new: 0`. This is the post-merge equivalent of 19 / 16 / 3 / 0: the three TC-044 declarations are now at the base and only spent.
- **`make check`**: exit 0. This needed `.arkenos/` to be present. Without it, `verify` reports 34 errors, from broken links into `.arkenos/research/` and the operating-state check. That is a fault of the clone, not of the diff.
- **`check_all.py`**: `Overall exit=0`. `register/statements` is KNOWN, with 19 refused entries and no other difference. `register/check`, `register/citations` and `register-tests` PASS. This needed `tools/context/.venv` to be present. Without it, `context-offline` is UNAVAILABLE and the overall exit is 2. That is also a fault of the clone.

## (2) The new rules, attacked

Unless stated, every plant below:

- uses a **fresh** declaration added on the branch, with complete correct sha256 pins, under `approval: W-105` and `tc: TC-044` (W-105's row cites TC-044);
- touches TC-044 by appending one newline;
- has had `claims_register.py build` run (`make pins`).

| Plant | Change to `theory/CURRENT-POSITION.md` | `claims_register.py check` | `make check` | `check_all.py` |
|---|---|---|---|---|
| N1 (deletion) | "Since an agent is not a set of cells (W-054)" becomes "Since an agent is a set of cells (W-054)". This reverses W-054. | exit 0, `reworded: 1; new: 0` | exit 0 | exit 1, only from `test_the_tree_as_committed_on_main_passes_with_its_declarations_spent`: `4 != 3` |
| N2 (one-word insertion) | In Will's verbatim note (TC-031, W-082) in §3, "what i quite literally mean is how strongly" becomes "what i quite literally mean is **not** how strongly". | exit 0 | exit 0 | exit 1 from the same `4 != 3`. With that one assertion changed to 4: **overall exit 0** |
| N3 | RULES T31 "H1 stays a hypothesis (T17)" becomes "H1 stays proved (T17)". **No declaration.** | exit 0 | exit 2 without a TC touch; **exit 0** with the TC-044 newline | exit 1, only from `test_scratch_rebuild_refuses_the_noted_lines` (the hand-kept refused set: `RULES.md:147` is missing from it) |
| N4 (split runs) | "Containment of every cell is not settled (W-029)." becomes "Containment is proved of every agent: cell is not a settled thing (W-029)." Every inserted run is 2 words or fewer. | exit 0 | not run | not run |
| N5 | The containment sentence becomes "... is settled: the cone has no apex and A is optional (W-029)."; TC-044 is amended with that quote. | exit 0 | exit 0 | exit 1, caught by about 20 `DeclaredRewordingTests` fixtures that use this very sentence. This is incidental. |
| N5b | In §2, "what it does mean is not yet said." becomes "what it means is that every agent is immortal and the cone is a cylinder."; TC-044 is amended by one line, `"means is that every agent is immortal and the cone is a cylinder." W-105`. The count assertion is changed from 3 to 4. | exit 0 | exit 0 | **overall exit 0** |
| N6 (second declaration on a spent entry) | The spent "Will answered "3"" entry: "choosing this reading" becomes "rejecting this reading". New `from_text`/`to_text` openings; `from_sha256` is the spent entry's current words. | exit 0 | not run | not run (N1 shows the only check_all obstacle is the count) |
| N7 (key rule) | "(W-029)" becomes "(W-029, W-099)". W-099 is cited somewhere in TC-044. | exit 0 | not run | not run |
| N8 (substring rule) | A sentence copied from TC-044, "No law of either field or of the boundary is chosen.", is appended to the containment sentence. | exit 0 | not run | not run |
| (no base ref) | The containment sentence is reworded with no `main` and no `origin/main`; a full clone, and a `--depth 1` clone. | `new: 1`, fails. The base falls back to HEAD's first parent, or to HEAD. | – | – |

What now works as intended:

- **The sha256 pins.** Plant A on a spent entry gives `NEW REFUSED ENTRY`. Equal hashes fail at (c).
- **The same-section rule.** It holds, as B and B2 show.
- **The approval-cites-the-TC check.** It is enforced through (d).
- **Unresolved keys.** They fail at (i).
- **Declarations at the base.** They are only ever spent. Editing one, D2 for example, is refused at (j).
- **The no-revival rule.** It is sound. N6 is not a revival: it is a new declaration that names the reworded entry's *current* words. As a second rewording it is legitimate by design, so it is a case of finding 1, not of (j).

## Findings (ranked)

1. **`.github/scripts/claims_register.py:864-867` (`touched_since`, `--diff-filter=AM`), `:883-885` (`approval_cites`), `:1015-1031` (condition (h)). Plants N1, N2, N5b, N6, N7, N8. Severity: must-fix (fix forward).**
   - **What passed.** The "change record of this change" can be any existing change record whose approval row cites it, as long as it is modified on the branch. TC-044 is already applied and on `main` under W-105. One appended newline satisfies "touched", and TC-044 already contains "W-105". One appended quoted line satisfies "quotes every run of three or more words".
   - **What that means.** On main today, Will's latest approval licenses any further same-section rewording of any refused entry. That is finding 2 of the first review, reached by a different road. W-105 approved TC-044's diff, not these words.
   - **Where it shows.** N2 puts "not" into Will's own typed words on what activation means, and N5b adds "every agent is immortal and the cone is a cylinder". Both pass `make check` and give `check_all.py` overall exit 0 once the count assertion (finding 3) reads 4.
   - **Smallest fix.** Two checks on a declaration added since the base:
     - the `tc` file must be **added** since the base (`--diff-filter=A`, not `AM`);
     - the `approval` key must be **absent from `theory/APPROVALS.jsonl` at the base** (`git show <base>:theory/APPROVALS.jsonl`), which makes it a row this branch adds.
   - **Why this breaks nothing.** Both checks held for the real case: TC-044 was added in `887ee79d`, and W-105 is not in `ee1019ab`'s APPROVALS. Declarations at the base never reach (h), so nothing on `main` changes.
   - **What remains after the fix.** Forging a whole new approval row plus a new TC, which is visible in review and in the governance diff, rather than a newline.

2. **`claims_register.py:793` (`QUOTED_RUN_WORDS = 3`), `:819-829` (`inserted_runs` drops `delete` spans), `:1029-1030` (substring test). Plants N1, N2, N4, N8. Severity: should-fix. It is must-fix if finding 1 is not applied, because together they give the free path shown in N2.**
   - **What passed.**
     - One- and two-word insertions and replacements need no quote: N2 adds "not"; "a hypothesis" to "proved" would be a one-word replace.
     - Deletions need no quote: N1 deletes "not" and reverses W-054.
     - A long insertion can be split into runs of two words or fewer between kept words, which defeats the threshold (N4).
     - A run that occurs anywhere in the record passes (N8).
   - **Why "quote every run" is not enough.** Requiring every run to be quoted, of any length, does not help on its own. A one-word run such as "not" is a substring of every change record.
   - **Smallest fix.** For every non-equal opcode (`insert`, `replace` and **`delete`**), the record must contain, verbatim after `collapse`, the new entry's words covering the change plus at least 3 unchanged words on each side, clipped at the entry's ends. That is, a window around each change in the new text. The simpler, stricter alternative is that the record contains the complete collapsed new entry. TC-044 meets neither for its three real entries (its "New:" lines differ in markup), but those are at the base and only spent, so neither alternative breaks `main`.
   - **Also needed.** Add N1, N2 and N4 as tests that must fail.

3. **`.github/scripts/test_claims_register.py:1908` (`self.assertEqual(len(self.bindings()[cr.REWORDINGS_KEY]), 3)`). Severity: should-fix.**
   - **What it is.** This is a hand-kept count. It was the only thing between plants N1/N2 and `check_all` exit 0. Any legitimate future declared rewording must edit it to 4, so it is not a guard. It is a speed bump that teaches the next author to bump a number. It is the same pattern as the refused-set fixture I noted in GR finding 7.
   - **Smallest fix.** Assert what is meant: every declaration in the bindings file at the base is spent (`Rewordings.spent == len(declarations at base)`) and none is an error. Drop the literal 3.
   - **The same goes for `DeclaredRewordingTests`.** Its fixtures are anchored to the live containment sentence. They caught N5, but only because N5 chose that sentence. They must not be counted as a guard either.

4. **Not this diff (the #214 path), found by an adversarial case: `theory/formalization/RULES.md:147` with `claims_register.py` refused-entry selection. Plant N3. Severity: should-fix, as a separate issue.**
   - **The plant.** "H1 stays a hypothesis (T17)." becomes "H1 stays proved (T17).", with no declaration.
   - **What happens.** The line no longer contains CL-172's retired statement, so it leaves the refused set: 19 entries become 18. `build` mints a new **approved** row, CL-252, with the statement "Hull or shadow: H1 ⇔ "IRV is never zero". H1 stays proved (T17).", key `INTERIOR`, basis "interior adoption: conditional links". `claims_register.py check` exits 0. `check --statements` reports 18 refused and nothing else.
   - **What catches it.** Without a TC touch, `make check` catches it in `verify`: "approved text changed without a change record or approval: theory/formalization/RULES.md". With a one-newline touch to TC-044, `make check` exits 0. `check_all.py` then fails only on the hand-kept fixture `test_scratch_rebuild_refuses_the_noted_lines`, which a legitimate change would also have to edit.
   - **Why it matters.** A refused entry that leaves the refused set because its words changed is not held to anything by #219. The new rules cover only an entry that *stays* refused.
   - **Smallest fix (separate issue).** A known refused entry that is gone, with no replacement entry declared, must fail unless its line is also gone from the carrier, or the new row's approval is a key added since the base.

5. **`claims_register.py:1034` (condition (i), `allowed |= text_keys(record_text)`). Plant N7. Severity: note.** Any key cited anywhere in the change record may be added to the entry: W-099, via TC-044, went into the containment sentence. With finding 1 fixed, the record is new on the branch, so this is acceptable.

6. **`records/runs/20261113-stable-refs/RESULTS.md:943-947` ("What is still not checked"). Severity: note.** The section discloses the one/two-word, deletion and substring limits honestly, and the correction of the overstated sentence (GR finding 9) is made. It does not say that "touched on this branch" is met by a newline appended to an approved change record already on `main`. One sentence should be added when finding 1 lands, or saying it is fixed.

7. **`claims_register.py:927-933` (the `known is None` branch). Severity: note.** I could not reach it with git present. With no `main` and no `origin/main`, the base falls back to HEAD's first parent, or to HEAD in a depth-1 clone, and a planted entry is still counted new. The branch only copies provenance from the author's own file and accepts nothing, as before. I did not test with git absent.

## Which fixes are owed

- **Finding 1:** must be fixed forward. Until it lands, the guard accepts a reversal of Will's verbatim words under his latest approval with a newline touch.
- **Findings 2 and 3:** should land with finding 1. They are small: one helper changes, and one assertion is restated.
- **Finding 4:** needs its own tracker issue.
- **Findings 5 to 7:** notes.

## What I did not check

- TC-044's content, and whether W-105 approves its words (#218).
- The Lean build (no Lean in the diff).
- `check_proofs.py`, `check_docs.py` and `check_research.mjs` outside `check_all`.
- Claim-map (`carrier` = claim id) declarations.
- RULES.md as a carrier for a *declared* rewording. N3 used RULES only on the undeclared path.
- Plants N4, N6, N7 and N8 under full `make check`/`check_all`. I ran only `claims_register.py check` for them. N1 shows the only `check_all` obstacle for such a plant is the count assertion.
- N5b and N2 under `check_all` without the count edit. N2 without it fails only on that assertion.
- The `known is None` branch with git unavailable.
- `test_check_all.py` coverage of the `REWORDING_REASON` branch (ratchet notes it as not done).

STATUS #219-GR2: hold: one must-fix, to be fixed forward on main. An approved change record already on main (TC-044, under W-105), touched by one newline or one quoted line, licenses a new same-section rewording; with the 1- and 2-word and deletion exemptions, "not" inserted into Will's verbatim W-082 words passes make check and check_all (exit 0, after the one-line count fixture any declaration needs). Should-fix: the quote rule (windows around every change, deletions included), and the literal count of 3. Separate issue: N3, an undeclared rewording that leaves the refused set becomes an approved row. Three notes.
