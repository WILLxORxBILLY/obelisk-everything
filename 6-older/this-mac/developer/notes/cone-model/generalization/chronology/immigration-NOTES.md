# Immigration chronology: notes (agent-written 2026-11-08)

File: `immigration.csv`, 113 rows, 2017-01-25 to 2025-12-03. Built under `BRIEF.md` in this folder. No file under any `cone-model/*/ml_pipeline/` folder and no CCC file was opened, listed or searched. Nothing was committed, installed or downloaded as a dataset.

## Counts

| type | rows |
|---|---|
| trigger_ruling_or_law | 55 |
| trigger_enforcement_action | 24 |
| trigger_attack_or_killing | 8 |
| trigger_video_or_leak | 4 |
| protest_wave | 9 |
| other | 13 |
| countermovement | 0 |

Status: established 110, reported 1 (2019-07-12 Lights for Liberty: both sources are organiser event pages, not news reports), disputed 1 (2018-01-11 "shithole countries": widely reported, but Trump denied using the words), refuted 1 (2024-09-10 Springfield pet-eating claim: the row records the claim, which city officials and the cited outlets found to be baseless).

Rows that are triggers, established, and listed in at least one independent chronology: 60. The fixed rule in `../PREREGISTRATION.md` uses exactly that.

## How rows were sourced

1. I wrote the candidate event list from the order's list plus events in the independent chronologies below. It includes events that cut both ways: attacks on ICE facilities (Tacoma 2019, Prairieland 2025, Dallas 2025), the Laken Riley killing, the Washington National Guard shooting, Biden-era restrictions, and Texas and Florida state actions.
2. For each event I asked Perplexity (sonar-pro) to find reporting and to confirm the date. I used it only to find sources. Each answer was checked automatically for the event's date in any common format. For every row the date was present, and I also read the answers myself for 18 rows in this file where the date was more likely to be wrong.
3. Every candidate URL was opened with curl. A source was kept only if the page text was at least 1,500 characters long and contained every one of the event's keyword patterns. At most one source was kept per site, and up to three per row. Four sources were opened by hand: the Supreme Court order list of 2017-12-04 (read as a PDF), the Supreme Court docket for 24A931, the ACLU Title 42 explainer, and later the Huwara sources in the other file.
4. Status: **established** means at least two pages from different sites passed the check, or one official text did (Federal Register, White House, a court, an agency). **reported** means one page passed. Overrides are listed above.
5. Specific numbers in the event text were checked against the opened pages where they mattered. Three texts were corrected after checking:
   - CHNV: the "530,000" figure was dropped because no opened page stated it.
   - Dallas: now "one detainee killed, two critically wounded", as the opened PBS and Reuters pages say.
   - OBBBA: "$170 billion" was kept; it appears in two opened pages.

Limits of step 3: a keyword match shows the page is about the event. It does not check every clause of the sentence. For each row I read the source titles (all are listed in the CSV) and dropped mismatched pages in the Israel–Palestine file. For this file I found no mismatched pages. Some sources are weaker than ideal:
- 2017-12-04: two of the pages are a university international-office page and a law-firm update. The Supreme Court order and CNN carry the row.
- 2021-07-16: a litigation tracker and a university page sit next to CNN.

## Independent chronologies checked (every row records yes/no for each)

- WP "Immigration policy of the first Trump administration"
- WP "Immigration policy of the Biden administration"
- WP "Immigration policy of the second Trump administration"
- WP "Deportation in the second Trump administration"
- WP "Protests against Donald Trump"
- UPI, "Donald Trump's 1st-term immigration plan delivered mixed results, 'harsh effects'" (2024-02-09, read via Yahoo syndication)
- Deseret News, "Where things stand with the Trump administration and immigration" (2025-07-09)
- WP "Timeline of the first Trump presidency / Joe Biden presidency / second Trump presidency": 36 quarterly pages, 2017 Q1 to 2025 Q4, treated as one chronology.

Yes counts, in the order above: 20, 9, 15, 15, 12, 8, 12, 42.

The pages were fetched as raw wikitext on 2026-11-08, with references, templates and the "See also"/"References" sections removed. An entry counts as "yes" when the event's pattern (a name, case name, order number or distinctive phrase) appears:
- **Day-by-day presidency timelines:** in the entries within 3 days of the event date.
- **Topic pages:** within 400 characters of the event's year or month-and-day.
- **UPI and Deseret articles:** anywhere in the text.

This is a text match, not a reading of each page. It can miss paraphrased mentions, and it can rarely match a different event with the same name nearby. 40 rows have no listing; most are court rulings and individual deaths in custody that these pages do not mention. AP, Reuters, Pew and Britannica timelines were not used: AP and Reuters pages refuse automated fetches here, and I found no Pew or Britannica immigration chronology for this period.

## Typing decisions

- Deaths in Border Patrol custody (Jakelin Caal Maquín, Felipe Gómez Alonzo, Carlos Gregorio Hernández Vásquez) are typed `trigger_enforcement_action`, not `trigger_attack_or_killing`: they are deaths in custody, not attacks.
- Shootings by agents (Silverio Villegas González, Marimar Martinez) and attacks by others (El Paso 2019, Tacoma, Prairieland, Dallas, Laken Riley, Washington DC 2025) are `trigger_attack_or_killing`.
- Presidential orders, proclamations, memoranda (including the 2025 National Guard federalization) and agency rules are `trigger_ruling_or_law`. Military deployments announced by the Pentagon (2018 border troops) are `other`; the 700 Marines (2025-06-09) are `trigger_enforcement_action`.
- State-level stunts and political events (Texas busing, Martha's Vineyard flights, the "shithole" remark, the Padilla removal, shutdown) are `other`.
- Mahmoud Khalil's arrest (2025-03-08) and Rümeysa Öztürk's detention (2025-03-25) appear in both this file and `israel_palestine.csv`.

## Could not verify, or left out

- **Minneapolis "Operation Metro Surge" (December 2025):** left out; I did not confirm a start date.
- **Supreme Court ruling in Trump v. Illinois on the Illinois Guard deployment (late 2025):** left out; I did not open a source with its date.
- **Individual deaths in ICE detention in 2025:** none added; I did not verify which ones drew national coverage.
- **The 2018 government shutdown over DACA (2018-01-20 to 22):** left out.
- **Mississippi raid:** "about 680" is the figure on the day; later totals differ.
- **Countermovement (pro-enforcement) protest events:** none recorded; I found no nationally covered pro-enforcement rally in the sources opened.
- **Tools:**
  - AP (apnews.com) and Reuters pages could not be opened by curl or WebFetch, so AP and Reuters are under-cited even where Perplexity named them. Reuters appears only where its page loaded.
  - The Firecrawl connector was out of credits for this session.
- **Not verified:** that every page named in a row states every number in the row's sentence. Numbers were checked only where noted above.

## Reproducing

Working scripts and caches are in the session scratchpad, not in this folder: event lists, Perplexity answers, fetched page text, `verify.py`, `chron.py`, `build.py`. The CSV is the output of `build.py`.
