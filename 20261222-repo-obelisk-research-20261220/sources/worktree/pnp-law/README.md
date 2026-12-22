# What the multiplication law reveals about one decision

[Checks](verify.py) · [Receipts](receipts.json) · [Lean](Probe.lean) · [Kernel log](lean.log) · [Figure](law.svg) · [Previous multiplication law](../pnp-ceiling/README.md)

## Contract

Everything is over F₂. The domain is V=F₂ⁿ. Charge binary AND gates with constants, arbitrary affine operations, fan-out and ordered reuse free. One scalar output. For each odd-weight target f translate its inputs so that the XOR of its accepting inputs is zero. This centered representative is unique and translation costs nothing.

Write C_f(p)(a) = Σ_x p(x) f(x+a). This is p in the translate basis of f. That basis is orthonormal because at each nonzero displacement the terms pair off, and the weight is odd. Thus C_f is self-inverse. It fixes affine functions under centering. The product law is u ⋆_f v = C_f(C_f(u) C_f(v)), with pointwise product inside. The target vector is e₀, the unit at zero. All observations below specify whether e₀ may be used as an operand. Giving it to a circuit initially would give away the answer.

## 1. Exact obstruction for ordered histories

Let R_s(f) retain every coefficient vector at every step of every legal circuit of at most s paid products, including affine combinations of its bank. Compare equal labelled programs from the same affine bank. No target operand or arbitrary external vector is supplied. This includes adaptive choices based on earlier vectors.

For any two centered odd targets,

    R_s(f) = R_s(g)   iff   deg(f+g) ≤ n−s−2.

Use degree minus infinity for zero. Indeed any s-product computation has degree at most s+1. Replace its first product by an extra variable and induct, restoring the quadratic expression at an increase of at most one in multilinear degree. Conversely every monomial of degree at most s+1 is separately reachable by a chain. This argument does not charge a simultaneous bank of all monomials as one circuit.

Put h=f+g. If deg h ≤ n−s−2, then p(x)h(x+a) has degree below n for every reachable p and every a, so its sum is zero. This gives literal equality of every coordinate at every step. Conversely choose any top monomial S of h and the product p of all variables outside S. The only term of h that can contribute to the full monomial of p h is S. Hence C_f(p)(0)+C_g(p)(0)=1. If deg h ≥ n−s−1, this p is reachable within s. Its difference is actually one at every coordinate since translation preserves the top homogeneous part.

For nonidentical centered targets deg h ≤ n−2 by parity and centering. Therefore the first differing gate count is exactly n−deg h−1. The full history through n−3 gates determines cost since the residual ambiguity is affine. At n−2 gates the sole extra ambiguity is complementation, and at n−1 there is none. These are statements about the collection of all programs, potentially of enormous size. They do not give short programs for the target.

### Explicit decision family

Let A be any decision predicate on k bits. For the NP example use binary encodings of satisfiable 3-CNF formulae with malformed strings rejected. To force odd weight use P(x,t,v) = t A(x) + (1+t)v[x=0], of weight 2 wt(A)+1. Write z=(x,t,v), b=k+2. Choose r≥2 extra bits w, and a selector u. On n=b+1+r bits put

    F(z,u,w) = [z=0,u=0,w=0] + u P(z).

The summands have disjoint support. F is odd and centered because the second summand repeats over a cube of dimension r≥2. The slice u=t=1 recovers A. Conversely compute the point and the gated padded decision. Thus MC(A) ≤ MC(F) ≤ MC(A)+k+n+1. A verifier branches on the selectors, so for r=b² this is an NP-complete language under ordinary polynomial padding (reject lengths outside the padding convention). For other lengths one may instead use the point alone to retain odd weight everywhere.

Since deg P=b by odd weight, the exact comparison with the point is

    every history agrees through r−2 products,
    the product of all r dummy coordinates separates at r−1 products.

At that first difference every coefficient flips. A point costs n−1 by degree and the obvious product chain. Any universally sound bound using only R_{r−2} and n is at most n−1 here. The same collision class contains targets of cost Ω(2^(k/2)) by arbitrary choice of A. There are 2^(2^k) truth tables but at most 2^((s+k+1)²−k(k+1)) ordered circuits with s products, by counting the two affine operands per gate and the final affine output. This counting statement gives existence only. No such lower bound for 3-SAT follows.

