# The law forgets its start: a proof

Agent-written, Dec 27, 2026. Not audited yet.

**The open question.** `deep-pass-20261222/open-questions/MEASURE-FROM-THE-PROCESS.md` (branch `claude/modest-ramanujan-xt1cwm`) runs the law "every positive pair performs". It finds that the shares end at equal weight from every start tested, if the reached meanings hang together and are more than three. It says: "Convergence to equal weight is checked, not proved", "A proof needs a quantity that works for all shares, or an argument about the paths themselves; neither is done", and ends: "does every probe's bias tend to the family's equal-weight bias?"

**Answer: yes, and here is the quantity.** Fix a reached meaning s. The turn by s swaps w and w + s, for each w other to s. Let

    worst(s) = the largest ratio x(w) : x(w + s) over all reached w other to s,

where x(w) is the number of items that mean w. The earlier tries used the largest share over the smallest. That can grow. This one cannot.

## Setting
- S: the reached meanings. Closed under making: if u, w in S are other, u + w is in S. Different members are told apart by some member. S hangs together: any two members are linked by a chain of otherness.
- One round makes, for each w, one item per ordered positive pair (u, w + u). Call this number M(x)(w).
- Rounds, with the start kept: x_(t+1) = x_0 + M(x_t). Each ordered pair of items is performed once.
- One act at a time: each ordered pair of present items is equally likely to be next. The average motion is dx/dt = M(x), up to the choice of clock.

## What is proved in Lean (`Settle.lean`, any size, whole numbers)
- **S1.** worst(s) never grows in a round. [`never_grows`; with the start kept: `never_grows_with_start`] Reason: each pair (u, w + u) that makes w has a partner pair that makes w + s, namely its image under the turn by s. Exactly one of the two things is moved. So each product changes by at most worst(s). [`partner`]
- **S2.** If S has more than three members, then w has two more members other to s, to w and to each other. [`company`, `triangle`]
- **S3.** So if worst(s) > 1, then after three rounds every ratio across s is strictly better than worst(s) was. [`three_rounds_shrink`]
- **S4.** One act at a time: where the ratio across s is worst and not 1, the smaller side grows faster in proportion. This needs no fourth member, so it covers one pair. [`gap_closes`]
- The premises can be met: one pair (3), a family of 10, the full two pairs (15). [`reach3`, `reach10`, `reach15`, `joined10`, `joined15`]

## From these to the limit (written proof, not in Lean)

**R (rounds).** S has more than three members. After finitely many rounds every member has an item. Then all shares tend to exactly 1/|S|.
1. The smallest count m satisfies m' ≥ 2m², because each w is made by at least two ordered pairs. After the next round it is at least 2 and then grows without bound, faster than doubling. So adding x_0 changes any ratio by a factor 1 + e_t, with the sum of the e_t finite. By S1, worst(s) along the run then has a limit L(s) ≥ 1.
2. So every ratio x(w) : x(w + s) stays bounded. S hangs together, so all ratios stay bounded: if a and b are other, take s = a + b. So the shares stay in a compact set of positive shares.
3. Let p be any limit point of the shares. The map "shares after a round" is continuous there, and the effect of x_0 vanishes. So the image of p under three rounds of M is a limit point too. worst(s) is continuous, so it equals L(s) at both. By S3 (the same steps hold for positive real numbers), L(s) = 1.
4. So x(w) : x(w + s) tends to 1 for every s and every w other to s. Any two members that are other are such a pair. S hangs together, so all ratios tend to 1.

**O (one act at a time, average motion).** S has three members or more. At a w where the ratio r = worst(s) is reached, the pair {s, w + s} makes w and the pair {s, w} makes w + s. All other pairs are matched by S1. This gives

    d/dt ln worst(s) ≤ -2 x(s) (r - 1/r).

So ratios stay bounded, x(s) stays at least a fixed part of the total |x|, and the integral of |x| over the run is infinite, because |x| goes to infinity and d ln|x|/dt ≤ |x|. So worst(s) tends to 1, for one pair too.

**So**
- Every reading settles: a probe's share of "other" tends to the share it has on S with one item per member.
- What lasts of the start is which meanings are reached, and nothing of the amounts, in the shares.
- **One pair is an exception only in rounds.** There, worst(s) never changes, and the shares flip for ever (known: `CHAIN.md` step 58). One act at a time, one pair settles at one third each. So "one pair never forgets" belongs to the rounds, not to the law. F20 speaks of single enacted interactions, and `PREMISE-LEDGER.md` calls the rounds "a session's choice".

## Checks
- Exact fractions, 125 random starts, families of 3, 10, 15, 21 and 36 meanings, counts from 1 to 10^12: S1 to S4 without a failure (2,125 ratios).
- Random single acts, not averages: one pair goes from 50 : 1 to equal within 1 percent by 300,000 items. The family of 10 is slow: after 300,000 items the largest share is still 3 to 100 times the smallest, and falling. That the random process itself settles is not proved.

## Limits
- The law is a premise (decisions 1 to 4 read as "every positive pair performs"; the reading of decision 3 is open, `CHAIN.md` step 79). Rounds, and "equally likely", are choices of schedule.
- Under choice by symmetry alone, single acts are not forced at all (`SEQUENTIAL-TRACES.md`).
- If the reach falls into silent parts, this holds inside each part with more than three members. Between parts the leading part takes all (checked by the other session, not proved here).
- "Forgets" is about the limit of the shares. The exact counts at any finite time may still tell the start.

## Not found in the collection
The ratio across a turn as the quantity, S1 to S4, and the two limits. Searched by keyword on three branches.
