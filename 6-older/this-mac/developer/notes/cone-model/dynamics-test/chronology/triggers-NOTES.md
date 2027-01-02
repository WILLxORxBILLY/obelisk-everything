# triggers strand: notes (agent-written 2026-11-08)

`triggers.csv` has 413 rows covering 2012-01-01 to 2025-12-31. Each row is one of the following:
- a killing by police or by a civilian that drew national coverage and a movement response;
- a video release;
- a charging decision, grand jury decision, verdict or sentence;
- a DOJ pattern-or-practice action or consent decree;
- a protest wave;
- an incident that cuts against the movement (for example the police killed in Dallas 2016, Baton Rouge 2016, NYPD 2014 and Ferguson 2015, the riots, the 2020 insured losses, and killings during the 2020 unrest).

No file under `ml_pipeline/` was opened.

## Columns
- The nine BRIEF columns come first, plus a tenth, `verified_by`. That column records which opened page showed the date and how: a quoted passage, a dateline, or a weekday converted from the publication date. Drop it if only the nine are wanted.
- `sources` is formatted `Outlet: Title: URL`, joined by ` | `. Every cited page was opened (curl or WebFetch).
- **AP pages:** apnews.com returns 403, so AP copy was opened through syndications and labelled "via WTOP", "via WDIV ClickOnDetroit" and so on.
- **justice.gov:** it returned empty pages or a bot check, so no DOJ press release is cited. DOJ actions are sourced to news reports of them.

## Counts
By type:

| Type | Rows |
|---|---|
| verdict_or_charging_decision | 162 |
| trigger_killing | 72 |
| other | 57 |
| policy_federal | 33 |
| trigger_video_release | 29 |
| protest_wave | 27 |
| policy_state_local | 22 |
| org_legal | 5 |
| countermovement | 4 |
| allegation | 1 |
| corporate_or_cultural_adoption | 1 |

By status:

| Status | Rows |
|---|---|
| established | 236 |
| reported | 175 |
| disputed | 1 |
| refuted | 1 |

## How status was set (applied uniformly at the end)
- `established` means sources from two or more distinct outlets were opened, or there is an official text. The only official text is the Executive Order 14288 text on govinfo.
- **Outlets are grouped before counting:**
  - all AP syndications count as one outlet (AP);
  - CBS-owned local stations count as CBS;
  - NPR member stations count as NPR;
  - CNN and CNN Fast Facts count as one outlet.
- `reported` means one outlet. No court record could be opened, so a verdict carried by a single outlet stays `reported`.
- **Second sources were added by script** to single-source rows, then hand-checked:
  - The script used other outlets' articles cited in the Wikipedia pages.
  - A page was accepted only if it named the case and showed the event date: either a full date near a case name, or a page published within two days that names the date or weekday.
  - Eight automatic matches were rejected on inspection and reverted (for example, an NBC Trayvon "school suspension" story offered for the 2012 rallies).
- **The `refuted` row:** the 2014-08-11 witness claim that Michael Brown had his hands up.
  - DOJ's March 2015 report found such accounts inconsistent with the forensic evidence.
  - Fox News (2015-12-14) reports that the Washington Post Fact Checker listed the claim among 2015's most outlandish. The Post's original page returned 403, so it is not cited.
- **The `disputed` row:** the Keith Lamont Scott killing. Police said he had a gun; his family said he held a book. The DA later found him armed.

## in_independent_chronologies: what was checked and how
Every row records the result for each chronology below. Version dates:
- the Wikipedia pages were fetched as raw wikitext on 2026-11-08;
- Britannica is the Internet Archive capture of January 2025 (the live site returned 403); its "Last updated Dec. 11, 2025" note appears in the copy fetched.

