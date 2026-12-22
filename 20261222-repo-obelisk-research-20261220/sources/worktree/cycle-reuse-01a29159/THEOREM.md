# Which final wire spaces can actually be built?

The cost model is the December [Build recursion](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L19). Inputs, constants, XOR, cancellation and fan-out are free. Each AND of any two currently available affine combinations costs one. The specified outputs must become available wires. All functions are on a full Boolean cube with pointwise operations over F₂.

## Exact criterion

Let A be the affine functions and T the requested outputs. For a candidate linear space W containing A and T, start at B₀=A and iterate

    Bᵢ₊₁ = span(Bᵢ ∪ {fg | f,g ∈ Bᵢ and fg ∈ W}).

Write B∞ for the fixed point. Then

    simultaneous cost(T) = min {dim(W/A) | T ⊆ B∞(W)}.

**Proof.** A circuit with s products supplies W by taking the span of A and its products. Its dimension over A is at most s. Induction on execution places every wire inside B∞. Conversely, at each round select a basis of the new quotient from the permitted products. Emit those products using previous wires. This costs exactly the dimension increase. Stop on recovery. This also proves that redundant products never have to be paid twice. The minimum exists by finite Boolean expansion.

[Inside.lean](Inside.lean) proves least closure and simultaneous realizability of a finite list by one accumulating run. It abstracts addition and multiplication. The dimension count above is a written argument. The categorical content is precise. Sending W to B∞(W) is monotone, contractive and idempotent. For an already generated U, inclusion U ⊆ W is equivalent to U ⊆ B∞(W). Thus this map is right adjoint to the inclusion of generated spaces in the inclusion order. In the other direction the original [Perp](../minimum-recovery/perp/Perp.lean#L16) operation silent(hidden(S)) is extensive. One completes what can be inferred. The other extracts what can be built within a prescribed space.

## A simultaneous problem that exposes the difference

Let Tₙ consist of every distinct square-free cubic xᵢxⱼxₖ with i<j<k. Put m=C(n,3) and sₙ=cost(Tₙ). Write hₙ=sₙ−m. The m monomials are independent modulo A, by uniqueness of Boolean multilinear expansion (or evaluate on weights 0 through 3). Every individual cubic costs two. The [Cycle 8 tail theorem](../pnp-cycle8/Cycle8ExplicitDisperserAndChromaticLift.lean#L819) therefore gives m+1 using the minimum scalar projection cost. We can get the same lower bound directly. The first non-affine product is quadratic, independent of all requested cubics modulo A.

**Result.** s₃=2, s₄=5, s₅=12 and s₆=22. For every n≥3,

    n ≤ 4 · 3^(hₙ−1).

In particular hₙ≥2 for n≥5 and hₙ≥3 for n≥13. The overhead above output rank grows. The output list is itself cubic in n. No scalar separation follows.

### Why a single extra dimension fails at five inputs

Assume h≤1. After removing affine products the first product, modulo A, is q, the quadratic part of the product of two linear forms. The entire wire space must lie in A + span(q) + span(T₅). In particular every wire has quadratic part either 0 or q. Label each variable by its two coefficients in the first product's operands. The coefficient of xᵢxⱼ in q equals the determinant of the two labels. It is one exactly for distinct nonzero labels.

If three coordinates use at most one nonzero label type, set the others to zero. All wires restrict to affine functions by induction. Indeed the product of affine operands has degree at most two and its quadratic part on the restriction vanishes. A required cubic survives, a contradiction.

Otherwise the five labels have multiplicities 2,2,1 on the three nonzero types. There are no zero labels since any zero together with a repeated type gives the preceding case, and two zeros already suffice with any third coordinate. Restrict to the two repeated types. Renaming coordinates gives q=(x₁+x₂)(x₃+x₄).

**Six-point obstruction.** Define

    L(f) = f(0000) + f(1000) + f(0100) + f(0010) + f(0001) + f(1111).

Every affine function has L=0. Suppose L(f)=L(g)=0 and f,g,fg have quadratic parts in span(q). We show L(fg)=0. Remove the constants from the operands, which changes their product only by functions already annihilated by L and preserves the quadratic condition. Let aᵢ,bᵢ be their values at the units, and let α,β be the coefficients of q. Write Dᵢⱼ=aᵢbⱼ+aⱼbᵢ. The product's within-group quadratic coefficients give D₁₂=D₃₄=0. For the four cross pairs its coefficients are

    Dᵢⱼ + α(bᵢ+bⱼ) + β(aᵢ+aⱼ) + αβ.

They are equal. Their sum is zero and all terms after D cancel, hence the sum of all six Dᵢⱼ vanishes. But this sum equals L(fg), since the full-point values of f and g are their respective singleton sums. This completes the induction. Every required cubic on these coordinates has L=1, a contradiction. [Six.keep](Six.lean) checks the product step including constants directly in the Lean kernel.

### Repeating the restriction

In an optimal circuit let W be the final span. Group variables by the first product's three nonzero labels and retain the largest group and all zero labels. This leaves r≥ceil(n/3) variables and kills q modulo affine functions. Restriction maps Tₙ onto Tᵣ. The induced map

    W/(A + span Tₙ) → W restricted to r / (Aᵣ + span Tᵣ)

is surjective and loses at least the nonzero class of q. The restricted circuit generates the image, so the criterion gives hᵣ≤hₙ−1. For h=1 we proved n≤4 (restrict any five coordinates). For h>1, if r≤2 the result is immediate. Otherwise induction gives r≤4·3^(h−2), hence n≤4·3^(h−1). This counts independent dimensions lost along a nested sequence of restrictions, without summing charges over overlapping cuts.

### Matching constructions

For a group a,b,c form p=(a+c)(b+c). One more crossing gives a(p+b)=abc. For each outside variable x form

    s=x(p+c),   u=(a+b)s,   v=(a+c)s.

Then abx=s+u, acx=s+v, bcx=s+u+v. A single group covers four variables in five gates. For five variables add de and its three products with a,b,c. Total 2+6+1+3=12. For six use two triples, each with three outside variables. Every target has a unique majority group. Total 2(2+9)=22. Each helper serves many outputs. These identities use Boolean idempotence.

## Checks

* [Original binary](construct.py) evaluates the formulas for all inputs, then replays each digest. [Receipts](formula.log) and [six-input request](formula6.json). The driver checks all output bits independently.
* [Search](audit.py) uses linear elimination to find allowed products in a candidate final space. Modulo constants, changing the first two factors by an invertible binary basis change preserves q up to affine terms. Permuting coordinates leaves the target space invariant. Sorted multiplicities u≥v≥w of the three nonzero labels therefore exhaust the ten cases for n=5, with u+v+w≤5 and v≥1.
* [Independent exhaustive check](verify.cpp) enumerates unordered operand pairs modulo constants at each round. Products with zero or identical operands give no growth. Adding constants only adds already available terms. [Log](verification.log) counts pairs across rounds, including repeats. The two largest closures have dimension 15 modulo constants, against 16 required including the first product, five inputs and ten target wires.
* [Dual witnesses](dual.tsv) give parity supports as decimal assignments with x₁ the low bit, and target differences in lexicographic triple order. [Driver](dual.py) computes dual vectors and uses the native finite routine on two **dual** observations, zero and that functional. Its one-bit repair refers only to that pair. The raw input record already identifies ordinary inputs perfectly.
* [Lean](lean.log) and [six-point check](six.log) cover the indicated lemmas. The general bound, orbit argument and exact cost equalities here are written proofs. No priority claim.
