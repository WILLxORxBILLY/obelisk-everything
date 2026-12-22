# Review: PROTOCOL.md v1, the direction check on real dated essays (tracker #91)

```text
tracker: #91   owner: quintus-prime   reviewer: starscream
reviewed: records/runs/20261028-first-real-check/PROTOCOL.md and predictions91.md at commit 0c74bd7
  (PROTOCOL.md sha256 cdc10f0b02a4…3d0b; predictions91.md sha256 1add7bc3b8ce…afac), against PROTOCOL-DRAFT.md
  (sha256 964e7024e97d…655b, unchanged since ffd9bd8), its review.md and Recheck, W-041/W-042/W-043 in full,
  reader protocol v3.7 (sha256 d5fcfad3…e563: §3, §4, §5.3, §6.1, §6.2, §7.2-7.3, §10, §11 D1-D7),
  stepclass88.py (sha256 96b93c65…b9d6, matches the pin), #86 AMENDMENT-DRAFT.md L2, and the #92 runner
  folder as read (RESULTS.md, verify_summary; read only, not touched).
not reviewed: the working-copy edits made to PROTOCOL.md and predictions91.md after 0c74bd7 (marked [v1.6];
  uncommitted). Finding 1 is about one of them because it reverses a rule of the committed text.
kind: desk only. No reader, model, web or Founding Reader call.
probes: /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev91/
  steps91.py (+ .out), probe_map_survivors.py (+ .out), PROTOCOL-0c74bd7.md, predictions91-0c74bd7.md, DRAFT.md
```

## Verdict: PASS WITH CHANGES (13 findings), on 0c74bd7 only

The committed v1 does what the brief asked, in nearly every respect. W-042's rule governs. A.1's rule is
printed beside it. The cost sentence is attached to every verdict line, and its numbers match the probes.
The counts reproduce. The head's declarations are marked as the head's. §8 and the optional steps stay
NOT IN FORCE, and a WITH opens nothing without Will's word.

Four things must change before the head commits the file as in force. Findings 2 and 3 are about what
Will's word is taken to cover. Findings 4 and 5 are about the gate's inputs and who may change the
instrument after seeing gate results.

Finding 1 is outside this verdict, and it is the most serious. If the working-copy amendment (g′) is
committed as written, my verdict on that text is **HOLD**. Under (g′) gate calls would be made on the head's
judgement, against a condition that Will was told would rule this route out.

## What was reproduced

- **Counts.** Appendix A's cap column sums to 845 (366 core, 479 widening). 845 − 50 + 250 = 1,045 reads;
  with a gate of at most 64 calls that is 1,109; with 3 verification calls, 1,112. ⌈1.15 × 1,109⌉ = 1,276,
  which leaves 167 calls of headroom. All as stated.
- **Steps** (steps91.py, from runs85.json). A 61, the draft's stand-in B 58, Option E 57, C 41. Exactly one
  stand differs: Hamilton on const-p027 (gaps 9, 3; the F7→F11 step is lost). That stand is an **exact tie**,
  9 = 3 × 3, so the 57 depends on #86's "at least". Option E applied by trimming the first look and then
  reading A gives exactly the windows of the module's reading B wherever the set-aside fires (`reading_windows`
  'B' is `zip(looks[1:], looks[2:])`; the dedupe keys are unchanged). The equivalence is exact. One trap:
  `verdict.py` must never call `reading='B'`, which is the >14-day stand-in.
- **#88.** `test_stepclass88.py`: 45 passed (~/.venvs/obelisk, 52.7 s; no file changed). I did not rerun
  `repro88.py`, because it writes into #88's folder. `se_rule_b` takes the sample sd of the paragraph means over
  √q on the reader's scale, and the module applies no map. So "no map before the verdict" is true of the
  module. `verdict.py` is not yet built, and it has to pass score/10 and raw departure.
- **Cost sentence.** 31.8/88.2, 85.8/98.0 and 95.0/98.5 (probe_ownse); 68.4 (signtest85b); 74.0
  (probe_ownse); 18.5/80.0/96.8 (probe_badreader). All match.
- **Declaration (a).** For a strictly increasing f, sign(f(x₂) − f(x₁)) = sign(x₂ − x₁). With reader-scale
  classing kept, with/against, the bits and the verdict are unchanged. The proof is right. Both scope
  conditions are right too: a map that mixes coordinates is not covered, and neither is a map applied
  per read (Jensen).

