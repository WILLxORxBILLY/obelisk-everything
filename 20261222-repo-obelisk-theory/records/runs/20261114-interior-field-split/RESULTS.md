# Interior field meeting the exterior at the cone's surface: both signs of the split (scratch, 2026-11-14)

Scratch only. Nothing in the repository was touched and no ruling was recorded on W-098. Every number here is a fact about a model
built for this test. None of it is a test against the world, and none of the rules below is approved text.

## What was built

- **Outside:** the shadow baseline. Each outside place sends; its send spreads evenly (in angle) over the stretch of surface between
  its two cast points; the surface sends a share back to the places that lit it; each place answers what it hears with gain, capped at
  the gain.
- **Inside:** a field filling the cone. It is fed at the surface by what the surface takes in, spreads through the inside (reach 0.2 of
  the cone's height), and leaks at rate 0.75. Nothing crosses the centre line or the base.
- **The split at each band of the surface** compares the inside field's level just behind the band (Q) with the outside's level just in
  front of it (E).
  - Sharpening: share sent back = Q / (Q + E). With the outside held fixed, building the inside raises the share sent back.
  - Softening: share sent back = E / (Q + E). With the outside held fixed, building the inside lowers it.
- **Main setting:** everything the surface absorbs is fed into the inside field (Will's sentence W-095: "whatever energy the cone
  doesn't reflect, it absorbs"). The first runs fed in only about 28% (they matched the inside level to the old ring stores); a checker
  caught that. They are kept below as a sensitivity row.
- A trace of background (no place sends less than 1e-14) is used in the onset runs, because exact zero traps a run under these rules.

## 1. Settle or tip

Nothing can run away under either sign, but that is built in: the borrowed answer rule caps every place at the gain.

**Sharpening settles.** One resting state per gain, the same from every start tried and going up or down in gain, and the same with
the outside 10 times slower up to 100 times faster. No swinging in any run. The share sent back is the same at every gain from 1.6 to
12: 0.63 to 0.64 overall (about 0.73 next to A, 0.65 midway, 0.54 at the rim). Raising the gain raises both fields in proportion.

**Softening tips, band by band.** Where the inside stands high against the outside in front of it, the surface opens, takes in
everything, sends nothing back, and the outside there goes dark. What is left is a lit ring toward the rim.
- At the default speeds every run came to rest.
- It depends on the start: between about 1.8 and 2.9 a dark and a lit resting state both exist.
- With a fast outside it does not always settle (start lit, trace 1e-14, 24 bands):

| outside faster by | gain 2.5 | 3 | 4 | 6 | 8 | 12 and 20 |
|---|---|---|---|---|---|---|
| 1 (default) | rests lit | rests | rests | rests | rests | rests |
| 3 | goes dark | rests | rests | rests | rests | rests |
| 10 | goes dark | flashes | rests | rests | rests | rests |
| 30 | goes dark | flashes | flashes | rests | rests | rests |
| 100 | goes dark | flashes | flashes | swings 0.14 to 0.69 | swings 0.98 to 1.13 | rests |

  "Flashes": it lights (at 30 and 100 times faster, all the way to the mirror level (gain - 1)/3), the inside fills, it goes dark, the
  inside drains, it lights again. The period depends
  on the trace: 53, 34, 21 for traces 1e-14, 1e-8, 1e-4. With exact zero allowed it goes dark once and stays dark.
  "Swings": a steady cycle that never goes dark, period about 3. Seen on 24 and 48 bands and with a 4 times smaller time step
  (48 bands, gain 6: 0.21 to 0.60).
  The adversary's own cases, reproduced here: softening, gain 13.05, reach 0.25, uptake 4.52, loss 0.47, outside rate 23.4: outside
  total between 0.746 and 1.239, period 3.65 (time steps 0.001 and 0.0003). Ring stores, gain 8.98, uptake 10.09, loss 0.87, outside
  rate 28.2: 0.303 to 0.505, period 3.57.

## 2. Least gain

Main setting (everything absorbed fed in, reach 0.2):
- Sharpening: **1.56 to 1.57**, on 24 and 48 bands. It lights from any faint start and grows from nothing (outside total 0.003 at 1.57,
  0.14 at 2, 0.47 at 3, 0.81 at 4).
- Softening: a lit resting state exists from **about 1.8 to 1.9** (2.15, 1.94, 1.84 on 12, 24, 48 bands: still drifting down). From an
  even trace-level background it stays dark up to **2.9**. From a faint start with inside equal to outside it lit at 2.6. Second
  checker, exact zero allowed: 2.07 from a faint start, 2.82 from a full inside.

How the onsets move with choices that are not Will's (24 bands, steps of 0.05; softening as "lit state exists from / dark holds to"):

| set-up | sharpening | softening |
|---|---|---|
| everything fed in, reach 0.2 | 1.56 | about 1.85 / 2.9 |
| everything fed in, reach 0.1 | 1.45 | 2.4 / 3.2 |
| everything fed in, reach 0.5 | 1.75 | 1.7 / 2.75 |
| 30% fed in | 2.25 | 1.35, one onset |
| 28% fed in (the first runs) | 2.25 | 1.29, one onset |
| 3 times fed in | 1.3 | does not light up to 4 |
| ring stores (the old surface stores) | 2.49 | 1.22 |
| outside level taken as what arrives at the band, everything fed in | 1.5 | does not light up to 4; lit at 8 |

The stronger the inside builds per unit absorbed, the lower sharpening's onset and the higher softening's. Which sign lights first
flips between 30% and 100% fed in.

Baselines added by the author, main setting: the records' store rule (share sent back = inside level, capped at 1) holds a lit state
from 1.93 to 1.95 with a jump and needs a push at every gain. Its mirror image (share = 1 minus inside level) is lit from gain 1 as a
perfect mirror; the inside starts to fill at 1.15, after which the outside total is held at 0.070 to 0.075 from gain 1.6 to 4.

## 3. Shapes at rest (main setting)

**Sharpening, gain 4** (12 / 24 / 48 bands): outside total 0.803 / 0.806 / 0.806. Outside lit everywhere and nearly level: 2.60 next to
A, 2.45 midway, 2.19 at the rim. Inside fullest next to A: about 7 there (6.6 / 7.1 / 7.3, not settled on the grid), 4.5 midway, 2.6
at the rim. Inside total 0.39 (equal to what the surface takes in, divided by the loss). Same shape at every gain.

**Softening, gain 4:** outside total 0.129 / 0.127 / 0.126. Lit only from radius 0.67 to the rim on all three grids; dark inside that,
where the surface sends back nothing. Share sent back 0.35 overall, 0.61 at the rim. Outside 2.0 to 2.1 at the rim. Inside fullest at
radius about 0.79 (1.4), 0.58 next to A.

**Softening as the gain rises:** lit from radius 0.83 at gain 2, 0.75 at 3, 0.67 at 4, 0.46 at 6, 0.25 at 8, lit everywhere by 12. At
gain 12: outside 9.3 at the rim, 6.8 midway, about 2 next to A (2.8 / 1.9 / 1.5 on the three grids, falling); share sent back 0.23;
inside fullest next to A (about 45).

Not robust:
- With the outside level taken as what arrives at the band: sharpening is still lit everywhere and nearly level, but its brightest
  place is the rim (2.67 next to A, 2.47 midway, 2.83 at the rim at gain 4). Softening has no dark patch at A; at gain 8 it is lit
  everywhere, brightest midway (2.37), dim next to A (0.84) and at the rim (0.10).
- With 28% fed in, softening's dark patch next to A closes by gain 2.5 (radius 0.46 at onset, 0.25 at 1.8, same on 12, 24 and 48
  bands), and at gain 4 everything is lit, darkest next to A.
- Values in the band next to A are not settled at 24 bands.

Held in every set-up tried (both feed strengths, reach 0.1 to 0.5, both meanings of the outside level, open base, ring stores):
- Sharpening: exactly one resting state per gain, lit everywhere above its onset, growing from nothing at the onset, reached from every
  start, with the share sent back the same at every gain (0.44 at 28% fed in, 0.57 to 0.70 with everything fed in, depending on the
  reach) and the inside fullest next to A.
- Softening: it is the only one of the two whose outcome ever depended on the start or on the relative speeds, and the only one that
  left part of the outside dark at rest. The dark part is around A in every set-up that uses the outside place's own level (it lasts
  to gain 2.5 at 28% fed in and to about 11 with everything fed in). When the outside level is what arrives, the whole outside stays
  dark up to gain 4 and the dim end at gain 8 is the rim.

