# Review: register builder guard, citation check and register lane (tracker #68, tracker #63)

```text
reviewer: starscream          date: 2026-10-27          owner: ratchet (second instance)
reviewed commit: 7668032 (branch claude/obelisk-head-handover-a8d468); the five scripts and the run folder only
  (no file outside .github/scripts/ and records/runs/20261027-register-guard/ is touched)
committed file hashes = outputs/70-hashes-final.txt for all five scripts, the patch and planted.sh (checked)
theory/CLAIMS.jsonl in the worktree: d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d before and after
  this review. `build` was never run against the repository; every run below is in a scratch clone of 7668032.
```

## Verdict

**Pass with changes (7 findings: 1 medium, 6 low).** Everything the commit message and RESULTS.md report as
measured reproduces at 7668032. The guard refuses exactly the 27 lines plus `exterior-links`, writes nothing, and the
refused set equals, line for line, the set an unguarded rebuild would mint. The citation check, the register lane,
the snapshot pins and both unit suites behave as stated. The medium finding is about how much the lane's new PASS
covers: the "stale by design" label is not checked. A forged approval key in a builder field that no check compares
passes every register lane, which RESULTS open point 4 understates. Nothing here adopts or approves a claim. No Lean
was touched.

## What I reproduced (scratch clone `c1` of 7668032)

1. **Guard, scratch `build`.** Exit 1. It printed `Refused (tracker #68): 27 carrier lines and 1 claim-map rows`,
   then the reasons for every entry, then `BUILD STOPPED: 28 refused entries (above); theory/CLAIMS.jsonl not written`
   on stderr. The clone's register was d587347a… before and after, and `git status` was clean.
   - **The refused lines:** CP 27, 31, 35, 37, 49, 59, 69, 77, 91, 100, 102, 110, 271, 275 and RULES 29, 139, 143,
     144, 158, 159 (the 20 paired lines); CP 120 and 122; CP 25 and RULES 26, 51, 52; RULES 162; and `exterior-links`.
   - **The "succession not applied: CL-011, CL-184" line** is printed under CP 35.
   - **The "claim-map rows emitted without this binding: reference-geometry" line** is printed under RULES 29.
2. **Guarded against unguarded** (my own script; it calls `build(..., guard=False)` in the clone).
   - Guarded: 292 rows, 0 errors, highest id CL-209. The only new ids are the seven unapproved claim-map ids,
     including `wedges`.
   - Unguarded: 319 rows, 0 errors. It mints CL-210 to CL-236 at exactly the 27 refused lines:
     - CL-210, 227, 229, 230 at the four hand-retired lines;
     - CL-223 and CL-224 at CP 120 and 122;
     - CL-236 at RULES 162, unapproved.
   - **So the guard refuses nothing that would not have been minted, and misses nothing that would have been.**
3. **The marker classes are each needed.** I ran three mutations of my own, each removing one class. Each makes
   `test_scratch_rebuild_refuses_the_noted_lines` fail:
   - **without TC references:** 22 refused. The five lines it misses are CP 31, 77 and 122 and RULES 143 and 144,
     as RESULTS says.
   - **without W tags:** 25 refused. CP 27 and CP 102 are missed.
   - **without the hand-retired rule:** still 27 refused, because all four of those lines also carry text markers.
     The test still fails, on its reason assertion.
4. **`check --citations`:** PASS, exit 0. It checked 142 rows and 174 fields, with 157 TC citations, 115 W
   citations and 120 `approvals` entries. The register was unchanged.
5. **`check --statements`:** exit 1 with `FAIL: 57 differences (… 1 approval, 21 gone, 7 added, 28 refused)`. All
   three hashes equal `REGISTER_SNAPSHOT` and the test pins:
   - differences 2304624398cd…;
   - committed map 9697453c…;
   - rebuild map 9da114f5….
   The two-place pin test (`test_register_snapshot_pin_matches_the_register_tests`) derives the differences hash from
   `KNOWN_ENTRIES` and compares all four values, so the two pins are consistent. Between ec4d19c and 7668032 nothing
   changed under `theory/` or `.github/` except the five scripts, so the "pinned at ec4d19c" statement holds at
   7668032.
