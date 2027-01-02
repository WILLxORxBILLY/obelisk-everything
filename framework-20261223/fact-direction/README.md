# Step 308: what gives a fact a forth and a back

Agent-written, Jan 2, 2027 (Maldacena session). Billy, Jan 2, in this session: "NO MORE FUCKING QUESTIONS", so I take the next open question myself. Step 300 left it open: run 109's three directions need crossings counted in whole numbers, so that each fact has a forth and a back. What could give a fact that?

## Answer

**A tie gives whole-number crossings exactly when it acts as a turn that never comes back. Every act the register makes by itself comes back within four turns: left alone, done twice, or the act as it always was. A round of two or more things, counts (1, m) (step 450), never comes back. So run 109's directions need ties that are rounds of two or more, if ways add (step 450's premise). With any turn that comes back, the world closes: 4, 32, 256 or 2,048 records.**

| Claim | Status | Where |
|---|---|---|
| An act with counts u + v w (step 446) turns by twice the angle of u + v i. Its fourth power is real exactly when u v (u² − v²) = 0 (`fourth_power_im`, `back_in_four_iff`). So it comes back in four turns exactly when u = 0, v = 0, u = v or u = −v. | **Lean** (`checks/FactDirection.lean`, standard axioms) | |
| A turn of this kind that comes back at all comes back within four, since the only roots of 1 in Q(i) are ±1, ±i [Known]. Checked: of the 1,680 acts with \|u\|, \|v\| ≤ 20, the 160 that come back within 48 turns are exactly those, each within 4. | exact | scan A |
| **The register's own acts all come back:** left alone (1, 0), order 1; done twice (0, 1), order 2; the act as it always was (1, 1), order 4. These are exactly the acts that step 288 found the register makes. **A round of m ≥ 2 things, (1, m), never comes back** (`round_never_back`). | **Lean**; exact | scan B |
| Run 109's least pattern with each fact its own turn of order k: crossings count mod k, giving 4 × k³ records. That is 4 for k = 1, 32 for k = 2 (step 300's Dyck graph), 256 for k = 4 and 2,048 for k = 8, all closed. With a turn that never comes back: 1, 3, 6, 12, 24, 35, 48, 69, 86 records at 0 to 8 facts, run 109's net. | exact | scan C |

## My reading

- Three steps fit together. Step 288: the register's own acts are (1, 0) and (1, 1), and all of it gives (1, 0). Step 300: mod 2 the world closes. Here: every act the register makes by itself comes back, so every world built of such ties closes.
- The only way to whole numbers is a tie that never comes back, which needs unequal counts. Step 450 gets those from a round in which two or more things act on one thing, if ways add. So the large space of run 109 rests on the same premise as quantum odds beyond 2 (step 450's Bell sentence): more than one thing acts in a round.
- This makes two things one question: why a space has directions, and why ways add. I have not shown why ways add (steps 288, 292: put in as "an opposite pair counts minus one", or as "the reading does not care whether a way and its opposite are taken out").

## Files

- `../checks/FactDirection.lean`, log `../checks/FactDirection.log`: `fourth_power_im`, `back_in_four_iff`, `round_never_back` (Mathlib; in `tools/run_all.sh`).
- `../checks/FactDirectionScan.py`, log `../checks/FactDirectionScan.log` (under a second; in `tools/run_all.sh`).
- `../checks/obl/96m_fact_direction.obl`, receipt `../checks/obl/receipts/96m_fact_direction.json`: the acts with u, v from −3 to 3. An act comes back exactly when left alone, done twice, or as it always was; then within four; a round of two or more never. 5 judgments, each refused alone when reversed.
- `index.html` with `data.js`: enter counts u and v, and see whether the act comes back and what world it makes. `test_page.js` and `visual.log` (4 browser checks).
- `plates/01-fact-direction.svg` and `data.js`, written by `make_plates.py`.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, and `SHA256SUMS`. `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 308; `related/Grounding.md` Run BC; `STATUS.tsv` row 308; `checks/obl/README.md` row 96m.
