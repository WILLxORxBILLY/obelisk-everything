# A phase that survives every change of comparison frame

[Source theorem](CORE.md) · [Cyclic extremum](relative/ROOTS.md) · [Exchange at cochain level](relative/EXCHANGE.md) · [Original anomaly](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a5647ae989323378bb669a388ffa630945ce1498/new/joint-acquisition-frontier/QUATERNIONIC-GLOBAL-ANOMALY-20270102.md)

## What has to glue

Start with the ten-case realization. Let V be its rank-eight read space, B overlap, q half the weight modulo two. Let G be the 512 signed words with central minus z, square q and commutator B. Write E for the **automorphism image** of the actor rotations. On grades they give the actual 120 turns Tₐ. On words one may take conjugation by (1+Jₐ)/√2 in the real algebra. Its square is conjugation by Jₐ. The kernel of passage from E to grades is exactly the inner characters V. Indeed any difference over the identity is a character, every character is B-pairing with a grade, and the original eight actors span. This uses no splitting of the extension. Physical paths in the kernel can still be distinguished by a stronger experiment.

Let X consist of the 12,096 unordered splits. A local order names the two cells A,B. A motion e from s to es carries this order to the same or the opposite order in the new chart. Write ε(e,s)=+1 or −1 accordingly. Composition multiplies these signs. Let D=ℚ/ℤ. Write β for the nonzero inflated half-cubic of diagonal q, as in [Master IV](../quaternion/FRAME.md). Group cochains here are normalized. A degree-three scalar response means a cocycle modulo coboundary. Mixed associativity requires the twisted cocycle equation also for arrows interlacing motions with G.

**Theorem.** On the action groupoid of G ⋊ E on X, G fixing the positions, there is a single degree-three response with coefficients D acted on by ε. It can be taken zero on all pure motion triples. At every position its restriction γ to G has 2γ=β, exposes precisely the ten case functionals among the singular grades, and is a minimum root. The two orientations give opposite roots. Any such response needs this sign transport up to changing local orders. No constant choice of signs per actor works.

Thus for a service distinguishing the complete moving support, the least number of sharp labels is 12,096 with chart-dependent coefficient conjugation. With ordinary coefficients and all orientations reachable it is 24,192. Both counts include exchange continuations. These are 14 and 15 fixed binary places. They count positions or orthogonal labels, with action by permutation and scalar cochain data available. They do not price preparation of a quantum reference. Neither bound replaces the [512 common-reference theorem](../quaternion/MACHINE.md).

## The position formula

Model the two cells by disjoint sets of five orthonormal generators of a positive real Clifford algebra. Inside Spin(10) take all signed monomials even separately in the two sets. Squares and commutators are q and B. The ordered-word gauge change is checked on all 65,536 grade pairs in [spin.py](spin.py). On vectors a monomial changes exactly its indicated signs. Thus the rank-ten bundle W on BG is a sum of two oriented rank-five bundles A,B and has a specified spin lift. This auxiliary construction uses only ten finite characters. It makes no claim of ten physical dimensions.

For a finite group, connecting through rational coefficients identifies H³(D) with H⁴(ℤ), also with the sign action, by averaging. For W the spin characteristic class λ satisfies 2λ=p₁ and λ mod 2 = w₄. Put

    γ_A = λ(W) − p₁(A),      γ_B = λ(W) − p₁(B) = −γ_A.

On G, p₁ of either block is killed by two. For position characters yᵢ let dᵢ be their integral Bocksteins, the Chern classes of the complexified sign lines. Then p₁(W)=−Σᵢ<ⱼ dᵢdⱼ. The product corresponds to the half-cubic yᵢ² yⱼ/2 since dᵢ reduces to yᵢ². Its sign is immaterial. The summed Boolean evaluation is binomial(weight,2) mod 2 = q. Detection on the elementary abelian quotient before pullback gives p₁(W)=β. Hence 2γ_A=β.

On a singular cyclic lift reduction mod 2 in degree four is injective. If the two even weights are u,v the detected bit is

    binomial(u+v,4) + binomial(u,2) mod 2.

This uses w₄(W) and w₂(A)². Among the allowed singular weights (0,0),(4,0),(0,4),(2,2),(4,4), only (4,0),(0,4) survive. They are the ten position functionals under B-duality. **The uncorrected spin class exposes another 100 directions, precisely the hidden charged-by-charged tomography coordinates. The Pontryagin correction cancels all and only those extra directions on this test.** The [moment argument](relative/ROOTS.md) proves optimality against every scalar root, including ones outside this construction, and detects the remaining orientation on a quaternion cycle. A convention for which quarter is positive may be reversed globally.

## Descent with mixed arrows