## Findings, by severity

1. **HIGH, working copy (would be HOLD): (g′) overrides the D1 condition Will was given.** Reader protocol
   §11 D1, in the words put to Will, says: "the model sees only our instructions … If any of that cannot be
   shown, this option is out". Committed (g) says the same thing: STOP, return to Will. #92 found that the CLI
   adds lines that are not ours: an instruction about the account e-mail, an instruction about untrusted
   files, and the date. Despite that, (g′) accepts the route as "met in substance" on the head's judgement.
   That decision is Will's. Put one plain question to Will before any gate call, and do not commit (g′) as in
   force without his answer. The working copy also edits predictions91.md after its commit, though the file
   says "no edit … after its commit". Record the not-scored note in #92's RESULTS instead.
2. **HIGH: §2.4's default "spent" turns the authorised spend into the case the draft advised against.** The
   draft's pick was (a), "If not, do not spend on this collection yet". Item 37 put the spend to Will "after
   fixing the conversion", and W-043 lets the head fix the conversion provisionally. Fixing only a class of
   conversions, with the default "spent", means a WITH opens nothing on this collection ever. Will was told
   "if so, it proves nothing yet". Required: at step 0a the head commits one specific conversion and two
   alternatives (its own, provisional). If the head prefers "spent", that consequence goes to Will in plain
   words before step 1b. Delete "the default, if the head does nothing, is spent".
3. **MEDIUM-HIGH: D5 is read as covered by W-043.** The header and §1 read W-043's picture ("one writer's
   dated essays on one subject") as Will's answer to D5. D5 was never put to him, and the W-043 record does
   not mention it. If the head confirms this reading, calls would rest on Will's word for a choice he did not
   make. Required: make D5's alternative a further declaration of the head's, (i), marked provisional with
   its reason, and drop "covered by W-043".
4. **MEDIUM: gate prompt versions 2-3 may change HEIGHT without review.** Reader protocol §10 locks only
   DEPARTURE and KIND. The head writes v2 and v3 after seeing per-anchor G0 results, and every essay is then
   read under that version. HEIGHT is half the verdict and has no anchor gate. Required: versions may change
   nothing in KIND, DEPARTURE or HEIGHT, and starscream reviews each version before its calls. Also add the
   reader protocol D1 rule that after a gate failure no other model is tried without Will's word. And give a
   reason for Haiku over Sonnet: on this route neither costs money, and predictions91 expects Haiku to fail
   the gate.
5. **MEDIUM: the gate's inputs are mis-specified.** §2.2 and §4.1 item 4 say "the 12 anchors and 28
   departure probes of probes.jsonl". In fact probes.jsonl holds 28 departure probes, 6 LG probes and one
   anchor, aoc-p21; the other 11 anchors are only in the reader protocol §5.3 table. Every record has
   `text_sha256: None`, and the file's status is "NOT frozen", so the hash check has nothing to compare
   against. Required: name the reference hashes (`probe-sources-20261027*.json`, `probe-verification.md`).
   Declare, as the head's, that the unfrozen v3.6 set at blob 7fdf2933 is used. Freeze the step-0 hashes in
   the run record before step 1b.
6. **MEDIUM: "INCOMPLETE, never computed on survivors" is enforced only by the wrapper.** In
   probe_map_survivors, 19 of 20 windows were complete and `direction_check` returned WITH. A cap, time,
   outage or D1 stop late in step 3 would get a verdict from stepclass88 unless `verdict.py` blocks it.
   Required: `verdict.py` reads the run log and prints INCOMPLETE if any stop fired at steps 2-3, and this is
   tested before step 1b.
