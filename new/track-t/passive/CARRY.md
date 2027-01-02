# Exact closure by successive repairs

For every n≥2, on the original passive host, set K=n−1, N=n(n+1). Use the density convention in JOINT with integral sensor Y, and let O be the matrix of orders zero through n+1 with the conserved bin removed after order zero. Its shape is (N−1) by N. This note gives an exact decision procedure, with the size dependent obstruction exposed at each step. It does **not** prove a universal positive answer.

## 1. The residual at odd sizes

For odd n, let η=η₀ computed by [TRANSFER](TRANSFER.md). Over the 2-adic field the entire staircase is equivalent to row independence of a residual with just **η rows and η+1 columns**. The following construction specifies which residual. One can measure the unrepaired integral failure using η before lifting anything.

Write the fast columns in units dual to the complete fast row lattice. These are integral output columns at every order. On this system choose nK−η independent high rows modulo two from orders 2 through n+1 and corresponding unit pivot columns. Use these pivots to eliminate the fast pivot columns from the low rows and from the other high rows. On the normalized slow basis of PRIMES, the selected high rows have entries divisible by 64. Thus the remaining low rows on the slow columns admit 2n−1 pivots by PRIMES, after dividing the slope by eight. The low rows may have nonintegral entries on the remaining fast columns after division. All further elimination is over the field. Use these slow pivots to remove the chosen slow columns from the remaining high rows. The η+1 columns left are η unselected fast columns and one slow column. The residual has rank η exactly when O has rank N−1. This also explains why testing the high determinant by itself can be too strong.

## 2. A path solver for both parities

The implementation [carry.py](carry.py) works directly with the original host, independent of the slow projector, the polynomial obstruction and any choice of splitting field. It avoids forming O for the certificate. Over the binary field let T_i be the direct sum of the two reflecting paths on row i, of lengths i and K−i, ordered from the outside. The fast matrix on all off-diagonal inputs is T, with diagonal coordinates zero. Let A map these inputs to the n high blocks. These are the binary readings of the state after applying T². The other 2n input directions are the constant half-rows, which have no high readings.

Write y_j for the target high blocks, with y₀ at original order two. Restore the last bin by zero sum. By STAIRS the radial sums of the shifted inputs must have the form

    m_i^j = f_i^j + c_j   (0≤j<K),
    f^j = y_j + z^j,      D_depth z^j=y_{j+1},    z₀^j=0.

The z solve uses two cumulative sums. At each row form the K by K matrix O_i whose j-th row is 1ᵀ T_i^j. Choose a right inverse J_i on its image, a basis U_i of its kernel and a left kernel basis V_i. The kernel dimensions are s_i as in STAIRS by the simple path nodes. The only remaining unknowns are the K common coefficients c and s_i coefficients a_i at each path. They obey

    V_i (f_i+c)=0,      x_i=J_i(f_i+c)+U_i a_i,
    Σ_i insert_i(x_i)=y₀+f⁰+c₀ 1.

Here insert restores the missing diagonal zero and places the right path in depth order. Drop the last coordinate of the final equation. It follows by summation once the path checks pass. The pooled recursion proves sufficiency, so this square system of order K+Σ s_i is exact. Its kernel maps bijectively to ker A by applying T_i⁻². Let d be this nullity. The nonzero binary high pivots number nK−d. The remaining number of columns is 2n+d, including the constant half-rows. Both reduced widths are O(n τ(n)) by the odd divisor count in STAIRS. No rank claim depends on a floating tolerance.

The same system supplies a linear repair for a requested high record. Apply the fixed right inverses even on inconsistent data. Its left kernel tests return a d-vector with kernel exactly im A. For a consistent target the specified repair reproduces the target. For an inconsistent target the remaining high discrepancy depends linearly only on those d test bits, by subtraction of two consistent solutions for the difference. Subtract the entire reading of the repair, including both low blocks. The low discrepancy and these d tests now give coordinates on the output modulo the readings of the nK−d chosen path pivots. This follows because the repair picks a linear section on im A. In particular retaining both low readings is essential.

## 3. The closure invariant

Start with the constant half-rows and the lifted binary kernel of A. At stage j each current column has record divisible by 2^j. Divide its record by 2^j in residue. Subtract the path repair above, adding 2^j times its binary input representative to the current input. For each earlier pivot of valuation e<j use its stored column times 2^(j−e) to remove its leading reading from the new residue in the quotient. Then select independent remaining readings and pass a basis of their coefficient kernel to the next stage. A zero quotient discrepancy after these operations means zero full discrepancy, since the high residual after path repair is a linear function of the d tests. Earlier pivots are themselves stored after path repair.

Inductively the implicit path pivots, stored input columns and current columns form an integral basis. One detail at stage zero is that constant half-rows and the binary kernel already have zero high reading, so no path repair changes them there. At later stages corrections by strictly earlier pivots have even coefficients. Within a stage the selected standard coordinates and the lifted coefficient kernel form a unit change of basis. The leading readings divided by their pivot powers are independent modulo two. Consequently the counts are precisely the multiplicities of the successive Smith valuations. Equivalently, at each stage the number of unselected columns is the dimension of the reductions of inputs invisible at the new precision. With one column left the rational kernel is a line by the row count. [JOINT](JOINT.md) then supplies the last rung. The computation uses the same state for the entire record.

For completeness there is a finite negative stopping rule in arbitrary precision. Put L=lcm(1,3,…,2n−1). Clearing denominators by L^j at each order leaves the binary valuations unchanged. The generator has absolute row sum at most 16 by the doubled diagonal rates. Hence each cleared row has Euclidean length at most B=2n N (16L)^(n+1). Every nonzero maximal minor has absolute value ≤B^(N−1) by Hadamard. If at precision b with 2^b>B^(N−1) at least two inputs still survive in residue, all maximal minors vanish, since otherwise the sum of their Smith valuations is at least b. Thus using arbitrarily large integers this is a terminating criterion at any given n. The finite examples use 64-bit arrays with an explicit bound on unreduced products, and stop only on a positive certificate. No uniform short precision is assumed.

## 4. Independent checks and a native comparison

[carry.json](carry.json) records the reduced widths and the pivot counts beyond the implicit path pivots. The code compares every Smith multiplicity with direct small host stacks for 3≤n≤13. Larger fixtures use the path solver. For example at n=105 there are 11,130 states. The path system has size 344. The 10,732 implicit pivots leave 398 columns and 397 further pivots. The last of those occurs at valuation ten. At n=64 the last occurs at valuation eighteen. None of these valuations is a real noise threshold.

At n=25 two directions have valuation eight and one has valuation seven. Double the latter and use all three modulo 512. [lastbits.py](lastbits.py) computes their trajectories independently by currents across the host links. Use densities 512·ones + Xb for the three binary choices b, with the nonnegative lifts X in [lastbits_data.json](lastbits_data.json). Subtract the stationary baseline. Modulo 512 the 8 preparations have 1, 2 and 8 distinct pooled records through orders 24, 25 and 26. The bit of weight 256 in bin 16 at order 25 and bins 21 and 16 at order 26 returns the three preparation bits. Modulo 256 the entire selected stack is tied. The true rational records can separate earlier.

The original interpreter checks [nine attained judgments](lastbits.json) from [lastbits.obl](lastbits.obl). The arithmetic, ideal extraction of derivative coefficients and supplied modular comparison take place outside that interpreter. No auxiliary control, reset or added physical observation is involved.
