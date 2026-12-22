# The Two-Rank Theorem

The [experiment](Contract.md) allows arbitrary mixed sources. Its zero-only product tests, fixed detectors, character shifts and accounting of local dimensions matter here. All claims below are for that precise model.

Let m=4ⁿ. Take complex matrices X[d,x], each of the same shape, indexed by the m offsets and m questions. Set Z[d]=X[d,0]. Write * for adjoint. Use the following tests for all indices, where s=χₓ(d+e).

    tr(X[d,x]* X[d,y]) = [x=y]
    X[d,x]* X[e,x]     = Z[d]* Z[e]
    Z[d]* X[e,x]       = X[d,x]* Z[e]
    X[d,x] X[e,x]*     = s Z[d] Z[e]*
    Z[d] X[e,x]*       = s X[d,x] Z[e]*

A triple (a,b,c) passes if

    X[0,a]* X[0,b] = Z[0]* X[0,c].

Use just one ordering. Define L by horizontally concatenating all Z[d], and R by horizontally concatenating their adjoints. Then

    β(S) = min max(rank L, rank R)

over arrays passing the common tests and the triples of S. Matrices of shape m by m suffice, or for a fixed threshold D simply use D by D and omit both rank tests. This formula uses quadratic equations only. There are no unknown detector operators, multiplication tables or irreducible representations in the optimization.

## The Pure Source Theorem

One pure source vector per offset suffices with the same local dimensions. It can preserve all calibrated moments and every product that holds on the old zero support.

By [transfer](Contract.md) restrict to the spans of the used supports, where all fixed sign detectors are Hermitian involutions. Decompose the left family and the transposed right family into irreducible orthogonal blocks. For a fixed offset d write a mixed state as a sum of outer products of subnormalized pure components, absorbing the mixture weights. Write each component as a coefficient matrix from the transposed right to the left. Each block S of such a matrix satisfies

    Aₓ S = χₓ(d) S Cₓᵀ.

If S is nonzero then SS* and S*S commute with the corresponding irreducible families. They are scalar, so S is a multiple of a unitary between equal-size blocks. For each block pair choose one such nonzero S if it exists. Rescale it so its squared Frobenius norm is the total squared norm of the original components on that pair. Put these blocks into one coefficient matrix Z[d]. The block norms sum in squares to one. Every vector so obtained satisfies transfer. Correlations of the fixed detectors are sums of the individual block-pair contributions because both families are block diagonal. On each pair these contributions depend only on the squared norm and the normalized left trace, by transfer. Thus the new pure state has the same correlations. At offset zero every previously occupied pair already satisfies the required products on its left block by projecting the product equation against a nonzero, invertible block. The constructed vector retains them. No shared randomness or unused purifying station has been added.

## From the device to the array

Set X[d,x]=AₓZ[d]=χₓ(d) Z[d] Cₓᵀ. The calibration moments give Frobenius orthonormality and the involutions give all four matrix identities. At zero, AₐAᵦ=A_c on the used support gives the triple equality. The two concatenation ranks fit in the original dimensions.

## From the array to the device

For any two matrices M,N of the same shape satisfying M*M=N*N and M*N=N*M, the operation exchanging their columns in pairs is an isometry on the column span of [M N]. Indeed the column Gram matrix is invariant under this permutation, so every zero combination maps to zero. It squares to identity. Extend by identity on the orthogonal complement to get a Hermitian involution.

Apply the exchange first to M=L and N the concatenation of X[d,x] for fixed x. Then apply it to M=R and N the concatenation of χₓ(d) X[d,x]*. The four matrix tests are exactly the two Gram identities on each side. The resulting operators obey AₓZ[d]=X[d,x]=χₓ(d) Z[d] Cₓᵀ with Cₓ the transpose of the right exchange. For x=0 take identity. The second exchange shows each X[d,x] has columns contained in the column space of Z[d]. The first gives the corresponding fact for adjoints. Thus the spans priced by L,R suffice and both exchanges preserve the respective offset supports. The normalized vectors Z[d] give the desired correlations by Frobenius orthonormality and transfer.

