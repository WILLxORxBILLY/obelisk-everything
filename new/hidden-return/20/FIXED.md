# C · What changes when the parents are held fixed?

## C1 · Same selected actors, opposite answers

![A paired comparison at the actual eight-dimensional installation](atlas/03.png)

Work on the existing rank-eight preparation with the unordered second pair $\{3,35\}$ and displaced 7. The comparison with 7 separates the two held values, since $B(7,3)=1$ and $B(7,35)=0$. To select a requested one requires that comparison and routing permission. Put $p=3$, $a=32$, $b=64$. The following are genuine arithmetic identities in that installation.

| Held pairs | Cross entries | Produced grades |
|---|---|---|
| $(3,35)$ and $(4,68)$ | $1,1,1,1$ | 32 and 64 |
| $(3,35)$ and $(36,100)$ | $0,0,0,0$ | 32 and 64 |

The new grades 4 and 36 are respectively $7+3$ and $7+35$. Turning by 64 forms the partners. Each row has four independent grades, both internal comparisons one. [Held.obl](native/Held.obl) computes each cross change, forms the actors from the parents, executes both orders on 7 and inverts. Both terminal grades are 103. The first row forces anticommuting literal lifts. In the second the two whole parent spans are silent to one another.

<!-- page -->

## C2 · A necessary and sufficient cut test

**Theorem 20.5.** Let $a,b$ be independent, mutually silent actors both hitting $x$. Let $S$ be the available grade span containing $x,a,b$ and allow binary formation, positive comparisons and both turns within it. Independent parent pairs with these actors and constant cross matrix exist in $S$ iff
$$
                B(a+b,S)\ne0.
$$
When possible, **both** constants can be realized. The condition is exactly the ability of that grade span to distinguish the nontrivial live lap by a signed spectator.

For necessity, in pairs $(p,p+a),(q,q+b)$ positivity gives $B(p,a)=B(q,b)=1$. Constancy forces $B(p,b)=B(q,a)=0$. Thus $p$ distinguishes. Conversely choose any distinguishing $t$. Add $x$ if needed to get $p$ hitting only $a$. Then $q=x+p$ hits only $b$. Pairing with $a,b$ proves independence modulo their span. Replacing $q$ by $q+a$ flips exactly the four cross entries and preserves the actor. The same criterion can be checked by a single comparison on a supplied candidate, or two separate hits if the sum is unavailable. An unknown basis, finding the candidate and retaining its changes have their own costs.

This is a statement about derivable **grades**. It uses no coercion of a generated profile into a boundary port. Authorization to reuse those grades as the actual two signed parents of a later producing encounter is stronger. The frozen menu is different from the sole allowed next step in Origin. The example isolates the distinction without bringing in a different actor pair.

At six, $\langle7,32,16\rangle$ fails the test. One distinguishing operand is necessary and sufficient. With 1 supplied the two positive pairs $(1,33),(6,22)$ give all ones. Replacing 6 by 38 and 22 by 54 gives all zeros. The stronger unrestricted basis installation permits such a grade, the original three-dimensional span does not. At eight, 3 already witnesses the inequality. Removing both reference grades leaves the same obstruction as at six.

<!-- page -->

## C3 · All sixteen cross matrices

Let $P,Q,R,S$ be the four actual signed parent involutions, independent in grade, with $PQ=-QP$, $RS=-SR$. Set $U=(P+Q)/\sqrt2$, $V=(R+S)/\sqrt2$. Use the four cross bits in row order. Write $d$ for the order of the grade product, $e$ for its order on all signed generators and $l$ for its literal order.

**Theorem 20.6.** With both fixed commands freely repeatable on the full nondegenerate chart, the minimum sizes of the three reversible controllers are $2d,2e,2l$ for the respective complete effect demands.

| Cross pattern | Count | Grade | Signed | Anchored |
|---|---:|---:|---:|---:|
| Silent | 1 | 4 | 4 | 4 |
| All one | 1 | 4 | 4 | 8 |
| Single one | 4 | 6 | 12 | 24 |
| Two sharing a row or column | 4 | 4 | 8 | 16 |
| Two on a diagonal | 2 | 4 | 8 | 8 |
| Single zero | 4 | 6 | 12 | 12 |

