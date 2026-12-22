# The seam to Obelisk: how the daily compass channels map to Obelisk's four poles (agent-written, 2026-11-09)

Written on Billy's order of 18:12 CST (`../reconciliation-20261107/DECISIONS.md`). Sources for Obelisk are `../../handoffs/obelisk-handoff-20261108/CROSSWALK-TO-OBELISK.md` (which checked its claims against the zip) and the passages of `../model-update-20261109/UNIFIED-MODEL-20261109.md` cited below; the zip itself was not opened for this file. Nothing here adopts anything into either model: Billy's ruling of 2026-11-08 stands, "treat our model here as the absolute reference ... be wise about what does or doesn't travel".

## 1. The poles are the same on both sides

| Angle | Obelisk pole (S40, S49) | Our compass (UNIFIED §3.4) | Letter in `cone-model/py/dynamics.py` | Daily channel, placement A1 | Daily channel, placement A2 |
|---|---|---|---|---|---|
| 0° | global | outer | E | Trig (outside events) | Trig |
| 90° | output | output | O | M (the movement's protest events) | K |
| 180° | local | inner | I | Inst (institutional acts) | Inst |
| 270° | input | input | S | K (opposing protest events) | M |

- The angles agree exactly; Obelisk calls them "a placement, not a claim of independence" (S40, S49, as the crosswalk quotes). Our model adds the reading that the plane is the exchange loop and that the loop runs outer → input → inner → output, decreasing angle.
- **A1 is an agent placement** (`DESIGN.md` §3): Trig at outer follows the BLM pipeline (E1 shocks the outer cell); Inst at inner follows Billy's "institutional responses at 180°" in his order; M at output follows the generalization pipeline, whose movement channel is named `output`; K then sits at input. **A2** swaps M and K. Neither is ruled. Which channel is input and which is output is the one choice that sets the sign of the turn (report, Finding 3).
- On these four channels both placements put the same two channels on Obelisk's L–G axis (Trig global, Inst local) and differ only on the I–O axis.

## 2. The record each side receives

**What is handed over** (`data/`, one file per movement, five movements):
- `daily_<movement>.csv`: `date` (ISO, 2017-01-01 to 2025-12-22, 3,278 rows, every calendar day present), then integer event counts `M`, `K`, `Trig`, `Inst`, `Trig_all`. Counts, not logs; analyses take log(1 + count), as the pre-registration does.
- `weekly_<movement>.csv`: the same summed into Monday weeks, 2017-01-02 to 2025-12-22 (470 rows).
- `chronology_events_<movement>.csv`: every chronology row that entered Trig, Inst or Trig_all, with its type, source file, listing count and text, so each count can be traced to its source row.
- `extraction_log.json`: input checksums, row counts, exclusions, and the known-answer checks (all ten M and K totals equal the earlier runs').

**Obelisk's direction reading, from these columns.** UNIFIED §8.2 gives Obelisk's direction as θ = atan2(IO, LG) on its LG and IO items, global 0°, output 90°, local 180°, input 270°; `dynamics.py` gives the same lean as x + iz = (p_E − p_I) + i(p_O − p_S) on shares. For window t, with shares p of the four channels' (log) activity:
- under A1: LG_t = p_Trig − p_Inst, IO_t = p_M − p_K;
- under A2: LG_t the same, IO_t = p_K − p_M.

So the two placements give mirror-image leans (IO negated), and a winding read under one is the reverse winding under the other. This is exactly the mirror that T8 says two opposite anchors cannot remove.

**The moment index.** Obelisk (S46, agent-drafted wording he approved): "moments in order and nothing more ... Moments are not a fourth axis". The active-day clock used here is of that kind: it keeps the order of days on which some channel has an event and drops dark days (our C1 and C7: a dark ring ticks no moment). It carries no magnitude. The event-count clock (EVT-D) does carry a magnitude (moments per day) and so is ours, not Obelisk's.

**What the record is not.** It is a four-channel (quadrant-level) record. Under N4 (UNIFIED §7.4) a quadrant record is a rank-4 projection of the 24-cell ring, with hidden cell states; the hidden-state score estimator (`quadrant_inference.py`) is the declared bridge from such a record to the law's likelihood. Nothing here runs it.

## 3. Where the seam is exact, and where it is not

Exact, with no choice left:
- the four angles and their names (table above);
- the time index (calendar days, every day present) and the moment order (active days);
- the event definitions for M and K in the four movements (PREREGISTRATION Amendment 1, reproduced to the event: 12,818 / 345, 7,985 / 5,097, 24,218 / 435, 37,488 / 2,660 over all dates) and for BLM (its rules C3 and C4: 37,264 / 978);
- every count traceable to a CCC row or a chronology row.

Not yet exact. Each item is a ruling only Billy can make; until he does, a hand-over of the law on these records would carry the mismatch named:
1. **Which channel is input and which is output** (A1 or A2). It fixes the sign of every winding and circulation read on both sides (Obelisk's C-007, "circulation is a nonzero winding of the agent's mean direction through the poles", is the open conjecture this bears on).
2. **K is a pole here and a species in the law.** In the integrated law, M and K are two species on every cell of the ring (`symmetric_poles`, Billy's ruling of 18:08); here K is given one pole of the compass. A record in which each species has its own four poles would need channel data the CCC does not code (where on the compass each protest sits).
3. **Trig and Inst are not firings.** In the law, outside events enter as `extra` or `trigger` amplitudes and institutional acts are deposits of the order; here they are counted like firings at a pole. The refractory test (report, Finding 1) treats them as cells only because `forbidden_firings` needs cells.
4. **The unit of a cell** (UNIFIED §8.1, item 2) and **the clock** (item 4). The refractory test cannot be read without both (report, Finding 1).
5. **Activation.** Obelisk's L2 is given from outside at system level (S44, W-055, W-077); ours is computed by the law (D-11). These records supply neither.
6. **The word "cell"** names Obelisk's placed units outside the cone and our network nodes (D-10).
7. **Obelisk's verdict discipline** (L3 read only with A fixed, L1 = 1, L2 known; S42, S44, S45) is not met by any column here: A is not coded, and L1, L2 are not measured.
8. **The zip's own position** as of 2026-11-07: organise and settle meaning before more science (crosswalk §2). Handing it an empirical law would run against that position unless Billy says otherwise.

## 4. What a hand-over would consist of, once those are ruled

- The five `daily_*.csv` files, with the placement written into each column name (for example `global_Trig`, `output_M`, `local_Inst`, `input_K`), so no reader has to know the placement to read a lean.
- The lean per window (LG, IO) and θ = atan2(IO, LG) computed from those names, in Obelisk's convention.
- The moment index as an ordinal column.
- The diagnostics of this folder as the record of what the data showed before any law was scored on them.
