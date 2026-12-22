# B2: public weekly series for the background state, 2012-2025

Agent-written 2026-11-08. Strand B2 of pass 6 (`BRIEF.md` in this folder). Nothing was downloaded. File sizes come from HTTP HEAD requests, which return the size without the body. Two small metadata calls were also made: a Hedonometer API record count, and a one-month GDELT timeline probe to see how far back the API reaches. Each source is marked **full** (page read), **section** (the relevant part read), **abstract**, or **memory** (not opened this pass; check before relying on it).

The 31 episodes run from 2012-02-26 to 2025-07-21 (`event-study/ml_pipeline/episodes.csv`). Fifteen start before 2017. Ten fall in the Household Pulse window. One (2025-07-21) falls after the Hedonometer stopped. These counts decide which series can carry a term "for every episode".

## 1. Answer

Three free series cover every one of the 31 episodes at weekly or finer resolution, need no key for a one-file download, and are not plausibly caused by the protests:
- **weekly initial unemployment claims** (FRED `ICSA`, with continuing claims `CCSA`);
- the **daily news-based Economic Policy Uncertainty index** (FRED `USEPUINDXD`, or the source file `All_Daily_Policy_Data.csv`);
- the **VIX** (FRED `VIXCLS`).

Claims are the best match for "available": they count people pushed out of routine with time on their hands. Peer-reviewed work ties sudden job loss to 2020 BLM attendance across 491 commuting zones, and not to other protests of that time. Uncertainty and VIX match "anxious" or "activated" and are built from newspapers and option prices, not from protest coverage. The Weekly Economic Index (`WEI`) is a good fourth choice, a composite of disruption that also covers every episode, but it partly contains claims. Several series on the list fail the test:
- **Household Pulse anxiety** covers only 10 of 31 episodes, and is itself raised by the Floyd killing.
- **Google COVID mobility** covers 9.
- **The Hedonometer** stops on 2023-05-26 and is moved by the protests.
- **GDELT DOC volume** reaches back only to 2017 (16 of 31).
- **Media Cloud** needs an account.
- **Monthly sentiment** (Michigan, Gallup after mid-2017) is too coarse for a weekly law.

A background term built from these series is close to a COVID-period marker in this sample, because almost all of its variance across the 31 episodes comes from 2020-2021. Section 4 sets out how to test it honestly.

## 2. Established results

| Result | Size | Source (mark) |
|---|---|---|
| Sudden employment loss is positively and significantly associated with BLM protest attendance in 2020. The association is not seen for other protests of the same period. | 491 US commuting zones (coefficient not read) | Habr et al. 2025, *Socius*, doi 10.1177/23780231251328799 (abstract) |
| Stricter COVID measures raised protest incidence, but only in counties with high pre-pandemic inequality; mostly through worse economic conditions. Weekly county data. | DiD and IV, weekly; size not read | Iacoella et al. 2024, *J. Conflict Resolution*, doi 10.1177/00220027241296045 (abstract) |
| The pandemic's suffering raised empathy, which with "systemic racism" framing raised non-Black participation in 2020. Alternatives ruled out: having no other outlets, protest against Trump. | County and individual level; size not read | Wimmer et al. 2025, *Mobilization*, doi 10.17813/1086-671x-30-2-113 (abstract) |
| In the week after Floyd's death, anger and sadness reached unprecedented levels (Gallup). In Household Pulse, anxiety and depression rose more among Black Americans. **So Pulse anxiety is partly an outcome of the trigger, not a pure background.** | Gallup 117,568 responses; Pulse 409,652 responses; about 900,000 additional Black Americans screening positive for depression | Eichstaedt et al. 2021, *PNAS*, doi 10.1073/pnas.2109139118, corrected 2021-11-17 (abstract) |
| Daily EPU method: share of articles with uncertainty, economy and policy terms, normalised by total articles. | — | Baker, Bloom & Davis 2016, *QJE*, doi 10.1093/qje/qjw024 (memory for method; page section for the daily file) |
| WEI: common component of 10 daily and weekly real-activity series, scaled to four-quarter GDP growth | — | Lewis, Mertens, Stock (& Trivedi) 2021, *J. Applied Econometrics*, doi 10.1002/jae.2873 (FRED notes, section) |
| News sentiment index: lexical sentiment of economics articles in 24 US papers | — | Shapiro, Sudhof & Wilson 2022, *J. Econometrics*, doi 10.1016/j.jeconom.2020.07.053 (SF Fed page, section) |
| Geopolitical risk index from newspaper counts | — | Caldara & Iacoviello 2022, *AER*, doi 10.1257/aer.20191823 (memory) |
| Hedonometer method (labMT word happiness, Twitter) | — | Dodds et al. 2011, *PLoS ONE*, doi 10.1371/journal.pone.0026752 (abstract) |

