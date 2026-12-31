# A common sample for a disclosed list of observations

[Report 16](REPORT.md) · [Conservative capacities](../repair/CAPACITY.md#c2-a-sufficient-certificate-with-no-colour-labels) · [Stream discovery](../lift/SWITCH.md) · [Sign packing](../lift/LIFT.md)

## M1. A uniform construction

Let $N\ge1$ be the common input width. Given a list of $L\ge1$ tests
$$
f_j(x)=(-1)^{P_j(x)}B_j(x),\qquad |B_j(x)|\le1,
$$
assume $P_j$ is a multilinear polynomial over $\mathbb F_2$ of fixed degree at most $D$, with **no occurrence restriction**. Each $B_j$ is a rational matrix product in its own variable order. This means fixed boundary vectors and one matrix per position selected by that bit, with one pass through the variables. Let $W$ bound the dimensions. A deterministic branching program with bounded outputs suffices. For general matrices the bound on values must be guaranteed, for example by construction from Boolean gates. We do not assume a free check of an arbitrary semantic claim.

Give each test an arbitrary mask $J_j\subseteq[N]$. Write $[a,u]_J$ for the vector with bits of $a$ on $J$ and bits of $u$ elsewhere. Let $U$ consist of independent fair bits. For rational $0<\eta\le1$, there is a deterministic algorithm printing a **single nonempty multiset** $A$ of $N$-bit words such that simultaneously
$$
\left|\mathbb E_{a\in A,U} f_j([a,U]_{J_j})-\mathbb E f_j(U)\right|\le\eta .
$$
Its bit clock is polynomial in total written input size, $N,L,W$ and $1/\eta$ at fixed $D$. Expectations over finite multisets include multiplicity. These are algebraic averages. The construction uses no randomness, distribution oracle, answer advice or externally selected good seed.

Full masks give immediately evaluable estimates on the **same words**, even for tests with different orders. Smaller masks are useful for the inductive construction. They retain a genuinely uniform average in the statement. Evaluating an arbitrary such residual average exactly is not a conclusion.

To use this result on gate syntax, charge the conversion. One sufficient producer uses bounded-degree ANF propagation on the polynomial gates (multiply into degree at most $2D$, multilinearize, combine coefficients before checking $D$) and the [gatewise matrix basis computation](../lift/SWITCH.md#s1-what-can-be-added-without-assuming-a-simulator) or literal cofactor merging on the stream gates. Commit in advance to a polynomial list of attempted orders and fixed polynomial caps on all intermediate sizes. Products of aligned streams use tensor products. Verify the resulting identity by the recorded gate operations. A list of simultaneous equations can be packed by the [finite-field test](../lift/LIFT.md#3-packing-constraints-recovering-rare-labels-and-the-lp) when each resulting character has such a construction. Scope is determined by these actual compilations, even if some smaller undiscovered representation exists.

The small-bias construction is the third construction of [Alon, Goldreich, Håstad and Peralta](https://johanhastad.se/almostindep.pdf). The shifted-product induction draws on [Viola, Theorem 2 and Lemmas 3–4](https://www.cs.columbia.edu/~viola/papers/d.pdf). Viola gives a universal generator for low-degree polynomials. We give a proof here for the disclosed mixed tests using a mask induction and a list-dependent final step. No priority claim is needed.

## M2. The last step is deterministic

At degree zero absorb any constant sign into the stream. Write $g_j(a)=\mathbb E_U f_j([a,U]_{J_j})$ and $m_j=\mathbb E_U f_j(U)$. Average the two transition matrices at each off-mask position to get the stream for $g_j$. Averaging all positions gives $m_j$.

Take $R=\lfloor L/\eta^2\rfloor+1$. On $R$ initially independent uniform candidate words consider
$$
\Phi=\sum_j\left(\sum_{k=1}^R(g_j(a_k)-m_j)\right)^2 .
$$
The expected value is at most $LR$ since each centered term has variance at most one. Set the bits in order, choosing the bit with smaller conditional expectation of $\Phi$, breaking ties by zero. Each decision is possible because the current value is the mean of the two new conditional expectations.

For a partially written word the first moment uses its fixed transitions and the averaged transitions elsewhere. For the second moment first form the stream for $g_j$ and tensor it with itself. At a free on-mask bit use the average of $M_0\otimes M_0$ and $M_1\otimes M_1$. At an off-mask bit the averaged matrix is tensored with itself. This distinction gives two copies with the **same** sampled bit and independent integrated-out bits. Different sample words remain independent under partial assignments. Expand each square using these first and second moments. There are no products across different tests or their orders. At termination $\Phi\le LR<R^2\eta^2$, enough for every test separately.

## M3. One layer of smoothing and a hybrid over positions

For degree $d>0$ set $\rho=\eta/(2N)$ and $\eta'=\rho^2$. Build the following multiset $Y$ with every nonzero parity bias at most $\rho$. Use the least $e\ge1$ with $2^e\ge N/\rho$. Enumerate field elements $a,b\in\mathbb F_{2^e}$ independently. The $i$-th output bit for $i=0,\ldots,N-1$ is the binary dot product of the coordinate vector of $a^i$ with $b$, using $a^0=1$. A nonempty parity has expectation zero over $b$ unless the corresponding nonzero polynomial vanishes at $a$. There are at most $N-1$ roots. A polynomial basis can be constructed by testing monic degree-$e$ binary polynomials for divisors through degree $\lfloor e/2\rfloor$ in fixed order. Finite fields exist in every such degree, and the search is polynomial in $2^e$.

For each original test, for $i\in J_j$, $y,y'\in Y$ and $b,b'\in\{0,1\}$, request the lower-level test
$$
 z\longmapsto f_j(z+y+b e_i) f_j(z+y'+b'e_i),
 \qquad J'=J_j\cap\{i,\ldots,N\},
$$
where positions of the original input are indexed from one, $e_i$ is the unit vector and additions are XOR. The two leading homogeneous parts of the shifted polynomials cancel. Two shifted copies of the same stream use the same order even though their transition settings differ, so the product uses width at most $W^2$. Values are still bounded by one. Recurse once on the entire list with accuracy $\eta'$, giving $A_0$. If no test has any retained position, return a singleton zero word. Otherwise output all $a+y$ for $(a,y)\in A_0\times Y$ with multiplicities.

To prove this, fix a test and suppress its index. Let $S(z)=\mathbb E_{y\in Y}f(z+y)$. Under the output law the average in M1 is $\mathbb E S([A_0,U]_J)$, where a multiset in an expectation denotes a uniform draw. Off-mask uniform bits absorb each fixed translation. Replace the retained positions by independent uniform bits in increasing order. Just before replacing $i$ the law of $z$ is exactly $[A_0,U]_{J'}$. Its change in mean is bounded in absolute value by
$$
\tfrac12\sqrt{\mathbb E (S(z)-S(z+e_i))^2}.
$$
Indeed replacing that bit uniformly is the average of leaving it fixed and flipping it. Expanding the square gives four signed averages of the recursive tests. Replacing this hybrid law by full uniformity costs at most $4\eta'$ **in the square** by M1 at the lower level.

Under uniformity let $\widehat f$ be the normalized Walsh coefficients. Smoothing multiplies each nonconstant coefficient by a number of magnitude at most $\rho$. The difference kills the constant and multiplies every other coefficient by zero or two. Thus by Parseval
$$
\mathbb E_U (S(U)-S(U+e_i))^2
\le4\rho^2\sum_\alpha|\widehat f(\alpha)|^2
=4\rho^2\mathbb E f(U)^2\le4\rho^2 .
$$
The total change is at most $N\sqrt{\rho^2+\eta'}\le\eta$. After the final replacement $\mathbb E S(U)=\mathbb E f(U)$, as required. The induction needs correlated derivatives only in specified directions. It does not enumerate the uniform cube.

## M4. Clock and certificate

At each step $|Y|=2^{2e}\le4(N/\rho)^2$. The next list has at most $4NL|Y|^2$ entries and the inverse error parameter becomes $(2N/\eta)^2$. The sample length is multiplied by $|Y|$ on returning. After at most $D$ levels the largest width is at most $W^{2^D}$ and the inverse accuracy is at most $(2N)^{2(2^D-1)}\eta^{-2^D}$. Substituting shifts into each ANF expands each monomial into at most $2^D$ monomials. All sizes are polynomial for fixed $D$ and inverse-polynomial tolerance.

At the base write $L_*,W_*,R_*$ for the current parameters. At most $NR_*$ decisions use two trials each. Even recomputing all individual moments and cross terms at every trial costs $O(NR_*L_*[R_*N(W_*+1)^4+R_*^2])$ rational operations with dense vector transitions. Bit lengths remain polynomial. Clear a common denominator per input layer by multiplying its entry denominators, including both bit settings. Each stream product uses every layer once. A tensor or moment uses at most $2^{D+1}$ copies of each original layer, and averaging adds a polynomial number of powers of two. Products of the common denominators across tests still have polynomial bit length. Numerator lengths include the logarithm of the number of paths, at most linear in $N\log(W_*+1)$ per stream, plus the lengths of the products and sample sums. Reduce intermediate rational results or use these fixed scales. The entire list of masks, shifts, intermediate tests, decision bits and exact comparisons can be regenerated and checked within the same polynomial bounds. This is a written algorithmic proof. It does not claim a formalization of the whole sampler in Lean.

## M5. Hitting, conservative trees and histories

**Hitting.** With full masks, each Boolean test of density strictly greater than $\eta$ accepts some printed word. Find it by direct evaluation of the original circuit on the sample. The word may differ between tests. To hit an intersection one needs a guarantee for the joint test. Indicators given as verified linear combinations of the observed tests with sum of absolute coefficients at most $C$ have error at most $C\eta$. Allow inverse-polynomial accuracy by budgeting for $C$ explicitly. For feasibility a pointwise upper cover alone cannot certify success.

**Capacities.** Take the [C1 setting](../repair/CAPACITY.md#c1-implementation-choice), with $a$ labels, $M=2^h$, budget $M/q$ and actual normalized clocked reply map $g$. Assume its $a$ label indicators admit the above complete constructions, including any coefficient loss, on raw prefix restrictions. Substituting fixed coordinates in ANFs and streams preserves the bounds. All terms in any one empirical estimate must agree on which raw sample is being evaluated. Different coordinate maps may instead give separate mean estimates. The hypothesis $D_m$ supplies the rarity of the unknown label through the mixed-block argument. No promise on individual failed restrictions is introduced here.

At the root estimate all label frequencies to error $\epsilon_0=1/(8aq)$. Keep the labels estimated at most $2\epsilon_0$. This covers every label with frequency at most $\epsilon_0$, including the required label for sufficiently large arity in C1. The union of the kept classes has frequency at most $3a\epsilon_0$. Freeze these labels. For a queried prefix $v$ with $l=h-|v|$ free bits, estimate the union frequency $p_v$ by summing retained estimates to individual error $\epsilon/a$, where $\epsilon=1/(8q(h+1))$. Denote the sum by $r_v$. Use
$$
 U(v)=\min(2^l,\lfloor 2^l(r_v+(2l+1)\epsilon)\rfloor).
$$
At leaves simply evaluate membership. Before flooring or clipping the upper is between the true count plus $2^l 2l\epsilon$ and the true count plus $2^l(2l+2)\epsilon$. At every edge the two child uppers therefore sum to at most the parent upper. Flooring preserves the inequality and clipping is safe since the children together have only $2^l$ slots. The root reserves at most $M(3/(8q)+1/(4q))<M/q$. This is [C2](../repair/CAPACITY.md#c2-a-sufficient-certificate-with-no-colour-labels), so the capacity walk and the slot permutation apply. Use the original finite solution at bounded arity. No single sample is assumed good on exponentially many prefixes. Recompute the deterministic sample on each requested restriction. The known thresholds and charges are part of the computation.

**Reversal.** Any single multiset fixed independently of the disclosure, of polynomial size in $N$, can be rejected in its entirety by a dense stream at sufficiently large $N$. Build a layered trie recognizing its support, with one additional failure state. Complement the output. Width is at most $|A|+1$ and density at least $1-|A|/2^N$. The construction is polynomial in the printed support and $N$. A uniformly printable support gives a uniform adversary. This is a reversal for one proposed support against the union of polynomial widths. It implies no lower bound for supports depending on a width cap or on the actual test list.

The sample creates checkable candidates. A protected historical claim would additionally require evidence that an acquired event used the corresponding word. No statistical estimate, recomputation or witness verification in M1–5 supplies that evidence.
