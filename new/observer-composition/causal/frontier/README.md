# At least 26 probes under arbitrary interleaving

[Earlier 24 bound](../../REPORT-34.md) · [28 construction](../../internal/mixed/README.md) · [Lean fibre bound](Fibre.lean) · [Finite disjunction](frontier.cpp) · [Replay](verify.sh) · [Log](checks.log)

**Theorem.** In disclosed binary rank six, with all 499,968 nondegenerate polar laws and compatible plus charts admitted jointly, every terminating deterministic policy identifying the pair by signed polar and role questions has an input with at least **14 misses or role calls** in total. If actual positive polar receipts alone must certify the law on the original polar promise, the worst branch has at least **26 calls**. No restriction is made on the opening, the role addresses or when the two kinds of questions interleave. This narrows the unrestricted interval to **26 through 28**. The construction with a particular opening has a different conditional lower proof.

## Charge and the adversary

Count a polar zero or either answer to a role query as one charge. A polar one is temporarily free. On *each* valid branch the additional requirement of positive certification needs at least twelve polar ones by the [all-rank certificate theorem](../../receipt/parity/README.md). It therefore suffices to prove the first assertion under the weaker goal of identification. A finite population with a terminating deterministic policy has a finite path tree after removing impossible edges.

Each request is affine in the raw polar coefficients and six axis values of the chart. Consider any injectively parameterized subset of worlds in which these coordinates are affine functions of $D$ bits and the subset is selected by a Boolean polynomial of degree at most $e$ in those bits. The domain may be changed during the proof. On a nonempty compatible subset, answer zero to any polar request whenever possible. Otherwise all surviving points already agree on the free one. At a role request take any feasible reply. A prefix of earlier required answers may already have been fixed. Keep only the genuinely needed affine filters. At identification the selector times their agreement factors takes value one on exactly one input. A multilinear polynomial of degree less than $D$ has even weight because each monomial then misses a variable. Therefore at least $D-e$ filters were necessary.

This argument allows the adversary to choose a smaller domain **after** a compatible prefix. Earlier forced answers need not be imposed again if implied by the retained prefix filters and the promise. The reduction does not let an issuer omit successful measurements from a demanded delivery.

## Three obstructions to a cheap prefix

### A. Two queries invisible on a totally singular three-space

Let $L$ be a three-dimensional subspace. Restrict to charts vanishing on $L$. In coordinates beginning with a basis of $L$, the polar block there is zero. The cross block is an arbitrary invertible $3\times 3$ matrix, and the remaining alternating block and three remaining axis values are unrestricted. These are precisely 15 bits with a determinant selector of degree three. The polar form is nondegenerate, and the chart is plus because it has a totally singular half-dimensional subspace. Directly, summing $(-1)^Q$ over cosets of $L$ gives 8 from $L$ and zero from every other coset. The 10,752 charts have affine raw coordinates.

Suppose a prefix of charged zeros has two requests supported inside such an $L$, and its polar answers admit a nondegenerate law making $L$ isotropic. A chart vanishing on $L$ always exists for this law. Any role in this prefix is also required to lie in $L$. The two inside answers now cost no filters. The rest of the prefix and the subsequent adversary need at least twelve filters, proving at least fourteen charges in total.

In particular, if the first nonconstant request is a role, any second question together with it fits in a three-space. Answer both zero on that space. There are multiple surviving pairs so the policy cannot stop earlier. The same determinant argument gives a general lower bound for $n=2t$, $t\ge 2$, by putting the first request into a $t$-space. On that space the free coefficients count $t^2+\binom t2+t$, the determinant costs $t$ degrees, and thus $t^2+\binom t2$ further charges are forced. For $t>3$ this last bound alone need not exceed the polar-only bound.

### B. Four or more polar zeros in a nondegenerate four-space

Suppose at least four earlier charged polar questions lie in some four-space $U$, and a surviving law has nondegenerate restriction to $U$. The first role address $t$ is in $U$. Fix the restriction of the polar law to that witness exactly. Choose a symplectic basis of $U$ beginning with $t$, and complete by two outside vectors $a,c$. Write $b$ for the fixed restriction. Encode the cross terms as $B(a,u)=b(X,u)$ and $B(c,u)=b(Y,u)$ for $u\in U$, with $X,Y\in U$. Use 15 independent coordinates before restriction, namely $X,Y$, the bit $Z=B(a,c)$, the four charges of $R=Q|_U$, and $v=Q(a),w=Q(c)$. Again all raw coordinates are affine.