All nine DOIs were checked with check_references: 9 of 9 found, none retracted, Eichstaedt et al. carries a correction. No effect size from these papers is quoted beyond what the abstracts state.

## 3. Candidates

Columns: **cov** = episodes covered at weekly or finer resolution (of 31); **indep** = independence from the protests (H high, M medium, L low); **fit** = plausibility as activated, anxious or available in the law's terms.

### 3a. Ranked table

| Rank | Series | What it measures | Coverage and frequency | cov | indep | fit | Law mechanism (§5 terms) |
|---|---|---|---|---|---|---|---|
| 1 | **FRED `ICSA`** (and `CCSA`) | new unemployment insurance claims, SA (continuing claims = insured unemployed) | weekly, week ending Saturday; 1967 to now (start: memory; latest seen 2026-10-31) | 31 | H | available: time freed, routine broken, grievance | lowers θ (availability), and `CCSA` adds a lasting floor while it stays high |
| 2 | **`USEPUINDXD`** / `All_Daily_Policy_Data.csv` | daily share of US newspaper articles on economic policy uncertainty | daily, 1985 to now; last 30 days revised daily | 31 | H-M | anxious or uncertain | raises gain or input u_E (a primed outside cell) |
| 3 | **FRED `VIXCLS`** | 30-day implied S&P 500 volatility ("fear") | daily close, 1990 to now (start: memory) | 31 | H | anxious (financial) | raises gain or lowers θ, short-lived |
| 4 | **FRED `WEI`** (Dallas Fed file) | composite real activity (10 series; includes claims) | weekly, 2008-01-05 to now (section) | 31 | H | shock and disruption of routine | lowers θ; sustained negatives act as a floor |
| 5 | **FRED `STLFSI4`**, **`NFCI`** | financial stress or conditions | weekly ending Friday; STLFSI from late 1993 (page), NFCI from 1971 (memory) | 31 | H | anxious (financial) | like VIX, smoother |
| 6 | **SF Fed Daily News Sentiment** | sentiment of economics news | daily, 1980 to now, updated weekly | 31 | M (protest-era economics coverage can be negative) | anxious or gloomy | raises input |
| 7 | **Google Trends** ("anxiety", "panic attack", "unemployment", "file for unemployment") via Supermetrics `GT` | relative US search interest | weekly only in windows of 5 years or less; chain the windows | 31 if chained | M for "anxiety" (Floyd raised anxiety); H for "unemployment" | anxious or available, at the individual level | lowers θ |
| 8 | **Hedonometer `en_all`** | average word happiness, English tweets (worldwide, not US-only) | daily, 2008-09-09 to 2023-05-26 (API) | 30 | **L**: protest discourse moves it directly | mood | — |
| 9 | **Gallup Economic Confidence** | economic conditions plus outlook | daily or weekly tracking to 2017-07-31, then monthly (section) | 17 weekly | H | anxious (economic) | raises input |
| 10 | **UMich `UMCSENT`** | consumer sentiment | monthly, 1978 to now | 31 monthly only | H | anxious (economic) | slow floor only |
| 11 | **Daily GPR** (Caldara-Iacoviello) | geopolitical risk in news | daily, 1985 to now | 31 | H | low for a domestic movement | weak |
| 12 | **GDELT DOC 2.0 `timelinevol`** | share of monitored online news matching a query | 15-minute to daily, 2017-01-01 onward | 16 | **L** if the query touches protests; M for economic or COVID terms | attention saturation | input or competition for attention |
| 13 | **Household Pulse anxiety (GAD-2)** | % of adults with anxiety symptoms | biweekly to monthly, 2020-04-23 to 2024-09-16 | 10 | **L** (Eichstaedt 2021) | anxious | — |
| 14 | **Google COVID mobility** | visits by place type vs a Jan-Feb 2020 baseline | daily, Feb 2020 to 2022-10-15 | 9 | M (protests change visits too) | disruption of routine | lowers θ |
| 15 | **Media Cloud** | story counts over time by collection | daily; search reported back to June 2020 only (2024 note, unverified) | about 9 | L if it is about protests | attention | — |
| — | **Twitter Economic Uncertainty (TEU)** | uncertainty tweets | daily, from June 2011; updates stopped (end date not given on page) | not settled | M | anxious | — |

