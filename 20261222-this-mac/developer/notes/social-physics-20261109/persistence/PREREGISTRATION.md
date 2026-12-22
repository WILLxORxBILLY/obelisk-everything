# Pre-registration: does organisational persistence make the law generalize? (agent-written 2026-11-09; WITHDRAWN at Gate C, 2026-11-09, never run)

**Withdrawn.** Billy, 2026-11-09, asked "Withdraw the frozen test and pre-register the new spatial model?", answered "Yes, both". Reasons: `ml_pipeline/PIPELINE.md`, section "Withdrawn at Gate C". Successor: `../spatial/PREREGISTRATION.md`.

Billy, 2026-11-09: "persistence could be tracked by google trends and NGO activity i think", then "ok but how do you ensure that this generalizes and that we're not just sitting here cherrypicking for one use case?", then "alright give it a go".

Written before any weekly data, episode or chronology for the five test movements has been built or looked at. **What the author has already seen of them:** total CCC event counts matching rough topic words, and their first and last years (climate about 10,600 events, labour about 13,100, trans and LGBTQ about 12,600, anti-Asian hate about 760, women's rights about 1,000; 2017–2026). Nothing weekly. **Seen and used for design:** BLM, including the BLM NGO series (`ngo_activity.py`) and the playground page. BLM is the training set; nothing in this test is scored on BLM.

Nothing below may change once the test data exist. Any later analysis is labelled exploratory. Bugs found in data construction may be fixed only at step 0 (below), before any model or baseline is run on the test movements; after step 0, fixes go in a written amendment and both runs are reported.

## 1. Test movements (never used for fitting or testing)
1. **Climate**
2. **Labour**
3. **Trans and LGBTQ rights**
4. **Anti-Asian hate**
5. **Women's rights other than abortion** (#MeToo, Women's March, sexual violence, equal pay)

Window: 2017-01-02 to 2025-12-22, Crowd Counting Consortium (CCC), already on disk. The four movements of the last test (gun, abortion, immigration, Israel–Palestine) are not reused: their outcomes have been seen.

## 2. Data rules, fixed now

**Movement events.** A CCC event belongs to a movement when its claims text matches the movement's pattern (case-insensitive) and does not match its exclusions. Side comes from the CCC valence field: valence 0 or 1 is the movement's; valence 2 is opposing (countermovement). This is the BLM rule; the last test's claims-text side rules are dropped because they were a source of bugs.

