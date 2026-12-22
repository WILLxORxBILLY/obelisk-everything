# Six disjoint edges require 24 binary ANDs

[Figure](closure.svg) · [Kernel lemmas](Last.lean) · [Log](last.log) · [DAG and normalized polynomial](dag.json) · [Receipts](receipts.json)

## Contract and upper bound

Over F₂ take independent x,y,w of length m. XOR, constants, copying and cancellation are free. Charge binary ANDs with arbitrary operands from the existing affine bank. The only output is

    F = x·y + H,    H = Σ_{ij in G} xᵢxⱼ wᵢwⱼ.

For the six-edge instance m=12 and edges i,i+6 for i=0,…,5. For each edge use four products to return

    xᵢ yᵢ + xⱼ (yⱼ + wⱼ (xᵢ wᵢ)).

XOR the six results. For any bipartite graph with n active vertices, computing each active left xᵢwᵢ once and multiplying each active right wⱼ by the sum of its neighbors' results gives m+n.

## What survives the earlier reductions

This proof uses the [extraction argument](../pnp-factored-exact/README.md) and the [six failed slices lemma](../pnp-graph-turns/README.md). The latter gives a necessary pattern at a particular gate, without assuming a circuit has that pattern. The relevant arguments are included below.

Eliminate the earliest gate depending on y by solving one operand to zero for one remaining y coordinate. Before that gate its operand is a constant linear form in the remaining y plus a computed offset. The substitution deletes one product, preserves the offsets in the bank, and retains linearly independent coefficients of the remaining y in the output, since the linear embedding has full column rank. Some gate must involve y while any coordinate remains, since its output coefficient depends on x. After m eliminations the surviving bank can express H with affine-in-x final weights, by adding the extracted offsets times x to the restricted output. Allow these weights only at readout. This leaves a necessary cost on top of m.

Write w = a(x,t)+z, where t denotes earlier retained external parameters and z belongs to a control space D of dimension d. Free readings are arbitrary functions of x,t plus constant linear forms of z. We maintain absence of a nonzero period, meaning a fixed control translation preserving H for all x,t,z. Initially d=n after dropping isolated vertices. Activating only the endpoints of one edge detects any shift changing either endpoint for some control setting. A gate-free weighted bank has all slopes affine in x. Since H vanishes at zero and all singleton x, these slopes would be zero, forcing d=0.

Discard gates independent of z. For a first gate whose operand forms span one dimension, retain that coordinate externally and charge one AND for one dimension. For independent forms λ,μ set either operand or their XOR to a constant. Each of these six slices makes the AND affine and solves one coordinate by an allowed translation. If any slice preserves absence of periods, charge one AND for one dimension. Until the first exception we may grant every function of x and the old retained parameters for free.

## What all six failures force

For ν in {λ,μ,λ+μ} the two slices have equations ν(z)=aν(x,t)+b with b=0,1. A new nonzero period v on a slice belongs to ker ν. Because H is quadratic in z its first difference is affine there, and thus on all D

    ΔᵥH = (ν(z)+aν(x,t)+b) Pᵥ(x),     B(v,z) = ν(z) Pᵥ(x).

Here B is the second difference and Pᵥ is a nonzero sum of edge monomials. In terms of the coordinate forms fᵢ on D, the ij coefficient in B(v,·) is fᵢ(v) fⱼ + fⱼ(v) fᵢ. Every edge in Pᵥ therefore has independent endpoint forms spanning ν. The two P's of a group differ. If equal, restrict x to the two endpoints of a common edge. Equality of contractions gives identical two-bit witness values there, making opposite slice constants impossible.

Reciprocity ν(u)Pᵥ = ρ(v)Pᵤ for a witness u of another group forces ν(u)=0 by the two distinct choices of Pᵥ. Thus the six witnesses lie in K=ker λ ∩ ker μ. On each supported edge all witnesses of other groups vanish at both endpoints. Their endpoint vectors have determinant zero against the supporting vector, and equality with the nonzero vector would force equality of distinct forms. Even the vertex supports of groups are disjoint. A shared endpoint would vanish on both groups' witnesses, forcing its coordinate form to equal each of two distinct group forms. Hence the six P's are linearly independent, as are the six witnesses.

For six disjoint edges, two distinct nonzero P's per group need at least two edges each. All six edges are used. More generally in a bipartite graph each group contains two disjoint edges. Otherwise the support is a star. If its center form differs from ν, any supporting witness must change the center and so have nonzero contraction on every star edge, making the P's identical. If the center form equals ν, the witnesses fix the center. A shared edge contradicts the opposite slices by the two-endpoint test. For disjoint supports activate the center and one leaf from each support. Both first differences equal the same center bit since there is no leaf-leaf edge. This again contradicts opposite slice constants.

