# A second route to the vacuum from integer edits

**This test needs no census over initial sectors, no acceleration assumption, no input occupation law and no independent energy measurement.** It characterizes the selected sea by the absence of a profitable elementary charge edit. Profit means an increase of the dimensionless hit score. The rule that a realized state must resist such edits is an additional premise. This is a restricted algebraic ground-state test, not a claim about heat or passivity under cyclic unitary work extraction.

## 1. The weakest sign test in an integer query family

Keep the even [charged path](CHARGE.md) with all subset matrix units and $A=d\Gamma(H)$ the sum of the accepted adjacent transports. For an integer column $u$ form the insertion packet $D(u)=\sum u_iD_i$ and its reverse $C(u)$. These are signed multiplicities of marked edges. Negative coefficients use subtraction in the difference ledger. For a test $X$ read the integer matrix
$$
M(X)=2X^{\mathsf T}AX-X^{\mathsf T}X A-A X^{\mathsf T}X.
$$
The two debits put the old score on either side of the eligibility reading. Thus $M$ measures twice the real commutator response $X^\dagger[A,X]$. It is the adjoint dissipative variation of $A$, not the energy of a normalized postselected state. Under a normalized positive reading $\omega$ define $g(X)=\omega(M(X))/2$. No measurement probability is invoked in forming any of these integer matrices. On a given integer census even the sign can be tested by clearing its denominator. For an unknown physical state the ability to read $M$ is an independent operational demand.

**Integer edit theorem.** Among arbitrary normalized positive states on this finite algebra the following are equivalent.

1. The state is the selected half-filled vacuum.
2. No integer insertion and no integer removal has $g(X)>0$.
3. At unbounded precisions $r$ a single aggregate of $2n$ specified packet responses below is nonpositive.

The exact target needs only the ordering of these aggregate readings about zero. No spectral value or threshold from an all-root run needs to be supplied.

*Proof of the first equivalence.* At the maximum eigenvector of $A$, every response is $\langle X\Omega,(A-LI)X\Omega\rangle\le0$. Conversely no improvement for integer coefficients implies the same for real coefficients by homogeneity, density and continuity. Alternatively the effective integer proof below eliminates that extension. The CAR give $[A,D(u)]=D(Hu)$ and $[A,C(u)]=-C(Hu)$ for real $u$. On each normalized real eigenvector $v_k$ the two gains are $E_k(1-p_k)$ and $-E_k p_k$, with $p_k=\omega(D(v_k)C(v_k))$. Thus every positive-energy mode of the **score** must be filled, every negative one empty. These are commuting projection tests with a unique joint line, forcing the full state even when it initially has coherences or interactions. Omitting all removals admits the completely full state. Omitting all insertions admits the empty one. No equations of motion or Gaussian hypothesis enter. Changing the sign of the score reverses the answer.

## 2. Constructive multiscale integer test

The following is a finite path implementation of a classical rational sign approximation. No eigenvalues, irrational phase references or trigonometric coefficients are needed to generate the tests. Put $K=\lceil\log_2(n+1)\rceil$ and $r\ge1$. Define
$$
P(t)=\prod_{h=0}^{K}(1+2^h t)^{2r},\qquad
S=P(H)+P(-H),\quad R_\pm=P(\pm H)\operatorname{adj}(S),\qquad b=\det S .
$$
All entries are integers. $S$ is positive definite, since the two polynomials have no common real zero. Use all columns $u_i^\pm$ of $R_\pm$. Set
$$
G_r=b^{-2}\sum_{i=1}^n (g(D(u_i^+))+g(C(u_i^-))).
$$
Testing $G_r\le0$ needs no division. This is one scalar aggregate, with $2n$ component preparations if accessed separately.

For every nonzero mode $t=|E_k|$ we have $2/N\le t\le2$. At some scale $1\le 2^h t\le2$, while every positive-scale factor satisfies $|1-2^h t|\le1+2^h t$. Therefore $P(-t)/P(t)\le9^{-r}$. Write $f_\pm(t)=P(\pm t)/(P(t)+P(-t))$. The intended weight is at least $1-\delta$ and the unintended one at most $\delta=9^{-r}$. Summing columns kills all cross-mode terms, including in a nondiagonal state. Explicitly
$$
G_r=\sum_k E_k\{ f_+(E_k)^2(1-p_k)-f_-(E_k)^2p_k\}.
$$
Thus if the measured aggregate is at most $\eta\ge0$,
$$
L-\omega(A)\le\frac{\eta+2L\delta^2}{(1-\delta)^2},
\qquad
D_{\rm tr}(\rho,\Omega_n)
\le\sqrt{\frac{\eta+2L\,81^{-r}}{\Delta(1-9^{-r})^2}} . \tag{7}
$$
Here $\Delta=2\sin(\pi/(2N))$ is the score gap. Use [the gap bound](READOUT.md). This proves the remaining equivalence and stability. At zero tolerance, $r=O(\log(n/\epsilon))$ suffices for trace accuracy $\epsilon$. The scale count is logarithmic in size. Matrix products, coefficients and readout are separate costs.