Not held: which sign sends back more (softening 0.35 against sharpening 0.63 at gain 4 with everything fed in; 0.71 against 0.44 at
28%), and how level the outside is under sharpening (16% from A to the rim with everything fed in, 33% at 28%).

## What is whose

- **Will's, in the instruction:** an interior field inside the cone meeting the exterior at the boundary; the split into reflected and
  absorbed, with the absorbed part feeding the interior; the split set by the contrast between the two fields at that band; both
  signs; the shadow baseline; scratch only.
- **Will's earlier sentence (W-095):** "whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then
  changes the interior structure". This is why everything absorbed is fed in.
- **From the records, agent-written and unapproved:** how the reply is shared out among the places that lit a band (C-079); the capped
  answer rule and the constants, loss 0.75 and outside rate 1 (C-049); the store rule used as a baseline (C-045 / C-080).
- **Made up for this test:** how the shadow spreads (evenly in angle), which sets aside the even split and the adding of the two arms
  (W-097, W-098) and the "two points" of W-100 for this run only; that the inside spreads like diffusion and leaks (Will's typed
  "diffusion being the countervailing force i guess?" is a question, not a ruling); the reach; the closed base; the two formulas for
  the split; what counts as the outside level at a band; the unit that lets an inside level be compared with an outside level.

