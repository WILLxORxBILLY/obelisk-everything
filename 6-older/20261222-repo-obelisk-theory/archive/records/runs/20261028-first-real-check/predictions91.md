# Predictions for the direction check on real dated essays (tracker #91; PROTOCOL.md §9)

Written by quintus-prime on 2026-10-28, before any reader call, any Founding Reader call for this run, and any
verification call (records/runs/20261028-direction-check-run/ held only brief.md and reader_call.py when this
was written). To be committed by the head before step 1 (PROTOCOL.md §6 step 0a). If the step-1 verification
calls exist by the time of that commit, items P1.x are marked "made after the outcome existed" and not scored.

These are the owner's odds, not findings and not properties of the reader. They are guesses from the desk
simulations named beside them and from judgement where no simulation exists (marked "judgement"). Ranges, not
points. **Coin flip** marks a range that reaches 50% or sits within 40-60%: the owner cannot say which way it
goes. Under W-042 the look's own error governs (PROTOCOL.md §5.3); reading A governs; D7 option 2; the reader
is `claude-haiku-5-5` on the Claude Code subscription route.

Scoring: by the run's RESULTS.md (#92), item by item, held / missed, with no edit to this file after its commit.

## What follows from the arithmetic and is not predicted

- The verdict is the same under every coordinate-wise strictly increasing conversion (PROTOCOL.md §2.5 (a)).
- Under our rule a lone stand never moves outward or upward under the three drawings the package draws, so the
  signs say nothing about which drawing is right (#58 A.1).
- #88's code reproduces signtest85, signtest85b and the two review probes (already shown, 45 of 45; step 0c
  reruns it). A failure there is a broken checkout, not a finding.

## P0. Step 0 (no reader calls)

| # | prediction | odds or range | basis |
|---|---|---|---|
| P0.1 | every Founding Reader call returns founding-source-1.4a74854da765 | 95-99% | #81 fetched at it on 2026-10-27 |
| P0.2 | the fetch takes 150-450 tool calls (70 documents at about 8,000 characters a page, plus 40-60 provision units and 40 gate items), far under 2,000 | 90% | judgement from page size |
| P0.3 | unit counts match Appendix A's metadata for at least 66 of 70 documents | 80-90% | hand transcription in #81 |
| P0.4 | paragraphs chosen after condition 3 and the cap: 650-800 (central 720) of the 845 ceiling | 75% inside the range | judgement: short transitional and long paragraphs fail the 60-350 rule |
| P0.5 | no essay loses every paragraph (so W stays 61 under reading A) | 75-90% | Cato 7 (3 paragraphs) is the likeliest loss |
| P0.6 | W under reading A at step 0 is at least 59 (the stop at 55 is not reached) | 95% | |
| P0.7 | looks with fewer than two paragraphs: 0-2 | 85% | |
| P0.8 | the blinding check passes at the first run | 45-70% (coin flip) | judgement: two editions' typography |
| P0.9 | the blinding check passes after normalisation fixes only | 90-97% | |

## P1. Verification (3 calls) and the time projection

