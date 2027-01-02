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
