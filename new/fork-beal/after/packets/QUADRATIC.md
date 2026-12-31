# Conservative capacities from quadratic equations in the issued program

[Report 14](REPORT.md) · [Source and exact algorithms](quadratic.py) · [Data](quadratic.json) · [Audit](quadratic.log) · [Lean](Quadratic.lean) · [Dependencies](Quadratic.log)

## Q1. A fixed procedure and what it guarantees

Assume $D_m$ for the application to [Report 12 C1](../repair/CAPACITY.md). Fix a particular total clocked implementation. On a disclosed almost-unanimous circuit of bit length $H$ and arity $n$, build its actual normalized reply circuit $g(x)=A(C_x)$ on $h$ prefix bits by literal restriction and unrolling under that clock. Here $a=m+1$, $q=2^b\ge a+2$, $k=\lfloor n^\gamma\rfloor$, $h=b\lfloor(n-k-2)/b\rfloor$, $M=2^h$. All are as in [L1–L2](../pure/LEAKAGE.md). For the unknown prevailing colour $c$ there are fewer than $2^k$ occurrences of $g=c$. This follows from the disjoint mixed blocks needed by those replies. No other frequency guarantee enters. Count the entire printed circuit including its initialization, calls, receipts, failure behavior and literal input construction. A solver on unspecified legal inputs does not supply these gates.

