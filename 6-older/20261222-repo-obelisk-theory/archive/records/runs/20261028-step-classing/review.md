# Review: the step-classing code for the first real check (tracker #88)

```text
tracker: #88   owner: ratchet   reviewer: starscream
reviewed: commit a7ac011 (the last commit touching records/runs/20261028-step-classing/); worktree
  obelisk-head-2-a53011; stepclass88.py sha256 163eb561...04af4 (matches the dry run's printout)
kind: desk only. No reader, model, web or Founding Reader call. Nothing committed; no tracker write.
probes (scratchpad, not committed), in /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-
  worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev88/: adv88.py, adv88b.py,
  adv88c.py (+ .out), probe-hash-check.txt, repro-rev.txt, dryrun-rev.txt, pytest.txt
```

**Verdict: PASS WITH CHANGES (6 findings, plus 2 errata for #85).** The arithmetic matches its sources line
by line, the gate matches the reader protocol, the reproduction and the dry run rerun exactly, and nothing
claims a real verdict. The findings are one reading of the frozen rule that the code picks instead of
stopping on (F1), two kinds of bad input it does not catch (F2, F3), one claim worded wider than its evidence
(F4), and wording and validation gaps (F5, F6). None of them blocks: the code reads nothing until #85 is in
force. All six should be closed before step 0 relies on the code.

## What I reran

- **pytest** (venv, Python 3.14): `37 passed in 58.36s`, exit 0. pytest is not installed for
  `/usr/bin/python3` 3.9, so the tests ran on 3.14 only. The module itself ran on 3.9.6 through repro88.py,
  dryrun88.py and my probes.
- **repro88.py** (`/usr/bin/python3 -I`, 3.9.6, run on a copy so the committed JSON was not overwritten):
  **reproduced 45 of 45**. The signtest85 and signtest85b lines are identical to the committed output; my
  results dict equals the committed `repro88-results.json`. The probe lines differ from both of the owner's
  runs by amounts within Monte Carlo error, as expected (next item).
- **The probe .out mismatch.** I ran `review-probe-probe_ownse.py` at 40 tables four times.
  PYTHONHASHSEED=0 twice gave identical lines (mix 0.15 jit: AGAINST 77.5% both times); seed 1 gave 75.0% and
  a random seed gave 72.5%. The cause is that `links` holds sets of clause-id strings, `for u in us` iterates
  them in hash order, and that order fixes the insertion order of `stx` and `stands`, which fixes which
  random numbers go to which stand. **The owner's explanation is confirmed.** The recorded .out is
  reproducible only within Monte Carlo error unless the original hash seed is known (it is not recorded).
- **dryrun88.py** (3.9.6): identical to `dryrun88-output.txt` except the JSON timestamp. Its counts match
  #85's `runs85-output.txt`: 33 stands from 40; 61 distinct steps under A (43 defender, 18 opponent), 58
  under B, 41 under C; 6 single-writer stands at four looks under B and 1 at six; 845 paragraphs; and 1,109 =
  64 + 845 + 200 as in §7. Every line is prefixed SYNTHETIC.

## Checks against the sources (no finding unless noted)

1. **Place and error.** The place, rule A's se² = Σ var_p/(r_p·q²) with pooled read-once paragraphs, the
   pooled variance SS/Σ(r−1) with df = 4J = 200, the upper bound df·s²/χ²₀.₀₅(df) (χ²₀.₀₅(200) = 168.279,
   correct), rule B's sd(paragraph means)/√q, t = max(1.96√(se₁²+se₂²), step/min(q₁,q₂)), and the strict
   inequalities all match A.1 lines 550-563, DRAFT §5.2-§5.3 and §11. The per-paragraph variance is F1.
2. **Verdict and wording.** NO COUNT at M < 8; AGAINST at V/M ≥ 0.5 with the binomial of V out of W, which
   needs V ≥ 13 of 61 (P = 0.0066; V = 12 gives 0.0166); WITH at C/M ≥ 0.75 with p ≤ 0.05, whose minima I
   recomputed as 7/8, 9/10, 15/20, 23/30 and 46/61, as the draft states; the bits; and "as this reader placed
   them" with the reader named on every verdict. All match §5.3. The qualified-WITH cases (height only;
   beside a side's AGAINST; UNDECIDED without Hamilton) are all classed qualified. My probe adv88c covers
   the third, which the tests do not: a pooled WITH of 47 of 50 with no side AGAINST, UNDECIDED without
   Hamilton, comes out qualified. See F5 for its wording.
3. **Gate.** The 12 anchors and their topics, the ranges under both options, the five stance probes, 4 of 5,
   at most three versions, the 18 ordering pairs (7 + 11) and the 6-of-7 direction anchors all match RP §5.3
   and probes.jsonl. I counted 28 departure probes (36 rows, less the header, 6 LG probes and 1 G0 anchor
   row). Ordering and direction anchors are reported only, as DRAFT step 1b says. A missing anchor fails G0.
   The D7 option is required. The 0.977 (95% per probe, 4 of 5) is correct. The §10 constraint (no prompt
   change touching DEPARTURE or KIND) cannot be checked in code, which is reasonable. See F6.
4. **The four named gaps.** (1) Rule B below two paragraphs is a real gap: line 275 names "the q < 2
   fallback" and nothing states it. The code raises unless a fallback is declared. (2) A look with no
   paragraph is real: no source says what happens. The code raises `EmptyLook` and step 0 stops.
   (3) The per-paragraph variance is real but answerable (F1); here the code chooses instead of stopping.
   (4) The draws are real: "alternating defender and opponent essays" and "chosen by random.Random(1787)" do
   not fix an algorithm. They are not implemented, and the dry run's `random.Random(1788).sample` is a
   labelled stand-in. A fifth point, W = complete steps once 90% are complete, follows from the draft's "a
   look counts only if every chosen paragraph has its reads" and is acceptable.
5. **RESULTS.md** agrees with what I observed, except F4 and the small wording point in F1. It claims no
   real verdict. "Nothing here needs Will's decision" holds, subject to the head's call on F1.

## Findings (ranked)

**F1 (medium). Rule A for a paragraph read several times: the code picks a reading where its docstring
promises to stop.**
*Reading.* A.1 item 2 most plainly means each paragraph's own read variance. Its sentence "for a paragraph
read once, use the pooled read variance" is needed only if the default is per paragraph, so the owner's
literal reading is the right reading of the text. The pooled-for-every-paragraph reading fits better the
draft's stated reason for the upper bound ("so that an underestimated jitter cannot manufacture moves",
§5.2), and the draft is silent on the 50 jitter paragraphs themselves.
*What each does on whole-number scores* (departure in whole steps, height in tenths):
- *Own variance.* Five reads of a paragraph give a 4-df variance that is exactly zero whenever all five
  agree, which is likely for a stable reader. The estimate is noisy and never upper-bounded.
