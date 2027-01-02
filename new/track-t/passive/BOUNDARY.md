# Rational residuals at all precisions

Throughout, use the same Cone3D links, g=0, density coordinates and twice-scaled pooled reading Y of [JOINT](JOINT.md). Orders are powers of the arena generator C. Set N=n(n+1), M=N−1 and let O retain order zero and the first n−1 bins at every order 1,…,n+1. All positive orders have zero sum. The problem is full row rank of O.

**All-digit theorem.** At every odd n≥9 there exist η omitted coordinates E of O, all of orders ≥2, and η+1 later coordinates D of the *same passive record*, such that the following rational matrix gives the residual up to invertible operations at two. Denote by P the remaining rows of O. With B the vertical stack [P;D], put

    R = E B⁻¹ [0;I],       S* = R F diag(1/2,…,1/2,1).                     (1)

Here η is precisely the possibly persistent defect of [TRANSFER](TRANSFER.md). The matrix F is a binary square matrix of odd determinant chosen in §2. R is integral at two. **Every** Smith valuation of S* is that of the reduced matrix of [RESIDUAL](RESIDUAL.md), including infinite ones. In particular

    dim ker O = 1 + η − rank S*.

The same B and F work at every digit. For any equally sized subsets of omitted and late coordinates the corresponding minor of R is the ratio of two actual N-row determinants. Replace the selected late rows of B in order with the selected omitted rows, then divide the new determinant by det B. Thus the entire higher-digit problem can be formulated over the rationals, with a common denominator, even though the proof of the initial binary choice uses a split over the 2-adics.

**Stopping theorem.** Define H in §4. It is O(n³). For *every* n≥2 one can decide the line from the original O at H binary digits. For odd n≥9 let h and a be as in §1 and put

    Q = H − h + a − η + 1.

For S* add the pivot valuations seen through q bits, charging q for each as yet unseen pivot. **If this sum reaches Q, a rational line is impossible.** If all η pivots appear, the line is proved. At most Q bits of S* suffice for a decision. This bounds the *sum* of all finite lifting delays in a positive case. The cutoff replaces the earlier O(n⁴) estimate in [CARRY](CARRY.md) and applies directly to the small residual. It does not give a uniform positive sign or nonvanishing theorem. In particular, termination for each n cannot be used to interchange the quantifier over n with a fixed finite prefix of digits.

## 1. The lattice which removes all infinite-history losses

Use the lattice Λ of states with integral-at-two outputs at every order. It contains the ordinary integral density lattice Λ₀. By the integral projector of [PRECISION](PRECISION.md), Λ splits as the direct sum of its fast and slow parts. Indeed a projector polynomial preserves integrality of every reading, and so does a limit, by closedness. An automorphism on the ordinary fast lattice induces one on the fast part of Λ by Cayley–Hamilton with unit constant term. The index of the ordinary fast lattice in the fast part of Λ is 2^(2d), where d is the binary fast loss of STAIRS, by [SHARP](SHARP.md). The fast part has denominators at most four.

The slow part has a particularly short test. Let b=max(1,v₂(n−1)−1) and choose any hot bin with w_i=1 as in [IMPULSE](IMPULSE.md). A slow state lies in Λ precisely when its value, its reduced slope and its **one curvature coordinate** at this bin are integral. These 2n readings are free integral coordinates on that summand.

To prove this, take any integral value and reduced slope. In the output coordinates of RESIDUAL choose the interior parameter by the section U/32 applied to the difference of the slope and eight times L applied to the value, dropping the last bin. Recover the exterior parameter by subtraction. All high readings are then multiples of four by RESIDUAL §2. The remaining freedom is one column with zero value and slope and high record 64W. Its curvature at the hot bin is 2^(6+b) times a unit. Dividing by this scalar gives an integral history by IMPULSE, reducing to w at order two and zero at higher orders. Adjust this column to attain any desired curvature coordinate. This proves the claim, and **every slow history integral at two is zero in residue from order three on**.

Let ν be the sum of the n−1 valuations of the reduced slope difference BD−LB in the slow notation of RESIDUAL. Then

    h = log₂[Λ:Λ₀] = 2d + v₂(n!) + 3(n−1) + ν + 6+b,
    2^a Λ ⊂ Λ₀,              a = floor(log₂ n) + 6+b.                       (2)

