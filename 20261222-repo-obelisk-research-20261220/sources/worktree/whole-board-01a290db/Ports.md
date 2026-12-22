# Which crossings survive forgetting the order of two ports?

[Whole board](Board.md) · [Finite derivation](Derivation.md) · [Checker](ports.py) · [Results](ports.txt)

This is a proposed comparison of two existing mathematical descriptions. The first step is a polynomial identity in the original brackets. The second is a finite interpretation, on two labelled copies of a projective line. It specifies exactly where forgetting those labels fails. It does not identify the finite line with the entire boundary Γ.

## From the original excitation to a matrix

In [ExteriorField](/Users/will/Developer/obelisk-v7/core/Obelisk/ExteriorField.lean) write [p,w] for the determinant. Define the operator

    P(p,k)w = p [k,w].

Then [P(p,k)w,w] = [p,w][k,w]. This is precisely the original form. Over a field, for nonzero p,k, the matrix has image p and kernel k as directions. Reversing the ports gives −adj(P). This follows by expanding the two entries. The two operators have the same quadratic reading. **One can retain which end is which without changing a single original form value.**

Now identify four coordinates with a matrix by

    X = ⎛ a₁    a₂ ⎞
        ⎝−b₂    b₁ ⎠        det X = a₁b₁ + a₂b₂.

This is an explicit choice of coordinates for the exact [CodePair](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Forms/CodePair.lean) form. Write β for the polar form of det. On two rank-one matrices

    β(P(p,k), P(s,t)) = [p,s][k,t].

Over the binary field two such labels therefore compare silently exactly when they share a port **in the same role**. This is a restriction. The original [SharedPorts](/Users/will/Developer/obelisk-v7/core/Obelisk/SharedPorts.lean) also allows either role to match the other. Its resultant is the product of the two comparison values obtained by keeping and reversing one pair, since the two bracket reversals cancel. Explicitly

    β(P(p,k),P(s,t)) β(P(p,k),P(t,s))
       = [p,s][k,t][p,t][k,s] = F(p)F(k),    F(w)=[s,w][t,w].

**This identity holds before reducing anything modulo two.** It reconstructs the official shared, linked and unlinked test from two pairings on the very form used for the spin calculation. Over an ordered field opposite nonzero signs mean linked. Dropping the signs loses the distinction between two disjoint arrangements. On the named pairs is/is not and both/neither, the two answers are −1 and +1 in some order. Their product is −1. The cross is −2 times the interior unit. No primitive metric is used.

There is a second identity with the same operator. Put N(P)=P−adj(P). Then [N(P)w,w]=2[P w,w]. Expanding the four bracket terms gives

    cross(E,F)(w) = [N(P_E)w, N(P_F)w].

Indeed N(P)w=p[k,w]+k[p,w], so the expansion supplies the four summands in the original definition. Thus ordered representatives recover both the resultant and the cross. The latter is independent of the order inside either pair.

## The bosonic square and the six fermionic actions

Over the binary field a nonzero singular matrix is specified by two directions. There are three on each side. In the actual [square order](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/Games/MagicSquare.lean) the result is

| Image ↓ and kernel → | 01 | 10 | 11 |
|---|---|---|---|
| 10 | 1000 | 0100 | 1100 |
| 01 | 0001 | 0010 | 0011 |
| 11 | 1001 | 0110 | 1111 |

The [six bosonic Lagrangian subgroups](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/Games/LagrangianSquare.lean) are obtained by holding one of these ports fixed and adjoining zero. The six invertible matrices give all six bijections U from kernel directions to image directions. Each selects one silent entry per row and column, exactly i=Uk. The other six entries move.

For det U a unit, the q-preserving reflection in [the derivation](Derivation.md) has matrix form

    L_U(X) = X − β(X,U) U/det U = −U adj(X) U /det U.

Multiply the elementary 2×2 identity adj(Y)=tr(Y)I−Y by U with Y=U⁻¹X. The action on a rank-one pair is consequently

    (i,k) ↦ (U k, U⁻¹ i).

This gives the crossing as an operation on ports. The fixed pairs over the binary field are the graph of U. The other entries exchange in pairs. Over ℤ/4 restrict to primitive singular matrices, those with at least one odd entry and determinant zero. They factor through a free line by elimination at a unit entry. The same formula holds on the six primitive projective directions, with 72 matrices over 36 ordered pairs. The [checker](ports.py) tests all 96 × 72 exchanges. The pairs are projective readings and suppress the unit multiplying the matrix.

## The obstruction to using only the unordered form

Identify the two copies of the line in a common frame. For this turn to descend to unordered pairs we need

    {Uk, U⁻¹i} = {Ui, U⁻¹k}     for all i,k.

If U² acts trivially the assertion is immediate. Conversely choose k=U⁻¹i. The left side is {i,k}. If k≠i, Ui cannot equal i, so it must equal k. If k=i the direction is fixed. This proves necessity. Exactly four of six binary bijections and twenty of forty-eight projective bijections modulo four pass.