- *Pooled.* Every five-read paragraph contributes UB/5, consistent with the once-read paragraphs.
*Impact* (adv88.py):
- In a look of 11 with one jitter paragraph, se_d is 0.1567 (own) against 0.1583 (pooled), which is
  negligible on the real design.
- In a look of three jitter paragraphs with identical reads, se_d is 0 against 0.141, so the floor (1/3
  step) alone sets t.
*Needed:*
- Make the reading a required, declared argument, as `q1_fallback` is.
- Have #85's owner state it in the draft before step 0. The head decides whether it is a meaning question
  for Will.
- A small fix to RESULTS §4.3: five-read paragraphs contribute less than once-read ones under both readings
  (they divide by 5). The difference between the readings is the zeros and the missing upper bound.

**F2 (medium-low). A paragraph with no read raises an error instead of making its step incomplete.**
`Paragraph('a2', [], planned_reads=1)` in a look makes `direction_check` raise `DataError: paragraph a2 has
no reads`. Only a jitter paragraph that has some reads but fewer than planned reaches the completeness rule
(3 of 5 reads gives INCOMPLETE, correctly). The likeliest incomplete case, a failed or unparseable single
call, therefore never reaches the 90% rule. `jitter_complete` is also a flag the caller passes in, not
something computed from the jitter paragraphs. *Needed:* classify a step with a zero-read paragraph as
incomplete without computing its place, and compute jitter completeness from the sample. Alternatively,
state that the reader layer never hands over a zero-read paragraph.

**F3 (low-medium). Duplicate paragraphs are accepted and shrink both the error and the floor.**
A deliberately bad input passes. One `Paragraph` listed four times in one essay gives q = 4. A one-step
change in that single paragraph is then classed "outward", which A.1 (F4 there) says must never count. The
same text under two doc ids on one date also gives a look with paragraph id `a` twice. The data shape
refuses a doc id listed twice in a stand, but not a repeated paragraph id within a look, an essay or a
stand. *Needed:* refuse repeated paragraph ids, with a test.

