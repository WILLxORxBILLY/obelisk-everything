# organisation strand: notes (agent-written 2026-11-08)

File: `organisation.csv`, 71 rows, 2013-07-13 to 2025-12-30. Built under `BRIEF.md`. Nothing under `ml_pipeline/` was opened.

## Counts
- By type: org_finance 19, other 15, org_legal 13, org_founding_or_structure 10, org_leadership 7, allegation 4, verdict_or_charging_decision 3.
- By status: established 44, reported 24, refuted 1, alleged 1, disputed 1.
- `other` holds political-tie and stated-ideology rows: the 2015 DNC resolution and BLM's reply, the 2015 "trained Marxists" interview, Venezuela 2015, the M4BL platform, BREATHE Act, the "What We Believe" removal, the Cuba statement, the BLM Chicago post, the 2024 Harris statement, BLM PAC spending, and Mckesson's 2016 candidacy.

## Entities kept separate (the `scope` column names one)
- BLMGNF (Delaware, incorporated 2017-10-16; IRS 501(c)(3) Dec 2020; EIN 82-4862489, which the IRS lists as "Black Lives Matter Foundation Inc", Oakland).
- Its fiscal sponsors: IDEX/Thousand Currents (from 2016-09-06), then Tides (2020-07-02).
- BLM PAC: FEC C00760686, registered 2020-10-07, treasurer Bowers.
- BLM Grassroots (Abdullah), the #BLM10 chapters, BLM Chicago.
- Unaffiliated groups using the name: BLM of Greater Atlanta (Page), the Santa Clarita "Black Lives Matter Foundation" (Barnes), BLM Greater New York (Newsome).
- Black Lives Matter OKC (Dickerson). The DOJ says its fiscal sponsor was Alliance for Global Justice, and it does not call it a BLMGNF affiliate.
- M4BL, Campaign Zero, M4BJ/BLM Canada, and a UK protest organiser (Saleem).

## On the questions Billy asked (findings only)
- **"DNC funding it secretly."**
  - FactCheck.org and PolitiFact (2020-06-12) rated false the claim that donations go to the DNC through ActBlue. Row status: refuted.
  - FEC itemised receipts for BLM PAC show no contributions from "Democratic National" in the 2020, 2022 or 2024 cycles, and none from "DNC" in 2020 or 2022. The 2024 "DNC" query hit the DEMO_KEY rate limit and was not completed.
  - The largest 2020 receipt was SEIU COPE, $150,000.
  - BLM PAC did spend in support of Democratic candidates: Warnock and Ossoff in 2020-21, and Karen Carter Peterson in 2021.
  - In 2015 the network publicly refused DNC affiliation. In 2024 BLMGNF attacked the DNC over Harris's nomination.
  - I found no evidence of DNC funding. Note that this is a name search of itemised FEC records, not proof of absence everywhere.
- **"Marxist leaders."** Cullors's 2015 words are quoted with their source and context, together with PolitiFact's assessment.
- **"Embezzling funds."**
  - Inside BLMGNF, no court finding of embezzlement exists as of 2025-12-31.
  - The BLM Grassroots fraud suit was dismissed (2023-06-27).
  - Indiana's demand ended when BLMGNF produced the records.
  - AP (2025-10-30, anonymous sources) reported a DOJ investigation with subpoenas and a search warrant. BLMGNF says it is not a target. Status: reported.
  - Payments to related parties are established from the Form 990s and AP: Trap Heals/Damon Turner, Cullors Protection/Paul Cullors, Bowers Consulting, Raymond Howard, and Danielle Edwards (CharityWatch only).
  - The criminal fraud cases all involve people outside BLMGNF:
    - Page: convicted, sentenced, and the conviction affirmed on 2025-12-30.
    - Dickerson: indicted, pleaded not guilty, case pending at the end of 2025.
    - Saleem: UK, jailed.

## Name and date discrepancies
- **"Raymond Howell" in the order.** Every source I opened says **Raymond Howard**: board member per the Washington Examiner in 2022, and "Director of Operations", paid $109,375, on the FY2023 Form 990. I used Howard.
- **"Tashella Dickerson."** The DOJ name is Tashella Sheri Amore Dickerson. Wikipedia names a "Rev. T. Sheri Dickinson" of OKC as #BLM10 spokesperson. That is probably the same person, but I did not confirm it, so it is not in the CSV.
- **Hashtag date.** Yes! Magazine gives 2013-07-13; the Wikipedia BLMGNF article gives July 15 for Cullors's hashtag.
- **Page verdict.** The DOJ release is dated 2024-04-18; 13abc implies April 12. The CSV uses month precision.
- **AmazonSmile.** The Denver Gazette reported it on 02-16 and the NY Post on 02-17. The CSV uses 02-16.
- **FY2022 revenue.** The 990 total is $8,489,062 (contributions $9,268,283, offset by a $961,290 loss on asset sales). AP's "just over $9 million" refers to the contributions.
- **Tides suit.** Filed 2024-05-03 according to CharityWatch, which cites the complaint. Some press reports say May 6.

## Could not verify (left out or downgraded)
- Corporate pledges to BLMGNF in 2020 (Amazon, Microsoft, BTS and others, as listed on Wikipedia). I did not open primary or major-outlet sources. AP reported that BLMGNF declined to name donors.
- Monifa Bandele and Makani Themba's 2021-09-03 statement that they never served. Only Wikipedia has it; no original was found.
- Ford Foundation/Borealis "$100 million" Black-Led Movement Fund (2016), and the reported Open Society $33 million. These appear only on Wikipedia, attributed to the Washington Times; I did not open those sources.
- Thousand Currents' $66.5M transfer: one outlet (NYMag). The Wikipedia claim that Cullors signed the transfer on 2020-09-23 (Washington Examiner) was not opened.
- Fundraising relaunched in all 50 states on 2022-07-13 (Wikipedia only).
- Marc Elias as counsel (Wikipedia only). The Adidas trademark withdrawal (March 2023, Reuters, not opened). Quintez Brown's bail posted by BLM Louisville (Feb 2022, not opened). The Obama meeting of 2016-02-18 and Aislinn Pulley declining (no source opened). The 2015 Sanders and Netroots disruptions (left to other strands).
- Outcome of the BLM Grassroots appeal. No Court of Appeal decision was found. I also found no confirmed defamation suit by Bowers.
- Sir Maejor Page's arrest (Sept 2020, 13abc). It is mentioned only in the notes and has no row.
- BLMGNF's own "Black Joy Creators Fellowship" announcement page, the 2020 Impact Report PDF, and the original Cuba Instagram post. blacklivesmatter.com sits behind a Cloudflare check, and the Wayback Machine blocked me after many requests.
- AP pages were read through Wayback copies or AP syndication (KSAT, USA Today, Press Herald, KCRA). justice.gov pages were read through Wayback copies.
- I did not bypass any bot checks. ProPublica's XML files, the Atlantic, the Washington Post, LA Times pages behind a challenge, and Britannica live were all skipped. Britannica was read only from page 1 of a Wayback snapshot.

## in_independent_chronologies
Checked for every row:
- Wikipedia "Black Lives Matter", "George Floyd protests", and "Black Lives Matter Global Network Foundation" (an extra I added; it is not on the brief's list). Plain-text extracts were pulled 2026-11-08 and searched by keyword, and the matching passages were read.
- Britannica page 1 (Wayback 2025-11-18).
- Wikipedia "Timeline of Black Lives Matter" does not exist (API returns "missing").
- I did **not** check AP/Reuters timelines or Pew for organisation events. The field says so on every row.
