# One excess linear direction always refines an optimal quotient

Use [Report 25, the probe lower bound](../price25/derivative/PROBES.md) and [its equality classification](../price25/derivative/EQUALITY.md). On the independent six-label restrictions, let V be binary four-space, with
$$
 \Gamma=\{0,e_1,e_2,e_3,e_4,1111\},\quad
 D(x)=\sum_{i<j}x_ix_j,\quad \delta(x)=[x\ne0]+D(x).
$$
Write B for the nonsingular polar of D. At k sites require the XOR of local odd signs from a linear reading map on $V^k$, arbitrary decoding and a final free affine correction. The precise information criterion is that $\sum_i\delta(P_i h)$ be linear on the reading kernel K. Here $P_i$ projects onto site i. Each local correction adds an arbitrary linear summand. Every local difference is attained, so testing all of K is required.

**Theorem.** If a successful reading has rank $2k+1$, then some *linear recombination* of those very readings of rank $2k$ also admits recovery, allowing a new affine correction and arbitrary decoding. Equivalently every such K of dimension $2k-1$ is contained in a legal kernel of dimension $2k$. After a linear change of the disclosed coordinates the support consists of the ordinary single and coupled blocks of the equality classification, refined by just one additional linear reading on the raw site bits.

Thus the candidate rank-eleven six-product prefix on five sites always has this structure, for all triangular masks. The theorem concerns information. An executable decoder may use the last direction essentially, and its removal need not preserve product cost. Refinement is on the six-label axes. Neither the full sixteen-cell bank nor the two-class problem is replaced by these axes.

## 1. Every tight group detaches

Let $U_i=P_i^* V^*\subseteq K^*$, the space of readings on K from site i. For each nonempty group I put $r(I)=\dim\sum_{i\in I}U_i$. Then
$$
 r(I)\ge 2|I|-1 .
$$
Indeed the vectors in K vanishing on I are a legal kernel on its complement, so have dimension at most twice the number of remaining sites. Equality in the displayed inequality makes that complementary kernel optimal. By the cited equality classification it is a direct sum of independent two-planes at single sites and graphs of symplectic isomorphisms at pairs.

In the equality case the same complementary blocks remain unchanged on all of K. For a singleton plane L, fix a projected value c occurring from K. Linearity forces $\delta(c+x)+\delta(c) =\delta(x)$ for every $x\in L$, by translating only that site. If c lies outside L this implies linearity on a three-space, impossible because the indicator of a nonzero vector on three variables has degree three. For a paired block $(x,Tx)$, shift by a projected value $(a,b)$. The translated sum $\delta(a+x)+\delta(b+Tx)$ must be affine in x. If $a\ne T^{-1}b$, the two exceptional points of the indicators constitute an affine line in four-space whose indicator has degree three, uncancellable by the quadratic terms. Hence both sites still obey the original graph. Subtracting complementary blocks now separates K as a direct sum. This argument applies to any group attaining the displayed bound.

## 2. Every projection of rank three or four has a twin

In squarefree degree four the information criterion implies
$$
  \sum_{\dim U_i=4}\operatorname{vol}(U_i)=0
      \quad\text{in }\Lambda^4 K^* .
$$
Here a volume is the product in the exterior algebra of any basis. It is well defined over the binary field. This coefficient formula follows by expanding the nonzero indicator. No space of rank at most four can be repeated three times, by the group inequality. Cancel all identical pairs in this sum.

Suppose some term i remains. If one form could be chosen from each other remaining space, independent modulo $U_i$, quotienting by their span would kill every other term while leaving the ith volume intact. The linear representative criterion therefore gives a nonempty subset J of other remaining indices with
$$
 r(\{i\}\cup J)<4+|J|.
$$
For completeness the criterion needs only the following induction. Subspaces have independent representatives when every subcollection spans at least its cardinality. Split off a proper nonempty tight subcollection if one exists and choose representatives of the rest modulo its span. If none exists, quotient by any nonzero representative of one space and use induction on the others, which have at least one dimension to spare. The single-space case is immediate.

