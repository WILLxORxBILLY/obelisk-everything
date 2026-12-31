# 04 · A matched adversary and the December defect

## The decision and prediction games share a compression

Fix a paid design and a row prior $\pi$ for a sign challenge. Write $\rho_h=\sum_i\pi_i\sigma_{ih}$, $\Delta_h=\sum_i\pi_i X_i\sigma_{ih}$. Restrict to the support of each $\rho_h$. Take the real direct sum of Hilbert–Schmidt matrix spaces with inner product the real part of the trace pairing. Use the unit vector
$$
 e_{ih}=\sqrt{\pi_i}\,\sigma_{ih}^{1/2}
$$
and the real subspace $\mathcal K$ of tuples $(A_h e_{ih})$ with one Hermitian $A_h$ per read interface. In the classical case take diagonal observables. Let $P$ be its orthogonal projection and let $T$ multiply by $X_i$. The [December signed compression](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba4/recovery-20261228/reports/RECOVERED-THREADS.md.parts/0002.part#L6667-L7058) now has a precise physical choice of subspace. As in [08 §05](../report-08/05-defect.md), put
$$
 J=PTP,\quad L=(I-P)TP,\quad D=L^*L=P-J^2,\qquad
 b_j=\langle Le,LJ^j e\rangle .
$$
Use $J^0=I$ on $\mathcal K$. In particular $b_j$ is the $j$th moment of $(1-x^2)$ times the spectral measure of $J$ at $e$. Odd entries are signed. In these coordinates the action of $J$ on $A$ is the solution $H$ of
$$
                 \rho_h H_h+H_h\rho_h=\Delta_h A_h+A_h\Delta_h. \tag{4}
$$
Indeed test the projection equation against every Hermitian tuple and take real parts. Positive definiteness on support ensures uniqueness. In classical cells $J$ multiplies by the conditional sign mean. There is no joint classical observation of arbitrary noncommuting $A_h$ assumed here.

### Proposition 14.4 · Exact operational readings

Write $S$ for the solution with $A=I$. For a **single** terminal forecast of the sign under squared loss and for the optimal Bayes decision error $e_\pi$,
$$
 \boxed{\quad b_0=\min\mathbb E(X-\widehat X)^2=1-\sum_h\operatorname{tr}\Delta_h S_h,\qquad
          2e_\pi=1-\sum_h\|\Delta_h\|_1 .\quad}
$$
In particular
$$
             1-\sqrt{1-b_0}\ \le\ 2e_\pi\ \le\ b_0 . \tag{5}
$$
The same ensemble supplies both tests. The optimizing reads can differ.

**Proof.** The least squared residual of $Te$ in $\mathcal K$ is $\|Le\|^2$. For a POVM with real forecasts $a_z$, the first moment $A=\sum_z a_z M_z$ satisfies $\sum_z a_z^2M_z\succeq A^2$ by compressing the diagonal forecast through the isometry with blocks $M_z^{1/2}$. Therefore no read improves the projected residual. Spectral measurement of $S$ realizes it. Each eigenvalue of $S$ is in $[-1,1]$ by testing (4) on its eigenvector with $A=I$ and using $-\rho\preceq\Delta\preceq\rho$. The optimality condition gives the trace formula. For decisions use (2). The trace-norm maximum dominates the score of $S$. Conversely for a maximizing sign contraction $O$, the score is $\langle Oe,Je\rangle\le\|Je\|=\sqrt{1-b_0}$. This proves (5). Taking the worst priors separately yields the same inequalities for the two minimax risks, using compact convex mixtures of forecast measurements (or a finite forecast grid and a uniform limit).

With balanced truth and an erasure of probability $u$ revealing the sign otherwise, $b_0=u$ and $2e_\pi=u$. A symmetric flip channel of correlation $\sqrt{1-u}$ has the same $b_0$ and $2e_\pi=1-\sqrt{1-u}$. Both bounds are sharp. Even both entire errors fail to price ordered access to a history. The visible erasure flag here is an actual outcome in that experiment.

**Rank.** For one quantum interface on its full average support of dimension $d$, let $r_\pm$ be the ranks of the two signed populations separately. Then
$$
        \operatorname{rank}_{\mathbb R}D=d^2-(d-r_+)^2-(d-r_-)^2. \tag{6}
$$
Indeed $A e$ lies in the kernel iff some Hermitian $H$ agrees with $A$ on all positive supports and with $-A$ on all negative supports. The differences $A-H$ and $A+H$ are arbitrary Hermitians supported on the respective orthogonal complements. They determine $A,H$ and conversely $H$ is unique since the two populations span. This proves (6) and gives the sum rule across read interfaces. For diagonal classical observables the rank instead counts mixed cells. This rank concerns the specified linear observable space. It need not be the number of bits or even the dimension of a minimal device.

## Turning an algebraic obstruction into actual adversarial plays

Use the real contact data of [13 §02](../report-13/02-contacts.md). Vertices of the two colors carry local slots. Rows of $R,T_0$ give the two incidence coordinates on each edge, with the last incidence at a hub equal to the negative sum of the others. Here $T_0$ denotes a matrix, unrelated to multiplication by the sign. Set
$$
 D_1=R^t w R,\quad D_2=T_0^t w T_0,\quad M=R^t w T_0,
$$
where $w$ is the positive diagonal of contact weights. Use the original variable names $A,B,C,W,P_0$ for the slot matrices, unrelated to the law and projection above. At the root of the contact equations,
$$
 A=WBW^t,\quad C=WB,\quad M=P_0 W,\qquad
 K=A^{-1/2}CB^{-1/2},\quad KK^t=I .
$$
$A,B,P_0$ are positive definite. $A,B$ are block diagonal by vertex. The diagonal vertex blocks of $P_0$ and $M^t W$ are those of $\beta D_1,\beta D_2$ respectively. Put $x_i=A^{1/2}R_i^t,\ y_i=B^{1/2}T_{0i}^t$, $c_i=x_i^t K y_i$. The edge equalities are $2c_i=\beta(\|x_i\|^2+\|y_i\|^2)$. The omitted first equation follows by summing with weights, using both diagonal block identities.

**Edge conservation.** The raw endpoint lengths are equal edge by edge. Assign to each incidence on the first side the number $w_i(\beta\|x_i\|^2-c_i)$ and use $y_i$ on the second. The numbers on each edge sum to zero. At each first-side vertex their sum is the block trace of $(\beta D_1-P_0)A$ because $MC^t=P_0 A$. Similarly on the other side use $(\beta D_2-M^t W)B$ since $M^t C=M^t WB$. These traces vanish. A leaf therefore has zero edge flow. Remove it and repeat on the forest. Positivity of the weights and bias proves the assertion. This argument derives normalization from the dual equations, independently of numerical lengths.

Put $\ell_i^2=\|x_i\|^2=\|y_i\|^2$, $Z=\sum_i w_i\ell_i^2$. The adversary chooses row $i$ with mass
$$
                 \pi_i=w_i\ell_i^2/Z
$$
and uses the archived legal representative spelling from Chapter 02. With equal conditional probabilities stop immediately or issue its single-row script then stop. The installed states are
$$
       \psi_i^\pm=(x_i\oplus(\pm y_i))/(\sqrt2\,\ell_i).
$$
Only the evaluator knows the choice. For a different calibrated $B$, solve the same binary elimination on its columns. The scripts remain words of the declared alphabet. For the product theorem one may fix a single sector in this game.

**Theorem 14.5 · Exact exposing game.** Against this lottery on the indicated loaded design **every** terminal measurement has error at least $(1-\beta)/2$. One common measurement attains it on every legal play. In the fixed dimensions of the contacts, this is also the full commitment value of Theorem 14.1, even permitting arbitrary other hardware.

**Proof.** The signed average has zero diagonal blocks and cross block
$$
 \frac{A^{1/2}MB^{1/2}}{2Z}
   =\frac{(A^{1/2}P_0 A^{1/2})K}{2Z}.
$$
The positive factor and coisometry show that the sign observable with cross block $K$ maximizes the trace pairing. Its score is $\beta$ by edge conservation, so the trace norm is exactly $\beta$. Any word changes only the relative sign on the occupied edge. This proves both read claims. The design-independent worst-case converse uses the all-word group and the forest obstruction in Chapter 02. It would be incorrect to apply the same short lottery against arbitrary redesigned gates.

**Exact defect on these plays.** The average is block diagonal with blocks $A^{1/2}D_1 A^{1/2}/(2Z)$ and $B^{1/2}D_2 B^{1/2}/(2Z)$. Both have full rank since every local slot occurs in the incidence list. In each sign population the $n$ columns are independent. A relation lies in both incidence-transpose kernels after undoing normalization. Its edge coefficients must agree at each hub and vanish on every leaf, hence vanish everywhere. Equation (6) gives ranks 356 and 463. For (4) with $A$ there replaced by the identity, the forecast has zero diagonal and cross block $A^{1/2}U B^{1/2}$ with
$$
        D_1 A U + U B D_2 = 2M,\qquad
        b_0=1-\operatorname{tr}(M^t A U B)/Z.
$$
This avoids every matrix square root in the scalar enclosure.

| Cases | $2e_\pi$ | $b_0$ | $1-\beta^2$ | Real defect rank | Paid dimensions |
|---:|---:|---:|---:|---:|---:|
| 14 | .191024729153 | .246796225055 | .345559011159 | 356 | 22 |
| 16 | .194517840376 | .252989974637 | .351198490528 | 463 | 25 |

Both inequalities (5) are strict. These are Bayes squared risks for the exposed architecture and prior. We do not claim squared-risk optimality against all priors. [Arb verification](defect.py) solves the 121- and 156-variable systems over the certified boxes with outward rounding. [14](certificates/game14.json) and [16](certificates/game16.json) give adjacent rational endpoints in units $10^{-24}$ for each mass, bias, error, squared loss and both comparisons. [Independent floating check](loader.py) constructs completed input gates and solves (4) in the original full space.

## Why a single prior cannot replace commitment

Partition the cases into the fixed cross-$j$ pairs of Chapter 02. For **any** prior on legal spellings and words take the three least massive pairs at fourteen or four at sixteen. Use Pauli blocks only there and perfect separate bits elsewhere. This costs 22 or 24 dimensions, the latter padded to 25. It is loadable by the same input ports and works on all words. The weak mass is at most $6/14$ or $8/16$, so the average bias is at least
$$
            1-\frac{\#\text{weak cases}}{n}(1-1/\sqrt2)
               \ >\ \sqrt{p_n}
$$
respectively .874474334794 and .853553390593 to twelve places. Thus even the best single prior before design gives a strictly weaker binary correctness bound than the commitment game. A free hidden draw of which pairs are weak would give these same improved guarantees row by row. Its correlated choice must persist across loading, all operations and reading. The all-word lower bound rules out implementing that performance in the stated dimensions. This is a concrete failure of convexifying the entire compiler for free. It does not invalidate the convex readout game of (1).