7. **LOW-MEDIUM: blinding fixes can reselect paragraphs, and the quote-share text is contradictory.**
   Condition 3 runs on blinded text, so a normalisation fix made after a failed blinding check can change
   which paragraphs are eligible, and with them the cap and jitter draws. No paragraph is formally "dropped",
   but the set changes, and there is no limit on how many fixes are tried. §5.3 of the reader protocol takes
   quote share "on the tool text", and blinding step 3 deletes `["]`, yet v1 says "on the blinded text, `["]`
   read as a quotation mark". Required: count words on the blinded text and take quote share on the tool
   text. Log whether a fix changed the chosen set, and if so redraw from scratch with both sets logged. After
   3 fixes, stop and return to the head.
8. **LOW-MEDIUM: the 55-step stop counts steps, not available steps.** A look left with one paragraph makes
   its steps "not available" under the governing rule. The governing W can therefore fall below 55 without
   the stop firing. Required: apply the stop to the rule-B available count and print both counts.
9. **LOW-MEDIUM: the gate needs its key at step 1b.** G0 has to know which opaque id is which anchor, but
   `key.jsonl`, which holds gate items and essays together, is "joined only at step 4". Required: keep a
   separate gate key, joined at 1b, so that the essay key stays unjoined until step 4.
10. **LOW: "the verdict is the same under every increasing conversion" (§9; predictions) is overstated.**
    It holds only because classing is done on the reader's scale. In probe 1b, a strictly increasing
    flat-top map applied before classing turns a moved step still. In probe 1a, a map applied per paragraph
    flips Δ's sign. The working declaration is "classing on the reader's scale", and the sentence should say
    so.
11. **LOW: predictions.** P1b.2's reason ("mostly a fresh draw") contradicts its range: independent draws at
    30-50% pass within 3 tries 66-88% of the time, not 45-65%. P1.x cannot be scored, because the
    verification ran 07:52-07:59 and the commit was 08:02. The arithmetic holds: P2.0 is 53-76%, and the
    verdict ranges admit a set summing to 100. The revision follows from W-042 in direction. Against the
    first guess under the paragraph-spread rule (35/35/15/15), AGAINST rises and NO COUNT falls. The stated
    reason, spread between essays, carries that.
12. **LOW: the cost sentence leaves out what it assumes.** Both coordinates were simulated on the height
    scale (step 0.1, a paragraph mix of 1.5 score points, 400 tables), and the line printed beside each
    verdict does not say so. Add "(in a simulation; …)". For Will, give a plain version with no "false rule",
    "scale step" or "tables".
13. **LOW: wording and staleness.** The header puts W-042 among "the words that put it in force", but W-042
    says it puts nothing in force. The in-force scope "(§5, §6, §7)" leaves out §2.5 and §4.1, which govern.
    "3 verification calls" is stale: 8 calls were spent, so the bound is 1,292 (the working copy fixes this,
    and the cap is unaffected). The provision slot is "blank line" in v1 but "one space" in #92's runner; the
    protocol governs.

## What I did not check

The uncommitted [v1.6] text beyond (g′) and its probe-overlap item. Ratchet's runner and its verification
evidence (those are #92's review). The fetch, blinding script, `gate.py`, `reads.py` and `verdict.py` (not
built). `repro88.py`, because it writes into #88's folder. The P0 predictions' plausibility. Any rerun of
probe_ownse, signtest85b or probe_badreader: I compared their recorded outputs only.

tracker #91

## Recheck (tracker #91, commit 4ea7010, PROTOCOL.md v1.7 and predictions91.md errata)

```text
rechecked: git diff 85e721e..4ea7010 -- records/runs/20261028-first-real-check/ (PROTOCOL.md, predictions91.md).
  The #92 runner folder (untracked) was read to count calls and was not touched.
