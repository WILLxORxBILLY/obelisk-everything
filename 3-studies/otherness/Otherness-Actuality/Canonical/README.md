# What a radical forces

[Recursive information theorem](../RecursiveInfo/README.md) · [Interactive two-bit model](atlas.html) · [Lean](Extension.lean) · [Replay](proof.log) · [Finite checks](checks.py) · [Core receipts](core.json)

## The premise boundary

Work with a finite binary vector space W and alternating bilinear comparison B. Put R = rad B, h = dim R and n = rank B. We grant the original aggregate space W. The anonymous restricted table alone may fail even to determine h, by the two-route example in the recursive theorem. If “otherness” requires separation of *all* aggregates already, h must be zero. Separation of individual presented positions is weaker.

A concrete closed, separated population with a hidden aggregate consists of all two-element subsets of six marks, in their even-subset span with parity of intersection. Distinct edges have distinct profiles since their difference is neither empty nor all six. Positive neighbors sum to another edge. The all-six vector is the sum of a perfect matching, pairs to zero with every edge, and spans the radical (a vector orthogonal to all edges has constant coordinates). Nothing in these rules requires any odd subset. This is a countermodel to compulsory enlargement with h=1 and n=4.

## Recovery and minimum cost

Let g(w) = B(w,−). By Obelisk.recovery_iff_constant_on_fibres the identity target cannot be recovered from g when h>0, because 0 and any nonzero radical element have equal profiles. All further functions of g preserve this collision. By the same theorem an auxiliary reading t succeeds exactly when it separates each coset w+R. Thus at least 2^h values are necessary. For linear t this is equivalent to injectivity on R. A linear projection to R after choosing a splitting attains h bits. These are conditional costs for a specified target.

There is an intrinsic answer to *which tests are missing*. Restrict functionals to R. The kernel is the annihilator of R, precisely im g by inclusion and dimension. Every functional on R extends, so

    W* / im g ≅ R*.

This quotient is canonical. An element specifies a test up to an already available linear comparison. For one radical bit there is exactly one nonzero missing class. For h>1 the general linear group of R acts transitively on nonzero classes and extends to W using any splitting, so there is no preferred individual nonzero class for the bare form.

## Minimal extensions

Grant an isometric inclusion W ⊆ E with E nondegenerate alternating. The map π(e) = B_E(e,−)|R is onto because every functional on R extends to E and the pairing on E is perfect. Its kernel contains W. Thus

    dim E ≥ dim W + h,     equality iff ker π = W.

At equality the exact sequence 0 → W → E → R* → 0 identifies the new quotient without choices. Moreover Wᗮ = R by dimension. Each new independent direction provides an independent missing test. The recovery interpretation is exactly the fibre criterion above.

Existence as mathematics follows by choosing a linear complement U of R in W. Its restricted form is nondegenerate. Take

    E = U ⊕ R ⊕ R*
    Ω((u,r,λ),(v,s,μ)) = B(u,v) + λ(s) + μ(r).

Testing against each summand proves nondegeneracy. Alternation follows in characteristic two. This choice illustrates attainability and is absent from the lower bound.

All minimum extensions are isometric fixing W pointwise. Indeed split off U orthogonally in E. In its orthogonal complement take lifts of the dual basis of R. Add radical vectors to these lifts to kill their mutual pairings, using one triangular half of their alternating pairing matrix. Explicitly for i<j add the original pairing of lifts i,j times radical basis vector i to lift j. This leaves every pairing with R intact. The result has the displayed form. This argument proves uniqueness of the isometry class, with choices only in the proof.

## Why the quotient cannot select its representatives

For r in R, the map e ↦ e + Ω(e,r)r preserves Ω by expansion, is its own inverse, and fixes W pointwise. If π(e) ≠ 0 choose r on which π(e) is one. This symmetry moves e to e+r. Any invariant linear complement containing e would also contain r, a contradiction.

More precisely every isometry fixing W pointwise has the form e ↦ e + Sπ(e). Its difference from identity lies in Wᗮ = R and vanishes on W, giving S : R* → R. Preservation of Ω is equivalent to λ(Sμ) = μ(Sλ). Thus there are 2^(h(h+1)/2) such isometries. A nonzero λ can be sent by S to any prescribed radical vector by prescribing one column of a symmetric matrix in a basis starting with λ. For fixed e with π(e)=λ≠0 the orbit is exactly e+R. Even the complete reading against W leaves this orbit unresolved. By Obelisk.recovery_iff_constant_on_fibres distinguishing the actual representative within this orbit requires and permits h auxiliary bits. The same symmetry argument survives any markings confined to W.

