# Empirical preparation on the five practice movements: daily channels and parameter-free diagnostics (agent-written, 2026-11-09)

Billy's order of 18:12 CST is recorded verbatim in `../reconciliation-20261107/DECISIONS.md`. The design was written down at 18:18 CST, before any series existed (`DESIGN.md`). Choices his words do not settle are marked **[agent]** there and are his to change. Nothing was fitted, nothing was committed, and no data of the five held-out movements was opened: no pattern for any of them is written or applied anywhere in this folder.

## Findings first

1. **The data are built and check out.** The daily M and K counts reproduce the earlier runs exactly: all ten totals match, the four movements under Amendment 1 and BLM under its own rules.
2. **Refractory exclusion (C9): the data do not show it under any clock available.** The share of forbidden firings is never near zero: 7% to 16% per day, 22% to 24% per week, and 1% to 6% under the most generous clock. Shuffling the days barely lowers it. The ordered record breaks the rule slightly *more* than a shuffled one, which is the busy-follows-busy pattern C9 attributes to cascades. The test cannot be read as for or against the law until two rulings are made: what one cell is in the data, and what the clock is.
3. **Calendar time against moment time.** Weekly bucketing raises every correlation, by a factor of about 1.2 to 4. Dropping dark days, as the moment clock does, lowers the correlations for gun, abortion and immigration and leaves them about the same for BLM and Israel–Palestine. Daily protest counts have strong weekday cycles (Saturday peaks; Wednesday for gun). These produce correlation peaks at lag 7 that are calendar artifacts.
4. **The compass.**
   - **No rotating mode of any strength.** The lag-1 predictor has only real (non-turning) modes at strength 0.46 to 0.91. Where a turning pair exists at all, its strength is at most 0.066. BLM and Israel–Palestine have none in any record.
   - **χ > 0 does not hold across the five, under either placement.** On the declared placement (A1, Trig 0°, M 90°, Inst 180°, K 270°), χ is negative for BLM and gun, positive for immigration, about zero for abortion daily, and mixed for Israel–Palestine. Swapping M and K (A2) negates every value, so neither placement gives χ > 0 for all five.
   - **Opposite anchors leave the direction undecided on real data too.** Anchoring triggers at 0° and institutional acts at 180° was ambiguous in every record that had a turning mode. That is T8.

## 1. The daily channels (Task 1)

Built by `py/extract_daily.py` (standard library and numpy), into `data/`. Window 2017-01-01 to 2025-12-22 (3,278 days); weekly files on Monday weeks 2017-01-02 to 2025-12-22 (470 weeks).

| Movement | M | K | Trig | Inst | Trig_all | Days with M | Days with K | Dark days |
|---|---|---|---|---|---|---|---|---|
| blm | 36,663 | 975 | 13 | 28 | 24 | 2,672 | 409 | 18.1% |
| gun | 12,768 | 343 | 75 | 16 | 91 | 1,672 | 232 | 45.9% |
| abortion | 7,938 | 5,059 | 3 | 50 | 53 | 1,256 | 1,165 | 49.6% |
| immigration | 16,492 | 418 | 22 | 38 | 60 | 2,578 | 307 | 20.0% |
| israel_palestine | 34,142 | 2,476 | 47 | 6 | 53 | 1,566 | 785 | 51.5% |

Counts are events inside the window. A dark day is one on which none of M, K, Trig and Inst has an event.

**How each channel was built:**
- **M and K, the four movements:** Amendment 1, exactly as in `run_test_amended.py`. That means the corrected patterns, gun claims mentioning police excluded, multi-issue events excluded (12,078 events), and the side read from the claims text.
- **M and K, BLM:** its own rules C3 and C4. That means the BLM pattern with valence 0 or 1, and pro-police claims with valence 2. Amendment 1 does not cover BLM.
  - **[agent]** No multi-issue exclusion was applied to BLM. 3,332 BLM M events also match one of the four patterns.
- **Trig and Inst:** one evidence rule for all five movements **[agent]**, the pre-registration's: status established, at least one independent-chronology listing, and a date known to the day.
  - Trig = attacks or killings, enforcement actions, escalations, videos or leaks.
  - Inst = rulings, laws and executive actions. For BLM: verdicts or charging decisions, and federal, state and local policy.
  - Trig_all keeps every pre-registered trigger type, rulings included.
  - **[agent]** Billy's order lists court rulings under both Trig and Inst. They went to Inst only, so the four channels do not overlap.
  - Consequence: abortion's Trig channel has 3 events, because its triggers are almost all rulings. Its Trig_all channel has 53. BLM's own stricter E1 rule (9 events) was not used.

