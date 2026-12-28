# Real-data run 1: 2007Q3–2009Q2 (PROVISIONAL)

**Status.** Provisional. This run is not interval qualification and does not complete Stage 1a.
- A is fixed at the apex. It is not rated or fitted.
- The departure definition is not chosen. Both readings are reported for Will to choose between on reliability.
- Every window verdict is **Unsigned**: L2 is incomplete, so V appears only as a conditional interval.
- The map, `MAP-run1-PROVISIONAL.html`, carries the same label.

Primary result: `RESULT.json`. Post-hoc sensitivity: `sensitivity-posthoc/` (labelled post-hoc and kept out of the primary result).

## 1. What ran

**Window:** events from 2007-06-28 to 2009-06-30, giving eight quarterly windows from 2007Q3 to 2009Q2. The 2007Q2-end state is the start point.

**Texts:** 501 paragraph units:

| Source | Units |
|---|---|
| FOMC minutes, HTML | 256 |
| FOMC minutes, PDF (June 2008 only) | 27 |
| Post-meeting and intermeeting statements | 102 |
| Chair testimony (6 hearings) | 116 |

- The six hearings: 2007-07-18, 2008-02-27, 2008-04-03, 2008-07-15, 2008-09-23 and 2009-02-24.
- Item texts keep dates and named institutions. Chair names and vote lists are removed.

**Checks inside the item set:**
- 25 hidden duplicates for test–retest.
- 9 known-level documents, labelled only "document":
  - 1 §2A text;
  - 2 longer-run goals statements (2012 and current);
  - 3 implementation notes (2017-12, 2018-06, 2019-01);
  - 3 randomly drawn statements.
- 535 items in total, in 19 length-balanced batches.

**Readers:** the three existing families, one request per batch per family, giving 57 requests. There were no retries.
- OpenAI gpt-6.1-sol via Codex OAuth.
- Anthropic claude-sonnet-5-5-high via native Cursor.
- DeepSeek deepseek-v4-pro:0813 via Ollama.

**Frozen before any request:** items, prompt, record gate, the 12 hypotheses, the analysis and the renderer. `INPUT-FREEZE.json` lists 60 files by sha256 and showed no mismatch at analysis time.

**Records:** 53 of 57 usable, giving 1,493 rows with no rows excluded. The four losses are listed in §8.

## 2. Departure: narrow and broad side by side

Both readings come from the same readers, on the same units, in the same request. Neither covers realized outcomes.

| Reliability measure (primary) | Narrow | Broad |
|---|---|---|
| Krippendorff interval α (3 families) | **0.483** | **0.562** |
| Mean per-unit SD across readers (share scale 0–1) | 0.029 | 0.037 |
| Units where all three give the same level | 86.6% (337/389) | 81.0% (315/389) |
| Units any reader flags above "none" | 52 / 389 | 77 / 389 |
| … of those, flagged by all three readers | 9 (17%) | 18 (23%) |
| Test–retest, exact agreement: OpenAI (16 pairs) | 1.00 | 0.94 |
| Test–retest: Anthropic (25 pairs) | 0.96 | 0.96 |
| Test–retest: DeepSeek (22 pairs) | 1.00 | 0.91 |
| Family mean share: OpenAI / Anthropic / DeepSeek | .034 / .043 / .009 | .060 / .061 / .017 |
| Family share of units flagged above "none" | .046 / .138 / .036 | .128 / .186 / .067 |
| "Insufficient" answers | 4 (OpenAI) | 4 (OpenAI) |
| Rows where broad is below narrow (should be impossible) | 0 | — |

The "flagged by any / by all three" rows are descriptive counts computed from the saved records after the run. The share of units where all three agree comes from `RESULT.json`.

**What this shows:**
- Both readings are heavily **zero-inflated**. Most agreement is agreement that a unit shows no departure.
- Among units at least one reader flags, all three agree on a nonzero level for only a minority under either reading.
- DeepSeek flags far less often than the other two under both readings.
- Broad has the higher α and the higher all-three concordance on flagged units.
- Narrow has slightly higher test–retest.
- The ex ante prediction that narrow would be more reliable across families (H12) did not hold.
- Broad never fell below narrow on any row, so the readers respected the nesting of the two definitions.

**Post-hoc sensitivity** (two one-token record repairs, §8): α is 0.463 narrow and 0.527 broad. The ranking is unchanged.