### 3b. Access details

**1. Initial and continuing claims (`ICSA`, `CCSA`).**
- Source: US Employment and Training Administration, *Unemployment Insurance Weekly Claims Report*, via FRED.
- Pages: https://fred.stlouisfed.org/series/ICSA and https://fred.stlouisfed.org/series/CCSA.
- Download, no key: `https://fred.stlouisfed.org/graph/fredgraph.csv?id=ICSA` (and `id=CCSA`). HEAD returned content-length 0, which means the file is streamed and its size cannot be listed; it is small (one row per week since 1967).
- FRED's API (`api.stlouisfed.org/fred/series/observations`) needs a free API key (memory). The CSV link does not.
- Licence: FRED tags the series "Public Domain: Citation Requested" (full).
- Not seasonally adjusted variants: `ICNSA` and `CCNSA` (memory).
- Note: the 2020 values are about 25 times their 2019 level (memory), so use log or z-score against 2012-2019.

**2. Economic Policy Uncertainty, daily US.**
- FRED: https://fred.stlouisfed.org/series/USEPUINDXD ("Public Domain: Citation Requested").
- Source file: https://www.policyuncertainty.com/media/All_Daily_Policy_Data.csv, 250,819 bytes, last modified 2026-11-09. Licence on the source page: CC BY 4.0 (section).
- No key.
- Built from NewsBank Access World News, which grew from under 100 papers (1985) to over 2,000 (2020) and is normalised by total articles.
- Independence check: the term set is economy plus policy plus uncertainty, not protest. In May-June 2020, though, coverage of unrest could co-mention policy uncertainty. A sensitivity check is to compare the episode-week value with the value 1-3 weeks before the trigger (the pre-trigger value cannot be caused by the protest).

**3. VIX (`VIXCLS`).**
- Page: https://fred.stlouisfed.org/series/VIXCLS.
- CSV: `https://fred.stlouisfed.org/graph/fredgraph.csv?id=VIXCLS`, 161,867 bytes.
- Copyright Chicago Board Options Exchange, reprinted with permission. Cite it; redistribution of the raw series is restricted (full, notes).
- No key.

**4. Weekly Economic Index (`WEI`).**
- Page: https://fred.stlouisfed.org/series/WEI.
- Source file: https://www.dallasfed.org/-/media/documents/research/wei/weekly-economic-index.xlsx, 80,284 bytes.
- Updated Thursdays around 10:30 CT. The Dallas Fed has published it since Dec 2023; the NY Fed page now points there.
- FRED tags it "Public Domain: Citation Requested". No key.

**5. Financial stress (`STLFSI4`, `NFCI`).**
- Pages: https://fred.stlouisfed.org/series/STLFSI4 and https://fred.stlouisfed.org/series/NFCI.
- NFCI CSV is 51,604 bytes; the STLFSI4 CSV is streamed (size not listable).
- Both are tagged "Copyrighted: Citation Required". No key for the CSV.

**6. Daily News Sentiment Index.**
- Page: https://www.frbsf.org/research-and-insights/data-and-indicators/daily-news-sentiment-index/.
- File: https://www.frbsf.org/wp-content/uploads/news_sentiment_data.xlsx, 419,150 bytes (the page says 377 KB; the HEAD figure is newer).
- Covers 24 papers via Factiva. Terms: "Site Policies" link, not read. No key.