6. **Unit tests.** `test_claims_register.py`: 58 run, failures=2, errors=17. The two failures are the stale register
   and the `cells` id; the 17 errors are all `FixtureTests` on `../experiments/register`. `test_check_all.py`: 19 OK.
7. **`check_all.py` in the control clone, with `OBELISK_NODE_MODULES` set.**
   - **Register lane:** `statements` PASS (exit 1, pinned), `citations` PASS, `check` KNOWN with its reason.
   - **Other lanes:** register-tests, proofs-structure and docs PASS.
   - **Overall exit: 2.**
   - Compared with #62's run 12 (`20261027-check-all-lanes/outputs/12-head-with-variable/summary.json`), the only
     lane that changed is `register`, from fail to pass. core-python, worlds, viewer and context-offline were
     unavailable there too.
   - The core-python probe log shows Python 3.9.6 and "Obelisk is not installed in this interpreter". The context
     lane is missing `tools/context/.venv`. Viewer reading and build have no package interpreter and no local
     `node_modules`.
   - **"Unavailable" is the honest classification**, and the move from exit 1 to exit 2 comes entirely from the
     register lane.
8. **Planted cases in clones, full `check_all`.**
   - **Forged citation** (`tc_applied.tc` set to TC-099 on CL-007): `register/citations` FAIL, `register/check` FAIL
     ("stale, and the statement snapshot or the citation check did not pass"), register-tests FAIL, exit 1.
   - **Statement edit** on CL-001: `register/statements` FAIL, `check` FAIL, exit 1.
   - The owner's `docs-stale-pin` and `register-pin-stale` cases were read in outputs/60, not rerun.

## Findings, by severity

### M1 (medium). The known state's reason is asserted, not checked; forged approval keys in builder fields pass every register lane

`register_plain` accepts plain `check`'s stale line as KNOWN whenever `statements` and `citations` pass. Its reason
states the cause: "register stale by design: hand notes (tc_applied, tc_note) the builder never writes; carrier
lines with dated notes…". Nothing verifies that the staleness consists only of those. `--statements` compares
statement, status, approval key and quote. `--citations` reads only hand-written fields: `tc_applied`, `tc_note`,
`note`, `revised_from`, `carrier_note` and undeclared fields. That leaves the builder-emitted fields that carry
approval keys or ids unchecked by everything that still decides the lane.

I tested this on three adversarial clones, each changed by one line of the register:
- `supersedes[0].key` of CL-002 changed from `S23` to **`W-099`**;
- `successor_approval` of CL-006 changed from `W-018` to **`W-099`**;
- CL-007's `tc_applied` rewritten to cite TC-001 with approvals W-001 and W-002.

In all three, `register` is PASS, `register-tests` is PASS, `check` is KNOWN, and the overall exit is 2, the same as
the control. A W- id that does not exist, filed in the field that records which approval a row supersedes, gets a
green register lane.

The third case is an existence-only limit that the check does not claim to cover; it is recorded under L2. The first
two contradict RESULTS open point 4 as worded: "A hand edit to a field that `--statements` does not compare … **and
that cites nothing** would still pass the lane". That implies a citing edit would be caught, and it is not when the
field is a builder field. Under #62 the lane failed on every run, so this is not a lost detection. What is new is
that the lane now reports PASS, and a reader will take the PASS to cover more than it does.

Changes (the owner chooses the method):
- **(a)** make the known state conditional on a pinned register sha256, or on a hash of every field
  `--statements` does not compare. Any register byte change would then fail the lane until it is re-pinned with an
  explanation, the same discipline as the snapshot. And/or:
- **(b)** extend `--citations` to resolve `supersedes[].key`, `successor_approval`, `approval.key` against
  APPROVALS, and `successor_id` against the register's ids.
- Correct open point 4, and the "by design" wording in `REGISTER_STALE_REASON` and LOCAL_CHECKS, so they say what is
  and is not verified.

### L1 (low). The guard's marker set takes exact word forms and three-digit W ids only

I planted three dated notes in a clone, each on a clean approved line:
- CP 53: "Will withdrew this on 2026-10-27; see W-1001";
- CP 55: "Revised 2026-10-27 (Will): …";
- CP 57: "Supersedes the base reading; 2026-10-27".

