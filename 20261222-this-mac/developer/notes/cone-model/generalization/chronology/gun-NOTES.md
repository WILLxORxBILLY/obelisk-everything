# gun.csv: notes (agent-written 2026-11-08)

`gun.csv` is the gun violence prevention trigger chronology for the generalization test. It has 142 rows, dated 2016-06-12 to 2025-12-13. It was built under `BRIEF.md` in this folder and in the format of `../../dynamics-test/chronology/BRIEF.md`.

Nothing under any `cone-model/*/ml_pipeline/` folder was opened, listed or searched, and no CCC file was opened. Nothing was installed, committed or downloaded as a dataset. Only `gun.csv` and this file were written in this folder.

## Columns
- The nine BRIEF columns come first, then a tenth, `verified_by`, as in the BLM triggers file. `verified_by` says what each opened page showed:
  - a date phrase near the event's key term;
  - an explicit date with the year;
  - a Supreme Court docket entry;
  - or publication within one day before to seven days after the event, with the title naming the event ("contemporaneous").

  Drop the column if only nine are wanted.
- `sources` are formatted `Outlet: Title: URL`, joined by ` | `, at most three per row. Every cited page was opened with curl from this machine and its text checked by script. Rows whose entry says "(manual reading)" were also read by the agent.
- **Rows before the window:** two rows fall before the 2016-07-01 window start: Orlando, 2016-06-12, and the House sit-in, 2016-06-22. They were kept because the priming term counts earlier events. Filter by date if they are not wanted.

## Counts
By type and status:

| Type | Established | Reported | Total |
|---|---|---|---|
| trigger_attack_or_killing | 79 | 0 | 79 |
| trigger_ruling_or_law | 33 | 4 | 37 |
| other | 14 | 3 | 17 |
| protest_wave | 6 | 0 | 6 |
| countermovement | 3 | 0 | 3 |
| **Total** | **135** | **7** | **142** |

- No row is alleged, disputed or refuted.
- 112 rows have at least one independent-chronology "yes".
- 95 rows meet the PREREGISTRATION rule's row-level conditions: a trigger type, status established, and at least one "yes". This is before the 2-week merge.

## Status rule
- **established:** either two opened sources from different news organisations, or one primary record (a Supreme Court docket entry, govinfo.gov, the Federal Register, or a White House archive page).
- **reported:** one opened news source only.
- **Ownership groups:** syndicated copies were counted as one organisation. NPR stories on member stations (MPR, WHYY, KQED) count with NPR. NBC-owned stations count with NBC News, and ABC-owned stations with ABC News.

## Independent chronologies checked (`in_independent_chronologies`)
- **Wikipedia "Mass shootings in the United States".** Its deadliest-shootings table and text.
- **Wikipedia decade lists.** Rows before 2020 use "List of mass shootings in the United States (2010–2019)"; rows from 2020 use "List of mass shootings in the United States in the 2020s".
- **Wikipedia "Gun politics in the United States".**
- **Wikipedia "Gun law in the United States".**
- **Wikipedia "<year> in the United States".** The page for the row's year, 2016 to 2025.
- **ABC News/GMA, "The gun legislation Congress has passed and rejected amid mass shootings: Timeline" (2023-05-07).** Read by hand; its entries after 2016 cover the 2017 Social Security rule repeal, 2017 House reciprocity, 2018 Fix NICS, the 2019 and 2021 House background-check bills, the 2022 BSCA and Uvalde.
- **The Irish Times, "A timeline of failed attempts to address gun violence in the US" (2022-05-27).** Read by hand. The page says it "originally appeared in The New York Times", so it is labelled New York Times, not AP. It covers Pulse, Las Vegas, Sutherland Springs with Fix NICS, and Parkland with the bump-stock rule, plus El Paso and Dayton.

**How "yes" was decided for Wikipedia pages:** a script searched the wikitext (references stripped) for the row's distinctive names. On the general pages it also required the row's year within 500 characters, to tie the mention to that event. A sample of matches was read by hand. A "yes" means the page names the event, not that the page is a dated list entry.

**Tried and not usable:**
- AP's "A list of recent high-profile shootings" and Reuters' "Grim chronology of mass shootings" block automated access (HTTP 403 and 401). An Internet Archive copy was refused by the session's permission system as walled content, so neither was used.
- Britannica returned 403.
- CNN's "Mass shootings in the US: Fast Facts" is now charts only, with no event list.
- Pew has no event chronology for guns.

## Changes made after checking sources (the event text says only what an opened source supports)
- **Las Vegas:** "58 people" is the count reported in October 2017. Wikipedia's table now counts 60, including two who died later.
- **Dallas ICE office, 2025-09-24:** reworded to one detainee killed and two critically wounded, as reported that day.
- **Dadeville:** "more than two dozen wounded". CNN reported 28 and Wikipedia says 32.
- **Uvalde:** the 77-minute figure was removed, because the opened pages did not state it.
- **Texas House Uvalde report:** the "nearly 400 officers" figure was removed for the same reason.
- **California, 2016:** the ballot row now asserts only that Proposition 63 passed, 63-37 (KQED/NPR). Nevada, Washington and Maine are named as on the ballot without results. The opened results pages did not load (UPI: bot check).
- **Fix NICS row:** the signing on 2018-03-23 is sourced to ABC13 and WHYY (an NPR story). That Fix NICS was in the bill is sourced to Fox News, published the same day before the signing.
- **Names removed** where the opened pages did not contain them:
  - Cascade Mall shooter;
  - Tulsa shooter;
  - Annunciation shooter;
  - two STEM School names;
  - Rubio and Loesch, in the 2018-02-21 rally row.

## Could not verify (left out of gun.csv)
- **2019-08-17/18 rallies:** the "Recess Rallies" in all 50 states. A Wikipedia year-page line exists; no opened outlet page passed.
- **2022-05-26 student walkouts after Uvalde:** a year-page line exists. The pages found were about other aspects of Uvalde, so they were removed.
- **2025-05-16 forced-reset trigger settlement:** the Justice Department settlement with Rare Breed.
- **2025-07-04 One Big Beautiful Bill Act:** the $0 tax on suppressors and short-barreled rifles.

## Found in independent chronologies but not added (known gaps)
- 2018-02-25: companies cutting ties with the NRA (2018 year page). The row for Dick's and Walmart on 2018-02-28 is included.
- 2022-07-22: California SB 1327, gun suits modelled on Texas SB 8.
- 2022-10-07: Uvalde schools suspend their police force.
- 2024-05-24: Uvalde families sue Daniel Defense and Activision.
- 2025-01-01: the New Orleans truck attack. It was a vehicle ramming with gunfire, judged not a gun trigger.
- Many lower-profile shootings on the Wikipedia yearly lists.
- NRA annual meetings other than 2018 and 2022.

## Tools
- curl, for every cited page;
- the Wikipedia API;
- WebSearch;
- Perplexity sonar-pro, used to find URLs only and never cited.

Working scripts are in the session scratchpad, not in the repo.
