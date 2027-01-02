# Two fiber tests on persistent odd towers

**Theorem.** Let n=p^a with p odd prime. At each level l≥2 use the difference span W of [TOWER §1](TOWER.md). If that span is full at levels two and three, the passive rational rank at n=p³ is maximal through **order n**. No test of a lifted grid is needed. More generally, at any level where the span is full, the top component of any surviving order-n relation is constant on p-point fibers and must be fixed by **both** matrices (4) below. Each has dimension φ(p^(l−1))/2 and splits into blocks of side p^(l−2), with one matrix permuting the blocks. The weighted matrix vanishes at l=2 and its square vanishes at l=3. If the simultaneous fixed space is zero, descend to the next smaller level. The resulting sum of simultaneous nullities bounds the rank shortfall at n if the spans are full throughout. This improves the previous two-order test to a one-order test under explicit conditions.

The formula for the diagonal block of the original order-(n+1) obstruction in §2 is unconditional at **every** height. It sums over exponent levels, with no sum over the active ring labels left. It must still be tested for a fixed space at the last order, where constancy on fibers is unavailable. A fixed space in residue does not imply a rational rank loss.

## 1. The correct dual weight

Use density C, scaled pooled reading Y, K=n−1, m=K/2, M=Q_m as in [JOINT](JOINT.md) and [TRANSFER](TRANSFER.md). All calculations after reduction are in characteristic two in a splitting field. A primitive row relation through order n loses its first two coefficients in residue by [PRIMES](PRIMES.md). Its remaining coefficients kill the complete normalized fast lattice in residue, since the entire history of a normalized fast input is integral. Shift by two using fast invertibility. This is a relation through K−1, extended by a zero last coefficient through K.

In the triangular coordinates of [PREFIX](PREFIX.md), subtract a constant from the symmetric initial test c and write it as Σ a_x φ(x) where x runs over roots of M. The center polynomial of the relation, reduced modulo M, has values

    f_m(x)=a_x x M'(x),       w(x)=x² f_m(x).

Indeed the center path polynomial for φ(x) is xM(T)/(T+x) by TRANSFER §3. Thus a_x x=w(x)/√x. The map to w is injective on reductions. If c is constant the inactive mates kill all active multiples as in PREFIX §3, using the center balance. Equivalently one can use its test (2) with the center, then reflection.

Let J_n be the center operator of [LAYERS](LAYERS.md). Then for **every** F modulo M,

    Σ_x w(x) (F+J_n F)(x)/√x = 0.                                      (1)

To see necessity choose the paired amplitudes P_i from LAYERS (1) for that F, without imposing the fixed point equation. The center amplitude is zero. The radial equations alone in TRANSFER (3) are now satisfied with common sequence F/M, so choose the ordinary paths realizing those sums. In triangular coordinates the radial part cancels by the zero coefficient sum. The initial mismatch paired with φ(x) is x(F+J_n F)(x) by TRANSFER §3. This proves (1). In fact at the full order K the dimensions agree by LAYERS, so this is an isomorphism for the normalized fast relation space before imposing either the missing order or any further digit.

By LAYERS (3) the action on outputs of J at a lower level uses only inputs at that level and below. At the highest level with w nonzero, its restriction therefore satisfies the dual fixed equation for just the diagonal block. If w vanishes there, (1) reduces to the smaller system. The regular-label tests of TOWER (1) with j=0 descend too. They say Σ w(x)b(v^d)=0 for unit d, x=(v+v⁻¹)². Therefore w is constant on each highest fiber if the differences span W. At level one J is zero.

## 2. Summing out the rings

In this section n denotes the current p-power level. Write x=t+t⁻¹, y=t^k+t^(−k) on its primitive layer, k a unit. Use C_j(x)=t^j+t^(−j) and Z=C_p. A node has order h when either corresponding root of unity does. For h=p,p²,…,n/p put D=n/h. Let r be the unique even integer strictly between −D and D congruent to 2k modulo D. The top equation for w is

    w(y)=Σ_x w(x) Σ_h S_h(x,y) Σ_{ord λ=h} λ³ y/((x+λ)(y+λ)),
    S_h(x,y)= C_r(x)/C_D(x).                                            (2)

Indeed insert the interpolation of LAYERS §2 into (1). At d=2i+1, put e=d/2 modulo n. Then Q_i(x)²=C_d(x)/x, and the outer factor after dividing by √x is x C_e(x)/(x+C_e(x))². The inner factor after multiplying by √y is y C_d(y). Group by λ. Each pair of nonzero residues ±e divisible by h occurs once. The identity

    x C_e(x)/(x+C_e(x))² = 1/C_{e−1}(x)+1/C_{e+1}(x)

allows us to sum over all signed multiples e of h using just 1/C_{e+1}; e=0 contributes zero. Expand the reciprocal as Σ_j t^((e+1)j)/C_D(x) over even j strictly between −D and D. This follows by telescoping since t^(De)=1. Multiplying by C_{2e}(y) and summing over e leaves exactly j=±r by the odd geometric sum. This proves (2). Changing orientation just exchanges the two signs.

## 3. Two different traces