Indeed the slow value contributes the exterior determinant by [CUTS](CUTS.md). Use a unimodular interior complement to the primitive kernel column, then take the slope determinant and the remaining scalar in that order. For the denominator bound use U/32 and the primitive column divided by its curvature, followed by the inverse exterior sensor whose loss is at most floor(log₂ n). Switching between endpoint and diagonal coordinates has unit determinant. This also gives a direct way of computing h using only a 2n square slow matrix and the elementary overlap count.

## 2. Choose the rows and lift the missing directions

Let G be an order through which the fast rows on the fast part of Λ span its dual over the integers at two. Take G from [REPAIR](REPAIR.md). On Λ, orders 3,…,G+3 isolate every fast residue coordinate since the slow part vanishes there and shifting is an automorphism. The slow test of §1 then proves that the complete row lattice is attained by **G+3**, simultaneously at all precisions. The order here is a sufficient horizon for the integral lattice. [TAIL](TAIL.md) determines its high Smith exponents and permits a smaller a in the cutoff.

Choose slow coordinates as above, setting the hot curvature to zero for the low columns. On Λ eliminate the low readings of the fast columns by those slow columns. The slow correction of the high readings is zero modulo four. On the n(n−1) high rows the resulting fast image in residue therefore has codimension η by TRANSFER. Keep a hot bin at order two among the high pivots. Its fast row is nonzero in residue since ordinary binary fast sensors cover the zero-sum outputs at one order and the fast shift is invertible. Extend it to a basis of the fast rows of this high window. Omit the remaining η rows E. Then P is independent on Λ in residue.

Complete P to a basis B with η+1 later rows D. Orders n+2,…,n+2+G always suffice. In fact their binary annihilator on Λ is purely slow. On that summand the retained low rows and the hot bin are already a basis. If E lies entirely at order two, the shorter bound G+3 suffices by the same reasoning with orders 3,…,G+3. The code uses that bound when all omissions are at order two and checks independence. All late rows are derivative functionals, used to specify state coordinates, never appended to the rank test O.

In B coordinates ordinary elimination of the P readings leaves exactly R in (1). To fix the last binary normalization, on ker P in Λ/2Λ take η independent directions with fast part invisible on *all* early high rows and zero free slow bit. The low slow coordinates cancel the two low fast readings. The last direction has free slow bit one, with the retained high rows cancelled by the fast part. This specifies a basis since the retained fast high map is onto. Use their D readings as the columns of F, with values lifted as zeros and ones. Then R F has even first η columns. Dividing these by two gives (1).

For the all-digit comparison with RESIDUAL, first eliminate the low readings integrally, then use unit pivots on the retained high rows and fast columns. Before division the η+1 remaining columns are a basis for the exact kernel of P on Λ. The fast columns reduce to the η-dimensional subspace just specified. The free slow column has the other bit one. Changing the low section to set the hot curvature to zero alters the free coefficient only by a multiple of four on integral fast histories. Therefore the binary subspace is unchanged. Between any two such bases the change matrix has even bottom-left block. Conjugation by diag(1/2,…,1/2,1) keeps it integral with unit determinant. This proves invariance of every Smith valuation, including under the choice of lift of F. Equivalently the common enlarged lattice adds to Λ halves of lifts of exactly that binary subspace. Dividing fast columns can mix in the last column through the lifted basis change. A fast submatrix alone need not have invariant rank after division.

The determinant formula in the theorem follows by multiplying the replaced matrix by B⁻¹ on the right and expanding the untouched identity rows. The inverse and the determinant ratios are rational since all the chosen rows are actual rational readings. No assertion that the individual slow and fast spectral projectors are rational is needed.

## 3. Accounting for every higher digit

Let σ(T) be the sum of Smith valuations at two for a full-row-rank matrix T with one more column than rows. Equivalently it is the minimum valuation of the signed maximal minors. In the line case the following identity is exact:

    σ(O) = h − ℓ + σ(S*) + η − δ,        0≤ℓ≤a,   δ∈{0,1}.                (3)

Here ℓ is the least power exponent clearing the denominators of a primitive generator of the line on Λ in ordinary input coordinates. To see this, write O in a basis of Λ, then multiply on the right by the matrix expressing Λ₀ in that basis. The determinant of this matrix has valuation h. The signed cofactor column transforms by that determinant times the inverse matrix, by expansion or the adjugate identity. A primitive vector of Λ cannot lie in 2Λ₀. Thus the inverse factor changes the content by exactly −ℓ with the stated bounds. In Λ coordinates the unit pivots leave R. Multiplication by F preserves content. Passing from S* to RF multiplies each cofactor by 2^η if the last column was omitted, otherwise by 2^(η−1). This proves (3). The empty residual has σ=δ=0.