The counts are unaffected by the four fixed parent signs. They include full-chart spectators. In a degenerate four-grade subalgebra an apparently central product can still change a spectator in the actual chart. If the unsigned map is already known divide by the grade column. At 7 both chosen actors hit. Its grade orbit is the four translations when they commute. In the odd case its component on their plane is their sum, so it visits the three nonzero points of that plane translated by a fixed spectator. Three states then suffice for the target alone.

The table goes beyond the shared two-call discriminator. **Eight mixed patterns hide a later pure sign** even though their two orders do not yet have the same signed action. Four have a first equal-length collision at four calls, four at six. With only a full signed effect observer none of these extra central signs is testable.

<!-- page -->

## C4 · Computation of the three orders

The grade actors are independent and their mutual comparison is the parity of the four cross entries. The commuting case gives $d=2$. In the other case the turns swap the three nonzero grades of their plane in a three-cycle and fix the perpendicular complement, so $d=3$.

Here is a short multiplication proof with representatives up to swaps within and between pairs. Order $P,Q,R,S$ and use the following rule. Prepending parent $i$ to a term indexed by a subset $J$ toggles its membership and multiplies the coefficient by $(-1)^{\sum_{j<i,\ j\in J} B_{ij}}$. Start with coefficient one at the empty set. Sum the two prepends for each contact, alternating $U,V$ for $2d$ letters. Divide by $2^d$. This gives the following explicit finite certificate for $(VU)^d$.

| Cross bits | Residual | Square |
|---|---|---|
| 0000 | $1$ | $1$ |
| 1111 | $-1$ | $1$ |
| 1000 | $-PR$ | $-1$ |
| 1100 | $-PQ$ | $-1$ |
| 1001 | $PQRS$ | $1$ |
| 1110 | $-QS$ | $1$ |

For example, at 1100, $V$ conjugates $P$ to $-P$ and fixes $Q$, giving $(-P+Q)(P+Q)/2=-PQ$. [All coefficients](data/fixed.json) include the signs after relabeling. Exchanging the contacts inverts the product, which preserves its order. For every nonscalar row some spectator anticommutes with the residual by nondegeneracy. Thus $e=2d$ there and $l=2e$ exactly in the negative-square rows. In the scalar rows $e=d$.

Two involutions generate alternating normal forms, powers of their product and one reflection times such a power. For order at least three the reflection cannot lie in that cyclic subgroup because it inverts the product. The order-two case has independent grade involutions. This gives the claimed sizes. Full queries distinguish each element, and multiplication permutes them. A shortest negative relation when present has length $2e$ by cancellation. Splitting into equal halves gives opposite equal-length words, with the same counts here since $e$ is even.

<!-- page -->

## C5 · Compiler loss and return

A grade-only compiler for a mixed row can merge two states that differ on a later signed query. A signed-only compiler on an all-one, single-one or striped row merges opposite anchored answers. In each such tied pair every deterministic prediction from that record has worst-case binary error one. With $m$ distinct complete target outputs over one protected value and $r<m$ private addresses, exact reproduction fails even if releases can be delayed. No prior, distribution on schedules or average success is used.

On a uniform cross row, $UV$ and $VU$ agree up to the indicated scalar because all four nonzero product terms have distinct grades. If a mask is mixed their coefficients have mixed ratios. A sign-only recombiner has no deterministic matching-sign promise there. First match the signed actions, or explicitly test complete outputs. The A3 defect after the first grade return is zero, identity, half identity or a half-rank projector according to C4. After the first **signed** return it is always zero or identity. This distinction is lost if one tests only whether the current target moved.

[The native search](fixed.py) exactly embeds all sixteen patterns in each actual ambient form. It retains actor 32 and the other selected actor for even patterns. For odd patterns their mutual comparison would be wrong. The test explicitly substitutes 1 at six or 2 at eight as the second actor. It exhausts all possible first parents for each direction and minimizes the number of additional independent inputs beyond the selected cut span, including the new actor when needed. This is a linear availability charge under arbitrary grade formation. The jobs [Frozen6](native/Frozen6.obl) and [Frozen8](native/Frozen8.obl) instead supply calibrated axes. They compute the six positive or cross differences, the two orders on specified targets and undo. No signed operator is a primitive of these programs.

The core proof uses the [coherent cover](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md) and [mixed sign classification](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/MIXED-CONTACT-CONCURRENCY-20261231.md) on their stated all-anticommuting domain. C3 changes the cross form. B changes which edges are legal and reuses correlated parents. Neither extension follows by counting independent graph edges.
