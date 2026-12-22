# Does a complete comparison profile determine an object?

Within the comparison calculus, the profile determines every testable difference. It does not settle whether two otherwise identical objects have separate identities, or which questions are represented by original objects. The distinction between those issues is essential to the proposed derivation of a third.

## What identity gives

For a symmetric Boolean relation $D$, write $p_x(t)=D(x,t)$. Then

$$
 p_x=p_y\quad\Longleftrightarrow\quad
 B(x,u)=B(y,u)\text{ for every recursively constructed question }u.
$$

The forward direction follows by induction because the answer at a composite question is disagreement of the two constituent answers. Testing the primitive questions proves the reverse. Symmetry lets us replace equal profiles on either side. Thus every comparison expression and every test built from its answers is insensitive to swapping indistinguishable objects. [Formal proof](Identity.lean) · [Recursive definitions](../recursive-otherness/Terms.lean)

If $D$ is ordinary inequality, the probe $x$ distinguishes $x$ from every $y\ne x$. For a general relation there may be twins. For example, replace each $x$ by $(x,0)$ and $(x,1)$ and ignore the second coordinate in every comparison. All tests in this calculus still ignore it. Counting original tokens or directly testing their literal identity would add information.

Identifying twins is canonical. Keep the distinct rows as the reduced objects and let their comparison be the original answer on any representatives. Symmetry and row equality make it independent of the representatives. If two rows differ, one of the original probes, hence its row, separates them. Every surjective reduction preserving all answers and separating its points identifies exactly these twins. It follows that the reduced system is unique up to an isomorphism preserving the original assignments.

## The proposed inference fails even with no twins

An injective map $x\mapsto p_x$ gives **at most one** object per profile. It does not give **at least one** object per derived profile.

On just the pair $a,b$ with ordinary inequality, the two rows are 01 and 10. They identify the originals perfectly. Their disagreement is 11. The only two original rows are still 01 and 10. On a three-element carrier with ordinary inequality, by contrast, the third row realizes that same open comparison on the whole carrier. [Exact two-, three- and four-object proof](../recursive-otherness/Internal.lean)

## Inverse theorem

Let $W$ be an algebra of profiles with a separating symmetric pairing $B$, zero diagonal and a composition $+$ satisfying

$$
B(x+y,t)=B(x,t)\oplus B(y,t).
$$

Suppose we know this completed algebra, including every comparison and composition, but have lost the designation of the original objects. The possible original systems with distinct profiles are exactly the generating subsets $S\subseteq W$, with their inherited comparisons, up to relabeling.

Indeed evaluate a term by sending each original to its designated element and each comparison to $+$. Every pairing agrees with the original recursive pairing by induction. When $S$ generates $W$, agreement on all primitive probes implies agreement on all terms, hence on all of $W$. Separation gives equality in $W$. Conversely a presentation by original objects reaches all of $W$ only if they generate. Therefore every generating subset works and the unmarked completed algebra does not specify which was used. [Lean proof, Algebra.presentation and separated_iff](Identity.lean)

## Five objects with a common set of sixteen profiles

Take four independent generators $A,B,C,D$ with positive edges $AB,BC,CD$. Use the symmetric pairing extended to sums by disagreement. The four rows on the original probes are $0100,1010,0101,0010$. They are linearly independent over the two-element field, so their sums give all sixteen four-bit profiles. The four probes already distinguish every one of those profiles. No hidden duplicates are needed.

Keep these four objects fixed. Choose a fifth object $E$ from the eleven nonzero profiles still available. The restriction to a nonzero choice keeps all five objects connected.

| Fifth object | Responses at A, B, C, D | Original graph |
|---|---|---|
| $B+D$ | 1000 | Path E–A–B–C–D |
| $A+B+C+D$ | 1001 | Five-cycle E–A–B–C–D–E |
| $A+B$ | 1110 | Triangles EAB and EBC |

In every case all original objects are distinct even using just the fixed probes. The same sixteen-element algebra, with the same pairing and composition, is generated because the four shared objects already generate it. The five-object comparison tables differ. Keeping the table, or simply marking which profiles are primitive, would distinguish them.

The finite checker exhausts all eleven choices. It reconstructs every pairing on all 32 formal subset sums of the five objects and checks agreement with the common sixteen-element algebra. Two choices are bipartite, one is a five-cycle and eight have a triangle. An edge here is a positive comparison in a symmetric irreflexive relation. It need not coincide with inequality of profiles.

[Finite checker](check.py) · [All eleven choices](examples.log) · [Lean verification](check.log)

Run `bash check.sh` in this directory with the sibling Obelisk v6 toolchain or pass an absolute checkout path. Run `python3 -B check.py` to replay the finite examples. The Lean proof concerns the general presentation theorem. The finite graphs are independently checked by enumeration.
