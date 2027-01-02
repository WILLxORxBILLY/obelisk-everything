# 37.3 · A strict spectral alternative at all ranks

## What is forced

**Theorem 3.** Use $A,B$ of size 16 and $Q$ of size 32. On two copies write $F_i$ for swap and $K_i=|\Omega_i\rangle\langle\Omega_i|$ for the unnormalized Bell contraction, $\Omega_i=\sum_j|jj\rangle$. Use this single bond on $A B Q$:
$$
 G= F_Q\left[\frac{(I+K_A)(I+K_B)}4-\frac{F_A F_B}{256}\right]
        +38\left(F_A F_B-I/256\right).
$$
Let $e_k$ be the least eigenvalue of the **average** over all $\binom k2$ pairs on $k$ copies. Keep the permutation sectors with at most 28 rows in the Young diagram. In particular no sectors are removed at $k\le28$. Then exactly one alternative holds.

* Five qubits suffice. For **every** $k\ge2$, $e_k<-5/k$ and $e_k=-\Theta(1/k)$.
* Five qubits fail. The sequence increases weakly to a strictly positive number. **One** certified $e_k\ge-5/k$ is necessary and sufficient evidence in the sense that such a $k$ exists exactly in this case.

The same equivalence works without restricting sectors, with a larger constant in the convergence bound. No unknown remainder state appears in $G$. This is a reduction, not an evaluation of the large-order energies.

## What is supplied

Use (1) and an auxiliary dimension $r=28$ in the proof, including zero padding. For the version without the sector restriction take $r=8192$, enough to purify any state on $ABQ$. A perfect vector always compresses back to the permitted support by the earlier exterior argument. Define on unit vectors the residual
$$
 f(x)=\|(\mathcal S_A\mathcal S_B-\mathcal D)\rho_{ABE}\|_2^2+
 38\|\rho_{AB}-I/256\|_2^2,\qquad
 \mathcal D Z=(I_{AB}/256)\otimes\operatorname{Tr}_{AB}Z .
$$
Norms are Hilbert-Schmidt. The weight 38 is a proof choice. The minimum $\mu$ exists by compactness and vanishes exactly for (1). The averaging below is mathematical integration, with no source law or randomized sender.

## Minimum repair and proof

### Remove the remainder

For $Z=\operatorname{Tr}_E xx^*$ the first term can be written
$$
 \sum_i\operatorname{Tr}(Z H_i Z H_i),\qquad H_i=L_i\otimes I_Q .
$$
Here $L_i$ run through an orthonormal Hermitian basis of the traceless symmetric-by-symmetric subspace, of real dimension 18,495. Indeed, write $x$ in retained slices $x_e$ and sum $|\langle x_e,H_i x_f\rangle|^2$ over $e,f$. This gives exactly the zero-compression test on the support of $Z$. The full input marginal is a **separate** condition.

The swap identity gives $(H_i\otimes H_i)F_{ABQ}$ for the corresponding bond. On one slot the sum of tensor squares of symmetric basis matrices is $(F+K)/2$, by matrix units. Remove the normalized identity term on $AB$ and multiply by the whole swap. Since $KF=K$, adding the marginal penalty gives $G$. Thus $f(x)=\langle xx,G xx\rangle$ with identity on the two remainders understood.

On the symmetric $k$-th power of $ABQE$ the same average has ground energy $e_k$. Indeed $G$ summed over pairs commutes with simultaneous copy permutations on $ABQ$. Schur-Weyl duality pairs its permutation types with matching types on $E$ in the diagonal invariant subspace. A type occurs exactly when it has at most $r$ rows. Permutation multiplicities do not affect the minimum. Tracing one copy of a symmetric state proves monotonicity, and coherent powers $x^{\otimes k}$ give $e_k\le\mu$.

### Why both terms matter

With one retained level, split each real 16-vector into two octonions. Send the four octonion products in separate eight-dimensional blocks. Norm composition gives the first test for real products after normalization. The 256 basis columns land eight to a signed coordinate in 32 dimensions. Thus the input defect is $7/256$. Conversely the real coordinate rearrangement $A=8\cdot2$, keeping the eight and sending $2\cdot16$, has zero input defect. For the first term its eight diagonal slice tests have squared norm $7/256$ and 56 off-diagonals have $1/64$ before the common $1/64$ weight. The result is $35/2048$. [spectral.py](spectral.py) checks the controls. Neither partial test prices the service.

### A quantitative limit

Let $d=8192r$ and $s=(18495r+38\cdot65535)/256$. For every order,
$$
 e_k\le\mu\le
 \frac{k(k-1)e_k+(2k+d)s}{(k+d)(k+d+1)} . \tag{2}
$$
Write $f=\sum_j\langle x,M_j x\rangle^2$. The first list consists of $L_i$ times a full orthonormal Hermitian basis on $E$, extended by identity on $Q$. The second consists of $\sqrt{38}$ times a traceless Hermitian basis on $AB$ with output identities. All are traceless. Summing their squares gives $sI$ since the full Hermitian sum in dimension $n$ is $nI$ and the symmetric sum is $(n+1)I/2$. The bond $\sum M_j\otimes M_j$ agrees with $G$ on symmetric pairs by polarization.