If a pivot valuation e has not appeared through q bits then its contribution to the truncated sum is q, including if e is infinite. A full rank S* would imply

    Σ min(e,q) ≤ σ(S*) ≤ H−1−h+a−η+1 < Q

by (3) and §4. Thus reaching Q certifies a genuine failure. Otherwise by digit Q all pivots must have appeared. In an adaptive lift one can stop sooner when the truncated sum already reaches Q. Taking q bits of S* requires q+1 of R. This criterion does not require separate eigenvalue tests.

## 4. A cubic height bound on the original grid

This part works for even and odd n. Let L be the least common multiple of the odd integers through 2n−1, c the odd part of binom(2n,n), and r_i=2i+1. For *every* maximal minor of O an odd common denominator divides both

    L^M (c^n L^(3n))^(n+1),           (∏ r_i)^(n(n+1)).                    (4)

The proof uses the actual coefficients. First, if all minors of a one-step matrix A have denominators dividing D away from two, the same one factor D pays for moving **any number of rows together** through A. This is Cauchy–Binet. For the stack expand along order zero, then factor A on the right out of all remaining rows at once, and iterate. A single-step bound thus enters at most n+1 times. The untransformed Y and YC are integral because each column of Y carries its radial factor. In C the row denominators divide the radial weights, each occurring n+1 times. Factoring from order two onwards only, we obtain the second denominator in (4).

For the first denominator weld the two diagonal amounts and retain their difference as in [TRANSPORT](../TRANSPORT.md). From the ordinary densities this coordinate change has only dyadic denominators. The rectangular block of the resulting generator is the sum of the radial and depth chains on amounts. The extra n rows and n columns have denominators dividing L away from two. On each fixed depth represent a radial amount column u by the polynomial Σ u_i P_i(t), here P_i is the Legendre polynomial normalized at one. This is a rational basis change. The coefficients are dyadic by the binomial formula. The inverse has odd denominators dividing L, since the coefficient on P_i of any monomial of degree below n is its integral against (2i+1)P_i/2 on [−1,1]. Integrating monomials of degree at most 2n−2 suffices. This classical orthogonality identity is only an arithmetic device.

In that basis the free radial generator acts by multiplication by 2(t−1) modulo P_n−P_{n−1}. Indeed

    2t P_i = (2i+2)P_{i+1}/r_i + 2i P_{i−1}/r_i,

and the outer reflecting wall sets P_n equal to P_{n−1}. Only the last monomial column in each depth slice needs polynomial reduction. Its odd denominator divides c by the leading coefficient of P_n. The depth operator stays integral. Thus n rectangle columns cost at most c each. The n extra columns cost L each and the n extra rows cost at most L² each after the inverse polynomial basis change. This bounds every one-step minor by the first single-step denominator in (4), via determinant expansion. Each transformed output costs at most L, and returning to ordinary densities costs no odd denominator. The original Y,C have no powers of two in their denominators, completing (4).

For the real magnitude bound conjugate C to the symmetric generator by the square roots of the site volumes. Their ratio of maximum to minimum square root is below 2√n. Exit rates are at most six even at split sites by direct inspection, so the spectrum lies in [−12,0]. Replace each positive-order power by the monic polynomial 2·3^j T_j((X+6)/6) at degree j, with T_j the Chebyshev polynomial of the first kind. This is a unipotent triangular change of the retained rows, since every preceding bin row required is present. Its sup norm on the spectrum is at most 2·3^j. Each original Y row has norm at most 2n√N. Each new row has norm at most 4nN·3^j for n≥3 by the volume ratio. For n=2 the ratio is √6 and the bound also holds. Thus Hadamard gives (4nN)^M 3^W with W=(n−1)(n+1)(n+2)/2.

Write b(x)=ceil(log₂ x) for positive integers just in this formula. Define

    H = 1 + M b(4nN) + ceil(8W/5)
        + min( (M+3n(n+1)) b(L) + n(n+1) b(c), n(n+1) b(∏ r_i) ).