**7. Google Trends via Supermetrics.**
- The Supermetrics connector `GT` (Google Trends) is live in this session with authentication NOT_REQUIRED. It was checked with `data_source_discovery` and `field_discovery`; no query was run.
- Report type `InterestOverTime`. The search term goes in `ds_accounts` as free text. Settings are `country` (`US`, or a state such as `US-MN`, or a DMA code) and `search_type` (web, news, images, youtube, froogle). Dimensions are `date`, `yearWeek`, `yearWeekIso` and `search_term`; the metric is `interest`.
- The `Suggestions` report returns topic codes. Topics (for example the "Anxiety" topic) are steadier than raw strings. Get the codes from `Suggestions` rather than guessing.
- Weekly limit: Google returns weekly points only for ranges of about 5 years or less. Longer ranges come back monthly; under about 9 months, daily (secondary sources; Google's FAQ gives no exact cut-offs). The alpha Google Trends API is a rolling 1,800-day window, so it cannot reach 2012 (Google blog, section).
- Query design for 2012-2025:
  - Use four overlapping US windows: 2012-01-01..2016-12-31, 2015-01-01..2019-12-31, 2018-01-01..2022-12-31, 2021-01-01..2025-12-31.
  - Put the same stable anchor term in every query (up to 5 terms share one scale) next to the target terms.
  - Rescale each window to the previous one by the ratio over the overlap years.
  - Repeat each pull 3-5 times on different days and average, because Trends samples.
  - Set `country=US`, report `InterestOverTime`, fields `date`, `search_term`, `interest`.
- Untested here: whether Supermetrics passes Google's weekly granularity through unchanged. Check the returned row count, which should be about 260 per window.
- Terms: Google Terms of Service.
- Independence: "unemployment", "file for unemployment" and "stimulus check" are not protest outcomes. "Anxiety" and "panic attack" may be partly raised by the trigger (Eichstaedt 2021), so use the 1-3 weeks before the trigger.
- The pipeline already holds Trends pulls under `raw/trends` (not opened, per the brief).

**8. Hedonometer.**
- API, no key: `https://hedonometer.org/api/v1/happiness/?format=json&timeseries__title=en_all&date__gte=YYYY-MM-DD&limit=1000`.
- Coverage from the API: 5,367 daily records, 2008-09-09 to 2023-05-26. Nothing is returned after 2024-06-01, and the last record found is 2023-05-26.
- Licence: CC BY-NC-SA 4.0 (api page, full).
- Twitter Decahose, worldwide English; there is no US-only daily series.
- It fails independence: the protests and their coverage directly lower the word-happiness score (memory: the Floyd protest week was reported as the series' lowest point; unverified here). It also misses the 2025 episode.

**9. Gallup Economic Confidence.**
- Daily tracking ended 2017-07-31 ("will no longer routinely measure economic confidence on a daily basis", Gallup note via search, section). After that it is monthly.
- Story pages: https://news.gallup.com/poll/151550/gallup-daily-economic-confidence-index.aspx.
- Raw microdata are in Gallup Analytics, which is a paid subscription (memory). Only published weekly averages are free.

**10. Michigan Consumer Sentiment.**
- FRED: https://fred.stlouisfed.org/series/UMCSENT (monthly, copyright Surveys of Consumers, one-month delay on FRED).
- Source CSV: https://www.sca.isr.umich.edu/files/tbmics.csv, 12,263 bytes. No key.
- Monthly only, so it is a slow floor, not a weekly term.

**11. Daily Geopolitical Risk.**
- Page: https://www.matteoiacoviello.com/gpr.htm.
- File: https://www.matteoiacoviello.com/gpr_files/data_gpr_daily_recent.xls, 3,276,288 bytes, last modified 2026-11-04.
- Cite the AER paper and the download date. No key.

**12. GDELT DOC 2.0.**
- Base: `https://api.gdeltproject.org/api/v2/doc/doc?query=...&mode=timelinevol&format=csv&startdatetime=YYYYMMDDHHMMSS&enddatetime=...`.
- No key. Rate limit is one request per 5 seconds; it was hit in this pass.
- A Jan 2018 probe returned daily "Volume Intensity". The documented floor is 2017-01-01, so the 15 pre-2017 episodes are not covered.
- GDELT's TV API (Internet Archive TV News, from 2009; memory) is the only GDELT route back to 2012.
- Use it only for non-protest topics (for example COVID or economy volume, as competition for attention). Volume on protest terms is the outcome, not a background.

**13. Household Pulse anxiety.**
- data.cdc.gov dataset `8pt5-q6wp` ("Indicators of Anxiety or Depression Based on Reported Frequency of Symptoms During Last 7 Days"), https://data.cdc.gov/Health-Statistics/8pt5-q6wp.
- Metadata: 16,794 rows, 2020-04-23 to 2024-09-16, Public Domain U.S. Government.
- The survey moved into HTOPS from 2025 (Census page, section). The reference period changed from 7 days to 2 weeks on 2021-07-21.
- Coverage problem: there is no observation before Floyd, so it cannot be a background for the Floyd episode itself. It is also moved by the trigger.

**14. Google COVID mobility.**
- Global_Mobility_Report.csv: https://www.gstatic.com/covid19/mobility/Global_Mobility_Report.csv, 1,144,240,623 bytes (about 1.1 GB), last modified 2022-10-18.
- No updates after 2022-10-15. Google Terms of Service. No key.

**15. Media Cloud.**
- Requires a registered account and an API key (client docs, section). Search depth was reported in 2024 as back to June 2020 (search snippet; unverified).
- Not usable for 2012-2019.

**TEU (Twitter Economic Uncertainty).**
- Page: https://www.policyuncertainty.com/twitter_uncert.html. Licence CC BY 4.0. Updates stopped after Twitter/X academic API access was removed.
- The guessed file URL returned 404. Use the page's own link.

## 4. How to test

**Construction.** For each episode, take the background value b in the weeks **before** week0: the mean of weeks −3..−1, aligned from Saturday-ending FRED weeks to the pipeline's Monday weeks. Express it as a z-score against 2012-2019. Using pre-trigger weeks removes reverse causation for every series.

**Entry into §5.** Add one declared parameter λ in one of these forms:
- (i) threshold θ_e = θ − λ·b (availability);
- (ii) constant input floor u_E += λ·b over the response window (a lasting floor);
- (iii) slower recovery g_e = g·(1 − λ·b).

Choose one form before fitting; the test is λ > 0 and better error than the law without λ.

**Sample.**
- 31 episodes. The holdout of 5 has already been scored at Gate D, so it is no longer untouched; leave-one-episode-out over all 31 is the fair in-sample check.
- With claims, about 7 episodes sit in high-b weeks: 2020-03-13 at the onset, 2020-05-25, 2020-09-23 and the 2021 episodes as claims fall. The other 24 sit near b ≈ 0. So λ is identified almost entirely by 2020-2021, and the result says little until episodes outside COVID are added.

**Natural contrasts inside the sample.**
- Arbery (2020-02-23) comes before the shock.
- Breonna Taylor (2020-03-13) comes at the shock onset with little immediate protest.
- Floyd (2020-05-25) comes at the peak of claims.
- A background-only term would wrongly predict a large Taylor surge. Pass or fail there is informative.

**Out of sample.**
- **Other US movements on the same series**, all covered by claims, EPU and VIX: March for Our Lives 2018, Dobbs 2022, the 2017 Women's March, 2025 immigration-enforcement protests. These need episodes drawn from a protest event source by the same declared rule. Size depends on the rule; on the order of 10-30.
- **Other countries:** EPU has daily or monthly country indices (policyuncertainty.com; memory). Pair them with weekly protest counts from ACLED (account needed, memory) for George Floyd solidarity protests in about 40+ countries in June 2020 (memory). Within-2020 cross-country variation in lockdown and job loss gives a second test of λ.
- **Future episodes:** fix λ now, record it with a date, and score each new trigger as it comes.

## 5. What would make it wrong

- λ comes out at or below zero, or adding b does not lower leave-one-out error.
- The Taylor episode (high b, no surge) is predicted to surge, which would mean b without a salient trigger does nothing and the effect is an interaction, not a level.
- The 2020 effect vanishes once a single 2020 dummy is included. Then b is just a COVID marker, and the data cannot tell background from any other 2020 cause (video virality, election year, lockdown-specific free time).
- The pre-trigger and post-trigger values of b differ sharply in 2020. For EPU or Trends "anxiety", that would mean contamination.
- High-b episodes outside BLM (other movements, other countries) show no amplification. Habr et al. found the job-loss link only for BLM, not for other 2020 protests, which already warns that b may act only together with a specific grievance.

## 6. Sources

| Source | URL | Mark |
|---|---|---|
| FRED ICSA | https://fred.stlouisfed.org/series/ICSA | full (start date memory) |
| FRED CCSA | https://fred.stlouisfed.org/series/CCSA | full (start memory) |
| FRED VIXCLS | https://fred.stlouisfed.org/series/VIXCLS | full (start memory) |
| FRED WEI; FRED table | https://fred.stlouisfed.org/series/WEI; https://fred.stlouisfed.org/data/WEI | full; section (start 2008-01-05 via search) |
| Dallas Fed WEI | https://www.dallasfed.org/research/wei | full |
| NY Fed WEI | https://www.newyorkfed.org/research/policy/weekly-economic-index | full |
| FRED USEPUINDXD | https://fred.stlouisfed.org/series/USEPUINDXD | full |
| EPU US page | https://www.policyuncertainty.com/us_monthly.html | full |
| EPU TEU page | https://www.policyuncertainty.com/twitter_uncert.html | full |
| FRED STLFSI4, NFCI | https://fred.stlouisfed.org/series/STLFSI4, https://fred.stlouisfed.org/series/NFCI | full (NFCI start memory) |
| FRED UMCSENT | https://fred.stlouisfed.org/series/UMCSENT | full |
| SF Fed DNSI | https://www.frbsf.org/research-and-insights/data-and-indicators/daily-news-sentiment-index/ | full |
| GPR | https://www.matteoiacoviello.com/gpr.htm | section (page too large; via search) |
| Hedonometer about, API | https://hedonometer.org/about.html, https://hedonometer.org/api.html | full; dates from API count |
| GDELT DOC 2.0 | https://blog.gdeltproject.org/gdelt-doc-2-0-api-debuts/ | full (floor 2017 from blog; reach to 2018 confirmed by probe) |
| Google mobility | https://www.google.com/covid19/mobility/ | full |
| Census HPS | https://www.census.gov/programs-surveys/household-pulse-survey.html | full |
| CDC Pulse mental health; data.cdc.gov 8pt5-q6wp | https://www.cdc.gov/nchs/covid19/pulse/mental-health.htm | full; metadata via API |
| Gallup daily ECI note | https://news.gallup.com/poll/151550/gallup-daily-economic-confidence-index.aspx | section (via search) |
| Google Trends granularity | secondary pages via search; Google Trends API blog https://developers.google.com/search/blog/2025/07/trends-api | section |
| Supermetrics GT connector | MCP `data_source_discovery`, `field_discovery` | full (config only) |
| Media Cloud | https://www.mediacloud.org/documentation/search-api-guide; client docs | section |
| Habr et al. 2025 | doi 10.1177/23780231251328799 | abstract |
| Iacoella et al. 2024 | doi 10.1177/00220027241296045 | abstract |
| Wimmer et al. 2025 | doi 10.17813/1086-671x-30-2-113 | abstract |
| Eichstaedt et al. 2021 | doi 10.1073/pnas.2109139118 | abstract |
| Baker, Bloom, Davis 2016 | doi 10.1093/qje/qjw024 | memory (method) |
| Lewis, Mertens, Stock, Trivedi 2021 | doi 10.1002/jae.2873 | memory (FRED notes) |
| Shapiro, Sudhof, Wilson 2022 | doi 10.1016/j.jeconom.2020.07.053 | memory (page citation) |
| Caldara, Iacoviello 2022 | doi 10.1257/aer.20191823 | memory |
| Dodds et al. 2011 | doi 10.1371/journal.pone.0026752 | abstract |

Not checked this pass: Philadelphia Fed Partisan Conflict Index (monthly, political arousal), daily presidential approval series, AAII sentiment.