| Movement | Pattern | Excluded if claims also match |
|---|---|---|
| Climate | `climate\|fossil fuel\|green new deal\|global warming\|sunrise movement\|fridays for future\|extinction rebellion\|\bcoal\b` | — |
| Labour | `\bunions?\b\|\bstrikes?\b\|striking workers\|collective bargaining\|minimum wage\|fight for (\$)?15\|workers'? rights\|labou?r rights` | `hunger strike\|climate strike\|student strike\|rent strike\|general strike for (palestine\|gaza)` |
| Trans and LGBTQ | `\btrans\b\|transgender\|lgbt\|queer\|gay rights\|same-sex\|marriage equality\|\bpride\b` | `white pride\|proud boys` |
| Anti-Asian hate | `asian hate\|anti-asian\|stop asian\|aapi\|asian americans?` | — |
| Women's rights | `women'?s march\|me ?too\|sexual (assault\|harassment\|violence)\|violence against women\|equal pay\|equal rights amendment` | `abortion\|roe\|reproductive\|dobbs\|planned parenthood` |

**Multi-issue events** (claims matching two or more of the five patterns, or the BLM pattern of `dynamics-test/ml_pipeline/01_eda.py`) are excluded from every movement. Counts: weekly, log(1 + x).

**NGO activity (lagged).** The `ngo_activity.py` construction applied to each movement's own events: distinct named organisations (not generic crowd labels) at the movement's events in the 8 weeks ending the week **before** the forecast origin. Scale: log(1 + count) divided by the movement's own running maximum up to that week (causal: no later data). Organiser field: `actors` (2017–2020), `organizations` (2021 on).

**CCC coding breaks.** CCC changed how organisers are recorded at 2021-01-01 and 2025-01-01. Episodes whose window (weeks −8 to +12) crosses either date are excluded from scoring, declared now.

**Attention (lagged).** Google Trends weekly interest, US web search, via the Supermetrics GT connector as for BLM, one term per movement: climate "climate change"; labour "labor union"; trans and LGBTQ "transgender"; anti-Asian hate "stop asian hate"; women's rights "sexual harassment". Value at the week before origin, divided by the series' running maximum. Pulled in 2017–2021 and 2021–2025 windows and joined on the overlap, as for BLM.

**Trigger chronologies.** Built per movement by agents who may not open CCC, Trends or any series. Same format and types as the last test: attack or killing, ruling or law, enforcement action, escalation, video or leak, each with dated sources and independent-chronology listings.

**Episodes.** Qualifying events: trigger types, status established, at least one independent-chronology listing; merged when under 2 weeks apart. Window −2 to +12 weeks around the week of the first event.

**Step 0: construction check, before any model runs.** For each movement, list the 5 largest weeks of the movement series and the 5 largest of its opposing series, and set them beside the chronology's events. A pattern may be corrected here only if a top week is plainly another movement's (as with "ice" in "police" last time). Corrections are written down with their reason. After step 0 the data are frozen.

## 3. The model, fixed now

The activation network of `PROOF-DYNAMICS.md` and `blm-dynamics.html`, unchanged: cells E, S, I, O, C, the directed loop weights, θ 5, g 8, τ_v 5, the cell time constants, one network time unit per week. Each qualifying chronology event pushes the outside cell E with size 4 for one week. Plus two slow variables:

- **Organisational capacity K:** τ_K·K′ = κ·O·M − K. Protest builds organisations, at a rate limited by resources M; organisations decay over τ_K weeks.
- **Resources M (the wear-down):** τ_M·M′ = (1 − M) − c·O·M, with τ_M = 26 weeks. Sustained protest uses up money, volunteers and energy, which recover over about half a year. This is what stops the lock-on the BLM playground showed: without it, organisations and protest feed each other forever.
- **Drives:** K pushes the inside and output cells with β·K. Attention pushes the outside cell with β·A, with the same β, declared to save a parameter.

**At the forecast origin** (the end of week 0 of an episode), the model has run from 2016-01-04 on the movement's own chronology events. Up to the origin, K is set each week to the observed lagged NGO activity and A to the observed lagged attention (the data steer the state). After the origin, no data enter: K and M follow the law, A is held at its last value, and only chronology events dated on or before the origin act.

**Forecast:** protest events in weeks +1 to +12 = observed week 0 + G·(O(L) − O(0)), where O is output activation.

**Free parameters, fitted on BLM only, then frozen:**
- β ∈ {0, 2, 4, 6}, κ ∈ {2, 5, 10, 20}, τ_K ∈ {26, 52, 104} weeks, c ∈ {0, 0.5, 1, 2}: 192 combinations on this grid and no others.
- G by least squares for each combination.
- Fitting data: every BLM week from 2017-03-06 to 2024-12-23 used as a forecast origin (about 400 origins), mean squared error over weeks +1 to +12. Using every week, not only episodes, keeps 4 parameters from being fitted to about 15 episodes. BLM origins whose window crosses 2021-01-01 are dropped, as in the test.
- If the chosen β is 0, the persistence term is dead; the test still runs and is reported as such.

## 4. Baselines, fixed now
- **B1, stays put:** every week +1 to +12 equals week 0.
- **B2, plain regression:** for each lag L, (week L − week 0) = a_L + b_L·NGO + c_L·week 0 + d_L·attention, ordinary least squares, fitted on the same BLM origins and frozen. This is the test of whether the dynamics add anything beyond reading the same data.
- **B3, the old law:** the same network with β = 0 (no persistence), G refitted on BLM.

## 5. Hypotheses: one-sided, pooled over the five movements, Holm-corrected across the four at α = 0.05

- **H1, NGO activity predicts persistence (data only, no model).** Spearman ρ(lagged NGO activity at origin, persistence) > 0, with persistence = (mean of weeks +4..+12 − mean of weeks −2..−1) / (largest of weeks 0..+3 − mean of weeks −2..−1), for rises above 0.05. Permutation p, 10,000 permutations.
- **H2, persistence improves the law.** Per-episode mean squared error over weeks +1 to +12: the law with persistence is below B3 in more episodes than not. One-sided sign test, ties excluded.
- **H3a, the law beats stays-put.** The same test against B1.
- **H3b, the law beats the plain regression.** The same test against B2.

**Generalizes:** a hypothesis generalizes only if its pooled Holm-corrected p is below 0.05 **and** its effect points the same way in at least 4 of the 5 movements. Movements with fewer than 5 scored episodes are reported but do not count toward the 4. **The claim that the law with persistence generalizes needs H3a and H3b both to generalize.** Beating its own old version (H2) is not enough.

**Reported, not tested:**
- Free-running lock-on: the share of weeks, 2017–2025, in which the law without data steering keeps output above 0.5, beside the share in which observed protest is above its own 75th percentile.
- Every hypothesis per movement.
- The same tests for opposing events (countermovement), exploratory.

## 6. Order of work, with Billy's gates
1. **Gate A (this document)**, plus a yes to the five Trends pulls through Supermetrics (10 queries, two windows each; no file downloads).
2. Blind chronologies (agents; no series).
3. Step 0 construction check. Data frozen.
4. **Gate B:** the BLM fit (192 combinations plus the two baselines) is shown before it runs.
5. Fit on BLM, freeze, run the test once.
6. **Gate C**, then the report, with failures stated plainly.
