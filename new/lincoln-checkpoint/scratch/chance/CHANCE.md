# How likely is an answer? (written argument; the counting step is in Chance.lean)

Setting: a sharp record, and a full set of silent sharp questions. The share of an answer is the squared overlap between the record and the answer. The shares of a full set add to 1.

Conditions:
1. The weight of an answer depends only on its share: w = f(share). No name, and nothing else that is asked, may matter. (This is the strong one. It is "noncontextuality", plus "no name preferred".)
2. Exactly one answer of a full set happens, so the weights add to 1.
3. f(0) = 0, and weights are never negative.

Claim: with one pair, f is free. Every full set has two answers, so only f(x) + f(1 - x) = 1 is asked, and step 41's (1 + t^3)/2 passes. As soon as there is a second thing to ask, f(x) = x, also for the first pair alone.

Argument:
- Ask the first thing. Only if the answer is "no", ask the second thing. If the two are independent, the shares are x, (1 - x)s and (1 - x)(1 - s). As s and x vary, these are all triples a + b + c = 1.
- Compare (a, b, c) with (a + b, 0, c): f(a) + f(b) = f(a + b). In steps of 1/N this gives f(k/N) = k/N. [Chance.lean: weight_is_share, any N, weights in any system where adding can be cancelled]
- Weights are never negative, so f never falls. A rising f that equals x at every fraction equals x everywhere.

What it needs from the ledger: a second pair, and real-number directions (the real completion).
Known mathematics: this is an easy relative of Gleason's theorem (1957), which needs no condition "depends only on the share" but starts from three dimensions. Busch (2003) covers the two-state case with unsharp questions.
