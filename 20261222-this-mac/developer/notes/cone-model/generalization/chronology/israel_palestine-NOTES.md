# Israel–Palestine chronology: notes (agent-written 2026-11-08)

File: `israel_palestine.csv`, 107 rows, 2017-07-14 to 2025-11-17. It holds triggers for Israel–Palestine protests in the US: escalations abroad, US government actions, and campus events. Built under `BRIEF.md` in this folder. No file under any `cone-model/*/ml_pipeline/` folder and no CCC file was opened, listed or searched. Nothing was committed, installed or downloaded as a dataset.

## Counts

| type | rows |
|---|---|
| trigger_escalation | 43 |
| trigger_ruling_or_law | 15 |
| trigger_attack_or_killing | 12 |
| trigger_enforcement_action | 7 |
| protest_wave | 8 |
| countermovement | 1 |
| other | 21 |

Status: established 101, disputed 3, reported 3.
- **Disputed:**
  - 2023-10-17 al-Ahli hospital explosion: Gaza officials blamed an Israeli strike; Israel and US intelligence attributed it to a misfired Palestinian rocket.
  - 2024-02-29 deaths around aid trucks in Gaza City: cause disputed.
  - 2025-06-01 deaths near a Gaza Humanitarian Foundation site: Israel initially denied firing.
- **Reported** (one source passed):
  - 2024-02-27 Michigan "uncommitted" vote, Al Jazeera only.
  - 2024-10-05 Jabalia offensive, BBC only.
  - 2024-10-14 al-Aqsa Martyrs Hospital tent fire, BBC only.

Rows that are triggers, established, and listed in at least one independent chronology: 53.

## How rows were sourced

The method is the same as in `immigration-NOTES.md`:
- Perplexity (sonar-pro) was used only to find sources and to confirm dates. All answers contained the row's date, and I also read 17 answers myself.
- Each candidate page was opened with curl and kept only if its text contained the event's keyword patterns, one source per site, up to three per row.
- **established** means two different sites, or one official text (UN, ICJ, ICC, Federal Register, White House, State Department). **reported** means one site.

Corrections after reading every row's source titles:
- **2023-02-26 Huwara:** the matched pages were about a Jenin raid or were BBC index pages. They were removed and replaced with Al Jazeera's photo report of the rampage and The Jerusalem Post's "Scorch marks, burnt rubber" (both opened).
- **2024-02-27 Michigan:** two election-results pages from other states matched the word "uncommitted" and were removed. The event text now says "more than 100,000 voters", the figure in the opened Al Jazeera page; "about 13 percent" was dropped because no opened page stated it.
- **2024-10-05 and 2024-10-14:** an unrelated BBC live page and an ABC Lebanon live page were removed.
- **Event texts corrected:**
  - Boulder attack: 12 injured; one victim, Karen Diamond, later died.
  - May 2019 exchange: May 4–6.
  - Nasser Hospital: "at least 20".

Weaker sources remain on some rows:
- 2023-10-07 is carried by a Reuters anniversary article, an AAP article and BBC.
- 2024-04-17 (Columbia encampment) is carried by articles about later events that recount it.

## Independent chronologies checked (every row records yes/no for each)

- **WP "Timeline of the Israeli–Palestinian conflict in <year>"** (2017–2025 pages): matched only inside the section for the event's month. Several year pages are sparse; for example, the 2018 page has no May section, so the embassy opening and the 14 May killings are "no" there.
- WP "Gaza war"
- WP "Gaza war protests in the United States"
- WP "Gaza war protests at universities"
- WP "List of Gaza war protests at universities in the United States in 2024"
- **CBS News, "Israel and Hamas at war: A timeline of major developments in the year since Oct. 7, 2023"** (updated 2024-10-08): covers 2023-10-07 to 2024-10-07; matched within 4 days of the dated entry.
- **Business Standard, "Israel-Hamas conflict: Two years of violence, strikes, and ceasefires"** (2025-10-07): covers 2023-10-07 to 2025-10-06; matched within 4 days.
- **WP "Timeline of the first Trump / Joe Biden / second Trump presidency"** (36 quarterly pages): matched within 3 days.

Yes counts, in the order above: 27, 38, 23, 12, 8, 19, 12, 17.

Events outside a chronology's window are recorded as "no" (yes/no only, as the brief asks). Rows before October 2023 can therefore be listed only in the year pages, the presidency timelines and (if mentioned) the Gaza war page. This skews listing counts toward 2023–2025. Topic pages are matched within 400 characters of the event's year or month-and-day.

27 rows have no listing, including:
- the 2018 embassy opening and border killings (sparse 2018 page);
- the May 2021 war start;
- the Grand Central sit-in;
- the Wadea al-Fayoume killing;
- the ICJ Rafah order and advisory opinion;
- the Capital Jewish Museum and Boulder attacks;
- the US strikes on Iran;
- the AAUP v. Rubio ruling.

AP, Reuters, Al Jazeera, Britannica and Pew timelines were not used:
- AP and Reuters pages refuse automated fetches here.
- The Firecrawl connector was out of credits.
- I did not find a Pew or Britannica chronology of US protest triggers.

## Typing decisions

- Military events abroad (offensives, sieges, major strikes, the Lebanon and Iran escalations) are `trigger_escalation`. The IPC famine statements (2024-03-18 famine imminent, 2025-08-22 famine confirmed) are also `trigger_escalation`, per the order.
- **Ceasefire starts are `other`, not triggers:** 2021-05-21, 2023-11-24, 2024-11-27, 2025-01-19, 2025-10-10. Their collapses (2023-12-01, 2025-03-18, 2025-10-28) are `trigger_escalation`.
- Police clearances of campus encampments and immigration arrests of pro-Palestinian students are `trigger_enforcement_action`. The counter-protester attack at UCLA (2024-04-30), the Oct 7 attack, Neve Yaakov, Huwara, Wadea al-Fayoume, Burlington, Shireen Abu Akleh, Aysenur Eygi, the hostage killings, the Capital Jewish Museum and Boulder are `trigger_attack_or_killing`.
- UN Security Council votes and vetoes, the ICJ filing, the ICC prosecutor's application, the Bushnell self-immolation, the Michigan vote, the House hearing and university resignations or settlements are `other`.
- **Rulings and laws:** the ICJ orders, ICC warrants, US executive orders, the Columbia and Harvard funding actions, the Khalil release and the AAUP v. Rubio ruling are `trigger_ruling_or_law`.
- The "March for Israel" is the only `countermovement` row. Pro-Israel rallies in other cities were not added.
- Mahmoud Khalil's arrest and Rümeysa Öztürk's detention also appear in `immigration.csv`.

## Could not verify, or left out

- **Claudine Gay's (2024-01-02) and Liz Magill's (2023-12-09) resignations:** not added; only the hearing is recorded.
- **Al-Ahli hospital death toll:** Gaza officials gave several hundred; US intelligence estimated 100–300. The row gives no number.
- **Haniyeh killing (2024-07-31):** Israel had not confirmed it at the time; the BBC source reports a later Israeli confirmation.
- **Not added:** individual US campus events beyond Columbia, Yale, NYU, UT Austin, Emory and UCLA; 2024 commencement disruptions; later Columbia and Barnard arrests in 2025.
- **Not added:** events from 2017 to 2022 other than those listed. The window starts 2016-07-01, but I found no nationally covered US-protest trigger in the second half of 2016.
- **Not verified:** that every page named in a row states every number in the row's sentence. Numbers were checked only where noted.

## Reproducing

Working scripts and caches are in the session scratchpad, not in this folder. The CSV is the output of `build.py` there.