**F4 (low). "45 reproduced under both rules" is wider than what 22 of them test.**
The 11 fixed signtest85 tables, T8's two per-side checks and the nine generators' sub-samples are rebuilt
from signs as moves of ±1.0 (ten height steps) with a variance of 1e-6. No error rule could class them
differently, so these 22 test the verdict, the bits and the per-side layer, not rule A or rule B. The error
rules are exercised by signtest85b (6, exact) and the probes (16). For the probes, the stringent check is
the exact in-process match with the probes' own sim()/run() at 40 tables. The match against the .out uses
a tolerance of 4.5 sd of a difference, which admits about 15 points at p ≈ 0.35 and would not catch a
moderate bias. *Needed:* say this in RESULTS §5, in one sentence each.

**F5 (low). Two wording gaps in the verdict printout.**
- A WITH that fails both bits prints "with our rule on height only; departure not shown to fall; with our
  rule on departure only; height not shown to fall", which contradicts itself (adv88b: M = 8, C = 7).
  Something like "neither measure shown to fall on its own" is needed.
- The report prints "qualified WITH: reported only" without saying which qualification applies (a side's
  AGAINST, UNDECIDED or worse without Hamilton, a failed bit). #85's F5 requires the qualification "in
  plain words".

**F6 (low). The gate does not check that scores lie on the scale, and passes without the 28 probes.**
- `g0_check` passes a Confederation anchor scored 99 and Amend. X scored 0.5 (adv88.py).
- `reader_gate` passes when only the five stance probes are scored. Missing departure probes are listed,
  as reported only, and only if `probes` is passed in. DRAFT step 1b plans 28 calls, and the call count
  depends on how many scores were supplied.
*Needed:*
- Refuse non-integer and out-of-scale departure scores, using the reader protocol's scale.
- Either require all 28 departure probes to be scored before the gate returns, or state that the gate's
  verdict needs only the five.

## Errata for #85 (record only; #85's files not edited)

- **E1 (confirmed).** PROTOCOL-DRAFT.md line 292, §6 step 4: "with B, C, the keyword subset and A.1's
  literal se beside" predates [F2]. Since F2, A.1's literal (jitter-only) error governs (§5.3, §11's last
  line), and what is printed beside is §11's own standard error. It should read "... and the §11 own-error
  se beside".
- **E2.** Line 275 (step 0 [F10]) lists "the q < 2 fallback" among what step 0 writes. That item dates from
  when the own error governed. It now applies only to the §11 rule printed beside, and no fallback is
  stated anywhere (gap 1 above). The draft should either state one or say that rule B is not printed for a
  look with q < 2.

## What I did not check

- pytest under Python 3.9 (no pytest there). The tests ran on 3.14; the module ran on 3.9.
- Recovering the probe reviewer's hash seed to match the .out digit for digit.
- Every line of `step0_report` against every clause of §6 step 0. I checked the item list, the budget
  arithmetic and that missing items stop.
- The look readings B and C beyond the owner's tests on Appendix B and the dry-run totals.
- The dry run's synthetic generator beyond its labelling and its counts.
- Spearman beyond the owner's tie tests.
- The reader protocol's §5.1 notation, and the departure scale's upper end (F6 asks the owner to take it
  from the protocol).
- Anything in package/ (untouched) and `python -m pytest package/tests` (not run).

tracker #88

## Recheck (tracker #88)

```text
rechecked: commit 53d3b55 (the last commit touching this folder; F1-F6 at 1f884d5, E2 coded at 53d3b55),
  against #85's PROTOCOL-DRAFT.md at c718267 (E1-E3)
probes: /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev88/adv88r.py (+ adv88r.out),
  adv88-recheck-raw.out (the original adv88.py against the new module), pytest2.txt, repro2.txt, dryrun2.txt
```

**Recheck verdict: PASS. F1-F6 CLOSED; E1 and E2 applied in #85's draft; E2's coding accepted.**

**Reruns.**
- pytest (venv, 3.14): **45 passed**.
- repro88.py (3.9.6, on a copy): **45 of 45**. The signtest85 and signtest85b lines are identical to the
  committed `repro88-output.txt`. All 16 probe lines match the probes' own code exactly in the same process,
  and match the .out within Monte Carlo error.
- dryrun88.py (3.9.6): identical to `dryrun88-output.txt` apart from the JSON timestamp. It declares
  `repeat_variance='pooled'`, computes jitter completeness from the sample, and prints the rule-B
  denominators (0 left out on the real look sizes, all q >= 3).
