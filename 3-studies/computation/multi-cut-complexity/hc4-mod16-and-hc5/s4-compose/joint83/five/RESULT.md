# A common lift for every rank-five pattern

Use the centered raw coordinates and normalized first three pairs of [the preceding study](../../deficient/rank4/FIVE.md). V is the span of one and the six operand functions on the 32 cells. Fix the five raw linear forms once. Write h for the centered exterior operands and brackets for parity against the last 28 graph factors alone in the invertible formal operand chart. Their parity is one. As in the previous proof the two remaining indicators are a+α and b+β with a in τ+V, b in Y+V, α and β constant linear combinations of h. Put D=[αβ] and p=ab+D. Define

    W = pV + aV + bV + V.

All second and third brackets are V-valued. For any four centered exterior linear readings the fourth bracket differs from the sum of three products of pair brackets by an element of V. Indeed by multilinearity it suffices to take individual operands. A repeat reduces the fourth moment to degree at most three, and the two equal pair products cancel while a diagonal centered pair has zero mean. Four distinct gates give constants by determinant replacement. For distinct operands with a same-gate pair, replace the pair by its V-valued mean plus a fixed linear combination of centered operands using the graph equation. The remaining third moment is in V. The omitted two products of cross-gate pairs are constant. This includes the case of two disjoint same-gate pairs.

Write the raw coordinate z_i=L_i+r_i with L_i in V and r_i a fixed linear combination of h. Put M_i=[βr_i], N_i=[αr_i], P_i=[αβr_i]. The cell sums S and Q of raw bits and products on the actual target obey

    S_i = p L_i + a M_i + b N_i + P_i
    Q_ij = p L_i L_j + L_i(a M_j + b N_j + P_j)
           + L_j(a M_i + b N_i + P_i) + M_i N_j + M_j N_i  modulo W.

This follows by expanding the indicators. In particular ab[r_i r_j] plus D[r_i r_j] belongs to pV. Therefore every λ annihilating W demands the same lift of the columns S to the 28 coefficients of L,M,N,P. The pullback of the second displayed form against λ must equal E[λ zzᵀ]. With λ quadratic this last array uses only the real mod-32 fourth-order data and lower moments.

## Finite reduction

We enumerated all 128² choices for a,b in each of 74 representatives and retained those for which ab has odd mass and zero raw-coordinate sums. D cannot change either because V has degree ≤3 on five bits. All 128 D were allowed regardless of attainability. In total there are 61,440 admissible a,b pairs in the 49 remaining patterns, hence 7,864,320 choices.

1. In 7,471,104 choices a nonzero quadratic λ of weight eight annihilates VV, τV, YV and abV. The corresponding pulled-back form has rank ≤4. Consequently Eλ=0, E[λz]=0 and rank E[λzzᵀ]≤4. A weight-eight quadratic on five bits is an affine three-plane indicator. One can also check this by enumerating the 32 cells. This branch includes every lift of 35 patterns and seven eighths of each other pattern.
2. Of the other 393,216 choices, 263,168 still have a nonzero quadratic λ annihilating W, so the same general pullback formula applies.
3. In all 130,048 remaining choices W has dimension 28. The first displayed equation fixes the lift uniquely whenever it is feasible. The second equation can then be checked on a basis of W-perp, possibly requiring higher moments than mod 32. The test for this branch is that W plus the self-dual quadratic space spans all 32 functions.

[cond.py](cond.py) computes the initial annihilator via the degree-two space, which is self-dual since products have degree ≤4 on five bits and dimension is 16. [plane.cpp](plane.cpp) intersects it with the annihilator of abV and filters weight eight. As λ annihilates VV the P rows and all plain VV blocks disappear. The resulting matrix in L,M,N has upper blocks p,a,b with pairing against λ on products of V generators and zero lower-right block. Constant generators give zero, leaving 18 coordinates. [plane.log](plane.log) gives representative ID, pair count, minimum candidate count, minimum and maximum of best ranks among hits, misses and rank tallies. [unique.cpp](unique.cpp) checks every missed case for the third branch in [unique.log](unique.log). These are counts over coefficient choices, not embeddings.

## A collision on the actual target

[hit.py](hit.py) verifies that λ=(1+z₀)(1+z₁) has Eλ=0, E[λz]=0 and rank E[λzzᵀ]=2, with only the symmetric entries (24,28) and (28,24) set. Thus a low-rank condition alone does not suffice. XOR the target by the face supported on axes 0,1,24,28. Every moment through degree three is preserved, while the pair entry flips. On this two-target domain the old record fails to determine that reading. One additional bit is necessary and sufficient, obtained by returning the pair entry. This face construction makes no Walsh congruence claim. [example.json](example.json) contains the pinned Boolean and repair evaluations. The [Lean file](Probe.lean) checks elementary cancellation, abstract injectivity and the binary recovery collision. The common pullback proof is written, and the census is executable rather than kernel checked. This reduction does not exclude the arbitrary embeddings.

## Fixed codes determine both indicators

