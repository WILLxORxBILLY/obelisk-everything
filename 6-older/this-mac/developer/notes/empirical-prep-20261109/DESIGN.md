# Design, declared before any series was built (agent-written, 2026-11-09 18:18 CST)

Billy's order of 18:12 CST is recorded verbatim in `../reconciliation-20261107/DECISIONS.md`. This file fixes every rule of the extraction and the diagnostics before any daily series exists or has been looked at. Nothing is fitted. Every choice below that his words do not settle is marked **[agent]** and is his to change.

Held-out movements (`climate`, `labour`, `lgbtq`, `anti_asian`, `womens_rights`): no pattern for any of them is written, applied or computed anywhere in this folder. The CCC files hold every protest, so they are read row by row and only the five practice patterns below are applied.

## 1. Sources (read-only)

- CCC: `../cone-model/dynamics-test/ml_pipeline/raw/ccc/` `df_10808404.tab`, `df_10822959.tab` (tab), `ccc-phase3-public.csv` (comma). Columns used: `date`, `valence`, `claims` (or `claims_summary` where `claims` is absent). Exact duplicate rows within a file are dropped (rule C1 of the BLM pipeline). Valence outside {0, 1, 2} is unknown (rule C2).
- Chronologies: `../cone-model/dynamics-test/chronology/` (`triggers.csv`, `organisation.csv`, `outcomes.csv`) for BLM; `../cone-model/generalization/chronology/` (`gun.csv`, `abortion.csv`, `immigration.csv`, `israel_palestine.csv`).

## 2. Channels, per movement, per day (2017-01-01 to 2025-12-22, 3,278 days)

**M and K, the four movements** (PREREGISTRATION.md with Amendment 1, exactly as coded in `../cone-model/generalization/ml_pipeline/run_test_amended.py`):
- pattern (case-insensitive) on the claims text; gun's `shooting` replaced by `mass shooting|school shooting|shooting victims|gun violence`; immigration's `ice\b` by `\bice\b`; gun events whose claims mention `police` excluded;
- multi-issue events (claims match two or more of the four patterns, or the BLM pattern) excluded from every movement's channels;
- K = matched events whose claims match the opposing-side pattern; M = every other matched event. CCC valence is not used.

**M and K, BLM** (Amendment 1 does not cover BLM; its own declared rules C3 and C4, `../cone-model/dynamics-test/ml_pipeline/02_prep.py`): M = claims match the BLM pattern and valence 0 or 1; K = claims mention police, blue lives, back the blue, law enforcement or first responders and valence 2. **[agent]** The multi-issue exclusion is not applied to BLM (its own rules have none); how many BLM M events also match one of the four patterns is reported.

