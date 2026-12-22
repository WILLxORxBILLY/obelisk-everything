# Draft contract: does tension predict how long a surge lasts? (awaiting Gate A)

Agent-written 2026-11-08 on Billy's order "You need to find what the variable that would predict the Floyd aftermath is...". The model term is `../PROOF-DYNAMICS.md` §13. Everything below is fixed before any of the new data is downloaded.

**What this test is.** The event study's holdout (2022-2025) has already been used once, so this test on the same 31 episodes is exploratory. It can show whether tension is worth a confirmatory test; it cannot confirm. A confirmatory test needs episodes the model has not seen: future triggers, or other countries in 2020 (ACLED data; that needs an ACLED account, which only Billy can create).

**Unit.** The 31 episodes of the event study (`../event-study/ml_pipeline/episodes_windows.csv`), unchanged.

**Outcome: persistence.**
- For public attention (29 episodes) and protest events (19 episodes) separately: the mean of weeks +4 to +12 minus the pre-episode level, divided by the largest rise in weeks 0 to +3.
- Episodes with no rise (largest rise ≤ 0.05 on the log scale) are dropped and counted.

**Predictors, fixed now.**
1. **Priming:** a sum over earlier qualifying events from the chronology, by the event study's rule. Each event counts e^(−weeks before / 52), and only events more than 1 week before the episode count.
2. **Outside load:**
   - **Jobless claims:** the mean of weekly initial jobless claims (FRED ICSA) over the 4 weeks before the episode, as a log ratio to the mean of the preceding 52 weeks.
   - **Uncertainty:** the same construction for the daily Economic Policy Uncertainty index (FRED USEPUINDXD), averaged to weeks.
   - **Fear:** the same for the VIX (FRED VIXCLS).
3. **Tension:** priming plus each load, after standardising both across the 31 episodes. Equal weights, declared, not fitted.

**The tests, all declared now.**
- **Persistence:** Spearman rank correlation between each predictor and persistence, for each channel, with and without the Floyd episode. Only a positive correlation counts as support.
- **Peak size:** the same correlation with peak size, as a control. The theory predicts a weaker link there.
- **Pre-wave warning:** in the 26 weeks before the three largest episodes (by peak protest events), is the lag-1 autocorrelation of weekly public attention higher than in 26-week windows before the other episodes?
- **The law itself:** the event-study scoring (weeks +1 to +12, ratio to no response), comparing the law with tension against the law without it. Tension uses the declared η = 0.9, τ = 52 weeks, and load = the jobless-claims index scaled to 0.04 per week at its 2020 peak. Only the readout gains are refitted on training episodes. Reported for validation and, as exploratory only, for the already-used holdout.

**What would count against tension.**
- No positive rank correlation with persistence once Floyd is removed.
- Peak size correlating as strongly as persistence.
- The law with tension doing no better than the law without it.

**Data needed (each needs Billy's yes):**
- **FRED ICSA** (weekly initial claims): https://fred.stlouisfed.org/graph/fredgraph.csv?id=ICSA, public domain, under 100 KB.
- **FRED USEPUINDXD** (daily US Economic Policy Uncertainty): https://fred.stlouisfed.org/graph/fredgraph.csv?id=USEPUINDXD, CC BY 4.0 per the source, about 250 KB.
- **FRED VIXCLS** (daily VIX): https://fred.stlouisfed.org/graph/fredgraph.csv?id=VIXCLS, 161,867 bytes, CBOE copyright, cited.

- Gate A: approved 2026-11-08
  Billy, 2026-11-08, asked "Should I approve-and-run this test (Gate A plus those three downloads), or hold it?", answered: "Approve Gate A".
