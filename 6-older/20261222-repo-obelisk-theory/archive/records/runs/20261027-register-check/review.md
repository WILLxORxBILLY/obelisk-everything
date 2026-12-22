# Review: register statement check (tracker #57)

Reviewer: starscream. Date: 2026-10-27. Owner: ratchet.
Reviewed commit: `3213efc` (branch `claude/obelisk-head-handover-a8d468`), from a clean `git archive 3213efc` export in the reviewer's scratch directory. Parent for comparison: `3213efc^` (`84221e6`), exported the same way.

`theory/CLAIMS.jsonl` sha256 was `a43a353b8094ddf0241a8ca8bd4337151263e1ca2bbc1f4ef7291756e843aa05` in the worktree and in the export before, between and after every run. `build` was never run. Everything that wrote a file wrote into throwaway copies in the scratch directory.

## Verdict

**Pass with changes (6 findings).** The mode does what the commit says, and the 53 differences reproduce exactly. The problem is the claim that the snapshot test is "the alarm the manual comparison used to be". That is not established. The snapshot pins ids and carrier line numbers, not text. So a further edit to any row or line already in the known set passes silently, and those are exactly the rows TC-020 to TC-023 have been editing (F1). F1 should be closed before any theory-change record cites this check in place of a manual comparison.

## What was reproduced

1. **Plain `check` is unchanged.** The diff touches `main()` only in two places: it adds the subparser options, and it branches early when `--statements` is given. The rest of `main()` and every helper on the plain path are byte-identical to the parent. I ran the parent's and the new script's plain `check` on the same export, and their outputs were identical: "theory/CLAIMS.jsonl is stale …", exit 1. `check --rebuild-out X` without `--statements` is rejected with exit 2.
2. **`check --statements` on the export reports 53 differences, exit 1.** The breakdown is 1 statement differs (`exterior-links`), 20 gone, 0 returned and 32 added: 27 carrier lines plus the five claim-map ids `cells`, `cell-rules`, `week-facts`, `heredity` and `never-raises-instances`. The four gone rows marked "no hand note" are CL-029, CL-104, CL-179 and CL-203. The output is line-for-line identical to the committed `check-statements-output.txt`, apart from the shasum lines and the scratch path. The rebuild's sha256 matches the recorded `43eced6d…` (317 rows). The register was byte-identical afterwards, and the scratch directory was removed (nothing was left in `$TMPDIR`).
   - Running in the live worktree gave 54. The extra one is `cell-admissibility`, which was then another agent's uncommitted claim-map edit and is now committed at `f42b7f8` (#59). So the repository snapshot test (`test_current_repository_differs_only_by_the_listed_set`, and the "53" in the byte-identity test) already fails at the current HEAD. That is the snapshot working as intended, but the owner or the lead should know it is red now.
3. **The ignored-field list is complete at the top level.** I scanned all 285 committed rows. 26 top-level fields occur, and the only ones that never appear in a 317-row rebuild are `tc_applied` (34 rows) and `tc_note` (19 rows). No nested key exists only in the committed register. `revised_from` (15 rows) and `carrier_note` (14) are builder fields, but some of their values were written by hand (CL-166, exterior-links and others under TC-021). The mode treats them as builder fields. That is consistent with "only `statement` is compared", but it means hand edits to those values are not visible (see F3).
4. **The tests.** I ran `python3 -I -m unittest discover -s .github/scripts -p test_claims_register.py -v` on the export with Python 3.9.6; pytest is not installed in the system Python.
   - At `3213efc`: 36 tests, 2 failures, 17 errors. At the parent: 25 tests, 2 failures, 17 errors.
   - The sets of failing and erroring test names are identical. The 17 errors come from `FixtureTests.setUp` copying `../experiments/register`, which is absent. The 2 failures are `test_committed_register_is_current` and `test_every_claim_map_id_has_a_row_or_a_reason`.
   - All 11 new tests pass. I read each one:
     - The planted register edit (CL-001 + " Planted edit.") asserts the exact set {exterior-links, CL-001}. It is a real test.
     - The removed-row test asserts that the removed statement reappears as exactly one added row, and that `exterior-links` reappears.
     - The byte-identity checks compare raw bytes before and after, on the fixture and, in `tearDown`, on the repository register. They also assert that the scratch file is gone and lies outside the repository.
     - One weakness: every fixture test's `assertEqual(code, 1)` is vacuous, because the baseline already exits 1. The real assertions are the set checks.
