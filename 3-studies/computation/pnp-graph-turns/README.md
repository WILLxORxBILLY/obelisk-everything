# Graph-controlled turns and the cost of a failed elimination

[Diagram](graph.svg) · [Lean lemmas](Charge.lean) · [Kernel log](charge.log) · [Circuit replay](verify.py) · [Six-edge obstruction](obstruction.py)

## Result

Let G be a simple undirected graph on m vertices, n of them nonisolated. Use independent bits x,y,w of length m. The cost counts two-input ANDs with free affine operations and unrestricted sharing. Consider one bit

    F = x·y + H,       H = Σ_{ij in E} xᵢ xⱼ wᵢ wⱼ.

For every graph, MC(F) ≥ m + n − floor(n/8). For bipartite graphs, MC(F) ≤ m+n. Equality with m+n holds for every bipartite graph with matching number at most five and every bipartite graph with nested neighborhoods on one side, regardless of size. Either condition suffices. The proofs below are written arguments. Only the separately identified lemmas are formalized.

**Upper bound.** In a bipartition L,R, compute xᵢwᵢ at each active left vertex. At each active right vertex j, multiply the XOR of its neighbors' results by wⱼ and add to yⱼ. Finish with the ordinary pairing. This is m+n gates. The shears selected by the edge labels wᵢwⱼ commute on the original paired state. For arbitrary graphs a simple upper bound is m+n+|E| by computing every edge on the active products.

**Reduction.** Apply the [compensating-reading identity](../pnp-factored-exact/README.md) with coefficients x. Strip off m gates. What remains must realize H in a bank with final weights affine in x. That is, H must be a sum of available readings multiplied by affine functions of x. Internally only XOR, constants and paid products are allowed. Grant all x-only functions for free internally. Discard isolated controls by fixing them. We prove a lower bound in this stronger model.

## The invariant

At any step write the original control as w = a(x,t) + z for z in a linear subspace D and arbitrary offset a. The external parameter t indexes rows, initially a singleton. Allow all functions of x,t for free, but keep final weights affine in x alone. The raw control readings are linear forms on D. Define Δᵥ by translation and XOR. A period is a fixed v in D with ΔᵥH zero for every x,t,z in this domain.

Maintain no nonzero period. This holds initially by activating just the endpoints of an edge incident to a changed vertex and varying their controls. With no paid gates, every control slope must be affine in x. But H vanishes at zero and all singleton x, even after offsets, so every such slope must vanish. Thus a program with no remaining gates requires d = dim D = 0.

The second difference B(p,q) is independent of offsets and rows. With fᵢ the coordinate forms restricted to D,

    B(p,q) = Σ_{ij in E} xᵢ xⱼ [ fᵢ(p) fⱼ(q) + fⱼ(p) fᵢ(q) ].

Let R be its radical, the directions with B(v,·)=0. Write r = d − dim R. Restriction can only decrease r since the old radical intersected with the smaller space stays radical. Initially r=n, by independent edge monomials. A radical direction may still have nonzero first difference.

## Analyze the first remaining product

Ignore gates depending only on x,t. Each operand at the first other gate has a constant linear control form plus an arbitrary function of x,t.

* If the operand forms span one dimension, move the value of that form to a new external bit. This removes the gate for free in the enlarged model. Keep both rows, so a period in the remaining kernel would have been a period already. We charge one gate and decrease d by one.
* If the forms λ,μ are independent, try setting either operand or their XOR equal to 0 or 1. Each of the six choices makes the product affine in the old operands, by Boolean idempotence. Solving for one coordinate translates the kernel by a function of x,t only. If any choice preserves absence of nonzero periods, use it. Again d decreases by one.
* If all six fail, move both independent forms to external bits, retaining every row. This removes the gate and decreases d by two without creating a period. We now show that this step decreases r by at least eight.

## Six failed choices force six independent surviving directions

For each ν in {λ,μ,λ+μ} and each bit b a failed choice gives a nonzero direction v in ker ν which becomes a period on the slice ν(z)=aν(x,t)+b. The same offset aν is used for both values of b. Since ΔᵥH is affine in z, vanishing throughout this slice forces

    B(v,z) = ν(z) Pᵥ(x),       ΔᵥH = (ν(z)+aν(x,t)+b) Pᵥ(x).