- My original adv88.py run against the new module now stops on every bad input it used to pass. The
  probes that call the changed signatures stop with `NeedsDecision` or a missing-argument error, as
  intended. adv88r.py reruns those cases with the new arguments.

**Each finding against the diff.**
- **F1 CLOSED.** `se_rule_a` takes `repeat_variance` with no default and raises `NeedsDecision` at the
  first paragraph read twice or more. A bad value such as 'Pooled' also stops. Three identical five-read
  paragraphs give se_d 0.0 under 'own' and 0.1407 under 'pooled', as I measured. `step0_report` lists the
  reading as an item and stops without it.
- **F2 CLOSED.** A paragraph with no read, whether planned_reads is 1 or not given, makes its step
  incomplete; the step is not placed, and the paragraph feeds the 90% rule. A one-step stand gives
  INCOMPLETE (0 of 1). Jitter completeness is computed from `jitter_paragraphs` when they state their
  planned reads. A sample with 4 of 5 reads gives INCOMPLETE even when the caller passes True. With
  neither the sample nor the flag, the check stops. The printout says which source was used.
- **F3 CLOSED.** A repeated paragraph id stops in an essay, a look and a stand: four copies in one essay,
  the same id under two doc ids on one date, and the same id on two dates. The same id in stands of two
  different writers is still accepted. That is harmless, since it cannot inflate any look's q.
- **F4 CLOSED.** RESULTS §5, "What the 45 test", says the 22 signtest85 reproductions test the verdict,
  flags and per-side layer and not the error rules. It says the strict check for the probes is the exact
  in-process match and that the .out tolerance is loose (about 15 points). That is what I asked for.
- **F5 CLOSED.** A WITH failing both bits reads "neither measure shown to fall on its own ..." as one
  sentence. A qualified WITH lists each qualification in plain words in the verdict and in the printout:
  "the opponents' own steps, counted alone, went the other way (their verdict is AGAINST)" and "without
  publius (alexander hamilton) the verdict is UNDECIDED, not WITH".
- **F6 CLOSED.**
  - Departure scores must be whole numbers from 0 to 4 and LG scores from -3 to +3. The owner cites RP §6.1
    "DEPARTURE (0–4)", which I did not reopen. 99, 5, 0.5, 3.0 and True all stop; 4 is accepted.
  - `reader_gate` now needs `probes` and checks that probes.jsonl lists exactly 28 departure probes. It
    refuses ids that are not departure probes and fails when any of the 28 is unscored (23 missing are named).
  - With all 28 scored it passes, at 40 calls; with three G0 versions it is 64.

**E2's coding, against §5.3 [E2] at c718267.** The draft says the §11 error "is not computed and the
reading printed beside says 'not available' for every window that look enters; the governing A.1 error is
unaffected". The code matches this:
- rule B marks such steps not available and leaves them out of W, M, C and V, pooled, per side, per stand
  and without Hamilton;
- it prints how many it left out beside each reading;
- rule A is unchanged. My probe: 3 of 10 steps with a one-paragraph look gives WITH at W = 10 under rule A
  and W = 7 with 3 left out under rule B.

The draft does not say whether such steps count as complete for the 90% rule. **The owner's call (complete)
is right.** Completeness is about missing reads, and these steps have all their reads. The 90% rule is
there so that the timing of a stop cannot choose which steps survive. Whether a look has fewer than two
paragraphs is fixed at step 0, before any read, so leaving these steps out cannot select survivors. My
probe with 3 not-available steps and 1 incomplete step gives 9 of 10 complete, verdict counted on 6, which
is consistent. A look with no paragraph still stops under either rule.

**One observation for the head (not a #88 finding; no change to #88).** #85's E3 at c718267 labels the
pooled reading "a clarification of A.1's reading". In my first review (F1) I read A.1's plain wording as
each paragraph's own variance. E3 is therefore a reasoned choice between two readings rather than a
correction of wording. #85's own review drew the same line (its F2). Its effect on the real design is small
(about 1% on a look's error). The head should record it as a reading chosen by the protocol's owner and
decide, as RESULTS §8 already says, whether it goes to Will with the question on the frozen error.

**Not rechecked:** pytest under 3.9 (still no pytest there); the RESULTS sections that the diff did not
touch; RP §6.1's scale lines themselves (taken from the owner's citation).
