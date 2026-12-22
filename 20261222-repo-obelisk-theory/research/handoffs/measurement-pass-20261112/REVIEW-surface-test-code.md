# Review of the surface-test analysis code and fetch script (agent-written, 2026-11-12)

Independent reviewer. I wrote none of the code under review. Tags: RAN = I ran it, READ = read in the source, ARGUED = reasoning or recollection, not checked here. Scratch work is in `tools/review_surface/`: `S0.py` is a verbatim copy of `surface_test.py`, `G.py` is the generator with complications, `harness.py` runs the analysis, `probe.py` holds hand-built histories, and the `out_*.json` and `log_*.txt` files are outputs. This run was cut short. Sections C and D were set up but never finished (see "Not checked").

## Verdict
- On made-up records the kept-share comparison is close to calibrated. It had 3 false alarms in 40 runs at 200 articles and 1 in 20 at 400, with a small upward bias of about 3% (RAN).
- **On real records it will not run.** A timestamp-format crash, mismatched bot identifiers and a missing loader from fetched files to the parser's input each stop it (RAN/READ/ARGUED).
- The parser gets edit wars, rollbacks of consecutive edits, quick two-step undos and reverts to old versions wrong. The generator plants none of these (RAN).
- The fetch script refuses to run without its two guard variables and stays within its request ceiling. It has no error handling. It picks titles alphabetically, while the reviewed protocol promised the encyclopedia's random-page function (READ).
- In the protocol's results table, one cell is off: softening at 400 articles was right in 6 runs, not 5 (READ).
- **Do not fetch until the must-fix list is done.**

## Parser findings
- A1 (RAN). **Timestamps.** `float(r["timestamp"])` raises ValueError on an ISO string such as `2003-04-11T17:22:37Z`. The word-history service's revision list gives timestamps as ISO strings (ARGUED, from the API documentation as I recall it). The parser would crash on the first real article.
- A2 (READ/ARGUED). **Bots.** The bot test is `ed in bots`, where `ed` is the service's editor field. I believe the service gives registered editors as user ids and unregistered ones as "0|address". The fetch script saves only bot *names* from `list=allusers`. If so, no automated account is ever recognised, and the bot exclusion, the "sweep" rule and `undoer_bot` all go silent. The fix is to keep `userid` from allusers and confirm the editor format on the first pilot response. Also, `augroup=bot` lists only accounts flagged as bots now, so former bots are missed.
- A3 (READ). **No loader.** Nothing turns the fetched files (rev_ids, all_content, the tags and comments pages, bots.json) into the dict that `parse_article` expects. In particular `tool_revs` is never derived from tags or edit summaries. The protocol's "edit summaries are scanned mechanically for tool names" has no code.
- A4 (RAN, probe case 2). **Edit wars.** Run: A edits, B undoes, A redoes, B undoes again. The redo is classed as an *arrival* that was cleanly sent back, and B's second undo as an *arrival* that was kept. The cause: the undo-edit test counts only first removals (`j == 0`). Removing words a second time, after they were restored, does not count as undoing. Each extra round of a war adds false events among established editors.
- A5 (RAN, probe case 5). **Revert to a much older version.** The revert itself is classed as an *arrival*: it removes words older than 48 hours, so less than 90% of it counts as undoing. If an established editor made it, it can be eligible, and its size counts as kept work. Edits it swept away that were under 48 hours old are marked collateral, which is right. Older ones count as kept, which is acceptable by definition.
- A6 (RAN, probe cases 4b and 10). **Collateral is over-broad.** One undo that reverses several consecutive edits by the same editor (a rollback, the commonest real revert) marks every one of them collateral and drops them from the events. An ordinary editor who undoes something in two steps less than 600 s apart has the event dropped too. In real records this discards many genuine events, and it discards more in busy periods. The fix is to merge consecutive edits by the same editor into one arrival before the analysis (standard in revert research), and to apply the sweep rule only across different targets' editors.
- A7 (RAN, probe case 3). **Self-revert.** The original edit is correctly kept. The self-revert itself becomes a kept arrival, which slightly inflates kept work. This is minor.
- A8 (RAN, probe case 4). **Undo in two partial steps.** Handled correctly when the steps are more than 600 s apart. Under 600 s, see A6.
- A9 (RAN, probe case 9). **Restoration indexing.** `in[j]` matched to `out[j]` is right for words removed and restored more than once.
- A10 (RAN, probe case 6; READ). **Origin revision missing from the revision list.** Its words are skipped entirely, and so are their later removals and restorations. Arrivals that removed those words look smaller, and undos look smaller. The live-word count drifts. It does this silently, with no counter. The fix is to count and report the skipped words.
- A11 (RAN, probe case 7). **Identical timestamps.** Sorting by (time, id) works. An undo in the same second with a lower id is still matched.
- A12 (RAN, probe case 8). **Unregistered editors as "0|address".** Correctly marked unregistered.
- A13 (READ). **Does `eligible` depend on the arrival's own fate?** No. `near_sweep` uses other arrivals' fates, and an arrival can never be its own sweep, because sweeps need an unregistered or newer editor and eligibility needs an established one. Two choices remain that the protocol should state. First, arrivals sent back by a bot, a tool, the displaced words' owner or a sweep count as *kept* in the outcome, not excluded. Second, any later rewrite by another editor within 48 hours counts as "sent back".
- A14 (READ). `Kold` is computed and never used. The "forgetting" prediction is not tested by this code at all.
- A15 (READ/ARGUED). **Markup filter.** `is_word` drops only tokens with no letters or digits. Template and reference words such as "cite", "url" and "accessdate" stay in as words.
- Parser agreement with the planted fate is 0.998 on the author's worlds (RAN). That holds because the generator has no edit wars, no consecutive same-editor edits and no old-version reverts. With my old-version reverts added it fell to 0.977 (RAN). That gap is partly definitional: undoings after more than 48 hours are counted as kept.

