# The Three Unmarked Sites Theorem

Take eight binary equations on a common nonzero finite-dimensional complex space. Variables are Hermitian involutions, commuting pairwise within every equation and multiplying there to the prescribed scalar sign. Five core rows have even column incidences and odd sign parity. The other rows a,b have private variables, c has none, and both exterior types ac and bc occur. A site is an edge of K₅ indexing all variables meeting precisely those two core rows. Assume exactly three sites have at least one variable meeting none of a,b,c.

**Every solution admits a replacement in no larger dimension in which an exterior factor exchanges by scalar signs with every core total.** In particular it admits a Pauli replacement by the earlier [Signed Factor Extension with Heavies](prior/prior/Split.md). The claim about signs allows changing the solution. It is false for a specified input representation.

This is a written proof. The finite certificates and Lean checks have separate scopes. The proof of the signed conclusion below does not use the earlier signed-to-Pauli implication.

## The model after deletion

Use the [elementary reduction](prior/Propagation.md) and [pentagram calculation](prior/prior/prior/README.md). Merge equal columns and retain the private tests when eliminating their row products. Exterior ab may be identity and abc merges into ac. Call ac and bc products W and V. A marked weight-four core column commutes with all core letters, and with W,V since it commutes with their product and at least one factor. Fix its sign on a nonzero sector. Keep unmarked weight-four columns, called heavies. They need not commute with the exterior factors.

At each site take the antichain of minimal masks in the three extra rows. Multiply a removed factor into a retained submask. If c membership is lost, also multiply that factor into W when it carries a, otherwise into V when it carries b. The moved factor has all required commutations because it was in c and the corresponding private row. The only exception is a c-only factor over an empty mask, which is retained. The private signs are reset at the end. Thus at each unmarked site g, called a hole, the factors are G_g on c (identity if absent) and P_g G_g on the empty mask. Elsewhere call the site active. Write A for the non-c a-bearing tag (including ab), B for the b-only tag, C for the aggregate of c tags. Use identity for absences and C_g=G_g. At active sites P=ABC. Each of the A,B,C families commutes internally. All tags at a site commute. Two individual c tags can only be ac and bc. Their extra tests will be kept throughout.

Set C* equal to the product of all C. Ignore an overall sign so WV=C*, with W,V commuting. Both fix each c tag, W fixes the a tags and V the b tags, by conjugation. Thus V acts on A as C* does, and W on B as C* does.

Two sites are neighbors when their K₅ edges are disjoint. The totals anticommute at neighbors and commute otherwise. A site word on each joint heavy sector has only I and Pᵢ components over the multiplicity space. Conjugation by any neighboring total implements the same flip, denoted by a prime. At distinct sites tested commutations remain true under either flip independently. This follows by the two-component expansion or conjugating with a neighbor that does not flip the other site. All statements reassemble over heavy sectors. No restriction of V or W to these sectors is used. Homogeneous means the flip is multiplication by a scalar sign.

## The Four Shapes Theorem

The active degrees below count active neighbors. Degree three is interior, degree two ordinary and degree one a leaf. A regular site here means degree at least two. A ready site has homogeneous A,B,C. The following representatives use lexicographic K₅ bit order.

| Mask | Holes | Orbit | Interior | Ordinary | Leaves | Isolated |
|---|---|---:|---|---|---|---|
| 7 | 01 02 03 | 20 | 04 | 12 13 23 | 14 24 34 | – |
| 19 | 01 02 12 | 10 | – | 03 04 13 14 23 24 | – | 34 |
| 21 | 01 03 12 | 60 | 02 13 | 04 14 23 | 24 34 | – |
| 28 | 03 04 12 | 30 | 01 02 | 13 14 23 24 34 | – | – |

The regular subgraph is connected, each leaf has a regular parent, and **every hole has an ordinary neighbor**. See [incidence and construction certificate](verify.py). We shall obtain a ready site in the nontrivial component or give a direct solution. We first prove the propagation step for that component.

## The One Neighbor Transport Theorem

Let j be ready and i any active neighbor. No other neighbor of i is assumed ready. We make i ready if regular. At a leaf we obtain homogeneous C, with the A,B flips controlled by a common involution fixed by W,V.

Write A,B,E,F for Aᵢ,Bᵢ,Aⱼ,Bⱼ. From C commutation,
\[
 A' B' E F=-E' F' A B.
\]
If either endpoint is separated (its A and B commute under independent flips), the rectangle
\[
 D=A' F A F'=-E B' E' B
\]
holds when i is separated, by [the boundary calculation](prior/OneHole.md). When only j is separated, interchange endpoints in that calculation and flip both endpoints to recover the same identity. Indeed reordering gives A′F B′E=−F′A E′B when i is separated, followed by cancellation and flipping. At a third site D commutes with both private letters and flips, choosing the expression whose opposite color is at a nonneighbor. When j is separated D commutes with E,F and their flips by using the two expressions. When both are separated it commutes with all four and their flips.

