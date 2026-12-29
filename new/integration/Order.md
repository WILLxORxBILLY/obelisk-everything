# How much order is forced by the action?

Use a finite connected comparison table D on n names with **formal** seed space V. Use each name once as a scheduled turn, compare permutations of this same roster, retain the action on P, and allow silent holds. The comparison is against all initial targets. The leaves of an independently specified construction tree are a different interface.

**Rigidity.** If the radical has dimension r and H has dimension h, two schedules giving the same total profile action can reverse positive edges only in a graph of binary adjacency rank at most r+h. In particular, when r+h < 2 the action determines the relative order of **every** positive pair. Only adjacent interchanges of mutually silent names remain. This includes a dependent roster with a single radical relation missing from the positive presentation. It needs no order-three polynomial for the action.

## Proof and exact collision criterion

Index all vectors by name, independently of execution order. Let M have ones on the diagonal and entry Dᵢⱼ off diagonal if j is earlier than i, zero otherwise. This is unit lower triangular in schedule order. The firing vector u(x) satisfies
$$
M u(x)=D x,\qquad W(x)=x+u(x).
$$
Indeed at i, each earlier firing at j contributes Dᵢⱼ to the comparison. Let N and v be the corresponding data for the second order. Then
$$
N(u+v)=(M+N)u.
$$
The matrix Δ=M+N is exactly the symmetric zero-diagonal adjacency matrix of reversed positive edges. Thus the **exact test** for equal profile actions is
$$
\Delta M^{-1}\operatorname{im}D\subseteq NH.
$$
Necessity follows because u+v belongs to H pointwise by [the kernel theorem](Kernel.md). Sufficiency follows from H contained in the radical. Testing with NR instead of NH is equivalent but gives a weaker dimension estimate. For identical formal lifts replace NH by zero.

The space tested has codimension r. Bounding the image on it by h and adding at most r dimensions proves the claim. A single reversed edge already supplies a nonsingular two-by-two minor. With no positive reversals, bring the desired first name forward through the other list. All names it passes compare silently. Continue inductively. The converse follows from commutation. Equivalently the linear extensions of the oriented comparison graph give exactly the schedules in this case. A chain of directed positive edges can therefore force the order of silent endpoints as well.

## Sharp boundary

On A–B–C the leaves have the same profile. The radical and H both equal the span of A+C. ABC and CBA act identically on profiles. The reversal graph has rank two. On initial A, ABC ends at A+B+C while CBA ends at B. Their firing vectors differ by A+C. Restricting the menu to A,B alone removes the hidden change. Counting the number of orders always requires a specified roster.

On a path with five or seven names, identify consecutive names with the adjacent pairs of six or eight sites. They are a basis of even subsets, B is intersection parity, R is spanned by the full set. Positive production of pairs sharing a site makes the remaining pair. All pairs are reached by induction along paths and no other set is reached. Complementing a pair gives a nonpair, hence H=0. The extra direction R/H therefore **coexists with complete rigidity of positive order**. For either path every orientation occurs, since a directed cycle would give a cycle in the underlying path. There are exactly 16 and 64 distinct actions respectively. [Enumeration](order.py) checks these and the general rank bound on all connected labelled tables through five names, collapsing permutations with the same edge orientation first. [Output](logs/order.txt).

For an actual ordered positive binary production tree, every specified internal node requires both operand occurrences before that node under a fresh, no-reuse evaluation. No relative execution order of disjoint subtrees follows from this dependency. In a path on four names, AB and CD can be made in either order and compare positively since the only connecting edge is BC. Swapping children also preserves the output parity of a commutative positive sum. This is distinct from a textual linearization, and from executing four turns on a moving target. No unpublished theorem about a specific leaf factorization is assumed here.

## Connection with the order-three calculation

On a nondegenerate space with independent spanning roster, I+W=M⁻¹D is invertible. Thus D(I+W)⁻¹=M recovers the orientation directly. If W²+W+I=0 then (I+W)⁻¹=W, so Mᵢⱼ=B(eᵢ,Weⱼ). Reading the word rightmost first gives the upper triangular criterion of [TurnSlot.factor_iff in the participation study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cb8b6d65017a9449fc60f19ee7991a8a60997788/new/entropy-geometric-frontier-20261228/participation/slot/Slot.lean). Conversely that matrix equality implies the action by the firing equation. All 2ⁿ patterns occur because M and D are invertible. For dependent rosters the firing space has dimension rank D, so a subset of slots costs the rank of the corresponding rows of M⁻¹D. In particular a prescribed record on the other slots can reduce that cost.

The extra Hermitian structure needs the polynomial. An individual nontrivial involutive turn has no such polynomial on the whole binary plane. Under the polynomial and B-invariance the formula h(x,y)=B(x,Wy)+ωB(x,y) on the field with ω²=ω+1 supplies both coefficients. Inverting the displacement does not itself impose the polynomial or a measure on presentations.