## Checks

- Blind rebuild from the written definition (different stepping and quadrature), on the 28% version: 47 of 50 numbers matched. The
  three misses were softening thresholds from particular starts, off by 0.02 to 0.045; those are start-dependent basin edges, not
  well-defined numbers.
- Second checker, everything fed in, exact zero allowed: sharpening 1.560; softening 2.070 (faint start) and 2.819 (full inside);
  store rule 1.928; mirror image tips at 1.154. Mine: 1.56 to 1.57; about 1.85 to 2.9; 1.93 to 1.95; 1.15.
- Adversary: found the swinging, the unsettled values next to A, and the dependence on what "outside level" means. All three are
  reproduced above.

## The author's errors found on the way

1. The first runs fed only 28% of what the surface absorbs into the inside.
2. A "history-dependent dark patch" under softening was numerical underflow. With a trace of background the up and down sweeps agree.
3. Several "goes dark for good" results were traps of exact zero or of the stop rule.
4. One mirror-state result came from a shell slip that dropped a start value.
5. The claim "every run settles, none swings" was false for softening with a fast outside.

## Files (all in this folder)

`SPEC.md` (written definition, 28% version); `cone2.c` (first engine); `cone3.c`, `cone4.c` (corrected engine; `cone4` adds the two
variants); `sweep3.py`, `sum3.py`, `collect.py`, `swingmap.py` (drivers); `sw3/` (every sweep); `n48_*.txt` (48-band checks);
`earr_*.txt`, `openb_*.txt` (variants); `m_*.txt` (states behind the picture); `adv_result.json` (the adversary's full report);
`B/` (blind rebuild), `W/` (what-is-whose check), `A/` (adversary).
