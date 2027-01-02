# Exactly W visits, even against adaptive order

Use the [visit model](Fairness.md). Every actor occurs within the first W visits, W known, W ≥ 3. No ordering, newness sensor or exactly-once property is assumed. The terminal bit of 29 can be forced in exactly **W worst-case visits**. This remains sharp if coverage holds in every sliding W-window. The lower bound allows adaptive commands and arbitrary internal computation and memory within the sensor model.

## Construction

Use the fixed pair (51,13) on every visit. Mark which of L,H,M occurred, with an idempotent update rather than parity. Report 1 as soon as all three have appeared. Otherwise report 0 at W. The set of responses on a full frame has size three exactly on the four positive frames. This finite identity is checked by kernel reduction in [Fair.lean](Fair.lean), by actual native turns and comparisons in [Visits.obl](Visits.obl) and independently by [deadline.py](deadline.py). Repetition can no longer cancel an actor. The command reverses the two probe roles of 30. Among independent probe pairs this is the unique decisive fixed setting up to exchanging L and H.

The receiver needs three seen bits plus a counter with $\lceil\log_2(W+1)\rceil$ bits unless the endpoint is supplied. At most W actor turns, 2W local comparisons and W small Boolean updates suffice. Clearing a disposable probe by another same-actor turn instead of fresh preparation costs up to W more turns and requires the actor still to be bound. The seen-bit update is irreversible unless more history is retained.

## Lower bound

There are twenty opposite-tag pairs of three-member frames sharing a profile. Take any initial sensor q. For at least one possible reply y, **every** second sensor r admits opposite frames F,G with a common profile c, and two length-two prefixes $(x,x')$ in F and $(u,u')$ in G satisfying

$$o_q(x)=o_q(u)=y,\quad o_r(x')=o_r(u'),\quad x\ne x',\quad u\ne u'.$$

This is a finite claim independent of W. Here is the certificate algorithm. Enumerate the 1,953 normalized independent sensors. For each ordered pair of profiles compute the bitset of sensors on which their reports agree. For each pair x,u take the union of those bitsets on x',u' over all compatible opposite overlapping frames and all distinct second choices. For each q and reply y union these masks over x,u yielding y. At least one of the three masks is full. Exactly 14, 344 and 1,595 first settings have respectively one, two and three full masks. [deadline.py](deadline.py) checks these counts. The masking argument is existential separately for each second sensor, as required. Dependent sensors are postprocessings of independent refinements at the same input probe, and a constant sensor can always be simulated. Giving full refined replies cannot weaken a deadline algorithm.

An adaptive controller chooses r from q,y. Use the two compatible prefixes for that r. Append c to both streams until visit W−1 inclusive. Thus their entire output records through that deadline agree. Each stream has already visited at least two distinct actors, so one further visit completes its coverage. Repeat each W-word periodically. Every sliding W-window now has all three actors. The required bits differ, proving the lower bound. The argument includes W=3, where there is no padding. Stopping before the second sensor also cannot help as any early decision can be padded by ignored queries.

## Untimed controller on a sliding-window source

The five working states from Fairness.md need no W counter. If nevertheless every W-window covers the frame, their exact worst delay is **2W−1**. A path through state 2 spends at most two visits before a final wait of at most W, giving W+2 ≤ 2W−1. On 0→1 and 1→3, the actor entering the new state is silent there, as verified in supplement.py. The window starting at that entrance contains an advancing actor within the next W−1 visits. Hence total delay is at most $1+2(W-1)$. On frame 13 repeat the W-word with W−2 copies of profile 58 followed by 43 then 37. The first 58 reaches state 1, the first 37 reaches state 3 and the second 43 finishes at 2W−1. The shorter exact-W algorithm spends a known clock. The longer one uses only sensor outcomes.

## Distinguish coverage from recurrence

Take frame 0 versus frame 16, both containing profile 18. Under mere recurrence no finite observation of missing colors forces absence. A stream of 18 may continue past any announced deadline. The constant-pair algorithm therefore cannot report a forced negative just from waiting without the coverage promise. The changing questions in the untimed receiver avoid such negative inference.