Since 3⁵<2⁸, any nonzero maximal minor has valuation strictly below H. The elementary estimate log L=O(n) follows e.g. by bounding lcm(1,…,2k) by lcm(1,…,k) times binom(2k,k) and iterating up to a power of two. A prime power crossing k gives the requisite prime divisor in the binomial by the factorial valuation formula. Also c≤4^n. This proves the cubic bound. The second denominator often gives the smaller practical estimate.

## 5. Implementation and independent checks

[boundary.py](boundary.py) uses the path inverse of [CARRY](CARRY.md) to implement (1). The initial precision is a+1 bits for numerators over 2^a. In that representation every element of Λ has a representative modulo 2^(a+1), since adding an even ordinary state preserves its residue in Λ. The initial binary basis is built as follows.

* For slow columns use the ordinary slow graph of wedge.py and diagonalize just the 2n square matrix of §1. Its pivot powers divide 2^a by (2). A pivot of size 2^e gives a numerator scaled by 2^(a−e). Read the resulting columns again and invert the binary coordinate matrix. The code checks the complete expected binary high pattern.
* Ordinary off-diagonal inputs give the path image in residue. For the d hidden fast directions, make a repair through modulus four with the path solver, apply C³, then divide by four. This shift kills the slow component in residue after division. The fast parts form the missing basis directions since the two-bit repair extends to the complete history by RESIDUAL §4, and the automorphism C³ preserves the sublattice of ordinary fast inputs. The d by d comparison against the path quotient determines η.
* Choose η omitted high coordinates by testing the binary quotient, retaining the hot bin. Treat a target early reading as specified up to those η unknown entries and insert the opposite changes in the conserved last bin. Solve the quotient equations for the divided fast corrections, the missing coordinates and the slow impulse bit. The ordinary path repair supplies the remaining fast input and the two low blocks are repaired last. In the homogeneous solution there are η fast parameters and the free slow bit. The ordinary repairs have integral slow projections in the original endpoint coordinates, hence no curvature bit. Select η+1 independent rows of the later record of those homogeneous columns. Their square binary matrix is F. These last equations give a binary inverse for B on Λ.
* Starting with the late coordinate unit vectors as targets, at each step compare the current values of B with the targets. Divide their discrepancy by the current precision power, apply that same binary inverse, and add the scaled correction. Induction doubles the modulus at every step. Omitted readings give R and division as in (1) gives S*. Only η+1 inputs are evolved in this last loop. In particular it does not recompute the spectral projector to progressively higher precision.

The stored [records](boundary_records.json) give R modulo 2^(q+1) and S* modulo 2^q. All displayed column indices, bins and derivative orders start at zero. For fixed fixture sizes the path and graph setup uses bounded machine integers. For transport at modulus at most 2^30 each generator row has at most five entries and each product is below 2^60. Larger moduli use Python integers. The setup retains the size checks in carry.py and wedge.py. This is an implementation for grids fitting those checks. The mathematical algorithm permits arbitrary integer arithmetic. No claim that lifting all the way to H is economical is needed.

[check_boundary.py](check_boundary.py) checks the polynomial basis against the actual free chain and obtains [both rational entries](cramer.json) at n=15 from three independent exact full-size determinants on the v6 **amount** generator. Each row of order j is multiplied by L^j, so replacing order 17 with order 2 requires the compensating factor L^15. The column conversion to densities contributes −2n to the binary valuation of the denominator determinant. This gives h=82, and both ratios agree with all 81 computed bits. The large determinants are a check on a fixed fixture only. [Lean](Boundary.lean) checks conditional height, content, stopping and finite separation implications. The grid and integral basis arguments are hand proofs.

At 33 rings omit just order two, bin five, and take late bins zero and one at order 35. Here F is the identity. The exact residues are

    R ≡ [376,32] mod 512,            S* ≡ [188,32] mod 256.

Thus the first two digits of S* vanish. The next digit already certifies the line. For a concrete preparation with integer density differences use the actual late coordinates (u,v) multiplied by 2^15, u,v independently in {0,1,2,3}. After that common division the entire early record is zero modulo 512 except for 376u+32v at the omitted coordinate and its negative in bin 32 at the same order. This is a congruence. [Direct edge replay](boundary_fixture.py) checks the statement and the two specified late bins on the actual host. The [native program](boundary.obl) checks the resulting comparison partitions. Its last distinction at modulus 128 concerns this finite family. Exact rational readings can differ earlier. These digits are unrelated to real signal-to-noise ratios.