Write X=Z(x), Y=Z(y). The p lifts of X are obtained by multiplying t by p-th roots of unity. All belong to the primitive level. Define

    T_b(h;X,Y) = Σ_{Z(x)=X} x^b S_h(x,y),       b=1,2.                     (3)

In the sum r can be kept unchanged because lifting either t or the representative for y changes k only modulo n/p, a multiple of D. The denominator is constant, but the numerator generally changes. For b=1,2 the identity x^b=C_b(x) gives

    T_b = ( [p divides r−b] C_{r−b}(x) + [p divides r+b] C_{r+b}(x) ) / C_D(x).

The right side is independent of the lift. The term C₀ is **zero**. Missing the numerator phases would incorrectly give zero throughout.

For w constant on these fibers write v(X)=w(x). Then simultaneously

    v(Y)=Σ_X v(X) A_b(X,Y),       b=1,2,
    A_b(X,Y)=[b=2] R(X,Y) + Σ_{h≥p²} T_b(h;X,Y) Σ_{ord u=h/p} Y u^(3−b)/((X+u)(Y+u)).    (4)

For b=2 sum (2) over the y fiber. For b=1 multiply first by Y/y and sum. Both weights sum to one since Z is monic of odd degree p, with linear term one. At u=Z(λ), logarithmic differentiation of Z(T)+Y and Z'(λ)=u/λ gives

    Σ_y y/(y+λ) = Y/(Y+u),         Σ_y Y/(y+λ) = Y u/(λ(Y+u)).

The second trace kills the h=p term. The first leaves the following exceptional summand, where r is taken at h=p:

    R(X,Y)=Σ_{Z(x)=X} S_p(x,y) (t^(p−2)+t²)/(1+t^p).

Indeed for g=Q_{(p−1)/2}, the sum of λ of order p up to inversion is one by the next-to-leading coefficient. The same is true for their squares. Thus Σ λ³/(x+λ)=1+x+s x²+x³ g'(x)/g(x), s=(p−1)/2. Using xg'+s g=U_{s−1} and the Laurent expression for Q gives exactly the displayed fraction. This also shows the phase requirement 2k≡±2 for R. The order-p roots are distinct inverse pairs, not a full p-element fiber over zero.

For h≥p² sum next over the p distinct λ above each u. Their sum and sum of squares are zero, since Z contains only odd powers. Polynomial division gives

    Σ_λ λ³/(x+λ)=x² u/(X+u),       Σ_λ λ²/(x+λ)=x u/(X+u).

Now sum over x to obtain (4).

The phase condition for T_b is 2k≡±b modulo p, so A₂ preserves each class of primitive exponents modulo p up to sign and A₁ sends one class to one other by division by two. In the fixed equation for A₁ one source block determines the next along this permutation. Thus one may also bound the simultaneous nullity by the sum, over cycles, of the *minimum* A₂ fixed dimension within that cycle. For the weighted map the contribution of h=p^j has rank at most (p−1)p^(l−3)/2 on each block at l≥3. Indeed for fixed u the column as a function of X depends up to scaling on the exponent of Y modulo D up to sign. There are p^(l−j−1) possibilities in a given class, and (p−1)p^(j−2)/2 choices of u.

**Cube cancellation.** No terms of A₁ remain at level two. At level three only h=p² remains, D=p. On the allowed class r=±(p−1), so T₁=1. Each class at this level in the smaller coordinates is exactly one fiber of Z on nodes of order p². For the square of the weighted map, the sum over the intermediate class therefore contains

    Σ_Y Y/((Y+u)(Y+v)) = 0,            ord u=ord v=p.

For distinct poles use partial fractions and Σ Y/(Y+u)=1 on the fiber. For equal poles differentiate the formula for that sum before specializing. Z'(u)=0. All other factors in each term of the product are independent of Y. This proves A₁²=0, hence excludes any nonzero fixed vector. Descent and the injectivity of §1 prove the theorem, using saturation of the integral relation lattice.

## 4. The test has a genuine collision

At n=81 the unweighted compression A₂ has a nonzero fixed direction. The second compression A₁ has none. The [fixture](trace_pair.py) computes the two matrices in polynomial coordinates directly from J on every column, then independently checks (4) over the primitive cyclotomic field. This is an adversarial example against using one trace as the entire test. The hypothesis on regular labels for this tower is proved in TOWER. Its order-n conclusion concerns rank n² at n=81. The last order is still a different question. The tests above are necessary at the indicated missing-order step. They are not asserted sufficient for the existence of a relation.

**Reproduction.** In this directory run `python trace_pair.py`, `lean TowerTrace.lean`, `python trace_plate.py`, and `python test_trace.py`. Run the parent native.sh for the actual historical Rust replay of trace_pair.obl. The first matrix construction uses polynomial traces on the quotient by the primitive factor of Q₄₀. In the basis 1,Y,…,Y⁸, transposing the two column matrices gives the dual transforms on coordinate functionals. The second construction works at roots of unity modulo the irreducible Φ₈₁. It checks the image of each basis element at every smaller primitive node using (4). The relation vector 46 is encoded low bit first. After adding the identity to the two dual transforms its images are 0 and 101. The native fixture checks the attained partitions on the span of 1,2,4,46. The visual [explorer](trace.html) also supports all other nine-bit inputs. These operations test the algebraic reduction. They do not involve a fitted physical sensor.
