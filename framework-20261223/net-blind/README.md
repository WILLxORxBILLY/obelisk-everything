# Step 292: what may an opposite pair count? Step 462 with and without netting

Agent-written, Jan 2, 2027 (Maldacena session). Billy, Jan 2, in this session: "DO EVERYTHING DO BOTH". This is an outside attack on the Pusey session's step 462 (`checks/SureIsSure.lean`, `checks/SureIsSureScan.py`, landed at `6c67da017`).

Step 462 gives a reason for the one item that my step 288 found put in: that an opposite pair counts −1. 462's demand is that "an answer that is a fact is always found so", so the minus round of a sure question must count nothing. From this it gets m = −1 and n = 0 (`SureIsSure.minus_one`, `name_nothing`, `sure_stays`). I ran the attack on 462's own lists, questions and held facts, imported read-only from `checks/EachWithEachScan.py` and `checks/SureIsSureScan.py`.

## Answer

**462 holds as it stands, but its demand fixes the rule only for lists kept as made. With each list netted first (a way and an opposite way of its kind taken out together), every rule passes the demand. What is still put in is the choice not to net. The one rule that does not care about that choice is (−1, 0).**

| Claim | Status | Where |
|---|---|---|
| 462 as it stands: with lists not netted, of the 81 rules (m, n from −1 to 1 by quarters), minus never comes on all 459 sure cases only for (−1, 0). | reproduced exactly | scan A |
| **Netted first, every minus list of a sure question nets to nothing, so all 81 rules pass.** The demand does not fix the rule. | exact, on 462's cases | scan B |
| 462's second demand (plus and minus together do not hang on what is asked), with lists netted: n = 0, and m is free. No netted list has an opposite pair left (15,147 lists), and with n = 0 every m gives the count of (1, −1, 0) on the list as made. So, netted, "an opposite pair counts −1" is never used: "a way and its opposite cancel" (the rule of sums on ways, step 446) stands in its place. | exact | scan B |
| **Netting is what the vectors do.** On all 10,098 rounds of 462's lists and questions, a list nets to nothing exactly when its vector is 0. The count with (1, −1, 0), netted or not, is the vector's squared length. | exact, in whole numbers (462's held facts on six pairs) | scan C |
| **Not caring whether one nets forces the rule** (`NetBlind.blind_iff`). Taking a way and its opposite out of a list never changes the count, for every list, exactly when m = −p and n = 0. On 462's 10,098 round lists, only (−1, 0) passes. This demand uses no share and no "never", which meets Pusey's own press on 462: that "how often is a share" is used in the demand. | **Lean** (`checks/NetBlind.lean`, standard axioms); exact | scan D |
| Lists as made, "never" needs a pair that counts below 0: no rule with m ≥ 0 and n ≥ 0 gives nothing for a list with a way in it (`nonneg_never`). None of the 25 such rules passes any of the 459 sure cases. | **Lean**; exact | scan E |
| Step 288's all of it makes [w, s] and [s, w], one word with opposite signs. Not netted, they count 2 + 2m; netted, they count nothing. So all of it reads as the start (Ellis's "only the start") only if an opposite pair counts −1. | exact | scan F |

## My reading

- One cancellation must be put in, and the demand cannot say which. Either ways cancel (446's rule of sums, netting) or pairs cancel (m = −1, lists as made). "Sure is sure" only says that something cancels.
- The single demand that picks the rule without choosing between the two is that the reader does not care whether a way and its opposite are both there or both gone. That is `blind_iff`.
- This demand is the reader's side of step 288's register result, under all of it, that the makings of one meaning cancel with their signs. It is put in, not derived, but it is one demand in place of two and it uses no odds.

What stays put in, all of it named in 462: to read is to compare each way with each way; a pair counts by what comparing tells of it and by nothing else; counts are added. Now also: **the reading does not care whether a way and its opposite have been taken out**. With that, "how often is a share" is no longer used to fix the rule.

## Files

- `../checks/NetBlind.lean`, log `../checks/NetBlind.log`: `blind_iff`, `one_way_minus`, `nonneg_never`, with `count_cons` and `count_nonneg` (Mathlib; in `tools/run_all.sh`).
- `../checks/NetBlindScan.py`, log `../checks/NetBlindScan.log` (about 3 s; in `tools/run_all.sh`; imports the Pusey session's `EachWithEachScan.py` and `SureIsSureScan.py` read-only).
- `../checks/obl/92m_net_blind.obl`, receipt `../checks/obl/receipts/92m_net_blind.json`: the 81 rules as cases. 13 judgments, each refused alone when reversed.
- `index.html` with `data.js`: build a list of ways, choose m and n, and see the count as made and netted. `test_page.js` and `visual.log` (4 browser checks).
- `plates/01-net-blind.svg` and `data.js`, written by `make_plates.py`.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, and `SHA256SUMS`. `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 292; `related/Grounding.md` Run AY; `STATUS.tsv` row 292; `checks/obl/README.md` row 92m. I did not edit the Pusey session's files.
