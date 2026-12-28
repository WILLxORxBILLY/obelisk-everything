# abortion.csv: notes (agent-written 2026-11-08)

`abortion.csv` is the abortion-rights trigger chronology for the generalization test. It has 88 rows, dated 2016-06-27 to 2025-07-04. It was built under `BRIEF.md` in this folder and in the format of `../../dynamics-test/chronology/BRIEF.md`.

Nothing under any `cone-model/*/ml_pipeline/` folder was opened, listed or searched, and no CCC file was opened. Nothing was installed, committed or downloaded as a dataset. Only `abortion.csv` and this file were written in this folder.

## Columns
- The nine BRIEF columns come first, then `verified_by`, as in the BLM triggers file. Drop it if only nine are wanted.
- `sources` are formatted `Outlet: Title: URL`, joined by ` | `, at most three per row.
- Every cited page was opened with curl from this machine and its text checked by script: the event's key terms, plus either a date phrase near them, an explicit dated mention, or publication within one day before to seven days after the event, with the title naming the event. Entries marked "(manual reading)" were also read by the agent.
- **Supreme Court rows** cite the docket at supremecourt.gov. Its dated entry ("Jun 24 2022 Judgment REVERSED ...") is quoted in `verified_by`.
- **Row before the window:** Whole Woman's Health v. Hellerstedt, 2016-06-27, falls before the 2016-07-01 window start. It was kept for the priming term; filter by date if not wanted.

## Counts
By type and status:

| Type | Established | Reported | Total |
|---|---|---|---|
| trigger_ruling_or_law | 56 | 4 | 60 |
| other | 14 | 0 | 14 |
| protest_wave | 6 | 0 | 6 |
| countermovement | 4 | 0 | 4 |
| trigger_attack_or_killing | 2 | 0 | 2 |
| trigger_video_or_leak | 1 | 0 | 1 |
| trigger_enforcement_action | 1 | 0 | 1 |
| **Total** | **84** | **4** | **88** |

- No row is alleged, disputed or refuted.
- 77 rows have at least one independent-chronology "yes".
- 55 rows meet the PREREGISTRATION rule's row-level conditions: a trigger type, status established, and at least one "yes". This is before the 2-week merge.
- **The two trigger_attack_or_killing rows cut against the movement:** the 2022-06-08 arrest of an armed man at Justice Kavanaugh's home, and the 2022-05-08 arson at Wisconsin Family Action.
- **Ballot measures are typed trigger_ruling_or_law:** Kansas 2022, the 2022 midterms, Ohio August and November 2023, and 2024. Voters decided the law.

## Status rule
- **established:** either two opened sources from different news organisations, or one primary record (a Supreme Court docket entry, govinfo.gov, the Federal Register, or a White House or FDA page).
- **reported:** one opened news source. There are four such rows:
  - New York Reproductive Health Act, 2019-01-22 (CBS New York);
  - 2022 midterm abortion measures (NPR);
  - Trump's FACE Act pardons, 2025-01-23 (BBC);
  - Missouri Supreme Court reinstating restrictions, 2025-05-27 (KCUR).
- **Ownership groups:** syndicated copies were counted as one organisation. NPR member stations count with NPR, and NBC-owned stations with NBC News.

## Independent chronologies checked (`in_independent_chronologies`)
- **Wikipedia pages:**
  - "Abortion in the United States";
  - "Dobbs v. Jackson Women's Health Organization";
  - "Timeline of reproductive rights legislation";
  - "Abortion law in the United States by state";
  - "United States abortion-rights movement";
  - "<year> in the United States", for the row's year.

  Membership was decided by a script searching the wikitext (references stripped) for the row's distinctive names, with the row's year required within 500 characters. A "yes" means the page names the event.
- **News timelines, read by hand.** None goes past mid-2022, so later rows are "no" on all four:
  - CNN "Roe v. Wade Fast Facts" (CNN Newssource copy on KRDO, 2026-04-14). Entries after 2016 cover only the leak and Dobbs.
  - CBS News "Timeline: Abortion debate at the Supreme Court, from Roe v. Wade to its end" (2022-06-26). It covers 14 of these rows.
  - ABC News/GMA "Abortion in America: A Visual Timeline" (2022-06-24). It covers Hellerstedt, the leak and Dobbs.
  - NBC 5 Dallas-Fort Worth "Roe v. Wade Timeline" (2022-06-24). It covers Hellerstedt, the Dobbs argument, the leak with the protests it "set off", and Dobbs.
- **Not usable:**
  - The Guardian/19th timeline: the Guardian page was not found, and only Yahoo and other copies exist.
  - States Newsroom's timeline: bot check.
  - AP, Reuters and Britannica block automated access.
  - Pew and KFF publish data pages, not event chronologies.

## Changes made after checking sources
- **2017 Women's March:** "drew millions" became "drew large crowds".
- **Kansas, 2022:** the 59-41 margin was removed (not stated in the opened pages).
- **ProPublica, 2024-09-16:** the second Georgia death (Candi Miller) was removed. Only Amber Thurman is in the opened pages.
- **Clauses trimmed** that the opened pages did not support:
  - Planned Parenthood leaving Title X;
  - the Kavanaugh case sentence;
  - Iowa's July 29 enforcement date;
  - the Idaho clause of the 2023-01-05 South Carolina row;
  - Montana from the 2022 midterm row.
- **Mexico City policy:**
  - The 2017 row: a 2025 White House memorandum the script had matched was removed.
  - The 2021 row: the wrong match was replaced by the govinfo.gov text of Biden's 2021-01-28 memorandum and a Fox News report of that day, both read by hand.
- **Dates:**
  - The Supreme Court's stay of the Texas mifepristone ruling is dated 2023-04-21, from the docket for 22A901. Wikipedia's 2023 page says April 22.
  - The SB 8 denial is dated 2021-09-01, from the docket for 21A24.

## Could not verify
Nothing was dropped. The weakest rows are the four "reported" rows above. Also:
- Pence at the 2017 March for Life: CNN's morning briefing and NPR.
- Protests after Dobbs (2022-06-24): NBC New York on rallies planned, and NPR on 2022-06-28.

## Found in independent chronologies but not added (known gaps)
- 2022-06-17: Iowa Supreme Court ruling that abortion is not a protected right in the state constitution.
- 2022-08-04: DeSantis suspends prosecutor Andrew Warren.
- 2022 Michigan rulings on the 1931 ban.
- 2023-01-05: Idaho Supreme Court upholding Idaho's bans.
- 2023 Kentucky and Georgia supreme court rulings.
- 2025: Texas HB 7, which lets private citizens sue abortion-pill providers.
- 2025: the FDA review and generic-approval news.
- Marches for Life in 2018, 2019, 2021 and 2024.
- Women's Marches after 2017.

## Tools
- curl, for every cited page;
- the Wikipedia API;
- WebSearch;
- Perplexity sonar-pro, used to find URLs only and never cited.

Working scripts are in the session scratchpad.
