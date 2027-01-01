**Superseded.** The claims as they stood before the two audits. Not published before them. Of the first set 3 and 6 were broken; of the second, 4, 5 and 7 were put right.

# Claims to break: a price as a count of comparings (Jan 1, 2027 UTC). Not published.
Question of the framework session: "Ellis (run 80) now needs 'only those two' for prices. Is a price that is a count of the comparings of two things inside your P2, as a definition, or must it be supplied?"
Ellis: framework-20261223/closure/core/README.md and Core.lean (`weight`, `no_distance`, `far_by_total`, `like_squares`) on origin/claude/obelisk-framework-walkthrough; audit section 14c ("unless a price is defined as a count of comparings. Then P2 would reach it ... a definition to test, not a new line").
Lean: own/w/Price.lean (imports OneLine; 6 results). Program: price/pub/replay.py.

1. **As a count in the record it is not inside "only those two".** It goes 0, 1, 2 as acts are done (`count_moves`).
2. **As the count in the end, if all of it is made, it is.** 2 if they are other, 0 if not (`count_in_the_end`). Then it says no more than the comparison.
3. **But it is no price that can be least.** Nothing is ever compared with itself (`never_itself`), so a gap by itself costs 0. If any two readings are other, the price has no floor; if none are, all costs 0. It never picks a least (`count_is_no_price`).
4. **This is so for any price:** if it has a floor and a gap by itself costs nothing, then it costs nothing with any other (`floor_needs_itself`).
5. **A price that goes by the comparison of the two alone can not tell a thing with itself from two silent ones** (`same_is_as_silent`). Ellis has c = 0 (silent ones cost nothing together). Then a = 0 too. So Ellis's a > 0 is not from comparing. It takes "is it the same one", which the comparison of the two does not tell.
6. **So the answer: it must be supplied.** Two things: that the price goes only by the two (P2 for prices), and that a gap costs something by itself (a > 0). The second is the sum of squares. The definition in 14c does not work.
7. **A lead, not a result, and in Ellis's lane:** count *ways*, not comparings. If a gap is a sum of n steps of +1 or -1, the most ways are just where the sum of squares is least (exact, small cases). That gives a > 0 from counting. What it puts in: that gaps are made of such steps, and that all ways count alike.

# Claims to break: when is a count of comparings the sum of squared gaps? (Jan 1, 2027 UTC). Not published.
After audit 4 (AUDIT-price.md) and Ellis run 81 (closure/ways/README.md, `Ways.square_is_a_count`: in ONE gap, gap² = N² - 2 * ordered pairs that are other). Ellis: "What is taken here is that the pieces of one gap are compared, and not pieces of two gaps. Over all ways the second kind adds up to nothing."
Lean: own/w/Pieces.lean (5 results, no imports). Program: price/pub/pieces.py (every case counted). Also own/w/Price.lean and AuditPrice.lean as the ground.

1. **Yes, a price can be a count of comparings** (Ellis, run 81). My "it must be supplied" is withdrawn; `Price.count_is_no_price` holds for a count between gaps, with a plus, over free gaps.
2. **If the pieces of all gaps are of one pair, and all are compared with all, the count sees the total only** (`one_pair_picks_nothing`). With the total told it is the same for every way. It picks nothing.
3. **It is not needed that pieces of two gaps are not compared.** It is enough that what they are to each other does not hang on the ways they go: link to link, other or silent as a whole. Then, for given numbers of pieces, 2 * count + squares is fixed, for any number of links: the most comparings are just where the squares are least (`whole_links`, `most_is_least`).
4. **For two links this is needed** (`just_then`). For three links the exact condition is (A) and (B) [program, all 4,096 tables, 1 and 2 pieces each]: (A) for each two links t(+,+) + t(-,-) = t(+,-) + t(-,+); (B) a piece meets as many others outside its link, whichever way it goes. I have it for any number of links by hand: with n± = (N ± g) / 2 the count is a constant, a part in each g, and a part in each product g g'; (A) kills the last, (B) the second.
5. **Such links can be neighbours.** Two start things for each link, one for each way, next links other as a whole: that is a frame, and all of it hangs together. So "all of it" joins the links. And it gives a meaning to "other" for two links, which Ellis says is missing.
6. **"Over all ways the second kind adds up to nothing" does not help where something is told.** Two gaps with total 0, four pieces each: the mean of their product is -2.29 over the ways that fit, and 0 over all ways.
7. **Still supplied:** that a gap is such a count; as many pieces for each link whatever its gap; link to link as a whole (or (A) and (B)); and that the most comparings win, or each way once. "All of it" does not say that the most win: it does all that is ready in every way alike.
