# Review GR4: the claims-register guard's two rules, and the real build (tracker #219, tracker #224)

*Agent-written by starscream (independent reviewer) for the head session `b7231f99`, 2026-11-14. Recheck of the owner's
(ratchet) replacement of the patchwork reviewed in `records/runs/20261113-stable-refs/review-219-GR3.md`. Reviewed
commit: `abfd3cfc` (branch `worktree-agent-ab1cd2db08566a2bc`), base `6cc2c06c` (main). Every experiment ran in my own
scratch clone, `/private/tmp/claude-501/-Users-will-Developer-obelisk/b7231f99-3b1b-42bc-9c17-de59801065a9/scratchpad/gr4/base`
(branch `gr3` = `abfd3cfc`, `main` = `6cc2c06c`), with plant scripts in `.../scratchpad/gr4/tools4/` and logs beside
them (`gr3-rerun.log`, `gr2-rerun.log`, `b.log`, `c.log`, `d.log`, `e.log`, `e6d.log`, `unittest.log`). Nothing was
edited in the owner's worktree; nothing was downloaded or installed. Fixes are the owner's.*

## Verdict

**HOLD.** The rule on new approved claims (A) holds against every route I tried that changes an approved statement
under an old approval: punctuation, Unicode look-alikes, a zero-width character, strike-through and backtick marks,
swapped statements, re-bound proof rows and hand edits of the register all fail, with clear messages. GR3's and GR2's
plants all fail. The real build is exactly what the owner says it is. But three routes take an approved claim out, or
change what its approval says, with every check passing: a made-up reject ruling of one line (finding 1); rewriting the
words of an approval that already exists (finding 2); and a clone in which `main` is not named `main` or `origin/main`,
where the base silently becomes the last commit (finding 3). Each needs a small fix. Findings 4 to 6 are about what the
record may claim.

## Findings, by severity

### 1. must-fix: a made-up reject ruling removes an approved claim, with no tie to his words and no change record

**Plant d4** (`tools4/d.py d4`): one line appended to `theory/APPROVALS.jsonl`, `{"key": "W-107", "verbatim": "no",
"rules_on": {"id": "CL-014", "ruling": "reject"}, ...}`, with no `input`, no ledger row, and no change record. CL-014's
line stays in CURRENT-POSITION.md unchanged.

`build` exit 0; `check` exit 0 (`approved claims left since the base without a declared retirement: 0`); `check
--statements` exit 1 (the known state, 6 refused); `check_governance.py` exit 0. The register now reads CL-014
`rejected`, note `rejected by Will`.

Rule (C) accepts "a reject ruling whose key is new since the base and which rules on it" (`unretired_rows.accounted`),
and nothing else: none of (A)'s licence conditions (ledger tie, change record added since the base) applies to it. A
new approval needs three things; a new rejection needs one line. **What a fix must achieve:** a reject ruling accounts
for a claim leaving only if its approvals row meets the same licence as (A): the key is new, its `input` names a ledger
row whose quotes hold its `verbatim`, and its `tc` cites a change record added since the base that names the row's id.

### 2. must-fix: an approval that already exists can be rewritten to say anything, and nothing notices

**Plant b5c** (`tools4/b.py b5c`): the `verbatim` of S40's existing row in `theory/APPROVALS.jsonl` (the section approval
that approves CL-014 and other rows of section 2) replaced with `"No. None of this is approved."`. The key is not changed.
No other file is touched.

`build` exit 0; `check` exit 0 (`PASS: claims register current`); `check --statements` exit 1 (the known state);
`check_governance.py` exit 0 ("PASS (a reminder only)", because this branch already adds TC-046; on a branch without a
record, any record touched would satisfy it). CL-014 stays `approved` under S40.

A claim is defined as statement plus approval key. Neither rule reads what the key's row says, so a key that exists at
the base can be given other words, another scope, another source or another `input`, and every row approved under it
stays approved. That undoes what the rules are for: the claim "these words under S40" means nothing if S40's words can
change. **What a fix must achieve:** every approvals row present at the base is unchanged in the tree (field for field)
in `check`, `build` and `check --statements`, with a named way to correct one (a new correction row, as `W-054-tc` is,
rather than an edit), and a test that edits an old row's `verbatim`, `scope`, `rules_on` and `input` and fails each.

### 3. must-fix: with no ref called `main` or `origin/main`, the base silently becomes HEAD's first parent

TESTING.md and the brief say that when git cannot say what the base is, `check`, `build` and `--statements` stop. The
code (`history_base`) only knows `main` and `origin/main`; otherwise it takes HEAD's first parent and says so in one
line, then passes.