The definition choice is Will's. These figures are reported for that choice, not as a recommendation.

## 3. Height: outside check against known document levels

The pooled height of the known-level documents, by method (A = 1):

| Method | §2A | Longer-run goals | Statements | Implementation notes | Order holds | Kendall τ |
|---|---|---|---|---|---|---|
| **M4** (pooled probabilities, primary) | 0.74 | 0.70 | 0.37 | 0.26 | yes | 0.90 |
| M1 (median slice midpoint) | 0.75 | 0.75 | 0.36 | 0.25 | yes (tie at top) | 0.87 |
| M3 (median direct score) | 0.83 | **0.85** | 0.42 | 0.23 | **no** | 0.77 |
| Each family's own bands | 0.75 | 0.75 | 0.36 | 0.25 | yes (tie at top) | — |

**What the check shows:**
- **The coarse order holds:** framing documents > statements > implementation notes. This is all the check can show, because the slice descriptions were partly written with these document types in mind.
- **The top pair is not resolved.** Every family put both §2A and the longer-run goals statement in slice 5 ("mandate principle"), so on slices they tie. On direct scores they reverse. Only the probability pool (M4) puts §2A slightly above.
- No reader put §2A in slice 6 ("constitutive end"). The highest text sits one slice below A. This is consistent with A being reserved, but one document is not evidence for that.
- The three families gave identical slice assignments on all nine known-level items.

**Within the window:**
- Desk directives (median M4 0.41) sit *above* statement units (0.31). This is the reverse of the ex ante prediction (H9).
- One reading: statements are cut into paragraph units, many of which state the bare act. The authorizing language of directives reads as rule or framework. This needs a closer look at the slice descriptors before run 2.
- Height reliability: α 0.738 on slices and 0.732 on scores. Test–retest exact slice agreement was 0.86–0.94.

## 4. Direction: two separate scales and the uncertainty-region rule

| Measure | Value |
|---|---|
| α global–local / output–input | 0.674 / 0.504 |
| Test–retest exact agreement (gl / oi) | OpenAI .63 / .69; Anthropic .60 / .68; DeepSeek .55 / .45 |
| Pooled within-unit covariance S | [[0.147, −0.003], [−0.003, 0.162]] (scales halved to −1…1) |
| Units whose 95% region excludes the origin (m′(S/n)⁻¹m > 5.991) | **298 / 501 (59%)** |
| By source: minutes HTML / statements / testimony / minutes PDF | 154/256, 66/102, 65/116, 13/27 |
| Resolved units by quadrant | global+output 95, global+input 55, local+input 147, **local+output 1** |
| Correlation of unit means across units (gl vs oi) | **0.77** |

**What this shows:**
- Within a unit, reader noise on the two scales is uncorrelated.
- Across units, the two scales move together: global goes with output, local with input, and the local+output quadrant is nearly empty. In practice the readers used something close to a single axis. The two-scale definition did not by itself produce two independent dimensions.
- Unresolved units (41%) appear in the side views but are excluded from hull volumes and ι, so the geometry rests on 59% of units.
- Market-support units leaned **global**, not local (H10 failed; difference +0.25, CI [0.11, 0.39]). The readers treated liquidity and market-functioning text as system-level.

## 5. Provisional quarterly map

States are event-based. A quarter-end state holds the units from the last FOMC event up to the quarter end. Primary height method M4; gap = hull volume outside the cone.

| Quarter end | Last event | Units | Placed | Gap (narrow) | Gap (broad) | ι (narrow) | ι (broad) | Mean share (narrow) | Mean share (broad) |
|---|---|---|---|---|---|---|---|---|---|
| 2007Q2 | 06-28 | 17 | 9 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| 2007Q3 | 09-18 | 22 | 14 | 0.008 | 0.008 | 0.023 | 0.023 | 0.009 | 0.009 |
| 2007Q4 | 12-11 | 25 | 17 | 0.005 | 0.013 | 0.010 | 0.024 | 0.017 | 0.052 |
| 2008Q1 | 03-18 | 28 | 19 | 0.000 | 0.003 | 0.000 | 0.005 | 0.003 | 0.025 |
| 2008Q2 | 06-25 | 31 | 15 | 0.000 | 0.000 | 0.000 | 0.000 | 0.013 | 0.013 |
| 2008Q3 | 09-16 | 27 | 19 | 0.024 | **0.049** | 0.059 | 0.095 | 0.043 | 0.079 |
| 2008Q4 | 12-16 | 22 | 16 | **0.029** | 0.032 | 0.080 | 0.087 | 0.025 | 0.044 |
| 2009Q1 | 03-18 | 20 | 11 | 0.005 | 0.021 | 0.013 | 0.050 | 0.015 | 0.050 |
| 2009Q2 | 06-24 | 18 | 7 | 0.000 | 0.000 | 0.000 | 0.000 | 0.012 | 0.012 |

