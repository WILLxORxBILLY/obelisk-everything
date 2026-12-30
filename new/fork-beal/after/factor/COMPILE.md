# 1 · Synthesize from the actual gates

[Transfer proof in Lean](Rep.lean) · [Source operations](../../ALGORITHM.md) · [Earlier interpolation result](../propose/TRACE.md) · [Circuit format](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization)

### 1.1 What is being compiled

The input is a disclosed acyclic circuit. Write $E$ for enable, $P$ for the payload and $H$ for source bit length. We work with explicitly bounded seed length $\ell\le\mathrm{poly}(H)$ as in the earlier reductions. A binary header alone need not enforce this. On a succinct arity one can reindex only the used bits for decision, preserving density under independent uniform bits. Writing an expanded seed or complete CNF assignment then costs at least its length.

**Theorem 1 (gatewise compilation).** Fix any polynomial clock for choosing a raw variable order and any polynomial rank budget $R\ge1$. At every gate of the enable cone, form the conceptual binary matrix of that gate on assignments to a prefix versus assignments to its complement. Include every cut. There is a deterministic polynomial-time procedure that either

* reports a gate and cut exceeding $R$ with actual row and column indices proving it, or
* decides exact nonemptiness and, if nonempty, produces a real seed and its entire evaluated trace.

It requires no truth tables, bases as advice, density, payload agreement, or exclusion queries. The bound is gatewise. A small final rank alone gives no such guarantee for this compiler. It is important that the gate descriptions are available.

**Construction.** Work over $\mathbb F_2$. Store a wire as
$$
\alpha M_1(b_1)\cdots M_n(b_n)\omega.
$$
Internal dimensions may vary. At a cut a prefix produces a row $u$ and a suffix produces a column $v$. Their pairing is the Boolean entry $uv$. Constants and projections have width one. For a free XOR use block direct sum with concatenated boundary vectors. Complement adds one. For a paid change use the Kronecker product at both ends and at each symbol, feeding the **same** bit to the two factors. Bilinearity gives exactly the pointwise product. Keep one representation per gate for all fanouts. This implements the functions of [Build](../../Algorithm.lean) externally. Matrix operations and the search algorithm are charged in ordinary bit time. They are not extra free operations of Build.

Immediately after each gate, temporary width $W$ is at most $(R+1)^2$. Here is one compression algorithm.

1. At the last cut keep the nonzero terminal column if any. Moving backwards apply both bit transitions to the retained columns and keep a maximal independent subset at each cut, recording their actual suffixes. This spans all possible columns by linearity.
2. Starting with the empty prefix, process cuts from left to right. Test rows by their pairings with the retained columns there. Keep a maximal independent subset of these signatures, recording **original rows and prefixes**, and coordinates expressing each tested signature in this basis. Test both children of each retained prefix at the next cut. Equality on the suffix basis holds on every suffix. Thus any linear relation discarded here remains valid after a common next bit. By induction the retained rows span all rows as functions of the suffix. These are exactly the true cut ranks. If the bound fails, independent signature columns and rows give a nonsingular $(R+1)$-minor of the original matrix.
3. Use the start coordinates, child coordinates and final scalar values as new boundaries and transitions. Each step preserves evaluation on every completion, so the result can feed later products. The zero wire can instead use a single all-zero state. At the last cut a nonzero row has a stored **actual** accepting input. No mixed vector is interpreted as an assignment.

