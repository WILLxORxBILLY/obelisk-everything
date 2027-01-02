# 36.2 · A complete fourth-copy comparison

## What is forced

For the isometry and product equations of [Report 35](../report-35/01-bound.md) we construct all invariant tests of squared absolute values through degree eight. We need 502 homogeneous coordinates before normalization. Every exclusion uses the unrestricted equations. Extra flatness and onto equations occur only in stated positive controls.

## What is supplied

Use the two-write reduction of [Report 34](../report-34/01-reduction.md), including its hypotheses about writer, coherent access, latest-line alternative and finite turn group. Write $x=\operatorname{vec}V/16$, with legs $A,B,E,Q$ of sizes $16,16,r,q$, $\rho=xx^*$ and $\mathcal S_i=(1+\Gamma_i)/2$ using real partial transpose. The required comparisons are
$$
 \rho_{AB}=\|x\|^2 I/256,\qquad
 \mathcal S_A\mathcal S_B(\rho_{ABE})= I/256\otimes\rho_E,\qquad
 \|x\|^2=1. \tag{1}
$$
Polynomial degree counts real and imaginary parts of $x$. Multiple copies in the proof introduce no operational registers. The tools supplied by mathematics are the orthogonal and unitary invariant tensor theorems, finite-dimensional positivity and exact integer arithmetic. The diagrams themselves can also be checked directly as products of Kronecker deltas.

## Minimum repair and proof

### Addresses

Take four copies of $x$, numbered 0 through 3, and four conjugates, numbered 4 through 7. In one contraction, each real leg uses a perfect matching on eight ends. Each complex leg matches unbarred to barred by a permutation. Every pair identifies indices, summed independently. These $105^2 24^2=6{,}350{,}400$ readings span the invariants under $O(16)^2\times U(r)\times U(q)$ by the first fundamental theorems. They are independent as tensors before copy symmetry, by assigning four distinct index values along the four edges on each leg. All local dimensions here allow this.

Work with the real part averaged over $A,B$ exchange. Complex conjugation and that exchange preserve the entire feasibility problem. The barred and unbarred copies can each be permuted. Straighten the message matching, then quotient by simultaneous reindexing, adjoint and input exchange. [four.py](four.py) computes the 3,794 addresses, including the all-straight unit at 3472 (zero-based).

Mark a straight message edge. On each input leg, closing the two marked ends means rejoining their previous partners and inserting a straight edge at the mark. Pay $1/16$ per leg that was not already straight. When the retained edge is straight, equate the original reading to this paid closure by the first equation. Otherwise use the average over the four independent input end swaps on the left, and the same paid closure on the right. This is exactly the second equation. The straight edge reinserted on the right supplies the homogeneous norm. The symmetrized equation with a straight retained edge already follows from isometry. We mark all four edges on every representative. These equalities are complete against bidegree $(3,3)$ multipliers. Indeed, average the paired equations and multipliers over the local group. The marked message contraction is mandatory in both left sides, and every remaining invariant index pairing is in this enumeration. Copy and adjoint operations send the mark to another included mark. Exact elimination gives $z=Bv$ with 502 independent columns. In free rows $L_j$, $B_{L_j,k}=d_j\delta_{jk}$ with positive integers $d_j$. The unit row has just one positive entry $b$ in column $p$.

When $qr=256$, isometry forces the two outputs jointly maximally mixed on the normalized tensor. In the positive control we close the $E,Q$ edges where both input links are straight, with costs $1/r,1/q$ for links changed. We also check their individual flat equations by tracing the other three legs. Marked input edges need not be straight in the message indexing. The code tests all their possible locations.

### Positivity

An orientation $w=0,1,2$ interchanges the first $w$ ends with their conjugates in all four legs. The three cases test bidegrees $(4,0),(3,1),(2,2)$. The others follow by conjugation. Each local diagram acts on fourth tensor powers by reading its first four indices as rows, last four as columns. Stacking two diagrams gives the exterior matching and a factor equal to the dimension for each closed internal loop. Reflection is adjoint. Orthogonal invariants permit all 105 pairings. The two unitary legs each permit the 24 pairings in the chosen orientation.

[local.py](local.py) supplies integer combinations $F_{ij}^s$ of these diagrams. The bottom families insert two pairs or one pair with the residual symmetry split where applicable. The top families remove the pair ideal and use permutation representations. We need no assumption that the names designate the intended irreducibles. [algebra.py](algebra.py) checks full span, every adjoint, and **every** product by exact stacking, obtaining
$$
 (F^s_{ij})^*=F^s_{ji},\qquad F^s_{ij}F^t_{kl}=\delta_{st}G^s_{jk} F^s_{il},\qquad G^s>0 .
$$
The last test uses all leading principal minors. Thus each family is congruent to matrix units by $G^{-1/2}$. On tensoring the four families a functional is positive precisely when every matrix of values on the corresponding family is positive semidefinite. In particular any integer vector on such a matrix gives a nonnegative comparison. For necessity alone each comparison is a sum of squares of degree-four forms, since the associated operator is positive. This implication requires no completeness theorem.

There are eight real families, and five, five and six complex families respectively. Input exchange saves duplicate blocks, leaving $36(25+25+36)=3096$ tests. [audit.py](audit.py) tests even the singular full matrices. Modular elimination merely nominates a principal minor. Exact fraction-free factorization $P A=L D^{-1} U$ must give identity permutation, $U=L^t$ and positive diagonal $D$ on that minor. The full rank must equal its size, so the remaining Schur complement vanishes. All-zero rows are checked before deletion.

### Why passing the tests really blocks a proof

By pairing independence the table defines a unique functional on the invariant tensors. Extend by group averaging, equivalently taking its invariant trace representative $Z$. Relabeling symmetry gives separate ket and bra symmetry, and reflection gives Hermiticity. The partially transposed representative $Z^{\Gamma_{1\ldots w}}$ lies in the commutant of the corresponding mixed tensor power. Its pairing with each oriented diagram is precisely the stored reading, since partial transpose is self-adjoint for the trace pairing. If it had any negative spectrum, its negative spectral projection would lie in that same commutant and contradict positivity on the full algebra. Consequently all polynomial squares pass, even for noninvariant polynomials.

Reduce lower equal bidegrees by tracing, and assign unequal bidegrees zero by global phase. Within each phase weight homogenize with $\|x\|^2$ to equal degree, and if needed sum squares after adjoining coordinates until degree four. This preserves values by the trace rule. The marked comparisons kill every equation multiplier of degree at most six, using the same homogenization. A degree-eight sum-of-squares refutation would give $-1\ge0$. Phase averaging also removes odd terms in any degree-nine refutation. This argument concerns (1) with the listed additions only. New variables, inequalities, higher degree and nonpolynomial arguments may change the test.

### Exact arithmetic

For a forward transform take the largest absolute table entry times the product of the four maximum absolute row sums. For a reverse transform start with the sum of squared vector one-norms, then multiply by the four maximum absolute row sums of the original transformations, bounding total absolute mass. Reconstruct signed integers only once the product of distinct primes exceeds twice this bound. Between reductions modulo primes below $2^{31}$, every matrix product accumulates integers whose absolute sum is checked below $2^{53}$, including the final address collection. Binary64 operations are exact in this range. Products of two residues fit signed 64 bits. The concluding identities and positivity checks use arbitrary integers. No floating spectrum, approximate rank, or solver status enters acceptance.