If n ≤ 12, the only possible exception thus has n=12, with six disjoint supporting edges covering every active vertex. Their six two-dimensional endpoint spans all contain their group's ν. Together they lie in the span of λ, μ and at most one additional form per edge. They span D* because z is a subspace of the active control coordinates. Therefore d ≤ 8. The six independent witnesses in K give d ≥ 8. In particular d=8 and those witnesses are a basis for K.

## The missing crossing

Take s,t' to be the actual two operand values at the exceptional AND, absorbing their old offsets by translating z along a fixed linear section. Write p=(s,t') and let k be the six coordinates in the witness basis of K. The previous free inputs are sums of a function of X=(x,t), a function of p, and a constant linear form of k. The gate st' is purely a function of p. Grant ALL functions of p for free from this point. Granting arbitrary functions of (X,p) jointly would lose the following argument.

The six leaf slopes are exactly (ν(p)+b) Pᵥ(x) in their witness coordinates. The target is affine in k since these slopes do not depend on k. For every nonzero leaf direction h there is a selector change q such that

    Δ_q Δ_h H = Σ hᵥ ν(q) Pᵥ(x)

is a nonzero quadratic. Choose any supported v and q with ν(q)=1 and use independence. Restrict x to the endpoints of a surviving monomial. The result is precisely the two-bit product on that square.

**General last-leaf lemma.** Suppose a target affine in l ≥ 1 leaf bits has, in every nonzero leaf direction, a selector difference of its slope outside the allowed linear space of final weights (here affine functions of x). Weights do not depend on leaves or selectors. With separate state-only and selector-only initial readings, at least l+1 products remain.

Indeed, even with arbitrary joint state-selector readings l gates are necessary. Kill the first leaf-dependent operand by solving for a pivot leaf. Translation leaves all remaining slopes unchanged along the kernel since the target is affine in leaves. If any dimension survives with no paid gates left, its slope would be independent of the selector. Thus a circuit using exactly l gates can afford no leaf-independent gate at any stage, including after substitutions. Kill l−1 gates this way. Each substitution preserves separate state and selector offsets because all earlier eliminated products are zero and the pivot is affine in the current readings. In particular the surviving direction is constant, not chosen by x or p.

On the last leaf and two chosen selector values each remaining operand has form a(X) + b i + c j, where i is the leaf, j indexes the selector values and b,c are constants. A second operand d(X)+e i+f j gives mixed difference bf+ce of their product. Affine readout terms have zero mixed difference. The product can contribute only a constant times its allowed final weight. This contradicts the hypothesis. On a witness square the required parity is odd and every affine weight has even parity.

For six leaves the remaining cost is at least seven. At the exception the circuit pays one AND plus these seven. It has already paid at least four to descend from twelve dimensions to eight. If there is no exception the ordinary descent costs twelve throughout. Either way the full bound is 12+12=24. This does not require proving that constructing the selector configuration itself took a fifth gate.

## General bound from permanent loss of endpoints

For larger graphs one can still retain both operands externally in the old model and charge one product for two dimensions. Every such event permanently exhausts both endpoints of each of its six matching edges. To see this, choose a supporting witness v. It is radical on K because ν vanishes there. At an endpoint i with fᵢ(v)=1, every neighbor j satisfies fⱼ|K = fⱼ(v) fᵢ|K by vanishing of the ij coefficient of B(v,·) on K. Every edge incident to i therefore has dependent endpoint forms thereafter. If one endpoint of the matching edge has witness bit zero its form vanishes on K, with the same consequence. Later domains are translated subspaces and cannot restore independence. Consequently all matching edges selected across exceptional events together form one matching in G.

With matching number M, at most floor(M/6) exceptional events can occur. For every bipartite G,

    m+n−floor(M/6) ≤ MC(F) ≤ m+n.

In particular the lower bound is at least m+n−floor(n/12). For n ≤ 12 the last-leaf argument gives the upper endpoint exactly. This is a bound on the stated one-bit family, linear in the input size.

## Audit

Run bash check.sh and python3 -B verify.py here. The full upper DAG is normalized in the Boolean multilinear ring and compared to the target's 18 monomials, certifying its identity on 36 inputs symbolically. Matching.obl and pinned Core exercise 212 rows, including the monomial supports. Four Leaf files run the selected two-endpoint tests for 63 abstract nonzero leaf directions on the displayed matching configuration. LastGate.obl tests all 64 operand coefficient settings. Each Core request is replayed with its expected hash. The Lean file proves the final weighted-square contradiction, endpoint identities and arithmetic bound. The descent, graph classification and applications are written proofs, not a kernel verification of the full minimum.
