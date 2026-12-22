# Predictions for the second-reader replicate (tracker #94; PROTOCOL.md, Amendment v3.0; the run is tracker #95)

Written by quintus-prime on 2026-10-28, desk only, before any call of the replicate: no capture call, no gate item,
no essay read by the second reader, no Claude CLI call of any kind (not even a version query), against HEAD fb623b2.
records/runs/20261028-second-reader-run/ did not exist when this was started. To be committed by the head with
Amendment v3.0 or before it, before the capture call (A3.9 (a)). If any call of the replicate exists by the time of
that commit, every item is marked "made after the outcome existed" and not scored.

These are the owner's odds, not findings and not properties of either reader. Ranges, not points. **Coin flip**
marks a range that reaches 50% or sits within 40-60%, as in predictions91.md. "70% inside" means the owner expects
the outcome inside the range about seven times in ten. Scoring: by the run's RESULTS.md (#95) and starscream's
review, item by item, held or missed, with no edit to this file after its commit. An item conditional on an event
that does not happen is void, not missed.

Names used: R1 = the first reader (claude-haiku-5-5, #92); R2 = the second (claude-sonnet-5-5). "AGAINST",
"UNDECIDED", "NO COUNT", "WITH" are §5.3's verdicts on the governing line (rule B, reading A).

## What follows from the record or the arithmetic, and is not predicted

- R1's verdict is AGAINST (W 60, M 19, C 6, V 13), committed at 9655f70. Nothing in the replicate changes it.
- So of A3.6 (h)'s rows, "both not AGAINST" cannot occur. The joint outcome is decided by R2's line alone.
- The format gate's PASS carries over (A3.2 (c)): it is a property of the blinded text, which is unchanged.
- Which steps are available depends only on each look's number of chosen paragraphs (q ≥ 2), which is the same for
  both readers; so R2's W is 60 unless reads go missing. At W = 60 the AGAINST bar is V ≥ 13 (P(X ≥ 13; 60, 0.10) =
  0.0057; at 12, 0.0146), with V ≥ M/2.
- Under random signs on two coordinates, "against" (either coordinate rises) is more likely than "with" (neither
  rises) among moved steps: 3 in 4 when both coordinates move, 1 in 2 when one does. Churn alone therefore leans
  AGAINST and can never give WITH (Amendment v2.0 A2.2 makes the same point for style).
- With R1's class shares (41 still, 6 with, 13 against of 60), two readers that were independent but had the same
  shares would agree on about 52% of steps by chance alone ((41² + 6² + 13²)/60²). Raw agreement is read only against
  that figure and κ.
- The pooled correlation of essay placements on departure is carried largely by the sides' difference (the
  opponents depart more), so it will be high whatever the readers do within a side.

## S0. The capture call and the version

| # | prediction | odds or range | basis |
|---|---|---|---|
| S0.1 | Claude Code is still 2.1.311 at the capture call (no version stop) | 75-92% | the runner finds `claude` on the PATH and the CLI updates itself; R1 ran on 2.1.311 a few hours earlier |
| S0.2 | the CLI accepts `claude-sonnet-5-5` and every init and result condition holds | 92-98% | the same command line as R1's with one flag changed; the id is the head's reading of the model's name |
| S0.3 | exactly one request body, masked cleanly, template written | 92-98% | the same masking as Haiku's |
| S0.4 | the line-level diff shows only the allowed differences (the request's model, the environment block's model line) | 70-88% | the harness builds the preamble the same way for any model |
| S0.5 | the diff also shows a request-parameter difference only (a key such as `thinking` present for one model and not the other) | 8-22% | models can differ in default request options |
| S0.6 | the diff shows a difference in text the model sees beyond the model line (returns to Will) | 2-8% | judgement |
| S0.7 | the capture call's reply parses as a valid score on the synthetic paragraph | 90-97% | R1's verification calls all parsed; the larger model follows "JSON only" at least as well |
| S0.8 | the replicate stops at (b) or (c) for any reason (S0.1-S0.6 combined), whether or not a cure follows | 12-30% | |
| S0.9 | it stops there finally (no cure that A3.1 (c) or (e) allows, so no gate) | 3-10% | most version stops are curable by a recapture if the preamble text is unchanged (A3.1 (c)) |

## S1. The gate for R2

