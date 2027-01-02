# 24.1 · Reversal cannot stay hidden at four selected stations

**Theorem.** Consider any normalized four-dimensional real controller on charge zero of the [six installed lists](../17/Construction.md). At least one of grades **6, 26, 65, 194** has no nonzero bilinear form invariant under all its linked triangle returns. This holds for each of the [53 station sets](patches.json) and their images under the installed letter symmetries. A form at one station is allowed to be completely independent of any proposed at another. No tensor structure is assumed.

Use positive absolute-determinant normalization on every edge. It respects inverses, words, and every negative square. A station is a nonzero charge-zero grade. Its menu here consists of triangles participating in at least one link **there**. Call a station good when there is such a nonzero form and bad otherwise. Both properties are invariant under choice of frame and triangle orientation.

## 1 · Force local comparisons and glue forms

Use [the original algorithm §4.1, the 32 words and F12/F14](../19/Sources.md). Ground a comparison in the eight ports. Otherness of two columns of an installed list gives an actor by XOR. A hit at $t$ admits the turn to $t+x$. Its charge change is $Q(x)+B(t,x)=1+1=0$. Compare the two legal orders of a commissioned simultaneous hit. The grade endpoint forgets the order. The supplied negative-square task preserves a difference of sign after any common invertible continuation on a nonzero input. This uses 1,195 commissioned pairs, without adding the 110 silent orthogonal pairs. At a link the nine exchanges are actual squares, so the two maps anticommute. Reuse here means that the same step must implement all its comparisons.

At an ordinary edge use the [carried family](../18/Local.md) of triangles. Rebasing around a triangle transports its map or inverse. Sliding across an external hit transports its negative by three squares. The following extension of the local argument is important for unbounded actions.

**The carried tuple is absolutely irreducible.** On any common nonzero invariant subspace of its complexification, the maps are still invertible. An anticommuting pair forces even dimension. If the subspace were proper it would have dimension two. Each nonisolated map would be traceless since it is conjugate to its negative. Its line for the nondegenerate trace pairing on traceless two-by-two matrices is nonisotropic, since its determinant is nonzero. Linked maps give perpendicular lines. This is impossible by [the common perpendicular recursion](../18/arena.py) on the carried graph. That recursion works over the complex numbers because independent lines have a one-dimensional common perpendicular, even when that perpendicular would itself be forbidden. Isolates can be assigned any nonisotropic line. [The patch verifier](fold.py) rechecks the recursion on every edge used to identify two station forms.

It follows that any nonzero invariant form is nonsingular by its radical and unique up to scale by the scalar commutant. Transposition preserves the space so it is symmetric or alternating. On an edge joining two good stations, transport of one form is invariant for the same carried maps as the other, since signs and inverses preserve invariance. Hence **their lines agree after transport**. This allows a possible sign holonomy. Discarding it would leave a hole in the argument.

## 2 · From four stars to the whole graph

At each proposed good station start a separate copy of the station and every active neighbor. Carry the form line along each radial edge. Include the chord of each linked triangle there. The triangle fixes the form, so the chord carries the assigned line too. Now apply these rules.

1. On ordinary edges between centers identify the corresponding lines at both ends by §1.
2. Whenever two copies of the same assigned line at the same grade follow the same edge, identify their destinations. This also works in reverse. **Matching grade numbers alone never merges copies.**
3. If a three-edge path among the copies runs around three sides of an actual commissioned square, insert the fourth edge between its endpoints. The negative identity fixes every form.

All three rules preserve the assertion of transport for each recorded edge. Multiple copies over one grade may remain. Select one copy at each retained grade, retaining all the original first star, and take only consistent edges. Unused copies are forgotten. Close under rule 3 again. When needed take an active edge to a grade not incident to any selected edge, installing the line there by transport. Such a forest step assigns a new vertex and never compares two unproved choices.

For the displayed four stations the successive stable copy counts and edge counts in the first stage are $(86,786),(86,1085),(86,1129)$. Selection keeps 1,098 edges, 51 forest steps introduce new grades, and 1,364 further square completions reach **all 2,513 active edges**. The [machine-readable replay](fold.json) records the same data for every template. The degree threshold 18 in selection is a construction choice. Only the asserted coverage and consistency matter. The proof is conditional and does not reconstruct unknown physical forms by sampling.

Scale the form at each grade to determinant modulus one. Transport now has multiplier $\pm1$ since the step determinants have modulus one. The sign bit $\delta$ is flat on every square. It vanishes on the linked triangle loops at the first station because its selected line there is the original one and those loops fixed its form exactly.

## 3 · The sign missed by triangles