## The shuffled reference and false-alarm rate
- The base setting that reproduces the final run is BASE_LOGIT = -3.0. I reproduced the first run at 200 articles exactly: activity 0.88, kept share 1.15 against the reference (RAN).
- Measured false alarms in the no-dependence world (RAN, fresh seeds):

| Setting | Runs | Kept-share verdict "raises" or "lowers" | 95% range excludes 1 | Mean ratio against reference | Activity false alarms |
|---|---|---|---|---|---|
| 200 articles, base -3.0 | 40 | 3 (2 raises, 1 lowers) = 7.5% | 3/40 | 1.028 | 0/40 |
| 400 articles, base -3.0 | 20 | 1 = 5% | 2/20 | 1.032 | 0/20 |
| 200 articles, base -2.2 | 40 | 1 = 2.5% | 3/40 | 1.023 | 0/40 |

- **Reading.** The false-alarm rate is about 5%, as intended, and acceptable at these sizes. The 2 in 12 of the final run was chance; its seeds 0 to 11 happen to run high. There is a consistent small residual bias of about +3% (raw about 1.25 against a reference of about 1.21). It grows into false alarms as the sample grows, so the 1.15 threshold is what absorbs it. The threshold was set from the same runs; say so in the protocol.
- Recomputing the verdicts with smallest-effect thresholds of 1.0, 1.10 and 1.20 changes the false alarms at 200 articles only from 3 to 2 (RAN).
- **Does the null hold what it must?** (ARGUED/READ) The shuffle keeps timing, sizes, eligibility and each class's rate per article. It moves fate and the "ordinary undo" flag together, which is right. It destroys all time structure in fates: drift, editor differences, clusters, wars and vandal waves. It also destroys the link between size and fate. The "unregistered" class mixes vandals (large, mostly sent back) with ordinary anonymous editors, so a shuffled blanking can become "kept" and add a large amount of kept work. Real records have time structure in fates, so this is where the reference is likely to fail. The complication runs in C were meant to measure that.
- **Year strata.** The author's own diagnostic, which uses no year strata, gives a raw ratio near 0.97 to 1.02 (RAN). The year strata create most of the raw 1.25. Within small strata, an arrival that is sent back lowers its successors' kept share, so the sent-back arrival looks high-share. The shuffle reproduces most of this but not quite all.
- **Activity comparison.** I found no measurable bias in the null world: mean 1.017, 1.000 and 0.999, with 0 false alarms in 100 runs (RAN). In the store world it reads "raises" in 11 of 20 runs. So "activity raises" does not separate watching from hardening; only the kept-share comparison does (RAN).
- Store world at 200 articles: kept share "raises" in 19 of 20 runs, mean 1.24 (RAN).

## Complications

| Complication | Truth | What the analysis said | Counts |
|---|---|---|---|
| 1 drift in baseline (RAN, added after the handback) | none | kept share "no effect" 11, uninformative 1; mean ratio 1.027; activity mean 0.995 | 0 false alarms of 12 at 400 articles |
| 2 editors differ, busy periods dominated by a few (RAN, added after the handback) | none | kept share "no effect" 11, uninformative 1; mean ratio 1.006; activity mean 0.992 | 0 false alarms of 12 at 400 articles |
| 3 edit wars | none | not finished | — |
| 4 reverts to an older version | none | not finished | — |
| 5 automated accounts missing from the list | none | not finished | — |
| 6 vandal waves coinciding with good edits | none | not finished | — |
| power under 1 and 3 | store | not finished | — |

