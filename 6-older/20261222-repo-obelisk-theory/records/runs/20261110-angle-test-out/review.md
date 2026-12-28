# Review of TC-036 (draft): the angle test from A leaves the theory

Reviewer: Starscream (independent). Date: 2026-11-10. Agent-written.

**Tracker:** none. The brief states the owner's rules for this line of work do not use the tracker, so I did not stop to ask for a number. The reviewed version is not a commit: the draft folder is untracked, and `theory/CURRENT-POSITION.md` is the uncommitted working tree (base commit `ce12dcf`, sha256 `cae5cb0d…`, the hash the draft cites; I recomputed it). This departs from the standing rule to review committed versions. The verdict therefore names file hashes, not a commit.

## Verdict: pass with changes

The draft does what the ruling reaches, carries it verbatim, and its downstream numbers reproduce. Nothing blocks. The changes below are wording and consistency fixes, and one of them (finding 1) is more than cosmetic.

## Blocking

None.

## Should fix

1. **The default proposed text leaves dangling referents, so "keeping decides nothing" is not quite true.** With line 91 (ι, the interior residual) archived, the kept text still says "The interior share is never a reading. It does not enter L3, V or the State Law. It is not called compatibility." (line 102). A reader of the proposed file finds "the interior share" used with no definition anywhere in the file. The same applies to line 104, "Resource and reality interpretations retain their source status; this section selects no application interpretation": the proposed file has no antecedent for what the interpretation is of, and "this section" now points at §2. The draft does say both facts in the his-call entries, so this is disclosed. But applying Option 1 gives an approved text with a term used and never defined, on a ruling that says the construction "has no meaning". Ask Will with that consequence stated plainly (the draft's reading (b) for item 6 reads as a boundary he may well want, but it should be asked as "a sentence about a thing the text no longer defines"). A fix to the draft's framing, not to its content.
2. **Count mismatch.** TC-036 and LINE-TABLE say "nine items on 7 lines". LINE-TABLE has ten HIS CALL rows (line 104 has two). The TC-036 list merges the two line-104 sentences into item 8. The count is consistent only if that merge is the intended unit. Say so in one clause, or list ten. This matters because Will will answer item by item.
3. **`CURRENT-POSITION.diff` does not `git apply --check` from the repo root** ("CURRENT-POSITION.md: No such file or directory"): the header paths have no `a/` and `b/` prefixes, so `-p1` strips `theory/`. `patch` against a copy of the current file applies without complaint and reproduces the proposed file byte for byte (`cmp` identical, 293 lines). The check "applies cleanly" holds under `patch`, not under `git apply`. Regenerate with `diff -u` using `a/` and `b/` labels, or state the command that works.
4. **Reading breadth is the session's, and W-091's `binding` says so, but one piece should be marked as an extension.** The ruling is "the angle test from A". The draft also archives the circle-segment formula sentences and its Lean-proved Lipschitz bound (line 102), tilt dominance (line 97, a TC-020 result), and ι. These are consequences of the test, not the test. The draft is consistent that they go because they are built on it, and the ledger row's `open_work` says "everything built on the pairing". Still, Will typed only the test. The TC should put "everything built on it" first in Options, as a reading he confirms, and not only in the `binding` field. Option 2 is already the wider one; consider an Option naming the narrower one (only lines 83–89, the "opposes" sentence, and line 65's clause), so the width of the reading is his call and visible.

## Note