**Result.** The following are sufficient for a uniform polynomial construction of [C2 capacities](../repair/CAPACITY.md#c2-a-sufficient-certificate-with-no-colour-labels) and hence its involution and a leak-free query. They are tests on the printed program. The general test can also succeed outside the indicated complete class.

1. For each colour expand its output test into at most $B$ alternative conjunctions of gate requirements, with a fixed polynomial bound $B$ in the actual disclosure size. A deterministic traversal must construct this list. An overrun returns unresolved. Sharing across gates and overlap among the conjunctions are unrestricted.
2. In the complete class each conjunction reduces by the syntax scan of Q2 to simultaneous quadratic equations. There is no bound on **rank**, no logarithmic bound on the **number** of equations and no common coordinate system between terms. Arbitrarily nonlinear prefix-preserving masks may precede the equations.
3. In the more general test leave arbitrary parts opaque. Compute a rigorous lower bound on each class from its complete terms and upper capacities from all its terms as in Q4. Drop only classes proved too frequent. If the remaining root budget fits, proceed. Otherwise return unresolved.

The test takes no supplied cover, successful tape, density estimate, prover or access to hidden calls. Its key calculation is a **nonnegative fractional weight on each raw tape**, summed exactly over any prefix without listing its extensions. Flooring the sums gives every node a conservative integer capacity. There is no depth-dependent loss. This computes an upper bound even if evaluating the true number of solutions would require counting arbitrary circuit witnesses. All of Q2–Q3 is unconditional.

For comparison, [Report 07 §4.2](../replace/SLICE.md) already hits a dense hidden system of arbitrary fixed degree via Viola's generator. Hitting alone does not supply the tree of charges for all leaks. [Report 13](../issue/PORTS.md) constructs explicit affine pieces and controls uncovered mass through peak two. Q6 below gives a family outside that peak guarantee where the new weights are exact. Neither procedure needs to replace the other.

## Q2. Recovering equations from syntax

A safe expansion always keeps a union covering the tested output, and a term used for a lower bound must **imply** that output. For example, retain an internal named wire as the root of a conjunct, push negations across demanded bits, split a required AND of value one into its two requirements and split a required zero into two alternatives. Stop alternative expansion at a fixed polynomial clock and retain unexpanded tests as opaque. Splitting the top OR of conjunctions suffices for Q1. Within any conjunction keep a visited set of demanded wire and bit pairs. Opposite requirements can kill a term. These are Boolean identities, also on illegal solver calls. Every printed test and every legal implementation of the source commands must include the cost of forming those gates.

Here is one deterministic scan, implemented for the binary controls.

* Read the original AND/NOT binary format with the [Report 07 parser](../replace/examples.py). Recognize XOR only when its full template agrees on actual operand references. The identity is AND of NAND with OR. The parser charges all three ANDs and four NOTs. It never accepts an XOR annotation on trust.
* Try the identity coordinates. Also scan for each $i$ for an XOR of raw $x_i$ with a wire whose syntactic input indices are all below $i$. Use the last occurrence for that $i$ in topological order, or keep $x_i$ if absent. This yields $y_i=x_i\oplus f_i(x_{<i})$ with arbitrary disclosed circuits $f_i$. Such a triangular change is bijective by successive substitution. A raw prefix determines a transformed prefix of the same length by evaluating the marked wires with arbitrary suffix. All transformed completions occur exactly once. The choice rule ignores the truth of the desired output. Other fixed polynomial lists of candidate scans may be tried, choosing each term's plan once before querying prefixes.
* Mark the chosen masked wires as new variables and unmasked inputs as themselves. Leave the original masked inputs opaque. Propagate exact multilinear binary polynomials through constant, XOR, complement and product gates. At a product multiply fully before checking the degree, using square-free reduction. Mark an unrecognized or degree-above-two result opaque. A later recognized XOR macro or masked wire can become known independently. Split demanded AND ones, push negations and record every remaining known equality, including constants. Drop opaque requirements only in the upper approximation. A completely reduced term is equivalent to its equations.

The complete case can be enlarged without changing the weight proof. For fixed $D\ge 3$, write actual gate or turn equations in Boolean multilinear coordinates, adding required comparison bits and the chosen coordinate equations. A turn on supplied profile bits has degree at most three in its pre-turn variables. Use separate variables for distinct actual versions. In the vector space of monomials of degree at most $D$, take the span of equations and close under multiplication by individual variables wherever the resulting degree stays within the bound. One implementation repeatedly takes a basis of the subspace whose products by a given variable have zero degree-$(D+1)$ part, and adds those products. This subspace is obtained by linear elimination. At most $\sum_{i=0}^D\binom Ni$ dimension increases are possible for $N$ named bits. Intersect the final span with the space using only chosen input monomials of degree at most two. Every resulting equation is necessary by substitution in a real successful trace. This extra procedure costs polynomial time for fixed $D$ and may refine an upper bound without proving any lower bound. It is a written extension beyond the implemented scan. Identifying a different valid trajectory does not authenticate an erased event.

## Q3. A short exact expression for a one-sided bound

Let $P_0,\ldots,P_{s-1}$ be the discovered quadratic left sides, with required value zero. For field size $Q=2^d$, $d\ge1$, pack the $s$ bits of their simultaneous value into consecutive groups of $d$ bits in a fixed binary basis of $K=\mathbb F_Q$. Use zero padding. Call these elements $b_j(y)$, low index first, and set
$$
 R_y(T)=\sum_j b_j(y)T^j,\qquad
 e=\max(0,\lceil s/d\rceil-1),\qquad
 w(y)=\#\{\alpha\in K:R_y(\alpha)=0\}.
$$
Take $Q>e$. The zero polynomial arises exactly at simultaneous solutions, giving $w=Q$. Otherwise $0\le w\le e$ by the root bound. This includes empty and contradictory systems. The grouping improves the degree over a separate field coefficient per equation. It is the small-bias polynomial-root idea of [Alon, Goldreich, Håstad and Peralta](https://www.wisdom.weizmann.ac.il/~oded/PSX/aghp.pdf), used here on **syndromes**, with all its weights retained.

For raw prefix $v$ let $m_v=2^{h-|v|}$, $Z_v$ count simultaneous solutions there and $W(v)=\sum_{x\succeq v}w(y(x))$. Then
$$
 QZ_v\le W(v)\le QZ_v+e(m_v-Z_v),\qquad U(v)=\lfloor W(v)/Q\rfloor.
$$
In particular $Z_v\le U(v)\le m_v$, $U(v0)+U(v1)\le U(v)$ by additivity before flooring, and the marked leaves are precisely the simultaneous zeros. The error per prefix is at most $e m_v/Q$. The strict field inequality matters. Over the two-element field the constant syndrome $(0,1,1)$ gives $T^2+T$, vanishing at both elements although the equations are inconsistent.

**Computing $W$.** Orthogonality of binary characters gives
$$
 Q W(v)=\sum_{\alpha,\beta\in K}
       \sum_{y\succeq y(v)}(-1)^{\langle\beta,R_y(\alpha)\rangle}.
$$
The inner product is between binary coordinates. At a nonzero value toggling one coordinate of $\beta$ pairs opposite signs. At zero every sign is positive. For fixed $\alpha,\beta$ the exponent is an XOR of equations because each multiplication by a fixed field element is binary linear. Substitute the fixed prefix. To sum the remaining quadratic sign choose a pair $u,v'$ with coefficient one and write the exponent
$$
 uv'+uA+v'B+C.
$$
Here $A,B$ are affine in the other bits and $C$ is quadratic. The four signs over $u,v'$ sum to $2(-1)^{AB+C}$. Replace the pair by this factor and the new quadratic, reducing the number of variables by two. An affine remainder has zero sum unless constant, in which case take the signed number of remaining assignments. Thus only $Q^2$ signed sums are needed, often fewer after grouping identical characters with their multiplicities. No exponential list of possible syndromes occurs.

**Cost.** For target error fraction $1/J$ take the least $d\ge1$ with $Q>e$ and $Q\ge Je$. It suffices to reach $2J\max(1,s)$, up to a factor two, so the search is polynomial in $s,J$. Enumerate monic binary moduli of degree $d$ and test divisibility by all monic polynomials of degree one through $\lfloor d/2\rfloor$. Finite fields exist in every such degree. This costs at most $O(Q^2(d+1)^2)$ elementary bit operations by schoolbook division. The scan can store the $O(h^2)$ coefficients per recognized gate and evaluate a temporary product of degree at most four in polynomial time. Given the equations, a loose indexed-bit operation bound per prefix is
$$
 O\left(Q^2\left[(s+1)(d+1)^2(h+1)^2+(h+1)^3+h+2d+1\right]\right)
$$
plus construction of the transformed prefix and indexing overhead. Form a sign by adding the selected coefficient tables. Eliminate at most $\lfloor h/2\rfloor$ pairs with $O((h+1)^2)$ work each. Accumulated integers need at most $h+2d+2$ bits with sign. These estimates are for dense indexed tables. The reference code uses sets of bit masks with polynomial extra overhead. Charge both traversals of every address or inverse, each with $O(h)$ capacity calls per retained term, and the literal circuits as in C1. The exact slot evaluator is a paid ordinary computation. None of its multiplications or prefix-dependent choices is free in the [December 21 bank](../../Algorithm.lean).

## Q4. A criterion that does not know the prevailing answer

For each label $j$ and each term $t$, fix the scan and its field once. Take
$$
 U_j(v)=\min\left(m_v,\sum_t U_{jt}(v)\right),\qquad
 L_j=\max\left(\{0\}\cup\left\{\left\lfloor\frac{W_{jt}(\emptyset)-e_{jt}M}{Q_{jt}}\right\rfloor:
                       t\text{ complete}\right\}\right).
$$
A complete term gives a subset of that reply even when terms overlap. Hence $L_j\le |g^{-1}(j)|$. Discard labels with $L_j\ge 2^k$. Sum capacities over remaining labels and clip again at $m_v$. Clipping preserves subadditivity toward the children because each child's clipped value is bounded both by its share of the sum and by its subtree size. Every occurrence of the unknown $c$ is marked. If the root is at most $M/q$, C2 applies. All selection was based on syntactic implication and the computed upper and lower bounds. The class test may retain irrelevant labels and non-occurrences.

**Guaranteed fit for complete expansions.** Take $B\ge1$ bounding the number of terms per label and $J=4aqB$. If a label remains, each complete term has
$$
 W_{jt}(\emptyset)/Q_{jt}<2^k+M/J.
$$
Thus all retained root slots together are below $aB2^k+M/(4q)$ if any terms remain. When $M\ge 2aqB2^k$ the budget fits. This proof handles huge descriptions. If the displayed arity condition fails, then either $k>h/2$, possible only at bounded arity for fixed $\gamma,b$, or $M<(2aqB)^2$. In the latter case the whole prefix space can be inspected within a polynomial in actual length. Use exact class counts there if $a2^k\le M/q$. The other case has bounded arity and is handled by the original finite solver as in C1. The no-exception involution guarantee is for sufficiently large arity. This reasoning uses a polynomial bound on the **computed list**, never on the number of substantive but unwritten gates in a shorthand.

**Variation for genuine history multiplicity.** Suppose a computed sufficient upper relation on $(x,r)$ uses $p$ further bits after the raw prefix. Every required mark has at least $R>0$ satisfying histories among the $2^p$ possibilities, by a proved construction. Then use $\min(m_v,\lfloor W(v)/(QR)\rfloor)$, where the sum includes the history coordinates. At the root the upper estimate is at most the number of satisfying pairs divided by $R$ plus $eM2^p/(QR)$, before clipping. An inverse-polynomial lower bound on $R/2^p$ keeps this error controllable. A single verified pair does not provide such a lower bound. A unique extension into a long gate trace may require exponentially fine precision by this estimate. Whether slots fit is still a separate check. These are weights of feasible histories. The formula says nothing about which history was actually issued.

**Dense search directly.** If a disclosed success predicate of density at least $1/2$ is a union of at most $B$ complete terms, at least one term has density $1/(2B)$ or more. Take $J=4B(h+1)$. Select the largest normalized root weight, then the larger normalized child weight for that term at each bit, with fixed tie order. Normalization means $W(v)/(Qm_v)$. The selected weight never decreases because the parent is the mean of its children. At a nonsolution leaf it is at most $1/J$, a contradiction. In fact $J>2B$ suffices. Independently verify the original word. This is a paid deterministic selection procedure on the stated syntax, independent of $D_m$. It gives no guarantee for arbitrary unrecognized gates. Conversely a universal polynomial procedure supplying these capacities even on G1 under $D_m$ would imply general dense search by [Report 12 G1](../repair/GRID.md). This report has no such universal compiler.

## Q5. Exact controls

[quadratic.py](quadratic.py) builds AND/NOT files, reparses them and runs the prefix calculation before the separate truth audit. The family has $t$ free bits, then each $x_i$ for $i\ge t$ is anchored to the XOR of $x_j x_{i-1-j}$ for $0\le j<\lfloor i/2\rfloor$. At the last anchor also XOR the AND of the $t$ free bits. The scan recovers this triangular mask from the gates. The identity scan leaves the last constraint opaque. There are $2^t$ successes by direct substitution. The table counts the printed marker and its [Report 07 tagged CNF](../replace/examples.py), with an extra trivial zero equation from the AND accumulator.

| $h,t$ | AND, NOT | bits $H$, CNF bits, clauses | $s,Q,e$ | distinct signs | true marks | slots | budget at $q=4$ |
|---|---|---|---|---:|---:|---:|---:|
| 8, 3 | 54, 61 | 1344, 6038, 289 | 6, 16, 1 | 31 | 8 | 16 | 64 |
| 18, 4 | 300, 324 | 9930, 42733, 1553 | 15, 32, 2 | 993 | 16 | 8192 | 65536 |

All 511 prefixes of the first instance are audited. The second is used in the literal binary [G1](../repair/GRID.md) source with $n=25,\gamma=1/2,k=5,d_{\rm suffix}=7$, 308 ANDs, 331 NOTs and 10175 source bits. At fixed $x$ the all-one suffix returns zero and the all-zero suffix returns the marker, so the actual G1 wrapper returns its complement. On this family it never calls a fallback solver. The 16 wrong full tapes are below $2^5$. The normalized binary class test computes bounds $[0,8192]$ and $[131072,262144]$ with no colour input. It drops the latter and descends through slack to the prefix of seventeen zeros followed by one. The independently checked marker is zero. A different run can use the C2 pairing for all prefixes. Q5 exercises the free descent, with full permutation checks in [C2–C4](../repair/CAPACITY.md).

The fields in this table use the direct root check and need not meet the worst-case $J$ of Q4. Additional controls check 65534 signed sums over every quadratic on up to four bits and all raw prefixes. Appending the opaque demand that the free-bit product vanish leaves one spurious mark and a safe root. An opaque top requirement with no usable constraints gives the entire cube and returns unresolved. The too-small field example in Q3 reverses the leaf guarantee. All raw bits, tagged witnesses, the two traversals and the small tree are in [quadratic.json](quadratic.json). The arithmetic and support checks in [Lean](Quadratic.lean) cover pair elimination, elementary sign cancellation, the polynomial root bound, exact leaf rounding, floor slack, consistency, clipping and the triangular obstruction below. Gate recognition, runtime and class consequences are written proofs with separate executable controls.

## Q6. Two boundaries

**Beyond peak two.** For $r\ge 3$ consider
$$
 z=x\cdot y\oplus\prod_{i=1}^r x_i
$$
on $2r+1$ bits ordered $x,y,z$. The last-bit triangular mask leaves one rank-$2r$ quadratic. A single coefficient has $e=0$, so every prefix count is exact. The polarity rank is the rank of the alternating bilinear form of the transformed quadratic. More generally replace the product by any disclosed function of $x$. The original graph still contains no affine space of dimension above $r$. Its projection to the pair $(x,y)$ is injective. Let $A$ be the subspace of directions seen on $x$ and $B$ the $y$-directions with zero change on $x$. Mixed second differences with a direction of the second type kill the arbitrary mask and give $A\perp B$. Hence $\dim A+\dim B\le r$. The graph has $2^{2r}$ successes. The [Report 13 solved-leaf argument](../issue/PORTS.md) applies unchanged, requiring at least $\lceil (4/3)^{\lfloor(r-1)/2\rfloor}/4\rceil$ peak-two classes in any exact recompilation with the same raw bits. At $r=128$ this is 18581485. The actual marker has 21050 bits and its tagged CNF 89052 bits. This is a separation between sufficient structural guarantees. It supplies no computational lower bound on search.

**Obstruction even after arbitrary triangular relabeling.** Let $0\le D\le L\le h$. Every nonzero Boolean polynomial of degree at most $D$ after any triangular relabeling is nonzero on at least
$$
 \sum_{i=0}^{L-D}\binom{h-D}{i}
$$
points of the raw radius-$L$ Hamming ball about zero. This is attained by the product of $D$ input bits with the identity transformation.

Write the last raw bit $u$, earlier bits $v$, and expand the pulled-back function as $A(v)\oplus (u\oplus f(v))B(v)$. Here $A,B$ are similarly transformed degree $D,D-1$ functions. If $B$ is nonzero, each nonzero prefix of $B$ within radius $L-1$ gives one success among its two extensions. Induction gives the stated sum. If $B=0$, apply induction to $A$ at radii $L$ and $L-1$, summing by Pascal's identity. Radius beyond the word length includes the whole cube. Radius below degree contributes the trivial lower bound zero. At degree equal to length a nonzero function already contributes one on the full cube. Constants are immediate. [PacketQuadratic.triangular](Quadratic.lean) checks the zero-on-the-ball implication by induction, allowing even independent recursive masks for $A,B$. The quantitative version is the written argument. The control checks all 32768 binary prefix-tree permutations at length four. The eleven quadratic evaluation rows from the radius-two ball have full rank each time.

In G1 take $L=\lfloor k/(2\lceil\log_2(h+1)\rceil)\rfloor$. For large arity this ball has at most $(h+1)^L<2^k$ points and polynomial gate cost by a population count and threshold. For any fixed $D$ the lower bound exceeds every polynomial in the written length using an ordinary polynomial-size construction. Therefore a **single** system of bounded-degree equations covering all leaks up to polynomially many exceptions, even with arbitrary triangular masks determined after reading the entire syntax, must have only identically zero equations. Its root is full. This extends the raw-coordinate warning in [G2](../repair/GRID.md) to this particular coordinate interface. A polynomial union can evade it. Choose $L+1$ disjoint blocks of $\lceil\log_2(q(L+1))\rceil$ bits, which fit for large arity. At least one block is entirely zero on every leak. The sum of those zero-block densities is at most $1/q$. Exact linear counts on the individual terms fit the budget. Thus the obstruction is sharp about the restriction to one system, with no conclusion against arbitrary unions, coordinate programs or $D_m$ itself.
