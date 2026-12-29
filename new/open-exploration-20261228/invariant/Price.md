# The exact price of recognizing that a state cannot return

[Shared circuits in Lean](Price.lean) · [Histories in Lean](Path.lean) · [Native example](Return.obl) · [Checks](Check.py)

## Set-up

Fix any binary view v of finite words. A history x has [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) row Qₓ(t)=v(xt). Equality means agreement on every continuation, including the empty one. R(y) consists of all rows Qᵧᵤ for finite u. It includes Qᵧ. The question is whether some continuation from y restores Qₓ. No assumption about which word actually occurs is needed.

Use the fixed full word domain. A partial process can be treated with separate Boolean indicators of legality and output, pulled back together. That keeps refusal observable. It is a different convention from ignoring all requests failing at either of two starts.

An elementary reading on a case z is the bit Q_z(t) for a specified t. Allow finite XORs of these readings. A record can also use [F9](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md) binary products. Each distinct paid node counts once and can feed all later nodes. A certificate is a record whose value at x never appears anywhere in R(y). Equivalently [D4](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md) recovers the origin label on the cases consisting of x versus all the extensions of y. The same residual occurring on both sides makes recovery impossible.

This is a question about operations on the response table. It does not give a running system a free oracle for hypothetical futures, an ability to rewind or a way to acquire incompatible responses in one run. It prices the nonlinear processing and width of a record **given** these readings. Costs of acquiring, listing or storing the inputs are separate.

## One number, three readings

Define d(x,y) as the smallest number of XOR readings needed to distinguish x jointly from **every** extension of y. Use infinity if no finite list succeeds. No constant bits are needed. For a finite set of distinct rows this is the binary critical number of the difference set

    Δ(x,y) = { Qₓ + r : r in R(y) }.

Equivalently it is the smallest codimension of a binary linear subspace disjoint from Δ, in the span of Δ. A parity is a linear form on the rows. Conversely on a finite-dimensional span, evaluation at individual continuations spans its dual, since a vector killed by every evaluation is zero. So every required form is a finite XOR. This equivalence also explains why the coordinate presentation does not matter. In infinite dimension we use only finite XORs of actual evaluations.

**Price theorem.** For any r ≥ 1 and g ≥ 0, including arbitrary sharing,

    a separating r-bit record using at most g changes exists
        iff   r + g ≥ d(x,y).

Consequently the minimum changes for a single separating bit are d−1. With g changes the minimum width is max(1,d−g). Even if one allows an arbitrary number of output bits the fewest distinct record values over both sides is exactly

    2^max(1,d−g).

These formulas apply when d is finite. If d is infinite, no finite record of this kind works.

### Proof

Take a successful circuit in topological order. On the current affine slice through the reference case x, all signals before the next paid node are affine. Fix one of that node's inputs at the value it has on x. This costs at most one linear equation. On that smaller slice the output is either zero or the other input. Every later use of the node now has an affine replacement. After g restrictions every output is affine on the slice. Fixing r outputs takes at most r more equations. All equations together exclude every competitor, proving d ≤ g+r. This argument permits fan-out and arbitrary recombination by XOR.

Conversely take d parities. Group them into at most r nonempty groups and output for each group a test that all its bits match x. Combining a group of k tests takes k−1 changes. Use min(r,d) groups, so the total is max(0,d−r). No circuit wins by using intermediate results more creatively.

For bookkeeping [Price.lean](Price.lean) uses affine signals. Even when the language supplies no constant one, a polarity flag suffices. Write every signal as f+α with a known bit α. The product of f+α and h+β uses one product fh, adds βf and αh, and carries αβ as its new flag. Output flags can be dropped since they preserve equality. Zero can be made by self-XOR. An arbitrary external decoder is allowed only on the reported bits. It cannot separate a collision.

For the stronger image count, stop the lower-bound argument after restricting the gates. On the resulting slice the surviving competitors still need at least d−g linear bits, or the restrictions and a shorter test would defeat minimality. The actual outputs there are affine. Translate the reference to zero. If a nonzero output pattern is missing, project along that pattern to reduce the width by one without sending a competing answer to zero. Repeat until every nonzero pattern appears. The width left is at least d−g, so at least 2^(d−g) different outputs were already present when d>g. Separation always needs at least two values. The upper construction meets both bounds simultaneously.

The projection step is the [archived critical cover argument](../../../3-studies/memory-and-records/earlier/minimum-recovery/critical-cover/README.md). The critical number itself is established mathematics. The reduction connects its value to the exact shared nonlinear cost, output width and number of different records for histories.

## The path law

Along **any** actual or hypothetical chain of word extensions x → y → z,

    d(x,z) = min(d(x,y), d(y,z)).

First, any list separating x from R(y) works against R(z). A list separating y from R(z) can be moved back to x by prepending the word from x to y to every probe. The competitors in R(z) remain in R(z) under that word.

For the opposite inequality take any list separating x from R(z). Either it already separates x from R(y), or some descendant t of y has exactly the reference answers. Now the same list separates t from R(z). Move this list back along the word from y to t, as before. In either case one of the two steps admits a list of the same width. This proves the formula, including infinity. In fact the opposite inequality d(x,z) ≥ min(d(x,y),d(y,z)) holds without the chain condition. [Path.lean](Path.lean) checks the proof and its composition with the circuit theorem.

By induction the cost for any finite journey is the **minimum** local cost along it. The certificate of any one loss proves that the whole journey cannot be undone. Conversely no cheaper proof of that whole loss can be built by combining several individually expensive steps. The same formulation works for a restricted set of readings exactly where the proof uses closure under pulling a reading back through an earlier word.

## What changes when a budget is fixed?

For k ≥ 1 take all the forced bits in the sense of [F16](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md) on R(x) for every one-output circuit with at most k−1 changes. A forced bit is a circuit together with its constant answer over that set. These collections only grow along a run. Along x → y they grow strictly **iff d(x,y) ≤ k**.

One direction follows by using the separating circuit at x. In the other, a newly constant test on R(y) differs somewhere in R(x). Pull it back along the word to that witness. This does not add any product. It now separates x from R(y). Thus the same invariant detects acquisition of a new forced fact even when the first witness was deep in a hypothetical branch.

For finite R(y), d is infinite exactly when a return is possible. Indeed if all competitors differ, one suffix per competitor already suffices. The full hierarchy of forced facts therefore recovers the partition into mutually reachable states along trajectories. Equality of these forced theories at **every budget** also characterizes mutual reachability between arbitrary states with finite reachable sets, by testing both directions. This is a statement about which facts become forced, distinct from the [earlier question](../preserve/README.md) of which pairs of named experiments stay distinct.

## Infinite boundary

Infinity means every finite probe list at x can be matched simultaneously somewhere in R(y), or equivalently Qₓ is in its closure in the product topology. Actual return can fail. Consider a unary system whose answer after n letters is the parity of the ones in the binary expansion of n. At any position n, the position n+3·2^m agrees on every specified finite test once m is large enough to keep n and all tested offsets below 2^m. The two new high bits cancel. Yet no positive shift d is a period of any tail. For arbitrarily large k the answer at 2^k is 1, while at 2^k−d it is the parity of k plus the parity of d−1, by complementing k low bits. This alternates. Every step here is irreversible and invisible to every finite certificate.