- **Leftover search (check 1).** Searching the proposed file for opposes, dual, pairing, ⟨⟨, IRV, ι, circle, segment, certificate, tilt, carve, right angle, self-dual, mirror, Lipschitz: the only hits are the his-call items (lines 3, 5, 65, 81, 102, 104, 293, all disclosed) and the unrelated "incompatible pairing" (lines 144, 183). Line 61's "reading (c)" (the ray from A through the cell) is a reading of departure, already unruled; keeping it is defensible and disclosed. Nothing is left that states the pairing, the test, the certificate or the circle-segment formula. Nothing removed is outside the angle test: the cone, surface, d = r − (1 − h), height, direction, L3, V, State Law, H1 and activation are all untouched (diff is exactly the 18 lines; I diffed each changed line number against the current file and it equals the draft's list).
- **Line 79 words.** The proposed line 79 is exactly `Will: "the angle test from A has no meaning. it does not belong in the theory." [W-091]`. Placement, and the alternative of adding no words, are given as options. The tag will be a refused line in the register (disclosed, 28 refused).
- **His-call fairness (check 2).** Each entry gives (a) and (b) in plain words. The framing is fair except finding 1. The recommendation of "Option 1" steers toward keeping, which is the conservative default and is labelled a recommendation; acceptable. Item 7 (the 45° sentence) and item 9 (line 293) are fairly undecidable from the ruling. Items 1, 2 and 9 (title, edition, publication line) are history-of-approval statements; fairly his.
- **W-091 row (check 4).** `verbatim` equals the ledger quote `dec-20261110-angle-test-from-a-out` character for character. The click is recorded as a click ("button labelled 'Yes, draft it'", the question marked as the session's wording, "authorises the draft only"), matching `dec-20261110-draft-angle-test-removal-click`. The row's `binding` and `scope` are labelled as the session's wording. The key set matches W-090's. Order 2470 follows W-090 at 2460; I did not find W-091 elsewhere. The "his correction of the same day" is cited as the ledger row, not added to W-091. Scope accurate.
- **SUPERSEDED-ADDITIONS (check 3).** Scripted check: all 18 entries' "line as it stood" blocks equal the current file's lines byte for byte; the 18 changed line numbers match; nothing else differs. Line numbers all correct. The "Now" wording (e.g. "seven sentences" for line 102) is right.
- **No simulation or application leakage.** The draft adds no theory words except Will's.

## Downstream spot-checks (check 5), reproduced

Lean, five of five hold by grep: `CellRules.Sec` at line 340 uses `Cdir {p}`; `Interior.pair` 73, `Opp` 183 (`pair … < 0`), `CdirFun`/`Cdir` 1041–1046; `SlideLaw.Drawing.region` at 375; `InsideToOutside.factDual` 117, `outerDual` 121, `Admits` 125; `ConeField.pairKernel` 199, `pairGen` 203; `ConeDynamics` 251 `Cell.interiorShare_eq_iotaE`. `OutsideComplexity` has only "pair" in comments (lines 78, 80, 347, 382). The Obelisk directory holds 48 files and the root imports 27, so 21 are outside, matching the draft. I did not rebuild Lean (nothing is edited) and did not verify the per-module declaration counts, which the draft itself marks as static and approximate.

Carriers, five of five hold: `claims-bindings.json` line 7 (section key for 2a) and `cp_span_approvals[0]` (W-015, circle-segment span); `RULES.md` E5 lines 161–163 (poles "more than a right angle apart"); `SIGNATURE.md` Σ-F29/F30/P15 at 129–131 and line 139 "origin of the pairing"; `SYNTAX.md` T-Pair/T-Opp/T-Int/T-Iota at 60–63; `ONTOLOGY.json` nodes DualInterior 467, IRV 486, Iota 495; `THEORY.md` line 405 (W-015).

Claims register (check 5), reproduced on scratch copies (rsync of `theory/`, `design/`, `.github/`, without `.lake`; the checkout was not written): base `claims_register.py check --statements` gives **56 differences** (1 approval, 14 gone, 11 added, 30 refused), exit 1; with the proposed text and the W-015 span removed, **65 differences** (22 gone, 15 added, 28 refused), exit 1, as the draft says. The eight extra gone rows are exactly CL-024, CL-030, CL-031, CL-033, CL-037, CL-199, CL-206, CL-207. The four added rows CL-212 to CL-215 are "carrier, approved under S40" on lines 65, 81, 102 and 104, as the draft says; the cause (the §2a heading is gone, so the kept sentences read as section 2 text) is visible in the output. I did not run the W-015-in-place variant; the draft's claim that the rebuild stops with exit 2 is plausible from the error text in `claims_register.py`'s span-match rule but is not reproduced by me. Note the base already fails (56), so "FAIL" after the change is not a regression by itself; the draft states this correctly.

## Adversarial case tried

Bad input: apply the diff but forget the binding fix. The draft says the rebuild stops with exit 2 (INCOMPLETE). I confirmed the mechanism exists (a span that matches 0 times is an error); the draft's own words call it a stop. A second bad input: the change applied while the his-call sentences are silently read as decided. Not caught mechanically; the draft protects against it by listing them, and finding 1 above is the residual exposure.

## Not checked

- No Lean build, no axiom report (nothing was edited; the draft makes no Lean claims of proof).
- Per-module and per-declaration Lean counts, other than the five spot-checks.
- `claims_register.py check --citations`, `check_records`, `check_indexes`, `make check`, `check_research.mjs` with TC-036 placed.
- Carriers outside `theory/` (§4 of DOWNSTREAM.md) and the reconciliation consequences (§5), read but not verified line by line.
- The session transcript behind the "his questions" text in W-091's `input`; I verified the ledger quotes only, not the transcript.
- Whether the reading of "angle test" as the whole interior construction is what Will means; that is his.

REVIEW: pass with changes (4 findings)


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The TC-036 draft, on the uncommitted working tree over `ce12dcf` (the base `CURRENT-POSITION.md` had sha256 `cae5cb0d…`); there was no commit to name. The fixes are in `TC-036-DRAFT.md`, `SETTLEMENTS.md`, `CURRENT-POSITION.diff` and `theory/changes/TC-036-angle-test-from-a-out.md`, all first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. Dangling referents (lines 102, 104) | closed | `SETTLEMENTS.md` archives "The interior share is never a reading…" (line 102) and both line-104 sentences, citing this finding. `CURRENT-POSITION.md:102` now begins "The meaning of the 45° angles remains open." The route was different from the one I proposed: the head settled the items from the record, then Will clicked "Yes, apply it". There was no separate question to Will. Either way, the term that was used but never defined is gone. |
| 2. Count of items | closed | TC-036 and the draft say "10 items listed for his word (line 104 carries two)". |
| 3. Diff does not `git apply` | closed | The diff now has `a/` and `b/` labels. Reproduced in a scratch repository: I recovered the reviewed base by reversing `CURRENT-POSITION-SETTLED.diff` from the `6dc5ee22` file. Its sha256 begins `cae5cb0d`, the hash I pinned, and `git apply --check CURRENT-POSITION.diff` passes on it. |
| 4. Width of the reading | closed | Options now include a narrower one ("3. Narrower (added by the head after review …)"), with the head's pick stated. |

**New problem.**
- N1, low. The "Options" list in `theory/changes/TC-036-angle-test-from-a-out.md`, and in `TC-036-DRAFT.md` here, now numbers two options "3.". The "(option 3)" on line 79 means the no-words option, and that number now also belongs to the narrower option.
  - Fix: renumber "3. As 1, but add no words of his to the text …" to "4.", and change "(option 3)" on line 79 to "(option 4)", in both files.

RECHECK: 1 open
