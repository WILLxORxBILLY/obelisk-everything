# Review: the direction-check run, gate, reads and verdict (tracker #92)

```text
tracker: #92   owner: ratchet (run); quintus-prime (protocol)   reviewer: starscream (not an owner)
reviewed: commit 6dd16d6 (the latest commit touching records/runs/20261028-direction-check-run/), with ed149b8
  (step 0), 9be2c3e (gate), aa73c72 (format gate) and the protocol at 9e48f72 + Amendment v2.0 at bcc0423/549f3ea
verdict: PASS WITH CHANGES (9 findings; none changes the verdict's computation, findings 1-2 change what the report
  and the plain words must say before Will decides on it)
reader calls made by the reviewer: none. Probes ran on the committed logs only (scratchpad rev92/, listed at the end).
```

## What I reproduced

- **The verdict, recomputed with my own code** (`p2_recount.py`; it does not import stepclass88 or verdict.py; it
  builds stands from `key.jsonl` alone, paragraph words from `paragraphs.jsonl` and reads from `reads_log.jsonl`;
  rule B as §5.3 writes it: se = sd of paragraph means / √q, t = max(1.96·√(se₁²+se₂²), step/min q), dedupe by
  writer and look keys, AGAINST if V/M ≥ 0.5 and P(X ≥ V; W, 0.10) ≤ 0.01):
  - Governing (rule B, reading A): **AGAINST, W 60, M 19, C 6, V 13, 1 not available.** Same as the report.
  - Defenders AGAINST (43/19/6/13). Opponents NO COUNT (17/0). Without Hamilton NO COUNT (27/2/0/2). 17 of the
    19 moved steps are Hamilton's and 2 are Madison's. Both bits fail.
  - The lines beside: rule B, reading B AGAINST (56/19/6/13); rule B, reading C UNDECIDED (41/14/5/9); rule A,
    pooled, reading A AGAINST (61/42/21/21); rule A B UNDECIDED (57/39/20/19); rule A C UNDECIDED (41/27/15/12).
    All agree with the report. (I did not recount the keyword subset.)
  - Wobble: height sd 0.061 (upper bound 0.066), departure 0.358 (0.390). Five identical reads in 8% for height,
    58% for departure, 6% for both. Spearman over the moved steps: height +0.335, departure −0.268.
  - **The exact binomial:** P(X ≥ 13; 60, 0.10) = **0.00568**, P(X ≥ 12) = 0.0146. So 13 is the smallest count
    that clears the bar at W = 60.
- **verdict.py rerun** on a `git archive` of 6dd16d6 in the scratchpad. Its output is **byte-identical** to the
  committed `verdict_report.txt`.
