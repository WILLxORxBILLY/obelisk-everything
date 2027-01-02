# When the shares even out: proofs

Agent-written, Dec 27, 2026. Corrected after an audit (`audit10/AUDIT10.md`). The first title, "The law forgets its start", was too strong: the law alone does not say. The order of acts decides.

**The open question.** `deep-pass-20261222/open-questions/MEASURE-FROM-THE-PROCESS.md` (branch `claude/modest-ramanujan-xt1cwm`) runs "every positive pair performs" in rounds. The shares ended equal from every start tested, if the reached meanings hang together and are more than three. It says "Convergence to equal weight is checked, not proved", and ends: "does every probe's bias tend to the family's equal-weight bias?"

**Answer: yes, for that process.** The quantity that proves it is the ratio across a turn. Fix a reached meaning s. The turn by s swaps w and w + s, for each w other to s. Let worst(s) be the largest ratio x(w) : x(w + s), where x(w) is the number of items that mean w.

## Setting and premises
- Finite start. Meanings are rows of comparisons (F7). Weights are item counts. Results are kept as new items (decision 2).
- S: the reached meanings, without the one silent to everything. S is closed under making. S hangs together: any two members are linked by a chain of otherness.
- One round: for each w, one item per ordered positive pair (u, w + u). One item per unordered pair gives the same process after halving.

## Proved in Lean, any size (`Settle.lean`; for any amounts of at least 0, `Gen.lean` by the auditor)
- **S1.** worst(s) never grows when x is replaced by what one round makes. [`never_grows`] Each pair that makes w has a partner that makes w + s, its image under the turn by s, and exactly one of its two things is moved. If the start is kept beside it, the bound must also hold for the start [`never_grows_with_start`]. A start that lacks a reached meaning meets no bound, and then worst(s) can grow a little (one pair: 2, then 5/2).
- **S2.** With more than three members, w has two more members that are other to s, to w and to each other. [`company`, `triangle`]
- **S3.** So if every member has an item and worst(s) > 1, then after three rounds every ratio across s is strictly better. [`three_rounds_shrink`]
- **S4.** With pairs drawn at random, where the ratio is worst and not 1, the smaller side grows faster in proportion. One pair included. [`gap_closes`]

## Proved on paper
- **R. Rounds.** More than three meanings: every share tends to exactly 1/|S|. (My proof, repaired by the auditor.) In short: the smallest count at least doubles its square, so the start's part dies out and worst(s) has a limit. At a limit point of the shares, three more rounds would make worst(s) strictly smaller, unless it is 1. So it is 1 for every s, and S hangs together.
- **T1. Single acts, oldest first, each pair once.** (The auditor's proof; I checked it.) More than three meanings: the same limit. This order passes through exactly the counts of the rounds. So the rounds do have a counterpart as a trace of single acts (F20).
- **T2. Random single acts, each positive pair equally likely next.** (The auditor's proof; I checked it.) Three meanings or more: the same limit, with probability one. It can be extremely slow.

## What decides
| Every pair performed once, rounds or oldest first | |
|---|---|
| more than three meanings, hanging together | shares end exactly equal |
| one pair, from x and y | the shares flip for ever (`two_beat`; `CHAIN.md` step 58) |

- Random choice settles one pair too. But that process does not perform every pair: a given pair may never come up. So it does not show that "one pair never forgets" is an accident of rounds. The first version said so, and that was wrong.
- **The law without an order fixes none of this.** Some orders that perform every pair in the end keep even a family of 10 from settling.
- "Oldest first" and "equally likely" are supplied (A2). "Oldest first" reads the order of birth, and decision 4 says that selection reads the present state only. (My reading: so it does not come from the decisions.)

## Limits
- If S falls into silent parts, in rounds one part takes all unless parts tie exactly. Then each tied part keeps a share. Inside a part with more than three members the shares even out.
- "Even out" is about the limit of the shares. The exact counts at a finite time may still tell the start.
- There is no common speed: very lopsided starts can take very long.
- Told apart is needed (F7 gives it): with equal readings kept as different meanings, a six-member case flips for ever.

## Earlier work
- The claim itself, checked and not proved: `MEASURE-FROM-THE-PROCESS.md`. The flip of one pair: the same note and `CHAIN.md` step 58.
- `PREMISE-LEDGER.md` line 68 says of the rounds: "Not register, and in tension with it".
- Outside: the urn model of Diaconis (Siegmund and Yakir, arXiv math/0412333) is close to T2, for all pairs of a group. Quadratic stochastic operators and power methods for three-index forms are the general setting.
- Not found by keyword search: the ratio across a turn, S1 to S4, R, T1, T2.