By [binary elimination](duality.py), modulo vertex signs there are 62 independent flat bits, all represented by assigning a bit to each actor. The first station reads have rank 61 as checked in each patch. The assignment $D$ equal to one on mixed actors and zero on pure actors has nonzero class but vanishes on every triangle. Thus $\delta$ is zero or $D$ up to gauge. Independently, the sums of three periods on all 1,300 linked triples have rank 61 too. Consequently a flat bit summing to zero on all those triples vanishes on every triangle. These are binary facts about the actual graph.

If $\delta=0$ in cohomology, sign choices at vertices make the forms invariant. [22.2](../22/Complex.md) and [23.1](../23/Symplectic.md) exclude both types. We next rule out $D$. Gauge to its mixed-actor representative.

### Alternating form

The [symplectic proof](../23/Symplectic.md) still applies with the following precise changes.

* Every pure edge is symplectic. The full product analysis, the [orientation fan](../23/Fans.md) and the selection of the candidate line therefore hold unchanged.
* In the mixed transport argument, conjugation and subtraction of a scalar require only invertibility. In §3 case 2b with a negative core square and residual phase square $-1$, the quaternion pair still forces an isometry by determinant modulus. An isometry preserving the alternating form up to sign carries the associated complex structure up to sign. This is exactly what is needed there.
* On the partial graph, conjugation of the candidate operator to its positive or negative is meaningful also for antisymplectic edges. The exterior propagation and flat period equations still hold. Every triangle in the concluding cuts has even mixed count, so its actual return is symplectic. The impossible zero-period pair in §1 is therefore still in the asserted determinant-one plane group or indefinite unitary group. The signature-reversing odd operator used for the latter comes from the pure product.

This excludes alternating transport even with this multiplier.

### Symmetric form

Since a negative multiplier occurs on a loop, equal positive and negative inertia is necessary. Identify the split four-space with real two-by-two matrices with quadratic form determinant. A linear map preserving that form up to sign acts as $X\mapsto A X B^{-1}$ or this action composed with the adjugate. Indeed the maximal singular planes have fixed left or right factor and are preserved or swapped. In the preserving case images of the matrix units have the form $c_{ij}u_i v_j^T$. The rank-one all-ones matrix forces the coefficient array to have rank one. Absorb its factors. The adjugate exchanges the rulings. It is an involution and conjugates the preserving action to the one interchanging $A,B$ up to a scalar. The determinant signs of the two factors are well-defined despite scalar ambiguity. Their sum is $\delta$. The swap bit $o$ is the sign of the four-dimensional determinant, since adjugation has determinant $-1$ and unswapped actions have positive determinant.

For any three pairwise anticommuting real invertible maps their product commutes with each. Each generalized negative real eigenspace of the product has even dimension, since two invertible anticommuting maps restrict to it. Nonreal roots occur in conjugate pairs, hence the product has positive determinant. Thus $o$ sums to zero on the linked triples. By §3 it too is zero or $D$. Gauges for $o,\delta$ can be taken independently by a swap of multiplier positive and an unswapped map of multiplier negative.

If $o=D$, the pair of determinant bits and the swap describe a homomorphism to $(\mathbb F_2^2)\rtimes C_2$ with the swap action. The subgroup where swap equals bit sum is cyclic of order four. Every element with odd sum squares to the nonzero diagonal bit pair. This would give a flat lift of $D$ modulo four since the square return $-I$ has both bits zero. Such a lift is impossible. On each increasing edge write the proposed lift as $D_e+2z_e$. Around a face the sum of the four $z_e$ must be half the signed integer sum of $D_e$ modulo two. On faces **3, 23, 33, 1012, 1022, 2322** in [the original enumeration](../17/panels.py), all twelve edges occur twice and the six right sides sum to three. [Exact certificate](duality.log).

If $o=0$, the first determinant sign is itself a flat character $e$, and on triangles the two signs agree. For a linked pair exactly one factor anticommutes and the other commutes. Indeed their matrix commutators must be scalar, hence signs by determinant in dimension two, with opposite signs. Two positive-determinant real two-by-two matrices cannot anticommute. After rescaling, one would be a complex structure and the other invertible antilinear on a complex line. Thus no linked pair has both $e=0$.

A linked triple cannot have all $e=1$. Then all six blocks are nonscalar. Color each link by the anticommuting factor. If both colors occur, one factor has two commuting pairs and one anticommuting pair. Commutation is transitive on nonscalar two-by-two matrices by the [pentagon centralizer argument](../23/Reuse.md). If just one color occurs, three negative-determinant matrices pairwise anticommute. The first two are traceless and after rescaling square to identity. They generate the full matrix algebra, and a third anticommuting map must be proportional to their product, of positive determinant. Both alternatives fail.

Each linked triple therefore has exactly two ones. The triple rank forces $e=0$ on all linked triangles, contradicting the pair condition. This exhausts the sign cases and proves the theorem.