**Smallest useful collision in this square.** Labels 1000 and 0010 have reversed ends. Both read the same is / is not form over the binary field. Turn 0111 sends 1000 to 1111, with ends (11,11), and fixes 0010, with ends (01,10). Even the unordered outputs differ. The test “have the two ends coincided?” reads the lost distinction. The same construction separates the two orders of any distinct binary pair by choosing an appropriate three-cycle.

One extra role bit on distinct pairs suffices to restore the entire ordered action, and the collision shows its necessity for this program menu. An equivalent implementation can keep the two port types in the wiring itself. No persistent mark is needed when the ports coincide. A restricted menu of involutions descends without it. This is a specific instance of [v8 reuse](/Users/will/Developer/obelisk-v8/SPEC.md#L55). It does not imply that the original excitation has an intrinsic arrow, or that its sign is the C76 twist.

## A second detector made entirely of port images

A primitive direction modulo four reduces to one of three binary directions, with two lifts per direction. Fix a binary U. Its sixteen lifts give eight projective actions since ±U act identically and an invertible map fixing the coordinate lines and their sum is scalar. The eight actions exhaust the eight choices of swaps within the three two-element fibres over the prescribed permutation. In a common frame let ε₆ and ε₃ be permutation parities, zero for even. Then

    det U = (−1)^(ε₆ + ε₃)    modulo four.

One proof checks generators. Swapping the coordinates is even on the six and odd on the three. Negating one coordinate is odd on the six and trivial on the three. Adding the second to the first is a four-cycle with two fixed points on the six and a transposition on the three. These generate by elimination at a unit entry. Both sides multiply. The [enumeration](ports.txt) also checks all 96 matrices.

With the binary action known, observing one image from each fibre determines this sign. Two single-direction queries, even adaptively, always leave an untouched fibre whose swap reverses it. The unresolved sign is a three-way interaction in this observation language. One matched vector pair in [the richer module reading](Derivation.md#2--coherent-crossings-on-the-actual-module) suffices instead. A price for witnessing depends on what a single port can actually report.

At binary resolution both=(1,1) and neither=(1,−1) coincide and −2 times the interior unit vanishes. Modulo four the directions separate but +2 and −2 still agree. Neither reduction carries the ordered field's positivity test. The bracket identities, the finite actions and the ordered interpretation have different domains. Preserving them all would require more structure than the binary square.

## Which remaining port can actually teach the receiver something?

The two-role square gives a second way to calculate permissible continuations. Take the nine positions as edges between three image ports and three kernel ports. For each candidate w place a 1 on edge r when B(w,r)=1. The three labels in every row or column sum to zero. Each vertex therefore sees even parity. Conversely the upper left four entries determine the board and their labels are a basis, so all sixteen even boards occur.

A demand fixes an edge to 1. Remove the demanded edges and call the remaining graph H, retaining isolated vertices. Each vertex originally had degree three. Therefore the **zero edges** of a completion must lie in H and give each of the six vertices odd degree. Conversely any such selection gives a completion.

**Existence is equivalent to every component of H having even size.** Necessity follows by counting the ends of the zero edges. For sufficiency choose a spanning tree in each component. Assign arbitrary bits to all edges outside the trees. Resolve the tree from its leaves, setting the parent edge to make that leaf odd. At the root the even total number of required odd degrees makes the last equation automatic. There are exactly 2^(|E(H)|−6+number of components) completions when feasible.

It follows that the effect of a further demand is determined entirely by the present wiring.

| Remaining edge | Result of demanding it |
|---|---|
| On a cycle | Exactly half of the candidates remain. Toggling the cycle exchanges the two answers. |
| Bridge separating two even pieces | Every candidate already meets it. |
| Bridge separating two odd pieces | None can meet it. |

This gives an endogenous family of informative questions. **Whenever more than one candidate survives, some edge lies on a cycle.** Every such edge asks a balanced binary question by counting, without a probability model. With an actual unknown candidate, a two-outcome detector and both updates allowed, four successive choices of a remaining cycle edge suffice to identify one of sixteen. For a zero reply remove that edge as a variable and update the required parities at its ends. The same cycle dimension argument applies to these affine constraints. In the original demand-only machine a failed demand instead stays failed. Selecting a particular edge, having a detector for it, and continuing after either answer are further permissions.

At the empty square the port symmetries permute the nine edges transitively. No deterministic invariant selector can name just one. Structure supplies the entire family before it supplies a choice. This is a finite example of how a live wire could determine **what is worth asking** while leaving the occasion of the encounter open.

[Exhaustive check](access.py) · [Output](access.txt). Among 512 demand sets, 256 are feasible. Across their 1,413 unused single-edge requests, 675 halve, 216 leave the state unchanged and 522 fail. The 15 minimal obstructions are the six three-edge stars and nine five-edge cuts separating two connected triples. The first are local parity failures. The second can pass every four-demand subtest. This applies the graph-cut idea in [Five](../Five-01a289a3/Derivations/Cuts.md) to a different, fixed graph and a different observable.

[Direct integer checks](bracket.py) · [Output](bracket.txt). The two bracket identities above also agree on 4,096 ordered quadruples and 32,768 evaluations of the cross. The expansions establish the general identities.