**Checks:**
- Every M and K total over all dates equals the earlier runs': gun 12,818 / 345, abortion 7,985 / 5,097, immigration 24,218 / 435, Israel–Palestine 37,488 / 2,660, BLM 37,264 / 978.
- CCC rows read: 72,181, 139,823 and 63,147, the same as the BLM pipeline's.
- The CCC phase-3 file runs to 2026-05-31. Its 2026 events (for immigration, about 7,600) fall outside the ordered window and are not in the series.

## 2. Firings the law forbids (Task 2, C9)

`arc_clock` and `forbidden_firings` were imported read-only from `../model-update-20261109/py/clock_gate.py`, R = 3. Each day is a ring of four pole cells (Trig, M, Inst, K), with one channel per pole. A pole has "fired" if it has any event that day (the *lit* reading; the *counts* reading is in `results/TABLES.md`, table T1).

Each number below is the share of chances that are forbidden firings. The shuffled column is the same record with its days in random order.

| Movement | Calendar day | Day, shuffled | Calendar week | Week, shuffled | Event clock | Event clock, shuffled | M alone, event clock | K alone, event clock |
|---|---|---|---|---|---|---|---|---|
| blm | 0.158 | 0.136 | 0.230 | 0.212 | 0.023 | 0.012 | 0.081 | 0.000 |
| gun | 0.074 | 0.057 | 0.217 | 0.204 | 0.046 | 0.039 | 0.144 | 0.005 |
| abortion | 0.100 | 0.058 | 0.235 | 0.209 | 0.019 | 0.011 | 0.025 | 0.048 |
| immigration | 0.137 | 0.130 | 0.224 | 0.205 | 0.063 | 0.060 | 0.194 | 0.006 |
| israel_palestine | 0.113 | 0.061 | 0.241 | 0.204 | 0.010 | 0.005 | 0.035 | 0.000 |

The four clocks:
- **Calendar day:** one moment per day.
- **Calendar week:** one moment per week.
- **Event clock:** one moment per recorded event, so a dark day ticks none.
- **Arc clock:** the longest lit arc (A3). It gives the same numbers as the calendar day, to within three firings, because M and K sit on opposite poles. A day lit only on M and K has an arc of 1.

**What this shows:**
- **No clock brings the forbidden share near zero.** Calendar windows give 7% to 24%. Even the event clock, which gives busy days the most moments, leaves 1% to 6% overall and up to 19% for M alone.
- **Order adds violations rather than removing them.** The ordered record is always above the shuffled one, by 0.003 to 0.052. If the record were a refractory wave, order would produce lulls and fall below the shuffle. It goes the other way: busy days follow busy days. C9 calls that the cascade signature, and A4 says calendar windows produce it.
- **M carries the violations; K mostly does not.** K is sparse, so it rarely fires on consecutive low-activity days.

**What this cannot show, and why.** C9 is a yes-or-no test only when the clock N_t is known, and T6 says window counts cannot supply it. Two things are missing:
- **The unit of a cell** (UNIFIED §8.1, item 2). A CCC channel is many protests in many places, and the test needs it to be one cell. If a pole is six cells, as in the quadrant coding, the second condition of C9 loses its force.
- **The clock** (§8.1, item 4). Each clock tried here is a declared guess. The event clock is partly circular, since it reads the moments off the same counts it then tests.

So these numbers are a description of the record, not a verdict on the law.

## 3. Calendar-time against moment-time correlation (Task 2)

Lag-1 Pearson correlations of log(1 + count). "Moment" is the active-day clock: dark days removed, lag 1 = the next active day. Lags 1 to 14 and their maxima are in `results/TABLES.md`, table T2.

| Movement | Record | Trig→M | K→M | M→K | Inst→M |
|---|---|---|---|---|---|
| blm | day | 0.060 | 0.391 | 0.401 | 0.122 |
| blm | moment | 0.058 | 0.402 | 0.418 | 0.130 |
| blm | week | 0.141 | 0.565 | 0.590 | 0.233 |
| gun | day | 0.089 | 0.159 | 0.110 | 0.073 |
| gun | moment | 0.062 | 0.074 | 0.036 | 0.077 |
| gun | week | 0.223 | 0.290 | 0.300 | 0.114 |
| abortion | day | 0.062 | 0.495 | 0.419 | 0.101 |
| abortion | moment | 0.055 | 0.291 | 0.166 | 0.054 |
| abortion | week | 0.109 | 0.681 | 0.642 | 0.169 |
| immigration | day | 0.088 | 0.037 | 0.042 | 0.064 |
| immigration | moment | 0.084 | −0.027 | −0.019 | 0.052 |
| immigration | week | 0.356 | 0.107 | 0.086 | 0.256 |
| israel_palestine | day | 0.170 | 0.784 | 0.805 | 0.022 |
| israel_palestine | moment | 0.134 | 0.733 | 0.772 | −0.004 |
| israel_palestine | week | 0.452 | 0.938 | 0.932 | 0.059 |

