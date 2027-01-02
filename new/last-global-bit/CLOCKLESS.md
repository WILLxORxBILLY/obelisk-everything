# Exactly when the first effective actor is forced

Retain a finite observation interval with its two endpoint profiles x,y. Admit the empty history. Use all nonzero profiles as available actors, repetitions permitted. Count only effective F18 turns on one common probe. Each adjacent pair of distinct states u,v is possible exactly when B(u,v)=1, and its unique actor is u+v. Record the twelve edge readings R after every change but contract every run of identical records to one symbol. This preserves the order of visible changes without their times or multiplicities. No unrecorded excursion to a *different* record is allowed. The observer may retain a record of each edge channel for this test. Nothing says such an observer exists.

**Firstness criterion.** On any inhabited fibre, with no length or activity promise, every compatible history has first effective actor 255 if and only if

1. the compressed record contains just one symbol, and
2. x and y are distinct.

This is a conditional inference about the observed interval. An interval boundary is not an origin of the universe. Dropping either completeness of the change record or the evidence of displacement destroys this test. The [six-actor replacement](LAYERS.md) has identical endpoints to a direct turn and a visible intermediate change on every odd launch.

**Proof.** Write c=255. If the record stays fixed, all states are x or x+c by the fibre law. Any effective step must use c. Distinct endpoints entail at least one such step. Equal endpoints allow the empty word. On a constant record, even the one bit B(x,y)=1 suffices to witness distinct endpoints for a legal history.

Now suppose there is a visible change. If no realization starts with c the conclusion already fails. Otherwise, in one such realization remove pairs of initial c steps, which cancel. If one remains, the first visible move is x+c → v, so B(x+c,v)=1. If B(c,v)=0, replace the two moves by x → v. If B(c,v)=1, replace them by x → v+c → v. Indeed B(c,x)=1 and bilinearity gives B(x,v+c)=1 in that case. The new first step changes the visible record. The new word has the same endpoints and complete compressed record, and starts with another actor. In the latter case the two actors commute, the length and whole map are unchanged. This proves necessity without minimizing anything.

The historical cube supplies [both](data/Slide.obl) [alternatives](data/Erase.obl). From 1, (255,3) and (3,255) reach 253 and agree on the entire compressed stream. From 1, (255,1) reaches 255 exactly as (254) does. The [constant-record control](data/Single.obl) includes the empty trace and one, two and three hidden changes.

## Counting all compatible words

This holds for any separated alternating binary space with record kernel exactly {0,c}. Let z₀,…,zₘ be representatives of successive different records. Write pᵢ=B(c,zᵢ), call slots with pᵢ=1 odd, and let s be their count. A hidden step can occur only within an odd slot and must use c. Prescribe N hidden steps temporarily. The effective length is m+N. Let nᵢ count hidden steps in slot i. For even slots nᵢ=0. Write the entry state as zᵢ+uᵢc and the exit as zᵢ+vᵢc, where vᵢ=uᵢ+(nᵢ mod 2). Anchor u₀ and vₘ at x and y, rejecting incompatible representatives. At a visible boundary the exact equation is

    pᵢ₊₁ vᵢ + pᵢ uᵢ₊₁ = 1 + B(zᵢ,zᵢ₊₁).

* Even/even requires a positive comparison of representatives.
* Mixed parity fixes just the even slot's bit. Reject conflicting fixes including endpoints.
* Odd/odd propagates a bit. Each maximal consecutive run of odd slots contributes one free bit unless it touches an endpoint. When all slots are odd the two endpoints impose a single parity test. XOR the boundary right sides, both endpoint bits and N mod 2. The result must vanish.

Let f count unfixed even slots plus odd runs touching neither endpoint. After these tests each weak composition of N over the s odd slots has exactly 2^f lifts. Different lifts are different effective words, since the initial state fixes the path from its actors and the record changes uniquely delimit the slots. For s>0 the number of histories and the number beginning at c are respectively

    2^f choose(N+s−1,s−1)
    2^f choose(N+s−2,s−1)   if N>0 and p₀=1, otherwise zero.

For s=0 only N=0 is feasible with 2^f histories and none beginning at c. Thus even an exact total length forces c first only when N>0 and the initial slot is the sole odd slot. These counts are not probabilities unless a probability law is imposed. A linear scan suffices for consistency, excluding bit complexity of exact integer counts and the cost of acquiring the complete stream.

[clockless.py](clockless.py) directly enumerates native-table transitions to cross-check the formula. It tries all streams up to five slots over eight distinct record representatives, both endpoint lifts at each end, and zero to three hidden hits. Of 358,528 tests, 257,112 are infeasible, 45,520 never start with c, 120 force it, and 55,776 allow both. [Ledger and Swift Core](data/lifts.json). The Core repair control is restricted to the displayed example words. On the commuting pair, two length bits, the first resulting parity and comparison with the launch all fail together. One intermediate edge comparison repairs that pair. No intermediate sample is assumed in the general theorem.

## Formal verification boundary

[Clockless.lean](Clockless.lean) represents a state by a record and one lift bit. Its hot predicate is exactly the bilinear boundary equation above. The theorem within derives the only allowed same-record step. Path includes the empty possibility and records a new symbol on each visible step. Theorem noForcedHidden removes an arbitrary initial hidden run by induction. Theorem forcedFirst proves the two-way criterion for any inhabited observation fibre. The [axiom report](Clockless.log) lists no admitted result. The derivation of the two-sheet representation from the ports and the counting formula are paper proofs.