kind: desk only; no reader, model, web or Founding Reader call.
```

**Verdict on the recheck: PASS WITH CHANGES (3 residual items, R1-R3).** The HOLD on (g′) is **lifted**: as
rewritten it is a question to Will, not an acceptance by the head. Every one of the 13 findings is addressed.
Two things need fixing before Will's answer can be relied on, and one sentence still permits a reader call
(R1-R3).

| finding | status |
|---|---|
| 1 (g′) | **CLOSED as an acceptance; HOLD lifted.** The head's acceptance is withdrawn. The header, (g), (g′) and §6 step 1b all say no reader call of any kind until Will answers. If Will says (2) or says nothing, nothing is read. The question's wording has errors: see R1. |
| 2 §2.4 | CLOSED. (a) is taken, the "spent" default is deleted, and (a′) commits a primary conversion and two alternatives as the head's provisional choice, for §8 only. One loose end: alternative 2 still carries "[owner's proposal, for the head to confirm]". The head's commit stands as the confirmation; the tag should go. |
| 3 D5 | CLOSED. It is now declaration (i), the head's, and the text says W-043 does not answer D5. |
| 4 prompt versions | CLOSED. KIND, DEPARTURE and HEIGHT are locked, starscream reviews every version before its calls, no model is switched after a gate failure without Will's word, and the reason for Haiku is stated. |
| 5 gate inputs | CLOSED. The 12 anchors are named (5 + 3 + 4). The four reference hash files are named. The unfrozen v3.6 set is declared as the head's choice. `gate_items.jsonl` is committed before step 1b. |
| 6 survivors | CLOSED in the text. `verdict.py` reads the run log first, and a test with a cap stop and 19 of 20 steps complete is required before step 1b. That test is #92's to show. |
| 7 blinding | CLOSED. The check runs on the eligible set before any draw, at most one fix is committed before any draw, a second failure stops, and quote share is taken on the fetched text as reader protocol §5.3 takes it. The one-fix rule is stricter than my three-with-redraw, and I accept it. |
| 8 55-step stop | CLOSED in §4.1. §6 step 0b still reads "fewer than 55 distinct steps" without "available"; §4.1 governs, but the line should match. |
| 9 gate key | CLOSED (`gate_key.jsonl` joined at 1b; `key.jsonl` holds essay paragraphs only). |
| 10 (a) wording | CLOSED (§2.5 (a), §9 and the predictions errata). |
| 11 predictions | CLOSED. P1.x are unscorable, and the P1b.2 reason is corrected with its range unchanged. The new reason, that failures repeat across versions now that HEIGHT is locked too, fits the range. |
| 12 cost sentence | CLOSED (the assumptions are stated, and the plain version uses no labels). |
| 13 wording | CLOSED (header, in-force scope, and the slot joined by one space). |

**Residual items (fix before the in-force commit; R1 also before Will's answer is acted on):**

- **R1 (MEDIUM): the question to Will in (g′) misstates his earlier word, twice.** (i) "When you agreed to
  this way of running it" is wrong. Will never chose the subscription route. Item 37 quoted him dollar
  costs ("about fifty cents or ten dollars depending on the reader, caps two or fifteen"), and §2.5 (g)
  records the route as the head's choice. (ii) (g′) says pay-per-use "W-043 does not authorise", and
  option (2) says it "would cost money you would have to approve". But W-043's binding text authorises the
  check "on the conditions put: … money caps of two or fifteen dollars by reader at unchecked prices", and
  §2.5 (h) itself says those caps govern the pay-per-use routes. What W-043 does not give is an Anthropic
  developer key: that is an account set-up, Will's to do, with the prices checked first. Required: reword
  both points. If the question already sent used them, re-put the corrected question before taking his
  answer as the go-ahead.
- **R2 (LOW-MEDIUM): one sentence still permits a reader call before Will's word.** The §6 preamble still
  says "Steps 0b, 0c and 1 … may run … before this file is committed in force", and step 1 is reader calls.
  That contradicts (g′)'s "no reader call of any kind (… or further trial)". The risk is live. #92 made a
  ninth route call, E3 (explore_calls.jsonl, 13:03:40Z, the raw-request-body test), after its RESULTS
  counted 8. That was before v1.7, so it breaks nothing, but it shows the preamble will be used. Required:
  "step 1 is done; no further reader call until Will answers (g′)".
- **R3 (LOW): the call count is 9, not 8.** The 9 are run 1 V1, V1-V3, T1, T2, and E1-E3. So 1,291 remain,
  not 1,292. The cap for steps 1b-3 is still min(1,276, 1,291) = 1,276, so nothing else changes. Fix §2.5 (h),
  §5.2, §6 0d and §7, and #92's RESULTS.

**May PROTOCOL.md be committed IN FORCE for the direction check once Will answers (g′)?** Yes, if three
conditions hold. First, R2 and R3 are fixed, which is wording only. Second, Will's answer is to a question
worded as R1 requires. Third, he chooses (1). If he chooses (2), the protocol is reissued for the paid route,
as (g′) says. Nothing else in v1.7 needs another review before the in-force commit. These stay #92's to
show before step 1b: the `verdict.py` INCOMPLETE test, `gate_items.jsonl` committed, the per-call
request-equality means, and each prompt version's review.

*Not rechecked:* #92's step-0 outputs, which now exist untracked (paragraphs, keys, blinding check,
`gate_items.jsonl`, `step0_report.txt`), and whether they follow the v1.7 order. Those are #92's review.
