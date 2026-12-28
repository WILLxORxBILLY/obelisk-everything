# climate.csv: notes (agent-written 2026-11-09)

`climate.csv` is the climate trigger chronology for the persistence test (`../PREREGISTRATION.md`). It has 126 rows, dated 2016-02-09 to 2025-08-22, in the nine columns of `BRIEF.md`: date, date_precision, type, event, actors, scope, status, sources, in_independent_chronologies. Every date is to the day.

Blindness: nothing under any `cone-model/*/ml_pipeline/` folder, nothing else under `persistence/` except this folder and `../PREREGISTRATION.md`, no Crowd Counting Consortium file, no Google Trends data and no protest-count series was opened, listed or searched. No web search asked for protest counts or search-interest charts. The only CCC-derived facts seen are the totals in `../PREREGISTRATION.md` itself. Nothing was installed, committed or downloaded as a dataset. The CSV was written with Python's `csv` module (all fields quoted) and re-read to check that it parses with nine columns on every row.

## Counts
By type and status:

| Type | Established | Reported | Total |
|---|---|---|---|
| other | 4 | 0 | 4 |
| protest_wave | 6 | 0 | 6 |
| trigger_attack_or_killing | 1 | 0 | 1 |
| trigger_enforcement_action | 10 | 0 | 10 |
| trigger_escalation | 33 | 0 | 33 |
| trigger_ruling_or_law | 68 | 1 | 69 |
| trigger_video_or_leak | 3 | 0 | 3 |
| **Total** | **125** | **1** | **126** |

- 67 rows have at least one independent-chronology "yes".
- 64 rows meet the pre-registered row-level conditions (a trigger type, status established, at least one "yes"), before the 2-week merge.

Most-cited outlets: CNN 94, NPR 85, CBS News 68, PBS NewsHour 49, NBC News 29, US EPA 5, E&E News 3, United Nations 2, Grist 2, NASA 2, NOAA 2, BBC News 1.

## How rows were sourced
- Events were listed from general knowledge of the period, then sources were found with Perplexity (`sonar-pro`, key read only inside `curl`) and opened with `curl` from this machine. Perplexity's own answers are never cited.
- Every cited page was opened, and its text checked by script:
  - every key term for the row appears in the page text; and
  - either the page's publication date (page metadata or URL) is from 2 days before to 10 days after the event date, or the page states the event's date in words ("Month D, YYYY" or "Month D").
- Titles of all chosen sources were then read by the agent, and pages that passed the script but were off-topic (site maps, tag pages, full-episode pages, opinion pieces, unrelated later stories) were dropped by hand.
- Up to three sources per row, preferring different organisations and the pages published closest to the event. Every row has at least two cited pages.
- `sources` format: `Outlet: Title: URL`, joined by ` | `. A ` | ` inside a page title was changed to ` - ` so the separator stays unambiguous.
- AP, Reuters, the New York Times, Politico, Axios and The Hill refuse `curl`, and the Firecrawl search tool had run out of credits, so none of those outlets is cited (they were not opened). The New York Times child-labour investigation (labour) is cited through outlets that reported on it, not the Times itself.

## Status rule
- **established:** pages from at least two different news organisations, or one official record (a court docket or opinion page, govinfo.gov, the Federal Register, a White House page, or an agency or state government page).
- **reported:** otherwise. Overrides are listed under "Could not verify".
- CBS-owned local stations are counted as CBS News. No row is alleged, disputed or refuted.

## Independent chronologies checked (`in_independent_chronologies`)
All are Wikipedia pages, fetched as rendered text through the Wikipedia API on 2026-11-09:
- **"Climate change policy of the United States"** (all rows).
- **"<year> in climate change"** for the row's year. These pages exist only for 2019 onward, so rows dated 2016–2018 carry no entry for this chronology (not a "no").
- **"<year> in the United States"** for the row's year.
- **"Environmental policy of the <administration>"**: "first Trump administration" (2017-01-20 to 2021-01-19), "Biden administration" (2021-01-20 to 2025-01-19) or "second Trump administration" (from 2025-01-20). The Obama title redirects to "Barack Obama", so rows before 2017-01-20 carry no entry for this chronology.
- **"Climate movement"** (all rows).