The generator `G.py` is written and checked: with no complication it reproduces the original records exactly (10 of 10). Commands are in `chainC.sh` and `chainC2.sh`. Per-article event counts with each complication are typical (RAN). On how drift, editor differences and vandal waves are likely to bias the result (ARGUED): each puts time structure into fates, which the shuffle destroys. Periods with a high chance of being sent back also have low kept share, so the likely failure is a spurious "kept share lowers", read as softening. Wars (A4) and missing bots (A2) add spurious clean events.

## Settings
Not run: half-life 10 and 90 days, window 24 and 96 hours (`chainD.sh`). Threshold: see the shuffled-reference section above. On the half-life (ARGUED): the independent check of the signs (`CHECK-surface-test-signs.md`) shows that a weighting window short against the true decay can flip the sign of kept work. A wrong half-life is the most likely way to read hardening as softening. Test this before fixing the half-life from the pilot.

## Fetch script
- **Guard** (READ). It refuses unless SURFACE_FETCH_OK=1 and a non-empty SURFACE_CONTACT are set. `plan` prints and makes no network calls (RAN).
- **Request ceiling** (READ). The check runs before every request, so it cannot exceed 300 requests. The happy path is 14 + 1 + 40 × 5 = 215 requests. Each rejected candidate costs 1, so 85 rejections hit the ceiling. Then `SystemExit` is raised in the middle of an article, with no summary file written.
- **Byte ceiling** (READ). It is checked only *before* each request and responses are read whole, so it can overshoot by one complete word-history response. That could be tens of MB for a 1,500-edit article.
- **No error handling** (READ). Any HTTP error, 429 response, timeout or 404 crashes the run. A title containing "/" is encoded as %2F in the URL path, which may 404. A rerun re-fetches everything, because existing files are not skipped. If the service returns an error body with HTTP 200, the article shows 0 edits and is silently treated as a size rejection. Selection then depends on whether the service was up.
- **Selection** (READ/ARGUED). It is deterministic only for the day of the fetch, because the page list changes. The 14 two-letter prefixes are the author's choice. It takes 50 consecutive alphabetical titles each, so topics cluster, for example "Jo" gives mostly "John...". There are only 700 candidates for every 17th pick: rejections shift later picks, and the list can run out before 40 articles. The rule cannot supply 400 fresh articles for Stage 2. **It contradicts the reviewed protocol's change**: "Choose articles with the encyclopedia's own random-page function, recorded".
- **What is sent** (READ). Titles, standard parameters and the User-Agent `research-client/1.0 (<contact>)`, nothing else. That is reasonable under the encyclopedia's policy for automated clients. It does not ask for compressed responses, so downloads are larger.
- **Continuation** (READ). Bot-list continuation is bounded only by the ceiling. Tag continuation is capped at 3 pages (1,500 revisions), matching the edit maximum.
- **Bot names** (READ). Only bot names are saved, not user ids (see A2).

## Protocol's report
(READ, checked against `surface_power_v6_final.txt`.)
- The rows for no dependence, watching, store law and slow memory are accurate.
- Softening at 400 articles: the file shows "kept share lowers" in 3 + 2 + 1 = **6** runs, not 5.
- Not said in the protocol: the store world also reads "activity raises" in 7 and 9 of 12 runs. The 1.15 threshold was tuned on the no-dependence runs. The first-run ratio in the no-dependence world was 1.12 to 1.15 with a range above 1. The protocol says the 400-article size is driven by roughly 1 false alarm in 12; my 40-run estimate is about 5%.
- The stated limits are honest. Missing from them: the generator has no edit wars, consecutive same-editor edits, old-version reverts or bot arrivals. "Forgetting" is not implemented (`Kold` is unused). The selection rule departs from the reviewed protocol.

## Must fix before any fetch
1. Parse ISO timestamps (A1).
2. Match bots by user id, keep `userid` from the fetch, and confirm the editor format on the first response (A2).
3. Write and test the loader from fetched files to the parser's input, including deriving `tool_revs` from tags and edit summaries (A3).
4. Undo-edit detection: count re-removal of restored words, and treat a redo as undoing (A4). Do not class old-version reverts as arrivals (A5).
5. Merge consecutive same-editor edits into one arrival. Narrow the collateral and sweep rule (A6).
6. Fetch script: catch and log errors, check the service's success field, skip files already fetched, cap the size of a single response, write the summary on every exit, and stop after N consecutive failures.
7. Use the random-page selection the reviewed protocol promised, or record why not and get it reviewed. The pilot rule must not be able to feed Stage 2.
8. Run the complication and settings checks (C and D) before freezing the half-life and threshold.

## Not checked
- Section C: complications 3 to 6 and the power checks under drift and wars. Drift and editors were finished after the handback and gave 0 false alarms in 12 runs each, so the expectation written above did not show up for those two.
- Section C (original note): complications 3 to 6 and section D (half-life 10 and 90 days, window 24 and 96 hours): set up, never finished.
- The real response format of the word-history service (no network): A1 and A2 rest on my recollection of its documentation.
- The real size of responses.