| # | prediction | odds or range | basis |
|---|---|---|---|
| S1.1 | G0 passes on prompt version 1 (all 12 anchors in range) | 55-80%; central 68% | R1 passed with all 12 in range, but four of its scores sat on the edge of their ranges (bor-p02 2 and bor-p07 2 of 0-2; bor-p10 1 of 0-1; aoc-p03 2 of ≥ 2). A different reader moves edge scores either way: a more careful reader of the text should keep Amendment X and the Articles' items in range, but may score the Bill of Rights items above 2 if it reads them as restraints the 1787 text lacks |
| S1.2 | G0 passes within the three versions | 62-85% | versions may not touch KIND, DEPARTURE or HEIGHT, so a failure tends to repeat (predictions91 errata) |
| S1.3 | the stance diagnostic passes (4 of 5) | 80-95% | R1 passed 4 of 5, missing pamin-p032 by one point; a stronger reader is likelier to get it |
| S1.4 | **the gate passes** (G0 and the stance diagnostic) | **60-82%; central 72%** | S1.2 × S1.3, with some correlation |
| S1.5 | the ordering verdict passes (reported only) | 55-85% | R1 passed (AUC 0.89 pooled); the reader protocol guessed 0.28 for a working reader, which R1 beat |
| S1.6 | the direction anchors pass (6 of 7; reported only) | 35-65% (coin flip) | R1 failed 5 of 7 (aoc-p08 and aoc-p19 LG +1 where ≤ −1 was expected); the miss may be in the anchors' expected signs, not the reader |
| S1.7 | if the gate passes, it passes on version 1, so no hold of A3.3 arises | 85-95% given a pass | S1.1 against S1.2 |
| S1.8 | gate calls: 40 if G0 passes on version 1 | as S1.1 | 12 + 28 |

## S2. Before the essays, overall

| # | prediction | odds or range |
|---|---|---|
| S2.1 | the replicate reads no essay (a final stop before step 2: capture, version or diff without a cure, the gate, the time projection) | **22-45% (coin flip); central 32%** |

1 − (1 − S0.9) × S1.4 × (1 − S8.4): about 1 − 0.94 × 0.72 × 0.98. This is a real chance, and it says nothing about
the essays.

## S3. The reads (given the gate passed)

