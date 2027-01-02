# The circle, the two planes and a rotating plane

[Grand synthesis](Synthesis.md) · [Return theorem](Return.md) · [History](H.md)

Here is a test of whether the two History results can be imposed together. It uses a specified identification of sign data. The two studies use different physical systems. Neither supplies that identification as a physical law.

## The same 28 signs read two ways

In the rank-six model choose the eight labels

    g = (9, 19, 30, 39, 44, 53, 58, 0).

The first seven have q=1, have B=1 with one another and sum to zero. Their Gram matrix has rank six and the sole relation is the all-ones relation. Put γᵢ=P(gᵢ), so γ₈=I. The 28 unordered edges give the distinct labels n=gᵢ+gⱼ in N. For i<j write Lₙ=Aᵢⱼ γᵢγⱼ and extend A by antisymmetry. This convention fixes the relative signs, including for edges to 8. It gives a bijection from the 28 calibrated signs to skew arrow tables.

Two distinct edges have B=1 if they meet, B=0 if disjoint. A four-set and its complement sum to the same x in S. This identifies the 35 directions with the 35 complementary pairs of four-sets. Its six silent routes are the three perfect matchings on either half. Relative to the sorted product of γ on one half i<j<k<l their three signs are

    Aᵢⱼ Aₖₗ,    −Aᵢₖ Aⱼₗ,    Aᵢₗ Aⱼₖ.

The middle minus comes from one crossing. With l=8 the same ordering works. The absolute sum is three for a diamond and one otherwise, precisely [H03's test](/Users/will/Developer/obelisk-v7/research/v7/maudlin/Network.md). Unanimity needs a diamond on **each** half and agreement of their actual products, including the relative sign of the two sorted γ products. This is the signed refinement of a four-index matching calculation. The complementary minors in D37 answer a different, unsigned question over the binary field.

H03's optimized fresh-copy experiment at sufficiently small positive loss penalizes each diamond by 176/27 in its fourth-order coefficient. The resulting circular signs have **no** unanimous output under this dictionary. By contrast, an optimal production calibration needs **28** diamonds, the largest possible number.

For the bound let the real skew A have eigenvalue pairs ±iλⱼ, j=1,…,4. The sum of λⱼ² is 28 by the squared matrix norm. Summing principal determinants of size four or taking the same coefficient in det(I+tA) gives

    70 + 8D = Σ_{i<j} λᵢ² λⱼ² ≤ (28² − 28²/4)/2 = 294.

Each determinant is the displayed matching sum squared by expansion. Therefore D≤28. Every nondiamond half costs at least one mismatch with any chosen common output sign. This proves the lower bound 70−28=42 on disagreements **without enumeration**. At equality every diamond must have its sign respected and both halves must agree in majority. In fact equality in the eigenvalue bound gives AAᵀ=7I. The matrix A/√7 is then orthogonal and skew. Its inverse is its negative. Complementary principal minors of order four consequently have equal determinants (apply the complementary minor identity to the inverse, with det(A/√7)=1). Thus diamonds pair up. All 14 pairs are unanimous at cost 42 and [the return theorem](Return.md) applies.

Conversely at a split one may compute the dissent in adapted coordinates. For a mixed singular output (p,q) with p,q both nonzero and p·q=0, parents (u,v) obey u·v=1 and u·q=v·p=t. The route bit in the adapted section is 1+t. If t=1 there are four choices of v, each independent of q, and two choices of u for each. That is four unordered routes against the other two. Affine recalibration changes all six bits together. Hence exactly 21×2=42 disagreements.

## A sign discarded by one question is required by another

Switch a vertex by reversing every incident arrow. The product around every triangle, every diamond and the H03 objective are unchanged. On a quartet, all three matching signs change together exactly when it contains that vertex. For each x exactly one of its two halves changes. Start at a split. Its 14 unanimous outputs become 3 against 3. For the other 21 the two halves are nondiamonds with agreeing majorities. They too become 3 against 3. Cost becomes 105, and U becomes empty. Even switch sets preserve agreement. Thus **one bit of switching parity relative to a fixed representative** suffices to supplement the H switching class for the relative route test, and the example proves necessity. This bit differs from flipping every parent, which preserves all pair products and reverses the signed return order. These are two independent losses of information.

This also locates the apparent conflict. One cannot use a single arrow table and claim both H03's circle optimum and J01's production optimum. One can use different readouts, or allow different states at different stages. A process converting one to the other must specify a change of state or calibration. No such process is inferred here.

## A second matrix on the same eight-dimensional real space

Distinguish the arrow table A from the sum of actual signed operators K=Σₙ Lₙ. Both are real skew matrices. Write aₓ for the signed sum of the six products relative to Pₓ. Positive pairs cancel in K² and commuting pairs double. Orthogonality of distinct real Pauli matrices in trace gives

    K² = −28 I + 2 Σₓ aₓ Pₓ
    ‖K‖²_F = 224
    ‖K²‖²_F = 8(784 + 4 Σₓ aₓ²) ≤ 2·112².

The inequality follows since the four squared skew frequencies sum to 112. Equality means precisely one nonzero frequency. Therefore Σ aₓ²≤588, with equality exactly for rank two. At a returning split the sum is 14·36+21·4=588. For the converse let dₓ count the diamond halves at x. Then |aₓ|≤2+2dₓ, so aₓ²≤4+16dₓ, strictly if dₓ=1. Summing gives at most 140+16D≤588. Equality pairs up all diamonds, forces agreeing majorities and gives 14 unanimous outputs. This argument is independent of the enumeration. [The exhaustive table](counts.txt) gives 480 as the next value. For the canonical split, K=[Σᵤ Xᵘ, Σᵥ Zᵛ]/2. Each sum is eight times a rank-one projector, respectively onto the uniform vector and the zero word. The commutator rotates their real span and kills its orthogonal complement. The two binary planes are sets of **labels**. The one real plane is where this **operator** acts. At an odd switch K²=−28I and all four frequencies are equal.

If squared route sums are used as weights, each returning direction receives 3/49 and each other direction 1/147, for group totals 6/7 and 1/7. These are normalized quadratic contributions to a matrix identity. Interpreting them as outcome probabilities requires a sampling law. H16–18 explain why preserving signed addition, support, return and even indefinite finite operation falls short. For instance normalized fourth powers instead put 54/55 on the returning group while preserving the same support. A chosen weighting would have to face the tagged-branch or assembly tests in those turns.

## A check on the meaning of a loop

The original GHZ product ZZZ · ZXX · XZX · XXZ = −I has a crossing sign on its middle site. It is a scalar identity in a fixed laboratory question set. J01's negative frames are products of majority-signed outputs of four distinct directions in a totally singular plane. At a split there are 56 negative frames among 210. K63's 56 triples on 36 points, the 210 silent parent pairs and the 210 frames have different sample spaces. No equality of experiments follows from those numbers. The [eight-reading decoder](/Users/will/.codex/visualizations/2026/12/18/01a2897c-ba70-71c1-8a4d-4e836a56bfbb/grand/Planes.html) assumes comparable relative signs and repeatable access. H05's identical visible statistics with different later scores show what an instrument specification still owes.
