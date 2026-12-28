# The 18-edge matching costs 72 ANDs

[Figure](directed.svg) · [Lean identities](Directed.lean) · [Lean log](directed.log) · [Executable tests](verify.py) · [Core and .obl receipts](receipts.json)

## Contract

Work in the Boolean ring over F₂, so addition is XOR and bits satisfy u²=u. All 108 input bits are independent. Constants, XOR, fan-out and arbitrary reuse are free. Charge binary ANDs. With edges i ↔ i+18 for 0 ≤ i < 18 the sole output is

    F = Σᵢ₌₀³⁵ xᵢyᵢ + H,     H = Σ_{ij in the matching} xᵢxⱼ wᵢwⱼ.

Each edge contributes xᵢyᵢ + xⱼ(yⱼ + wⱼ(xᵢwᵢ)), costing four ANDs. See [the DAG](dag.json). Below is a written lower bound allowing arbitrary mixing.

## 1. Preserve the affine dependence on x

At the first product involving y, solve one operand to zero for one y coordinate. Its offset is already available and its y coefficients are constants. Substitute through all later wires, remove the product, and retain the offset. Continue. Each substitution embeds the remaining y by an affine map of full column rank, with linear part independent of the other inputs. Thus every remaining y coefficient of the target is a nonconstant linear form of x, forcing a y-dependent product until all 36 coordinates have gone. The surviving bank expresses H with affine weights in x at readout by adding back the 36 pairing terms with the substituted offsets. This is the [compensating-reading reduction](../pnp-factored-exact/README.md).

Suppose at most 71 products suffice. The remaining budget is at most 35. Do **not** grant arbitrary nonlinear state functions as raw readings. They must be paid for. The final weights in x are allowed only at readout.

## 2. Expose the exceptional gates

Here is the [earlier sweep](../pnp-shared-selectors/README.md) specialized to a matching. At each stage the remaining controls are z in a binary vector space D, initially the 36 w coordinates. The original w is a translate of a constant linear embedding of D. Offsets are computed from x, previously retained parameters and retained bank wires. There is no common nonzero period of H in z across all parameter and x values. Initially any shift changing an endpoint is visible on that edge alone. If all products are gone, slopes on D are affine in x, hence zero since H vanishes at zero and all singleton states. Thus the sweep must reach dimension zero.

Read products in circuit order. Retain a product with both operands independent of z for the later joint circuit. When the two operand forms in z span one dimension, use an actual nonconstant operand as a new external ordinary bit and remove one dimension. Keep both rows during the sweep, so no common period is introduced. At the end fix that bit to a constant, making the product affine. If the forms are independent, try fixing either operand or their XOR to 0 or 1. Each restriction makes the product affine and removes a dimension. Use any such slice retaining absence of periods.

When all six fail, let s,t be the actual operand values. For each ν=s,t,s+t and b=0,1 take a nonzero period v of the slice ν=b. H is quadratic in z. Consequently ΔᵥH=(ν+b)Pᵥ(x) identically, because the first difference is affine in z and vanishes on that slice for every assignment to the parameters. Pᵥ is nonzero by absence of a common period. Its coefficients are the polar contractions of the edge products, so it is a sum of edge monomials. On a supported edge ij, the control forms fᵢ,fⱼ are independent with fᵢ(v)fⱼ+fⱼ(v)fᵢ equal to the linear part of ν.

Two witnesses of the same ν cannot share an edge. On that edge their contractions would be identical, so their endpoint shifts would agree by independence. Activating only that edge contradicts the opposite slice constants. Reciprocity of the second difference now forces every witness into the common kernel of the two forms. Indeed for u of another group ρ we have ν_linear(u)Pᵥ=ρ_linear(v)Pᵤ. The two different Pᵥ for ν rule out ν_linear(u)=1. All other witnesses vanish on both endpoints of a supporting edge: the two-bit determinant against the supporting witness is zero, and equality of the two nonzero vectors would give the same contraction form.

Choose one supporting edge per witness. At each such edge choose an endpoint with witness bit one. Use its actual value kᵢ together with s,t as new parameters. The six kᵢ are independent in the common kernel since the six witnesses give the identity matrix on these coordinates. Remove eight dimensions. The paid product is st. For the remaining program grant it as a selector-only reading. Both endpoints of each supporting edge now have zero remaining linear form, since their span contains the corresponding selector form. No supporting edge can serve a later event. This applies to every edge in the supports, not just the six chosen. Hence h ≤ 3 events occur.

The two endpoint values on each chosen edge are fixed once the new parameters are chosen, up to offsets that may depend on x and earlier retained parameters. To make the following test explicit, if the witness endpoint shift is (1,δ), the first difference of that edge product is wⱼ + δ kᵢ + δ. Whenever x activates just a subset of chosen edges, the witness identity gives wⱼ + δ kᵢ + δ = ν+b for each activated witness. All other activated edges have zero witness effect: earlier ones are fixed, current ones have independent witness coordinates, and later ones retain independent forms after restricting to the residual space, which forces this witness to vanish on them. Thus wᵢ wⱼ = kᵢ(ν+b) on the selected state by idempotence. On such states H is the sum of the selected leaf bits times their activation bits.