*Erratum:* run 1 declared no content identity, so the window figures below describe the hulls only. See the theory conformance note in §8.

In the window table below:
- L3 = Δgap/(2π/3 + |Δgap|), with Δgap = gap at start − gap at end. A negative L3 means the gap widened.
- L2 is an interval because two of its five components (question turns, appearances) were not collected and are carried as [0, 1].

| Window | L3 narrow | L3 broad | L2 interval | V conditional (broad) | Verdict |
|---|---|---|---|---|---|
| 2007Q3 | −0.004 | −0.004 | [0.21, 0.68] | [−0.003, −0.001] | Unsigned |
| 2007Q4 | +0.001 | −0.002 | [0.22, 0.72] | [−0.002, −0.000] | Unsigned |
| 2008Q1 | +0.002 | +0.005 | [0.27, 0.73] | [+0.001, +0.003] | Unsigned |
| 2008Q2 | 0.000 | +0.001 | [0.23, 0.73] | [+0.000, +0.001] | Unsigned |
| 2008Q3 | −0.011 | **−0.023** | [0.20, 0.70] | [−0.016, −0.005] | Unsigned |
| 2008Q4 | −0.002 | +0.008 | [0.24, 0.72] | [+0.002, +0.006] | Unsigned |
| 2009Q1 | +0.011 | +0.006 | [0.24, 0.74] | [+0.001, +0.004] | Unsigned |
| 2009Q2 | +0.002 | +0.010 | [0.22, 0.72] | [+0.002, +0.007] | Unsigned |

**Plain reading:**
- Departures are small throughout. The largest state gap is about 5% of the cone's volume.
- The broad gap peaks at the 2008Q3 end. The drivers are the September 16 minutes paragraph on dollar-funding swap lines and the September 23 testimony on AIG and market liquidity.
- The narrow gap peaks at the 2008Q4 end. The driver is December 16 discussion of using the balance sheet.
- The December 2007 state, with the TAF and ECB swap discussion, is where broad first separates from narrow (mean share 0.052 vs 0.017).
- By mid-2009 the standing state is back on the cone. Its placed units show no departure, though only 7 of 18 are placed.

**How the state rule shapes this:**
- Only one of the six testimonies (2008-09-23) falls inside a quarter-end state. The other five are counted in the unit-level tests but never in the map's states.
- No reading of these numbers depends on a sign for V. Every verdict stays Unsigned.

## 6. Ex ante hypotheses (frozen before readings)

| ID | Prediction (short) | Result | Holds |
|---|---|---|---|
| H1 | Market-support units > others, narrow | +0.060, CI [0.028, 0.098] | yes |
| H2 | That difference larger for broad | +0.028, CI [0.010, 0.049] | yes |
| H3 | Named rescued institutions: median broad ≥ 0.25 | 0.083 (n = 17) | **no** |
| H4 | 2008-01-22 statement: median narrow ≤ 0.25 | 0.00 | yes |
| H5 | 2008-09-16 statement ≤ 0.25 both, mandate loss rising | 0.00 / 0.00; loss 0.93 → 3.68 | yes |
| H6 | Mean broad share higher at 2008Q4 end than 2007Q2 end | 0.044 vs 0.000 | yes |
| H7 | Hull gap higher at 2008Q4 end, both readings | 0.029 / 0.032 vs 0.000 | yes |
| H8 | Known-level order and τ ≥ 0.6 (coarse) | order holds (tie at top), τ 0.90 | yes |
| H9 | Directives below statements; a 2008-12-16 unit at slice ≥ 4 | 0.41 vs 0.31; slice 4 reached | **no** |
| H10 | Market-support units lean local | +0.25 (lean global), CI [0.11, 0.39] | **no** |
| H11 | Decision activity above baseline in 2008Q1 and 2008Q4 | 0.67 and 0.60 | yes |
| H12 | Narrow more reliable than broad (α) | 0.483 vs 0.562 | **no** |

**Post-hoc sensitivity:** with the two repaired records, all twelve outcomes are the same.

