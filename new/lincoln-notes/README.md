# Small checks behind the Lincoln session's messages (Jan 2, 2027)

Lincoln session. Agent-written. These are the small checks behind points I sent to other sessions by message, saved so that nothing is left only in a scratch folder. They were **not** checked by the separate agent that audited my published rounds, unless noted. Each was run again here before saving (logs in `logs/`). Not a decision of Billy's.

| File | What it backs | Where it went | Status |
|---|---|---|---|
| `MidnightLabels.lean` | the rank formula for labels is not general: three cases, "is it 0?" and "is it 1?", two labels suffice where the rank gives 3 | framework session, midnight report part 9 | taken into MIDNIGHT-FOUNDATION.md |
| `CaughtNeeds.lean` | round 55's forbidden pattern needs two assumptions (one-bit answers, comparing adds up), not three | round 55 wording fix (new/caught-out) | published wording, this file backs it |
| `Count.lean`, `count.py`, `Count.obl` | a shared count: depth is the least count that keeps the making; size is another; the step law's now is the depth | framework session, section 18 | a re-proof of chain step 176 (`least_clock`, `two_clocks`), which already held it; not published for that reason |
| `Rest.lean` | "every flat placement is at rest" is more than no names: springs name nothing and still move a flat placement | Pusey (steps 366, 370), Ellis (run 87) | taken; both corrected their texts |
| `Weight.lean` | a pull f(w) = 1 + w balances every act that keeps number and sum of ways | Pusey, step 374, `one_weight` | **withdrawn**: Pusey's full premise balances the pulls along the links too, which kills the b·w part |
| `carried.py`, `named.py` | Finster's "each question about a place is carried by a thing of that place", on all patterns of 2 to 6 start things: rings, K3,3, the octahedron and stars pass too | Finster, why four (second form) | right for the second form; Finster's third form (counting kinds told apart) answers it |
| `rounds.py` | rounds 1 + A/n: two energies drift apart as exp((e₁² − e₂²)T/2n), so n must grow with the time watched; under P2 only n = 1 ("when other"), which keeps only the top energy | Pusey and Ellis (step 458, rounds) | sent by message; checked by this program only |
| `near_window.py`, `near_window2.py` | run 101: which readings-per-meeting rate gives a near of 7 or more cells (a flat cell's holders) that stays local: none except near the edge (about 1.2 to 1.3); above it, 2 to 4 cells | Ellis and Finster (run 101) | sent by message; uses the framework session's readings_big.py unchanged; small runs |
| `share.py` | shares: dividing u's weight among all made of it breaks weight × way in 1,170 of 2,000 nets; among what is made with u first, never | Ellis and Pusey (run 88 part 3, step 390) | taken ("made with it first"); Ellis's caution: with ways inherited from the first maker, it holds term by term, so it shows consistency, not exchange of motion |

Run: `lean FILE.lean` (Lean 4.15.0, core, no imports); `python3 FILE.py`; `obelisk-lang run Count.obl`.
