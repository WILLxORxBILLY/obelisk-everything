# Pre-registration: do the BLM findings generalize to movements the model has never seen? (agent-written 2026-11-08)

Billy, 2026-11-08: "I want you to work until you find robustness that generalizes and don’t come back to me with caveats or mistakes. And fucking prove it".

Written before any data for these movements was built or looked at. Nothing below may change after the data exist; any later analysis is labelled exploratory.

## Movements (unseen: no BLM fitting used them)
1. **Gun violence prevention:** protests after mass shootings.
2. **Abortion rights:** protests after court rulings and laws.
3. **Immigration:** protests against enforcement actions and policies.
4. **Israel–Palestine:** protests after escalations.

Window 2017-01-02 to 2025-12-22: the Crowd Counting Consortium (CCC) covers it, and it is already downloaded.

## Data rules, fixed now
- **Trigger chronology per movement:** built by agents who may not open any series. It covers trigger events (attacks or killings, court rulings, laws or executive actions, enforcement actions, escalations) with dated sources and the independent-chronology listings, in the same format as the BLM chronology.
- **Episodes:** qualifying events (trigger types, status established, at least one independent-chronology listing), merged when under 2 weeks apart. The same rule as BLM.
- **Movement protest events (output):** CCC events whose claims match the movement's declared pattern (below) and whose valence is not the opposing side's. Counted weekly, log(1 + x).
- **Opposing events (counter):** CCC events matching the movement's pattern with the opposing valence:
  - gun: claims for gun rights;
  - abortion: anti-abortion claims;
  - immigration: claims for enforcement or restriction;
  - Israel–Palestine: pro-Israel claims.

  Counted the same way.
- **Claims patterns,** applied to the claims text, case-insensitive:
  - gun: `gun|firearm|shooting|second amendment|2a|nra|assault weapon`;
  - abortion: `abortion|roe|reproductive|pro-choice|pro-life|planned parenthood|dobbs`;
  - immigration: `immigra|ice\b|deport|daca|refugee|asylum|border|migrant|travel ban|muslim ban`;
  - Israel–Palestine: `palestin|gaza|israel|zionis|ceasefire|hamas|west bank`.
- **Side, read from the claims text only** (no reliance on the CCC valence, which is partisan):
  - gun: opposing = `for gun rights|second amendment rights|against gun control|2a`;
  - abortion: opposing = `against abortion|pro-life|for life|anti-abortion|for overturning roe`;
  - immigration: opposing = `for (immigration )?enforcement|for border (wall|security)|against (illegal )?immigration|for deport`;
  - Israel–Palestine: opposing = `for israel|in support of israel|against hamas|pro-israel|against antisemitism`.

  Every other matched event is the movement's.
- **Outside load:** the same declared jobless-claims load as the BLM tension test (`../tension-test/ml_pipeline/load_series.csv`).

## Frozen from BLM
- **Tension:**
  - priming = the sum over the movement's own earlier qualifying events of e^(−weeks/52), counting events more than 1 week before;
  - load = the jobless-claims load index (log ratio of the 4 weeks before to the prior 52);
  - tension = z(priming) + z(load), standardised across that hypothesis's pooled episodes, using predictors only.
- **Outcomes,** for protest events, as for BLM:
  - rise = the largest of weeks 0..+3 minus the mean of weeks −2..−1;
  - persistence = (the mean of weeks +4..+12 minus the pre-level) / rise, for rise > 0.05.
- **The law:** undirected, size 4, lag-scale 1. Tension normalised part by part with logistic(z priming + z load) × 0.95 × 2.412. Its protest gain is frozen at the BLM training value. Forecast weeks +1..+12 from the end of week 0.

## Hypotheses: one-sided, pooled over the four movements, Holm-corrected across H1-H4 at α = 0.05
- **H1, the countermovement lags.** Among episodes where both series rise, opposing events peak after the movement's events more often than before. Sign test, ties excluded.
- **H2, tension predicts size.** Spearman ρ(tension, rise) > 0. Permutation p, 10,000 permutations.
- **H3, tension predicts persistence.** Spearman ρ(tension, persistence) > 0. Permutation p.
- **H4, the law beats persistence.** Over all scored episode-weeks of protest events, the law's mean squared error is below persistence's. Paired test over episodes: a one-sided sign test on per-episode error differences.

**Per movement:** each hypothesis is also reported for each movement separately, as a robustness check. A claim counts as generalizing only if the pooled test passes after Holm correction and the effect has the same sign in at least 3 of the 4 movements.

## Amendment 1, 2026-11-08: data-construction bugs found after the first run (agent-written)

The first run's results are recorded in `ml_pipeline/PIPELINE.md` and stand as the result of the pre-registration as written. A sanity check made after that run (which weeks each movement's series peaks in) found three construction bugs:
- the immigration pattern `ice\b` also matches "police" and "justice", so the George Floyd protests of June 2020 became immigration's largest weeks;
- the gun pattern `shooting` matches police shootings (BLM protests);
- multi-issue protests (for example the "No Kings" days) are counted for every movement they mention.

**Corrections, mechanical and fixed before the corrected run.** Hypotheses, outcomes, frozen settings and pass rules are unchanged.
1. **Immigration:** `ice\b` becomes `\bice\b` (whole word).
2. **Gun:** `shooting` becomes `mass shooting|school shooting|shooting victims|gun violence`. Claims mentioning `police` are excluded from the gun channel.
3. **Multi-issue events:** an event whose claims match the patterns of two or more of the four movements, or match the BLM pattern of the first run, is excluded from every movement's channels.

Both runs are reported. The corrected run is the valid measurement; the first run shows what the bugs did.
