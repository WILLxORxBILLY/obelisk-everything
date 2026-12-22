# A connected world with independently erasable distinctions

**Theorem.** Under the supplied update that replaces an undirected relation by the parity of its two-step paths, a single connected, countable world admits a family of beginningless histories indexed by all infinite binary sequences. Every vertex has at most ten neighbors at every stage. Immediately before merger, each bit is recoverable from a finite relational pattern without vertex names. Changing just that bit there changes links on twelve vertices, preserving all degrees. A single application of the update sends every one of these complete graphs to the same connected fixed graph.

The mathematical object is the relation itself. No array of bits, assigned vertex names, time or controller is supplied to the update. The countably many sites and the law of replacement are supplied. The indexing below constructs solutions, without selecting one or deriving their physical realization.

## 1 · A fixed connected background

Block j, for each natural number j starting at zero, contains a triangle a,b,c and three further vertices u,v,w. For each j ≥ 1, link both a and b of block j to all six vertices of block j−1. There are no other background links. Call this graph B. Every vertex is a finite path from the first triangle.

Calculate over the two-element field. All matrices have finite rows and columns. Write L for the triangles alone and R for the links between blocks. Let xⱼ indicate a,b in block j and yⱼ all six vertices there. Then

    B = L + R
    R = Σ (xⱼ yⱼ₋₁ᵀ + yⱼ₋₁ xⱼᵀ),   j ≥ 1.

All dot products between any of the x and y vanish since the overlaps have sizes zero, two or six. Hence R² = 0. The triangle adjacency K squares to itself since every vertex has two neighbors and every distinct pair has one common neighbor. Thus L² = L, Lxⱼ = xⱼ and Lyⱼ = 0. Consequently LR + RL = R and **B² = B**.

## 2 · Embed a second graph into the relation

Let S be a union of disjoint cycles and isolated points on the block indices. For every edge i–j of S, connect each of u,v,w in block i to the two differently named members of u,v,w in j. This adds six links. Call the added relation N(S). The names are construction aids. Any permutation of the finished graph gives an equivalent witness.

On the last three vertices of each block, N(S) has block entries Sᵢⱼ K. It vanishes elsewhere. Thus LN = NL = 0. Also Nxⱼ = Nyⱼ = 0, since every occupied block of N has row sum two. Hence BN = NB = 0. With D(S) = B + N(S),

    D(S)² = B² + BN + NB + N(S)² = B + N(S²) = D(S²).

The formula for N extends to the resulting adjacency S². All degrees are even. The degree of a,b is ten in blocks j ≥ 1 and four at zero. Every c has degree four. The last three sites in a block have degree two or six. Connectivity survives because B is always present. Every single update entry requires only finite counts.

## 3 · Independent choices inside a single complete state

At stage −1, give each quartet of consecutive blocks 4r through 4r+3 one of the following cycles in S, using offsets within the quartet.

    bit 1     0 — 1 — 2 — 3 — 0
    bit 0     0 — 2 — 1 — 3 — 0

Choose the bits arbitrarily and independently for all r. Every possible choice gives the same degrees at every vertex. A four-cycle squares to zero because every two-step endpoint occurs twice or zero times. Thus **every one of these graphs squares to B**.

To read without names, take the induced graph on degree-ten vertices. The unique pair with three degree-ten neighbors apiece is a,b of block one. All later pairs have five such neighbors apiece. Distance j within this induced graph from the first pair identifies precisely the pair in block j+1. Its degree-six neighbors are exactly the three extra sites of block j. Hence a link between the two recovered triples for blocks 4r and 4r+1 exists precisely for bit one.

Starting at the intrinsically distinguished end, each such inspection uses finite neighborhoods. Recognizing the end from a vertex also takes finite search in this connected locally finite graph. Uniqueness of the end follows from the model. No finite radius reads the whole word. Different words give nonisomorphic graphs, and flipping one bit touches only the four triples in its quartet at stage −1. The read is a mathematical invariant. The update need not execute it, nor does the proof supply independent physical write controls.

## 4 · Every choice extends through an infinite past

Let G consist of the dyadic fractions modulo one. The subgroup H = {0, 1/4, 1/2, 3/4} has countably infinitely many cosets. Match them bijectively to the quartets, for example by enumerating their representatives in [0,1/4) by reduced denominator and then numerator. For each coset assign its four successive quarter-turns to the four blocks in the chosen cyclic order. This gives a single bijection from G to the blocks for that history.

At stage −k, k ≥ 1, use the same bijection and connect each z in S to z ± 1/2^(k+1) modulo one. The two shifts give cycles of length 2^(k+1). Upon squaring, paths returning to z cancel. The two other shifts double their step. This gives exactly the next S for k > 1. At k = 1 the two half-turns coincide and cancel too. Set S empty at all stages from zero onward.

These are compatible histories, with no first stage. Arbitrarily deep finite examples alone would not prove this. The indices label a solution of one autonomous rule. The rule never reads k or the bijection. The always-empty S also supplies a beginningless comparison in which no extra link ever existed.

## 5 · What recovery costs

Take the admissible inputs to be these bit-indexed histories, the record to be the entire graph at stage zero and its deterministic future, and the target to be the former word. Directly by **Obelisk.recovery_iff_constant_on_fibres**, no differing target values can share a repaired record. There is only one unaugmented record. A supplement recovers the word exactly iff it separates every pair of words. The first n bits therefore require at least 2^n supplement values and n bits attain it by copying those n bits. For the full target at least continuum many values are necessary and the word itself attains that bound. This counts abstract values. No physical copy is assumed or produced.

## 6 · Finite checks

[Source](model.py) · [Output](check.log)

A cap consisting of a triangle alone terminates the finite chain, with its first pair linked to the preceding full block. The cap pair has degree eight and the finite decoder includes it. The calculation checked exact adjacency equality for depths one through eight, up to 3,075 vertices. For every one of 256 eight-bit words, a 32-cycle was interleaved to give the eight prescribed cycles after three squarings. The decoder recovered each word after a seeded permutation of the 195 vertex names. Every complete output agreed. The unbounded result follows from the algebra and the compatible dyadic construction above.
