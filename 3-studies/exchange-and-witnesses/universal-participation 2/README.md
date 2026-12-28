# Can every position participate?

[Interactive example](index.html) · [Vector](zero.svg) · [8100 px](zero.png) · [Verification](check.log)

## The Local Failure Theorem

Let a position participate in a difference D when another position has precisely D as the set of probes on which their answers differ. This is a static existence question. Whether any operation runs is separate.

Start with three two-name tables, AB, BC, CA, each with ordinary inequality. Each can be examined alone. Its nonempty difference exchanges its two positions. They agree on the one-name overlaps. Even granting the compatible union on three names, universal participation fails. In the union the difference of A,B is witnessed by A and B. The position C agrees with itself and compares positively with both. Any partner for C would have to answer zero everywhere. There is none. Every positive pair nevertheless has an exact permutation exchanging it and fixing the remaining name. [Local.lean](Local.lean) checks the charts as restrictions, exact exchanges, the absent partner and failure of uniform identification. The example does not require a postulate that local tables generally combine. Without an identification of probes between separate tables, a single difference acting across all of them has no prescribed meaning.

## The Two Gaps Theorem

For the rest of the discussion work **within any one finite table**, with symmetric binary comparisons and negative self-comparisons. Work on distinct answer profiles. No common ambient space across tables is assumed. D(x,y) denotes the set of positions distinguishing x from y. Small means nonempty and minimal by inclusion among all such sets, including those coming from pairs comparing negatively.

Uniform identification means that if a probe subset identifies one position uniquely it identifies every position uniquely. The [transport argument](Isolation.lean) proves this equivalent to participation of every position in every difference. The criterion in [Gaps.lean](Gaps.lean) reduces the test to small differences.

Suppose each positive pair with small D has an exact exchange, a comparison-preserving map carrying the first to the second while fixing every nonwitness. Then uniform identification holds precisely when both of these conditions hold.

1. Every small D is also the difference of a positive pair.
2. Every position outside each small D has a partner for D.

For small D, agreeing outside D with a different profile suffices. The remaining difference must be nonempty and cannot be smaller. The first condition and the exact exchange supply the partners inside D. Conversely if everybody has a partner, choose x in D. Its partner differs at x itself, so the pair is positive.

## The Missing Zero Theorem

[Hole.lean](Hole.lean) starts again from a finite symmetric binary table with negative diagonal. Its additional hypothesis Near is explicit. For each small D at most one position lacks a partner, and any such position is outside D. Neither the two gaps theorem's exchange hypothesis nor a silent position is required.

If there is any failure, every small D has one failure r. Its comparison profile is exactly D. Consequently every failure predicts one and the same missing profile, silent on every probe. The original table contains no such position. Adding one silent position makes every difference representable, even the empty difference. Every one-position extension preserving the old table, symmetry and negative diagonal that achieves uniform identification is this extension. Uniform identification enters only as the target in the uniqueness statement.

### Why the failures agree

1. Small differences connect all distinct profiles. For any difference E, take a small D inside it. At least one of the two endpoints has a D-partner because only one can fail. Replacing that endpoint removes precisely D from E. Induct on strict inclusion. This is a proof about finite sets, with no instruction to perform a sequence.
2. Suppose r lacks a D-partner. Its predicted partner would reverse r's answers exactly on D. If r has an E-partner u for another small E, u has a D-partner s. Then s cannot have an E-partner since that would supply r's missing D-partner. Both predictions coincide bit for bit. If r lacks both partners, use a third small difference available at r by step 1. The same argument twice, with uniqueness of the exception, identifies the predictions. This proves shared.
3. For any small E defined by x,y its exception sees x and y equally, since it is outside E. Both endpoints belong to E or neither does, by symmetry and negative diagonal. Reversing answers on E therefore keeps those two answers equal. By step 1 the shared predicted profile is constant. At r it still gives the negative self-comparison, so it is zero.
4. Each small D is now represented by its exception r. The same strict-inclusion induction decomposes any difference into disjoint small sets. To restore D to a represented nonempty remainder, its representative has a D-partner because its profile is disjoint from D and the sole exception has profile D. The empty remainder uses r directly. This proves repair without postulating new rows. The final two theorems verify sufficiency and uniqueness of adjoining the zero row and column.

## The Two Outsiders Theorem

Four distinct names with ordinary inequality leave two outsiders unmatched per nonempty difference. Any extension with universal participation must realize all triple disagreements of original profiles, restricted back to the four old probes. The four original rows have weight three and triples of distinct rows give all four weight-one rows. At least four new positions are needed. This refutes the one-position conclusion when the bound is relaxed to two.

## Examples and replay

The figure uses the fifteen nonzero four-bit labels. Compare two labels by pairing adjacent coordinates in opposite order, multiplying each pair and taking parity. This is an example only. The rows are distinct and each nonzero row has eight positive answers. Each difference corresponds to a nonzero label d and pairs x with bitwise disagreement of x and d. Only d lacks a partner. Changing the selected difference moves the exception through all fifteen labels. Gold pairs give the exact witness exchange. Mint pairs show participation outside the witness set. The layout groups pairs by level for display.

Run ./check.sh with Lean 4.36.0 and a compatible built Mathlib checkout as its optional first argument (defaults to ~/Developer/obelisk-v6). The test uses temporary build products. Witness.lean comes from ../witness-exchange and Isolation.lean from the v7 archive research/v7/delta-20261217/01a26d68/closure. The other three Lean files are new. The checker prints axiom dependencies. Python tests all separated simple labeled tables on two through six names and examples of sizes 3, 15, 63 and 255. The optional viewer test uses Node and Playwright with PW_PATH and CHROMIUM if needed. ART=1 node viewer.cjs tests 30 views and exports the figures.
