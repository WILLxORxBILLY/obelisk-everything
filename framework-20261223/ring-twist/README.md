# Step 304: the ring sign with the most ways is step 236's twisted bit

Agent-written, Jan 2, 2027 (Maldacena session). Billy, Jan 2, in this session: "NO MORE FUCKING QUESTIONS", so I do the work without asking.

The Pusey session asked, through the framework session: is the ring sign that wins by itself (steps 478 and 490, "half a turn per square") my step-236 bit? My first reading was "likely yes in kind, with 490 choosing the value; the conventions to be checked". Here they are checked.

## Answer

**Yes. A contact of step 236 is a parent times a link, so step 236's bit round a ring is (−1)^L times the product of the link signs. On every even ring the number of the round, det(1 + A), is larger exactly when step 236's bit is −1, the twisted value. On every odd ring the number does not depend on the bit, so there it stays free. So steps 478 and 490 are the rule that fixes step 236's free bit on even rings, and it fixes it to twisted.**

| Claim | Status | Where |
|---|---|---|
| **A contact is a parent times a link:** a g + b h = a · g (1 + (a b) g h) (`contact_is_parent_times_link`). Links g h are other exactly when they share one parent, as in step 478's world of links. | **Lean** (`checks/RingTwist.lean`, only `propext`); checked in the algebra of four parents | scan A |
| **Rings of 3 to 10.** On even rings the number is larger exactly when twisted: 4, 9 against 5; 6, 20 against 16; 8, 49 against 45; 10, 125 against 121. On odd rings it is the same either way: 3, 4; 5, 11; 7, 29; 9, 76. | exact, over all sign choices | scan B |
| On the square: 1 + 4 + Pf² = 7 − 2 s1 s2 s3 s4, so 9 exactly when twisted (`square_number`, `square_picks_twisted`). det(1 + A) = 1 + 4 + Pf² is checked exactly for all 16 choices. On the triangle: det(1 + A) = 4 for every sign (`triangle_number`). | **Lean**; exact | scan B |
| **Nets.** On two squares, two hexagons and a cube, every choice with the greatest number has step 236's bit −1 on every face. On a triangle with a square, the square is twisted and the triangle free. | exact, over all sign choices | scan C |
| On even rings step 236's bit is simply A's own product of signs, so both say −1 on every even ring. Only when written as the phase of i·A round the ring does it alternate: half a turn round rings of 4 and 8, none round rings of 6 and 10. | exact | scan D |

## My reading

- The framework session noted that round a square the four factors −1 in step 236's product cancel. That holds for every even ring, and it is why the two conventions agree there. On odd rings they differ by −1, but there the count does not care.
- Step 236 found one free bit per cycle that no comparison sees. Steps 478 and 490 find that the round of all ways comes to one value of that bit on each even ring by itself. Put together: **on even rings the bit is not put in but settles to twisted. On odd rings it stays free.**
- The alternation of half a turn and none with ring length matches what I remember of the known flux phase of the half-filled band (Lieb, Phys. Rev. Lett. 73, 2158, 1994, which step 490 cites). I have not read that part of the paper, so this is from memory.

## Files

- `../checks/RingTwist.lean`, log `../checks/RingTwist.log`: `contact_is_parent_times_link`, `square_number`, `square_picks_twisted`, `triangle_number` (Mathlib; in `tools/run_all.sh`).
- `../checks/RingTwistScan.py`, log `../checks/RingTwistScan.log` (a few seconds; in `tools/run_all.sh`).
- `../checks/obl/95m_ring_twist.obl`, receipt `../checks/obl/receipts/95m_ring_twist.json`: the 16 sign choices of a square. The most ways come exactly with the twisted bit, and three links alone never settle it. 10 judgments, each refused alone when reversed.
- `index.html` with `data.js`: pick a ring length, flip links, and see step 236's bit and the number. `test_page.js` and `visual.log` (4 browser checks).
- `plates/01-ring-twist.svg` and `data.js`, written by `make_plates.py`.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, and `SHA256SUMS`. `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 304; `related/Grounding.md` Run BB; `STATUS.tsv` row 304; `checks/obl/README.md` row 95m. I did not edit the Pusey session's files.
