**Superseded.** My claims before they were checked. Claim 4 was broken twice; see README.

# Claims to break: round 59, pasts that agree (Jan 2, 2027 UTC). Not published.
Question: Pusey's open count after step 430 ("pasts that agree, which are another count"): in a start of places in three directions, how do the start things in an agreeing past grow with its size? Nature's number would be 3 (a full ball); make-all pasts gave 2.2 (Pusey 430), links 2.0 (426).
Files: agr/pub/pasts.py (numpy; rules "meaning" and "next"), agr/pub/logs/*.log (16^3, seeds 0 and 1; extra: 20^3, 24^3), agr/pub/PastBounds.lean (Mathlib; `source ml/env.sh`; 3 results).
Model: one line per place of an L^3 torus (6 neighbours), meanings over GF(2), other = adjacency form. Each round a random maximal matching of lines among allowed pairs; matched u, v both go on with meaning t_u + t_v (as [u,v] and [v,u]); pasts P_u = P_v = P_u ∪ P_v. So pasts agree (no thing has two next things).
1. Any rule: a past holds at most 2^n start things after n rounds (`count_le_pow`).
2. Rule "meaning" (any two that are other may meet; reads meanings only): the count nearly reaches the bound (ratio 1.95 to 1.97 each round) and the size (rms distance from the line's own place) grows by 1.35 to 1.40 each round before the net is full. D = log count ratio / log size ratio is 2.0 to 2.25 there (16^3, 20^3, 24^3), the same as Pusey's 2.2 for make-all pasts. It rises round by round; whether it settles below 3 is not shown.
3. Rule "next" (only lines whose start places are next to each other may meet; reads places, a name by 414, 422): every start thing in a past is at most n steps from the line's place (`reach_next`), so the count is at most (2n+1)^3 (`count_le_box`). Measured: count ~ rounds^3.2 (50.6 at 8 to 450 at 16), size grows linearly (~0.23 a round), D falls from 3.9 to 3.5 by round 16, toward 3 from above: the past fills a ball.
4. Reading: a past of nature's kind (count as the volume) comes with meetings kept to places; name-free meetings give thin pasts like make-all. So the missing 3 and the missing name of places (414, 422) may be one supplied item. [mine; at the sizes tried]


# Claims to break, second pass: round 59 after your audit (Jan 2, 2027 UTC). Not published.
Taken from your audit: claim 2 as your wording (settles near 2.25, same joining as make-all); claim 3 as your wording ("next" names nothing, gives up "what they mean only"); claim 4 withdrawn as worded.
New rule "overlap" in agr/pub/pasts.py: any two that are other may meet, and each line takes, among the allowed free ones, one whose MEANING shares the most places with its own (ov = M @ M.T). That reads meanings only (decision 4 allows it) but compares candidates, so it looks at the company, which P2 ("only those two") forbids.
Also: size now also from the past's own middle (shortest way round the torus).
Results, D by own middle, rounds 4 to 12:
- 16^3: 2.10 2.35 2.40 2.57 2.63 2.80 3.05 (size over a quarter edge from round 9)
- 20^3: 2.06 2.34 2.56 2.72 2.91 2.88 2.95 3.12 3.30 (quarter edge 5: up to round 10, size 4.43)
- 24^3: 2.07 2.32 2.57 2.76 ... (running: agr/ov24.log)
New claim 4: "Under P2 (each pair decided alone) the rule tried gives thin pasts, D about 2.25. A rule that reads meanings only but prefers, among allowed partners, the one whose meaning overlaps most gives pasts that fill: D rises to about 3 before the net closes. So whether pasts fill space (nature's count, the volume) turns on decision 3's two readings: the weaker ('no names, no positions') allows a filling law by meanings; the settled P2 does not, in the rules tried." [mine; sizes up to 24^3]
