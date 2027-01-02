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

## Next irreducible reduction

At two copies the exact energy is $-10855/256$, far below the threshold. A necessary next target is an actual finite lower certificate or a coherent common zero. An eigenvalue from a proper trial subspace is an **upper** bound. Dropping the row restriction permits lower bounds, keeping an unsupported single symmetry sector does not. The spectral alternative gives no small cutoff. Even the unrestricted operator acts on $8192^k$ dimensions before symmetry reduction.