- **Provenance.**
  - Every read carries the item, the model and the hashes. There are 872 records, one per planned item, with no
    duplicate and nothing missing; 250 are jitter reads and 622 single reads.
  - Every round of the jitter reads started before the next round, and every jitter read before the first single
    read. Start-time order is the plan order, give or take two places, which 4-way concurrency explains. At most
    4 calls were in flight.
  - On all 872 calls: `attempt` is 1, `retry` false, `final` "read", `conditions_ok` true, one request body,
    no reason recorded, `claude-haiku-5-5` in both init and result, Claude Code 2.1.311, `apiKeySource` none and
    the date line 2026-10-28.
  - `user_text_sha256` equals the sha256 of `blinded.jsonl`'s shown text for all 872 calls. `system_prompt_sha256`
    equals the frozen prompt, which I re-extracted from the reader protocol (sha d5fcfad3…; it equals
    gate_result's prompt_sha256), with the essay's provision units joined by one space, again for all 872.
  - Every `raw_reply` parses to the logged `parsed`, and every score is in range. All 912 request-body hashes
    (gate and reads) are distinct.
  - Gate: 40 calls, all read on the first attempt, all checked. The first call ended at 14:40:10.781Z and the
    second started at 14:40:10.784Z. The gate ended before the reads began.
  - The 9 earlier calls are 5 verification calls, 1 call in the stopped first run and 3 exploration calls. With
    the gate and the reads that makes 921 in all.
  - The commits came before their steps: ed149b8 (14:39:36Z), then the gate (14:40:08Z), then 9be2c3e (14:42:13Z),
    then the reads (14:42:57Z to 15:02:49Z), then the verdict (15:03:10Z), then 6dd16d6 (15:04:55Z).
  - `reads.py`, `runloop.py` and `reader_call.py` never open `key.jsonl` or `stands.json`. `stops.jsonl` does not
    exist.
- **The request check's logic** (`request_check.check_body`) reads correctly:
  - The normalised preamble must equal the template. That covers top-level keys, model, output_config, tools,
    the number of system blocks, the billing block under a strict pattern, the SDK sentence, the message shape
    with its part counts, the e-mail-masked user reminder and the cwd- and date-masked environment block.
  - System block 3 must equal the prompt passed, and the user text must equal the text passed.
  - The bodies themselves were deleted (they hold the e-mail), so I could only verify the logged outcome and
    hashes, not re-run the check on a body. The values left unchecked are disclosed in RESULTS §3.
- **The cap draw re-derived** (`p5_draws.py`) from `paragraphs.jsonl` by §4.1's rule gives 672 chosen paragraphs,
  identical to `draws.jsonl`. Six essays were capped: Federalist 10, 62, 63, 70 and 84, and Brutus I.
- **Tests:** in a non-git scratch copy, `test_runner.py` and `test_format_gate.py` give 70 passed, 1 skipped and
  2 failed. Both failures are the git-history guard tests (they need commits 8b2584c and 3378cfa in HEAD's history,
  which a `git archive` copy lacks). Not rerun in the worktree.

## Findings, by severity

**1. (major) §15's plain words for Will omit what AGAINST means under the protocol, and most of what this run
cannot show.**
- What Will was told before he authorised the spend (W-043 scope): "if not, the route is dead". The protocol §10
  says: "AGAINST closes the real-motion route for stands defined by the editors' clause links, looked at essay by
  essay, as this reader places them; a narrower subject or another reader could be counted again". §6 adds that it
  blocks the single-writer route.
- None of this is in the paragraph for Will. That paragraph also does not say that:
  - this was one reader, a small cheap model, and no second reader was run;
  - it was one collection, and in practice one writer;
  - before the run, "the other way" was given about even odds and was expected to come most likely from essays
    differing one from the next or from the reader (predictions91 P4.1, about 35-55%, and its reasons);
  - punctuation still tells the two sides apart a little. It was tested before the reads and found not to move
    along the runs on three axes; other axes were not tested.
- The words to add, in substance, are below. Then add the limits just listed, and finding 2's two points.
  > By the rule we fixed in advance, this result closes the route of reading a writer's own movement from these
  > essays, for subjects drawn from the editors' links and as this one reader placed them; a narrower subject or
  > a second reader could still be counted.
- The days-to-time convention needs no sentence, since no mapping was applied.
- Minor wording: "a lone early essay that sits far ahead of the rest" reads as a position. Say "written long
  before the rest".

**2. (major) The bar is cleared by dependent steps and by the smallest possible margin. What AGAINST shows here is
narrower than "the essays moved the other way".**
- *The steps share looks.* The binomial treats the 60 windows as independent. But Federalist 69 is the earlier look
  of 4 of the 13 against steps (69→70, 69→73, 69→74, 69→75, on four different clauses). Federalist 21, 31, 32 and
  57 each enter 2. Dropping Federalist 69 alone gives UNDECIDED (M 13, V 9).
- *Leave-one-out.* Dropping any one of 11 of the 70 essays gives UNDECIDED (`p3_sensitivity.out`). So does
  dropping any one of 15 of the 672 paragraphs.
- *The margins.* One against step fewer gives p = 0.0146, UNDECIDED. Two of the 13 against steps clear their band
  by under 2%. The verdict holds at z = 1.95 and 1.96 and turns UNDECIDED from z = 1.97.
- *What does not move it.* Dropping the step floor (still AGAINST), reading B (AGAINST), and rule A at the upper
  bound or at the point estimate of the pooled variance (AGAINST). Reading C gives UNDECIDED, as reported.
- *No defensible frozen reading falls below the bar.* The fragility comes from the statistic, not from a
  choice the owner made.
- *Direction.* 13 against out of 19 moved is not clearly different from a coin toss: P(≥13 of 19 | ½) = 0.084.
  Both bits fail. The pattern therefore reads as essays shifting both ways more often than a rule allowing about
  one wrong-way step in ten permits. It is not a steady reverse drift.
- *What the report must carry.* RESULTS beside the verdict, and the plain words, should carry these facts (the
  shared looks, the leave-one-out figures, the coin-toss comparison). The p-value must not be presented as
  "unlikely under the rule" without the independence caveat. This is a property of the frozen statistic, so the
  verdict stands as computed.

**3. (medium) RESULTS.md is stale above §11 and now contradicts the result.**
- The header still says "status: PHASE 1 BUILT; STEP 0 STOPPED AT THE BLINDING CHECK … calls: 9 … No gate or
  essay call", "the preparations of §11 are uncommitted" and "nothing committed by the owner".
- §5 is headed "Steps 1b-4, built, not run". §9 says "No gate call, no essay call" and "The draws are not
  frozen".
- `verdict.py`'s docstring says "NOT RUN (no reads exist)".
- The status block needs updating: the final verdict, and the calls at 921 with 379 left. §1-§10 should be marked
  as the phase-1 record superseded by §12-§15.

**4. (medium-low) The frozen draw files are labelled as mock, and §13 says they are not.**
- `draws.jsonl`, `key.jsonl`, `gate_key.jsonl`, `blinded.jsonl`, `stands.json` and the three plan and projection
  files all carry, as committed at ed149b8, the banner `"NOT_FROZEN": "mock draws after a failed blinding check;
  for mock-reader tests only"`. They are byte-identical to `mock/`. The cause is in `step0.py`: the banner is keyed
  to the side check's `passed`, which is still false under Amendment v2.0's resumption.
- §13's "identical to the earlier mock/ draws, apart from the NOT_FROZEN banner lines" is therefore false.
- No evidence was selected by this. The draws are seeded, and I reproduced the cap draw. Do not rewrite the hashed
  files; correct §13 and state that the banner is a mislabel.

**5. (low) Why the opponents never move is not stated (brief item 5).**
- Under rule B the opponents' looks are the same size as the defenders' (median q 10 on both sides). Their height
  spread within a look is about the same (median sd 0.109 against 0.103). Their departure spread is about 2.7
  times larger (0.85 against 0.32 steps), so their bands are wider. Their largest step reaches 0.91 of its band.
- Under the re-read-wobble-only rule the same side moves in 13 steps (UNDECIDED, 7/6).
- So their NO COUNT is the power cost of W-042 biting where paragraphs differ most. It is not evidence that they
  are still. One sentence in RESULTS should say so. (Spreads only; no look place or step size printed.)

**6. (low) Step 0c's code hashes are not recorded, and verdict.py changed after step 0.**
- §6 0c asks for the sha256 of `verdict.py`, `gate.py`, `reads.py` and `reader_call.py`. `step0_report.txt` lists
  only stepclass88 and signtest85. Git blobs serve as the record: those four files are unchanged from ed149b8 to
  9be2c3e.
- The change to `verdict.py` made during the reads (09:43:44 local, 14:43:44Z; the reads ran 14:42:57Z to
  15:02:49Z; the verdict ran 15:03:10Z) is as disclosed. The diff only adds the A2.1 sentence and the A2.4 lines,
  plus a flag that can only qualify a WITH. It cannot change a count or a class name, and the byte-identical rerun
  confirms the output.
- It could not have used a score: no key was joined until 15:03. Still, it was code changed after freezing, during
  the measurement. RESULTS should list the post-freeze hash beside the frozen one.

**7. (low; adversarial probe) verdict.py silently averages an unplanned extra read.**
- I appended a second "read" record with extreme scores for a single-read paragraph (x0171) to a scratch copy.
  `verdict.py` accepted it, averaged it in, and printed a verdict with no warning.
- The real log has no such record: 872 unique items, equal to the plan. But a resume or duplicate dispatch would
  pass unseen. A one-line refusal (reads per item must equal the plan) would close this. No effect on this result.

**8. (low) The length correlation is reported correctly, but without its size.**
- +0.34 is over 19 moved steps (p ≈ 0.16). Over all 60 available steps it is +0.02.
- "One hint, which decides nothing" is fair. Adding "over 19 steps, within chance" keeps Will from reading it as
  evidence for the reader-offset cause. Neither way does it bear on the verdict.

**9. (note) P2.3's miss is internal to the predictions. It is not news about the reader, and it does not affect
the bands.**
- With a re-read sd of 0.061 h (0.61 score points, inside P2.1's 0.03-0.08), five identical integer reads happen
  in about 5-7% of paragraphs. 8% was observed. This rests on my rounding-Gaussian model (`p6_wobble_binom.out`).
- P2.3's 25-60% would need an sd of about 0.30-0.35 points, the bottom of P2.1's range. The pair was consistent
  only there.
- Rule B absorbs the wobble through each look's paragraph spread (re-read variance is about a third of the typical
  within-look height variance). Rule A uses the measured upper bound. Neither band is biased by the miss.
- Related, for the record: `verdict.py`'s Option E drops stepclass88's built-in condition "first gap > 14 days".
  It follows §4's text and gives the protocol's 57 steps. Under the built-in version the line is still AGAINST.
  Beside-only; no effect.

## The brief's other checks

- **(6) the two misleading module lines.** They are correctly flagged. The CAUSES sentence's "paragraph mix under
  the frozen error" applies only to rule A, and "rule A reading … not declared" sits on the rule-B line, which
  needs none. No number depends on either: my recount reproduces every count without the module.
- **(4) Hamilton.** §5.3 and §6 require only that the without-Hamilton line be printed beside, with the cost and
  blinding sentences. F5's qualification applies to a WITH only, and the report carries that line. Diagnostic,
  not a protocol line: Hamilton alone gives AGAINST (33/17/6/11, p = 0.0002). The pooled AGAINST is his series
  diluted by the others' stillness. His moved steps fall in two clusters: the taxing essays (Federalist 12-36,
  4 steps) and the executive essays (7 steps ending in Federalist 69-77, one of them starting at Federalist 21). RESULTS states this fairly. Finding 2 adds the
  Federalist 69 dependence.