**What the table shows:**
- **Weeks inflate every pair.** Immigration's Trig→M goes from 0.088 by day to 0.356 by week, and Israel–Palestine's K→M from 0.784 to 0.938. Summing seven days mixes "the same week" with "the next week", so a weekly lag-1 correlation is mostly co-occurrence.
- **Moment time lowers what shared quiet had propped up.** Removing dark days removes the days on which both series are zero together. Pairs that looked linked only through shared quiet fall:
  - gun K→M: 0.159 to 0.074;
  - abortion M→K: 0.419 to 0.166;
  - immigration K→M: 0.037 to −0.027.
  BLM holds or rises slightly (K→M 0.391 to 0.402, M→K 0.401 to 0.418). Israel–Palestine holds (0.784 to 0.733). In both, M and K move together on active days.
- **Triggers barely predict next-day protests.** Trig→M is 0.06 to 0.17 by day and in moment time; by week it rises to between 0.11 and 0.45. Trig_all→M (rulings included) is 0.10 to 0.17 by day (table T2).
- **The lag-7 peaks are calendar artifacts.** BLM's K→M and M→K, and Israel–Palestine's Trig→M, peak at lag 7. Protest counts cluster by weekday:
  - Saturdays carry 24% (BLM), 41% (abortion) and 36% (immigration) of M events;
  - gun's Wednesday carries 42%.
  A moment clock would have to remove this cycle. The active-day clock does not, because almost every weekday is active.

## 4. The two-anchor spectral compass (Task 3)

`compass_spectral.py` was imported read-only. The record is the four channels in cell order (Trig, M, Inst, K) as log(1 + count), with predictor K = C₁C₀⁺ at lag 1. The known-answer check passed first: a synthetic pulse in loop order gives direction +1 and positive circulation under A1, and its reverse gives −1 and negative; with Trig at 0° and Inst at 180° the encoder reports "ambiguous".

| Movement | Strongest mode \|λ\| | Strongest turning \|λ\| | χ_decl daily | χ_decl weekly | χ_decl moment | Years + / − | Trig 0° with Inst 180° ambiguous |
|---|---|---|---|---|---|---|---|
| blm | 0.842 | none | −0.609 | −0.286 | −0.739 | 0 / 3 | in the 1 record with a turning mode |
| gun | 0.460 | 0.026 | −0.563 | −0.488 | −0.423 | 1 / 6 | in all 3 records with one |
| abortion | 0.624 | none | −0.013 | −0.772 | −0.032 | 2 / 0 | in both records with one |
| immigration | 0.508 | 0.040 | +0.169 | +0.128 | +0.198 | 3 / 2 | in all 5 records |
| israel_palestine | 0.905 | none | −0.225 | +0.172 | −0.290 | 1 / 2 | no record has a turning mode |

How to read the columns:
- **Strongest mode and strongest turning mode:** eigenvalues of the daily predictor. Weekly, moment and half-record values are in table T4.
- **χ_decl:** E5's circulation on the declared placement A1, as a share of all ring traffic. Positive means loop order, Trig → K → Inst → M. Under A2 (M and K swapped) every value has its sign reversed.
- **Years + / −:** calendar years with a positive or a negative sign. A year counts only if all four channels have events in it.

Added after the first run, at 18:25 CST, and exploratory: the strength columns, χ_decl, and the per-year signs. The reason is below.

**Finding 1: the encoder's own reading is noise on these records.**
- The encoder reads its placement from the turning mode with the largest real part. On every record that mode is weak: |λ| at most 0.066, against real modes of 0.41 to 0.97. Where there is no turning pair at all, the encoder has nothing to read.
- So its placements and E5 signs (table T3) are not a measurement. Its lead orders change from record to record within a movement. Its misfit at the second anchor is 19° to 89°.
- That is why χ_decl was added. It reads the circulation directly on the declared placement, with every channel put on unit variance first. Without that rescaling the circulation depends on the channels' units; the placement does not.

