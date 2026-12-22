# Register builder guard, citation check and register lane: results (tracker #68, tracker #63)

```text
owner: ratchet (second instance)    date: 2026-10-27    reviewer: starscream (review.md, committed e35a8e8:
  pass with changes, 7: M1, L1-L6); review fixes applied, see "Review fixes" at the end
started at HEAD 675e1b2; snapshot pinned against ec4d19c (#66 Lean wedges, which added claim-map id 'wedges');
  final runs at ec4d19c (clones) and 4956844 (worktree; no theory/ or .github/ change since ec4d19c)
theory/CLAIMS.jsonl: d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d before (outputs/00) and after
  every run (outputs/70); `build` never run against the repository; the register was never written
first round committed by the lead at 7668032 (the five .github/scripts files and this folder; register-guard.patch
  is `git diff ec4d19c` of the five). Review fixes: committed at 77c3751 (recheck pass), the same five files, planted.sh and this file;
  review-fixes.patch is `git diff 7668032` of the five files only (another agent's check_proofs edits excluded)
```

## What changed

### #68 (a): the builder refuses noted and hand-retired lines

`build()` now runs a guard (`refuse_noted`) after it has made the carrier rows and before claim-map rows, ids and
rulings. A carrier row is **refused** (left out of the rows and listed with its reasons) when the builder would mint
it, meaning no live register row has the same match key, and either:

1. its text or cited keys carry a dated-note marker. The markers are the ones TC-020/022/023 wrote into the carriers:
   - the words superseded, reopened, withdrawn, reversed, formerly (any case);
   - a change-record reference `TC-NNN`, which is how "Inapplicable to cells (TC-020)", "no referent after TC-020",
     "Referent note … (TC-020)" and "Locus note, 2026-10-22 (TC-020, W-020)" are marked;
   - a W- tag `W-NNN`, either inline or in a `[...]` bracket. The builder strips the bracket from the statement but
     keeps its keys.
   The brief's five words and W- tags alone miss five of the 27 lines: CP 31, 77 and 122, and RULES 143 and 144.
   Each of those is marked only by a TC-020 reference, so the TC reference is needed. The reasons printed for
   every refused line are in outputs/52, under "Refused".
2. the register holds a row at one of its carrier lines that is `retired` and carries a hand field. Note: CL-006,
   CL-101, CL-119 and CL-120 were retired with `tc_note`, not `tc_applied`. The guard therefore accepts either field
   as the sign of a retirement made by hand. With `tc_applied` alone, this rule would have caught none of the four.

Consequences, each implemented and printed:
- **Claim-map rows.** A claim-map row whose first bound line is refused is refused too, because its statement and
  approval would be copied from that line. That applies to `exterior-links`, bound to RULES 139. A refused *later*
  bound line is dropped from that row's binding, and the row keeps its own text. That applies to
  `reference-geometry` and RULES 29 (A13); the refusal entry prints "claim-map rows emitted without this binding".
- **Successions.** A succession whose target line is refused is not applied, and the refusal entry prints it. That
  applies to CL-011 and CL-184, whose successor line is CP 35. Will's rulings W-007 and W-008 on those retired ids
  are then skipped as historical, and not raised as "rules on retired id" errors. The retired rows keep the
  successor fields the register already holds.
- **`build` writes nothing while any entry is refused.** It prints the refused section and `BUILD STOPPED`, and
  exits 1. **This goes beyond the brief**, which said "list them", not "stop". The head has since accepted it as
  the right behaviour while #48 is open (review L6, coordinator message after e35a8e8). But writing without those rows would retire
  20 live approved rows, plus `exterior-links`, as "no longer present in the carriers". How such a line should be
  registered (carry the old row forward, bind the line to it, or something else) is a decision for a person, not
  for the builder. If the head prefers build to write and only list, the change is one `return 1` in `main()`.
- **`check --statements`** has a new category, `refused`. It is fingerprinted by what the builder would have
  emitted at that line, so a further edit to a refused line changes the snapshot. Refused entries count as
  differences (exit 1).
- **Plain `check` is unchanged.** It prints only the stale line, so its pinned register-test message is unchanged.
- **Not refused.** Rows whose match key already belongs to a live register row are not refused, because they are
  not minted. So CL-205 (`[W-015]`), CL-206 and CL-207 (tags on line 102) and CL-209 (TC-012) are untouched.