None was refused. The guarded rebuild mints all three as new rows approved under S40: CL-210 to CL-212.
- `NOTE_WORDS` matches only "superseded / reopened / withdrawn / reversed / formerly", so it misses inflections:
  "supersedes", "withdrew", "reopens", "reverses".
- `NOTE_APPROVAL_TAG` is `\bW-\d{3}\b`, which misses W-1000 and above. The citation check uses `\d{3,}`.

The register lane still fails these cases through the statement snapshot (63 differences). `build` stops anyway while
the 28 other refusals stand. RESULTS open point 5 names only the "Will, date" form. Either widen the words to stems
and make the W pattern `\d{3,}`, or state these misses in point 5.

### L2 (low). `--citations` matches only `TC-`/`W-` with three or more digits, and checks existence only

A planted "Retired under TC-99 and W-99" in `tc_applied` passes. So does CL-007 rewritten to cite TC-001 and
W-001/W-002, records that exist but have nothing to do with that row. The check does not claim more than existence:
its PASS line says "every cited TC- record and W- approval exists", and LOCAL_CHECKS says "resolves to … or …". So
this is a scope note, not an overclaim. The commit message's "citations resolve" should be read the same way. It
would help to state in RESULTS that a real but wrong citation, such as a TC that was never applied to that row or a
W ruling on a different claim, passes.

### L3 (low). The hand-retired rule is keyed by the register's stored line numbers

`refuse_noted` maps each hand-retired row's `carrier_refs` (old line numbers) to a refusal reason. If a carrier edit
above those lines shifts them, two things go wrong:
- a new line that lands at CP 25 or RULES 26, 51 or 52 would be refused with a false "retired by hand" reason;
- the moved, really retired line would no longer be matched by this rule.

Today this is masked, because all four of those lines also carry text markers (mutation 3 above). State it, or key
the rule by text.

### L4 (low). Rulings on held-succession ids are skipped silently

`apply_rulings` now does `continue` for any retired row in `held_successions`, so every ruling on CL-011 or CL-184 is
skipped. That covers W-007 and W-008, and it would also cover any future ruling on those ids. The refused section
prints "succession not applied", but not which rulings were skipped. Print the skipped ruling keys next to that line.

### L5 (low). `planted.sh` is no longer reproducible for one case, and some RESULTS header lines are stale

- `register-pin-stale` takes `git show "$HEAD":test_claims_register.py` to obtain the old pins. At 7668032, HEAD
  holds the new file, so the case plants nothing and would pass. The README's `Reproduce` line runs exactly this.
  Pin that case to 4956844 (or ec4d19c).
- In RESULTS.md's header, "files changed (uncommitted)" and "reviewer: not yet assigned" are now out of date.

### L6 (low; design, for the head). W tags as markers, the build stop, and the missing release path

The head asked: is it a flaw that a future line approved under a new W ruling will be refused?
- **The W tag is load-bearing today.** CP 27 is a dated amendment ("Will, 2026-10-22: …") marked only by its
  `[W-020]` tag, and CP 102 is marked only by `[W-020; W-026]`. Without W tags the guard mints both (mutation 2).
- **The carriers do not separate the two cases.** Their convention has no way to tell "note appended to old approved
  text" from "new text approved under a W ruling". For these two lines the two coincide.
- **So the fault is in the convention, not the guard.** Refusing both and leaving the decision to a person fails
  closed, and that is acceptable while build is forbidden under #48.

Two things should be recorded with #48, though:
- **There is no per-line release.** `build` stops on any refusal, and nothing marks a line as settled (for example a
  settled-lines list in the bindings). Once #48 allows building, `build` cannot run again without editing code or
  carriers, and that holds for every new W-tagged line too. Open point 1 should say this.
- **The stop goes beyond the brief.** "BUILD STOPPED" is the owner's call; the brief said "list them". RESULTS says
  so openly. The head should accept it explicitly rather than by default.

The other side effects are acceptable, and all are stated and printed:
- the successions of CL-011 and CL-184 are not applied;
- W-007 and W-008 are treated as historical;
- `reference-geometry` is emitted without its RULES 29 binding.

## RESULTS open points: are they stated correctly?

