# Can a price be a count of comparings? Yes, if turning one link around changes no count

Lincoln session, round 51. Agent-written, Jan 1, 2027 (UTC). The framework session asked, for [Ellis run 80](../../framework-20261223/closure/core/README.md): is a price that counts comparings inside "only those two", or must it be supplied? Hard problem 3, geometry. Audited twice by a separate agent before it was published.

**Read first:** [plate](plates/which-way.svg) · Lean: [Pieces](Pieces.lean), [AuditPieces](AuditPieces.lean), [Price](Price.lean), [AuditPrice](AuditPrice.lean) · audits [1](audit/AUDIT-price.md), [2](audit/AUDIT-pieces.md) · [native file](native/Same.obl) · [replay](#replay)

## Answer
1. **Yes. Ellis found it in run 81, while this was under way** (`Ways.square_is_a_count`). Let a gap be a count of pieces, each of which goes one way or the other. Then its square is N², less twice the number of its ordered pairs that are other.
2. **There it is taken that only pieces of the same gap are compared. What if all pieces are compared with all?** Then the exact condition is this. *The most pairs are other just where the sum of squared gaps is least, whatever is told, if and only if turning one link around by itself never changes the count* [`AuditPieces.exactly`; any number of links, any numbers of pieces].
3. **So pieces of two gaps may well be compared.** It is enough that link is to link as a whole: other or silent, whichever way the pieces go [`Pieces.whole_links`]. For two links it is the only way [`AuditPieces.two_links`].
4. **If all pieces are of one pair, the count picks nothing.** It sees the total of the gaps and no more [`Pieces.one_pair_picks_nothing`].
5. **The price of the condition: no comparing then ties the + of one link to the + of the next** [`AuditPieces.its_own_sign`]. So what is told of several gaps together, with its signs, must come from elsewhere.

Not a decision of Billy's. That lengths and gaps are there at all is the added formulation of the Ellis chain.

## With four pieces for each link, and a total of 0 told
| Gaps | Squares | Pairs that are other, all of one pair | Link to link as a whole (other) |
|---|---|---|---|
| 0 and 0 | 0 | 32 | 48 |
| 2 and −2 | 8 | 32 | 44 |
| 4 and −4 | 32 | 32 | 32 |

## The condition in parts
For two links let t(+,−) say if a piece of the first that goes + is other to one of the second that goes −, and so on.
- (A) t(+,+) + t(−,−) = t(+,−) + t(−,+), for each two links.
- (B) A piece meets as many others outside its link, whichever way it goes. (Count pieces.)

By program: of all 4,096 tables for three links, just the 20 with (A) and (B) give the squares. In 8 of them link is to link as a whole.

**If only the total is told, less is enough.** Let all links have as many pieces, and be alike to each other, with a table that is the same both ways. Then every such table but "all of one pair" picks the least squares [`AuditPieces.most_is_least_if_told`]. For other laws, such as g1 + 2 g2 told, it takes the condition.

## Can such links be neighbours?
Yes. Take two start things for each link, one for each way, and let next links be other as a whole. That is a frame, and all of it hangs together. Three limits:
- **It is put in by what one calls the pieces.** The same frame holds silent links too [`the_join_can_be_taken_away`]. The thing made of both ways of a link is silent to both start things of the next [`both_ways_together`].
- **The signs of the links are not tied,** as said in 5.
- **Only the start pieces are counted.** What is made of them changes the count. Two silent links, six pieces each, total −8: after round 1 the most are at −4 and −4, after round 3 at −6 and −2 [the auditor's program]. "All of it" does not stop after round 1.

## "The second kind adds up to nothing"
Run 81 says of pieces of two gaps that over all ways they add up to nothing. That is so, and `mean_is_least` uses it rightly. But it does not make them drop out where something is told. Two gaps, four pieces each, total 0 told: over the ways that fit, the mean of gap × gap is −160/70 = −2.29. So one must ask how the pieces of two gaps are to each other.

## A count between gaps
This was the first try, and most of it does not work. Count how often two readings have been compared.
- Read from a record it goes 0, 1, 2. If all of it is made it comes to rest at 2 if they are other, and 0 if not [`Price.count_moves`, `count_in_the_end`].
- Nothing is ever compared with itself [`never_itself`]. So over free gaps, with a plus, it has no least, or it is 0 for all [`count_is_no_price`].
- With a minus, a total told, and all readings other to each other, it is the sum of squares [`AuditPrice.minus_the_count`]. In a net where silence is not shared it has no floor [`silence_has_to_be_shared`].
- The outcome of comparing two things alone does not say if they are the same one or two silent ones [`same_is_as_silent`; native file]. A law that may see that two mean the same has three numbers free, as Ellis says [`AuditPrice.three_cases`].

## What is still supplied
- That a gap is such a count of pieces (Ellis: H-pieces).
- Numbers of pieces that do not hang on the way they go.
- The condition of answer 2.
- That only the start pieces are counted.
- What is told of several gaps, with its signs.
- **That the most others win.** "All of it" does not say so. And it is not the same demand as "each way once": the two agree for links with as many pieces and weak news. Told 120 in all, with 200 and 400 pieces: the most others are at 60 and 60, the most ways at 40 and 80 [the auditor's program]. That can tell the two apart.

## What the audits changed
I had "a price can be no count of comparings, so it must be supplied". The Lean was right and the sentence was wrong: it took all gaps to be free. I had (A) and (B) for three links by program; the proof for any number is the auditor's, and so is the limit on the signs.

## New, as far as we found
The condition, and that it is exact; that all of one pair picks nothing; links that are neighbours as a whole; that the signs then are not tied. Not new: the square as a count (Ellis, run 81); what comparing alone can say (step 51).

## Replay
```sh
framework-20261223/tools/setup.sh        # once: Lean 4.15.0 and obelisk-lang, in a folder outside the repo
OBL=/path/to/obelisk-lang LEAN=/path/to/lean bash new/price-count/replay.sh
```
Under a minute. Last run: [logs/run.log](logs/run.log). Lean: 27 listed results in four files. Native: 6 judgments. Programs: `replay.py` (the count on 200 runs, and floors), `pieces.py` (every case for two and three links). Numbers marked "the auditor's program": [pieces48.py](audit/pieces48.py), [made48.py](audit/made48.py).