Take a symmetric ground state $\sigma$ and weight normalized unit sphere measure by $\dim(\mathrm{Sym}^k)\langle x^{\otimes k},\sigma x^{\otimes k}\rangle$. This integrates to one by the symmetric projector formula. The average of $\langle x,M x\rangle^2$ under this measure is
$$
 \frac{k(k-1)\operatorname{Tr}(\sigma_2 M^{\otimes2})+
  2k\operatorname{Tr}(\sigma_1 M^2)+\operatorname{Tr}M^2}{(k+d)(k+d+1)} .
$$
To see the coefficients expand the symmetric projector on $k+2$ slots as a permutation sum. Each traced singleton vanishes. After deleting the two marked slots there are $k!$ base permutations. Inserting the marks on different arrows gives $k(k-1)$ choices, on one arrow in either order gives $2k$, and a separate two-cycle gives one. The ratio of rising dimension products gives the denominator. Summation proves (2). In particular a strictly positive minimum forces eventual positivity. At zero minimum the negative energy is bounded in magnitude by $(2k+d)s/[k(k-1)]$.

### Why zero energy is already too high

On each input the joint swap and cup eigenvalues are $(1,16),(1,0),(-1,0)$. On the message use either swap sign. Direct enumeration gives
$$
 m=8603/256\le |G|\le M=28185/256 .
$$
The inequality is in operator order with scalar identities. The large weight separates all bond eigenvalues from zero.

Suppose $f(x)=0$. Put $w=G(x\otimes x)$, suppressing the identity factors. This vector is symmetric and orthogonal to $x$ in **each** whole slot. Indeed $\sum_j M_j x\otimes M_j x$ has that property since all the expectations vanish. It agrees with $w$ since both bonds preserve symmetric pairs and agree there. Also $\|w\|\ge m$.

Write $N=\binom k2$ and $H$ for the averaged bond. Alongside $X=x^{\otimes k}$ use the unit vector $Y$ formed by summing the $N$ placements of $w/\|w\|$ on two slots of $X$, divided by $\sqrt N$. Placements are mutually orthogonal and $Y$ is symmetric. Then
$$
 \langle X,H X\rangle=0,\qquad H X=\|w\|Y/\sqrt N,\qquad
 \langle Y,H Y\rangle\le M(4k-6)/(k(k-1)).
$$
For the last bound fix a pair. The part of $Y$ with neither excitation on it has zero diagonal contribution. Cross terms with the rest vanish because the number of excitations outside the pair differs. The remaining squared norm is $1-\binom{k-2}2/N$. This argument does not replace $G$ by a different bond on nonsymmetric pairs.

The determinant of the compression of $H+5I/k$ to $X,Y$ is bounded above by
$$
 [5(5+4M)-2m^2]/k^2<0,
$$
since $2\cdot8603^2-5(5\cdot256+4\cdot28185)256=2077618$. Thus $e_k<-5/k$. Together with (2) this proves the alternative and its rate. All auxiliary vectors are proof witnesses only.

### A million-order obstruction to the proposed test

**Theorem 6.** For the displayed bond, $e_k<-5/k$ for **every** $2\le k\le1,120,768$, independently of a sender. This is a limitation of this spectral test. In particular a small-order diagonalization cannot decide the question by that threshold.

Here is the trial and its cost. Use only eight of the 28 auxiliary levels, identifying $AB$ and $QE$ separately with spaces of the same dimension $D=256$. For $n=Dj$ take the normalized symmetric tensor represented by the $j$-th power of the determinant on $D$-by-$D$ matrices. Equivalently symmetrize $j$ copies of the product of the two alternating volume tensors. It is nonzero by evaluation on the identity. Either local special unitary group fixes it, so its two-site density commutes with independent full unitary actions on the input pair and output pair. Joint site exchange is positive. Consequently only the equal swap sign sectors occur, and within each sector the density is proportional to the identity by irreducibility of the symmetric and alternating squares.

Write $F=F_A F_B$ and $F'=F_Q F_E$. Their expectations are both
$$
 f=(j-D)/(n-1).
$$
Indeed the collective action of each traceless Hermitian input generator annihilates this vector. Square and sum over an orthonormal basis. The single-site contribution is $n(D-1/D)$ and the ordered cross contribution is $n(n-1)(f-1/D)$.

Put $L=(I+K_A)(I+K_B)/4-F/256$. Its trace and swap trace are 18,495 and zero, respectively. Those of $F_Q$ on the two output sites are $D\cdot8$ and $D\cdot32$. In sign sector $s=\pm1$ the two scalar means are therefore
$$
 b_s=\frac{18495}{D(D+s)},\qquad c_s=\frac{8+32s}{D+s}.