Fix s in X. Let L₀ be (Spin(5) × Spin(5))/⟨(−1,−1)⟩ inside Spin(10), with remaining central element z. Extend it to L by the factor exchange of order two. Every element of Eₛ can be implemented by conjugation in L. On grades, a stabilizer permutes the two fives, possibly exchanging them, since the support graph recovers the cells. The permutations lift using signed permutation matrices of determinant +1 in each block. The exchange is available abstractly in L. These operations preserve G, and the difference from any specified lift is an inner character. The centralizer of G in L is exactly ⟨z⟩. Exchange cannot centralize, and in each SO(5) the diagonal flips have distinct joint characters. Their centralizer consists of the diagonal flips themselves, whose full preimage belongs to G.

A choice of lifts need not multiply. Instead use

    D₀ = (L₀ × L₀)/⟨(z,z)⟩ = Spin(5)⁴ / N,
    N = the even sign tuples in positions A₁,B₁,A₂,B₂,
    D′ = D₀ ⋊ C₂,    with both block exchanges simultaneous.

Map G ⋊ Eₛ into D′ by (g,e) ↦ (g ê, ê), using the same exchange in both factors and any implementing lift ê in L. The simultaneous central ambiguity disappears, so this is a homomorphism. On G it is inclusion into the first copy.

On BD₀ take α = p₁(A₁) − p₁(A₂). Transfer it to BD′ with the exchange sign system ℤ₋. On restriction the transfer is α−τα for τ the exchange. **This twisted transfer is divisible by two.** Here are the details needed to rule out a mixed obstruction.

1. Modulo two α is (w₂(A₁)+w₂(A₂))². The sum in parentheses extends over BD′. Indeed on N the character adding the two A signs equals the one adding the two B signs. Its kernel N′ is invariant. The central double cover Spin(5)⁴/N′ → D₀ extends by simultaneous exchange. Its obstruction class restricts to the asserted sum, since the two coordinate characters separately push out the universal cover to the spin covers pulled back along the two SO(5) projections. Adding characters adds extension classes.
2. Reduction commutes with transfer. Modulo two the local system is trivial, and transfer of a pulled-back class multiplies by two, giving zero. The multiplication-by-two exact sequence for ℤ₋ now supplies a half h.
3. Restrict along the first L₀. There 2h = p₁(A) − p₁(B). The group H⁴(BL₀,ℤ) is torsion-free by the connected compact Lie group theorem of Henriques. Thus h there equals p₁(A) − λ(W). This step before restricting to the finite group is essential. On the finite group dividing the equality would leave an ambiguity.

Pull back −h to G ⋊ Eₛ, then subtract the inflation along projection to Eₛ of its restriction to Eₛ. This does not affect G. Pass to D by the finite-group connecting isomorphism. At cochain level subtract the restriction inflated along the same projection to make the representative literally zero on pure motions. Choose pure paths tₓ from s to x and transport by sending an arrow k from x to y to tᵧ⁻¹ k tₓ. This preserves products and identifies coefficient fibres by the paths. It proves the **full mixed scalar pentagon**, independent of existence of a multiplicative lift of the frame group. Pullback to the ordered cover trivializes the sign system.

## Why a weaker repair fails

Restriction along an arrow carries a loop class to the transported class with the coefficient action. The two minimum classes over a support are opposites and distinct, since β ≠ 0. A calibrated quaternion cycle distinguishes them. The native word

    8 2 1 64 4 128 8 32 2 16 128 32 64 16

exchanges the two cells and therefore requires negation. Every individual actor fixes some ordered frame, since it occurs as a local edge in 2,016 supports. There it permutes two points within a cell and must act with positive coefficient sign. Thus even a fixed sign per generator fails. More generally choosing roots locally amounts precisely to ordering each pair. The induced signs are ε up to these local choices. An ordinary service must distinguish both outcomes of the exchange if it retains the minimum root. The ordered orbit attains the lower bound. Without a calibrated phase test this last distinction need not be observable.

## Scope and prior art

The input anomaly and the cycle test are inherited. Standard ingredients include [spin characteristic classes](https://arxiv.org/abs/1811.04666) with trivial determinant line, [Henriques, Theorem 6](https://arxiv.org/abs/1602.02968), Whitney products, the Bockstein and covering transfer. The additional steps here are the cancellation formula for the native extremizers, the doubled normalizer and extension of the parity character for twisted halving, and the obstruction to any chart-independent sign. The separate [explicit exchange construction](relative/EXCHANGE.md) checks the order-two case by cochains. We claim a proof for this contract, without a priority claim for the general cohomology of extraspecial groups.

Doubling is asserted on the G fibres. Comparing the twisted and ordinary classes on every mixed triple would require identifying different coefficient systems. Scalar associativity does not imply a physical phase port, coherent control of conjugation, a graded noninvertible associator, or a fermionic spin theory. The [fifth-degree slant](relative/CARRY.md) and [older obligations](../quaternion/OBLIGATIONS.md) remain separate tests.