**Trig and Inst** (one evidence rule for all five movements **[agent]**: the pre-registration's qualifying rule, status `established` and at least one independent-chronology listing, counted with the same `nchron` function; day-precision dates only; exact (date, event) duplicates across files dropped). BLM's own E1 rule (national scope, two listings, 9 events, all in 2020 to 2021) is too sparse for a nine-year daily record and is not used.
- **Trig**, the outside events: four movements: `trigger_attack_or_killing`, `trigger_enforcement_action`, `trigger_escalation`, `trigger_video_or_leak`; BLM: `trigger_killing`, `trigger_video_release`.
- **Inst**, the institutional acts: four movements: `trigger_ruling_or_law` (rulings, laws, executive actions); BLM: `verdict_or_charging_decision`, `policy_federal`, `policy_state_local`, from any of its three files.
- **Trig_all**, a variant kept in the data only: every pre-registered trigger type including rulings (four movements), or E1's three types (BLM), under the same evidence rule.
- **[agent]** Billy's order lists court rulings under both Trig and Inst. Rulings are put in Inst only, so the four channels are disjoint; Trig_all keeps the other reading.

Values are event counts per day. Analyses use log(1 + count), as the pre-registration does. Weekly records sum days into Monday weeks 2017-01-02 to 2025-12-22 (470 weeks; 2017-01-01, a Sunday, falls outside).

## 3. The compass placement used for the clock test [agent]

Four poles, one channel each, cell j at 90°·j: **Trig at outer (0°, cell 0), M at output (90°, cell 1), Inst at inner (180°, cell 2), K at input (270°, cell 3).** Trig at outer follows the BLM pipeline's E1 ("shock to the outer cell"); Inst at inner follows Billy's "institutional responses at 180°"; M at output follows the generalization pipeline, whose movement channel is named `output`; K is then at input. The arc clock does not depend on which of M and K is at 90° and which at 270° (swapping them is a mirror, and arcs are mirror-invariant).

## 4. Diagnostic 1: firings the law forbids (C9, `forbidden_firings`, R = 3)

`arc_clock` and `forbidden_firings` are imported from `../model-update-20261109/py/clock_gate.py` read-only (loaded from file, no bytecode written; sha256 at 18:18 CST `b324d84f…de088`, rechecked at run time).

Y[t] = the four poles' values in cell order (Trig, M, Inst, K), two readings: **counts** (each recorded event is one firing of its pole's cell) and **lit** (y = 1 when the pole has any event). Ticks N_t under four clocks, none with a parameter:
- **CAL-D**: one moment per day (T6's naive reading of windows as moments);
- **CAL-W**: one moment per week, on weekly sums;
- **ARC-D**: N_t = `arc_clock` of the day's lit row (A3, a lower bound on the day's moments);
- **EVT-D**: N_t = the day's total recorded events over the four poles (each event one moment of uptake; a dark day ticks none, as under k₀ = 0).

Reported: bad / chances for the ring, and per channel (the same ticks, one cell at a time). Control: the same count after shuffling the days (whole rows, seed 20261109), which keeps each day's content and destroys order.

## 5. Diagnostic 2: calendar-time against moment-time correlation

Pairs Trig → M, K → M, M → K, Inst → M (and Trig_all → M). Pearson correlation of log(1 + x) between X at window t and Y at window t + ℓ:
- **calendar day** and **calendar week**: windows as they come;
- **moment (active-day clock)**: days on which no channel has an event tick no moment and are removed (C1, C7: a dark ring ticks nothing); lag ℓ is then the ℓ-th next active day.
Reported: ℓ = 1, and the largest correlation over ℓ = 1..14 with its lag. Share of dark days per movement.

## 6. Diagnostic 3: the two-anchor spectral compass (`compass_spectral.py`, §7.7)

Imported read-only (sha256 at 18:18 CST `d4738189…cfcd`). Record X = the four channels in cell order (Trig, M, Inst, K), log(1 + x). Predictor K = C₁C₀⁺ (`predictor`, lag 1); `compass_mode`; `place(u, anchors, n=4)`; `direction`; `circulation(K, cells)` (None when two channels round to one cell).

Anchor sets:
- **A1** {Trig: 0°, K: 270°}: outer and input, the placement of §3;
- **A2** {Trig: 0°, M: 270°}: outer and input, with M as the input channel instead;
- **A3** {Trig: 0°, Inst: 180°}: outer and inner. By T8 this cannot fix the turn's sense; `place` should report it ambiguous.

Also reported, needing no anchor: the eigenvalue, each channel's relative phase, and the cyclic order in which the mode carries activity (which channel leads which). χ > 0 means loop order (outer → input → inner → output, decreasing angle). Records: daily (primary), weekly, moment (active days); stability: the daily record split at its midpoint day.

Known-answer check run first: a synthetic four-channel pulse moving in loop order, and its reverse, must give direction +1 and −1 with circulation of the same sign under A1.

## 7. What this is not

Not a rerun of H1 to H4 (BG-8) and not a score of the law: no parameter of the law enters, and nothing is compared with a baseline. No holdout exists or is used.