For the triple, Z[0]* annihilates (AₐAᵦ−A_c)Z[0], whose columns lie in the range of Z[0]. The difference therefore vanishes there. Taking adjoints on this invariant support gives commutation and the joint spectral test. The proof needs no invertibility on unused space. Character profiles give β≤m, justifying the dimension cap.

## The Finite Grid Theorem

Here is an explicit terminating arithmetic reduction. It is a worst-case existence bound. Its scale is prohibitive even for small quantum devices. The practical checks use exact support families or explicit arrays.

At a fixed integer budget D work on the box of real and imaginary entries of the m² matrices of shape D by D. Exact solutions have all coordinates in [−1,1] by normalization. Put

    k = 2m²D²,   d = 4,   H = 2^16 m^4 D^8.

Let P₀ be the sum of the squares of real and imaginary residuals of the common tests. Let Pₜ be the same for a triple t. For any subset S, P=P₀+Σ_{t in S} Pₜ is nonnegative, has integer coefficients, degree at most d and sum of absolute coefficients at most H. For example there are at most 12m³D² real scalar residuals including the triples. Each has coefficient sum at most 4D²+1 by expanding complex products. Squaring and summing fits H.

### A separation bound, with proof

For any such polynomial a positive minimum δ on the box is at least 1/B, where

    h = H (dH)^(d(k+1)),    B = (1+h)^((d+1)^k).

To see this, minimize P + Σᵢ xᵢ^(d+2)/((d+2)u) for positive integers u tending to infinity. The values of P at the minimizers tend to δ by uniform convergence. Pass to a subsequence whose minimizers lie on the relative interior of the same face. Substitute its fixed coordinates ±1, leaving l free coordinates. The norm bound still holds. On a vertex the claim follows from integrality. Otherwise stationary points satisfy

    xᵢ^(d+1) = −u ∂ᵢP.

Use the list of N=(d+1)^l monomials whose exponents are all at most d. Multiply each by P and repeatedly apply the displayed substitution wherever an exponent is too high, choosing the first eligible coordinate. Every branch lowers total degree, which starts at most d(l+1). This creates a matrix M(u) of integer polynomials with row coefficient sums at most h. At a stationary point, evaluation of the monomial list yields a nonzero eigenvector with eigenvalue P(x). This argument needs no uniqueness of polynomial reduction.

The determinant det(yI−M(u)) is monic in y, hence nonzero, with total coefficient sum bounded by (1+h)^N by expanding over rows. Divide by its highest power of u and pass to the subsequence limit. The leading coefficient in u is a nonzero integer polynomial in y vanishing at δ. Remove any factor that is a power of y. Its constant term has absolute value at least one. If 0<δ≤1 all other terms together have absolute value at most Bδ. Hence δ≥1/B. The case δ>1 is immediate.

### Getting a discrete table of costs and records

Let U be the available triples and b=1+|U|. Use any integer grid denominator N≥2BbdH. Round each coordinate of an exact solution to a grid point within 1/N. On the box a degree-d polynomial of coefficient sum H changes by at most dH/N, by telescoping monomials. Keep grid points with P₀≤1/(2Bb). At each retained point record a mask containing exactly those t with Pₜ≤1/(2Bb).

Every exact support is contained in a recorded mask by rounding. Every recorded mask is simultaneously feasible, since the sum of its residuals there is at most 1/(2B), below any possible positive minimum. Thus the downward family generated by these integer masks equals the true feasible family. An individual approximate point need not itself be an exact device.

[tensor.py](tensor.py) uses a power-of-two upper bound on B, exact Gaussian integer arithmetic and the fourth power of the scale to compare residuals. The reference iterator describes the finite enumeration. Its integers and its running time exceed available resources in general. No grid enumeration is claimed in [the replay](replay.log). The tested device arrays instead use a common scale with integer square, and require zero residual. The 26-triple example uses two separate eight-dimensional blocks, an independently checked signed permutation at zero and the native shifted Pauli block at other offsets.

The [record theorem](README.md) now obtains both cost and future equivalence from the masks. The construction is intrinsic to the question labels, the offsets and the selected relationships. No assumption of central commutators, Pauli optimality, dyadic dimension or a common occupied support is needed.