**Scratch rebuild at ec4d19c** (outputs/61, clone `clones60/control`, never in the worktree):
- `build` lists 27 carrier lines and 1 claim-map row (`exterior-links`) as refused. It prints
  `BUILD STOPPED: 28 refused entries`, exits 1, and leaves the clone's register at d587347a….
- `check --statements --rebuild-out <scratch file>` produces a rebuild of 292 rows. Its only new ids are the seven
  unapproved claim-map ids (`cells`, `cell-rules`, `week-facts`, `heredity`, `never-raises-instances`,
  `cell-admissibility`, `wedges`). It contains **no CL id above CL-209**, so none of CL-210 to CL-236 is minted.
- The 27 lines, as pinned in `test_scratch_rebuild_refuses_the_noted_lines`:
  - **20 paired** (rows a rebuild retires): CP 27, 31, 35, 37, 49, 59, 69, 77, 91, 100, 102 (CL-208's span), 110,
    271, 275; RULES 29, 139, 143, 144, 158, 159.
  - **2** at CP 120 and 122 (CL-044, CL-045, which stay live through their other line).
  - **4 hand-retired**: CP 25 and RULES 26, 51, 52 (CL-006, CL-101, CL-119, CL-120). Each is also refused for the
    hand-retirement reason.
  - **1** at RULES 162 (TC-020's locus note).
  - Without the guard (`guard=False`, a test-only parameter that no command passes), the same rebuild mints a new
    row at exactly these 27 lines.

### #68 (b): `claims_register.py check --citations`

The check resolves citations in every hand-written field. Those are `tc_applied`, `tc_note` and any field the
builder never emits, plus `note`, `revised_from` and `carrier_note`, whose values TC-021 shows were also written
by hand. It applies three rules:
- every `TC-NNN` must exist as `theory/changes/TC-NNN-*.md`;
- every `W-NNN` must be a key in `theory/APPROVALS.jsonl`;
- every entry of an `approvals` list must be an APPROVALS key (this catches `S99` too), and a `tc` field must be
  a TC id.

It never writes, and prints the register's sha256 before and after. Exits: 0 pass, 1 dangling, 3 register
changed, 4 crash. It cannot be combined with `--statements`.

**At ec4d19c: PASS** (outputs/53). It checked 142 rows, 174 fields, 157 TC citations, 115 W citations and 120
`approvals` entries. **There are no real dangling citations, so there is no finding to report.**

Planted cases, all on fixture copies or clones:
- In the unit test, each of eight cases fails with `DANGLING CL-007 …` and exit 1: W-099 in text, TC-099 in text,
  "W-099 / TC-099" (#60 finding 7), a `tc` field, `authority.approvals`, an unknown S key, an undeclared field and
  `note`.
- The clone case `forged-citation` fails as well (outputs/60-forged-citation):
  `DANGLING CL-007 tc_applied.text: TC-099` and `…: W-099`.

### #63: the `register` lane in `check_all.py`

The lane now has three checks:
- **`register/statements`** passes on exit 0. It also passes on exit 1, but only when all of these hold: the count
  line is `FAIL: 57 differences (`, the differences, committed-map and rebuild-map sha256 equal `REGISTER_SNAPSHOT`,
  and the register is unchanged. Anything else fails.
- **`register/citations`** passes only on exit 0.
- **`register/check`** runs plain `check` unchanged. Its exact single stale line is reported as status **`known`**,
  with this reason: "KNOWN STATE, not a pass of plain check: register stale by design: hand notes (tc_applied,
  tc_note) the builder never writes; carrier lines with dated notes, which the builder refuses (tracker #68); build
  forbidden until tracker #48". The known state is accepted only while `statements` and `citations` passed in the
  same run. Otherwise, or with any other output, it fails. The old missing-index closure path is unchanged.

How `known` is reported:
- It counts toward the lane's pass in `status_code`.
- It is listed under `known` in `summary.json`.
- The summary repeats it as `KNOWN STATE (accepted, not a pass of that check): …`.

Pins and the other lanes:
- `REGISTER_SNAPSHOT` (check_all.py) and `KNOWN_ENTRIES` with both map hashes (test_claims_register.py) are the
  same snapshot. `test_register_snapshot_pin_matches_the_register_tests` asserts that they agree, so re-pinning
  one without the other fails `proofs-structure/guards`.
- `REGISTER_TESTS.required_tests` gains the four #68 tests: the scratch rebuild, build refuses, repository
  citations, and forged citations.
- No other lane changed.

**Snapshot re-pin.** The snapshot is pinned against **ec4d19c**, as the coordinator asked. It has 57 entries:
- 7 added (the claim-map ids, `wedges` new);
- 1 approval (CL-206, unchanged);
- 21 gone (the 20 paired rows plus `exterior-links`);
- 28 refused.

Its hashes:
- differences sha256 `2304624398cd…55498`;
- committed map `9697453c…b7546`, unchanged since #61;
- rebuild map `9da114f5…9a2c`.

The 27 old `added` carrier entries became `refused` entries with the same rebuild-side hashes. `exterior-links`
moved from `statement` to `gone` plus `refused`.

`LOCAL_CHECKS.md` changes:
- the known state, added to the exit semantics;
- a new `register` row describing the three checks;
- `register-tests` now names the four required #68 tests;
- a paragraph on re-pinning both pins together, and on the build refusal.

## Runs and test output

All runs use system `python3` 3.9.6 (the checker interpreter) and node v26.12.0, with `OBELISK_NODE_MODULES` set
as in the brief.

| run | where | register | register-tests | proofs-structure | docs | overall |
|---|---|---|---|---|---|---|
| 54 | worktree, HEAD 4956844 | **PASS** (statements PASS 57 pinned; citations PASS; check KNOWN) | PASS (58 run, 39 passed, 19 pinned, 0 unexpected) | PASS | PASS (render-guards 18/18) | **exit 2** |
| 60 control | clone at ec4d19c | PASS (same) | PASS | PASS | PASS | **exit 2** |
| 60 register-statement-edit | clone: CL-001 statement + " Planted edit." | **FAIL** (statements: 58 differences, 1 statement; check: FAIL) | FAIL (7 unexpected) | PASS | PASS | exit 1 |
| 60 carrier-statement-edit | clone: "The apex is A." reworded | **FAIL** (statements; check FAIL) | FAIL (6 unexpected) | PASS | PASS | exit 1 |
| 60 forged-citation | clone: " Retired under W-099 / TC-099." in CL-007 `tc_applied.text` | **FAIL** (citations: 2 dangling; statements PASS, since hand fields are not compared; check FAIL) | FAIL (3 unexpected: the citation tests) | PASS | PASS | exit 1 |
| 60 docs-stale-pin | clone: research contract as at 841ae95 (#62's case) | PASS | PASS | PASS | **FAIL** (render-guards 17/18, "the pinned document set changed") | exit 1 |
| 60 register-pin-stale | clone: test_claims_register.py as at HEAD (old pins), check_all.py pinned | PASS | **FAIL** (16 unexpected, incl. the 4 required #68 tests missing) | **FAIL** (`57 != 55`: the pin-agreement test sees check_all's 57 against the old file's 55) | PASS | exit 1 |

In every clone, CLAIMS.jsonl had the same hash before and after the run (`grep "CLAIMS.jsonl in clone" 60-*.txt`).
The two register-edit cases wrote only the clone's copy.

**check_all does not exit 0 at HEAD, against the brief's expectation.** It exits **2**, which means unavailable
coverage only and no failure:
- `core-python` and `worlds`: the checker's Python is 3.9, and `~/.venvs/obelisk` is an editable install from
  another worktree (`loving-vaughan-7a9d78`), so it does not match this checkout;
- `viewer/reading` and `viewer/build`: no package interpreter and no viewer `node_modules`;
- `context-offline`: no `tools/context/.venv`.

None of these can be provisioned without installing, which the brief does not allow. Every lane that can run here
passes, including `register` (now PASS, where #62 recorded FAIL on every run).

Unit tests (worktree, final files):
- `test_claims_register.py` (outputs/50): 58 run, **FAILED (failures=2, errors=17)**. These are exactly the 19
  outcomes `check_all.py` pins: the stale register, the `cells` claim-map id, and 17 fixture errors on the absent
  `../experiments/register`. The 9 new tests pass.
- `test_check_all.py` (outputs/51): 19 tests, **OK**.
- Mutation checks (outputs/63):
  - with `refuse_noted` disabled in memory, all 5 guard and snapshot tests fail;
  - with the citation resolver disabled, all 8 forged-citation subtests fail.
- `python -m pytest package/tests` (outputs/34; `~/.venvs/obelisk` Python 3.14.8, PYTHONPATH set to this worktree's
  `package/src`):
  - collection is interrupted by `package/tests/repository` (`No module named 'oversight'`; exit 2);
  - with `--ignore=package/tests/repository`: **1 failed, 181 passed, 2 skipped** (exit 1). The failure is the
    known `test_installed.py::…test_console_example_writes_a_synthetic_reading`.
  - This is the same as #62's record. `package/` is untouched.

## What remains unverified or open (for the head)

1. **Future W-approved carrier lines will be refused, and there is no way to release a line.** A new carrier
   sentence carrying a `[W-0nn]` tag or a TC reference, with no live register row, is refused as if it were a dated
   note. The carriers' convention does not tell "note appended to approved words" from "new words approved under a W
   ruling" (CP 27 and CP 102 are marked only by W tags), so the guard fails closed. Because `build` stops on any
   refusal and nothing marks a line as settled (no settled-lines list or similar), **no single settled line can be
   released without editing code or carriers**: once #48 allows building, `build` cannot run again until someone
   edits `claims_register.py` or the carriers, and the same will hold for every new W-tagged line. The stop goes
   beyond the brief; the head accepted it while #48 is open (review L6).
2. **CL-206's approval re-key (#60 row 55)** is not addressed. The rebuild still files CL-206 under W-026; it stays
   in the snapshot as the one `approval` entry.
3. **What happens to the 20 paired rows and `exterior-links` when build runs** is undecided. That is why build now
   stops.
4. **What the known state verifies (corrected after review M1).** The first round's wording ("a hand edit … that
   cites nothing would still pass") understated the gap: a forged W- id in a builder field (`supersedes[].key`,
   `successor_approval`) also passed. Now the known state is accepted only while the register file's sha256 equals
   the pinned d587347a… (`REGISTER_SNAPSHOT["register_sha256"]` and `KNOWN_REGISTER_SHA256`), so **any** byte change
   to the register, in any field, cited or not, fails `register/check` until it is re-pinned with a reason; and
   `--citations` reads every field. What remains unverified: the pin says the register is the reviewed one, not that
   its contents are right. A real but unrelated citation (a TC that was never applied to that row, or a W ruling on
   a different claim) passes `--citations`, which checks existence only (review L2).
5. **The marker set is a fixed list (widened after review L1).** The words now match on stems, in any case
   (supersed-, withdr-, reopen-, revers-, revis-, formerly), and W-/TC- ids of any digit count. "revis" is my
   addition to the head's five stems: the reviewer's planted "Revised 2026-10-27 (Will): …" carries no other marker.
   A note written without any of these (for example "Will, 2026-10-22: …" alone) is still not caught, unless the line
   keeps the words of a row retired by hand. CP 27 is caught only by its `[W-020]` bracket tag. Stems can also
   catch an ordinary new sentence ("reverse", "revision"); only rows the builder would mint are affected, and they
   are refused, not minted.
6. **Not run:**
   - check_all with a provisioned package or context interpreter (exit 0 not reachable here);
   - the local `node_modules` branch;
   - Windows;
   - the `FixtureTests` class, which errors on the absent `../experiments/register` as before. Several of its tests
     call `build`, and while lines are refused, build now stops; once that tree exists those tests will need
     revisiting.
7. **The snapshot must be re-pinned with any intended register, carrier, binding or claim-map change**, in both
   files.

## Evidence in `outputs/`

The final runs, at ec4d19c with the final files:
- `50` and `51`: the two unit suites;
- `52` and `53`: both modes in the worktree;
- `54`: check_all in the worktree;
- `60-*`: the six clone cases;
- `61`: the scratch build;
- `62`: the scratch `--statements`;
- `63`: the mutation checks;
- `70`: the final hashes.

Earlier runs, kept as evidence:
- **Superseded runs.** These were made at 675e1b2/c27c2f7/48c7ea2 with the pre-`wedges` snapshot (56
  differences); their files changed afterwards:
  - `01`: statement check before any change, 55 differences;
  - `10`: worktree check_all. `proofs-structure` FAILED there on another agent's then-uncommitted
    `Obelisk/Wedges.lean`, not on this work;
  - `20-*` and `40-*`: clone matrices;
  - `21`: deciding lines;
  - `22`: mutation checks;
  - `23` and `24`: scratch build and statements;
  - `30`: 6 failures, the extra 4 from the then-uncommitted `wedges` id in the shared worktree;
  - `31` to `33`.
- `34`: package pytest.
- `00`: the hashes before.

## Reproduce (after the review fixes, use PREFIX=90: ten cases)

```sh
W=/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468; cd $W
shasum -a 256 theory/CLAIMS.jsonl                                       # d587347a...
python3 -I .github/scripts/claims_register.py check --statements        # exit 1: 57 differences, 28 refused
python3 -I .github/scripts/claims_register.py check --citations         # exit 0
python3 -I -B -m unittest discover -s .github/scripts -p test_claims_register.py -v   # 2 failures + 17 errors (pinned)
python3 -B -m unittest discover -s .github/scripts -p test_check_all.py -v            # 19 OK
export OBELISK_NODE_MODULES=/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules
python3 .github/scripts/check_all.py --output <new dir>                # register PASS (check KNOWN); overall 2
PREFIX=60 records/runs/20261027-register-guard/planted.sh $W <scratch dir> <outputs dir>   # six clone cases
# scratch build: in a clone only, never here
python3 -I <clone>/.github/scripts/claims_register.py build             # exit 1, Refused: 27 + 1, BUILD STOPPED
shasum -a 256 theory/CLAIMS.jsonl                                       # unchanged
```

## Review fixes (starscream, review.md: M1, L1 to L5; L6 recorded)

All in the same write scope. `build` was never run against the repository; the register was d587347a… before
(outputs/79) and after (outputs/99).

- **M1 (a): the known state now depends on a pinned register hash.**
  - `REGISTER_SNAPSHOT["register_sha256"]` in check_all.py and `KNOWN_REGISTER_SHA256` in test_claims_register.py
    are both d587347a…. `test_register_snapshot_pin_matches_the_register_tests` asserts the two agree.
    `test_committed_register_matches_the_pinned_hash`, required by name in `REGISTER_TESTS`, asserts the file
    matches.
  - check_all prints the register's sha256 and the pin.
  - `register_plain` fails with "stale, and the register sha256 X is not the pinned Y" on any other hash.
  - `REGISTER_STALE_REASON` now says what is verified: "accepted because the register file is byte-identical to
    the pinned sha256 …, the statement snapshot matches and every citation resolves; at that pin the staleness is
    …". It no longer says "by design". LOCAL_CHECKS says the same.
- **M1 (b): `--citations` reads every field of every row**, the statement included. It resolves
  `approval.key`, `supersedes[].key`, `successor_approval` and every `approvals` entry against APPROVALS, the `tc`
  fields against `theory/changes/`, and `successor_id` against the register's ids.
  - At HEAD: PASS. 285 rows, 2902 fields, 165 TC citations, 132 W citations, 482 approval keys, 4 successor ids,
    none dangling (outputs/83).
  - The reviewer's two forgeries fail: W-099 in CL-002's `supersedes[0].key` and in CL-006's `successor_approval`.
    This is shown in the unit test `test_reviewers_forged_builder_field_keys_fail` and in the clone cases
    `supersedes-forged` and `successor-forged` (outputs/90-*).
  - `test_forged_citations_fail` gains cases for `approval.key`, `successor_id` (CL-999), a W-099 in a statement,
    and non-canonical ids.
- **L1: marker words on stems, ids of any digit count.** The three notes the reviewer planted, on CP 53, 55 and 57,
  are refused, and no CL row is minted. The reasons are:
  - `withdrew` and `W-1001`;
  - `Revised`;
  - `Supersedes`.
  This is covered by `test_reviewers_planted_notes_are_refused` (required by name) and the clone case
  `reviewer-notes`.
- **L2: canonical forms.** A W- or TC- token of any digit count is found, and is rejected unless it is W-NNN or
  TC-NNN with three digits, the forms APPROVALS.jsonl and theory/changes/ use. Test cases: TC-99, W-99, W-0018.
- **L3: the hand-retired rule is keyed by row id and statement text.** A minted row is refused when its text
  contains the statement of a row retired with a hand note; stored line numbers are not used.
  - At HEAD it matches four lines (the old line-based rule also matched CL-011 at CP 35, whose words were amended on the carrier; the text rule misses any hand retirement reworded in place, which changes nothing today because CP 35 is refused by its TC and W markers): CP 25 (CL-006), and RULES 26, 51 and 52 (CL-101,
    CL-119, CL-120). The reason is now "contains the statement of CL-006, which the register retired by hand".
  - `test_marker_free_text_keeping_hand_retired_words_is_refused` covers CL-006's words with a marker-free
    addition, and restored exactly.
  - `test_hand_retired_rule_ignores_stored_line_numbers` shows that an unrelated line at the old line number is not
    refused, and that the retired words at another line are.
- **L4: skipped rulings are printed.** Under CP 35, the output now reads "rulings not re-applied (their row's
  successor line is refused): W-007 on CL-184, W-008 on CL-011" (outputs/86). The test asserts it.
- **L5: planted.sh.** `register-pin-stale` now takes the register tests from the fixed commit 4956844 (the #61
  pins), so it plants stale pins whatever HEAD is. Four cases were added: `supersedes-forged`, `successor-forged`,
  `hand-edit-no-citation` (a planted word in CL-007's `tc_applied.effect`, which cites nothing; caught only by the
  register pin) and `reviewer-notes`. The stale header lines above were updated.
- **L6: recorded** in the guard section and in open point 1. No code change.

The snapshot is unchanged by these fixes. Refusal reasons are not part of the fingerprint, so these hashes are the
same as before:
- 57 differences;
- differences 2304624398cd…;
- committed map 9697453c…;
- rebuild map 9da114f5….
`#66`'s review fixes (86cc676) reworded `claim-map.json`, but only its ruling, origin and hypotheses text, not the
summary the builder reads.

### Runs after the review fixes

All runs at HEAD 86cc676, with `OBELISK_NODE_MODULES` set. 1904238 adds only a review record.

| run | register/statements | register/citations | register/check | register-tests | proofs-structure | docs | overall |
|---|---|---|---|---|---|---|---|
| 84 worktree | PASS (57 pinned) | PASS | **KNOWN** (sha pinned) | PASS | PASS | PASS (18/18) | **exit 2** |
| 90 control (clone) | PASS | PASS | KNOWN | PASS (62 run, 43 passed, 19 pinned, 0 unexpected) | PASS | PASS | exit 2 |
| 90 register-statement-edit | **FAIL** | PASS | FAIL | FAIL | PASS | PASS | exit 1 |
| 90 carrier-statement-edit | **FAIL** | PASS | FAIL | FAIL | PASS | PASS | exit 1 |
| 90 forged-citation | PASS | **FAIL** | FAIL | FAIL | PASS | PASS | exit 1 |
| 90 supersedes-forged | PASS | **FAIL** (`DANGLING CL-002 supersedes[0].key: W-099`) | FAIL (sha) | FAIL | PASS | PASS | exit 1 |
| 90 successor-forged | PASS | **FAIL** (`DANGLING CL-006 successor_approval: W-099`) | FAIL (sha) | FAIL | PASS | PASS | exit 1 |
| 90 hand-edit-no-citation | PASS | PASS | **FAIL** (sha b734a754… is not the pinned d587347a…) | FAIL (register pin test) | PASS | PASS | exit 1 |
| 90 reviewer-notes | **FAIL** | PASS | FAIL | FAIL | PASS | PASS | exit 1 |
| 90 docs-stale-pin | PASS | PASS | KNOWN | PASS | PASS | **FAIL** (render-guards 17/18) | exit 1 |
| 90 register-pin-stale (4956844 tests) | PASS | PASS | KNOWN | **FAIL** (19 unexpected, incl. the 7 required #68 tests missing) | **FAIL** (pin agreement) | PASS | exit 1 |

- Overall exit is still **2**, not 0. The reason is the same: core-python, worlds, viewer and context-offline are
  unavailable here.
- `test_claims_register.py` (outputs/80): 62 run, failures=2, errors=17. Those are exactly the 19 pinned outcomes.
- `test_check_all.py` (outputs/81): 19 OK.
- Scratch build in the control clone (outputs/86): 27 lines and 1 claim-map row refused, `BUILD STOPPED`, exit 1,
  the clone's register unchanged.
- Mutation checks (outputs/85): each fix's tests fail when the fix is removed in memory.
  - `guard`: 4 tests and 5 failures.
  - `stems` (the pre-review word and W patterns): the planted-notes test fails.
  - `hand` (the text rule dropped): 2 tests and 3 failures.
  - `citations`: 18 subtest failures.
  - `keys` (the pre-review field scope): the builder-field forgery test fails.
- **Not rerun:** `pytest package/tests` (`package/` is untouched; outputs/34 stands); the local `node_modules`
  branch; Windows; provisioned runtimes.

**Note on the shared worktree.** During these fixes another agent had uncommitted edits to
`.github/scripts/check_proofs.py` and `test_check_proofs.py` in this worktree. They are not mine, I did not touch
them, and review-fixes.patch includes only the five files of this brief. The worktree run (84) ran with those edits
on disk. The clone runs (90) used HEAD's versions.
