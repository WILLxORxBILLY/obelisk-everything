# Multi-grant discovery: a shared-reference theorem beyond one quadratic grant

Extends the [reducibility single-grant theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8826cd1a/new/discovery-orbits/THEOREM.md) for an arbitrary number of granted distinctions in one reference family. This uses only the Boolean reading model of the original dictionary: full binary cube, free affine reads, paid other/change arithmetic, shared arbitrary cascades. No claim these particular grant readings or access are primitive-given in a physical bank. Quadratic multiplicative complexity without grants is established prior art (Mirwald–Schnorr, 1992).

## Theorem

Let q be a nonsingular quadratic Boolean demand on 2m variables modulo its affine part, with polar form B. Supply additionally the quadratic readings
    p_i = a · l_i
for fixed nonzero linear covector a and arbitrary linear covectors l_i. All affine combinations of raw reads and granted p_i are free; subsequent products may use arbitrary cascades and sharing. Write B^{-1}(a,l_i) for the induced alternating pairing on covectors. Then exact **further** product cost of q is
    m−1   if some B^{-1}(a,l_i)=1,
    m     if all B^{-1}(a,l_i)=0.
Thus arbitrarily many already available but mutually silent-to-reference nonlinear readings cannot save even one paid gate for this demand. A single appropriate paired grant suffices for the only possible saving in this family. Constants in factors differ by free affine functions, so they do not change the law.

## Derivation

Extend a to a symplectic covector basis with paired b and remaining coordinates z, so modulo free affine terms q = a b + q₀(z), where q₀ has nonsingular polar rank 2m−2. The grant span consists of a times a linear form in the declared l_i. For every grant, B^{-1}(a,l_i) reads the coefficient of b in l_i. On a=0 every granted quadratic vanishes. Restriction to a=0 therefore always needs at least m−1 further products, by the exact quadratic rank lower bound (applicable to arbitrary cascades). If a paired grant a l_i exists, adding it to q removes the a b term up to a linear shift of b; q + a l_i has polar rank 2m−2. Compute that quadratic in m−1 products and add the available grant. This attains the lower bound.

It remains to rule out m−1 in the all-silent case, even with unrestricted nonlinear later gates. Then all grants are independent of b. Suppose a k-product circuit computes q. Treat every Boolean wire as g(a,z) XOR b h(a,z). If each paid product had constant b coefficient h, so would every affine output of the available wires. But q has coefficient a, not constant. Let G_j be the first paid product with nonconstant b coefficient. All preceding paid wires can be evaluated with b=0, yielding g_i(a,z), and their values at arbitrary b are g_i XOR ε_i b with constant ε_i. Both factors of G_j are therefore u(a,z) XOR α b and v(a,z) XOR β b, where u,v are affine combinations of raw variables other than b, the granted reads and those g_i. At least one of α,β is one; assume α=1 by exchange.

Now construct a circuit on the a=0 sector. Evaluate the first j−1 paid gates at b=0, exactly as before. Set b=u(0,z) using their values and free affine operations. Reconstruct every earlier gate's original value at this b by XORing ε_i b onto its b=0 value. The first factor of G_j is now zero, so **omit G_j entirely** and feed zero wherever it was used. Execute all remaining gates with the substituted b and original reconstructed earlier wires. The resulting output is q(0,u(0,z),z)=q₀(z). This circuit uses k−1 paid products and no nonlinear grants, since all grants vanish at a=0. Thus k−1≥m−1, giving k≥m. Raw hyperbolic factorization uses m products, so equality.

This is an exact collective obstruction rather than a rank guess: the lower bound works even if a later cascade uses every supplied nonlinear grant. It is also a concrete same-reference example in the native cost vocabulary: an incident pair does not become a useful grant merely by increasing the number of supplied readings; a nonzero pairing to the required conjugate direction is the load-bearing condition.

## Scope and next frontier

No assertion for unrelated grant factors, arbitrary partial banks, restricted affine inputs, warped cost measures or a demand to preserve actual chronology. The most interesting next test is a general rank-distance formula for arbitrary quadratic grant spans. The shared-factor family is now closed. For a general span of grants, the restriction trick may not remove all of them and later gates may mix different nonlinear directions. Do not extrapolate the one-grant result.

[Exact replay](shared-reference-grants.cjs) tests all 67 raw covector subspaces in the four-variable cube for the reference a=x₀ and q=x₀x₂+x₁x₃. It enumerates every possible one-product repair from the raw+grant affine bank up to first success, then checks the criterion. 51 subspaces admit one further product, 16 require two; 76,193 factor-pair checks. [Output](shared-reference-grants-replay.json). V8 strict assertions, not yet a native or Lean rerun. Integrate into reducibility/OBL by using the original other/change and build interface under identical grants; the paired vs silent family is the essential negative control.