After the sweep, fix ordinary bits. All ordinary substitutions were XOR substitutions using available offsets, and every actual ordinary product is now affine. The exception products use only selector bits. Keep every retained nonlinear wire, including state-only products. Therefore the raw terminal readings are affine in x and the 6h leaf bits plus functions of the 2h selectors p. This sharper affine restriction is essential below. The residual gate count is at most 35−(36−8h)−h = 7h−1.

## 3. A common tree and directed agreement

At a product with a nonzero remaining leaf form in an operand, branch on its actual value and solve for one leaf. The product becomes zero or the other operand. Otherwise mark the gate and keep its output. Choose pivots by the constant linear coefficients only. On each prefix the remaining leaf subspace has a common linear embedding for every selector and state, with possibly different offsets. All 6h leaf dimensions must be pivoted on every path. Otherwise a surviving direction changes the target on a single-edge test for an on setting but not an off setting. Its output slope after substitution would be independent of the setting. Hence at most h−1 marked gates remain on every path. For h=0 the budget already contradicts nonnegative cost.

A selector setting activates one member of each complementary pair of leaves s,1+s,t,1+t,s+t,1+s+t. For ordered p,q differing in j events, there are 2j edges on at p and off at q. Call this set E(p,q). A path passes p→q if its terminal outputs agree at every state activating exactly the endpoints of any subset of E(p,q) and no other vertices. The reverse test uses disjoint vertices.

Project remaining leaf directions onto E(p,q). The rank starts at 2j and drops by zero or one per pivot. At a drop some linear combination on the projection is nonzero on the parent directions but zero on the child kernel. Use the corresponding subset of matching edges. At p this test is precisely that leaf combination, so the children fix it to opposite bits. At q the output on the test is zero. At most one child can still pass this direction of comparison. Induction bounds the passing fraction by 2^(−2j), even if different nodes choose different tests or pivots. Summed over ordered pairs the mean directed count is at most 4^h(1+3/4)^h=7^h.

On each completed path the marked gates are an ordinary straight-line program with raw inputs affine in x plus selector-only terms. Its output is the sum of an affine-in-x weighted combination of the marked gates, a selector-independent function of x, and selector-dependent terms affine in x. Fixing both selector bits at each gate gives at most 4^(h−1) cells. Within a cell the output difference is affine in x and vanishes on zero and all singletons, so is zero. By Cauchy–Schwarz this forces at least 16^h/4^(h−1) directed agreements per path, exceeding 7^h for h=1,2.

## 4. The last two marked gates

For h=3 pad by zero gates to two marked gates. Write G for the first. Fix its two operand selector bits. Its value is then a common function G(x). The second is

    J = (A(x)+uG(x)+r(p)) (B(x)+vG(x)+s(p)),

where A,B are affine, u,v are constant bits, and r,s are selector-only bits. This normal form follows by literal XOR substitution, including reuse of G in both inputs. The weight W(x) of J is common and affine.

Use two nested partitions. The fine label records four bits, the first two and r,s. The coarse label records only the first two and u s + v r. Coincident coarse labels imply that the G term in the difference of J cancels. The product AB and any selector-independent terms cancel too. Thus

    output(p) + output(q) = affine(x) + W(x) L(x)

for affine L. Fine equality forces the output difference to vanish everywhere.

For a coarse pair the difference has degree at most two. Its constant and linear terms vanish, since H vanishes at zero and the singleton states. Its quadratic coefficients vanish on every nonedge by the two-endpoint evaluation. A product W L has coefficient Wᵢ Lⱼ + Wⱼ Lᵢ on ij. It cannot support two disjoint matching edges: two independent endpoint pairs in a two-dimensional binary space would force a nonzero cross determinant on a nonedge. Therefore the coarse difference is zero or one matching monomial. The monomial cannot be activated by both E(p,q) and E(q,p). At least one direction passes.

Let C and F count ordered pairs in the same coarse and fine cells, diagonal included. By squaring the cell sizes C≥64²/8=512 and F≥64²/16=256. Fine pairs pass both ways. Among the remaining C−F ordered pairs, at least half pass. Thus every path has at least (C+F)/2 ≥ 384 directed agreements. Their mean is at most 343. Contradiction.

This proves the lower bound of 72 in the stated model. It excludes the old partition example as a realization of this circuit, without asserting that arbitrary partitions violate the older pair bounds.

## 5. Extension and limits

The same last-gate argument applies to the [bipartite sweep and cross-edge tests](../pnp-shared-selectors/README.md) whenever G has no four-cycle. A surviving product of two affine forms has quadratic support given by all pairs of distinct nonzero two-bit column types. Three types give a triangle. Two types give a complete bipartite graph. With no four-cycle it is a star, so two vertex-disjoint tests cannot both see a monomial. For such G, matching number at most 23 gives h≤3, hence exact m+n. This includes matchings of up to 23 edges. With four marked gates or even three, earlier nonlinear wires may require several separate cancellations. The general m+n claim remains open.

Run bash check.sh and python3 -B verify.py. The Lean file checks cancellation, the cross determinant implication and numerical contradiction. The full sweep and counting proof above are written arguments. The 108-bit upper DAG is normalized exactly over the Boolean ring. The .obl and Core tests replay 256 inputs of that DAG, all 512 local cancellation settings and 256 endpoint column assignments. The Python checker also enumerates the 4,096 ordered pairs. No part establishes an asymptotic separation.
