# Women's rights (not abortion) chronology: notes (agent-written 2026-11-09)

File: `womens_rights.csv`, US, 2016-01-01 to 2025-12-31: #MeToo and sexual violence, the Women's March, equal pay, the Equal Rights Amendment. Abortion and reproductive rights are left out. Built blind (no CCC, Trends or any protest or search series opened or searched).

## How it was built
- Events drafted from general knowledge of national coverage, then each checked against pages actually fetched. Perplexity (sonar-pro) was used only to find candidate URLs; every cited page was opened (fetched with curl) and kept only if it returned the page, mentioned the event's key terms, and either was published within -1 to +10 days of the event date or stated the event's month and day. Up to three sources per row, official (.gov) pages first, then known national outlets.
- `status`: established = an official page, or two independent outlets, passed that check; reported = one outlet only.

## Independent chronologies checked (`in_independent_chronologies`)
1. Wikipedia "MeToo movement" (wikitext fetched 2026-11-09)
2. Wikipedia "Timeline of women's legal rights in the United States (other than voting)", 21st-century section
3. Wikipedia "Equal Rights Amendment"
4. Wikipedia "Weinstein effect"
5. Vox, "The #MeToo movement and its evolution, explained" (2018-10-09); it ends in October 2018, so later rows are "no" by construction

Method: a distinctive pattern per event was searched in each text; a "yes" needs the match to sit near the event's date (month and day, or month and year; for non-timeline pages, the year within about 150 characters). Matches that only met the loose year rule were read by hand and set to "no" where they referred to something else (e.g. a 2019 Women's March photo caption is not a listing of the march). "No" means not found by this check, not proof of absence.

## Judgment calls
- Published allegations and exposés (Carlson suit, IndyStar on Nassar, Access Hollywood tape, Fowler, NYT and New Yorker on Weinstein, Moore, Franken, Ford, Miami Herald on Epstein, Surviving R. Kelly, Boylan, the AG's Cuomo report, Cassie's suit, the Combs video) are `trigger_video_or_leak`; the allegations themselves are not stated as established, only that they were published.
- Verdicts and sentences (Turner, Nassar, Cosby, Weinstein, Kelly, Maxwell, Carroll, Combs) are typed `trigger_ruling_or_law` as court decisions. Arrests and firings (Weinstein surrender, Epstein and Combs arrests, Lauer firing, Cuomo resignation) are `other`, because they are not rulings and not actions against the constituency.
- The Kavanaugh hearing (2018-09-27) and confirmation (2018-10-06) are `other`: a Senate hearing and vote fit none of the trigger definitions. Ford's published allegation (2018-09-16) is the trigger row.
- #MeToo going viral (2017-10-15) and the marches are `protest_wave`. The People's March (2025-01-18) is included as the Women's March successor.
- Biden's ERA statement (2025-01-17) is `other`: it had no legal effect; the Archivist had said the amendment could not be certified.
- Nevada's ratification is dated 2017-03-20, when the Assembly completed it (LA Times, dated that day).
- Epstein rows are included as sexual-violence events of national coverage; drop them if the test wants women's-rights policy only.

## Could not verify / left out
- The IndyStar Nassar report (2016-09-12) has one passing source (CBS News, status reported); the IndyStar page itself was not found or fetched.
- The 2024 Title IX rule (2024-04-19) had one source from its own search; it reuses the sources found for the same rule in `lgbtq.csv`.
- Some sources are later articles that state the event's date rather than same-day reports; a few rows (e.g. EEO-1 pay data, Florida-style legal summaries) rely partly on law-firm client alerts.
- Britannica's #MeToo entry (refused fetch) and the Chicago Tribune #MeToo timeline (page body did not load) could not be used. Firecrawl credits were exhausted.
- Left out: the Paycheck Fairness Act votes (2019, 2021) and other bills that failed without a recorded national trigger, the Depp v. Heard verdict, and individual accusations against people not listed here.