| # | prediction | odds or range | basis |
|---|---|---|---|
| S3.1 | reads missing after the one retry: under 1% of calls | 82-95% | R1 had 0 of 872; the larger model follows the format as well or better |
| S3.2 | the replicate ends INCOMPLETE (a broken condition, a cap, the time cap, an outage, or under 90% of windows complete) | 3-10% | one missing read empties its look (a look counts only if every paragraph has its reads), so a missing rate of 1% could cost several steps; a CLI update mid-run is the other route |
| S3.3 | at least one usage-limit refusal (a provider error state) during the replicate | 20-50% (coin flip); central 33% | its draw on the allowance may be about twenty times R1's per call, if the allowance follows the prices (A3.8); R1's reads moved the five-hour utilization by at most 0.04 |
| S3.4 | pooled re-read sd, height: 0.025-0.07 h | 70% inside | R1 0.061; the larger reader is expected to be steadier |
| S3.5 | pooled re-read sd, departure: 0.12-0.40 steps | 70% inside | R1 0.358 |
| S3.6 | five identical reads, height: 8-35% of the jitter paragraphs; departure 55-88% | 65% inside both | R1 8% and 58%; a steadier reader raises both (the reviewer's rounding model: the share rises steeply as the sd falls below about 0.04) |

## S4. R2's verdict (given the reads ran to the verdict and are complete)

| # | prediction | odds or range |
|---|---|---|
| S4.1 | AGAINST | **25-50% (coin flip); central 35%** |
| S4.2 | UNDECIDED | **40-65% (coin flip); central 53%** |
| S4.3 | NO COUNT (fewer than 8 moved) | 4-14%; central 8% |
| S4.4 | WITH, qualified or not | 1-7%; central 4% |
| S4.5 | unqualified WITH | under 2% |

Reasons. R1's AGAINST sits on the thinnest margin there is: 19 of 60 steps moved, 13 the other way, and 13 is the
smallest count that clears the bar; dropping any one of 11 essays, or one of 15 paragraphs, or widening the band from
1.96 to 1.97, makes it UNDECIDED; 13 of 19 is close to a coin toss (p 0.084), so what crossed the bar is movement in
both directions, mostly Hamilton's, not a steady drift. A second reader keeps the essays and changes the reader's part
of each essay's place and of each essay's paragraph spread, so the steps near their bands move across in both
directions, and the moved count can rise or fall. A toy model (moved count around 15, 17 or 19 with sd 5; the against
share around 0.62 with sd 0.1; the frozen bar at W = 60) gives AGAINST in 20%, 30% and 40% of draws and UNDECIDED in
72%, 66% and 58%. The owner centres R2's moved count a little below R1's 19, because a larger reader is expected to
add less essay-to-essay offset of its own (the cause probe_badreader shows is strongest), which removes moves of
random sign; it is equally possible that it reads the essays' real differences more sharply, which adds them. Hence
AGAINST a coin flip leaning below even, and UNDECIDED the likeliest single verdict. WITH would need three in four
moved steps our way; R1 had 6 of 19.

| # | prediction | odds or range | basis |
|---|---|---|---|
| S4.6 | R2's moved steps M of 60: 10-28; central 17 | 70% inside | above |
| S4.7 | if AGAINST: V/M 0.55-0.75 | 75% | R1 0.68; random signs on two coordinates put it near 0.6-0.75 |
| S4.8 | both bits fail (neither height nor departure shown to fall) | 70-90% | R1 both failed |
| S4.9 | the opponents' side reaches its own M ≥ 8 | 8-25% | R1's opponents moved in 0 of 17 steps: their within-essay departure spread is about 2.7 times the defenders', which widens their bands under W-042's rule whatever the reader |
| S4.10 | without Hamilton: NO COUNT | 60-85% | R1: M 2 of 27 |
| S4.11 | reading B (Option E) gives R2's governing verdict | 80-95% | 56 of 60 steps shared |
| S4.12 | reading C gives UNDECIDED or NO COUNT | 75-92% | R1 UNDECIDED; 41 steps, bar 10 |
| S4.13 | A.1's error (rule A) gives AGAINST for R2 | 55-82% | R1 AGAINST with 42 moved; a steadier reader narrows A.1's bands and moves more steps |
| S4.14 | R2's governing verdict equals R1's (AGAINST) | as S4.1 | |

## S5. The knife-edge facts for R2 (A3.6 (b))

| # | prediction | odds or range | basis |
|---|---|---|---|
| S5.1 | if AGAINST: V within 2 of the bar (13-15) | 60-85% | the bar sits near the middle of the plausible V |
| S5.2 | if AGAINST: at least one essay whose removal alone changes the verdict | 80-95% | R1: 11 |
| S5.3 | if AGAINST: the largest single essay enters 3 or more of the against steps (either end) | 45-70% (coin flip) | R1: Federalist 69 in 4 of 13; the executive essays of March 1788 share looks across clauses |
| S5.4 | if AGAINST: the coin toss among moved steps, P(X ≥ V; M, ½), above 0.05 | 55-80% | R1 0.084 |
| S5.5 | if UNDECIDED: at least one essay whose removal alone makes it AGAINST | 20-45% | the bar is near when M is near 19 |
| S5.6 | the error-band multiplier (the reviewer's recount): R2's verdict changes between 1.95 and 1.97 | 15-35% | R1's did; a fresh reader is unlikely to sit exactly on the edge again |

## S6. The comparison between the readers (A3.6 (c)-(d); given both verdicts exist)

A quick desk simulation of two readers whose standardised step changes correlate at r, with about a third of steps
moved under each (R1's share), gives: at r = 0.3 raw agreement 0.57, chance 0.52, κ 0.11, same class among steps moved
under either 0.17; at r = 0.5, 0.62, 0.51, 0.22, 0.25; at r = 0.7, 0.70, 0.52, 0.39, 0.36 (200,000 made-up steps per
row, three classes, symmetric signs; owner's scratch computation, not committed). The owner's guess for r on the
classed quantity is 0.35-0.65.

| # | prediction | odds or range | basis |
|---|---|---|---|
| S6.1 | rule B: raw agreement over S | 0.57-0.75, 70% inside; central 0.65 | simulation, r 0.35-0.65 |
| S6.2 | rule B: chance agreement from the readers' own shares | 0.45-0.62, 80% inside | mostly still under both |
| S6.3 | rule B: κ | 0.08-0.40, 70% inside; central 0.22 | simulation |
| S6.4 | rule B: among steps moved under either reader, the share moved under both in the same class | 0.15-0.40, 70% inside; central 0.27 | simulation |
| S6.5 | of R1's 13 against steps, R2 classes the other way | 3-8, 70% inside; central 5 | about R2's against count × the overlap |
| S6.6 | the wording rule of A3.6 (g) prints "the two readers saw the same moves" | 8-25% | needs S6.4 ≥ 0.5 |
| S6.7 | rule A: raw agreement | 0.40-0.62, 70% inside; central 0.50 | more steps move under A.1's narrow bands, so more ways to differ (chance near 0.33 at R1's shares) |
| S6.8 | rule A: κ | 0.10-0.40, 70% inside | |
| S6.9 | essay placements, height, Pearson over 70 essays | 0.55-0.90, 70% inside; central 0.75 | both readers read the same paragraphs on the same rubric; essays differ in how general they are |
| S6.10 | essay placements, departure, Pearson pooled | 0.70-0.95, 70% inside; central 0.86 | carried by the sides' difference |
| S6.11 | essay placements, departure, within defenders / within opponents | 0.25-0.70 / 0.35-0.80, 65% inside both | the within-side variation is what remains |
| S6.12 | paragraph placements (672): height / departure | 0.50-0.82 / 0.60-0.88, 65% inside both | single paragraphs are noisier than essay means |
| S6.13 | step changes over S: height / departure | 0.30-0.70 / 0.15-0.60, 65% inside both | a step removes the writer's level, leaving the essay-to-essay part, where readers agree less |

## S7. The joint outcome (A3.6 (h))

Given R2 reaches a complete verdict (S4): both AGAINST 25-50% (coin flip; central 35%); split (R2 UNDECIDED or NO
COUNT) 47-72% (central 61%); opposed (R2 WITH) 1-7% (central 4%).

Unconditional, from the start of the replicate:

| # | joint outcome | odds or range |
|---|---|---|
| S7.1 | both AGAINST | 12-32%; central 22% |
| S7.2 | split | 25-50% (coin flip); central 39% |
| S7.3 | opposed (R2 WITH) | 1-5% |
| S7.4 | no second reading (stopped before the essays, or INCOMPLETE) | 25-50% (coin flip); central 36% |

So the split and "no second reading" are about equally likely, and each likelier than both AGAINST. In every row §8
stays blocked (R1's AGAINST), and every row goes to Will. (Arithmetic: S2.1's 32% and S3.2's 6% leave about 64% for a
complete R2 verdict; S7.1-S7.3 are that times S4's shares.)

## S8. Calls, time and money

| # | prediction | odds or range | basis |
|---|---|---|---|
| S8.1 | calls used, given the reads complete: 913-930 (1 capture + 40 gate + 872 reads + a few retries) | 75% inside | R1 used no retry; a gate under version 2 or 3 adds 12 or 24 |
| S8.2 | R2's median latency per call: 8-22 s; central 12 s | 70% inside | R1: median 5.37 s, of which about 4.8 s inside the API; R1 produced about 730 output tokens a call (about 600 of them thinking); a larger model writes them more slowly |
| S8.3 | running time counted, capture to the last read: 30-85 min; central 46 min (913 calls × 12 s / 4) | 70% inside | S8.2; plus up to 10 counted minutes per provider error state |
| S8.4 | the time projection after the gate stops the replicate (needs a median latency over about 38 s at 4 in flight) | under 3% | S8.2 |
| S8.5 | the 3-hour cap is reached during the reads | under 2% | |
| S8.6 | notional cost logged by the CLI (not money): $8-25 for the replicate | 70% inside | about twenty times R1's $0.47 by the record's unchecked prices, more if cache writes are priced higher |
| S8.7 | any call shows `apiKeySource` other than none, or overage in use | under 1% | overage disabled at the organisation level in R1's records |
| S8.8 | wall-clock time, if a usage-limit pause occurs, exceeds the counted time by more than one hour | 15-40% given S3.3 | a refusal pauses until the five-hour window resets |

## What would surprise the owner (each under 10%)

- R2 WITH, qualified or not.
- κ above 0.6 under rule B with both verdicts AGAINST (the two readers seeing nearly the same moves).
- R2 NO COUNT with the gate passed and the reads complete, if R2's wobble is as predicted (it would mean R2 sees the
  essays of one clause as barely differing, where R1 saw 19 moves).
- A difference in the harness text the reader sees, beyond the model line, between the two models' templates.
- The opponents' side reaching AGAINST on its own.

tracker #94