**Plant e6** (`tools4/e.py e6`): a fresh clone of the tip whose remote is named `neworigin` (the name this project's
remote has), so the only main ref is `neworigin/main`. `check` exit 0, base `HEAD's first parent (683c7c17; no main
ref)`, `retirements declared since the base and accepted: 0; spent (at the base): 30`. The 30 retirements of this
branch count as "at the base" and are not judged.

**Plant e6d** (`tools4/e6d.py`): in that clone, commit 1 deletes CL-014's approved line and writes the register as the
builder would (rows from `build()` and `retirement_state()`, skipping only the two rules); commit 2 changes one
unrelated file. `check` exit 0, `PASS`, `approved claims left ... without a declared retirement: 0`; `build` exit 0. With
the remote renamed `origin`, the same tree fails: `APPROVED ROW LEFT WITHOUT A DECLARED RETIREMENT: CL-014`.

**What a fix must achieve:** the rules never fall back to HEAD's first parent. Either stop with `STOPPED:` and say what
to do ("fetch main, or create a local main: `git branch main <remote>/main`"), or accept `<remote>/main` for any remote
and name it. A test with only `neworigin/main` fails closed.

### 4. should-fix: a declared retirement accepts any ruling, and the register then says Will ended the row

**Plant d1** (`tools4/d.py d1`, and `d1b`): CL-014's line deleted; declaration `{"id": "CL-014", "ruling": "W-001",
"tc": "TC-047", "moved_to": "theory/history/plant-20261114.md", "reason": "plant"}`. W-001 is his approve ruling on a
different row (`full-cone-versus-bounded-solid`). The history file holds the statement only inside sentences that deny
it ("It is false, and was never his view, that ..."; `d1b`: "It is false that The input pole does not necessarily lean
toward constitutive."). TC-047 is a new record of one line that names CL-014.

`build` exit 0; `check` exit 0; `--statements` exit 1 (known state); governance exit 0. The register writes CL-014
retired with the note **`archived by TC-047 (Will, 2026-10-15, W-001)`**.

Conditions (c) and (e) are as the owner states them ("an APPROVALS key now"; the statement occurs in the file), so this
is not hidden. But the note `build` writes puts Will's name and a date on a retirement the rule never tied to him.
**What a fix must achieve:** either the rule ties the ruling to the row (for instance: the change record quotes the
ruling's verbatim, or the ruling is new since the base and meets (A)'s ledger tie), or the note says only what was
checked ("declared under W-001 by TC-047; that W-001 ended this row is the declarer's statement, not checked"), and TESTING.md and RESULTS.md say that which ruling ended a row is a reviewer's judgement. The head's merge message
(`b586a7b1`: "30 approved rows retired by declaration under the rulings that ended them") already states as checked
what the rule does not check; the 30 are plausible on my spot-checks (finding 10), but the check is not what shows it.

### 5. should-fix: the tie to his words checks a substring of any length, and nothing ties the approval to the words approved

**Plant c1** (`tools4/c.py c1`): CL-014 changed to "The input pole always leans toward constitutive. [W-107]"; a new
row W-107 with `input` naming the real ledger row `dec-20261113-sure-commit-freely-push-on-approval` (his "sure" to a
question about commit rules in CLAUDE.md) and `verbatim: "sure"`; TC-047 new; a succession from CL-014. `build` 0,
`check` 0, `--statements` 1 (known state), governance 0. CL-252 approved under W-107.

**Plant c4**: the same with `verbatim: "e"`, which occurs in that ledger row's quotes. All pass.

**Plant c3**: a ledger row forged in `research/history/decisions.jsonl` as well. All pass (the owner says so already).

The ledger tie establishes that the approvals row's `verbatim` is a substring of some quote in a ledger row the `input`
field names. It does not establish that his quote is about these words, or that the quote is more than a letter. **What
a fix must achieve:** the `verbatim` equals a whole quote of the named ledger row (whitespace collapsed); and RESULTS.md
and TESTING.md say plainly that the rule checks the shape of the provenance, not that he approved these words (the two
paragraphs below).

### 6. should-fix: a change record "contains" the statement when it sits only in an HTML comment or a code block

**Plants c1 and c2**: TC-047 holds the new statement only inside `<!-- ... -->` (c1) or a fenced code block (c2). Both
pass. A reader of the rendered record would not see the sentence in c1. **What a fix must achieve:** strip HTML comments
before `contains_words` reads a record (code blocks may stay, if the owner says why), with a test.

### 7. should-fix: the run index at the reviewed tip is out of date

At `abfd3cfc`, `python3 .github/scripts/records_index.py --check` exits 1 ("records/runs/INDEX.md missing or out of date:
run `make pins`"): the last commit added about 0.2 MB of logs after the index was regenerated at `683c7c17`. So
`make check` at the reviewed commit is not green, although RESULTS.md reports `make check` exit 0 (measured before that
commit). `claims_register.py check` exits 0 there. **Fix:** `make pins` at the tip and commit. The head's merge commit `b586a7b1` on
`claude/head-b7231f99-20261113` carries the same INDEX.md figures (logs 18.2 MB), so it is probably stale there too; I
did not run `--check` on it.

### 8. note: the rules judge register rows, not pages

**Plant d3b**: CL-014 retired by a declaration, and its exact words appended to THEORY.md with no binding: all pass
(THEORY.md already holds those words elsewhere, unbound). A retired claim's words can stay on a page the register does
not read. Likewise a line moved to another section under the same key keeps its claim by design. Neither is a defect of
these two rules, but the record should not say the rules keep "the pages" consistent; they keep the register consistent
with what it binds.

### 9. note: what `--statements` exit codes mean

`check --statements`: 0 pass; 1 differences (the known state of 6 refused entries, **and** a hand-edited register, plant
b4 and b4b: both exit 1); 2 no base (`STOPPED`), or an invalid declaration, or build errors; 6 a broken rule. Exit 2
takes precedence over 6, so a broken rule together with any invalid declaration reads as 2. `check_all.py` separates the
known state from other exit-1 cases by the summary lines, which is sound, but the exit codes alone do not. Worth one
sentence in TESTING.md.

### 10. note: judgements in the real build that no rule can check (for the head, not the owner)

The rule accepts each of the 30 declarations; which ruling ended each row is a judgement. Spot-checks: CL-178 is
retired under W-105, whose recorded `verbatim` ("okay. so what is your malfunction? ...") does not itself mention
content; the ground given is a quote in his 13 and 14 November sentences ("there is no more \"content\""). CL-156 is
retired under W-091, where part B's first tip named W-090 (RESULTS "Part B merged" still says W-090; that section is
marked superseded). CL-180 and CL-186 carry his own per-claim rulings (W-004 revise, W-002 approve) and are retired under
the general W-091, which is later; `build` prints this, as intended. Also, (e) accepts a `moved_to` under any folder
named `history` (for example `research/history/decisions.jsonl` or a run folder's `history/`), not only `theory/history/`.

## What the two rules do and do not establish (for Will)

*Agent-written. Plain words, for the head to put to Will if useful.*

What the check now makes sure of: every approved sentence in the register is either one that was already approved on
`main` with the same approval, or it comes with three new things on the branch: a new approval entry, that entry
pointing to one of your recorded decisions, and a new change note that contains the whole sentence. Changing even one
character of an approved sentence (a minus sign, a "≤", a "not") without those three things stops the build. And every
approved sentence that leaves is accounted for: by a declared retirement naming a ruling, a new change note and a
history file that keeps its exact words; or by being replaced by a new sentence that has the three things; or by a new
reject ruling. For the 30 rows retired today, the check confirms each one's exact words are kept in the history files
and that nothing else in the register changed.

What it does not make sure of: that you said the new sentence. The link to your decisions only checks that a few
characters of a recorded quote of yours are copied into the approval entry; your "sure" about commit rules can stand
behind any sentence at all, and the decisions file can itself be edited. It does not check that the ruling named for a
retirement has anything to do with that row; the register will then write your name and that ruling's date on it. At
present it also lets three things through that it should not: a one-line made-up rejection removes an approved sentence;
an existing approval's own words can be rewritten; and in a copy of the project where the main line has a different
name, the check compares only with the last change. So the check guards against slips and silent edits; whether you
approved a sentence, or ended one, still rests on a person reading your words.

## What I checked and found sound

- **GR3's plants p2 to p9, unchanged** (`gr3-rerun.log`; harness copied with only its repository path changed): p2, p3,
  p4, p5 forged/tc044/plain, p6 windows/statement, p7 statement/nothing, p8 succession/plain: `build` 1, `check` 1 each;
  p9 unstaged and staged: `build` 1 (and `check` 1 for staged). p6 to p9 now collide with this branch's own TC-046 and
  also fail for that reason; their forged W-106 fails the ledger tie in any case.
- **GR2's plants** (`gr2-rerun.log`): A, B, B2, D2, E, N1, N2, N4 to N8, N5b: `check` 1 each; A's `build` 0 writes a
  register whose `check` fails, as before; the others `build` 1. N3's substance (an approved RULES line reworded under its
  old approval) is covered by `test_plant_n3_a_reworded_rules_line_under_its_old_approval_fails` on a fixture line, and
  by my plants b1 and b3b on live lines.
- **New routes under an old approval, all fail** (`b.log`; `build` 1, `check` 1, `--statements` 6 unless said): b1
  CL-043 "≤" to "<"; b2 CL-014 "~~not~~"; b3 a zero-width space inside "not"; b3b CL-059 "−" to "-"; b3c "not" in
  backticks; b6 CL-070 (S31) and CL-071 (S51) swapping words; b7 the proof row `state-law-domain` re-bound to RULES D6
  only. Hand edits of the register (b4 status, b4b approval key): `check` 1 (stale), `--statements` 1. The `**`/backtick
  dropping applies only when reading change records and is harmless there.
- **Leaving, the parts that hold:** d5, a row both declared and the predecessor of a succession: refused, condition (g),
  `build` 1. e1n, a reworded approved line with a licensed successor but no succession named: `APPROVED ROW LEFT WITHOUT
  A DECLARED RETIREMENT`, pointing to `claim_successions`.
- **Honest work passes** (`c.log`, `e.log`): e1, one approved sentence changed with a new approval tied to a ledger row,
  a new change record holding it, and a succession: `build` 0, `check` 0, `--statements` 1 (known state). A typo fix done
  the honest way needs those same four things (new approval row, ledger tie, change record with the whole new sentence, a
  succession); heavy for a typo but proportionate for approved text, and the messages say what is missing. e3, a branch
  adding only a candidate record: passes. e4, a branch cut at `6cc2c06c` merging a `main` that holds this change: open
  merge, base is MERGE_HEAD, `check` 0 with `spent (at the base): 30`; after the merge commit, `check` 0. e5, `check` on
  `main` right after a fast-forward to this tip: 0. A clone with `origin/main` and no local `main` uses `origin/main`
  correctly.
- **The real build** (my own comparison of `abfd3cfc:theory/CLAIMS.jsonl` with `6cc2c06c`'s): 392 ids both sides, none
  lost, none minted; exactly 30 rows approved to retired, the same set as the 30 declarations; each keeps every base
  field, its note begins with its base note, and its four retirement fields equal its declaration; CL-209 unapproved to
  retired with "no longer present in the carriers or records; the id stays reserved"; no other row's statement, status
  or approval key differs. CL-156 (W-009), CL-180 (W-004), CL-186 (W-002) and CL-205 (W-015) keep their approval keys
  and bases beside `retirement_ruling` W-091; `build` prints four `RETIRED UNDER A DECLARATION, WITH ITS OWN RULING`
  lines. `interior-core` reads retired (INTERIOR, W-091, TC-046, the section E history file) while
  `theory/proofs/claim-map.json` is byte-identical to main's and still holds it. CL-188 (W-010), CL-137 (S52) and
  `cylinder-candidate` (S52) are approved as before. `record_indexes.py` plus `build` twice: the register does not change
  (the only diff is the stale run index, finding 7). `check --citations` 0.
- **Ten declarations by hand** (CL-145, CL-150, CL-156, CL-161, CL-174, CL-177, CL-178, CL-180, CL-186, CL-205, and
  `interior-core`): each statement occurs whole in its history file, inside the section as it stood (section E's tables
  and limits list for RULES, section 8 for THEORY), not inside a denial; TC-046 names each id; W-091's words, "the angle
  test from A has no meaning. it does not belong in the theory.", fit the section E and section 8 rows. See finding 10 for
  CL-178 and CL-156.
- **Code read** (`claims_register.py` since `5ad45be9`, the rule functions): a malformed approvals row is a plain error;
  the rules run in `check`, `build` and `--statements`; `build` writes nothing when either fails; `added_since` uses
  `--diff-filter=A --no-renames`, so a modified record never licenses. Minor: `retirements_at` and `declarations_at`
  return `[]` for an unparseable bindings file at the base (every declaration then counts as new, which fails closed);
  `ledger_rows` skips unparseable ledger lines silently.

## What I did not check

The full suites (`make check`, `check_all.py`), by the brief; the head's merge `b586a7b1`; `check_governance.py` beyond
its exit code in my plants; `check_research.mjs` and the render lanes (RESULTS says they fail on part B's pages); the Lean
build (nothing in Lean changed); whether W-091, W-105 and the other rulings were rightly chosen for each of the 30 rows
beyond the ten spot-checks (that is for the head and Will); the history run (`history_run_224.py`); TC-046's prose.
**Unit tests:** `python3 -m unittest test_claims_register` in my clone at `abfd3cfc`: `Ran 166 tests in 163.766s, OK
(skipped=17)` (the 17 need `../experiments/register`, absent here), exit 0 (`unittest.log`).