How "yes" was decided (by script, then the matched lines for every "yes" were read by the agent and false matches fixed by tightening the terms):
- Each row has a few match terms (for example `Keystone` and `permit`). A chronology says "yes" only when one line (paragraph or list item) contains all of them.
- On the two year-by-year pages the line must also sit under the row's month heading, so a summary sentence elsewhere on the page does not count.
- On the other pages the line must also contain the row's year.
- This is deliberately strict: a page that mentions the event without the year, or in different words, counts as "no". Expect some false "no"s, few false "yes"s.

Yes counts by chronology:
  - Wikipedia "Climate change policy of the United States": 16 yes
  - Wikipedia "<year> in the United States": 36 yes
  - Wikipedia "Climate movement": 3 yes
  - Wikipedia "Environmental policy of the <administration>" (first Trump, Biden or second Trump, by date): 31 yes
  - Wikipedia "<year> in climate change": 12 yes

Not checked: AP and Reuters timelines (both refuse `curl`), Britannica and Pew, NOAA's billion-dollar disaster list (a dataset; not opened under the no-datasets rule).

## Judgment calls
- **Disasters as `trigger_escalation`.** Hurricanes, wildfires, the 2021 Pacific Northwest heat wave, the 2021 Texas winter storm, the 2021 Colorado River shortage declaration, the 2023 Canadian smoke episode and the 2025 Texas Hill Country floods are recorded as escalations because they drew national coverage that discussed climate. The agent did NOT check, row by row, that a formal attribution study exists for each one; whoever applies the episode rule may want to drop some of them. The Texas winter storm is the least clearly climate-attributed.
- **Landmark reports** (IPCC SR1.5, SROCC, the four AR6 releases, the IPBES 2019 assessment, the National Climate Assessments of 2017, 2018 and 2023, and the NASA/NOAA warmest-year announcements) are `trigger_escalation`, as the brief says.
- **Enforcement actions** cover actions against protesters and the constituency (Standing Rock policing and camp clearances, the 2023 Atlanta RICO indictments) and federal actions against climate programmes in 2025 (EPA website removal in 2017, dismissal of the National Climate Assessment authors, Empire Wind and Revolution Wind stop-work orders, Solar for All termination).
- **The killing of Manuel Paez Teran** (2023-01-18) is the one `trigger_attack_or_killing` row.
- **Lawsuits filed** (New York v. Exxon, 2018) and bills introduced or failed votes (Green New Deal 2019) are `other`, not rulings. **Court rulings and jury verdicts** (Exxon trial 2019, Greenpeace verdict 2025) are `trigger_ruling_or_law`.
- **International actions** with the US as a party (Paris signing, entry into force, Glasgow Pact, Kigali ratification, COP28 text) are kept as `trigger_ruling_or_law`, scope "international; US party".
- Events cut both ways: rollbacks and restorations, pipeline approvals and cancellations, rulings for and against both sides.
- Death tolls were removed from event sentences where the cited pages did not state them (Camp Fire, Lahaina, Texas floods).

## Could not verify
- **Juliana v. United States, motion to dismiss denied (2016-11-10)**: the date is stated by two law-firm summaries and by the plaintiffs' (Our Children's Trust) court-orders page; no news page or court-record page was opened. Marked `reported`.
- **2017-12-22 tax law signing (ANWR)**: the two news pages report final passage (published 2017-12-20/21); the signing date comes from a later House report on govinfo.gov that states "December 22, 2017".
- Exact scope figures in some event sentences (for example "about 625 million acres", "61 to 66 percent") were checked against the cited page text by script; numbers that were not found were removed.