$$
Crucially the signs are **correlated**. The exact trial energy is
$$
 T_j=38(f-1/D)+\sum_{s=\pm1}\frac{1+sf}2 b_s c_s . \tag{3}
$$
For $\max(2,n-255)\le k\le n$, monotonicity gives $e_k\le T_j$. The [exact loop](spectral.py) checks the stricter test $\max(2,n-255)T_j<-5$ at every $j$ in the indicated range. There is no extrapolation over orders. The determinant is a trial in the proof space and supplies no physical encoder.

The last successful batch is $j=4378$, where $(n-255)T_j=-1461421236659/208922923648$. At $j=4379$ the trial no longer shows the strict bound. That failure gives no converse.

## Next irreducible reduction

At two copies the exact energy is $-10855/256$, far below the threshold. A necessary next target is an actual finite lower certificate or a coherent common zero. A rejection by the stated criterion would require at least 1,120,769 copies. Stronger methods can act sooner. An eigenvalue from a proper trial subspace is an **upper** bound. Dropping the row restriction permits lower bounds, keeping an unsupported single symmetry sector does not. The spectral alternative gives no small cutoff. Even the unrestricted operator acts on $8192^k$ dimensions before symmetry reduction.

### A one-reading repair for this false witness

Enforce the actual swap reading $\langle F_A F_B\rangle=1/256$ instead of allowing its penalty to pay for a negative score. The determinant trial has $f=1/D-(D^2-1)/(D(n-1))$, strictly below the target at every finite batch. At order $k$ minimize the same average over bosonic density matrices satisfying this one equality. Write $b_k$ for that minimum. The feasible set is nonempty by an ordinary isometry. Then
$$
 e_k\le b_k\le\mu_{\mathrm{iso}},\qquad b_k\le b_{k+1},
$$
where $\mu_{\mathrm{iso}}$ minimizes the first defect on exact isometries. A physical solution implies $b_k\le0$ at every order. Conversely $b_k\le0$ at every order implies $\mu=0$ by (2), hence a physical solution. This alternative has threshold **zero**. The negative-margin argument for $e_k$ cannot be imported since its trial may violate the added equality.

Equivalently $b_k$ is the supremum over real multipliers of the least energy with 38 replaced by the multiplier. Indeed the compact convex set of attainable reading and energy pairs has the equality target strictly inside its reading interval. The determinant trial on the next multiple of 256, traced down to $k$, lies below it. A product input lies above. A supporting line at the lower boundary therefore has finite slope. This is a cheap way to remove the specific obstruction, without any claim that the new tests succeed at small order. The original fixed threshold alone accepts every order in its protected interval.

## 37.3A · Why optimizing the penalty also fails at low order

**Theorem 7.** Even the exact one-reading repair satisfies
$$
 b_k\le -43155/3387827456<0 \qquad (2\le k\le1024).
$$
Hence no multiplier on the isometry residual, even chosen separately at each such order, can give a positive lower bound on this average. This statement concerns the zero-threshold test. The stronger negative threshold was proved only for the original fixed bond.

In (3) take $j=4$. The swap mean is $-84/341$. The first term of the residual alone has trial score $-6165/47674528$, using the sum over correlated signs. For the octonion control of this section, the input density has 32 eigenvalues $1/32$. Its coherent power has swap mean $1/32$ and first-term score zero. Both trials fit in the same symmetric proof space. Form a density matrix with determinant weight $2387/24232$ and the remaining weight on the coherent power. Exactly
$$
 \frac{2387}{24232}\frac{-84}{341}
 +\frac{21845}{24232}\frac1{32}=\frac1{256}.
$$
The first-term mean is the claimed negative fraction. Tracing down to any smaller order keeps both readings. The mixture is a variational test against a proposed converse. It licenses no shared selector, convexified sender or free randomness.

**A second exact reading.** Use the input word comparison
$$
 P=\sum_i L_i\otimes L_i
   =\tfrac14(F_A+K_A)(F_B+K_B)-I/256
$$
with identities on the outputs. Coherent powers of every vector passing the product test alone have zero mean here. Indeed every expectation of $L_i$ vanishes on tracing the remainder. On any determinant trial of finite order, including its reductions, independent input unitary invariance gives
$$
 \langle P\rangle=\frac{18495}{65535}(f-1/256)<0 .
$$
This follows by taking the trace of $P$, which is zero, and its input swap trace, which is 18,495. Therefore requiring **both** the full swap mean and this zero reading excludes every convex combination of such determinant trials with coherent powers of product-test solutions, unless it uses only actual isometries. The zero reading first kills all determinant weights. Then the full swap mean averages purities bounded below by $1/256$, so every remaining positive-weight vector has maximally mixed input. This reasoning applies to finite combinations and probability mixtures on the specified family, with no physical probability premise.

Both readings are already consequences of the original comparisons. They can be imposed together in the symmetric density search. The zero-threshold equivalence persists by exactly the squeeze used for $b_k$. No assertion is made about mixed witnesses outside the indicated family. In particular the low-order obstruction says nothing against full marked-equation tests, which already enforce both readings.