- **(10) the format gate's leftover signal.** Diagnostic (`p4_style_overlap.out`, on the format gate's uncapped
  table). Of the 19 moved windows, 6 also moved on the comma rate (3 with, 3 against) and 1 on the sentence-start
  rate. At the comma rate's base rate of about 15 in 60, about 3 of the 13 against steps would be expected. So
  style churn does not concentrate on the against steps. This is worth one clause in the plain words.
- **(11) selection.**
  - The order, caps and draws were frozen and reproduced.
  - No retry, no missing read, no stop and no provider error occurred. The gate used one prompt version and no
    model switch.
  - The format gate's two reruns (an identity STOP on a typo'd pin, and a crash) both came before any verdict
    printed, as A2.4 allows. All three runs are logged.
  - Nothing that could have selected evidence was exercised.

## Not checked

- The keyword-subset line (NO COUNT, W 25).
- The jitter draw and the opaque-id shuffle.
- Blinding, condition 3 and the side-check AUCs.
- The format gate's own computation.
- The G0 and stance scoring of the gate.
- The request bodies themselves (deleted by design).
- The preamble template's contents against E3.
- The two git-guard tests in the worktree.
- Whether the reader recognises essays or infers dates (§5.4, not authorised).
- The uncapped paragraphs of the six capped essays (no reads exist).
- `python -m pytest package/tests` (nothing in `package/` changed).