| Chronology | What was used | How a row was judged |
|---|---|---|
| Wikipedia "Black Lives Matter" | lead, timeline section and body | By hand: "yes" only if the article names that specific event (the killing, that decision, that protest). A generic mention of the case does not count for a decision or protest row. |
| Wikipedia "Timeline of Black Lives Matter" | — | The page does not exist; recorded on every row. No year-specific BLM timeline lists exist. The "Lists of killings by law enforcement officers" pages list essentially every police killing, so they were not used as a filter. |
| Wikipedia "George Floyd protests" | whole article | By hand, same rule. |
| AP timelines | Floyd timeline (WDIV copy, updated 2022-10-23); Taylor timeline (WTOP copy, updated 2026-03-27); CBS-hosted AP Ferguson timeline (2014) | Matched by the dated entry. |
| Reuters | "Key events in the month since George Floyd's death" (WHBL copy, 2020-06-25) | By hand, by event. |
| Pew | "#BlackLivesMatter emerges" (2016); hashtag analysis (2018); "#BlackLivesMatter turns 10" (2023) | Only the events these reports name. |
| Britannica | two pages of the article | By event. |
| CNN Fast Facts (extra; not in the BRIEF's list, so the rule can ignore it) | "Controversial Police Encounters Fast Facts" and "Trayvon Martin Shooting Fast Facts" | "yes" means that case's section has an entry with the row's exact date. This is mechanical and can mark two rows that share a date. |

Rows listed in at least one chronology: 179.

| Chronology | Rows listed |
|---|---|
| Wikipedia "Black Lives Matter" | 66 |
| Wikipedia "George Floyd protests" | 37 |
| AP timelines | 60 |
| Reuters | 14 |
| Pew | 21 |
| Britannica | 22 |
| CNN Fast Facts | 87 |

## Judgment calls
- **Typed `other`, not `trigger_killing`:**
  - the Charleston church shooting (2015-06-17);
  - the police killed in New York (2014), Dallas and Baton Rouge (2016), and the officers shot in Ferguson (2015) and Louisville (2020);
  - deaths during the 2020 unrest: David Dorn, Dave Patrick Underwood, the CHOP shootings, Garrett Foster, Aaron Danielson and Michael Reinoehl;
  - the Rittenhouse shootings.
- **Typed `countermovement`:** only where an opened source framed the event that way: the PBA "blood on the hands" statement (2014), the 2015 shooting of Fourth Precinct protesters, Unite the Right (2017) and Trump's NFL remarks (2017).
- **2020 measures typed `other`:** crowd-size estimates, arrest tallies, the ACLED "about 95% peaceful" report and the insured-loss estimate.
  - The insured-loss estimate is the Property Claim Services $1–2 billion figure, via The Week's summary of Axios, plus Verisk and Insurance Journal.
  - These are measures of the protest wave, not opinion measures.
- **Killings of white victims are included:** Daniel Shaver, Tony Timpa and Justine Damond (with Noor's conviction and its 2021 reversal). The GFP article and coverage tie them to the debate.
- **Non-police and non-fatal cases are included:** Jordan Neely (subway passenger) and Ralph Yarl (homeowner; Yarl survived). Robert Brooks (killed by prison guards) is also included.
- **Duplicates removed when merging four parallel drafts:** the Baltimore decree approval; the Louisville DOJ probe, findings, agreement, 2025 cancellation and 2025 dismissal; the MDHR finding.
- **Dates that differ from common lists:**
  - Hankison's federal conviction: 2024-11-01 (ABC, "Friday"; the AP timeline says Nov. 2).
  - Thao's state verdict: 2023-05-01 (ruling Monday night, reported May 2).
  - The Sessions review memo: dated 2017-04-03, the day it was released; the memo's March 31 date was not confirmed.
  - Emmitt Martin's federal plea: 2024-08-23.
  - Grubb (Ta'Kiya Young) indictment: 2024-08-13; acquittal: 2025-11-21.
  - The Schurr mistrial: 2025-05-08; the decision not to retry: 2025-05-22.
  - The Minneapolis federal decree was never signed by a judge. The city council approved it 2025-01-06, and the case was dismissed 2025-05-27.

## Could not verify (left out, or kept at reduced precision)
**Month precision only:**
- Rekia Boyd killing (2012-03)
- Encinia perjury indictment (2016-01)
- Ezell Ford DA declination (2017-01)
- Deborah Danner killing (2016-10)
- Tony Timpa death (2016-08)
- Damond settlement (2019-05)
- Stephon Clark settlement (2019-09)
- November 2018 Sessions memo (2018-11)
- Jackie Johnson indictment (2021-09)
- 2020 crowd estimate and BuzzFeed arrest tally (2020-06)
- Portland federal deployment (2020-07)

**Single-source dates or unresolved conflicts:**
- Sanford chief Lee fired 2012-06-20 (CNN Fast Facts only).
- Jordan Davis shooting: Nov 23 (CNN, CBS) vs "December 2012" (NPR).
- Rittenhouse charge: Aug 26 vs Aug 27.
- Floyd video posted late May 25 or on May 26 (May 26 used).
- Roberson no-charge decision: dated to CNN's publication date (2020-10-02).

**Left out for lack of an opened source:**
- the 2014 Ferguson "Freedom Ride";
- the start of the Baltimore curfew;
- Arbery DA recusal dates;
- seven people shot at the 2020-05-28 Louisville protest;
- a national 2020 death toll;
- the Milwaukee National Guard deployment (2016);
- Kaepernick's first kneel (2016-09-01);
- Fields' state conviction;
- the Guyger appeal;
- the Amir Locke video-release day;
- the Robert Brooks video-release day;
- DOJ findings for Lexington MS, Mount Vernon, Trenton, Worcester and Oklahoma City (the last three appear only inside the 2025-05-21 retraction row);
- the Walter Scott federal indictment (2016-05-11).

**Cases named in the Wikipedia BLM timeline but given no row** (national coverage not established, or not reached): Mario Woods, Jeremy McDole, Kajieme Powell, Christian Taylor, Antonio Martin, Charley Leundeu Keunang, William Chapman, Jonathan Sanders, Joseph Mann and Jocques Clemmons.

**Outside the window and excluded:**
- the 2026 reversal of the McClain paramedics' convictions;
- Meade's conviction for Casey Goodson (2026);
- Duran's acquittal for Roger Fortson (2026);
- the dismissal of the Jaynes and Meany case (2026-03-27).

**2025 killings:** no 2025 killing with national coverage and a movement response was identified. This was not searched exhaustively.

## Working files
The scratchpad is not part of the repo: `/private/tmp/claude-501/-Users-wrm--claude-spares-spare-W8gIFK/f489dab1-33f4-4db4-b41c-c77a80e26479/scratchpad/triggers/`. It holds:
- the drafts (`parts/F1`–`F4`);
- the merge, status and chronology scripts;
- the cached chronology texts (`chron/`).
