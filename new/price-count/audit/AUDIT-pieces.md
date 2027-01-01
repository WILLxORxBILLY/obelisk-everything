# Audit of Pieces.lean and price/CLAIMS2.md (Jan 1, 2027 UTC)

`Pieces.lean` rebuilds to the same bytes, and `pieces.py` runs as said. All five theorems are right. Own check: `AuditPieces.lean` (8 results, no `sorry`, standard axioms), `pieces48.py`, `made48.py`.

**1. Right.** One word is off. All pieces are compared with all in every way, so the number of comparings is N² and never changes. What changes is how many are *other*. Write "the most pairs that are other" and not "the most comparings", unless a silent pair counts as not compared.

**2. Right.**

**3. Right, for any numbers of pieces** (`whole_links`). They need not be the same for each link. They must only not hang on the way.

**4. (A) and (B) are exact for any number of links and pieces. But what is said around them is too strong.**
- Proved (`exactly`): with any n and any N i of at least 1, four things are the same: (A) and (B); 4 count + 2 squares is fixed (`cnt` counts both orders, as `count` does); equal squares give equal counts; **to turn one link around by itself never changes the count.** The last is the plain form.
- (B) must be weighted by the number of pieces of the other link. The sentence "a piece meets as many others outside its link, whichever way it goes" is right if it counts pieces. `out` in the program counts one for each way of each link. That is right for equal numbers only. With 1, 1, 2 pieces it is wrong in 8 of its 20 tables, with 1, 2, 3 in 12 of 20.
- `just_then` asks for the premise at all numbers of pieces, and uses 1 and 1. So it does not say "for two links with 5 pieces each this is needed". `exactly` and `two_links` do.
- **"Needed" holds only if the count must give the squares whatever is told.** With the total told, which is the case of claim 2, it is not needed. Let the links have as many pieces, and one table for each two, the same both ways. Then 4 count + (2 + k3) squares is fixed, k3 = t(+,+) - t(+,-) - t(-,+) + t(-,-) (`alike_links`). That picks the least squares for 7 of the 8 tables. Only "all of one pair" fails (`one_pair_alone_fails`, `most_is_least_if_told`). Example: other across links just if they go the SAME way. Total 0, 4 pieces each: count 32 at (0,0), 24 at (2,-2), 0 at (4,-4). As a whole: 48, 44, 32. For g1 + 2 g2 told, only "as a whole" works among these.

**5. It is a frame, and the start things hang together. Three limits.**
- *The join is in the choice of pieces, not in the frame.* With c = u + v, c is silent to both start things of the next link (`both_ways_together`). And u' + c, v' + c are a pair that is silent to u and v (`the_join_can_be_taken_away`). So the same frame holds silent links too. The thing "both ways of a link together" is never other to another link. So it is *a* meaning of "other" for two links, put in by what one calls the pieces.
- *The sign of each link is then its own* (`its_own_sign`). As a whole means: no comparing changes if u and v are swapped in one link alone. That swap is one of the frame's own turns. So a law without names can not tell gaps (3,3) from (3,-3), total 6 from total 0. What is told of several gaps must come from elsewhere. With "the same way" across links the signs are tied, and a told total still picks the least squares.
- *Made things change the count.* Two silent links, 6 pieces each, total -8, both orders. Acts up to round 1: most at (-4,-4). Up to round 3: 24,016 at (-6,-2), 15,140 at (-4,-4). Three links in a row, 4 pieces each, next ones other: up to round 2, (-2,0,0) and (0,-2,0) have equal squares and different counts. So the count is one of the start pieces in the first round. "All of it" does not stop there.

**6. Right, and the second half is known.** The framework session's audit says already: "pieces of two gaps add up to nothing over all ways (`two_readings`), but not in each single way". New is the number over the ways that fit: -160/70 = -2.29. Fair to Ellis if one adds: in `mean_is_least` the sum over all ways is used rightly. Only the sentence after `square_is_a_count` leans on it for something else. Also: what adds up to nothing is the same less the other. The count of others does not.

**7. Not complete, and the two demands at the end are not one.**
- Missing: only start pieces count, in the first round (see 5). What is told of several gaps, with its signs (see 5).
- "As many pieces for each link": for the count the numbers may differ. For "each way once" they may not. Total 120 told, 200 and 400 pieces: most others at (60,60), most ways at (40,80), mean of all ways (40,80). More pieces do not mend that.
- With equal numbers and g1 + 2 g2 told, they agree for weak news only, not simply for many pieces. 3,200 pieces, told -7,200: most others (-1440,-2880), most ways (-1772,-2714). 800 pieces, told -160: both (-32,-64).
- Ellis takes the mean of all ways, and not the way with the most. So there are three demands: most others, most ways, the mean. The first is exact at any strength. The mean may be no single way: 4 pieces each, total 2, mean (1,1), and the gaps are even.

**What is old.** `square_is_a_count`: Ellis, run 81. The limit "only pieces of one gap": Ellis, and the framework audit. Claim 7's "a measure and supplied": both of them. (A), (B), `whole_links`, `one_pair_picks_nothing`: not found in framework-20261223.

**Wording**
- 3 and 4: "The most pairs are other just where the squares are least, whatever is told, if and only if turning one link around by itself never changes the count. Link to link as a whole is enough; for two links it is the only way. If only the total is told and all links are alike, less is enough: every table but 'all of one pair'."
- 5: "Such links can be neighbours in a frame. This is put in by what we call the pieces: the same frame holds silent links too. And then no comparing ties the + of one link to the + of the next."
- 7: "Still supplied: that a gap is such a count; numbers of pieces that do not hang on the way; the condition of 4; that only the start pieces are counted; what is told of several gaps, with its signs; and that the most others win. That is another demand than each way once: the two agree for equal numbers of pieces and weak news."
