# Exchange can create a blind direction

## Complete phase diagram at two rings

Let x=r₁/r₀>1, t=(x−1)²/x. The pooled record on L(g) fails for **exactly one nonnegative strength g=g*(x)**. It is strictly between 0 and 1, is simple, and increases from 0 to 1 as x increases from 1 to infinity. At that point the rank stops at five. Everywhere else it follows 2,3,4,5,6. In particular, for the actual n=2 grid, x=3 and g* is the unique root in (0,1) of

    4g⁵ − 10g⁴ + 145g³ − 518g² + 768g − 128 = 0,
    0.18965452455 < g* < 0.18965452456.

This includes genuine passive loss at a positive coupling on the original uniform grid. Partner exchange is invisible at order one, yet increasing it can both destroy and restore exact identifiability.

**Proof.** Take columns in order E00 E10 E11 I00 I01 I11. Stack both R rows then bin zero at orders 1 through 4. By conservation these rows determine every reading through order four. [two.py](two.py) verifies the exact determinant symbolically from the links:

    −(x−1)⁸ (x+1)² P(t,g)/(512 x⁵),
    P = a t² + b t + c,
    a = (g−1)(g+2)(g³−2g²+2g+4),
    b = −2g⁴+3g³−18g²+64g−32,
    c = 32g(2g²−7g+8).

For 0<g<1 one has a<0 and c>0, hence a single positive t. For g≥1 the polynomial is positive at t>0. Indeed through g=11/10 we have a≥0 and b≥64−32−18·1.1²−2·1.1⁴>0. Beyond that b²−4ac=−(7g²+8g−16)(6g³−17g²+18g+8)²<0 since the cubic is positive and increasing there.

To see uniqueness in the other direction set g=z/(1+z) and multiply P by (1+z)⁵. In ascending z order the coefficients are

    −8t²−32t, −40t²−96t+256, −70t²−82t+800,
    −52t²+13t+928, −15t²+46t+480, 15t+96.

The four interior coefficients have one positive zero each, in (1,2), (2,3), (4,5), (7,8) respectively by substitution. Hence there is exactly one sign variation ignoring zeros. Descartes and the endpoint signs give one simple positive root. Its derivative in t is positive since P_t<0 and P_g>0 there. The unique-positive-t property gives the whole range. At the root the matrix has rank five, since a larger corank forces at least a double determinant zero. A plateau is permanent, and each order adds at most one, proving the rank claim. At fixed x the weakest singular value vanishes linearly in |g−g*| by the determinant and continuity of the other five. The same order holds for any fixed positive trace horizon by [the companion argument](../LOCAL.md).

## The exceptional curves persist beyond n=2

The real averaged examples at g=0 in [the first report](../COUNTEREXAMPLE.md) each continue to a real analytic curve of bad rings for all sufficiently small positive g. Indeed replace L by L(g) in the same normalized eigenvector system, keeping g as an external parameter. The full Jacobian in amounts, ratios, rate and inverse ratios is invertible by its contraction certificate. Use the implicit function theorem. Strict ascent, nonzero λ and the N−1 minor through order n+1 persist. Thus opening exchange cannot work uniformly over all profiles for small g. The rings are allowed to move in this argument.

For three **prescribed** arena strengths the following additional roots have independent rational-box certificates. In each row the rings are fixed once the box root is chosen. On those very rings g=0 gives the full staircase through n+2, whereas the indicated positive g leaves one direction blind forever. The first ratio derivative along the exceptional curve is nonzero in each box. Numbers in this table are for orientation only.

| n | g | Successive ratios | λ | Terminal rank |
|---|---|---|---|---|
|3|1/4|3.24613, 3.85138|−5.36406|11/12|
|3|4|2.08068, 3.79449|−14.46905|11/12|
|4|1|1.000803, 2.77078, 5.63067|−4.44546|19/20|
|5|1|1.83575, 1.26450, 3.69266, 13.9910|−8.89432|29/30|

**Verification.** [positive.json](positive.json) gives rational centres in the previous coordinate order, each with max radius ρ=10⁻⁵². [search.py](search.py) adds a departure g(1+V_partner/V_source)/2 in each direction, using products of the successive ratios or their inverses. [persistence.py](persistence.py) verifies this against the original arena on standard rings at the selected settings. For any polynomial define its box bound as the sum of absolute coefficients times C to the monomial degree, C=1+max |centre|. Bound the Lipschitz constant of a matrix by summing such bounds on all its partials. The old rational Newton contraction proof now uses that bound on the Jacobian. The order n+1 minor proof uses the same estimate on L(g)/256 with norm below one. For the g=0 control it appends bin zero at n+2, retaining all columns.

For the derivative, let F be the defining system, J its Jacobian and S=∂_g F. Let P be the rational inverse proposal, q a verified upper bound on ‖I−PJ‖<1, and ε a box bound on ‖S−S_centre‖. Then w=−P S_centre approximates the exact derivative −J⁻¹S to within (q‖w‖+‖P‖ε)/(1−q). The bound is below the magnitude of its first ratio coordinate. By the [terminal derivative proof](../LOCAL.md) the lost signal therefore returns to first order under a small change of g at these fixed rings. This is separate from the implicit-function assertion at the earlier g=0 roots.