The polynomial Pᵥ is nonzero, otherwise v was already a period. Every P is a sum of independent edge monomials. The two P's for a fixed ν are distinct. If equal, the two shifts have the same polar form and could differ by a radical direction. In that case the equality of P alone would not rule out opposite offsets. The following detail is essential.

Choose an edge ij in the common P and set x to its two endpoints. The coordinate forms fᵢ,fⱼ are independent because the coefficient of this edge in B(v,·) is nonzero. The two witness directions have identical endpoint values, since their contractions fᵢ(v)fⱼ + fⱼ(v)fᵢ agree. At this x only this edge contributes to H. Hence the two first differences must agree, contradicting the opposite slice constants. This proves distinctness.

For a witness u from another group ρ, reciprocity gives

    ν(u) Pᵥ = ρ(v) Pᵤ.

If ν(u)=1, the two different P's of group ν must both equal Pᵤ. Thus every witness lies in the common kernel K of λ and μ. The two independent P's in each group have combined support Eν. On any edge in Eν all witnesses of the other groups vanish at both endpoints. Indeed a witness with nonzero contraction there has a nonzero two-bit endpoint vector. Every other group's vector must have zero determinant against it by reciprocity, so is zero or equal to it. Equality would give identical nonzero contraction forms from distinct groups, impossible.

The supports are even vertex-disjoint. If an endpoint is shared by two groups it vanishes on all their witnesses. The edge contraction forces its coordinate form to equal ν in one group and ρ in the other, impossible. Thus the six contractions are independent by disjoint edge supports between groups and independence within each group. Their six witness vectors are independent modulo R. All six lie in the new radical on K. Also R is contained in K by reciprocity with the witnesses. Hence

    r' ≤ (d−2) − (dim R + 6) = r−8.

The dimensions d decrease by one for ordinary charges and two for exceptional charges. At most floor(n/8) exceptional charges fit. This proves the claimed lower bound, including arbitrary mixing and reuse.

## Graph exclusions

Choose one edge per group in Eν, with an endpoint changed by a witness v of that group. Call that endpoint the leaf, and the other its partner. There is no edge from a leaf to either endpoint of another chosen pair. Otherwise contracting at v forces that other endpoint's coordinate form to equal ν since v vanishes there. That endpoint then vanishes on its own witnesses, forcing its coordinate form to equal its own distinct group form instead. In a bipartite graph two leaves must be on the same side. Their neighborhoods are incomparable. Nested neighborhoods on either side exclude this pattern (nestedness on one side implies it on both).

In a bipartite graph each Eν must itself contain two disjoint edges. If not, all its edges form a star with center h. On active edges the center form fₕ is nonzero. If it is different from ν, the contraction identity forces fₕ(v)=1 for every witness and edge on which its contraction is nonzero. For any witness with fₕ(v)=1 its contraction is then nonzero on every star edge by endpoint independence. This would give identical P's. So fₕ=ν. If both P's include the same edge, activating only that edge shows their first differences agree there as above. Otherwise choose one edge for each and activate exactly their three vertices. Bipartiteness precludes an edge between the two leaves. Both witnesses leave the center fixed and change exactly their respective leaf among those vertices. Both first differences therefore equal the same center bit, contradicting the opposite slice constants. Thus the three vertex-disjoint groups supply six disjoint edges. A matching number of at most five excludes the exceptional step.

## A genuine obstruction to this elimination rule

Take six disjoint edges, each with a separate leaf bit kᵢ. Restrict their six partner controls to s, s+1, t, t+1, s+t, s+t+1. The eight remaining controls have no nonzero period. For a proposed first gate st every one of the six constant restrictions loses a leaf. Retaining all four external rows of s,t preserves the six leaf directions. This is a counterexample to the universal availability of a period-preserving one-dimensional restriction for that gate. It does not exhibit a cheaper full circuit or show that this restricted domain arises along an optimal path.

## Reproduction

Run python3 -B verify.py, python3 -B obstruction.py, python3 -B diagram.py and bash check.sh here. The Core checks direct expansion against the upper construction over 45,056 inputs in four graphs. Sixteen .obl batches check every entry of the four-vertex staircase. The obstruction checker exhausts all 256 controls using the six independent edge coefficients. Lean checks the abstract charging recurrence, the Boolean reciprocity step and the two-bit row identities. The graph-to-recurrence argument above is on paper. These are circuit bounds for the stated input model, linear in input length on bipartite graphs.