Form
\[
 M=C_j A C_j A=\pm C_j B C_j B.
\]
The equality follows because Cⱼ has a scalar exchange with AB=PᵢCᵢ and fixes Cᵢ. The two expressions imply that W,V fix M and A,B invert it. In particular the B expression is available even before separation at i. Since M=F D F′ and F′=±F, M commutes with all remote A,B by the rectangle. It commutes with all c tags at i. It commutes with all remote high c tags carrying a or b by using the expression of matching color. Cⱼ inverts M, so Pⱼ does too. M has support only at i since Cⱼ is homogeneous. Thus all neighboring totals invert it, the others fix it. All remote active C's act like their totals. Every G at a nonneighbor of i fixes it by the defining expression.

If M² differs from identity, A,B are both present and necessarily singleton masks. Choose a unitary function F₀ of M with F₀²=M off the real spectrum, F₀=1 on the real spectrum, taking conjugate values at conjugate eigenvalues. Multiply A,B on the left by F₀. Both invert F₀, so the product and local commutations are preserved. The preceding tests preserve all remote constraints, including nonneighbor empty tags. No test with an incident hole is needed for these singleton masks. The new M is F₀⁻²M and is involutory. Apply the same identities again. Now M commutes with every generator except possibly the G's touching i and their complementary empty tags. Since C* fixes M, when there is only one such G it also fixes M. Hence at a regular site restrict to fix the sign of M. At a leaf keep M as an operator.

Since A′=±M F A F, A′ commutes with B. We now have separation at i. Also D=±M is involutory and invariant under every total. Set U=A′A and L=B′B. For the reverse direction use
\[
 T=C_i F C_i F=A F' A F=D U^{-1}.
\]
Indeed rotating the inverse of D gives F′ A F A′=D, and D commutes with A. Equivalently use the flip of the rectangle and D²=I. The reflected expression Cᵢ E Cᵢ E equals ±D L⁻¹ by the other rectangle. The following points are essential when j itself touches holes.

* T commutes with V. A hole touching i fixes T by its defining expression, since it cannot touch j. A hole away from i fixes U directly and D by the expression through M. Thus **every G fixes T**.
* Every active C away from i fixes T. At j this follows from the defining expression since Cⱼ fixes F. At another neighbor of i use that it is nonadjacent to j. At a nonneighbor of i use the support at i from D U⁻¹, or the following explicit check. D commutes with all active A,B and all P, so with all aggregates. U commutes with each nonneighbor C by independent flips. For split c tags use the ac tag against U and the bc tag against T, or use T against bc and recover ac by the aggregate.
* Cᵢ and A invert T. B fixes it. All remote A's fix it by D U⁻¹. Each neighboring P inverts it. Each active neighboring B therefore inverts it by P=ABC. Finally W inverts it since C* does and V fixes it.

Here the support assertion for D at i uses M=±D, and an arbitrary nonneighbor **tag** need not commute just by support. For a hole away from i use the M formula, for active nonneighbors the private-letter tests, the aggregate test and the high-tag check just given. In particular a nonneighbor's individual ac and bc commute with T because bc commutes with Cᵢ and F.

If T is noninvolutory, U is too. This requires a-only A and c-only Cᵢ. Absence of A or C is excluded by the table for U, and ab or a complementary bc would make U commute with F as well as be inverted by F. In the bc case B is absent and U=−Cᵢ′Cᵢ. Take F₁ a function of T with F₁²=T⁻¹ off the real spectrum and value 1 on it, respecting inversion. Multiply A,Cᵢ,W on the left by F₁. All three invert F₁. Products within this triple and all tests survive by the table, and C* and WV acquire the same left factor. The new T equals F₁²T. M stays unchanged since Cⱼ fixes F₁ and M commutes with it. The new T is central by the same tests, so fix its sign. If both ac and bc occur at i, centrality against these local tags follows directly for bc and by the aggregate for ac. Reflect for B,L using E in place of F. An ab assigned to A commutes with both private families at tested remote sites, and both exterior factors fix it. The reflected change needs b-only and c-only, and its multiplier commutes with E's opposite partner F, preserving the first T. No step changes a previously ready site's letters or totals.

Thus U,L are signs times M, so Cᵢ′=−UL Cᵢ is signed. At regular sites all three are homogeneous. At a leaf both exterior products fix M, and both actions Cᵢ on the parent's A,B are signed by the reverse equations. Subsequent changes at other sites preserve this conclusion. In detail M at the leaf commutes with all active letters, their flips, and every total. It therefore commutes with all multipliers used in subsequent active projections. Process the regular sites first, then the leaves.