### Exact cost reduction inside the collision

More generally for any known representative g consistent with R_s, the unknown additive remainder h has degree at most n−s−2. The triangle inequality under XOR gives |MC(f)−MC(h)| ≤ MC(g). Conversely, for n≥3 any remainder of that degree added to a centered odd g stays centered and odd, since its parity and first moments vanish. In particular a polynomial-cost representative reduces any superpolynomial gap inside its fibre to the cost of this lower-degree remainder. The explicitly padded case places the whole original decision inside that remainder.

## 2. What changes if one probes the law with the target itself?

For diagnostics only, query the full vector H_l(f) = e₀ ⋆_f l for each linear coordinate l in a chosen rank-r system. In ordinary convolution * on V this is f * (l f). The second product is pointwise. Put K equal to the common kernel, of dimension k=n−r. Then

    all queried vectors agree iff g=f*h for some odd centered h supported on K.

Proof. Every odd function squares to the convolution identity δ₀. The operator D_l f=l f is a derivation of convolution by linearity of l. Consequently H_l(f*g)=H_l(f)+H_l(g). H_l(h)=0 iff D_l h=0, since h is invertible. Take h=f*g. Centering is preserved by convolution of odd functions because their first moments add. Conversely every such h gives a valid g.

The centred odd h on K satisfy k+1 independent parity constraints (test the origin and a basis), leaving exactly 2^(2^k−k−1) possible targets for every attainable record. Thus n−1 independent probes are sufficient and necessary in this query model, including adaptive linear probes. With fewer, following the answers on the point leaves the whole kernel family.

An attaining decoder solves the binary linear equations D_l f=H_l*f along with odd parity and zero first moments. At rank n−1 there is a unique solution. The equations have 2^n unknowns. This decodes a target, not a short circuit. The two thresholds concern different records. A diagnostic product with e₀ is unavailable as an initial paid crossing.

## 3. Obstruction even with the target in identity tests

For d≥1 take 2d+2 selector bits t, k payload bits x and 2d+1 dummy bits w. Use the high-weight threshold [wt(t)>d+1] and add one isolated point at (complement of a,0,0), where a has d+1 initial ones and d+1 final zeros. Add [t=a] A(x). Call the result J_A. All three supports are disjoint. J_A is odd, the restriction t=a recovers A, and J_0 has linear cost. For the threshold, compress triples of equal-weight bits to a sum and carry, decreasing bit count by one per operation, then add the two remaining binary rows and compare. The point test also has linear cost.

Consider the full family p+J_A q where p,q have degree at most d. The only zero relation is p=q=0. On the lower ball wt(t)≤d one gets p=0 for all x,w. Evaluations there determine a degree-d polynomial in t by subset inversion. On the upper ball wt(t)≥d+2 one now obtains q=0 by complementing t. Thus every linear relation agrees across payloads. All binary inner products agree as well, since terms depending on the change contain a polynomial of degree at most 2d summed over 2d+1 free bits. These claims cover adaptive identity and Gram tests of arbitrary ordered expressions of up to d−1 products with J_A as a supplied diagnostic symbol by the degree bound. Centering shifts are common since the difference has zero first moments. The statement is not about arbitrary translated copies of J_A.

The first extra degree suffices to see a nonempty payload. Multiply J_A by the indicator that the last d+1 selector bits vanish. The result is exactly [t=a]A(x). It vanishes identically on the cheap representative. This proves sharpness for this identity language.

## Verification

Run python3.12 -B verify.py and bash check.sh from this directory. Python exhausts the 2,048 centered four-bit targets, checks convolution equations, verifies a small guard example by rank and moment calculations, and executes the 8-bit product chain in transported coordinates. Core and .obl evaluate two explicit triple-table contractions, three guard circuits and three prefix circuits. For the prefix circuits the native engines evaluate ordinary pointwise products. Python independently transports them into both laws. Lean checks the determining-set implication and the fibre-decoder implication. The general degree, convolution and padding theorems are written proofs.