## A stronger question and its exact exceptions

Moving representatives alone does not disprove a functorial extension. Take as morphisms **all linear isometries of the bare alternating spaces**, invertible only. A functorial minimum construction would lift the whole automorphism group coherently, including its multiplication law. For a fixed isometry type this is equivalent to a group section of restriction from the stabilizer of W in Sp(E). A section on a model transports along isometries, or one can use equivalence classes of pairs (frame from the model, model vector) under simultaneous change of frame.

**Such a section exists exactly when h=0, n=0, or (n,h)=(2,1).**

* For h=0 take W. For n=0 take W ⊕ W* with evaluation pairing and the contragredient dual action.
* Suppose h≥2 and n≥2. Choose independent radical vectors r,s and u,v in U with B(u,v)=1. The shears F(w)=w+B(u,w)r and G(w)=w+B(v,w)s commute on W. In the displayed model take x a pure dual vector with x(r)=0, x(s)=1. Every lift fixes the quotient. Pairing the lifted x against the lifted elements of U forces F̃x=x+a and G̃x=x+v+b with a,b in R. Indeed the U correction for a shear with direction u and radical r is x(r)u. Since Fv=v+r and both lifts fix R, the two products on x differ by r. No pair of lifts commutes.
* Let h=1 with generator r and dual lift e perpendicular to U. Write Fᵤ(w)=w+B(u,w)r. A coherent lift must send e to e+u+q(u)r. Multiplication forces q(u+v)=q(u)+q(v)+B(u,v). A lift of A in Sp(U) acting trivially on R sends e to e+c(A)r. Conjugation forces q(Au)=q(u). Any nonzero vector extends to a symplectic basis by choosing a partner and splitting off the plane, hence q is constant on nonzero vectors. For n≥4 independent orthogonal and positive pairs demand opposite constants. For n=2 the function q(0)=0 and q(nonzero)=1 works. The formulas for the shear lifts preserve the pairing on W and against e, respect multiplication and conjugation, and combine with A fixing e. These generate the full group since every automorphism induces A on W/R and its remaining linear shear U→R is represented by a unique u.

In particular the one-bit obstruction already occurs at the active ranks ≥4 in the recursive theorem **when one forgets the generating population**. Preserving a specified population may reduce the symmetry group. For example on even subsets of six marks, all subsets with Ω(x,y)=x·y+parity(x)parity(y) give a minimum extension respecting every permutation of marks. This form is alternating, and pairing against singletons forces any radical vector to be constant with coordinate equal to its parity, hence zero. The marks can be reconstructed as the maximal cliques of size five among edges, since pairwise intersecting edges either share a mark or form a triangle. This construction uses the given edge population. It still cannot force odd subsets to be present in the original population.

## Canonical construction at a larger cost

For every W one can take W ⊕ W* with form B(w,v)+λ(v)+μ(w). Testing against all μ forces w=0, then testing against v forces λ=0. This construction respects all isometries and requires no splitting. It costs dim W extra dimensions, exceeding the minimum by n. No claim is made that this is the smallest functorial overhead.

The distinction is between a mathematical construction and an existence requirement on the original population. If only recovery of comparison profiles is wanted, W/R already has a canonical nondegenerate form. It erases precisely the distinctions the faithful extension was asked to preserve.

## Verification boundary

Run bash verify.sh for Lean 4.36.0 with one job and warnings as errors. The twelve named theorems cover the direct recovery criterion, cost, blindness, dimension argument given a surjective pairing map, split nondegeneracy, shear preservation, selection obstruction and reduced group contradictions. The reduction to those hypotheses, classification of sections, and examples are written proofs. No full formalization of the group classification is claimed.

Run python3 -B checks.py for the [finite log](checks.log). The pinned Obelisk binary checks 102 finite recovery instances, including constancy tests on nonzero vectors. Python separately enumerates symmetric shears through h=4, all quadratic refinements at ranks 2,4,6, and all 64 pairs of lifts in the smallest two-radical-bit obstruction. The identity and quadratic polarization fix the refinements up to linear forms, so the enumeration is exhaustive at those ranks. Run node test.cjs for the projection model's eight shears and tracked orbit. Its coordinates illustrate the algebra and add no physical geometry.