[v1.6, PROTOCOL.md] **Not scored: made after the outcome existed.** The verification and exploration calls (8)
ran (#92 RESULTS §2-§4) before this file was committed, so P1.1-P1.4 are kept as written, for the record, and are
not scored (PROTOCOL.md §6 step 0a). The P1b and later items are unaffected. The head accepted the route under a
recorded deviation (PROTOCOL.md §2.5 (g′)); P2.0's arithmetic used P1.1, so P2.0 is scored only on the gate part
(P1b.4).

| # | prediction | odds or range | basis |
|---|---|---|---|
| P1.1 | all D1 conditions shown on the three calls (replaced system prompt captured, empty folder outside any repository, no tools, connectors, plugins, hooks, instruction files or memory, model id `claude-haiku-5-5` logged, no API key) | 70-85% | judgement; ratchet's runner already checks each from the CLI's own init and result events |
| P1.2 | the three identical calls differ in at least one field (sampling not fixed) | 60-80% | default sampling at temperature 1 |
| P1.3 | median latency per call 4-15 s; projected running time for about 1,109 calls at 4 in flight 20-70 min | 75% inside the ranges | judgement: CLI start-up plus a short reply |
| P1.4 | the time projection stops the check (over 2 h 24 min) | under 5% | |

## P1b. The reader gate (D7 option 2)

| # | prediction | odds or range | basis |
|---|---|---|---|
| P1b.1 | G0 passes on the first prompt version (all 12 anchors in range) | 30-50% (coin flip) | judgement: the weak anchors are the Confederation's "each state retains its sovereignty" and "Congress the last resort on appeal" (a small model may give 1, below the required 2) and Amendment X (may give 2, above the allowed 1) |
| P1b.2 | G0 passes within the 3 allowed versions | 45-65% (coin flip) | versions may not touch DEPARTURE or KIND, so a second version is mostly a fresh draw |
| P1b.3 | the stance diagnostic passes (4 of 5) | 70-90% | reader protocol's guess 0.98 for a working reader; lowered for a small model |
| P1b.4 | the gate passes (G0 and the stance diagnostic); so it stops the check 45-65% of the time | 35-55% (coin flip) | P1b.2 × P1b.3 |
| P1b.5 | the ordering verdict passes (reported only) | 15-35% | reader protocol: about 0.28 for a working reader |
| P1b.6 | the direction anchors pass (6 of 7; reported only) | 75-90% | judgement |

## Overall, before any essay

| # | prediction | odds or range |
|---|---|---|
| P2.0 | the check stops before any essay is read (verification, time projection or gate) | **50-75% (coin flip)** |

1 − (P1.1 pass 0.70-0.85) × (P1b.4 pass 0.35-0.55), rounded. This is the likeliest single outcome of the
whole run, and it says nothing about the writers.

## P2. The reads (given the gate passed)

| # | prediction | odds or range | basis |
|---|---|---|---|
| P2.1 | pooled re-read standard deviation, height: 0.03-0.08 h (0.3-0.8 of a score point) | 70% inside | judgement |
| P2.2 | pooled re-read standard deviation, departure: 0.15-0.45 steps | 70% inside | judgement; most defender paragraphs score 0 |
| P2.3 | share of jitter paragraphs with five identical reads: height 25-60%, departure 50-85% | 65% inside both | whole-number scores |
| P2.4 | reads missing after the one retry: under 1% of calls | 90% | |
| P2.5 | the check ends INCOMPLETE (cap, time, outage or a broken D1 condition at steps 2-3, or under 90% of windows complete) | 2-6% | the cap leaves 167 calls of headroom |

## P4. The verdict (given the reads ran to step 4 and are complete)

Governing: the look's own error, reading A.

| # | prediction | odds or range |
|---|---|---|
| P4.1 | AGAINST | **35-55% (coin flip)** |
| P4.2 | UNDECIDED | 30-45% |
| P4.3 | WITH, qualified or not | 7-17% |
| P4.4 | unqualified WITH (both bits pass, no side AGAINST, still WITH without Hamilton) | 2-6% |
| P4.5 | NO COUNT (fewer than 8 moved) | 3-12% |

Reasons, revised under W-042. The paragraph mix no longer reads as motion (still writers at a mix of sd 0.15:
AGAINST 0% under the governing error against 74% under A.1's, review probe_ownse), which moves weight from
AGAINST to UNDECIDED and NO COUNT compared with the draft's 55 / 25 / 15 / 5. AGAINST stays the likeliest
single verdict because essays on one clause differ in what they are about, essay by essay, and a reader may add
its own offset per essay; either reads as motion of random sign under any error that does not know about it
(probe_badreader under the governing error: AGAINST 18.5% at an essay-level sd of 0.05 h, 80% at 0.1, 97% at
0.2). A spread of 0.05-0.1 h between essay means (half a score point to one point on the 0-9 height scale) is
the owner's guess for these essays, which is why AGAINST is a coin flip and not a likelihood. A WITH would most
likely come from height alone, from series whose early essays are more general than their later ones (B8: WITH
13% at height falling in 80% of steps).

| # | prediction | odds or range | basis |
|---|---|---|---|
| P4.6 | moved steps M of the 61: 12-35 (central 22) | 70% inside | between the still-writer probes (about half NO COUNT) and an essay-level spread of 0.1 h |
| P4.7 | if AGAINST: V/M between 0.50 and 0.72 | 75% | random signs on two measures put V/M near 0.6 (signtest85 B6) |
| P4.8 | downward (height) bit passes | 25-45% | |
| P4.9 | inward (departure) bit passes | 10-30% | defenders' departure mostly 0 under option 2, so departure moves are rare and mostly opponents' |
| P4.10 | if WITH: the inward bit fails | 70-90% | [F7] |
| P4.11 | the opponents' side reaches its own M ≥ 8 (18 of the 61 steps are theirs) | 30-55% (coin flip) | |
| P4.12 | the verdict without Hamilton equals the pooled verdict | 60-80% | he holds 33 of 61 steps |
| P4.13 | readings B (Option E, 57 steps) and C (41 steps) give the governing verdict | 75-90% each | most steps are shared |
| P4.14 | A.1's error printed beside gives AGAINST | 55-75% | probe_ownse 74% on still writers with mixed paragraphs, plus essay-level spread |
| P4.15 | A.1's reading and the governing reading give different verdicts | 30-50% (coin flip) | |
| P4.16 | if AGAINST: the word-count Spearman beside it has |ρ| ≥ 0.3 on height | 20-40% | judgement |
| P4.17 | steps "not available" under the governing error (a look of one paragraph): 0-2 | 85% | |

## What would surprise the owner (each under 10%)

- An unqualified WITH with both bits passing.
- NO COUNT with the gate passed and the reads complete, if the essay-level spread is as guessed (it would mean
  the essays on one clause barely differ, as this reader places them).
- A verdict that changes between readings A, B and C by more than one class step (for example AGAINST under A
  and WITH under C).

tracker #91

## Errata [v1.7], appended on the head's instruction after review91.md (findings 10 and 11)

Appended 2026-10-28, after this file's commit and before any gate item or essay was read; no reader call has
been made under PROTOCOL.md. Every line above stands as committed; these entries say how they are to be read.

- **P1.1-P1.4: unscorable.** The verification and exploration calls ran (07:52-07:59, #92) before this file was
  committed (08:02), so these four were not predictions made before the outcome; they are not scored (the [v1.6]
  note above says the same). P2.0, which used P1.1, is scored only on its gate part (P1b.4).
- **P1b.2: its reason is corrected; its range stands.** The reason given above ("a second version is mostly a
  fresh draw") contradicts the range: three independent draws at 30-50% each would pass within three tries
  66-88% of the time, not 45-65%. The range was meant, and stays: versions may now change nothing in KIND,
  DEPARTURE or HEIGHT (PROTOCOL.md §6 step 1b, [v1.7]), so a new version is close to the same instrument read
  again, and an anchor that fails because of how this reader reads the rubric (for example "each state retains
  its sovereignty" read as a purely declaratory addition, scored 1) fails again in the next version. Failures are
  therefore expected to repeat across versions rather than to be fresh draws, which keeps P1b.2 near P1b.1
  plus a little. The range is not changed after the event; there is no event yet.
- **The first bullet of "What follows from the arithmetic"** is to be read as: the verdict is the same under every
  coordinate-wise strictly increasing conversion **applied after the steps are classed on the reader's own
  scale** (PROTOCOL.md §2.5 (a), [v1.7]); a map applied before classing can turn a moved step still, and one
  applied per paragraph can flip a step's sign (review91.md, probe_map_survivors.out).
- **No reader call is made until Will answers PROTOCOL.md §2.5 (g′).** If he chooses to stop, every P1b and later
  item is void, not missed.

tracker #91
