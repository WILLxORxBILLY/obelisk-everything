# What every act leaves alone

Lincoln session, round 60. Agent-written, Jan 2, 2027 (UTC). This answers the question left open in run 104 ([closure, run 104](../../framework-20261223/closure/)): Ellis's attack point "that nothing is undone" comes down to *how many things does every act leave alone?* Checked by a separate agent before publication ([audit](audit/AUDIT-lasts.md)). **The audit found a gap that makes the answer sharper: no act ever makes a lasting thing.** The text below is corrected; my first text is [audit/CLAIMS-before-audit.md](audit/CLAIMS-before-audit.md).

**Read first:** [Lean](Lasts.lean) (Mathlib) · [program](lasts.py) · [native files](native/) · [plate](plates/lasting.svg) · [replay](#replay)

## The answer
**What every act among a start's things and what they make leaves alone is exactly the kernel of the start's table of comparisons over GF(2). There are n − rank of them (independent), and nothing else lasts. And no act makes one.** [`lasting_iff`, `lasting_count`, `no_act_makes_lasting`]
- Write the start as a table A: 1 where two start things are other, 0 where they are silent. A meaning is a sum of start things, and comparing adds up: the comparison of u and v is u·A·v.
- Every made thing means a sum of start things. So a thing silent to every start thing is silent to every made thing. Conversely, a start thing that is other to v acts on v. So "left alone by every act" is "A v = 0".
- So **what lasts is what can never take part in an act.** A lasting meaning never acts and is never acted on.
- **And no act makes one** (the audit's find) [`no_act_makes_lasting`]. If u and v are other and u + v lasted, then A v = A u, so the comparison of u and v would be that of u with itself, which is 0 (a thing is silent to itself). So apart from start things silent to everything, a lasting meaning is never one made thing. It is a sum that no history reaches as a single thing: in a complete place, acts make only sums of one or two of the five, never J. **What lasts is held as a sum, never as a made thing.** This is Pusey's step 498 ("what is kept as a made thing does not stay read; what is kept in a resting sum does"), with the count n − rank for every start.
- Checked on every pattern of other and silent among 1 to 6 things (33,867 tables): the meanings silent to every made thing are exactly the kernel, 2^(n − rank) of them, and no made thing is in the kernel except a start thing silent to everything ([logs/brute.log](logs/brute.log)). The audit adds 1,500 random tables on 7 to 9 things, with the same result.

## How many, for the starts in the chain ([logs/table.log](logs/table.log))
| Start | Things that last |
|---|---|
| Five each two other (a complete place) | **1**: their sum, the kept J [`five_sum_lasts`] |
| E6 | **0** |
| Row of k | 1 if k is odd, 0 if even |
| Ring of k | 2 if k is even, 1 if odd |
| Links, any connected net of V points and E links, no loops | **(E − V + 1) + [V even]**: one per independent ring, plus one more when V is even |
| Links on an L × L torus, L = 3 to 10 | 10, 18, 26, 38, 50, 66, 82, 102, that is L² + 1 + [L even]: it grows with the **area** |
| Square net of places on an L × L torus, L = 3 to 10 | 5, 8, 9, 12, 13, 16, 17, 20: 2L − 1 when L is odd (the audit gives a short proof) and 2L when L is even (the audit checked it up to L = 60). It grows with the **side** |

**Links, by hand.** The table of a start of links is Bᵀ·B over GF(2), with B the points-by-links table (each link has two ends, so the diagonal is 2 = 0, and two links are other just when they share one end).
- A set of links c lasts just when B c is in the kernel of Bᵀ.
- For a connected net, the kernel of Bᵀ is {0, all points}, since Bᵀ y = 0 says y is the same at both ends of every link.
- So c lasts when B c = 0 (a ring; there are E − V + 1 independent ones) or when B c = all points (c meets every point an odd number of times). The second kind exists just when V is even, since the links c have 2|c| ends in all.
- Lean proves that both kinds last [`ring_lasts`, `odd_everywhere_lasts`]. That the table is Bᵀ·B, and the count, are by hand. The count agrees with every torus above, with the cube (6), and with 3,000 random connected nets in the audit (multi-links included). A net in pieces has E − V + c + (the number of pieces with an even number of points). A link with both ends at one point is not covered.

## What this settles and joins
- **"Only J lasts"** (the framework's Finster, Lasts.lean) is the complete-place case of this: the kernel of five each two other is {0, J}.
- **Pusey's 478** (ring signs are silent in a world of links) is `ring_lasts`, for every ring, odd or even. Besides the rings there is one more lasting set when the points are even.
- **Round 58** (links or places): what lasts tells them apart too. Links keep an area's worth, a square net of places keeps a side's worth, and E6 keeps nothing.
- **Run 104** (room): a start holds n − rank lasting facts without any new cell. Facts beyond that are undone by some act, unless room is disclosed.

## What is supplied, and what is not shown
- **The start is supplied** (round 58: nothing in the core picks it). This round counts what lasts for a given start.
- **Which way a lasting thing reads is a name until it is asked, then fixed** (the third case, step 438). This round says which things last, not their values.
- **A later disclosure can end a lasting thing**, if the new thing is other to it (the audit: five each two other, plus a sixth other to one of them, leaves nothing lasting). The count is for acts among one start's things and what they make.
- **The places numbers:** 2L − 1 for odd L has a short proof in the audit. 2L for even L is checked, not proved.
- **The native files check the tables as typed in.** The model block plays no part, so they check the tables, not where they came from.
- Not a decision of Billy's.

## Replay
```sh
LEAN=/path/to/lean MATHLIB_LEAN_PATH=... OBL=/path/to/obelisk-lang bash new/what-lasts/replay.sh
```
About one minute. Lean: 7 results, standard axioms only ([logs/Lasts.log](logs/Lasts.log)). Native: [Lasts5.obl](native/Lasts5.obl) (5 judgments) and [Ring4.obl](native/Ring4.obl) (4 judgments), each refused when turned over. Programs: `lasts.py brute`, `lasts.py table`, `plates.py`.