**Finding 2: χ > 0 does not hold across all five.**
- Under A1, daily: negative for BLM, gun and Israel–Palestine, positive for immigration, about zero for abortion (−0.013).
- Under A2 those signs reverse: 3 positive, 1 negative, 1 about zero.
- Weekly records change the picture for two movements. Israel–Palestine's sign reverses (−0.225 daily, +0.172 weekly). Abortion goes from about zero daily to strongly negative weekly (−0.772).
- By year, only BLM (0 / 3) and gun (1 / 6) keep one sign. BLM's three countable years (2020, 2021, 2023) are the only years in which it has both a trigger and an institutional act.

**Finding 3: what drives the sign.** The daily circulation split by ring link (positive values read in the direction Trig → M → Inst → K, which is A2's loop order and A1's reverse):

| Movement | Trig leads M | M leads Inst | Inst leads K | K leads Trig | M leads K (off the ring) |
|---|---|---|---|---|---|
| blm | +0.018 | +0.082 | +0.009 | +0.023 | +0.170 |
| gun | +0.071 | −0.001 | +0.079 | +0.005 | +0.032 |
| abortion | +0.037 | −0.055 | +0.070 | −0.049 | −0.054 |
| immigration | −0.052 | +0.015 | +0.009 | −0.016 | +0.018 |
| israel_palestine | −0.048 | +0.025 | −0.019 | +0.097 | +0.291 |

- **In BLM and gun, triggers lead protests and protests lead institutional acts.** The order is the intuitive one: shock, protest, institutional response.
- **In immigration and Israel–Palestine, protests lead the dated triggers.** Chronology events there tend to come after protest activity.
- **The counter follows the movement in BLM and Israel–Palestine** (+0.17, +0.29). In abortion the opposing side leads (−0.05). The earlier H1 tally, pooled over the four non-BLM movements, had opposing peaks before the movement 29 times and after it 26 times.
- **The strongest lead-lag in the data, M with K, is off the four-pole ring.** M and K sit opposite each other, so χ does not see it.
- **Small counts.** BLM's Trig has 13 events and abortion's 3, so the links through Trig rest on very few events.

## 5. The seam to Obelisk (Task 4)

`OBELISK-SEAM.md`:
- **Exact:** the poles are the same on both sides (global, output, local and input at 0°, 90°, 180° and 270°), and so are the record's format and its moment order.
- **Not yet exact:** eight things, each a ruling of Billy's or an open item.
  - The first is A1 against A2. It sets the sign of every winding read, and it bears on Obelisk's open C-007.
  - Others: K is a species in the law but a pole here; Trig and Inst are not firings; the unit of a cell and the clock are unruled.
- **"Zero impedance mismatch" cannot be promised yet.** The data side is typed, so those rulings are all that remains.

## 6. Record of the run

- **Held-out movements:** nothing of `climate`, `labour`, `lgbtq`, `anti_asian` or `womens_rights` was opened, written or applied. The CCC files were read row by row with only the five practice patterns.
- **Model files read-only.**
  - `compass_spectral.py` was unchanged at run time (sha256 `d4738189…cfcd`).
  - `clock_gate.py` changed on disk at 18:20 CST, after the design hash of 18:18. The parallel session working on Billy's 18:08 order was editing it.
  - The two functions used here are byte-identical to the 18:18 version (the same version committed at HEAD). This was checked by hashing their source in both files.
  - No bytecode was written into that folder.
- **Changes after the first run** (exploratory, labelled in the code and here):
  - the eigenvalue strengths, χ_decl on unit-variance channels, its per-link split and its per-year signs, added at 18:25 to 18:30 CST;
  - a weekday-share check of the lag-7 peaks.
  Nothing in `DESIGN.md` was changed after data existed.
- **Not done:**
  - no fitting and no scoring of the law against a baseline;
  - no rerun of H1 to H4 (BG-8);
  - no ml-pipeline gate, since nothing is trained or scored;
  - no commit.
- **Reproduce** (from `notes/empirical-prep-20261109/`, about 20 seconds):
  - `/Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B py/extract_daily.py`
  - then `/Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B py/diagnostics.py`

**Files:**
- `DESIGN.md`
- `py/extract_daily.py`, `py/diagnostics.py`
- `data/`: `daily_*.csv`, `weekly_*.csv`, `chronology_events_*.csv`, `extraction_log.json`
- `results/`: `diagnostics.json`, `TABLES.md`, which holds every table, including those condensed here
- `OBELISK-SEAM.md`
- this report

## 7. Open, for Billy

Each of these is his to decide. They will be put to him one at a time:
- which channel sits at input and which at output (A1 or A2);
- whether court rulings belong to Trig, to Inst, or to both;
- what one cell is in protest data;
- what the clock is.