Since $r\ge 2|J|+1$, the failure requires at most two other indices. One would mean equality of two four-spaces, already cancelled. Two require a triple of rank exactly five, which detaches by Section 1. Its three distinct hyperplanes in a five-space must have volumes summing to zero. Upon fixing a volume of the five-space, the three volumes correspond to three nonzero linear functionals annihilating the respective hyperplanes. Their sum is zero, so the three underlying hyperplanes contain a common three-space. In coordinates on the dual of this group take a basis of the common three-space and extend it by two forms. Set those last two forms to zero on the group kernel. Each of the three site projections now has rank three on the same three variables, contributing the same nonzero cubic coefficient. Three copies cannot sum to zero. This contradiction proves pairing for every rank-four projection.

Each pair of equal spaces gives projections related by an invertible linear map of their images. The two nonzero indicators agree everywhere on K, so their disappearance is exact at every degree. At degree three we may therefore repeat the argument with the remaining rank-three terms. After cancellation any failure would require $2|J|+1<3+|J|$, hence a single other index with the identical three-space. There are none left. Every rank-three projection is paired as well.

## 3. Finish by elementary alternating forms

Group each of those paired projections into its graph, and leave ranks at most two as single sites. The direct product W of these images contains K and has dimension at most $2k$. Within every group the sum of the local $\delta$'s is at most quadratic. On a pair the indicators cancel. A singleton has at most two variables.

If $\dim W=2k-1$ then $W=K$, and each group function is linear. Otherwise K is a hyperplane of W, so the alternating polar of the sum has rank at most two, by writing a matrix in a basis beginning with K. The matrix is a direct sum by group, hence any nonzero polar is confined to a single group. But K projects onto that whole group by construction, and the pullback of the polar to K vanishes. Thus the function is linear on every group in either case.

For each two-dimensional single, linearity says exactly that B is nonsingular on it. The polar of the two-variable nonzero indicator is the unique nonzero alternating form on that plane. A singleton of dimension one can be enlarged to a nonsingular two-plane using a B-partner. Rank zero cannot occur by the group bound. On a pair the two restrictions of B must agree under the graph map. For rank four this is already a symplectic isomorphism. For rank three choose a symplectic pair in the first hyperplane and a nonzero generator of its one-dimensional radical, and use their images on the other side. Complete each basis by a vector perpendicular to the symplectic pair and paired to one with the radical generator. These completions extend the graph symplectically.

The enlarged product of graphs and planes has dimension $2k$, contains K and satisfies the linearity criterion. Its annihilator is a $2k$-dimensional subspace of the original readings. This proves the theorem constructively without searching over decoders.

**Cost.** Given the original matrix and the promise of legality, group equal spaces and construct the extension using Gaussian elimination. All matrices have side $O(k)$. Comparing every pair by separate rank computations takes $O(k^5)$ binary operations and $O(k^2)$ working bits, a loose uniform bound. One may also check legality by expansion of the degree-at-most-four criterion in kernel coordinates. The basis for the larger kernel supplies coefficient vectors of a new correction by extending its linear difference function. None of this is a paid product synthesis algorithm.

## 4. The first failure is two excess directions

At three sites let $E(z,w,t)=(z,w,0,0)+t(1,1,1,0)$. The first two basis vectors pair to one under B and the third is perpendicular to both. Use the four-dimensional kernel
$$
 K=\{(E(z,w,a),E(z,w,b),E(z,w,a+b)):z,w,a,b\in\mathbb F_2\}.
$$
On each block the nonzero indicator has nonlinear part $zw+zt+wt+zwt$, while D contributes just $zw$ modulo linear terms. Hence the sum on K is linear. All three projections have rank three with distinct dual images. An optimal kernel containing K could have no singleton, and no pair either since a graph requires identical dual images. This is impossible. By adjoining independent optimal singleton planes the same obstruction works at every $k\ge3$, in particular rank twelve at five sites.