[Rep.lean](Rep.lean) checks the sufficient row invariant, dual extension from a suffix basis, extension and pruning, extraction on *each* suffix and the Boolean product expansion. It does not formalize Gaussian elimination or complexity. The linear representation method is standard. Compare [Kiefer, Marušić and Worrell on multiplicity automata](https://arxiv.org/abs/1410.5352) and [Raz and Shpilka on deterministic identity testing](https://www.cs.tau.ac.il/~shpilka/publications/RazShpilka_PIT.pdf). Here the compiler builds and caps the representations throughout a Boolean circuit.

For $s$ gates, dense bit arrays take $O((s+n+1)(n+1)(W+1)^3)$ binary field operations by elementary elimination, plus polynomial indexing, copying and evaluation. Recording both words naively adds at most $O((s+n+1)(n+1)^2(W+1)^2)$ bit copies. Empty orders reduce to evaluating a constant. The compiler also works with an explicit binary tree of positions. Use a multilinear contraction at each fork. Compute subtree row spans bottom up by pairing basis children, then outside column spans top down by contracting a parent column with each sibling basis row. Each is a real assignment on its side. At a node the kernel of the pairing with all outside columns is respected on contraction with either fixed sibling assignment since this is an outside context. Prune bottom up against those columns exactly as above. Each fork takes polynomial work in $W$ by direct loops over at most three tensor indices per contraction and polynomially many basis tuples.

**Force.** Apply separately to enable conjoined with all constraints and the proposed bit or its complement. Provided both runs complete, the two support flags give Infeasible, False, True or Free. Use common variables for shared ports. On overflow there is no negative decision. A vanishing parity of the whole fibre would not justify this test. For the dense search problem compile just enable, then evaluate even very complicated payload wires on the recovered seed. Under the actual $D_m$ promise the common colour follows and any different colour may be excluded. Enable alone need have no payload. Finding a seed is a stronger output requirement than reading one common bit.

### 1.2 A syntactic guarantee under unrestricted reuse

**Theorem 2 (fresh directions).** Flatten free XORs into affine expressions in raw bits and earlier paid products. In topological order, measure the rank increment of the **raw coefficients** of each pair of operands over the span of all earlier raw operand coefficients. Call a zero increment stale. With at most $k$ stale products, synthesis runs in polynomial time for fixed $k$, with no bound on the number of other products, fanout or degree on the original seed.

Maintain a basis of revealed raw linear forms and the earlier product values. At a positive increment introduce the *value of the first independent operand* as a new bit $u$, swapping operands if necessary. Introduce the other value $v$ too if independent modulo the enlarged span. Each independent value determines one new raw basis value by XOR with an affine function of old registers and preceding new bits. The dependent operand, if present, is affine in the old registers and $u$. Complete the raw basis arbitrarily at the end. This triangular transformation is bijective even on rejected words. Invert with the stored updates and one linear solve. It neither tests feasibility nor discards failed choices.

For each fixed new symbol (one or two bits) all updates of a positive-increment gate are affine in the old registers. The product is $uv$ or $u$ times a dependent operand. A stale gate appends one product of two affine register functions. At a cut, freeze future symbols. Pull an affine output backwards through all remaining updates. Substituting for a stale register increases the degree by at most one since each multilinear monomial uses it at most once. All other substitutions preserve the upper bound. Thus every suffix tests a polynomial of degree at most $k+1$ in at most $a=\ell+s$ old registers. The cut rank is bounded by $\sum_{j\le k+1}\binom aj$, even if each register has enormous raw degree. A cut splitting a pair costs at most a factor two.

More explicitly build transitions on the square-free monomials, starting with degree one at the end and increasing the retained degree by one when traversing a stale step backwards. Expand each required next monomial by the indicated substitutions and reduce squares. The resulting rectangular matrix computes all needed next features on genuine states. Initial features include the constant one. The final affine form may use unused raw directions, which are read by identity insertions. Theorem 1's prefix scan now applies directly to these matrices. The same proof works whenever the backward monomial lists, after cancellations or dropping registers no longer used, stay polynomial for the union over next symbols at each step. One can cap the lists during construction and decline that schedule on overflow. For the fixed-$k$ bound even naive distribution takes $(a+2)^{O(k+1)}$ time per gate.

This uses the original affine bank with paid binary changes, not a count of AND gates in an expanded XOR macro. The affine descriptions can be supplied directly or recovered by recognizing the macros syntactically. An unused product is safely omitted. For instance a product chain with one new input per multiplication can have unbounded degree with no stale step. There is no inference that every given bank has few stale steps.

### 1.3 Combining tests with residual search

**Theorem 3 (mixed extraction).** Produce a polynomial list of polynomial-size routes from the input in deterministic polynomial time. A route supplies a circuit $F(Y,Z)$, a total polynomial-time decoder from a passing pair to a candidate original seed, and a polynomial-time residual schedule on $Z$ after reading $Y$. Use any exact capped compiler above. Let $J(y,z)$ be one if the compiler completes at $y$ and $F(y,z)=1$. For the good route require that its passing pairs decode to enabled seeds. Only **one** route must have all these properties and the following margin with common polynomial bounds $B,p\ge1$ and fixed $D\ge1$.

For each $z$ there exists a real linear combination $h_z$ of signs of binary polynomials of degree at most $D$ on $Y$, coefficient norm at most $B$, with
$$
 h_z(y)\le J(y,z),\qquad \mathbb E_{z,y} h_z(y)\ge 1/p .
$$
The mean is over the pair. Neither the coefficients nor the good route have to be recognized.

**Proof.** Use [the explicit test generator](../replace/SLICE.md) on $Y$ with error $\epsilon=1/(2Bp)$. Its average of each $h_z$ differs from uniform by at most $B\epsilon$. Average over $z$ for analysis only. Some test $y$ admits an actual passing $z$ on a completed run. The residual search supplies one, possibly different. Decode and re-evaluate the original circuit in full. Try all routes under the clocks, including when other routes fail, returning only verified successes. With $\beta=(\epsilon/16)^{2^{D-1}}$ and $Q$ the least power of two at least $\max(2,|Y|/\beta)$, [Viola's Theorem 2](https://www.ccs.neu.edu/home/viola/papers/d.pdf) gives $Q^{2D}$ indexed tests as in Report 07. Empty $Y$ needs just one. Multiply the compilation and verification cost by test and route counts. No enumeration over $Z$ occurs.

For a single raw split and no decoding, one can try all prefixes of a prescribed order, or a polynomial portfolio of syntactic partitions. If every residual compiles, systems of any number of degree-$D$ equations on each $Y$ section suffice at inverse-polynomial total density. Multiply $(1+\chi)/2$ for each equation. Products of signs XOR the exponents so the norm stays at most one. Another sufficient case uses $O(\log H)$ extra shared products above such features with affine outputs and bounded-degree final checks. Guess their values in the **analysis** and impose their consistency by equations after substitution. The disjoint sum costs at most one norm unit per guess. With $Z$ empty this recovers the raw minorant criterion. With $Y$ empty the search just uses a completed residual. A pure exact compiler on a sparse nonempty instance works without a margin.

**Strictness for the two raw methods.** Here is one family beyond their union. On $n=2^l$ data bits and an $l$-bit address $d$, let $S$ test that no pair $i,i\oplus d$ has both bits one, with $d=0$ vacuous. Set
$$
 F=(\neg(ab)\lor S)\land (Q_1\lor Q_2)
$$
where $a,b$ are fresh bits. Each $Q_i$ on independent $Z$ inputs tests $z_i+\mathrm{GIP}_i=0$ with $n$ columns of height $r=2+\lfloor(\log_2 n)/4\rfloor$ as in [Report 07](../replace/SLICE.md#44-a-disclosed-obstruction-to-the-success-set-route). The rest is $Y$. Density is at least $9/16$. At each fixed $Y$ the $Z$ computation uses constant width by scanning columns and accumulating parity, including all intermediate wires in that layout. Take $h_z=(1-ab)\mathbf1_{Q_1\lor Q_2}$.

* Any raw order has a cut bisecting the $n$ data bits. Averaging over shifts gives $n/4$ crossing pairs on average, hence at least that many for some nonzero shift. Fix the address, set $a=b=1$, fix the other conjunct true and unused data to zero. The submatrix is a tensor power of the invertible binary matrix with rows 11 and 10. Even the output has exponential cut rank.
* Under the uniform law conditioned on both $Q_i$ failing, the density ratio is $(1-\chi_1)(1-\chi_2)$ where $\chi_i=(-1)^{z_i+\mathrm{GIP}_i}$. Every fixed-degree sign distinguishes this law from uniform by at most $3(1-2^{1-r})^{n/2^r}$ for large $n$. For any nonempty product of the two signs, freeze all but one involved block and apply the repeated Cauchy–Schwarz bound in [§2](SWITCH.md). A raw signed minorant is nonpositive under this conditioned law. Its uniform mean therefore cannot be inverse polynomial at polynomial norm.

This is strictness against those two **specified raw tests**. There is no separation from an existential sampler class containing every deterministic solution as a constant map. The [next construction](SWITCH.md) defeats even every single raw mixed split at once.

### 1.4 Cost and verification

For one payload bit, $\ell$ inputs, $A$ binary AND and $T$ unary NOT gates use the existing self-delimiting format. Write $g(j)=2\lfloor\log_2 j\rfloor+1$, $V=\ell+3+A+T$ and $(c_1,c_2,c_3)=(3,2A+2T+2,A)$, $c=\sum c_i$. Then
$$
 H=\sum_{u\in(\ell,A,T,1)}g(u+1)+A+T+(2A+T+2)\lceil\log_2(V-1)\rceil,
$$
$$
 L=g(V)+1+g(c+1)+\sum_{i=1}^3 c_i[g(i+1)+i(1+\lceil\log_2 V\rceil)] .
$$
The list in the first sum includes repeated entries. Gate evaluation, including writing the tagged $V$-bit witness, and verification of the $c$ clauses are polynomial in these actual lengths. Every enabled seed gives one model with the payload in the prefix. A common payload guarantees one extendible prefix even with many models. Invalid source promises confer no common-bit guarantee. An independently checked witness still certifies existence. A zero from an unfinished search never certifies emptiness.
