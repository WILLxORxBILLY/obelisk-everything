# Anti-Asian hate chronology: notes (agent-written 2026-11-09)

File: `anti_asian.csv`, US, 2016-01-01 to 2025-12-31, built blind (no CCC, Trends or any protest or search series opened or searched).

## How it was built
- Events drafted from general knowledge of national coverage, then each checked against pages actually fetched. Perplexity (sonar-pro) was used only to find candidate URLs; every cited page was opened (fetched with curl) and kept only if it returned the page, mentioned the event's key terms, and either was published within -1 to +10 days of the event date or stated the event's month and day. Up to three sources per row, official (.gov) pages first, then known national outlets.
- `status`: established = an official page, or two independent outlets, passed that check; reported = one outlet only.
- No events were found before March 2020 that drew national coverage as anti-Asian hate in this sense; the record starts with the pandemic.

## Independent chronologies checked (`in_independent_chronologies`)
1. Wikipedia "Stop Asian Hate" (wikitext fetched 2026-11-09)
2. Wikipedia "Xenophobia and racism related to the COVID-19 pandemic"
3. Wikipedia "Racism in the United States", Asian Americans section only
4. Wikipedia "Stop AAPI Hate"
5. AP, Terry Tang, "Asian Americans and Pacific Islanders are still targets of hatred 5 years after pandemic surge" (2025-03-27), read via the News4JAX syndicated copy (apnews.com refused the fetch)

Method: a distinctive pattern per event (a name, place or bill) was searched in each text; a "yes" needs the match to sit near the event's date (month and day, or month and year; for the Wikipedia pages, the year within about 150 characters). Matches that only met the loose year rule were read by hand and set to "no" where the text referred to something else (one: Stop AAPI Hate's founding is not dated in "Stop Asian Hate"). "No" means not found by this check, not proof of absence.

## Judgment calls
- Monterey Park (2023-01-21) and Half Moon Bay (2023-01-23) are typed `trigger_attack_or_killing` because the victims were mostly Asian American and the brief counts attacks that "concerned" the constituency, but investigators did not establish a hate motive; the event text says so.
- Allen, Texas (2023-05-06) is included because three victims were a Korean American family and the gunman held neo-Nazi views; it was not charged as an anti-Asian hate crime (the gunman was killed).
- Trump's "Chinese virus" usage (2020-03-16) and the Stop AAPI Hate launch (2020-03-19) are `other`, not triggers: rhetoric and an organisation's founding.
- The House resolution of 2020-09-17 is non-binding; typed `trigger_ruling_or_law` as a formal legislative act.
- Florida SB 264 (2023-05-08) and the 2025-05-28 Chinese student visa announcement concern Chinese nationals rather than Asian Americans as such; included because advocates and the plaintiffs in Shen v. Simpson framed them as anti-Asian discrimination. Drop them if the test wants hate incidents only.
- Rallies after Atlanta (2021-03-20) recorded as `protest_wave`.

## Could not verify / left out
- The ABC News report on the FBI warning (2020-03-27) has only ABC as a source (status reported).
- Left out: the 2021 Indianapolis FedEx shooting (four Sikh victims; no bias motive established), the 2021 San Jose rail-yard shooting (not anti-Asian), individual 2020 incidents without national coverage, and Stop AAPI Hate's periodic report releases (counts, not events).
- Firecrawl credits were exhausted and Britannica refused fetches, so no Britannica or Pew page was used.