This establishes sharpness for the unrestricted information claim. A rank-twelve layout of this type has no linear coarsening to *any* smaller successful rank, since an intermediate rank would itself extend by the theorem. Its successful arbitrary decoder has no certified six-product cost.

## 5. A support test on the actual triangular program

With $n=k+1$ products let $t$ be the $2k$ optimal quotient coordinates just constructed and h the final raw bit. Subtract affine functions of t from h when convenient. Suppose the optimal quotient has b paired blocks. Call a block active if it varies h somewhere while keeping t fixed. Write s,c for the numbers of active singleton and paired blocks.

At an active singleton a two-bit quotient has three singleton fibres and a triple by the equality theorem. Exactly the triple varies h. At a coupled pair write its four-bit quotient as $x+y$ for independent labels in $\Gamma$, translating labels if necessary. The extra bit from that pair, modulo affine t, is $\ell(x)$ with nonzero $\ell$. For a nonzero difference there is a unique unordered pair. Both h values occur precisely for $\ell(x+y)=1$. At difference zero both values occur as well. Consequently the **exact** fraction of base words t missing one of their h values is
$$
 \rho=(3/4)^s(7/16)^c.
$$
A missing h requires every contributing block to have just one value, since sites are independent. This is counting on a full binary cube. No frequency of physical occurrences is assumed.

On the attained support the decoder sign is the optimal quotient sign F(t) after an affine sign correction on $(t,h)$. Indeed the difference of the two free corrections is constant on the original reading fibres, hence affine in their coordinates since every kernel difference is actual. Extend this corrected decoder by running it on every $(t,h)$, obtaining $\alpha(t,h)$. Put $V=(\alpha(t,0)+\alpha(t,1))/2$. Then $V=F$ except on a set E of base words missing one h value, where V is zero.

Use normalized Fourier coefficients. Let p be the fraction of t-frequencies with odd $2^n\widehat V$. These coefficients after scaling are integral. Moreover if M stacks the previous-wire masks of all operands and $r=\operatorname{rank} M$, then $p\le 2^{1-r}$. To see this, before raw substitution use independent operand inputs u and the triangular change $y=u+MG$ with $G_i=y_{2i}y_{2i+1}$. For output mask m the Walsh coefficient at frequency w factors over the pairs, with quadratic masks $m+M^Tw$. All factors are zero or one for absent factors and signed halves for present ones. Hence after scaling its parity is the indicator of $M^Tw=1+m$. Pullback to the actual raw subspace sums over the corresponding frequency fibres, possibly with signs and a translation for affine terms. At most $2^{2n-r}$ odd coefficients survive, and V selects the h-frequency zero among these.

For b=1 all $2^n\widehat F$ are odd, by multiplying the transforms of odd-weight four-bit and two-bit signs. For b=2 those numbers are all half-integers. Applying Parseval to $F-V$ gives
$$
 \rho\ \ge\ |E|/4^k\ \ge\
 \begin{cases}
 (1-p)/4 & b=1,\\
 1/16 & b=2.
 \end{cases}
$$
In particular at k=5 with one active pair and all three singles active, $\rho=189/1024$, so $p\ge67/256>1/4$, forcing $r\le2$ across the entire six-gate prefix. This is a conditional elimination. The test does not assume that the unsupplied sign values at missing words equal the target.

In fact $r=2$ exactly in that last case. The nonempty odd spectrum of V forces the projection of the affine solution set $M^Tw=1+m$ to be injective. A nontrivial projection kernel there would make every nonempty fibre even. Thus $r\ge1$ since the destination has dimension $2n-1$. At $r=1$ the projection is bijective, so the half-difference $U=(\alpha(t,0)-\alpha(t,1))/2$, comprising the other h-frequencies, also has all scaled coefficients odd. This would give $|E|/4^k=\mathbb E U^2\ge1/4$, exceeding $189/1024$.
