# Draft contract: the law of motion tested as an event study, 2012–2025 (awaiting Gate A)

Agent-written 2026-11-08 on Billy's ruling "Yes, redesign" (2026-11-08), which answered "Keep the holdout untouched and redesign the test as an event study across 2012–2025?". It replaces the weekly-split test in `../dynamics-test/ml_pipeline/`. That run stopped after step 12 with its holdout untouched.

## Why a new design

On the weekly split, the training years (2017–19) held at most two qualifying events, so the law had nothing to learn its response from. An event study turns that around. Each trigger in the chronology becomes one observation: what happened in the weeks after it. The law must predict that response:
- its shape;
- which channel peaks first;
- how long the countermovement lags.

## The contract

**Unit.** One episode: a qualifying event plus the weeks after it.

**Which events.** Built by script from `../dynamics-test/chronology/triggers.csv`:
- the type is a killing, a video release, or a charging decision or verdict;
- the status is established;
- it is listed in at least one independent chronology;
- events within 2 weeks of an earlier qualifying event merge into that episode, dated by its first event.

Under this rule there are 54 events before merging: 30 in 2012–2016, 17 in 2017–2021 and 7 in 2022–2025. The stricter "two or more listings" rule leaves no events after 2021. Organisation finance and legal entries are not triggers here; they enter as countermovement events as in the first run, and their effect is reported separately.

**Response window.** Weeks −2 to +12 around the episode's first week, one weekly value per channel and week.

**Channels**, used where their data exist:
- **public attention:** Google Trends "black lives matter", US, from 2013;
- **countermovement searches:** Google Trends "blue lives matter" + "back the blue", from 2014;
- **protest events:**
  - Williamson, Trump & Einstein (2018) for August 2014 – August 2015;
  - the Crowd Counting Consortium from 2017;
  - none for September 2015 – December 2016. Episodes there are scored on the Trends channels only.
- **pro-police events:** CCC, from 2017.

**What is predicted, and from what.** For each episode, the response in every channel, from:
- the history before its first week;
- the events known at that time.

The law's network keeps PROOF-DYNAMICS's declared parameters and is run through every earlier event. It is fitted on training episodes only:
- the shock height;
- one gain and one lag-scale per channel.

**Split, by episode date.**
- train: 2012–2016, about 30 events;
- validation: 2017–2021, about 17 events;
- holdout: 2022–2025, about 7 events, touched once.

**Baselines.**
1. No response: every week holds the level of the two weeks before the episode.
2. The average response: for each channel, the mean training-episode response shape scaled to the episode's first-week jump. This is the strongest simple rival.
3. The law with its loop direction removed.

**Metric.**
- **Primary:** mean squared error over all scored episode-weeks and channels, as a ratio to no response.
- **Secondary:** sign tests across episodes: does the countermovement peak after protests and attention? Does attention peak no later than protests? The number of episodes is reported with each test.

**What a result means.** The law is supported only if it beats the average response, the strongest simple rival, on validation and then on the one holdout touch, with the order signs correct.

**Known limits.**
- Only about 7 holdout episodes.
- Protest counts are missing for September 2015 – December 2016.
- The CCC phase change in 2021.
- The chronology was built in this session. It was built without opening the series, but it is still one team's chronology.

## Data still needed (each with Billy's yes)

1. **`BLM_protests_2014.08.09-2015.08.09.tab`:** 139,601 bytes, Harvard Dataverse doi:10.7910/DVN/L2GSK6 (Williamson, Trump & Einstein 2018), CC0 1.0. Its codebook, `Codebook for BLM Protests File.docx`, is 57,618 bytes.
2. **Google Trends via Supermetrics,** US, web, weekly:
   - "black lives matter" for 2012-06-01 to 2017-05-31;
   - "blue lives matter" + "back the blue" for the same span.

   These are two queries. Five years is the longest window Trends reports weekly, and this one overlaps the existing 2017–2021 windows by five months, which is where they are joined. January to May 2012 is not covered. The phrase "black lives matter" did not exist until July 2013, so this loses no attention data, but the Trayvon Martin killing (February 2012) has no Trends response window.

- Gate A: approved 2026-11-08
  Billy, 2026-11-08, asked "Approve the event-study contract (Gate A) and its two data pulls?", answered: "Approve Gate A".
