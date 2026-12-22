# Trans and LGBTQ rights chronology: notes (agent-written 2026-11-09)

File: `lgbtq.csv`, US, 2016-01-01 to 2025-12-31, 87 rows. Built blind (no CCC, Trends or any protest or search series opened or searched).

## How it was built
- Events drafted from general knowledge of national coverage, then each checked against pages actually fetched. Perplexity (sonar-pro) was used only to find candidate URLs; every cited page was opened (fetched with curl) and kept only if it returned the page, mentioned the event's key terms, and either was published within -1 to +10 days of the event date or stated the event's month and day. Up to three sources per row: core official pages (supremecourt.gov, Federal Register, govinfo, White House, DOJ, state legislatures) first, then national outlets, then other pages.
- `status`: established = an official page, or two independent outlets, passed that check. All 87 rows ended established. Pulse (2016-06-12) had only NPR from the search; CNN and BBC pages were added by hand and passed the same check.
- Some "official" sources are statements by members of Congress or state attorneys general on the day, not the act itself; they establish date and fact but are not the primary text.

## Independent chronologies checked (`in_independent_chronologies`)
1. Wikipedia "Timeline of LGBTQ history in the United States", 2016 onward (sparse; ends early 2021)
2. Wikipedia "<year> in LGBTQ rights" (2016 to 2025 pages; worldwide, the event's month section of its own year page)
3. Wikipedia "LGBTQ rights in the United States"
4. Wikipedia "Transgender rights in the United States"
5. CNN "LGBTQ Rights Milestones Fast Facts" (fetched 2026-11-09)

Wikitext fetched 2026-11-09, references stripped before matching. Method: a distinctive pattern per event searched in each text; a "yes" needs the match near the event's date (month and day, or month and year; on the two long topical Wikipedia pages, the year within about 150 characters). Every match that met only the loose year rule was read by hand; ten were set to "no" because the text referred to a different step of the same case (for example the October 2016 cert grant rather than the April 2016 4th Circuit ruling in Grimm, or the Respect for Marriage Act's enactment rather than the House or Senate vote). "No" means not found by this check, not proof of absence. Example: Club Q appears in these pages only inside a reference title, so it is "no" everywhere.

## Judgment calls
- Typed by definition, not by expected effect. Court decisions, laws, executive orders, regulations, ballot measures and the Trump 2017 tweet announcing the military ban (later formalised by memo) are `trigger_ruling_or_law`. Bans being put into effect, the Texas child-abuse investigation directive, the Zephyr censure, the Capitol restroom rule, the Stonewall website edit and the end of the 988 LGBTQ youth line are `trigger_enforcement_action`.
- The New York Times report on the HHS "sex definition" memo (2018-10-21) is `trigger_video_or_leak`.
- Nex Benedict (2024-02-08) is typed `trigger_attack_or_killing`: the student died the day after a school fight that drew national coverage; the medical examiner ruled the death a suicide, as the event text says. Laura Ann Carleton (2023-08-18) is included as a killing over a Pride flag.
- The NCAA moves (2016-09-12, 2025-02-06) and the HRC "state of emergency" (2023-06-06) are `other`.
- Justice Thomas's Dobbs concurrence (2022-06-24) is included here because it named Obergefell and Lawrence; it is not abortion content for this movement.
- Shootings by people reported to be transgender (Nashville 2023-03-27, Minneapolis 2025-08-27) and the 2025 Charlie Kirk killing (suspect's partner reported to be transgender) were left out: they did not target LGBTQ people, and typing them as triggers for this movement would be a judgment the brief does not support.

## Gaps and could not verify
- The file leans to rulings and laws (73 of 87). Single "wave" rows (`trigger_escalation`, e.g. record numbers of anti-LGBTQ state bills in 2021 and 2023) were not added because no dated single event could be sourced in the time available; individual state laws are listed instead, but only the largest ones (AR, AL, TN, FL, TX, ID, MS, IA). Many state bans of 2021 to 2025 are not listed one by one.
- No `countermovement` rows (e.g. the 2023 Bud Light and Target boycotts) were added.
- Firecrawl credits were exhausted and Britannica refused fetches, so no Britannica, AP or Pew timeline was used.
