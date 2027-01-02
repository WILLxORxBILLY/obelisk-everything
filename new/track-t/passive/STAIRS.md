# Passive staircase · arithmetic prefix and the final rank test

Use the [same hypotheses](JOINT.md), and write N=n(n+1), K=n−1. Let

    b = largest odd divisor of n,     s_i=(gcd(2i+1,n)−1)/2.
    d = Σ_{i=0}^{n−1} s_i − (b−1)/2.

**Theorem.** For odd n≥3, let p be its smallest prime factor. The exact rank is n+k(n−1) through

    k = n − (n/p−1)/2.

In particular this reaches order n for **every odd prime**. At order n for arbitrary odd n the rank is at least n²−d. For even n it is at least n²−d−(n−1)−(n/2−1). These bounds hold over the rationals with the original passive sensor. They concern cumulative derivatives, all from a single initial state.

At order n the remaining dimension is at most n+d for odd n and n+d+(n−1)+(n/2−1) for even n. By [joint observability](JOINT.md), every further block adds at least one row until saturation. The dimension bound is O(n τ(n)), with τ the divisor count, since

    2 Σ s_i = n Σ_{l|b, l>1} φ(l)/l

by counting odd multiples and using the totient sum identity. This gives an all-size saturation bound far smaller asymptotically than the state count. It does **not** give the sharp conjectured n+2.

## 1. Two invariant subspaces in the residue calculation

Work with densities and multiply the reading by two after the common link and volume scaling. The matrices are integral at 2. Any independent rows after reduction are independent in characteristic zero. We use only the first residue layer here. This reduction does not test disjointness of the two sheet spectra.

In characteristic two every radial step and every departure from a diagonal is zero. The state space is the direct sum of two invariant spaces.

* The 2n-dimensional zero-rate space consists of constant densities along each half-row. A sensor test vector p evaluated on row i of E gives (i+1)p_i+Σ_{j<i}p_j, and on I gives (n−i)p_i+Σ_{j>i}p_j. Successive differences are (i+1)(p_i+p_{i−1}) and (n−i+1)(p_i+p_{i−1}). With the outer tests p₀ and p_K, these span rank n for odd n and n/2+1 for even n. Every positive order vanishes on this space.
* On the nK-dimensional complement all diagonal densities are zero. Row i consists of two independent depth paths of lengths i and K−i. Each reflects at the outside and has zero at i. Their generators are invertible since Q_l(0)=1 in characteristic two, with Q as in [UNIT](UNIT.md). Call the map on the complement T. Let m and y be its radial sums and its pooled reading (twice the original in the chosen scaling). With D the reflecting second-difference matrix in depth,

      y T = D (y + m).

  Indeed extending each path by zeros introduces one missing depth flux at its diagonal, which equals the change of its row sum in characteristic two. The two copies cancel in the pooled derivative. The kernel of D is the constants, by first differences.

Consequently the rank through order k≥1 is at least the first rank plus that of k consecutive fast blocks starting at zero, since T is invertible and the actual positive blocks start at one. At odd n this is equality in the residue calculation.

## 2. A polynomial description of all fast row dependencies

For the fast blocks through degree L≤K, quotient out conservation at each order. A linear combination is equivalently

    cᵀ y + Σ_{j=0}^{L−1} (f^j)ᵀ m T^j,

where c is taken modulo constants and f_i(X)=Σ f_i^j X^j satisfy Σ_i f_i=0. This change of variables is triangular. At each positive order its leading coefficient map is D from vectors modulo constants onto the sum-zero hyperplane.

Each Q_l has l distinct roots in the algebraic closure, as seen from the odd (2l+1)-st roots of unity paired by inversion and excluding 1. On a row path of length l, applying the functional to an eigenvector at root ξ therefore prescribes f_i(ξ). Specifically the eigenvector has entries Q_j(ξ) from the reflecting end to just before i. Its sum is nonzero since ξ times that sum is the last entry. Divide the contribution of cᵀy by that sum to obtain the prescribed value. These tests are necessary and sufficient since the paths have simple spectrum individually.

For row i the two sets of nodes overlap at precisely s_i values by the odd-root parametrization. Thus at fixed c, f_i is unique modulo

    H_i = lcm(Q_i,Q_{K−i}),          deg H_i=K−s_i.

At any overlap ξ, the two prescriptions agree iff cᵀφ(ξ)=0, where φ_j=Q_j(ξ) on the whole depth interval. Indeed the left and right path eigenvectors are its two restrictions with a zero at i. They have equal nonzero sums since φ is a nonzero-rate reflecting eigenvector and has total zero. Here ξ comes from a root of unity whose order divides n, so φ is symmetric. All (b−1)/2 such distinct nonzero values occur, for instance at i=(b−1)/2. The resulting conditions on c are independent since the φ are eigenvectors at distinct rates. This already bounds the fast nullity at L=K by K−(b−1)/2+Σ s_i. Together with §1 this proves the even-n bound.

## 3. Odd length removes the central ambiguity

Let n=2m+1. At the central row all m nodes overlap. The vectors φ span the symmetric vectors with center zero, by dimension and independence. Therefore c itself is symmetric. The prescribed values on reflected rows i and K−i are identical under the reflection of each path. Hence f_i+f_{K−i} is divisible by H_i. For i<m the largest s_i equals (n/p−1)/2. If L≤K−(n/p−1)/2 every such sum is zero by degree. Since Σ f_i=0, this forces f_m=0. On the central left path the c test must therefore vanish at every eigenvector. Its coefficients are c_j+c_m, j<m. Hence c is constant. All remaining f_i vanish by their degrees. The positive orders 1 through L+1 contribute exactly (L+1)K rows. Adding the zero-order tests gives the prefix claimed above.

At L=K, in fact the **exact fast nullity in characteristic two** is d=2Σ_{i<m}s_i. Record for every i<m the multiple f_i+f_{K−i} of H_i (s_i parameters). Their sum determines f_m. Testing the central path determines c modulo constants uniquely, hence fixes the values of f_i modulo H_i. Each f_i for i<m now has at most s_i free coefficients. Conversely arbitrary choices of the recorded multiples give f_m, then a symmetric c by the invertible central path test. All overlap conditions hold by symmetry, so interpolation produces f_i, and its reflected mate is obtained by adding the specified multiple. This proves equality. In particular trying to certify the last orders by this residue rank alone loses genuine rows already at n=9. No rank failure over the rationals follows.

## 4. What remains at the last two rungs

Let B be a rational basis of the kernel through order n. Its column count is bounded above as above and below by n. The full staircase is now equivalent to just

    dim B = n,       rank(R L^{n+1} B) = n−1.

The upper bound per positive order is n−1. Those two equalities force maximal growth at every order through n+1. The single surviving line must be detected at n+2 by JOINT, since otherwise the kernel would be invariant. For odd primes only the second test remains. For other n one can start from pivot columns of the residue calculation. Solve the lifted pivot equations over the rationals and restrict the remaining equations to that small parameter space. This is a constructive reduction. It makes no assumption that every residual test passes.