Set the first and third axis charges of $R$ to zero, so $R$ is plus and the role answer at $t$ is zero. Require
\[
 Z+b(X,Y)=1,\qquad v+R(X)=0.
\]
These four equations have total agreement degree at most $1+1+2+2=6$. The vectors $a+X,c+Y$ are orthogonal to $U$ and pair to one. The former is fresh, so this last plane is plus too. There are 2,048 admissible choices. In the cases used below **all** the earlier polar probes lie inside $U$ and are automatically answered correctly, and the role is fixed too. We have spent at least five charges before entering this domain. At least nine more are necessary. [Direct check](slices.py) tests both coordinate descriptions, counts, actual weights, injectivity and degree bounds.

### C. Many laws with large chart fibres

If the remaining charge budget is $r$, each law can retain at most $2^r$ charts since only role tests distinguish them. Furthermore, at most $2^r$ laws may each have strictly more than $2^{r-1}$ surviving charts. To see this, for $r=0$ a strategy can serve a singleton only, since a genuine polar split has a charged zero child and a role test always costs one. At a role test each large fibre must have at least one large child at the reduced threshold. At a polar split a large fibre cannot take the zero branch, since that branch by itself has insufficient capacity for all its charts. Thus the one branch inherits every large fibre. Induct on the finite tree. [Lean](Fibre.lean) proves the capacity statement even allowing arbitrary splits of individual fibres on a role call, with the separate invariant that polar calls must route an entire fibre to one child.

Eight earlier charged polar misses without a role leave at least one whole fibre of 36, forcing six more charges. After seven earlier polar misses and a first nonzero role answered zero, each surviving law keeps 20 charts by [the first-role count](../../REPORT-34.md). If more than 32 laws survive, five remaining charges cannot suffice by the strengthened fibre bound.

## Why these cases exhaust every policy

Before the first role question, follow the polar zero whenever possible. Ignore nonsplitting questions. This discards only nonnegative costs. An always-one comparison cannot filter anything and an always-zero comparison cannot help the policy identify a pair. The tree is evaluated along its actual edges, with the policy still seeing all earlier replies. Keep the set $C$ of polar planes from the proper zero splits so far. Each nonconstant polar comparison corresponds to one of the 651 two-dimensional subspaces since all three choices of basis pair, in either order, give the same bit. Let $S$ be the set of nondegenerate laws zero on $C$. No whole chart fibre has yet been cut.

* After each new proper zero split, try A on the newly added plane and any earlier plane with nonzero intersection. They span a three-space. Test whether any law in the current $S$ makes all cross pairings vanish. A prior failure of this test on two older planes persists when $S$ shrinks.
* In every remaining state through depth seven, try each of the 63 possible nonzero first role addresses $t$. For A it suffices that one law in $S$ makes $t$ orthogonal to one earlier plane. If $t$ lies inside that plane, extend the plane inside its orthogonal complement to an isotropic three-space. Otherwise simply adjoin $t$.
* Where this fails, check B by computing the span of all endpoints and $t$, its dimension and an actual compatible nondegenerate restriction. At depth seven C covers the remaining cases. If the eighth proper polar miss occurs instead, C already applies.

The [finite proof checker](frontier.cpp) implements these tests with exact bit sets of laws, reconstructed from scratch by testing every possible radical vector. Up to depth six each still-open set maps by an explicitly supplied **invertible** linear transformation to a representative. The checker reads the six columns, verifies all 64 images are distinct, computes the mapped planes itself and visits every distinct image at the next depth. Permuting coordinates preserves the universal statement about all future address choices. This use of symmetry for the proof gives the executing policy no free change of basis. The traversal need not identify every isomorphism, and correctness requires no graph automorphism library. The data only accelerate the proof.

| Number of proper polar misses | Open extensions before mapping | Images | First role cases with A | B | C |
|---:|---:|---:|---:|---:|---:|
| 1 | 651 | 1 | 63 | 0 | 0 |
| 2 | 560 | 1 | 63 | 0 | 0 |
| 3 | 478 | 3 | 189 | 0 | 0 |
| 4 | 1,211 | 9 | 564 | 3 | 0 |
| 5 | 3,062 | 50 | 3,145 | 5 | 0 |
| 6 | 14,100 | 658 | 41,454 | 0 | 0 |
| 7 | 151,399 | no mapping | 9,538,117 | 0 | 20 |

[moves.bin](moves.bin) stores 20,062 matrices in traversal order, six bytes each, least significant coordinate first. They were found by canonicalizing a graph of selected planes, covered points and distinct restricted linear functionals, then ordering a basis from its point labels. The graph search is outside the trusted calculation. The 151,399 final open extensions are checked directly. The checker rejects a singular map, truncated evidence and trailing bytes in [the replay](verify.sh).

The finite disjunction and the degree argument are respectively computational and written proofs. The fibre deduction has a separate Lean formalization. This does not claim a matching 26-call strategy or a lower bound of 28 for arbitrary openings.
