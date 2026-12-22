# outcomes strand — notes (agent-written 2026-11-08)

Strand: `outcomes`. Window: 2012-01-01 to 2025-12-31. File: `outcomes.csv`, 102 rows. Built under `BRIEF.md`; nothing under `cone-model/dynamics-test/ml_pipeline/` was opened.

## Counts
By type: policy_state_local 31; policy_federal 29; corporate_or_cultural_adoption 12; public_opinion_measure 12; countermovement 8; other 8; verdict_or_charging_decision 2.
By status: established 46; reported 55; refuted 1; alleged 0; disputed 0.

## Conventions
- Status. `established` means an official record was opened (Federal Register, the House Clerk's roll-call XML, govinfo, a state legislature's bill page, a governor's release, or a DOJ release), or two independent reliable outlets were opened, or a court verdict was reported. `reported` means one reliable outlet was opened. AP stories syndicated on local-station sites count as one outlet (AP). Wikipedia never counts toward `established`.
- Opinion polls. The date is the release date; field dates are given in the event text. Pollster pages count as primary sources.
- Some events are not actions by or for the movement, such as pardons, the Lafayette Square clearing, the NFL's 2018 anthem rule, Dallas 2016 and the Portland 2020 killing. They are typed `other`. "Back the Blue" and anti-riot laws are `policy_state_local`, and the scope column says they belong to the countermovement side.
- The PolitiFact row is `refuted`: the claim that police were not defunded at all was rated Mostly False.
- The `in_independent_chronologies` field was filled by searching the downloaded plain text of each chronology with a pattern for each row, then reading every hit by hand to throw out false matches. "Partial" means the chronology mentions the subject but not this dated event.
  - Wikipedia "Black Lives Matter": 17 rows listed.
  - Wikipedia "George Floyd protests": 10 rows listed, plus 6 partial.
  - Wikipedia "Timeline of Black Lives Matter": no such article. A Wikipedia search for timeline titles found none for BLM or the George Floyd protests.
  - AP timeline "Timeline of events since George Floyd's arrest and murder": the 2022 syndicated version (news4jax), which covers 2020-05-25 to 2022-10. 8 rows listed. Rows outside that span are marked "out of range".
  - Britannica: not checked. HTTP 403, and an archived copy was refused.
  - Pew: only for Pew readings. Its 2025 trend report lists the June 2020, Sept 2020, 2023 and 2025 readings.

## Facts that cut different ways (all in the CSV)
- Reform enacted: NY 50-a repeal; CO SB20-217; MN, MA, MD, IL, WA, CA laws; KY SB 4; Breonna's Law; EO 13929; EO 14074; Juneteenth; DOJ findings and consent decrees.
- Reform failed, rolled back or reversed:
  - The Senate blocked the JUSTICE Act, and the GFJPA passed the House twice but never the Senate.
  - The 2021 Senate talks collapsed.
  - Minneapolis Question 2 lost about 56-44, and Minneapolis cut only $8M.
  - Austin restored police funding under Texas HB 1900, and NBC found budgets restored in 2021.
  - EO 14148 revoked EO 14074, and EO 14288 ordered a review of consent decrees.
  - In May 2025 DOJ dismissed its cases and retracted its findings.
  - BLM Plaza was removed.
  - Walmart, McDonald's and others rolled back DEI programs, and the NFL dropped "End Racism" at the Super Bowl.
- Pro-police and anti-riot laws: LA HB 953; KY HB 14; GA HB 838; FL HB 1; OK HB 1674; IA SF 342.
- Violence:
  - Against protesters: Scarsella 2015; Albuquerque 2020; I-5 Seattle 2020; Foster 2020; Kenosha 2020; the CNN count of 104 vehicle incidents.
  - At or around protests, against police or a counter-protester: Dallas 2016; Danielson 2020.
- Opinion:
  - BLM support (Pew): 43% (2016), 67% (June 2020), 55% (Sept 2020), 51% (2023), 52% (2025). Republicans went 40% → 19% → 22%.
  - Civiqs: 49/24 (June 2020) → 44/43 (late 2021).
  - Gallup 2020: 15% backed abolishing police and 47% backed cutting budgets.
  - Pew 2021: 47% wanted more local police spending.
  - Rasmussen 2015: 78% picked "all lives matter".

## Could not verify (left out, or entered with a weaker status or date)
- Blue Lives Matter's founding (2014-12-20) rests on Wikipedia alone, so it is `reported`. Founder names conflict across sources and were not recorded.
- Sources that were blocked:
  - The Senate's JUSTICE Act roll call at senate.gov was blocked (403). The 55-45 tally comes from CBS and AP.
  - congress.gov, justice.gov (apart from the May 21, 2025 release), leginfo.ca.gov and governor.ny.gov were blocked or returned empty pages. Equivalent sources were used instead: House Clerk XML, govinfo, the Federal Register API, the NY Senate, and AP copies.
- Dates kept at month or year precision:
  - Sessions consent-decree memo: Nov 2018.
  - Task Force final report: May 2015.
  - KY HB 14 signing: March 2017. WCPO says March 20; Reason implies about March 22.
  - Washington Post $49.5B analysis: Aug 2021. Sources give the 23rd or the 24th.
  - Minneapolis and Minnesota Department of Human Rights court-enforceable agreement: 2023.
- Day dates taken from only one source:
  - Perry conviction (2023-04-07): Wikipedia only. The sentencing date was not verified.
  - Foster shooting (2020-07-25) and Kenosha shooting (2020-08-25): days from Wikipedia. The AP pieces opened confirm the events but not the days.
  - California 2021 signing: date from the URL path of the governor's page.
  - Ferguson consent decree approval: date from the STLPR publication date.
- Not verified, left out:
  - DOJ's opening of the Louisville pattern-or-practice probe (reported as April 26, 2021).
  - Meta's and Target's exact DEI rollback dates (Jan 2025).
  - Individual 2020 corporate pledges (Apple, Walmart, Nike).
  - Blackout Tuesday, the AP style change to "Black", and removal of the AMNH Roosevelt statue.
  - Pew readings for Sept 2021 (55%) and March 2022 (56%), which Axios cited.
  - Harvard-Harris May 2024 (45% favourable).
  - The NYT Upshot Civiqs piece of June 10, 2020.
  - SPLC listing "White Lives Matter" as a hate group (Aug 2016).
  - Particular "Back the Blue" rallies, and statements by politicians framed as "All Lives Matter".
- Civiqs' own tracker page rendered no numbers. Civiqs readings come from Daily Kos (which publishes Civiqs) and from NBC.
- Charlottesville 2017 was left out on purpose because it was not a BLM protest. The decision is open to review.

## Tools
- Used: WebSearch and WebFetch; curl for Wikipedia's API, the Federal Register API, House Clerk XML and govinfo.
- Firecrawl was out of credits. Perplexity was not used.
