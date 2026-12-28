# I-older-rest-052

All claim ids below start "I-older-rest-052-". Speaker on every claim: ai.

## What this pack is

It is raw output from one numerical test, filed in `obelisk-theory/records/runs/20261114-interior-field-split/`. It holds gain sweeps, resting field profiles, two time series and two comparison tables. There is no prose, no definition and no quote from Billy. The folder name and its README date it 2026-11-14. That is before Nov 26, so take it with a huge grain of salt.

To read the column names I also opened that folder's README, SPEC, RESULTS, brief and a few scripts. Those are **not in my pack**, and the claims quote only pack files.

## What it says the algorithm is

The pack states no algorithm. It tests one model of the cone. Context from SPEC and RESULTS:

- Places outside a cone send. The surface sends back a share and absorbs the rest.
- The absorbed part feeds a field inside the cone. That field spreads and leaks.
- The share sent back depends on the outside level against the inside level. It either rises as the inside builds ("sharpening") or falls ("softening").
- Each place answers with a gain that has a cap.

The write-up calls every rule an encoding made for the test. The folder README says nothing is adopted.

## What the numbers add

**Sharpening.** It stays dark below a threshold and rests lit above it. On the finer grid the threshold is between gain 1.56 and 1.57 (-003, -004). The share sent back barely moves with gain: 0.640 at gain 1.6 and 0.635 at gain 4 (-005, -006).

**Softening.** It can leave the apex side dark and light only a ring toward the rim (-007). At high gain it lights everywhere (-008). An open base also leaves the apex side dark (-009).

**The meaning of "outside level" changes the picture.** If it means what arrives at the surface, softening is dark at gain 4 and lit at gain 8 with a very dim rim (-011, -012). Sharpening then starts lower, near 1.5 (-001, -002).

**Older rules.** The store rule holds light down to 1.95, then jumps to dark (-013, -014). Its mirror image is a perfect mirror at low gain (-015, -016).

**Feed strength moves the thresholds.** More feed lowers the sharpening threshold (-017). Less feed raises it, and lets softening light much lower (-018, -019).

**Speed.** In the contrast-sharpening rows checked, a slower outside changes only the settling time (-023, -024). The mirror-image rule depends on the start (-026). One "perfect mirror" row with inside near 1e-161 looks like the exact-zero trap that RESULTS describes (-027).

## Corrections and tensions

- **Swinging at 10 times faster outside.** Softening sweeps swing steadily from gain 3.15 to 3.6 (-020, -021). The RESULTS table (not in pack) shows 10x as "flashes" at gain 3 and "rests" at gain 4. It lists steady swings only at 100x. The two fit if swinging sits between those gains, but the write-up does not say so.
- **"Moving" does not always mean oscillating.** Several runs hit the time limit with equal swing minimum and maximum (-022). These look like slow settling.
- **RESULTS says every default-speed run came to rest.** A few default-speed rows are still flagged "moving" at single gains (for example -022). Their swing is near zero, so this is not a real contradiction.
- **Lighting depends on choices not Billy's.** RESULTS says this itself. Feed share and the meaning of "outside level" both change the outcome.

## Where this touches December ideas

- **Cone:** yes. This is an early version with an interior field, an exterior field and a boundary that reflects or absorbs.
- **Force:** only indirectly. RESULTS quotes a typed question about diffusion as a "countervailing force".
- **Origin:** brief.md says the instruction was drafted by a Gemini advisor and pasted by Will. It is not his typed wording. RESULTS also quotes an earlier sentence of his (W-095) that the cone absorbs what it does not reflect. Both are outside this pack.
- **Charge, otherness, record test, recovery, the language:** nothing in this pack.
- **Dropped or set aside here:** the older ring stores are replaced by the interior field. The shadow spread also sets aside the even split between two arms, for this run only (RESULTS).

## What I did not read, or could not settle

- **Skimmed:** the long sweep tables (over 1,000 similar rows). I summarised each by script (status changes, send-back, outside total) and read samples.
- **Skimmed:** the four `m_*.txt` state grids and the `ser_.txt` series. I checked only their ranges and end values.
- **Unclear:** what `ser_.txt` records. It rises to about 0.2666 with a last column of 1.000000.
- **Not claimed:** `extra_b.txt` gives least lit gains by reach (script `extra1.py`). At reach 0.5 two rules nearly coincide (2.348 and 2.349). Its lines are too short to quote under the 8-word rule.
- **Not in pack:** `fast_n24_law3_up.txt` is on disk. It also shows "moving" from gain 2.9 to 3.35. It and the down sweep stop early; I do not know why.
- Nothing was run again.
