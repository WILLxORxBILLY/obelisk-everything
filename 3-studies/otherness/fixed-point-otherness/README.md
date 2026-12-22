# Must different profiles compare positively?

[Interactive decoder](index.html) · [8100 px](test.png) · [Vector](test.svg) · [Verification](check.log)

## The Three Positions Theorem

Take a symmetric binary comparison B with negative diagonal. Write D(B)(x,y) for the proposition that some t gives B(x,t) different from B(y,t), encoded as a bit. This is a statement about existing entries. It requires neither a repeated operation nor the identification of any positions.

If the answers differ, x and y cannot be the same argument, by substitution alone. This says nothing about whether B(x,y) is positive. On A,B,C take AB as the only positive unordered pair. The rows are 010, 100, 000. A and C differ at B while AC is negative. Even all rows being distinct is insufficient. Three is smallest because on two positions the only possible differing entry between their rows requires their own comparison to be positive. See [Direct.logical and counter](Direct.lean).

## The Encoding Theorem

For any fixed B use [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean) with state x, reading f(x), target the row B(x,·). The theorem says recovery holds exactly if the reading separates every pair differing somewhere. Every positive pair already differs, as witnessed at an endpoint. The following are equivalent.

1. B = D(B).
2. Every encoding that assigns different labels to positive pairs recovers the full rows.
3. Every negative pair has identical rows.
4. There is a least fixed relation containing the positive pairs of B, ordered by inclusion of positive pairs.

If a negative pair differs somewhere, encode just those two using a common label and give everyone else distinct labels. This still respects every positive comparison. It creates a collision for the row target. The encoding is a mathematical test. The original positions remain separate. Conversely at a fixed point every positive-separating encoding also separates different rows. [Direct.encode_iff](Direct.lean) uses codes valued in the same index type, enough for the counterexample. [Other.necessary](Triangle.lean) permits arbitrary code types.

For item 4, turn each encoding into the inequality relation of its labels. Each is fixed. Every negative pair can therefore remain negative in some fixed extension, though generally not all at once. The intersection of all fixed extensions is B. Thus a least fixed extension exists exactly when B was already fixed. In the three-position example one may add AC alone or BC alone. Neither is forced. See [Direct.intersection and least_iff](Direct.lean).

## The Silent Position Theorem

If any row is silent, a fixed B must be entirely negative. At a fixed point every negative pair has equal profiles. The silent position compares negatively with everyone, so all rows are its row. Conversely an all-negative table is fixed.

Representing even one self-difference produces a silent row. Consequently full binary difference closure and any positive comparison rule out B = D(B). This needs no row separation and no assertion that a silent participant must exist. See [Algebra.silent_iff and self_difference](Algebra.lean).

## The Three Profiles Theorem

Instead require only one positive pair p,q and a position s whose answers are their disagreements. Then p,q,s are pairwise positive. At a fixed point any t negative to p or q has that endpoint's row. Otherwise it compares positively with both, so it is negative to s and has s's row. Conversely if these three profiles exhaust the table, symmetry makes different profiles compare positively. Thus B is fixed exactly when these three distinct profiles exhaust the table. There can be arbitrarily many positions carrying each profile. This is [Algebra.three](Algebra.lean).

## The Law Recovery Theorem

Change the input of the fibre theorem to a law w, reading D(Bw) and optional repair r(w), target the entire labeled table Bw. [Worlds.repair](Worlds.lean) says every two different labeled tables yielding identical D must receive different repair labels. [Worlds.cost](Worlds.lean) specializes to all rows distinct. Then D is always inequality. For N distinct candidate tables all in this fibre, N repair labels are necessary and sufficient. A fixed-length binary code costs ceil(log₂ N) bits. The earlier row decoder is allowed to depend on B. A decoder for this experiment must be common to all candidates.

[Worlds.collision and one_bit](Worlds.lean) give a two-law example. AB alone and all three edges have identical D. AC distinguishes them with one bit, which the collision makes necessary.

## The Adaptive Pair Theorem

The costs below use the same law target and fibre test, with the recorded answers or adaptive transcript as the repair. They are finite calculations in [check.py](check.py), separate from the general Lean proofs.

* Four labeled positions with distinct rows give 32 tables, all yielding the same D. Five unrestricted bits suffice by indexing. Any first raw pair question divides them 18 to 14. Four more bits cannot separate 18 cases, so six pair questions are necessary even adaptively. Asking all six suffices.
* Fix all sixteen binary four-vectors with known addition and labels. Test the 64 alternating bilinear forms defined by the six entries above the diagonal. The 28 with distinct rows all have the same D. These are labeled laws, not 28 isomorphism classes. Each has 60 positive unordered pairs, since each nonzero row is positive at eight labels. D has 120.
* Five binary answers are necessary since four allow just 16 transcripts. The [adaptive tree](tree.json) leaves a singleton fibre for each law. Four laws need four queries and 24 need five. At a node ask its pair of integer labels, then follow the edge marked by the answer. The algorithm partitions the remaining candidates and searches for trees fitting the remaining depth.
* Any fixed five pair questions are linear in the six entries. Their common kernel contains a nonzero vector. The finite check verifies that all 63 nonzero vectors occur as differences of two of the 28 candidates. Such a pair collides on those questions, so six fixed queries are necessary. The six basis comparisons suffice.

The diagram shows just the four basis labels above the full matrices. The decoder gets only the common D and each answer it requests. The gold matrix is the answer key. Open index.html with laws.js alongside it.

## Replay

Run ./check.sh with Lean 4.36.0, Python 3 and the prebuilt dependencies at MATHLIB_ROOT (default ~/Developer/obelisk-v6). It uses lean -j1 -DwarningAsError=true and no Lake build. Recovery.lean is copied verbatim from v7. Triangle.lean is from ../forbidden-otherness. Direct, Algebra and Worlds are new. The optional viewer.cjs needs Node with Playwright and Chromium, configurable via PW_PATH and CHROMIUM. See [browser results](reader.log).
