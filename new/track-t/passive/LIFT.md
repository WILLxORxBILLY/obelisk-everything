# Complementary depth paths and a two-block test

The following reduction uses only the original passive generator. The high and low blocks are derivative orders in the **same record**. The state changes below are column operations on the measurement matrix.

## Exact criterion at odd primes

Let n=2m+1 be prime and K=n−1. Use density coordinates and the integral reading of [STAIRS](STAIRS.md). Keep the initial n rows and all but the last bin at each positive order. Denote orders 0,1 by B and orders 2,…,n+1 by A. Order the columns by off-diagonal sites F and diagonal sites Z. Then

    A_F is invertible over the 2-adic integers,
    C = B_Z − B_F A_F⁻¹ A_Z     has 2n−1 rows and 2n columns.

Indeed the off-diagonal space is invariant in residue. Its order-zero through K map is invertible by STAIRS and shifting by two multiplies by the invertible T² there. This proves the first assertion, so block substitution shows the full staircase is equivalent to C having full row rank, using [JOINT](JOINT.md) for the final step. In particular there is an explicit rational basis for the nullspace of the high blocks. The test involves no eigensolver or choice of action.

## Binary inverse without constructing the large square matrix

Work in residue. Write Y⁰,…,Yᴷ for the complete bin vectors in A, recovering the dropped bin by conservation. These are the readings of the fast state after two steps. By STAIRS,

    D(m^j + Y^j) = Y^{j+1}.

Here m^j denotes the radial sums of the state after j more steps. Solve with two prefix sums and remove the central value to get f_i^j=m_i^j+m_m^j for 0≤j<K. Fold i with K−i by reversing the depth coordinate. Their combined two paths have lengths i and K−i. The K values f_i^j+f_{K−i}^j determine these paths uniquely for i<m, by disjointness of their two Q node sets and nonvanishing of the path sum on each eigenvector. These are just K-dimensional path solves.

Fold the bin vector Y⁰+f⁰ and subtract those combined paths' depth contributions. What remains on the first m sites is the sum of the two reflected central half-rows. Propagate it on the length-m path. Its sums are m_m^j, so every m_i^j is now known. Repeat the path solves separately for each noncentral row. Subtracting their individual depth contributions from Y⁰+m⁰ gives the central sites separately. Finally invert T² row by row. This is a constructive inverse to A_F modulo 2.

[lift.py](lift.py) starts with the identity matrix on Z and adds off-diagonal corrections in bits. If A X≡0 modulo 2^j, add 2^j times the binary inverse applied to the residual A X / 2^j modulo 2. At each step it checks the congruence using the host links. After p steps B X equals C modulo 2^p. The final small Smith computation only needs each pivot valuation to be below p. The sum of valuations can greatly exceed p. Indeed modular elementary operations lift to invertible integral ones, and a diagonal minor with pivot valuations below p stays nonsingular after perturbations divisible by 2^p, by dividing each row by its pivot. This test works on an exact residue, without a condition-number threshold.

## A sufficient test that sometimes needs no high-block coefficients

Write the generator, now with Z first, as [U V / W T]. The top blocks are even, T invertible in residue. There is an invariant graph with columns [I / X], where

    W+T X=X G,    G=U+V X.

Solve by lifting one bit at a time, since the linear correction in residue is just T. [wedge.py](wedge.py) uses the inverse of the depth second difference, whose entries are minus the minimum distances of the two cells to the Dirichlet end. Its iteration adds that inverse times XG−W−TX. In residue the path inverse is exact, so each step gains at least one bit. G is even. Let S be the reading on the graph. Write S' for its first n−1 rows. Form

    L = [S ; S'G],                  r=2n−1,
    M = [L ; S'G²/2 ; … ; S'G^{n+1}/2].

The brackets here indicate vertical concatenation. If the smallest valuation of an r-row minor is finite for L and unchanged for M, the full staircase follows. In fact using the graph columns in place of Z leaves the high-block residual C exactly unchanged. Therefore C is L plus an integral combination of the higher rows S'G^j. In the exterior product of its r rows, every correction has at least one extra factor two relative to the least minor valuation for M. A leading minor of L survives. The least valuation for a given size is the sum of the first elementary-divisor valuations, by invertible row and column operations. This argument gives a sufficient test only.

## Verification and boundary of the result

[wedge.json](wedge.json) contains the small elementary-divisor lists for odd primes through 53. At 41 and 43 the comparison fails, even though [lift.json](lift.json) verifies the full staircase in both cases. In particular a proof that discards the actual high-block coefficients using this sufficient condition for every prime is impossible. The direct lift also independently checks 3 and 7. Together these are exact full-staircase certificates for every odd prime through 53. The remaining all-size question is the rank of the actual residual, including for arbitrary primes, plus the composite surplus explained in STAIRS. The finite tests give no counterexample to the proposed formula.

The finite programs use p=14 and signed 64-bit integer intermediates. In the graph calculation products use reduced factors, at most N summands and modulus at most 2^(p+2). The depth inverse entries are at most n. The lift keeps binary solves separate from the integral link updates. The displayed size assertions and n≤53 leave ample room for each product, including a two-step low-row evaluation. For a different size or precision these implementation bounds must be checked again. The binary inverse needs O(n) path factorizations of size O(n), then O(n) path applications to 2n right-hand sides and n sparse transport steps per bit. A dense path implementation costs O((1+p)n⁴) bounded-word operations and O(n³) stored words for the tested precision. Constructing the host, reads, lifts, sparse products and final small solve are included in this order bound. No measured speedup is asserted.