**Formation.** The powers of $H$ count single-occupation hits. Form the dyadic shifts by repeated doubling and addition. With row-sum norm,
$\|P(\pm H)\|_\infty\le U=\prod_{h=0}^K(1+2^{h+1})^{2r}$.
By the determinant row bound, $b\le(2U)^n$ and every adjugate entry is at most $(2U)^{n-1}$. The packet entries have magnitude at most $U(2U)^{n-1}$. They require $O(nr(1+\log n)^2)$ bits each before reduction. This is not a bound on physical repetitions. A direct implementation by repeated copies of a mark can cost its absolute multiplicity. One may compute the polynomials with $O(n^3 r(1+K))$ integer operations by dense multiplication and form the adjugate by $n^2$ separate fraction-free determinant eliminations in $O(n^5)$ arithmetic operations. Intermediate minors also require growing precision. The matrix of the whole response can require exponential storage if expanded across all subsets. The code measures coefficient lengths, without claiming a speedup.

## 3. A finite precision impossibility, sharp in bits at fixed size

At **every even $n\ge4$**, for any fixed finite family of integer insertion and removal tests, there exists a different, stationary, number-diagonal state passing all their nonpositive-gain tests. This includes any nonnegative sums of those tests. A finite adaptive sign-only interrogation following the sea's answers can be fooled as well. Even the distinctions between strict loss and zero gain can be preserved.

Here is a quantitative proof. Let $B\ge1$ bound the absolute primitive integer coordinates per packet (divide out a common positive integer). Put $N=n+1$, $\theta=\pi/N$, $\lambda=2\cos\theta$. The frequency $k'=N-2$ gives $\lambda'=-2\cos(2\theta)<0$. Since $N$ is odd, $N-2$ is coprime to $2N$. The cyclotomic automorphism $\zeta\mapsto\zeta^{N-2}$ for $\zeta=e^{i\theta}$ sends $\lambda$ to $\lambda'$. Write $d=[\mathbb Q(\lambda):\mathbb Q]$. Define
$$
w(t)=\sum_{j=1}^n u_j V_{j-1}(t),\quad V_0=1,\quad V_1=t,\quad V_{j+1}=tV_j-V_{j-1}.
$$
Then $\langle u,v_k\rangle=\sqrt{2/N}\sin(k\theta)w(E_k)$. Each conjugate of $w(\lambda)$ is bounded by $M=n^2B$ since $|\sin(jx)/\sin x|\le j$. If the packet sees mode 1, this algebraic integer is nonzero and so is its norm. Hence $|w(\lambda')|\ge M^{-(d-1)}$ and
$$
\frac{|\langle u,v_{k'}\rangle|^2}{|\langle u,v_1\rangle|^2}
\ge M^{-2d}
$$
using $\sin(2\theta)\ge\sin\theta$. Every integer insertion capable of detecting a hole in the highest mode therefore also pays some loss in a negative mode.

Mix the sea with its one-hole vector at mode 1, taking hole weight
$\tau=|\lambda'|M^{-2d}/(2\lambda)$.
The trace distance is exactly $\tau$. For insertions the possible improvement $\tau\lambda|\langle u,v_1\rangle|^2$ is at most half the loss from $k'$ alone. All removals remain nonpositive since every occupied mode has positive score. Strict losses and zeros persist for each test. This defeats even the family of **all** tests bounded by $B$. Along any terminating adaptive sea transcript one may take the largest coefficient actually used. At $n=2$ both modes are rational directions and two packets suffice. The sign-only qualifier matters. An accurately calibrated real-valued score test as in [Readout](READOUT.md) is a different oracle.

It follows that at fixed even $n\ge4$, the worst-case maximum packet coordinate bit length necessary and sufficient to certify the sea to trace accuracy $\epsilon$ in this test class is
$$
\Theta_n(\log(1/\epsilon)).
$$
The lower bound applies to protocols accepting the sea on its full sign transcript. The upper bound follows from (7) with zero tolerance using the actual signed gains to evaluate the aggregate, **or** just requiring every one of the $2n$ separate signs to be nonpositive. These are ideal sign readings. A finite error bar must satisfy (7) independently. This quantifies an operational gap between a finite charge algebra and exact vacuum certification.