5. **The `exterior-links` finding** is answered in its own section below.
6. **Rows minted at hand-retired lines: confirmed on the scratch rebuild.**
   - CL-227 (RULES 26) is approved under S52 with the text "**WITHDRAWN 2026-10-22 (TC-020, W-017, W-025, W-024).** Formerly `expresses e = c → …`".
   - CL-229 (RULES 51) and CL-230 (RULES 52) are approved under S52 and carry their "(no referent after TC-020 …)" notes.
   - CL-210 (CP 25) is approved and contains the S47 text plus "**Superseded 2026-10-22 (TC-020, W-018)**". Its approval key is **W-018**, not S47 (F5).
   - The hand-retired rows CL-006, CL-101, CL-119 and CL-120 stay retired in the rebuild.

## Adversarial cases

All were run on scratch fixtures built the way the test's `setUp` builds them. The baseline is 53 differences.

| case | mode result | snapshot test (a) |
|---|---|---|
| Register statement edit, double space or trailing space (CL-001) | caught: 54, "(whitespace only)" | fails (caught) |
| Register statement edit, punctuation only (final "." to ";" in CL-001; one comma removed in CL-002) | caught: 54, word diff `[-axiom;-] {+axiom.+}` | fails (caught) |
| Register edit of a row already "gone" (CL-007 replaced by "Expressions may never sit on the surface. FORGED.") | **53, unchanged**; the text is visible only if someone reads the listing | **passes** |
| Register edit of `exterior-links`, already in "statement differs" (replaced by "FORGED …") | **53, unchanged** | **passes** |
| Carrier edit of CP line 27, already an "added" line ("reserved for A, FORGED.") | **53, unchanged** | **passes** |
| Row id renamed (CL-001 to CL-999) | **53, unchanged.** The builder maps by key, so the rebuild repeats the rename | passes |
| Two ids swapped (CL-001 and CL-002) | **53, unchanged** | **passes** |
| Row id made malformed (CL-001 to "CL-002x") | uncaught `ValueError` in `assign_ids`; a traceback, process exit 1 | not applicable |
| Approved row relabelled as a pointer (CL-001 to H-099) with forged statement | **53**; the pointer list grows to 18 | fails (pointer set) |
| Forged pointer row added (H-018) | **53**; the pointer list grows to 18 | fails (pointer set) |
| H-005 removed (not detected by design) | 53; the pointer list shrinks to 16 | fails (pointer set) |
| Status flipped from unapproved to approved (CL-209) | **53**; only the "for information … status 1" count moves | **passes** |
| Approval quote forged (CL-001) | **53**; only the "approval 4" count moves | passes |
| Duplicate CL-001 with a forged copy placed first | **53**; the dictionary keeps the last copy | **passes** |
| Duplicate CL-001 with a forged copy placed last | caught: 54 | fails |
| Retired row's statement forged (CL-006) | 53; retired rows are not compared | passes |
| Retired row flipped to approved (CL-101) | caught: 21 gone | fails |
| Carrier line moved without a text change (blank line inserted above, in CP or in RULES) | exit 2 "INCOMPLETE". The builder reports claim-map bound refs not found, and line-bound claim-map rows show spurious "statement differs" (`h1`, `cylinder-candidate`, `exterior-links`) | fails |

## Findings, by severity