Probes (scratchpad, not committed; their outputs contain step sizes and coordinate splits that §5.3 keeps
unprinted, so do not copy them into the record): `rev92/p1_provenance.py`, `p2_recount.py` (+ `.out`,
`p2_steps.json`), `p3_sensitivity.py` (+ `.out`), `p4_style_overlap.py` (+ `.out`), `p5_draws.py` (+ `.out`),
`p6_wobble_binom.py` (+ `.out`), `runs/` (the `git archive` copy used for the verdict rerun, the adversarial
probe and the tests).

tracker #92

## Recheck (commit 9655f70; tracker #92)

Checked against `git diff 6dd16d6 9655f70` (RESULTS.md, verdict.py, verdict_report.txt, verdict-stdout.txt,
test_runner.py). No reader call was made.

**Rerun.**
- I reran `verdict.py` from a `git archive` of 9655f70 on the real log. The output is byte-identical to the
  committed `verdict_report.txt`.
- Against 6dd16d6, the diff removes or changes 0 lines and adds 9: the two `[note]` lines, the `[F8]` line and the
  six-line `[F2]` block. So every verdict line is byte-identical.
- Tests in the scratch copy: 72 passed, 1 skipped, and the same 2 git-history guard tests failing that fail in any
  non-git copy (45 + 30 = 75 in all).