- **(2) CL-206's approval key:** correct. The statement report shows "register INTERIOR …; rebuild W-026 'same cell'",
  and it is the one `approval` entry.
- **(3) the 20 paired rows and `exterior-links` once build runs:** correct. A guarded rebuild lists them as "gone", so
  writing would retire them, and that is why build stops.
- **(4)** understated; see M1.
- **(5)** incomplete; see L1.
- **(1)** needs the missing release path added; see L6.
- **(6) and (7):** accurate.

## LOCAL_CHECKS.md

Accurate on all of these:
- the known-state semantics;
- the three register checks;
- the four required #68 tests;
- the two-place re-pin;
- the build refusal;
- the eight lanes.

The one correction is the "by design" framing of the known state (M1).

## What I did not check

- **The tracker.** I have no ArtifactData access in this session; I worked from the tracker numbers the head gave.
- **Lean.** No Lean file changed, so I did no Lean rebuild.
- **`FixtureTests`.** Errors with `../experiments/register` absent, as before; several of these tests call `build`
  and will need revisiting.
- **`python -m pytest package/tests`.** Not rerun; `package/` is untouched, and I relied on the owner's outputs/34.
- **Provisioned runtimes.** check_all with a provisioned package or context interpreter, the local `node_modules`
  branch, and Windows.
- **The owner's `docs-stale-pin` and `register-pin-stale` clone cases.** Read in outputs/60, not rerun.
- **The owner's mutation file outputs/63.** Not rerun; I ran my own three mutations instead.
- **Whether the 27 refusals are the right set of lines in theory terms.** I checked that the guard does what the
  brief specifies, not what the lines mean.

REVIEW: pass with changes (7 findings)
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-register-guard/review.md

## Recheck (tracker #68, tracker #63), 2026-10-27

```text
rechecked commit: 77c3751 (review fixes M1, L1-L5; L6 recorded), the latest commit touching this folder.
  d108184 (#70, check_proofs) sits between 7668032 and 77c3751; it is unrelated, but it is included in my clones,
  and proofs-structure passes with it.
theory/CLAIMS.jsonl: d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d in the worktree before and
  after; in every scratch clone (r1, q-*) before and after. `build` was run only in clone r1.
```

**Verdict: pass.** Every fix does what RESULTS says, at 77c3751, in my own clones. Two notes below are wording only
in the record; they need no further review.

What I reran (scratch clone r1 at 77c3751, plus one clone per planted case):

- **M1: the known state now depends on the register's hash.**
  - **The pin, in two places:** `REGISTER_SNAPSHOT["register_sha256"]` in check_all.py and `KNOWN_REGISTER_SHA256`
    in test_claims_register.py both hold d587347a…. `test_register_snapshot_pin_matches_the_register_tests`
    compares the two, and `test_committed_register_matches_the_pinned_hash` is required by name.
  - **check_all** prints the register sha256 and the pin. `register/check` fails on any other hash.
  - **Each planted register edit fails the lane, overall exit 1.** I planted one-line edits, each in its own clone:

    | planted edit | what fails |
    |---|---|
    | `supersedes[0].key` of CL-002 set to W-099 (my forgery) | `citations` (`DANGLING CL-002 supersedes[0].key: W-099`), `check` (hash), register-tests |
    | `successor_approval` of CL-006 set to W-099 (my forgery) | `citations` (`DANGLING CL-006 successor_approval: W-099`), `check` (hash), register-tests |
    | CL-007 `tc_applied.effect` changed to "annotation, mostly:" (cites nothing) | `check` (hash), register-tests |
    | CL-002 `approval.source.row` changed by one (my own extra case; cites nothing) | `check` (hash), register-tests |
    | CL-007 rewritten to cite TC-001 and W-001/W-002 (real ids, wrong records) | `check` (hash), register-tests; `citations` still passes, which is existence-only and now says so |

  - **The reason text** no longer says "by design". It names what is verified: the byte-identical pinned hash, the
    snapshot and the citations.
