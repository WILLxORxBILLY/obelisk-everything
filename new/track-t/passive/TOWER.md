# A constant number of uncertain orders on each odd prime-power tower

**Theorem.** For every fixed odd prime p there is an effective constant t(p) independent of the exponent a such that on the actual passive grid n=p^a the maximal staircase holds through order n+1−t(p). For

    p = 3, 5, 7, 11, 13, 17, 19

one may take **t(p)=2**. Together with [REPAIR](REPAIR.md) and [PRIMES](PRIMES.md), this confines the uncertain ranks to orders n,n+1,n+2 on each of these seven infinite families. At n+3 the rank is full. The theorem for arbitrary fixed p is a hand proof. The seven small constants use [finite certificates](tower.py).

## 1. Reducing to functions on odd roots

Use [PREFIX](PREFIX.md), including its divided-lift argument. Work over the algebraic closure of the binary field. Set M=Q_m for m=(n−1)/2. A surviving relation through n+1−t must have a center polynomial f_m satisfying

    Σ_{M(x)=0} x^j f_m(x)/(Q_i(x) M'(x)) = 0,      0≤j<t,  p∤2i+1.          (1)

These are the leading-coefficient tests from (3) of PREFIX, by Lagrange interpolation. If f_m vanishes at every node the relation is zero, since an active row has an inactive mate. Also f_m vanishes already on the order-p nodes. Indeed each term H_i u_i in its decomposition comes from a row with p dividing 2i+1 and H_i is a multiple of Q_i.

Write x=(w+w⁻¹)². Layer l consists of primitive p^l-th roots w modulo inversion, l=1,…,a. The Laurent formula gives

    1/Q_i(x)=(w+w⁻¹)b(w^d),        b(y)=1/(y+y⁻¹),    d=2i+1.

The labels with p∤d cover all units modulo n up to sign. They also cover those at every lower level. The prefactor is a unit at every point and is independent of the label.

Fix l≥2. Put N=p^l and h=N/p. Differences of functions b(w^d) with d equal modulo h vanish at every lower layer. On the top layer their sums over each fiber of w↦w^p vanish as well, by permutation of that fiber. Each fiber has p points after choosing the representative of the lower inversion pair. Denote this space of functions of zero fiber sums by W. Its dimension is p^(l−2)(p−1)²/2.

If the differences span W, the same differences and their products with x span **every** function at layer l. On each fiber the sum is the only missing functional and multiplication by the distinct x values takes some zero-sum pair outside that kernel. Thus two orders suffice to kill that entire layer in (1), provided the higher ones have already vanished. Descend from a to 2. If the span works only for l≥A, then after this descent use just d=1 and ordinary interpolation at all remaining nodes. Consequently one can take

    t(p)=max(2,(p^(A−1)−1)/2)

or simply 2 if all layers from 2 work. For small n where t>m the assertion follows already from (1) of PREFIX with t=m.

## 2. Why all sufficiently high layers work

Write G for the units modulo N divided by signs, a cyclic group. Let H be the subgroup of order p. The linear map sending a basis vector d to the function b(w^d) respects the permutation actions, with inverse action on one side as necessary. Its restriction to the space of coefficient vectors of zero sum on each H-coset has domain and target dimension dim W. Failure of injectivity gives a nonzero invariant kernel. The cyclic generator has an eigenvector there over the algebraic closure, including when the group order is even. Such a vector has character coefficients χ(d), with χ nontrivial on H since the sum of p equal entries equals that entry. Hence failure implies

    Σ_{d∈G} χ(d) b(w^d)=0     at every primitive w.                         (2)

Split G as its factor T of order (p−1)/2 and the group P of residues congruent to one modulo p, of order p^(l−1). On P, χ has full order. Write c=v_p(2^(p−1)−1) and take l≥2c. In (2) squaring the coefficients preserves the equation, since squaring permutes the primitive roots. Let v be the order of 2 modulo the odd part of |T|, taking v=1 when this part is one. The Frobenius power with exponent (p−1)v fixes the character on T and on P its powers give every exponent congruent to one modulo p^c. Indeed v<p, and raising a unit 1+p^c u with p∤u to p increases the valuation of its difference from one by exactly one by binomial expansion.

Sum these conjugate equations. The geometric sum over exponents 1+p^c j retains precisely the terms whose P-component lies in the subgroup of order p^c, with multiplier one. Put b₀=p^c. That subgroup consists of 1+(N/b₀)j modulo N with additive parameter j modulo b₀ since l≥2c. Choose representatives e for T from the (p−1)-st roots of unity modulo N up to sign. Restrict w to the coset with w^(N/b₀)=ω fixed and primitive of order b₀. Write χ(1+N/b₀)=ω^(−k), p∤k.

For each e use

    b(y)=Σ_{r=−b₀+1,−b₀+3,…,b₀−1} y^r / (y^b₀+y^(−b₀)).

Summing over j selects the unique even r_e in the displayed range with e r_e≡k modulo b₀. The denominators are nonzero. Clearing them gives a Laurent polynomial with terms indexed by e and signs on the other representatives, of exponents

    e r_e + b₀ Σ_{f≠e} ε_f f,       ε_f∈{−1,1},                             (3)

and nonzero coefficients χ(e). It vanishes on all roots of w^(N/b₀)=ω. **One isolated exponent modulo N/b₀ is impossible**, since after reduction by that polynomial it would have nonzero coefficient and the roots are simple.

To see why isolation eventually holds, take compatible representatives at all levels as powers of a primitive (p−1)-st root in the p-adic integers. Lift the same expressions (3) to the cyclotomic integers of order p−1 and use a complex embedding. The representatives have distinct directions modulo sign. Choose a real linear functional almost perpendicular to one chosen direction and nonzero on all directions. For each e the maximizing signs in (3) are unique. Compared with the common maximum using all signs and weights b₀, omitting e costs

    b₀ |L(e)| − r_e L(e).

This cost is strictly positive and can be made uniquely smallest for the chosen e, because |r_e|<b₀. Thus a unique term maximizes the functional. Its difference from every other term is nonzero, with absolute norm at most (b₀(p−1))^φ(p−1) by the triangle inequality in every embedding. If two exponents agreed modulo N/b₀ under the p-adic embedding, that integer norm would be divisible by N/b₀. Therefore any A≥2c with

    p^(A−c) > (p^c(p−1))^φ(p−1)

suffices for all l≥A. This proves the effective constant without a hypothesis on any distribution of primes.

## 3. Small constants

For the seven listed primes c=1. The code checks isolation modulo p^(A−1) directly for every nonzero k modulo p. The lifted representatives e=i^(p^(A−2)) modulo p^(A−1) are the (p−1)-st roots reducing to i, for i=1,…,(p−1)/2. Once unique, a residue remains unique under all higher lifts. For layers 2 through A−1 the code works in the binary ring modulo the cyclotomic polynomial Φ_N. This is exactly evaluation on the primitive points after extending scalars. At those points

    b(w^d)=w^d Σ_{1≤j<N, j odd} w^(2dj).

Multiplying by 1+w^(2d) verifies the equality by the geometric sum. Reduction uses Φ_N=Σ_{j=0}^{p−1} w^(jh). Binary pivots count the span of differences of all labels above each unit modulo h up to sign.

| p | A | minimum isolated terms | ranks for layers below A, starting at 2 |
|---|---|---|---|
| 3 | 2 | 1 | none |
| 5 | 3 | 2 | 8 |
| 7 | 3 | 1 | 18 |
| 11 | 4 | 47 | 50, 550 |
| 13 | 4 | 58 | 72, 936 |
| 17 | 4 | 28 | 128, 2176 |
| 19 | 4 | 3 | 162, 3078 |

These ranks equal dim W. The order-(n+1) line is a stronger question than this constant prefix bound.

## 4. Saving another order at a square

A **single** order in (1) suffices at n=p² whenever the layer-two differences span W. Then maximal growth holds through **n**. This claim needs only the layer-two hypothesis, independently of all higher layers. The direct test in [tower.py](tower.py) verifies it at every odd prime through 59. The statement for general p is conditional on the span.

Indeed at t=1 the orthogonal weight x² f_m(x) is constant on each fiber of Z=C_p(x), since M'(x)=x^(−3/2). At the primitive p² nodes, for s=(p−1)/2 and g=Q_s, all active summands of f_m have the form

    H_{s+pj}(x) u_{s+pj}(x) = g(x) Q_j(Z)² u_{s+pj}(x),
    deg u_{s+pj} < s−1.

Fixing Z at a root of g leaves a polynomial x² g(x) times a polynomial of degree at most s−2. Its degree is at most 2s=p−1 and it has zero constant coefficient. It cannot be a nonzero constant on the p distinct points of the fiber. Thus f_m vanishes there, and already vanishes on the order-p layer. PREFIX now kills the original relation. At p=3 there are no terms, giving the same result.
