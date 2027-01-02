# The inactive fibre costs at least four products beyond live compression

Strengthening [the first four-product lower bound](ONE.md), any full-domain eight-bit message determining the requested residual for every command uses **at least five binary changes**, even allowing arbitrary refinements and unrestricted downstream decoding. The decoder has no access to raw pins other than the message. The identity XOR is outside this contract. A single change suffices with promised live input. The fixed-address timing program separately tests admission, so this is not its gate count.

**Projection theorem.** Suppose the entire n-cube is admitted. One distinguished answer is called inactive. There are L distinct other answers and at most e extra active inputs due to collisions among them. A k-product m-bit encoder sufficient for these answers must obey, for each 0 ≤ j ≤ k and 0 ≤ r ≤ m with r ≤ m−k+j,

    if 2^(n−r−j) > 2^(m−r) + e, then L ≤ 2^m − 2^r.

Use only nonnegative exponents here. Regard all named products as formal variables in the final affine layer. Eliminate the last k−j product columns from r independent linear combinations of the m output positions. The left nullspace has sufficient dimension, even for redundant wires. Complete those rows to an invertible output transformation. That prefix is computable with only the first j products.

The incidence of a fixed prefix value is a product of r affine literals in pins and j formal wires. Eliminate the j products backwards, reducing squares. Degree rises at most once per step. A nonzero multilinear polynomial of degree at most t on n bits has weight at least 2^(n−t). Indeed a top monomial survives on every restriction fixing complementary variables, giving at least one point per restriction. Thus every nonempty prefix has at least 2^(n−r−j) points. If all were active, at least the fibre size minus e distinct answers would have to fit in its 2^(m−r) suffixes, which the hypothesis excludes. Each nonempty prefix therefore spends one suffix on inactivity. Each empty prefix wastes all suffixes. Counting across the disjoint prefix values proves the inequality.

**Application.** n=10, m=8, L=230 and e=1. Pad any program of at most four products to four. With j=1 and r=5 each nonempty prefix has at least 16 points, and at most eight suffixes. Thus at most 32 × 7 = 224 active answers are possible. Contradiction. The argument reaches its precise limit at five products. With j=1 only four prefix bits are guaranteed, allowing 240 active answers. At j=2 the minimum fibre size equals suffix capacity. To attain 230 with five products at r=5 at least six prefixes must avoid all inactive points, each containing eight or nine active inputs. Any such size-eight fibre is a minimum-weight word. This is a falsifiable restriction on the next candidate.

This bound uses the same shared-wire elimination as [Depth](DEPTH.md) and the classical Boolean polynomial weight argument. [Lean](Projection.lean) verifies the per-fibre arithmetic and summation, not the general polynomial proof. [Output](Projection.log) lists propext, Classical.choice and Quot.sound. Lean 4.15.0 exited 0.

[Further result](PACKING.md) rules out five as well by exploiting the geometry of simultaneous fibres.
