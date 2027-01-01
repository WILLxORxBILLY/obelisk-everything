# A complete receiver without the multiplicativity promise

There are two distinct input types in this release. A history supplies a signed version for each slot. A **response record** supplies an input and actual output for each of the 4,096 grades. Here assume the grade advance is correct, non-sign behavior is fixed and each entry has one sign multiplier independent of the input sign. No common lift is assumed. A call on either sign suffices under this contract. If the two signs can be routed independently, also test their opposition or query both. None of these tests enforces persistence beyond the supplied domain.

## Theorem

A bank of **3,832 binary relative returns**, using exactly 16,320 positive marker writes with the same initial grade type, decides the following nested questions from response pairs alone.

1. Do all responses agree with a single multiplicative lift on their span?
2. If so, which of the sixteen fixed-space sign assignments occurs?
3. Is there one installed actor orientation giving the responses?

No initial signs of the input pairs need to be known. Every one of the 4,096 input grades is necessary. The count of binary parity answers is optimal even adaptively. The write count is minimum in the paired dual parity model defined below.

## Construction and proof

Express the supplied output at slot $(i,a)$ as $(-1)^{e_{ia}}\Phi(X_{ia})$ for its actual input X. This is a mathematical coordinate, not a requested measurement. For each test below left-write all the indicated inputs onto a copy of actor 526, then their corresponding outputs in the same order, and measure only the returned relative sign.

* **248 timing returns.** For each $0\le i<248$ take phases $i,i+8,i+256,i+264$ at address zero. Denote the bit by $b_i$.
* **3,584 address returns.** For each phase i and nonzero a take the two slots $(i,0),(i,a)$. Denote the bit by $j_{ia}$.

The input block has a common parity and even length. The output block has opposite parity and even length. Hence every guard passes. The reversed input product lifts c or $d_a$ respectively. These grades are singular and their lifts are fixed by Φ. The output product is Φ of that same product times the parity of the selected e entries. Therefore the marker closes and the returned sign is exactly that parity. This also covers the final phase with output phase zero. Unknown input signs each occur twice.

The map $e\mapsto(b,j)$ is onto. The 248 rows on the first address have consecutive first positions and are triangular. Each address row has its own pivot off that address. Every installed reorientation gives zero, since the selected input grades sum to fixed vectors. Conversely the kernel has dimension $4096-3832=264$, exactly the rank of actor reorientations on the roster by [Closure §1](Closure.md). Thus zero is equivalent to installed implementability.

A single lift gives **constant b** and **j independent of time and linear in the address**. Conversely suppose these checks hold. A character on F realizing those four signs extends to V. Subtract its responses and the syndrome is zero. The kernel result absorbs everything remaining into the actor signs, proving sufficiency. The lift on the roster span is unique because its values are specified on a spanning set. The extension outside can vary. In particular, the image of all multiplicative lifts is exactly a four-dimensional subspace of the syndrome space. The other 3,828 independent constraints test this promise. These are response constraints, distinct from the equal count in [Cost](Cost.md).

The fast seven-call test reads exactly $b_0,j_{0,1},j_{0,2},j_{0,4}$. Changing the last output of address seven preserves all four answers and breaks the extension condition. [receiver.py](receiver.py) checks this attack against all sixteen coherent examples. More generally changing any one response violates address constancy. Hence every slot must be probed in the worst case even for question 1. With the full table, synthesizing an accepted lift is ordinary elimination on a basis of the 268 grades, dividing the responses by the canonical action. In the installed case solve the rank-264 system from [Closure §3](Closure.md). The syndrome alone determines the quotient, not the installed signs.

## Exact price and its restrictions

Every linear-answer decision tree for question 3 needs at least 3,832 answers on its zero path. The affine solution set there must fit into the installed subspace. For the write price take tests that each annihilate that subspace and use both halves of every selected response pair once, counting each use separately. The lower bound also applies to fixed conjunctions of such tests with repeated pairs. Summing mask coefficients over addresses projects these parities onto the dependencies of $Dx_i$. Those dependencies have dimension 248 and polynomial divisor
$$(1+t)^{264}=(1+t^{256})(1+t^8).$$
This follows from cyclic rank 265 after applying D. No nonzero projection has weight below four by root multiplicity and even weight. The test rows on the accepting branch must span the dual. At least 248 have nonzero projection. All other nonzero rows need at least two entries since $Dx_i\ne0$. Thus the paired price is at least
$$2(248\cdot4+3584\cdot2)=16,320.$$
The construction attains it. No claim is made for shared subcircuits, calibrated absolute signs, unrestricted nonlinear measurement, cost of producing the input-output records, or actual temporal dispatch. In particular a common response on the generators need not bind an apparatus on **products**. An independent sign flip on an unqueried product preserves the entire roster table. This receiver certifies existence of a unique mathematical extension on the span and makes that extension available for computation given the records. It cannot establish that the apparatus follows it elsewhere.