**What the outcomes show:**
- The discriminant hypotheses held. These are H4 (the January 2008 cut does not read as departure in institutional text) and H5 (the September 2008 hold reads as judgment, not departure). The instrument did not simply flag every crisis action.
- H3's failure means the readers did not treat text naming Bear Stearns, AIG, Maiden Lane or the GSEs as departing, even under the broad reading. They mostly accepted the stated means–end link.

## 7. Where the departure signal sits

| Source | Units | Mean narrow | Mean broad | Share flagged, narrow | Share flagged, broad |
|---|---|---|---|---|---|
| Testimony | 116 | 0.085 | 0.102 | 0.28 | 0.33 |
| Statements | 102 | 0.015 | 0.035 | 0.12 | 0.19 |
| Minutes (HTML) | 256 | 0.011 | 0.028 | 0.10 | 0.17 |
| Minutes (PDF) | 27 | 0.015 | 0.015 | 0.04 | 0.04 |

"Share flagged" is the share of units with pooled share > 0.

**The highest-scoring units are not FOMC credit policy.** They are the Chair's testimony on the Board's consumer-protection work: Truth in Lending, HOEPA mortgage rules and subprime lending standards. The top unit scores 0.75 on both readings.
- The readers are reading these, accurately, as serving ends other than maximum employment and stable prices.
- In law these are separate Board responsibilities, not FOMC departures from §2A.

**This is a scope question the run cannot settle:** is A the §2A monetary-policy end only, or the Board's whole charge?
- If A is §2A only, lawfully assigned non-monetary duties may need their own category. Otherwise testimony will dominate the departure signal.
- That choice belongs to Will and should be made before run 2 and before choosing the departure definition. It changes what either reading counts.

## 8. Lost records, data defects and display issues

**Lost records (primary analysis):**

| Record | Failure | Status |
|---|---|---|
| run1-b01 / DeepSeek | One item ID with two characters transposed | Record gate failed |
| run1-b06 / OpenAI | The word "sixty" in place of 60 in height_probs | JSON unparsed |
| run1-b08 / OpenAI | ReadTimeout mid-stream; 2,021 stream events preserved | Failed |
| run1-b16 / OpenAI | "Servers overloaded" | Failed |

- Three of nineteen OpenAI requests failed, a 16% loss on that route with no retries.
- The post-hoc view repairs only the first two, each a single unambiguous token. It never modifies the originals and changes no outcome.

**Segmentation defect found after the run:**
- Seven window minutes are affected: Oct 2007, Jan 2008, Apr 2008, Oct 2008, Jan 2009, Apr 2009 and Jun 2009. Each meeting with a Summary of Economic Projections has a "Summary of Economic Projections" navigation header near the top of its HTML page. The segmenter took it as the start of the projections addendum and labelled everything after it as addendum, until a later section marker reset the role.
- **Severe** in three meetings, where the readers never saw most of the minutes body: about 76, 107 and 74 body paragraphs (about 11,800 words in total). These are:
  - **Oct 2007:** no minutes unit reached the readers.
  - **Apr 2008:** one unit reached the readers, a notation vote.
  - **Oct 2008:** the meeting's own discussion and decision were lost. Only the appended conference-call and notation-vote sections reached the readers (10 units).
- **Minor** in Jan 2008 and the 2009 meetings, where the lost lines are attendance and organizational items.
- No quarter-end state draws on the three severe meetings. The 2009Q2 state lost attendance lines only.
- The unit-level hypotheses (H1–H3, H9, H10) and the agreement statistics are missing those meetings' text.
- The frozen inputs are left as they are. This is an erratum and the first fix for run 2.

**Display issue:** in the map's hypothesis table, the result column holds raw JSON, so the "Holds" column needs a sideways scroll. The renderer is frozen, so this report carries the readable table.

**A's wording in the prompt (erratum).** The reader prompt paraphrased A's ends as "maximum employment and stable prices for the American people". The exact fixed A is: "The Federal Reserve ought to serve the American people through policy decisions that promote maximum employment and stable prices throughout the economy." The paraphrase drops "through policy decisions that promote" and "throughout the economy". Run 2 should quote A exactly.

**Theory conformance gap (erratum added after review of `theory/THEORY.md` at a5b3723, §4, §9 and §10).**