In the inverse operand chart the product yⱼ has an affine expression in the 62 formal operand coordinates. Restrict it to the first six coordinates, putting every *centered* exterior coordinate at zero. Its six coefficients are the directed table, reading the opposite bit of each pair, with its diagonal bits before the swap equal to one plus the corresponding operand means. This is the one-row replacement identity. The exterior coordinates are centered by the same means in the conditional bracket as in the full chart. Indeed the one-row replacement on an exterior operand depends only on its own diagonal coefficient. The local affine expression therefore has mean E[yⱼ] under p. This fixes its constant too. Write the result as Ylocalⱼ. The actual indicators are

    a = 1 + τ + Ylocalⱼ     where τ = yⱼ for j in {1,2}
    b = 1 + Y + Ylocal₃.

[chart.cpp](chart.cpp) tries every local cell chart from the 7,864,320 possibilities above. It checks the accepted means, the 26 centered no-pair minors, the raw relation, and both indicator coefficient identities. In every case there is exactly one code. Requiring that the five local pair rows E[xᵢ S] can have rank five then leaves 5,406,720 possibilities and all 49 patterns. This requirement follows from the full rank of the target raw pair matrix, since x consists of independent raw directions. [chart.log](chart.log) columns give pattern, starting charts, both indicator means equal one, some matching minors, compatible codes counted with multiplicity, charts with some compatible code and charts also passing rank five. Thus local code matching alone yields no further exclusion.

## Removing the unknown moments of order five and higher

Use the raw moments E through order four only, a subset of the normalized Walsh mod-32 data. The moment transform on five bits determines p up to its constant function. It determines each Sᵢ up to an arbitrary affine function. This follows either by inversion or by orthogonality against all polynomials through degree four and three respectively. Try both p, and add the six affine generators to W with zero rows and columns in each pullback matrix. This relaxes constraints between columns but cannot lose a genuine solution. Each λ annihilating W with degree at most two still uses exactly E through order four in the test E[λ zzᵀ].

For a λ annihilating VV, τV, YV and pV, the joint equations even reduce to

    E[λ zᵢ zⱼ] = Σcells λ (p Lᵢ Lⱼ + Lᵢ Sⱼ + Lⱼ Sᵢ).

Indeed the M N and L P terms lie in VV. The S ambiguity also drops out because the raw affine space is contained in V plus τ. Constants in each L do not matter since λ annihilates pV and S. Thus six coefficients per raw column suffice, with p Lᵢ + Sᵢ in aV+bV+V+Aff. One choice must work simultaneously on this entire space of λ. The remaining λ outside these hypotheses may need the full lift.

For each weight-eight λ above let G be the alternating pullback on L,M,N after dropping constants and P. Let K be the projected kernel of the map to S modulo affine functions. If K is isotropic under G, the unknown corrections to particular lifts solve linear equations for this λ. If K is in the radical, every lift predicts the same pair matrix. [pressure.cpp](pressure.cpp) tests the kernel by carrying the L,M,N coefficients through elimination. The λ do not depend on the D choice because D is in V. Of 5,406,720 admissible coefficient charts, 5,234,688 have such a λ, 5,233,856 have at least one with isotropic kernel, and 4,680,512 have at least one with radical kernel. In 5,221,680 charts there is a nonempty set of such λ and all of them give linear systems sharing their unknowns. These are sufficient criteria, and they do not count target embeddings. [pressure.log](pressure.log) columns after the pattern give the rank-five count, nonempty, some radical, some isotropic, all radical and nonempty, all isotropic and nonempty, total isotropic tests, total tests, and histogram by positive number of λ.

## The 254 supplied rank-five coordinate rows

[projected.py](projected.py) takes the rank-five rows of ../pass83.txt as given. These are ordered coordinate embeddings with an assigned code, after the earlier screening and symmetry reduction. The screening itself need not depend only on mod 32. The new rejection of each supplied row uses only moments through order four. The unknown high moments are zeroed before inversion and their entire ambiguity allowed as above. Of 508 branches after trying both p, four fail D in V, 36 fail S in W+Aff, and the remaining 468 have a weight-eight quadratic λ with a forced wrong pair entry. Thus all 254 fail. [coordinate.py](coordinate.py) separately uses the full local p,S data and obtains the same split on its 254 rows.

For each surviving first-order branch, take any particular lifts hᵢ and kernel basis K. In all 468 cases the chosen λ gives zero on K against K and all hᵢ. Thus hᵢᵀG hⱼ is unchanged by every correction, and it disagrees with one actual E[λ zᵢ zⱼ]. In 460 branches the entire predicted matrix is zero. [projected.json](projected.json) records the source row and two certificates. D and S give a separating mask and offending value with odd intersection. Q gives λ, tested raw indices, actual bit, lists G(K,hᵢ) and (K,hⱼ), ranks of predicted, actual and discrepancy matrices, and raw monomial masks for λ. In the cross table of the two lists all dot products are zero except possibly the last against last, which is opposite the actual bit. [controlcoord.py](controlcoord.py) also checked all 277 centered eight-input controls from the prior generator using the true code and solving the simultaneous constraints on every annihilator of W. All pass.

[Projected.lean](Projected.lean) checks all 842 distinct scalar parity products extracted by [certify.py](certify.py) from these certificates and the elementary impossibility of repairing a wrong bit by summing zero corrections. It uses the guarded crossing identity. [projected-lean.log](projected-lean.log) has only standard axioms. The extraction, moment computation, elimination, census and proof linking the formal chart to the data remain executable or written. No general exclusion for non-coordinate embeddings follows. Run `bash replay-coordinate.sh` here with the supplied pass83 ledger and shared read-only cache to repeat the tests.