**Adversarial probes on the new plan check** (`log_check`), run in the scratch copy:
- A duplicate final read: STOP, no verdict.
- An unplanned item: STOP.
- A "missing" record followed by a "read" for the same item: STOP.
- A legitimate retry (attempt 1 with no final outcome, then a read on attempt 2): passes, with the same verdict.

**No step size is printed anywhere in the record.**
- The `[F2]` block gives names and counts only.
- RESULTS gives spreads and band ratios, not places, sizes or the split by coordinate.
- No probe output is committed.

**The findings.**
- **F1 CLOSED.** §15's plain words now say:
  - what AGAINST means by the frozen rule: it closes the route for clause-link subjects, as this one reader
    placed them; it stops the single-writer checks; a narrower subject or a second reader could still be counted;
  - one small reader, with no second reader;
  - mostly one writer;
  - the even odds given beforehand, and the expected sources;
  - the punctuation leftover, and the comma coincidence at the chance level;
  - "written long before the rest".

  Read as the thing Will decides on, it is faithful. It does not soften: AGAINST is stated, and the meaning of
  the frozen rule is stated plainly. It does not inflate: it now says "not a steady drift the other way". It uses
  no label Will did not make up. One optional polish: "Dropping just one of 11 of the 70 essays" reads more
  clearly as "dropping any one of 11 particular essays (of the 70)".
- **F2 CLOSED.** These facts are now beside the verdict in both `verdict_report.txt` and RESULTS, and in the plain
  words: the shared looks (Federalist 69 in 4 of 13), the leave-one-out counts (11 of 70 essays, 15 of 672
  paragraphs), the margin at 13 against 12 (0.0057 against 0.0146), the 1.97 multiplier, the coin-toss p of
  0.084, the independence caveat on the p-value, and what does not move it. The figures match my code.
- **F3 CLOSED.** The header, §5, §9 and the docstring are updated or marked superseded. One residual: the header
  still says the errata are "uncommitted on top of 50f4a9c", but they are now committed at 9655f70.
- **F4 CLOSED.** §13 is corrected, the banner is named as a mislabel, and the hashed files are left untouched.
- **F5 CLOSED.** The reason the opponents never move is stated, from spreads only.
- **F6 CLOSED.** There is a table of the run scripts' hashes, frozen against verdict-time against now. Only
  `verdict.py` changed, and both of its changes are described as text-only. The rerun confirms that.
- **F7 CLOSED.** `log_check` runs before the module is loaded or the key joined, and there are two tests; the
  probes are above.
- **F8 CLOSED.** The figures over the 19 moved steps (p about 0.16) and over all 60 steps (+0.02) are printed and
  in the plain words.
- **F9 CLOSED.** The note on the prediction miss and the note on Option E are both recorded.

**Remains (minor, not blocking; my probes, not the owner's work).** The committed `review-probe-*.py` scripts are
my scratch probes renamed.
- `review-probe-p2_recount.py` writes `p2_steps.json` next to itself, and that file holds step sizes. Run in place,
  it would write them into the run folder.
- `review-probe-p3_sensitivity.py` and `review-probe-p4_style_overlap.py` still import or read under the old names
  (`p2_recount`, `p2_steps.json`).
- Either add a one-line note that they are to be run from a copy outside the record, or leave them uncommitted.

Recheck verdict: **PASS.** All nine findings are closed; two trivial residuals remain (the header's
"uncommitted" line and the probe-script note).

tracker #92
