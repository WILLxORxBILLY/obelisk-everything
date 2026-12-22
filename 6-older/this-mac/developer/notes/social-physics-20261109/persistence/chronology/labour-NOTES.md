# labour.csv: notes (agent-written 2026-11-09)

`labour.csv` is the labour trigger chronology for the persistence test (`../PREREGISTRATION.md`). It has 101 rows, dated 2016-02-10 to 2025-10-10, in the nine columns of `BRIEF.md`: date, date_precision, type, event, actors, scope, status, sources, in_independent_chronologies. Every date is to the day.

Blindness: nothing under any `cone-model/*/ml_pipeline/` folder, nothing else under `persistence/` except this folder and `../PREREGISTRATION.md`, no Crowd Counting Consortium file, no Google Trends data and no protest-count series was opened, listed or searched. No web search asked for protest counts or search-interest charts. The only CCC-derived facts seen are the totals in `../PREREGISTRATION.md` itself. Nothing was installed, committed or downloaded as a dataset. The CSV was written with Python's `csv` module (all fields quoted) and re-read to check that it parses with nine columns on every row.

## Counts
By type and status:

| Type | Established | Reported | Total |
|---|---|---|---|
| other | 9 | 0 | 9 |
| protest_wave | 14 | 0 | 14 |
| trigger_enforcement_action | 13 | 0 | 13 |
| trigger_escalation | 17 | 0 | 17 |
| trigger_ruling_or_law | 43 | 1 | 44 |
| trigger_video_or_leak | 4 | 0 | 4 |
| **Total** | **100** | **1** | **101** |

- 38 rows have at least one independent-chronology "yes".
- 23 rows meet the pre-registered row-level conditions (a trigger type, status established, at least one "yes"), before the 2-week merge.

Most-cited outlets: NPR 68, CNN 62, CBS News 54, PBS NewsHour 25, NBC News 20, National Labor Relations Board 5, Los Angeles Times 4, Vox 3, GovInfo 3, ABC News 2, Fox News 2, Federal Register 2.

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
All are Wikipedia pages, fetched as rendered text (tables included) through the Wikipedia API on 2026-11-09:
- **"Labor history of the United States"** (its "Rise in union activity (2016–present)" section carries most hits)
- **"Labor unions in the United States"**
- **"Timeline of labour issues and events"** (lists only a handful of US items after 2016)
- **"List of strikes"** (table rows; matched in an 8-line window because the table is flattened)
- **"<year> in the United States"** for the row's year
- **"Right-to-work law"**
- **"Public-sector trade unions in the United States"** (no hits)
- **"National Labor Relations Board"**
- **"Minimum wage in the United States"**

How "yes" was decided (by script, then the matched lines for every "yes" were read by the agent and false matches fixed by tightening the terms):
- Each row has a few match terms. A chronology says "yes" only when one line, or a small window of lines for flattened tables, contains all of them.
- On the year page the line must also sit under the row's month heading. On the other pages the line or window must also contain the row's year.
- This is strict: expect some false "no"s.

Yes counts by chronology:
  - Wikipedia "Labor history of the United States": 15 yes
  - Wikipedia "Labor unions in the United States": 1 yes
  - Wikipedia "Timeline of labour issues and events": 3 yes
  - Wikipedia "List of strikes": 12 yes
  - Wikipedia "<year> in the United States": 14 yes
  - Wikipedia "Right-to-work law": 5 yes
  - Wikipedia "Public-sector trade unions in the United States": 0 yes
  - Wikipedia "National Labor Relations Board": 6 yes
  - Wikipedia "Minimum wage in the United States": 1 yes

**Caution for the episode rule:** labour has thin independent coverage for 2016–2025. Most of the national labour rulings (NLRB decisions, overtime rules, the 2025 federal-workforce actions) are on none of these pages, so fewer labour rows qualify than climate rows. This is a property of the chronologies, not of the events.

Not checked: AP and Reuters timelines (both refuse `curl`), Britannica and Pew, Bureau of Labor Statistics strike data (a dataset; not opened).

## Judgment calls
- **Strikes are the movement's own action**, so plain strike starts are `protest_wave`, not triggers (Verizon 2016, the 2018 teacher walkouts, Marriott, Google walkout, Los Angeles and Chicago teachers, Kellogg, John Deere, Kaiser, the 2024 video-game strike, Fight for $15 days, May Day 2020).
- **Contract expirations and deadlines set by the other side** are `trigger_escalation`. Where the contract expired and the strike began within a day or two (GM 2019, WGA 2023, SAG-AFTRA 2023, UAW 2023, Boeing 2024, ILA ports 2024), one row records both, typed `trigger_escalation` and dated to the strike start. Anyone who thinks these are circular should retype them as `protest_wave`.
- **Major layoffs** (GM 2018, the 2020 COVID job losses, Twitter, Amazon, Microsoft and Google 2022–23) are `trigger_escalation`. The 2021 Amazon warehouse collapse in Edwardsville (six workers killed by a tornado) is `trigger_escalation`, not `trigger_attack_or_killing`, because it was not an attack. Wikipedia's "List of worker deaths in United States labor disputes" has no entry after 2016, and no labour-dispute killing was found, so there are no `trigger_attack_or_killing` rows.
- **Employer and government actions against workers** (firings of organisers, store closures, permanent replacements, the 2025 federal mass firings, ends of collective bargaining at TSA and VA, the firing of NLRB officials) are `trigger_enforcement_action`. Executive orders and court rulings are `trigger_ruling_or_law`.
- **Union election results, polls, a presidential picket-line visit, a House-passed bill and the Carrier jobs deal** are `other`.
- **The Carrier video (2016-02-10)** is `trigger_video_or_leak`; so are the 2020 Amazon meeting notes about Chris Smalls, the 2021 Amazon driver-bottle documents and the 2023 NYT migrant child-labour investigation.
- Events cut both ways: union wins and losses, pro- and anti-union rulings, minimum-wage increases and repeals of the federal contractor wage.

## Could not verify
- **Iowa collective-bargaining law signing (2017-02-17)**: final passage (2017-02-16) is in an AP story carried by the Capital Gazette; the signing date, Feb. 17, is stated only by People's World. Marked `reported`.
- **The New York Times investigation (2023-02-25)**: the Times page itself refuses `curl` and was not opened. The cited pages (PBS, CBS, NPR, published 2023-02-27 to 2023-03-06) report the federal response to the child-labour findings; the row's date is the Times publication date as reported, which the agent did not see on the Times page.
- **Kentucky right-to-work (2017-01-07)** rests on the Kentucky Legislature's 2017 news-release archive and two advocacy pages (the Kentucky Chamber's blog and the National Right to Work Committee); no general news page that curl could open was found. It is `established` under the official-record rule.
- **Amazon meeting notes on Chris Smalls (2020-04-02)**: the original Vice News report was not opened; CNBC (2020-04-02) and Vox (2020-04-05) report it.