**F1 (medium-high; required).** The alarm is blind to further edits on the 48 rows and lines in the known set.
- The repository cannot reach zero until the register and carrier owners reconcile it, so the mode's exit code is permanently 1. In practice the alarm is the snapshot test.
- That test pins ids for the statement-differs and gone sets, and (path, line) pairs for the added carrier rows. It pins no text.
- The cases above show a forged register statement on CL-007, a forged `exterior-links`, and a forged carrier line 27. All three leave the count at 53 and the snapshot test passing.
- These are exactly the 21 rows and 27 lines most recently amended and most likely to be amended again.
- So the result establishes something narrower than its claim. The mode catches statement edits on rows that currently match their rebuild. It does not catch them on rows already in the drift set.
- Fix (owner's choice): pin content in the snapshot. That means a sha256 of the committed statement and of the rebuilt statement per known id, and of the carrier text per known line. Alternatively, compare the mode's full rendered output with a committed expected file. Then correct RESULTS.md's "it is the alarm the manual comparison used to be".

**F2 (medium).** Identity is the id alone, so some edits that matter for a claims register pass both the mode and the snapshot.
- Two ids swapped. References by id elsewhere (TC records, APPROVALS W- entries) would then point at different statements. A rebuild reproduces the swap, because ids follow keys.
- A status flipped from unapproved to approved.
- An approval quote rewritten.
- A duplicate id whose forged copy comes first.
- Status and approval are outside the brief's "statement and row existence" scope. But CLAUDE.md makes approval Will's alone, and an unapproved row silently becoming approved is the edit a register guard most needs to see. Today the mode prints only the aggregate "status 1" count.
- Recommended:
  - list the ids for any `status` or `approval.key` difference and count them as differences;
  - fail on duplicate ids in the committed register;
  - say plainly in RESULTS.md that an id rename or swap cannot be seen by any rebuild comparison.

**F3 (low-medium).** The pointer exemption is by id pattern only (`H-`, `I-`, `E-`, `L-`).
- Any row can be exempted from comparison by giving it a pointer-style id, whatever its `kind` or `key`.
- The snapshot's pointer-set equality catches this today, but the mode itself counts nothing.
- Recommended: require `kind == "record"` and `key == "record:<id>"` for exemption, and report changes to the pointer set as differences in the mode, not only in the test.
- The two by-design limits are acceptable for an alarm, given that the pointer-set check and the word diff exist:
  - a removed H row (the snapshot catches it);
  - a carrier edit shown as retire plus add (paired and word-diffed by carrier line).

**F4 (low).** A crash exits 1, the same code as "differences found".
- A malformed id (e.g. "CL-002x") raises an uncaught `ValueError` inside `assign_ids`. Only `SystemExit` is caught.
- Because the repository exits 1 anyway, a crash cannot be told apart from the normal state by exit code.
- Fix: catch exceptions from `build()` and return 2.

**F5 (low; RESULTS.md wording).**
- (a) "Nothing is committed." is stale; the work is committed at `3213efc`.
- (b) "A rebuild would mint these as approved rows under their old approvals" holds for CL-227, CL-229 and CL-230 (S52). It does not hold for CL-210: that row is minted under W-018, the ruling that superseded it. That is worse than stated, and it matches TC-021's earlier finding for CL-214.
- (c) Item (a) of the test table should say the set is pinned by id and line, not by content (see F1).
- (d) There is no `brief.md` in the run folder (the lead's to add).

**F6 (low; document).**
- A carrier edit that only moves lines makes the mode exit 2 "INCOMPLETE", with spurious same-id statement differences on line-bound claim-map rows. This is loud rather than silent, so it is acceptable, but it should be documented. Any theory change that inserts a line above a bound carrier line will trip it until the claim-map refs are updated.
- Separately, `--rebuild-out` refuses the register and existing files, but will create directories and write inside the repository (e.g. `theory/new.jsonl`). A one-line refusal for paths under the repository would match the "never writes the register" intent.

## Item 5: `exterior-links`, RULES line 139, TC-021 and W-028

- **RULES.md line 139** keeps the INTERIOR-adopted sentence ("The hull, shadow and reach rules are **candidates**"). It then carries a dated TC-020 note: "The hull is no longer a candidate for the rule L3 is built on (Will, 2026-10-22: "no i don't believe so" …, W-028) … The remaining field (shadow, sector, Minkowski, fin) is recorded in TC-020; no rule is selected."
- The register rows CL-166 and `exterior-links` have "hull, " deleted. They keep the adopted wording in `revised_from` and a `tc_applied` naming TC-021, tracker #38, and authority TC-020 / W-028. CL-166 also has a `carrier_note` saying the carrier keeps the adopted sentence with its dated note.
- TC-021 is `status: applied`, was reviewed (pass with changes, errata applied) and says "It adopts nothing".
- **The register's edited text is the current recorded statement.** The carrier's first sentence is kept as history, with the dated note carrying the current reading. This follows CURRENT-POSITION's stated practice of keeping superseded sentences in place.
- **W-028 does bear on it:** it is the only authority TC-021 cites for the deletion. It is Will's answer to the bridge question. The removal of the hull "from the candidate list" is the recorded reading in W-028's scope field, not Will's own words, and Will has not seen or approved the edited sentence word for word.
- RESULTS.md describes this neutrally and decides nothing, which is correct.
- Two further points:
  - In the rebuild, this hand edit is folded into CL-166's "gone" entry, because the carrier line itself also changed. It is not shown as a separate same-id difference.
  - TC-021's open item still stands. The register's candidate list (shadow, reach) and the carriers' list (shadow, sector, Minkowski, fin) disagree, and only Will can reconcile them.
- I changed neither the register nor the carrier.

## What I did not check

- I did not run the package suite (`python -m pytest package/tests`); the owner's 7 failed / 181 passed run is unverified. `package/` is untouched by `3213efc`.
- I did not run under pytest. The system Python has no pytest, so I ran unittest under Python 3.9.6, not the owner's 3.14 venv.
- I did not check `check_all.py`. The mode is not wired into it, as stated.
- I did not audit the correctness of `build()` itself: key hashing, span splitting, claim-map binding. I relied on it as the reference.
- I did not check whether the 16 hand notes on gone rows accurately describe their carrier amendments, beyond their presence.
- I did not read the tracker. The brief supplied tracker #57, and the lead writes it.

REVIEW: pass with changes (6 findings)
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-register-check/review.md

---

## Recheck (tracker #57, round 2)

Reviewer: starscream. Date: 2026-10-27.
Reviewed commit: `4815cbb`, the latest commit touching `.github/scripts/claims_register.py`. I worked in a clean `git archive 4815cbb` export in the reviewer's scratch directory. `build` was never run, and the register was never written.

**The register hash has moved since round 1.** #60's TC-024 commit (`ebfede1`) added hand notes to the register, so the hash is now `dfbdfe41591c8185853883d52a899760c0d1a55b9b129fab5250efa703e7b437`, not round 1's `a43a353b…`. Both the worktree and the export had this hash before, between and after every run, so this work did not change it.

### Verdict

**Pass with changes (2 findings, wording only; no recheck needed).**
- F1 to F6 are closed. Each case the coordinator listed behaves as claimed, and my round-1 adversarial set no longer gets past the snapshot test.
- What remains is two stale or imprecise sentences in RESULTS.md, plus residual limits that RESULTS.md already states.

### What was reproduced

- **Plain `check`.** Round 2 changed only the help strings on its path. It still prints "stale" and exits 1. `check --rebuild-out` without `--statements` is still rejected by argparse.
- **`check --statements` at `4815cbb`.** Exit 1 with **55 differences**: 1 statement (`exterior-links`), 0 status, 1 approval (CL-206), 20 gone, 0 returned, 33 added (27 carrier lines and 6 claim-map ids, now including `cell-admissibility`), 0 duplicate, 0 pointer_missing.
  - These hashes match the pinned constants and RESULTS.md: committed map `9697453c…b546`, rebuild map `9252b00e…3bde1`, differences `fca93714…79ba`.
  - Hand-field counts are `tc_applied` 40 and `tc_note` 19, and all 20 gone rows now carry a hand note.
- **CL-206 against CURRENT-POSITION line 102.** Confirmed.
  - Line 102 ends "[W-020; W-026]", and the builder splits it into three spans.
  - CL-206 ("The interior share is never a reading. …") has no explicit span binding. The builder takes the latest of the section approval and the keys cited on the line, so a rebuild governs CL-206 by **W-026**, quote "same cell", basis "cited ruling". The register has INTERIOR.
  - The third span is minted as CL-221 under W-026, while CL-208 retires.
  - CL-207 keeps **W-015**, because it has an explicit `cp_span_approvals` binding. So "every span on the line" holds only for spans without such a binding (R2 below).
- **Tests.** 49 run: 2 failures and 17 errors, the same names as at the parent and in round 1. **All 24 `StatementCheck*` tests pass** (unittest, Python 3.9.6). I read each one; they test what their names say.

### Adversarial recheck

All cases were run on scratch fixtures, checking both the mode's result and whether the pinned snapshot test would pass.

| case | mode | snapshot |
|---|---|---|
| Forge CL-007's statement (a gone row) | 55, count unchanged | **fails** (caught) |
| Forge `exterior-links` | 55 | **fails** |
| Forge CP line 27 (an already-added line) | 55 | **fails** |
| Flip CL-209 from unapproved to approved | 56, "status 1": "register approved, rebuild unapproved" | fails |
| Forge CL-001's approval quote | 56, "approval 2" | fails |
| Duplicate CL-001, forged copy first / last | 56 / 57, "duplicate 1" | fails |
| Swap CL-001 and CL-002 | 55: invisible to the rebuild, as RESULTS says | **fails** (committed map) |
| Rename CL-001 to CL-999 | 55 | **fails** (committed map) |
| Relabel CL-001 as H-099 with forged text | 56, counted as statement | fails |
| Forged H-018 | 56, counted as gone | fails |
| Forge H-001's statement (a listed pointer row) | 55, not compared | **fails** (committed map) |
| Remove H-005 | 56, pointer_missing 1 | fails |
| Malformed id (CL-002x) | **exit 4**, CRASH | not applicable (the builder raises) |
| Blank line inserted in CP / in RULES | **exit 2**, "LAYOUT CHANGED" and "INCOMPLETE" | fails |
| Blank lines appended at the end of CP (no bound line moves) | 55 | passes, correctly |
| `--rebuild-out` to `theory/new.jsonl`, the repository root, a `..` path into `records/`, or through a symlink from outside pointing into `theory/` | **exit 5** "inside the repository"; nothing written | not applicable |
| `--rebuild-out` to an existing file outside the repository | exit 5 "already exists" | not applicable |
| Forge CL-012's `tc_note` text (hand field) | 55 | **passes** (residual limit, below) |
| Forge CL-001's approval date and source (not compared) | 55 | **passes** (residual limit, below) |

### Findings (round 2)

**R1 (low; wording, RESULTS.md).** These sentences were written before the commit and were not updated:
- "Round 2 … is **not committed**": it is committed at `4815cbb`.
- "HEAD's register is `a43a353b…aa05`": at `4815cbb` it is `dfbdfe41…e437`.
- "At HEAD, 16 of them carry a hand note. Four carry none: CL-029, CL-104, CL-179 and CL-203 … The uncommitted #60 edit in the worktree adds `tc_applied` to those four": at `4815cbb` all 20 carry one, as the mode prints.
- The test file's snapshot comment ("at HEAD 8b854d3 (register sha256 a43a353b…)") is fine as a record of where the snapshot came from. The snapshot still holds at `4815cbb` because hand fields are excluded from the map hashes.

**R2 (low; wording, RESULTS.md, the CL-206 bullet).** "The builder gives those line-level keys to every span on the line, and picks the latest" should add "unless the span has an explicit `cp_span_approvals` binding". CL-207, on the same line, keeps W-015 for that reason.

### Residual limits

These are stated in RESULTS.md and are acceptable for the tool's purpose. They are not findings.
- Hand-added fields (`tc_applied`, `tc_note`) and the approval sub-fields other than key and quote (date, source, basis) are guarded by nothing: a forged `tc_note` and a forged approval date and source both pass the snapshot.
  - Since TC-024 uses `tc_applied` as the per-row record of theory changes, an optional sha256 of the hand fields in the snapshot would close this cheaply.
- The guard is the snapshot test, not the mode's exit code, which stays 1 until reconciliation. The test runs only when someone runs the test file, since `check_all.py` is not wired.
- An argparse usage error also exits 2, the same code as "incomplete". This is trivial.

### Not checked in the recheck

- The package suite.
- pytest: I used unittest under Python 3.9.6.
- `check_all.py`.
- The #60 / TC-024 reconciliation record itself. This recheck covers only the register tool.

REVIEW: pass with changes (2 findings)
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-register-check/review.md