- **L1: the three notes I planted are refused.**
  - CP 53 is refused on "withdrew" and "W-1001", CP 55 on "Revised", CP 57 on "Supersedes".
  - The guarded rebuild mints no CL row (highest id CL-209). The unguarded rebuild mints CL-216 to CL-218 at those
    lines.
  - **The "revis" stem is acceptable.**
    - It goes beyond the head's five stems, and RESULTS says so in point 5.
    - It is fail-closed: it can only refuse a row the builder would mint, never mint one.
    - In the carriers it occurs only on CP 35, which is already refused.
    - The cost is that an ordinary new sentence with "revision", "revisit" or "reverse" will be refused. That
      belongs to the same release-path question already recorded under L6 and #48.
  - Live lines carrying the stems (CP 5, 104, 269; RULES 3, 22, 155) are not refused, because they are not minted.
- **L2: non-canonical ids are rejected.**
  - TC-99, W-99 and W-0018 are each rejected as "not a canonical … id".
  - `--citations` at HEAD passes: 285 rows, 2902 fields, 165 TC, 132 W, 482 approval keys, 4 successor ids.
- **L3: the hand-retired rule is now keyed by statement text.** It matches CP 25 (CL-006) and RULES 26, 51 and 52
  (CL-101, CL-119, CL-120).
- **L4: the skipped rulings are printed.** Under CP 35: "rulings not re-applied (their row's successor line is
  refused): W-007 on CL-184, W-008 on CL-011".
- **L5: `planted.sh` is reproducible again.** `register-pin-stale` now plants from the fixed commit 4956844. Four
  cases were added. The header lines are updated.
- **Guard: unchanged.** The scratch `build` gives exit 1, 27 carrier lines and `exterior-links` refused,
  `BUILD STOPPED`, and the clone's register unchanged. Guarded: 292 rows, highest id CL-209. Unguarded: CL-210 to
  CL-236 at exactly the 27 lines.
- **Statements: unchanged.** 57 differences, with all three hashes as pinned.
- **Unit tests.** `test_claims_register.py`: 62 run, failures=2, errors=17. Those are the 19 pinned outcomes: two
  failures in RepositoryRegisterTests and 17 FixtureTests errors. `test_check_all.py`: 19 OK.
- **`check_all` in the control clone, with `OBELISK_NODE_MODULES` set.**
  - **Register lane:** `statements` PASS (pinned), `citations` PASS, `check` KNOWN.
  - **Other lanes:** register-tests, proofs-structure and docs PASS.
  - **Overall exit: 2.** It comes only from core-python and worlds (Python 3.9, package not installed), viewer
    reading/build (no package interpreter, no local `node_modules`) and context-offline (no `.venv`).
- **RESULTS open points.** Points 1, 4 and 5 now state the release-path gap, what the pin does and does not verify,
  and the remaining marker misses. All three are honest.

Notes (wording in the record only; no re-review needed):

- **R1. The L3 sentence in RESULTS is off by one, and the text rule has a new blind spot.**
  - RESULTS says the word-keyed rule "matches exactly the four lines it matched before". The line-keyed rule at
    7668032 matched five rows: it also gave CP 35 the reason "the register's row CL-011 … was retired by hand"
    (first-round build output).
  - The text rule does not match CL-011. Its words were reworded on the carrier: "The reference state is an
    attractor" became "Its reference configuration is an attractor: …".
  - **So the rule misses a hand retirement whose words were amended in place.** That is the converse of the line
    rule's weakness. CP 35 is still refused through its TC and W markers, so nothing changes today.
  - Correct the sentence. Either state the miss next to point 5, or keep both keys (line or words).
- **R2. Two RESULTS lines describe the state before the commit.**
  - The header says "Review fixes: uncommitted"; they are committed at 77c3751.
  - The fix-round runs are recorded "at HEAD 86cc676", with the other agent's check_proofs edits on disk for run 84.
  - My reproduction at 77c3751 agrees with those runs.

Not rechecked:
- **Packages, runtimes and platforms:** `pytest package/tests` (`package/` untouched), provisioned runtimes, the
  local `node_modules` branch, Windows.
- **The owner's records:** the mutation file outputs/85 (I ran my plants instead) and the owner's ten clone cases
  in outputs/90 (read, not rerun; my own seven register plants and the note plant cover the same ground).
- **The tracker:** still no ArtifactData access in this session.

REVIEW: pass
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-register-guard/review.md