What the theory requires:
- Content fixes a ray: its height and direction. That ray stays the same across moments, and only departure varies along it.
- An application must declare how content identity is tracked across records.
- The grid (`REFERENCE-GRID-v2.md`) places a written cell ideal on the surface for each layer and direction pole.

What run 1 did:
- Declared no content identity.
- Rated each paragraph's height and direction afresh from its own text, in the same request as its departure.

Consequences:
- No content has a fixed ray, so no surface point is determined independently of the expression being judged.
- Zero departure was judged against A's ends as written in the prompt, not against the cell ideals.
- Each state's gap is computable. The quarter-to-quarter figures in §5 (Δgap, L3, conditional V) cannot tell content moving along its ray apart from different paragraphs, or re-rated coordinates, entering the state.
- Those figures describe the hulls only. They are not readings of content moving toward or away from the surface.

## 9. Cost and accounting

**DeepSeek (Ollama):**
- 19 requests, USD 0.20373, each reconciled against billing.
- Cumulative Ollama consumption is now USD 0.68845 of the USD 20.00 allowance.
- The declared round cap was USD 1.90; the declared per-request price cap was USD 0.0919.

**Subscriptions (OpenAI, Anthropic):**
- 36 requests completed, with token usage saved. The two failed OpenAI requests are listed in §8.
- Dollar invoices are unreported, not measured as zero.

**Ledger:** usage-ledger journal entries run through `#550`. Model-request admission is **closed** and no reservation remains. No top-up, new route or Claude call was used.

## 10. Collection scope

**Run 1 used:**
- Statements, minutes and testimony in the window.
- 2004Q3–2007Q2 statements, as the L2 baseline.
- The known-level documents.
- FRED series, for the descriptive comparison track only.

**Before Will's 07:15 UTC message on run-1 scope:**
- The FOMC record collection had already run (07:04–07:12 UTC).
- It also holds 1976–1982 and other out-of-window records, plus transcripts and SEP material.
- Those files sit on disk unused by this run.

**After that message:** only the six testimonies and the known-level documents were fetched (07:19–07:20 UTC).

## 11. Comparison track (descriptive only)

Spearman correlations across 8 quarterly states:
- State mean narrow share against the mandate-loss proxy: +0.43.
- State mean broad share against the mandate-loss proxy: +0.17.
- Against the Taylor-1993 deviation: −0.31 (narrow) and −0.40 (broad).

With eight points none of these supports a claim. The track is outside the placement and is not an input to it.

## 12. What to refine before run 2 (in order)

1. **Scope of A for the Board's non-monetary duties** (§7). This is Will's decision and it changes both readings.
2. **Departure definition:** Will's choice between narrow and broad on the reliability figures in §2. Both are zero-inflated. Agreement on flagged units is the weak point under either.
3. **Segmentation coverage gate:**
   - Fix the projections-header defect.
   - Add a per-document role-coverage test that fails when a minutes document passes few or no candidate units.
4. **Direction:** the two scales collapsed toward one axis (r 0.77), with an empty local+output quadrant. Add anchored examples for each quadrant, or revisit whether "output" and "global" overlap in the descriptors. 41% of units remain unresolved.
5. **Height descriptors:**
   - The top pair (§2A vs longer-run goals) is unresolved.
   - Directives place above statements.
   - Both need descriptor work before the coarse check can be tightened.
6. **L2:** every verdict stays Unsigned until question turns and appearances are collected. That would mean collecting hearing transcripts and appearance counts, which needs a scope decision.
7. **State rule:** decide whether testimony between meetings should enter quarter-end states differently. Currently 5 of 6 hearings do not.
8. **Transport:** decide ex ante whether transport-only failures (timeout, overload) get one declared retry. Content failures stay final.
9. **Renderer:** a readable hypothesis table.

## Files

| File | Contents |
|---|---|
| `RESULT.json` | Primary analysis |
| `MAP-run1-PROVISIONAL.html` | Provisional map, served by the `real-data-maps` preview at `/run1/MAP-run1-PROVISIONAL.html` |
| `sensitivity-posthoc/REPAIRS.json`, `sensitivity-posthoc/RESULT-execution-repaired.json` | Post-hoc sensitivity |
| `execution/` | Every request, raw response and receipt |
| `RUN-LOG.txt` | Run log |
| `INPUT-FREEZE.json`, `HYPOTHESES.json`, `LAUNCH-AUTHORIZATION.json`, `ALLOCATION-VERIFIED.json` | Frozen inputs and authorization records |
