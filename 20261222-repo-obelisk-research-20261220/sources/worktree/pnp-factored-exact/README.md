# Factored turns cost exactly 2m

[Exact comparison](exact.svg) · [Lean extraction and reconstruction](Extract.lean) · [Kernel log](extract.log) · [Core receipts](receipts.json) · [Subspace checks](subspaces.json)

Use the [previous circuit model](../pnp-controlled-turns/README.md). All variables are independent bits, XOR and constants are free, gates are binary ANDs, and arbitrary intermediate mixing and fan-out are permitted. Split m indices into two nonempty sets L,R. Write x=(u,v), w=(b,c) in this order. The target is

    F = x·y + H,       H = (u·b)(v·c).

## Construction

Compute B = u·b once. Use the output

    Σ(i in L) uᵢ yᵢ + Σ(j in R) vⱼ (yⱼ + cⱼ B).

This costs |L| + |R| + m = 2m. The last multiplication in the previous 2m+1 implementation has been distributed into existing pairings. It never requires a separate gate. Both sides must be nonempty. An empty side reduces the cost to m.

## Exact extraction for arbitrary residuals

Let A₁,…,Aₘ be free readings of a base input s, independent modulo constants. Let y be m fresh bits and H any bit function of s. A straight-line program on s has a final bank U of all available affine combinations of raw inputs, constants and paid gate outputs. Define W to be the minimum number of products in a program whose bank satisfies

    H ∈ U + A₁ U + ⋯ + Aₘ U.

Multiplication by Aᵢ is allowed only in this final membership test. Equivalently minimize the joint cost of t₁,…,tₘ and H + Σ Aᵢ tᵢ over all functions tᵢ of s. Then

    MC(H + A·y) = m + W.

For the upper bound compute that joint bank and append Aᵢ(yᵢ + tᵢ) for each i.

For the lower bound, eliminate the earliest gate with an operand depending on a remaining y. That operand is a constant linear combination of the remaining y bits plus a previously available function of s. Solve it to zero for a pivot bit. This deletes a gate without adding any, and only XOR substitutions are needed. Repeat. At each step the original y has the form M y' + t(s), with M of full column rank and t available from retained earlier wires. Some gate must involve y' if any bits remain, since otherwise the output's coefficients on y' are constant whereas each column of M gives a nonconstant combination of the Aᵢ. After m eliminations, all offsets t are in the surviving bank and the output is H + A·t. This proves equality. The proof permits adaptive choices of pivot during circuit analysis, independent of the evaluated input.

[Extract.lean](Extract.lean) proves the one-coordinate directions in RecCost.Build. extractOne removes a crossing and preserves both the substituted target and the chosen offset. composeOne reconstructs the target using one additional crossing when the coefficient is free. The simultaneous m-coordinate extension above and the proof below are written proofs.

## Why W ≥ m for the factored target

Use A=x. For a stronger lower bound give the circuit every function of x for free, while keeping the final weights in the affine span of 1 and x. Choose any control subspace D of dimension d that projects nontrivially to both sides. Allow any offset w₀(x) and write w=w₀(x)+z, z in D. We prove that realizing H in the weighted bank on this domain needs at least d products. Setting D to the whole control space gives W ≥ m.

**Invariant.** Before the first gate with a control-dependent operand, each free expression is an arbitrary function of x plus a constant-coefficient linear form on D. A gate with both operands independent of the controls can be discarded because every x-only function is already free. Killing an operand with nonzero linear part λ costs one gate and restricts z to a translate of ker λ. The translate may depend on x. Every old raw coordinate remains a free expression in the new variables. The final weights still depend affinely on x alone.

**Second difference.** For directions p,q in D the four-point XOR is independent of all offsets and of the starting point. Its value is

    P(p,q) = (u·pL)(v·qR) + (u·qL)(v·pR).

On every mixed D of dimension at least two there are p,q with P nonzero. If D has a nonzero pure vector, pair it with a vector projecting to the other side. Otherwise both projections are injective. Choose independent p,q and choose u taking values 1,0 on their left components, then v taking value 1 on qR. A nonzero P vanishes on both coordinate axes and hence cannot be affine in x.

**Dimension two.** With at most one paid product, its second difference in the controls is a constant, since both operands have constant control slopes. Multiplying its output by an affine weight gives at most an affine second difference in x. This contradicts P. The same argument ensures a control-dependent operand exists in higher dimensions.

**Inductive step for d ≥ 3.** If any nonzero control form on the first gate has mixed kernel, kill that operand. The induction hypothesis charges d−1 products on the resulting mixed hyperplane, plus the deleted gate.

**Exceptional step.** Otherwise every nonzero operand form at that gate has a pure kernel. At most one such hyperplane K exists. Two on opposite sides would intersect in dimension at least d−2 ≥ 1, impossible. Two on the same side would span D on that side. Hence both operands are constant along K.

Write z=k+t e with k in K, e outside K and t a bit. Let K be on the left, exchanging sides if needed. Enlarge the free inputs again to all functions of x,t, keeping final weights affine in x alone. This makes the first gate free. The target is affine in k. For any nonzero h in K its slope is

    (u·hL) (v·(w₀,R(x) + t eR)).

This depends on t for some x since eR and hL are nonzero and u,v can be chosen independently. Thus no nonzero slope belongs to the space of allowed final weights. Each remaining gate with a k-dependent operand can be killed on a translated hyperplane of K exactly as before, now using offsets depending on x,t. Affineness in k leaves all surviving slopes unchanged. If even one dimension survived after the gates ran out, its slope would have to be affine in x alone, a contradiction. At least d−1 further gates are necessary. Counting the first gate gives d.

This proves the lower bound for every split, even after granting the extra free functions. Together with extraction and the construction it proves MC(F)=2m.

## Consequences and checks

For a complete rectangle of size l × r, the independent controls cost m+lr by the previous proof. The factored inputs cost 2m. They have the same accessible singleton interactions and same span of fixed answers. Their exact cost difference is lr−l−r. In particular a star is one gate cheaper under independent controls. The 2 × 2 case ties. This differs from a claim that factoring always saves work. Input lengths and control laws differ. The costs are linear in the respective full input lengths.

Run bash check.sh, python3 -B verify.py, python3 -B subspaces.py and python3 -B figure.py here. The Core checks every input of all ten ordered nonempty splits at m=2,…,5 against direct expansion. The .obl files cover m=3, |L|=1. The subspace checker independently enumerates all mixed subspaces of dimension ≥2 in ambient dimensions 2,…,6 across ordered split sizes, tests the plane witness and the exceptional-hyperplane assertions. These checks do not enumerate circuits.
