# Sharp bounds for the Rényi-2 genuine multi-entropy of fermionic Gaussian states

**What this is.** Let $\hat\Gamma$ be the covariance of a pure fermionic Gaussian state with three parties $A,B,C$, the smallest of which has $k$ modes. This note proves, for any number of modes,
$$\tfrac1{16}\Big(\|\hat\Gamma_{AB}\hat\Gamma_{BC}\|_2^2+\|\hat\Gamma_{BC}\hat\Gamma_{CA}\|_2^2+\|\hat\Gamma_{CA}\hat\Gamma_{AB}\|_2^2\Big)\ \le\ GM_2\ \le\ \tfrac k2\log\tfrac{125}{81}$$
for the Rényi-2 genuine multi-entropy $GM_2$ (Theorems 2 and 3). Both constants, $\tfrac1{16}$ and $\tfrac{125}{81}$, are the best ones. So $GM_2$ is never negative. It is zero exactly for states that are built from pairs. It is largest exactly for $k$ copies of one state of three modes, up to changes inside the parties, and with any pure Gaussian state on the other modes of $B$ and $C$. The proofs start from a determinant formula for a contraction of four copies, which is proved here too (Theorem 1). For three parties with one mode each, all values are known (Theorem 5). In terms of matrices, the result is a chain of inequalities for three positive semidefinite matrices with sum 1 (Theorem 6).

**Who wrote it.** AI agents. No human expert has reviewed it. Each numbered statement has a complete proof on this page, and its formulas have an exact test. Both bounds are also proved in Lean for matrices of every size, from the determinants of Theorem 1 on. Two AI agents were asked to find faults in it. They derived every step again and tested it with their own programs. They found no hole in the proofs, and repairs elsewhere. `REVIEW.md` lists them.

**Where it comes from.** For bosonic Gaussian states $GM_2$ is always zero [CN26, CIN26]. Camargo and Nishida asked whether the same is true for fermionic Gaussian states [CN26]. It is not: values that are not zero were known [LZO24]. That paper also says: “Finding structure theorems – or lack thereof – for $\kappa_n$ and related quantities remains an intriguing direction to explore.” Here $\kappa_2=GM_2$. Is $GM_2$ at least never negative, when is it zero, and how large can it be? The value can be computed from the covariance: an equivalent determinant, for all Gaussian states, comes from the canonical purification [LZO24, AMS26]. A manuscript of 19 December 2026 in this collection (paper 03) states the determinant formula below, with a sketch of a proof. It proves both bounds for three single modes, and claims them if one party has one mode. An audit of 20 December asked about the sign in general. The deep pass of 1 January 2027 answered the first two questions when one party is maximally mixed, and in one more case. It proved that every state built from pairs has the value 0, and stated the general answers as Conjectures E and E* (`candidates-20270101/CROSS-FAMILY.md`). A second audit there found by computer search which constant to expect in a lower bound. This note proves the formula, both conjectures, the lower bound with the best constant, and the upper bound. Section 7 says for each statement what was known.

## Words

- A *mode* is one fermionic degree of freedom: empty or filled. A *party* owns some of the modes.
- $\rho_A$ is the state that party $A$ sees. $\operatorname{Tr}\rho_A^2$ is its *purity*: 1 if it is pure, and as small as possible if it is *maximally mixed*.
- $M\succeq0$ says that a matrix is positive semidefinite. $\operatorname{sym}N=\tfrac12(N+N^*)$.
- $V_A$ and $V_B$ are the inclusions of the coordinates of $A$ and of $B$. So $M_A=V_A^*MV_A$ and $M_{AB}=V_A^*MV_B$ are blocks of a matrix $M$. $\|M\|_2^2$ is the sum of the squares of the absolute values of its entries.

## 1. Setting

### Definition 1 (state, covariance)

Parties $A,B,C$ have $n_A,n_B,n_C$ modes. Put $n=n_A+n_B$. The modes stand in the order $A,B,C$, and operators act through the Jordan–Wigner representation in that order. Let $c_1,\dots,c_{2(n+n_C)}$ be the Majorana operators of all modes, those of $A$ and $B$ first: they are self-adjoint, and $c_jc_k+c_kc_j=2\delta_{jk}$. A pure state $\psi$ is *Gaussian* if Wick's rule holds: products of an odd number of Majorana operators have mean 0, and for $j_1<\dots<j_{2k}$
$$\langle c_{j_1}\cdots c_{j_{2k}}\rangle=i^k\operatorname{Pf}\big(\hat\Gamma_{j_pj_q}\big)_{p,q},\qquad\hat\Gamma_{jk}=-i\langle c_jc_k\rangle\ (j\ne k).$$
The *covariance* $\hat\Gamma$ is real and antisymmetric, and orthogonal, for the state is pure. Let $\Gamma$ be its block on $A$ and $B$. It is real and antisymmetric, and $\Gamma\Gamma^T\preceq1$. Every such matrix occurs if $n_C\ge n$. Its blocks are
$$\Gamma=\begin{pmatrix}X&Y\\-Y^T&W\end{pmatrix},\qquad X\text{ on }A,\ W\text{ on }B.$$

**Note.** A Gaussian pure state has a fixed parity. All this is standard [BRA05]. The modes of a party stand side by side. For a region of a spin chain that consists of separate intervals, the state of the spins is another object.

### Definition 2 (the contraction, and the multi-entropy)

Let $\rho=\rho_{AB}$. Its *realignment* is the matrix $R_{(a,a'),(b,b')}=\langle a\,b|\rho|a'b'\rangle$. Put
$$Z=\operatorname{Tr}\big[(R^*R)^2\big],\quad E_A=\operatorname{Tr}\rho_A^2,\quad E_B=\operatorname{Tr}\rho_B^2,\quad E_C=\operatorname{Tr}\rho_C^2=\operatorname{Tr}\rho^2,$$
$$GM_2=-\tfrac12\log\frac{Z}{E_AE_BE_C}.$$

**Note.** $Z$ is the contraction of four copies of the state in which $A$ is joined by $g_A=(12)(34)$, $B$ by $g_B=(13)(24)$ and $C$ by $g_C=e$ [PWW22]. $GM_2$ is the Rényi-2 genuine multi-entropy of [GKS22, IN25], and equal to $\kappa$ of [LZO24]. It is zero for every state in which one party is not correlated with the others. Twice $GM_2$ is the Rényi-2 reflected entropy $-\log(Z/E_C^2)$ of the canonical purification of $\rho^2/\operatorname{Tr}\rho^2$ [DF21], minus the Rényi-2 mutual information $-\log(E_AE_B/E_C)$ of $\rho$ [LZO24]. So Theorem 2 also says that for Gaussian states the first is never smaller than the second.

**The three parties are alike.** Multiply all three permutations by $g_A$ and rename the copies: $(e,(14)(23),(12)(34))$ is the same pattern with the parties exchanged. So the contraction treats the three tensor factors alike. To write the parties in another order, neighbouring blocks are exchanged, if need be several times. An exchange multiplies a basis vector by $(-1)^{xy}$, where $x,y$ are the parities of the two blocks. Let $z$ be the parity of the third block and $p$ the total parity, which is fixed. Then $(-1)^{xy}=i^{x}\,i^{y}\,i^{-(x\oplus y)}$ with $x\oplus y=p\oplus z$. So the sign is a product of local phases, and no quantity above changes.

## 2. The determinant formula

### Theorem 1 (the contraction is a determinant)

Put $\mathcal O=(1+\Gamma)(1-\Gamma)^{-1}$. This matrix is orthogonal. Let $\mathcal O_A,\mathcal O_B$ be its diagonal blocks. Let $P_A,P_B$ be the projections onto the two blocks, and $\mathcal J=\sigma_z\otimes P_A+\sigma_x\otimes P_B$. Then
$$E_A=2^{-n_A}\det(1+X),\qquad E_B=2^{-n_B}\det(1+W),\qquad E_C=2^{-n}\det(1+\Gamma),$$
$$Z=E_C^2\,\det\tfrac12\big(1+\mathcal O_A\mathcal O_A^T\big)=E_C^2\,\det\tfrac12\big(1+\mathcal O_B\mathcal O_B^T\big)=4^{-n}\det(\mathcal J-1\otimes\Gamma).$$

**Proof.** *Majorana products.* For $S\subseteq\{1..2n_A\}$ and $T\subseteq\{1..2n_B\}$ let $c_Sc'_T$ be the ordered product. These $4^n$ operators are unitary and pairwise orthogonal for the trace, so $\rho=2^{-n}\sum_{S,T}\langle(c_Sc'_T)^*\rangle\,c_Sc'_T$. By Wick's rule the coefficient is 0 for odd $|S|+|T|$. For even $|S|+|T|$ it is $\zeta^{|S|}\zeta^{|T|}C_{ST}$ with the fixed phase $\zeta=e^{-i\pi/4}$ and the real number $C_{ST}=\operatorname{Pf}(\Gamma_{S\cup T})$; put $C_{ST}=0$ for odd $|S|+|T|$.
*Product form.* Let $P$ be the parity of $A$. Then $c_S=\sigma_S\otimes1$ and $c'_T=P^{|T|}\otimes\tau_T$. In all terms that are not zero $|S|\equiv|T|$, so $c_Sc'_T=u_S\otimes\tau_T$ with $u_S=\sigma_SP^{|S|}$. The $u_S$ are unitary. They are pairwise orthogonal: for $|S|\equiv|S'|$ because the $\sigma_S$ are, and otherwise because $\sigma_S^*\sigma_{S'}P$ is a product of an odd number of Majorana operators up to a phase.
*Singular values.* Realignment sends $u\otimes\tau$ to the rank-one matrix $|u\rangle\langle\bar\tau|$. So $R=2^{-n/2}\,\mathcal V_A\,C'\,\mathcal V_B^*$ with isometries $\mathcal V_A,\mathcal V_B$ and $C'_{ST}=\zeta^{|S|}C_{ST}\zeta^{|T|}$. Hence
$$Z=4^{-n}\operatorname{Tr}\big[(CC^T)^2\big],\qquad E_C=\operatorname{Tr}R^*R=2^{-n}\operatorname{Tr}CC^T.$$
*Purities.* $\operatorname{Tr}CC^T=\sum_K\operatorname{Pf}(\Gamma_K)^2=\sum_K\det\Gamma_K=\det(1+\Gamma)$. In the same way for $\rho_A$ and $\rho_B$. This holds for every Gaussian state, and we use it again below.
*A second Gaussian state.* Take new fermionic modes $a_1,\dots,a_{2n}$, one for each Majorana operator of $A$ and $B$, and the vector $\omega=\exp\big(\tfrac12\sum\Gamma_{jk}a_j^*a_k^*\big)|0\rangle=\sum_K\operatorname{Pf}(\Gamma_K)\,a_K^*|0\rangle$. Its coefficients are the numbers $C_{ST}$. So $CC^T/\det(1+\Gamma)$ is the reduced state of the unit vector $\omega/\|\omega\|$ on the first $2n_A$ modes, and $\operatorname{Tr}[(CC^T)^2]/\det(1+\Gamma)^2$ is its purity.
*Its covariance.* We have $a_j\omega=\sum_k\Gamma_{jk}a_k^*\omega$. With $p_j=a_j+a_j^*$ and $q_j=-i(a_j-a_j^*)$ this reads $(1-\Gamma)p\,\omega=-i(1+\Gamma)q\,\omega$, that is $p_j\omega=-i\sum_l\mathcal O_{jl}q_l\omega$. The operators $\tfrac12(p_j+i\sum_l\mathcal O_{jl}q_l)$ annihilate $\omega$ and obey the anticommutation relations. So $\omega$ is the vacuum of these modes, and it is Gaussian. Its coefficients are real, the $q_l$ have imaginary matrices, and $q_kq_l$ is anti-self-adjoint for $k\ne l$; so $\langle q_kq_l\rangle=\delta_{kl}$, and in the same way $\langle p_kp_l\rangle=\delta_{kl}$. Therefore $\langle p_jq_k\rangle=i\mathcal O_{jk}$. So its covariance is $\begin{pmatrix}0&\mathcal O\\-\mathcal O^T&0\end{pmatrix}$ in the basis $(p,q)$. Its restriction to the first $2n_A$ modes is Gaussian with $\mathcal O_A$ in place of $\mathcal O$. By the formula for purities, the purity is $2^{-2n_A}\det(1+\mathcal O_A\mathcal O_A^T)$. This is the first formula for $Z$.
*The second formula.* Write $\mathcal O=\begin{pmatrix}\mathcal O_A&L\\M&\mathcal O_B\end{pmatrix}$. Since $\mathcal O$ is orthogonal, $\mathcal O_A\mathcal O_A^T=1-LL^T$ and $\mathcal O_B^T\mathcal O_B=1-L^TL$. And $\det(1-\tfrac12LL^T)=\det(1-\tfrac12L^TL)$.
*The third formula.* $\mathcal J^2=1$ and $\det\mathcal J=1$, so $\det(\mathcal J-1\otimes\Gamma)=\det(1-\mathcal J\Gamma)$; we write $\Gamma$ for $1\otimes\Gamma$. Now $1-\mathcal J\Gamma=\tfrac12\big[(1+\mathcal J)+(1-\mathcal J)\mathcal O\big](1-\Gamma)$. The matrices $\tfrac12(1\pm\mathcal J)$ are complementary projections. So the determinant is $\det(1-\Gamma)^2$ times that of the compression of $\mathcal O$ to the eigenspace $\mathcal J=-1$. This space is the range of the isometry $\xi\mapsto(\tfrac1{\sqrt2}P_B\xi,\ P_A\xi-\tfrac1{\sqrt2}P_B\xi)$, so the compression is $\begin{pmatrix}\mathcal O_A&-L/\sqrt2\\-M/\sqrt2&\mathcal O_B\end{pmatrix}$. Let $\mathcal O_A$ be invertible. The $B$ block of $\mathcal O^{-1}=\mathcal O^T$ gives $M\mathcal O_A^{-1}L=\mathcal O_B-\mathcal O_B^{-T}$. So the determinant of the compression is $\det\mathcal O_A\det\tfrac12(\mathcal O_B+\mathcal O_B^{-T})$, and this is $\det\tfrac12(1+\mathcal O_B\mathcal O_B^T)$, for $\det\mathcal O_A=\det\mathcal O_B\det\mathcal O$ and $\det\mathcal O=1$. The general case follows by continuity.

**In the form of the source.** Paper 03 gives $4^{-n}\det(1-\mathcal J\Gamma)$, written as a matrix of four blocks. Put $U=W-Y^T(1-X)^{-1}Y$. The $B$ block of $(1-\Gamma)^{-1}$ is $(1-U)^{-1}$, so $\mathcal O_B=(1-U)^{-1}(1+U)$, and $\det(1-\Gamma)=\det(1-X)\det(1-U)$. So
$$\frac{Z}{E_AE_BE_C}=\frac{\det(1+UU^T)}{\det(1+W)\,\det(1-U)},$$
which is its second form, in the notation of the deep pass.

**More general.** Every Gaussian state $\rho$ on $A$ and $B$ is part of a pure Gaussian state of three parties. So the formulas hold for all of them.

**In the collection.** Paper 03, `main.tex:40-50`, with a sketch. The deep pass proved it on 2 January 2027 too, in another way: it glues two copies with Grassmann variables (`candidates-20270101/THEOREM-1-PROOF.md`). Its proof and the one here were written apart from each other. Its audit X3 shows that the determinant of [LZO24, AMS26] is the same function, and notes that the formula needs no pure state.

**Would be refuted by.** A covariance for which two of the forms differ, or differ from the contraction.

## 3. The lower bound

### Theorem 2 (a sharp lower bound, and when the value is zero)

For every pure fermionic Gaussian state of three parties:
(a) $16\,GM_2\ \ge\ \|\hat\Gamma_{AB}\hat\Gamma_{BC}\|_2^2+\|\hat\Gamma_{BC}\hat\Gamma_{CA}\|_2^2+\|\hat\Gamma_{CA}\hat\Gamma_{AB}\|_2^2$. So $GM_2\ge0$.
(b) $GM_2=0$ exactly if the state is *built from pairs*: after a change of the orthonormal basis of Majorana operators inside each party, the covariance of the whole state is a direct sum of blocks, and each block involves at most two parties.
(c) The number 16 in (a) is the best one. For the states $\sqrt{1-3\varepsilon}\,|000\rangle+\sqrt\varepsilon\,(|011\rangle+|101\rangle+|110\rangle)$ the quotient of the two sides of (a) tends to 1 as $\varepsilon\to0$.

**Proof.** *Notation.* Put $y=1-\Gamma$, $N=y^{-1}$ and $J=y^Ty=1+\Gamma^T\Gamma$. Then $\mathcal O=2N-1$. Let $K$ be the block of $\hat\Gamma$ between $A\oplus B$ and $C$, with the parts $K_A=\hat\Gamma_{AC}$ and $K_B=\hat\Gamma_{BC}$. Since $\hat\Gamma$ is orthogonal, $KK^T=1-\Gamma^T\Gamma=2-J$. So $1\preceq J\preceq2$ and $J_{AB}=-K_AK_B^T$.
*What is to prove.* Put $q=\det\tfrac12(1+\mathcal O_A^T\mathcal O_A)$. By Theorem 1, and since $\det(1+X)=\det(1-X)$, we have $E_A=2^{-n_A}\det y_A$, and so on. So
$$\frac{E_AE_BE_C}{Z}=\frac{\det y_A\,\det y_B}{q\,\det y},\tag{1}$$
$$4\,GM_2=\log\frac{(\det y_A)^2}{q\,\det J_A}+\log\frac{(\det y_B)^2}{q\,\det J_B}+\log\frac{\det J_A\,\det J_B}{\det J}.\tag{2}$$
All determinants here are positive: a real matrix with a positive definite symmetric part has a positive determinant. We bound each of the three terms from below.
*The first term is about a distance.* Let $u$ be a vector in $A$. Put $w=Nu$, with the parts $w_A$ and $w_B$. Then $u-yw_A=yw_B$. So the distance from $u$ to the space $yA$ is at most $\|yw_B\|$, and
$$\|yw_B\|^2=\langle w_B,Jw_B\rangle=2\|w_B\|^2-\|K_B^Tw_B\|^2.$$
Here $2w_B$ is the part of $\mathcal Ou$ in $B$, which is $\mathcal O_{BA}u$. Since $\mathcal O$ is orthogonal, $2\|w_B\|^2=\tfrac12\big(\|u\|^2-\|\mathcal O_Au\|^2\big)=\|u\|^2-\langle u,Qu\rangle$ with $Q=\tfrac12(1+\mathcal O_A^T\mathcal O_A)$. On the other hand, the projection onto $yA$ is $yV_AJ_A^{-1}V_A^*y^T$. So the square of the distance is $\|u\|^2-\langle u,Su\rangle$ with $S=y_AJ_A^{-1}y_A^T$. Together,
$$1\ \succeq\ S\ \succeq\ Q+\tfrac14\,\mathcal O_{BA}^TK_BK_B^T\,\mathcal O_{BA}.\tag{3}$$
For $0\prec Q\preceq S\preceq1$ we have $\log\det S-\log\det Q\ge\operatorname{Tr}(S-Q)$: the derivative of $\log\det(Q+t(S-Q))$ is $\operatorname{Tr}\,(Q+t(S-Q))^{-1}(S-Q)$, and the inverse is at least 1. The first term of (2) is $\log\det S-\log\det Q$. So it is at least $\tfrac14\|K_B^T\mathcal O_{BA}\|_2^2$. In the same way the second term is at least $\tfrac14\|K_A^T\mathcal O_{AB}\|_2^2$, for $q$ is also $\det\tfrac12(1+\mathcal O_B^T\mathcal O_B)$ by Theorem 1.
*The third term.* Here we need Fischer's inequality with a remainder. We have $\det J=\det J_A\,\det J_B\,\det(1-P)$ with $P=J_B^{-1/2}J_{BA}J_A^{-1}J_{AB}J_B^{-1/2}$, and $-\log\det(1-P)\ge\operatorname{Tr}P$. Since $J_A^{-1}\succeq\tfrac12$ and $J_B^{-1}\succeq\tfrac12$,
$$\log\frac{\det J_A\,\det J_B}{\det J}\ \ge\ \tfrac14\|J_{AB}\|_2^2=\tfrac14\|K_AK_B^T\|_2^2.\tag{4}$$
*The sum.* So (2) gives
$$16\,GM_2\ \ge\ \|K_AK_B^T\|_2^2+\|K_B^T\mathcal O_{BA}\|_2^2+\|K_A^T\mathcal O_{AB}\|_2^2.\tag{5}$$
*From $\mathcal O$ to $\Gamma$.* Put $\sigma=P_A-P_B$. For every matrix $G$, the matrix $\tfrac12[G,\sigma]$ has the blocks $-G_{AB}$ and $G_{BA}$, and zero blocks on the diagonal. So $\|K_B^TG_{BA}\|_2^2+\|K_A^TG_{AB}\|_2^2=\tfrac14\|K^T[G,\sigma]\|_2^2$. Now $[\mathcal O,\sigma]=2[N,\sigma]=2N[\Gamma,\sigma]N$. The matrices $NN^T$ and $N^TN$ are both $J^{-1}\succeq\tfrac12$, and $N$ commutes with $KK^T=2-J$. So
$$\|K^T[\mathcal O,\sigma]\|_2^2=4\,\|K^TN[\Gamma,\sigma]N\|_2^2\ \ge\ 2\,\|K^TN[\Gamma,\sigma]\|_2^2\ \ge\ \|K^T[\Gamma,\sigma]\|_2^2.\tag{6}$$
So in (5) we may write $\Gamma$ for $\mathcal O$. Then the three terms are those in (a), because $K_AK_B^T=-\hat\Gamma_{AC}\hat\Gamma_{CB}$, $K_B^T\Gamma_{BA}=-\hat\Gamma_{CB}\hat\Gamma_{BA}$ and $K_A^T\Gamma_{AB}=-\hat\Gamma_{CA}\hat\Gamma_{AB}$. This proves (a).
*Part (b).* Let $GM_2=0$. By (a) the three products vanish. Let $A_B$ and $A_C$ be the ranges of $\hat\Gamma_{AB}$ and of $\hat\Gamma_{AC}$, two subspaces of $A$. They are orthogonal, because $\hat\Gamma_{BA}\hat\Gamma_{AC}=0$. The $AB$ block of $\hat\Gamma^2=-1$ says $\hat\Gamma_{AA}\hat\Gamma_{AB}+\hat\Gamma_{AB}\hat\Gamma_{BB}=-\hat\Gamma_{AC}\hat\Gamma_{CB}=0$. So $\hat\Gamma_{AA}$ maps $A_B$ into itself. In the same way it maps $A_C$ into itself and, being antisymmetric, also the rest $A_0$ of $A$. Do the same in $B$ and in $C$. The kernel of $\hat\Gamma_{BA}=-\hat\Gamma_{AB}^T$ is the orthogonal complement of $A_B$. So $\hat\Gamma_{BA}$ maps $A_B$ into $B_A$, and $A_C$ and $A_0$ to 0. Therefore $\hat\Gamma$ maps each of the spaces $A_B\oplus B_A$, $B_C\oplus C_B$, $C_A\oplus A_C$, $A_0$, $B_0$ and $C_0$ into itself. These are the blocks.
*The converse, for every state.* Let the state be built from pairs. The determinants in Theorem 1 do not change under the change of basis, and the ratio is a product over the blocks. A block without $B$ has ratio $\det(1+X)/\det(1+X)=1$, and in the same way a block without $A$. A block $\Omega$ on $A$ and $B$ alone has $\Omega^2=-1$, so $\mathcal O=\Omega$. Let its parts have sizes $a$ and $b$, and put $d=\det\tfrac12(1+\Omega_A\Omega_A^T)=\det\tfrac12(1+\Omega_B\Omega_B^T)$. Then $\det(1+\Omega)=2^{(a+b)/2}$, $\det(1+\Omega_A)=(2^ad)^{1/2}$ and $\det(1+\Omega_B)=(2^bd)^{1/2}$. So its ratio is $2^{(a+b)/2}\,d\,/\,(2^{(a+b)/2}\,d)=1$.
*Part (c).* Here $p_0=1-3\varepsilon$ and $p_1=p_2=p_3=\varepsilon$ in Theorem 5, and the three local parities are $\alpha=1-4\varepsilon$. Put $e=\begin{pmatrix}0&1\\-1&0\end{pmatrix}$. The diagonal blocks of $\hat\Gamma$ are $\alpha e$, up to one common sign. So the $AC$ block of $\hat\Gamma^2=-1$ says $\hat\Gamma_{AB}\hat\Gamma_{BC}=\mp\alpha\,(e\hat\Gamma_{AC}+\hat\Gamma_{AC}e)$. This is $\mp2\alpha e$ times the part of $\hat\Gamma_{AC}$ that commutes with $e$. If both modes get the same phase, then $e^{\theta e}$ acts on both sides of $\hat\Gamma_{AC}$, and only the hopping of one particle between $A$ and $C$ stays the same. So that part is the hopping, and it is $2\sqrt{p_1p_3}=\tfrac12(1-\alpha)$ times an orthogonal matrix. So each product in (a) is $\alpha(1-\alpha)$ times an orthogonal matrix, and the right side of (a) is $6\alpha^2(1-\alpha)^2$. By Theorem 5
$$\frac{E_AE_BE_C}{Z}-1=\frac{(1+\alpha^2)^3}{1+4\alpha^3+3\alpha^4}-1=\frac{\alpha^2(1-\alpha)^2(3+2\alpha+\alpha^2)}{1+4\alpha^3+3\alpha^4}.$$
The left side of (a) is $8\log(E_AE_BE_C/Z)$, and $\log(1+x)\le x$. So it is at most $\frac{4\,(3+2\alpha+\alpha^2)}{3\,(1+4\alpha^3+3\alpha^4)}$ times the right side, and this factor tends to 1 as $\alpha\to1$.

**Figure 1.** The proof of $GM_2\ge0$ for a party with one mode, in a state with a fixed number of particles. Then $-i\Gamma$ is a self-adjoint complex matrix $H$ and $-\bar H$ side by side, and each block on $A$ is one complex number: the mean (black) of points (grey), one for each eigenvalue of $H$. The area of a grey point is its weight in $A$. Here the eigenvalues are $0$, $\tfrac5{12}$ and $\tfrac{20}{21}$, with the weights $\tfrac49$, $\tfrac19$ and $\tfrac49$. Left: $\mathcal O$ on half a circle, and the number $\tfrac12(1+|\text{mean}|^2)$. Its square is the $q$ of (1), because each complex number counts twice in a real determinant. Middle: $y$ on a line, and right: $y^{-1}$ on a circle, each with $|\text{mean}|^2$ over the mean of the squared absolute values. By (3) the first number is at most the second, and by (3) for $B$ and Jacobi's formula it is at most the third. And the two means of squares have a product of at least 1. So $GM_2$ is half of the sum of three logarithms that are not negative. They are the three parts of the bar. Here $GM_2\approx0.138$. Drawn from exact fractions, on the page and in the PDF.

**Two warnings.** *Built from pairs* does not mean that the state is a product of two-party states: a block may take one single Majorana operator from each of two parties. The state in the centre of Theorem 5 is such a case. And it matters that the state is Gaussian: paper 03 has a state of four modes with fixed parity and $GM_2=-0.0253$.

**A consequence.** $GM_2$ does not change under unitaries inside the parties. So a pure state of three parties with $GM_2<0$ is not a fermionic Gaussian state, in any local basis.

**In the collection.** Conjectures E and E* of the deep pass; the question is from the audit of 20 December. Theorems G and H there are the case in which one party is maximally mixed; *two-party decomposable* is the word there for *built from pairs*. The second audit there showed that a state is built from pairs exactly if the three products in (a) are 0 (finding X2-04), and its searches suggested $48\,GM_2\ge T^2$, where $T$ is the sum of the three norms (X2-14). This follows from (a), since $T^2$ is at most three times the sum of the squares. The proof is by AI agents of this atlas, 2 January 2027. The agent that put a first and longer proof of $GM_2\ge0$ into Lean found the short one; (a) is what one gets if one keeps the terms that the short one leaves out. The first proof now proves Theorem 7.

**Would be refuted by.** A pure Gaussian state for which (a) fails.

## 4. The upper bound

### Theorem 3 (the largest value)

Let $A$ be the smallest party, with $k$ modes. Then:
(a) $GM_2\le\tfrac k2\log\tfrac{125}{81}$.
(b) The two sides are equal exactly if, after a change of the orthonormal basis of Majorana operators inside each party, the covariance of the whole state is a direct sum of $k$ copies of that of $\tfrac1{\sqrt3}(|011\rangle+|101\rangle+|110\rangle)$, one mode for each party, and of a block without $A$.

**Proof.** *One vector at a time.* Put $h=-i\Gamma$. This is self-adjoint with eigenvalues in $[-1,1]$. As in the proof of Theorem 2, $y=1-\Gamma=1-ih$ and $\mathcal O=2y^{-1}-1$. Put $T=\mathcal O_A$ and $D=1+TT^*$. Then $(y^{-1})_A=\tfrac12(1+T)$ and $y_A=1-ih_A$. Jacobi's formula for minors of the inverse says $\det y_B=\det y\,\det(y^{-1})_A$. So the quotient (1) is $\det y_A\,\det(y^{-1})_A/\det\tfrac12D$, and
$$\Big(\frac{E_AE_BE_C}{Z}\Big)^2=\det(1+h_A^2)\,\det L,\qquad L=D^{-1}(1+T)(1+T)^*D^{-1}.\tag{7}$$
Let $x_1,\dots,x_{2k}$ be an orthonormal basis of eigenvectors of $h_A$, with eigenvalues $\eta_l$. By Hadamard's inequality $\det L\le\prod_l\langle x_l,Lx_l\rangle$. So (a) follows if for every unit vector $x$ in $A$, with $\eta=\langle x,hx\rangle$,
$$(1+\eta^2)\,\|p\|^2\le\tfrac{125}{81},\qquad p=(1+T)^*D^{-1}x.\tag{8}$$
*Two conditions on $p$.* Inner products are linear in the second argument. Put $g=D^{-1}x$ and $m=2g-p$. So $p=g+T^*g$ and $m=g-T^*g$. Since $\langle x,g\rangle=\langle Dg,g\rangle=\|g\|^2+\|T^*g\|^2$,
$$\langle x,p+m\rangle=\|p\|^2+\|m\|^2.\tag{9}$$
Put $u=2(1+ih)^{-1}g$. Its part in $A$ is $(1+T^*)g=p$. Since $hu=i(u-2g)$, the part of $hu$ in $A$ is $-im$. The number $\langle u,hu\rangle=i\|u\|^2-2i\langle p,g\rangle$ is real. So $\|u\|^2=2\operatorname{Re}\langle p,g\rangle$ and $\langle u,hu\rangle=2\operatorname{Im}\langle p,g\rangle$. With $2g=p+m$ this gives
$$\langle u,(1-h)u\rangle=b,\qquad b=\|p\|^2+\operatorname{Re}\big((1+i)\langle p,m\rangle\big),\qquad\langle x,(1-h)u\rangle=\langle x,p+im\rangle.$$
The inequality of Cauchy and Schwarz for the form $1-h\succeq0$ says
$$|\langle x,p+im\rangle|^2\le(1-\eta)\,b.\tag{10}$$
The form $1+h\succeq0$ gives the same with $-\eta$ and $-i$ in place of $\eta$ and $i$. What follows does not depend on the sign of $i$. So let $\eta\ge0$.
*The estimate.* Let $\eta<1$. (If $\eta=1$, then (10) holds with every smaller $\eta$ too, for $b\ge0$; let it tend to 1.) Put $s=\tfrac{2\eta}{1+3\eta}\le\tfrac12$ and $\lambda=\tfrac s{1-\eta}$. By (10) and (9), $\|p\|^2$ is at most
$$\|p\|^2+\lambda\big((1-\eta)b-|\langle x,p+im\rangle|^2\big)+\tfrac53\big(\operatorname{Re}\langle x,p+m\rangle-\|p\|^2-\|m\|^2\big)$$
$$=\tfrac53\operatorname{Re}\langle x,p+m\rangle-q(p,m),$$
$$q(p,m)=(\tfrac23-s)\|p\|^2+\tfrac53\|m\|^2-s\operatorname{Re}\big((1+i)\langle p,m\rangle\big)+\lambda\,|\langle x,p+im\rangle|^2.$$
Split $p$ and $m$ into parts along $x$ and orthogonal to $x$. For the orthogonal parts $q$ is the form with the matrix on the left, and for the parts along $x$ it is the one on the right:
$$\begin{pmatrix}\tfrac23-s&-\tfrac{1+i}2s\\[5pt]-\tfrac{1-i}2s&\tfrac53\end{pmatrix},\qquad\begin{pmatrix}\tfrac23-s&-\tfrac{1+i}2s\\[5pt]-\tfrac{1-i}2s&\tfrac53\end{pmatrix}+\lambda\begin{pmatrix}1&i\\-i&1\end{pmatrix}.$$
The first has the determinant $\tfrac{10}9-\tfrac53s-\tfrac12s^2\ge\tfrac{11}{72}$, so both are positive definite. The second has the determinant $\Delta=\tfrac{10}9+\tfrac73\lambda-\tfrac53s-\tfrac12s^2$, and the entries of its inverse add up to $(\tfrac73+2\lambda)/\Delta$. So the largest value of $\tfrac53\operatorname{Re}\langle x,p+m\rangle-q(p,m)$ is $\tfrac{25}{36}(\tfrac73+2\lambda)/\Delta$. With $s$ and $\lambda$ put in,
$$\|p\|^2\le\frac{25\,(1+3\eta)(7+26\eta-21\eta^2)}{24\,(5+31\eta+39\eta^2+9\eta^3)},\tag{11}$$
$$\frac{125}{81}-(1+\eta^2)\|p\|^2\ge\frac{25\,(3\eta-1)^2\,(189\eta^3-45\eta^2+37\eta+11)}{648\,(5+31\eta+39\eta^2+9\eta^3)}\ge0,$$
because $189\eta^2-45\eta+37>0$. This is (8), and (a) is proved.
*When it is reached.* Let the two sides of (a) be equal. Then (8) is an equality for each $x_l$, so $|\eta_l|=\tfrac13$. Let $\eta_l=\tfrac13$, and write $x$ for $x_l$; the other case differs only in signs. The estimate is an equality too. So the parts orthogonal to $x$ vanish, and the parts along $x$ are where the largest value is taken: $p=\tfrac{7-i}6x$ and $m=\tfrac{3+i}6x$. So $g=\tfrac56x$ and $T^*g=\tfrac{2-i}6x$. With $Dg=x$ this gives $Tx=\tfrac{2+i}5x$. Let $\mu$ be the spectral measure of $h$ in the vector $x$. Then $\int u\,d\mu=\tfrac13$ and $\int(1-iu)^{-1}d\mu=\langle x,(y^{-1})_Ax\rangle=\tfrac{7+i}{10}$. So the integrals of $1,u,u^2,u^3$ against $d\mu/(1+u^2)$ are $\tfrac7{10},\tfrac1{10},\tfrac3{10},\tfrac7{30}$, and
$$\int\big(u+\tfrac13\big)^2(1-u)\,\frac{d\mu}{1+u^2}=\tfrac19\cdot\tfrac7{10}+\tfrac59\cdot\tfrac1{10}+\tfrac13\cdot\tfrac3{10}-\tfrac7{30}=0.$$
So $\mu$ lives on the points $-\tfrac13$ and $1$, and $3h^2x=2hx+x$. Put $z=\tfrac32(hx-\tfrac13x)$. This is a unit vector in $B$, with $hx=\tfrac13(x+2z)$ and $hz=\tfrac13(2x+z)$. For different $l$ these pairs are orthogonal, for $\langle z_l,z_j\rangle=\tfrac94\langle x_l,h^2x_j\rangle=0$. So $h$ is a direct sum of $2k$ blocks $\pm\tfrac13\begin{pmatrix}1&2\\2&1\end{pmatrix}$, each on one line of $A$ and one line of $B$, and of a block on $B$ alone. This holds for every orthonormal basis of eigenvectors of $h_A$. Since $\Gamma$ is real, $\bar h=-h$. So take for $-\tfrac13$ the complex conjugates of the vectors for $\tfrac13$. Then each block with $+$ has its complex conjugate among those with $-$. Two such blocks together are $h$ for one mode of $A$ and one of $B$ in the state of (b), whose one-particle matrix there is $\tfrac13\begin{pmatrix}2&1\\1&2\end{pmatrix}$ up to a local phase. And $\Gamma$ fixes the state up to an orthogonal change in $C$.
*The converse.* The quotient (1) is a product over the direct sum. The block without $A$ gives 1, and each copy gives $\tfrac{125}{81}$ by Theorem 5.

**In the collection.** Paper 03, Theorem 4, claims (a) and the lower bound if one party has one mode; its proof has a gap. The deep pass closed it on the same day as this note, in another way: its Theorem M reduces that case to parties with 1, 1 and 2 modes, and there inequalities of the paper for four real numbers, in Lean, give both bounds. Its Theorem M′ reduces every partition to parties with $m$, $m$ and $2m$ modes. An atlas of 21 December claims the bounds with $k=1$ if the covariance between two parties has rank at most 2; its proof is not recovered, and we have not looked at that claim. The value $\tfrac12\log\tfrac{125}{81}$ for the W state, which is the extremal state here with empty and filled exchanged, is in [IN25]. The proof here was found by an AI agent of this atlas on 2 January 2027.

**Would be refuted by.** A Gaussian state with $GM_2>\tfrac k2\log\tfrac{125}{81}$.

## 5. Special cases, three matrices, and a more general inequality

### Proposition 4 (one party maximally mixed)

Let $A$ be maximally mixed: $X=0$.
(a) Put $N=Y(1-W)^{-1}Y^T$. Then
$$\frac{Z}{E_AE_BE_C}=\frac{\det(1+NN^T)}{\det(1+N)},\qquad NN^T\preceq\operatorname{sym}N.\tag{12}$$
(b) Let $A$ have $k$ modes. Then $GM_2\le k\log\tfrac{1+\sqrt2}2\approx0.188\,k$. This is the best bound: it is reached if $B$ has at least $k$ modes and $C$ at least $2k$.

**Proof.** (a) *The ratio.* By Schur complements $\det(1+\Gamma)=\det(1-\Gamma)=\det(1-W)\det(1+N)$, and the $A$ block of $(1-\Gamma)^{-1}$ is $(1+N)^{-1}$. So $\mathcal O_A=2(1+N)^{-1}-1=(1+N)^{-1}(1-N)$, and $\tfrac12(1+\mathcal O_A\mathcal O_A^T)=(1+N)^{-1}(1+NN^T)(1+N)^{-T}$. Theorem 1 and $\det(1+W)=\det(1-W)$ give the ratio.
*The bound.* Put $b=(1-W)^{-1}$. Then $b+b^T=b\,(b^{-T}+b^{-1})\,b^T=2bb^T$. So $\operatorname{sym}N=Ybb^TY^T$, while $NN^T=Yb\,(Y^TY)\,b^TY^T$, and $Y^TY\preceq1$.
(b) Here $h_A=0$. So (7) is $\det L\le\prod\|p_l\|^2$, with one vector $p$ as in (8) for each of the $2k$ vectors $x_l$. By (9), $\|p\|^2+\|m\|^2\le\|p\|+\|m\|$. So $\|p\|^2-\|p\|\le\|m\|-\|m\|^2\le\tfrac14$, and $\|p\|\le\tfrac12(1+\sqrt2)$. This is the bound. It is reached for $W=0$ and $Y=(\sqrt2-1)^{1/2}\cdot1$ on $k$ modes of $B$: then $N=\sqrt2-1$, and each of its $2k$ eigenvalues gives the factor $\tfrac{1+N}{1+N^2}=\tfrac12(1+\sqrt2)$. The matrix $1-\Gamma^T\Gamma$ has the rank $4k$ there, so $C$ needs $2k$ modes. Other modes of $B$ and $C$ may be in any state of their own.

**The sign in this case.** Here $GM_2\ge0$ follows in one line. By (12) $\|N\|^2\le\|N\|$, so the eigenvalues $x$ of $NN^T$ lie in $[0,1]$, where $1+3x\ge(1+x)^2$. So
$$\det(1+N)^2=\det(1+2\operatorname{sym}N+NN^T)\ge\det(1+3NN^T)\ge\det(1+NN^T)^2.\tag{13}$$

**In the collection.** Theorems G and H of `CROSS-FAMILY.md`. They widen a theorem of paper 03, with a proof in Lean, for two maximally mixed parties. Lemma F there is a more general matrix inequality; (12) and (13) are its steps 4 and 5, in the case that is needed. Part (b) is from the second AI referee of this note. Proposition H′ there says more from below if $B$ is maximally mixed too: with $P=Y^TY$, $GM_2\ge\tfrac14\|P-P^2\|_2$, and $\tfrac14$ is the best constant.

**Would be refuted by.** A covariance with $X=0$ for which (12) fails, or one with $k$ modes in $A$ and $GM_2>k\log\tfrac{1+\sqrt2}2$.

### Theorem 5 (three parties with one mode each)

Every state of fixed parity on three modes is Gaussian. Up to local phases, and up to an exchange of empty and filled in one mode, it is $\sqrt{p_0}|000\rangle+\sqrt{p_1}|011\rangle+\sqrt{p_2}|101\rangle+\sqrt{p_3}|110\rangle$ with $p_j\ge0$ and $\sum p_j=1$: one point of a tetrahedron. There
$$Z=\Big(\sum p_j^2\Big)^2+16\,p_0p_1p_2p_3,\qquad E_A=(p_0+p_1)^2+(p_2+p_3)^2,$$
and $E_B,E_C$ with the pairs $02|13$ and $03|12$. Then
(a) $0\le GM_2\le\tfrac12\log\tfrac{125}{81}$. It is 0 exactly on the six edges and in the centre. The maximum is reached exactly in the centres of the four faces.
(b) Each continuous path from the centre to an edge passes a state with $GM_2\ge\tfrac12\log(4-2\sqrt2)\approx0.0792$. This is the best such bound.

**Proof.** *The states.* The states of even parity are the unit vectors of $\mathbb C^4$. The Gaussian unitaries of three modes act on them as $SU(4)$, which moves each unit vector to every other, and the empty state is Gaussian. Three local phases and a global one act on the four phases of the amplitudes by an invertible linear map, so all phases can be removed. The exchange of empty and filled in one mode is a local unitary, and it turns even parity into odd.
*The quantities.* Party $A$ is empty with probability $p_0+p_1$, and so on. Put $r_j=\sqrt{p_j}$. The matrix $R$ of Definition 2 splits into the two blocks
$$\begin{pmatrix}p_0&p_1\\p_2&p_3\end{pmatrix},\qquad\begin{pmatrix}r_0r_3&r_1r_2\\r_1r_2&r_0r_3\end{pmatrix}.$$
For a $2\times2$ matrix $\operatorname{Tr}(M^TM)^2=(\operatorname{Tr}M^TM)^2-2\det(M)^2$. So $Z=(\sum p_j^2)^2+4(p_0p_3+p_1p_2)^2-4(p_0p_3-p_1p_2)^2$, which is the formula.
(a) *The lower bound.* Put $s=\sum p_j$, which is 1. By expansion
$$3\big(E_AE_BE_C-s^2Z\big)=4\sum_{\{i,l\}}p_jp_k\,(p_i-p_l)^2\,K_{il},$$
$$K_{il}=3p_i^2+4p_ip_l+3p_l^2+3(p_i+p_l)(p_j+p_k)+2p_jp_k.$$
The sum runs over the six pairs, and $j,k$ are the other two indices. No term is negative. When are all six 0? If two of the $p_j$ are 0, then all six are: this is an edge. If not, let all six be 0. For each pair $i,l$ with $p_j,p_k>0$ we have $K_{il}>0$, so $p_i=p_l$. If one $p_l$ were 0, this would give $p_i=0$ for a second index. So all $p_j$ are positive, and then all are equal: this is the centre.
*The upper bound.* $Z$ and $E_AE_BE_C$ are symmetric under all permutations of the $p_j$. So let $p_0\ge p_1\ge p_2\ge p_3$ and write $p_3=x$, $p_2=x+y$, $p_1=x+y+z$, $p_0=x+y+z+w$ with $x,y,z,w\ge0$. The homogeneous polynomial $125\,s^2Z-81\,E_AE_BE_C$ then has 81 monomials, and **all their coefficients are positive integers.** So it is at least 0. It is 0 exactly if each monomial contains a variable that is 0. This holds when $x=z=w=0$, which is the centre of a face, and in no other case.
(b) Use the local parities $\alpha=p_0+p_1-p_2-p_3$, $\beta=p_0+p_2-p_1-p_3$, $\gamma=p_0+p_3-p_1-p_2$. Then $8Z=1+\alpha^4+\beta^4+\gamma^4+4\alpha\beta\gamma$ and $8E_AE_BE_C=(1+\alpha^2)(1+\beta^2)(1+\gamma^2)$. Put $\varrho=\alpha^2+\beta^2+\gamma^2$, $q=\alpha^2\beta^2+\beta^2\gamma^2+\gamma^2\alpha^2$ and $\mu=|\alpha\beta\gamma|$. Put $t=\sqrt2-1$ and $\nu=\tfrac14(2+\sqrt2)$, and take the sphere $\varrho=3t^2$. The centre lies inside it. Each edge lies outside, for there one parity is $\pm1$, so $\varrho\ge1$. On the sphere $q\ge3t\mu$: if $\mu\ne0$, put $u=\alpha\beta/\gamma$, $v=\beta\gamma/\alpha$, $w=\gamma\alpha/\beta$ with absolute values; then $\varrho=uv+vw+wu\le\tfrac13(u+v+w)^2$, and $u+v+w=q/\mu$. So
$$8(\nu E_AE_BE_C-Z)\ge\nu(1+\varrho+q+\mu^2)-(1+\varrho^2-2q+4\mu)\ge g(\mu),$$
$$g(\mu)=\nu\mu^2+\big(3t(\nu+2)-4\big)\mu+\nu(1+3t^2)-1-9t^4.$$
One finds $g(t^3)=0$ and $g'(t^3)<0$. And $\mu\le(\varrho/3)^{3/2}=t^3$. So $g\ge0$ on the sphere, and there $GM_2\ge\tfrac12\log(1/\nu)=\tfrac12\log(4-2\sqrt2)$. On the straight line from the centre to a corner, $\alpha=\beta=\gamma$, this value is the largest one: the slope is 0 only where $\alpha(\alpha^2-1)(\alpha^2+2\alpha-1)=0$, and inside the line that is $\alpha=t$.

**Figure 2.** $GM_2$ for three single modes. Left: one particle; the corners say in which party it is. Middle: $A$ is maximally mixed. Each line joins states with equal amounts, in steps of 0.02. Dots: the amount is 0. Ring: it is largest. Crosses: saddles. Right: the amount along three straight lines from the centre. Drawn on the page and in the PDF.

**Other critical points.** There are six more inside, between the centre and the middles of the edges, at the height $\tfrac12\log\tfrac{1+\sqrt2}2\approx0.0941$. From each of them two directions lead down and one leads up. That there are no others is from the deep pass (`fermion/DOSSIER.md`, by computer algebra). We checked the values and the signs of the second derivatives, and not that the list is complete.

**In the collection.** Part (a) is Theorem 3 of paper 03, with certificates in Lean. Both identities are there too (`main.tex:127-133`): the one for the lower bound in another grouping, and positive coefficients in an ordered chart for the upper bound. The dossier has a second proof of (a), by critical points. Part (b) was found by the first AI referee of this note. [IN25] asks which state of three qubits has the largest $GM_2$. For states of fixed parity (a) gives the answer: the W state, up to local unitaries.

**Would be refuted by.** A state of three modes with fixed parity and $GM_2$ outside these bounds.

### Theorem 6 (three positive matrices)

(a) Let $\psi$ be a state of $N$ particles in $N$ orthonormal orbitals, a Slater determinant. Let $\alpha,\beta,\gamma$ be the parts of the matrix of orbitals in $A,B,C$, and put $a=\alpha^*\alpha$, $b=\beta^*\beta$, $c=\gamma^*\gamma$. These are positive semidefinite $N\times N$ matrices with $a+b+c=1$, and every such triple occurs. With the Pauli matrices $\sigma_x,\sigma_y,\sigma_z$ put $M=a\otimes\sigma_x+b\otimes\sigma_y+c\otimes\sigma_z$. Then
$$Z=\det(M)^2,\qquad E_A=\det\big(a^2+(1-a)^2\big),$$
and $E_B,E_C$ with $b$ and $c$.
(b) Every pure Gaussian state gives such a triple. Let the columns of the matrix with the parts $\alpha,\beta,\gamma$ be an orthonormal basis of the eigenvectors of $-i\hat\Gamma$ with eigenvalue 1. Then $Z=|\det M|$ and $E_A=\det\big(a^2+(1-a)^2\big)^{1/2}$, and so on.
(c) Put $\tau=\operatorname{Tr}(abcb+bcac+caba)$, and let $k$ be the smallest of the ranks of $a,b,c$. Then $\tau\ge0$, and for all $N$ and all positive semidefinite $a+b+c=1$
$$e^{4\tau}\det(M)^2\ \le\prod_{x\in\{a,b,c\}}\det\big(x^2+(1-x)^2\big)\ \le\ \big(\tfrac{125}{81}\big)^k\det(M)^2.\tag{14}$$
The product in the middle is equal to $\det(M)^2$ exactly if $a,b,c$ commute and $abc=0$.
(d) Let $a,b,c$ commute. With $w=a^2+b^2+c^2$ and $t=abc$ on each common eigenvector, the state in (a) has
$$GM_2=\tfrac12\sum\log\frac{(w+2t)^2+4t^2}{w^2}.$$
This covers every state of one particle, in any number of modes. There (c) says $GM_2\ge2abc$, where $a,b,c$ are the probabilities to find the particle in $A$, $B$ and $C$.

**Proof.** (a) The one-particle matrix of $A$ is $\alpha\alpha^*$ up to complex conjugation. Its eigenvalues $\lambda$ give $E_A=\prod(\lambda^2+(1-\lambda)^2)$. It has the same nonzero eigenvalues as $a$, and $\lambda=0$ gives the factor 1.
For $Z$ put $v=\binom\alpha\beta$ and $H=2vv^*-1$. On the complexified space of Majorana operators $\Gamma$ is $iH$ plus its complex conjugate, up to a common sign. So by Theorem 1, $Z=4^{-n}|\det(\mathcal J-iH)|^2$ with $\mathcal J=\sigma_z\otimes P_A+\sigma_x\otimes P_B$ on $\mathbb C^2\otimes\mathbb C^n$. Now $\mathcal J-iH=(\mathcal J+i)-2i\,vv^*$, $(\mathcal J+i)^{-1}=\tfrac12(\mathcal J-i)$ and $|\det(\mathcal J+i)|=2^n$. By Sylvester's identity
$$2^{-n}|\det(\mathcal J-iH)|=|\det(1-i\,v^*(\mathcal J-i)v)|=|\det(c\otimes1-i\,a\otimes\sigma_z-i\,b\otimes\sigma_x)|,$$
because $v^*\mathcal Jv=a\otimes\sigma_z+b\otimes\sigma_x$ and $1-v^*v=c$. Multiply by $1\otimes\sigma_y$: $\sigma_y(c-ia\sigma_z-ib\sigma_x)=a\sigma_x-b\sigma_z+c\sigma_y$. A rotation of the three axes gives the form in the theorem. Every triple occurs: take $\alpha=a^{1/2}$, $\beta=b^{1/2}$, $\gamma=c^{1/2}$.
(b) Take two copies of the state, with the Majorana operators $c_j$ and $c_j'$. Then $d_j=\tfrac12(c_j+ic_j')$ are fermionic modes, with $\langle d_jd_k\rangle=0$ and $\langle d_j^*d_k\rangle=\tfrac12(1+i\hat\Gamma)_{jk}$. So the pair is a state as in (a), and its orbitals are the eigenvectors of $-i\hat\Gamma$ with eigenvalue 1. The covariance of the pair is $\hat\Gamma\oplus\hat\Gamma$. So by Theorem 1 its $Z$ and its purities are the squares of those of one copy.
(c) A party needs only as many modes as the rank of its matrix. So the right side of (14) is Theorem 3 for these states. For the left side let $P$ be the projection onto the orbitals. On the complexified space of Majorana operators $\hat\Gamma$ is $i(2P-1)$ plus its complex conjugate, up to a common sign. So $\hat\Gamma_{AB}\hat\Gamma_{BC}$ is $-4\,\alpha\beta^*\beta\gamma^*$ plus its complex conjugate, and $\|\hat\Gamma_{AB}\hat\Gamma_{BC}\|_2^2=32\operatorname{Tr}(abcb)$. In the same way for the other two. So Theorem 2 (a) is $GM_2\ge2\tau$, and this is the left side of (14).
Let the product in the middle be $\det(M)^2$. Each of its factors is positive, so $\det(M)\ne0$, and $\tau\le0$. But $\operatorname{Tr}(abcb)=\|a^{1/2}bc^{1/2}\|_2^2$, and so on. So all three are 0, and the product of $a,b,c$ is 0 in every order. Put $c=1-a-b$ into $abc=0$ and into $acb=0$: $ab=aba+ab^2$ and $ab=a^2b+ab^2$. So $a^2b=aba$ is self-adjoint. So $b$ commutes with $a^2$, and with its root $a$. Then $c=1-a-b$ commutes with both. The converse is (d).
(d) Take a common eigenvector, and numbers $a,b,c\ge0$ with $a+b+c=1$. Then $\det(a\sigma_x+b\sigma_y+c\sigma_z)^2=w^2$. Put $z_x=(1-x)-ix=1-(1+i)x$. Then $|z_x|^2=x^2+(1-x)^2$, and by expansion $i\,z_az_bz_c=1-2(ab+bc+ca)+(2+2i)abc=w+2t+2it$. So
$$\prod_x\big(x^2+(1-x)^2\big)=(w+2t)^2+4t^2\ \ge w^2.\tag{15}$$
For one particle $\tau=abc\,(a+b+c)=abc$. Here the upper bound is direct: $t\le\tfrac1{27}$ and $w\ge\tfrac13$, so each quotient in (d) is at most $(11^2+2^2)/9^2=125/81$.

**In the collection.** Not there. Part (a) follows quickly from the first display of paper 03. Part (b) is from the second AI referee of this note.

**Would be refuted by.** Three rational matrices for which (14) fails.

### Theorem 7 (normal matrices in a sector)

Let $y$ be an invertible normal matrix whose eigenvalues lie in the sector $|\arg z|\le\tfrac\pi4$, and put $\mathcal O=y^*y^{-1}$. For every split of the space into two orthogonal parts $A$ and $B$
$$|\det y|\,\det\tfrac12(1+\mathcal O_A\mathcal O_A^*)\ \le\ |\det y_A\,\det y_B|.\tag{16}$$
The angle $\tfrac\pi4$ is the largest one for which this holds.

**Proof.** *Polar form.* Write $y=rG^*$ with $r=(y^*y)^{1/2}$ and $G=e^{i\Theta}$. Since $y$ is normal, $r$, $\Theta$ and $y$ commute. The angles lie in $[-\tfrac\pi4,\tfrac\pi4]$, so $\cos\Theta\succeq\tfrac1{\sqrt2}$ and $\pm\sin\Theta\preceq\cos\Theta$. And $\mathcal O=G^2$. Jacobi's formula says $\det(y^{-1})_A=\det y_B/\det y$. So (16) follows from
$$\det\tfrac12(1+\mathcal O_A\mathcal O_A^*)\ \le\ |\det G_A|^2\ \le\ |\det y_A\,\det(y^{-1})_A|.\tag{17}$$
*The right side of (17).* For real $s$ put $y_s=r^sG^*$ and $f(s)=\log|\det(y_s)_A|$. Now $y_1=y$, $y_0=G^*$ and $y_{-1}=(y^{-1})^*$. So the claim is $f(1)+f(-1)\ge2f(0)$, and it is enough that $f$ is convex. The blocks $(y_s)_A$ and $(y_s^{-1})_B$ are invertible, because their self-adjoint parts are positive definite. Fix $s$ and write $y$ for $y_s$. Put $\ell=\log r$. It commutes with $y$, and the derivative of $y$ is $\ell y$. Put
$$R=(y_A)^{-1},\qquad S=\big((y^{-1})_B\big)^{-1},\qquad m=\ell_{AB},\qquad K=y\,V_ARV_A^*.$$
Then $f'=\operatorname{Re}\operatorname{Tr}\ell K$ and $f''=\operatorname{Re}\operatorname{Tr}(\ell^2K-\ell K\ell K)=\operatorname{Re}\operatorname{Tr}\ell K\ell(1-K)$. Next, $1-K=V_BSV_B^*\,y^{-1}$: both sides send the columns of $yV_A$ to 0 and fix those of $V_B$, and together these columns are a basis, for $yV_Ap=V_Bq$ gives $y_Ap=0$ and $p=0$. Insert this, and use $y^{-1}\ell y=\ell$: $f''=\operatorname{Re}\operatorname{Tr}R\,m\,S\,m^*$. Write $y_A=C-iF$ with the self-adjoint matrices $C=(r^s\cos\Theta)_A$ and $F=(r^s\sin\Theta)_A$. Then $\pm F\preceq C$. So $R=R\,y_A^*R^*=R_1+iR_2$ with $R_1=RCR^*$, $R_2=RFR^*$ and $\pm R_2\preceq R_1$. In the same way $S=S_1+iS_2$ with $\pm S_2\preceq S_1$. So
$$f''=\operatorname{Tr}R_1mS_1m^*-\operatorname{Tr}R_2mS_2m^*$$
$$=\tfrac12\operatorname{Tr}(R_1+R_2)m(S_1-S_2)m^*+\tfrac12\operatorname{Tr}(R_1-R_2)m(S_1+S_2)m^*\ \ge0,$$
because the trace of a product of two positive semidefinite matrices is not negative.
*The left side of (17).* Put $\mathcal X=G_{AB}$ and $\mathcal Y=\tfrac1{\sqrt2}\mathcal O_{AB}$. Since $G$ and $\mathcal O$ are unitary, the two sides are $\det(1-\mathcal Y\mathcal Y^*)$ and $\det(1-\mathcal X\mathcal X^*)$. These are the determinants of $M_Y=\begin{pmatrix}1&\mathcal Y\\\mathcal Y^*&1\end{pmatrix}$ and of $M_X$, with $\mathcal X$ in place of $\mathcal Y$. Both are positive definite, for $\|\mathcal Y\|<1$ and $\|\mathcal X\|<1$. Since $\log\det$ is concave, $\log\det M_Y\le\log\det M_X+\operatorname{Tr}M_X^{-1}(M_Y-M_X)$. Put $P=(1-\mathcal X\mathcal X^*)^{-1}=(G_AG_A^*)^{-1}$. The last trace is $-2\operatorname{Re}\operatorname{Tr}\mathcal X^*P(\mathcal Y-\mathcal X)$. So it is enough that $\operatorname{Re}\operatorname{Tr}\mathcal X^*P\mathcal Y\ge\operatorname{Tr}\mathcal X^*P\mathcal X$. The $AB$ block of $\mathcal O=G^2$ is $\sqrt2\,\mathcal Y=G_A\mathcal X+\mathcal XG_B$, and $PG_A=(G_A^*)^{-1}$. So
$$\sqrt2\operatorname{Re}\operatorname{Tr}\mathcal X^*P\mathcal Y=\operatorname{Re}\operatorname{Tr}\mathcal X^*(G_A^*)^{-1}\mathcal X+\operatorname{Re}\operatorname{Tr}(\mathcal X^*P\mathcal X)G_B.$$
We have $\operatorname{sym}G_A\succeq\tfrac1{\sqrt2}$, so $\operatorname{sym}(G_A^*)^{-1}=(G_A^*)^{-1}(\operatorname{sym}G_A)\,G_A^{-1}\succeq\tfrac1{\sqrt2}P$. And $\operatorname{sym}G_B\succeq\tfrac1{\sqrt2}$, with $\mathcal X^*P\mathcal X\succeq0$. So each of the two terms is at least $\tfrac1{\sqrt2}\operatorname{Tr}\mathcal X^*P\mathcal X$.
*The angle.* Let $y$ be the rotation of the plane by an angle $\varphi\le\tfrac\pi2$, and let $A$ be the first coordinate. Then (16) says $\tfrac12(1+\cos^22\varphi)\le\cos^2\varphi=\tfrac12(1+\cos2\varphi)$. This holds only if $\cos2\varphi\ge0$.

**Note.** For $y=1-\Gamma$ this is $GM_2\ge0$. With $2^{-k}$ in place of the middle factor, $k$ the size of the smaller block, (16) is the inequality of Fischer's type for matrices with numerical range in that sector [LS14, DRU13].

**In the collection.** Not there. This was the first proof of $GM_2\ge0$ in this atlas. The short form of the left side of (17) is from the agent that wrote the Lean proof.

**Would be refuted by.** A normal matrix with eigenvalues in the sector for which (16) fails.

## 6. What is open

**More exact upper bounds.** What is the largest $GM_2$ for a given covariance of one party? Theorem 3 uses only its size. Proposition 4 (b) gives the answer if that party is maximally mixed. For the others (11) gives a bound. It is not the best one: at $\eta=0$ it says $\|p\|^2\le\tfrac{35}{24}\approx1.4583$, and the truth is $\tfrac14(3+2\sqrt2)\approx1.4571$.

**Nearly built from pairs.** If $GM_2$ is small, then the three products of Theorem 2 are small. Is the state then close to one that is built from pairs, in the operator norm, with a bound that does not depend on the number of modes? For a fixed number of particles there is a way: if the traces in Theorem 6 (c) are small, then $a$ and $b$ nearly commute, and by Lin's theorem commuting matrices lie near them, with a bound that does not depend on their size [LIN96]. This is not written out here. With pairing it is open.

**Other contractions.** Nothing here says what holds for other Rényi indices, or for a graded contraction [TAS26].

## 7. What was known, and what is new here

| Statement | Known before | Here |
|---|---|---|
| Nonzero $GM_2$ for fermionic Gaussian states | [LZO24], with a covariance method for all Majorana covariances. The value $\tfrac12\log\tfrac{125}{81}$ for the W state, a state of one particle: [IN25], and in other units [GKS22] | |
| $GM_2=0$ for all bosonic Gaussian states | [CN26, CIN26] | |
| $Z$ as a purity of a doubled Gaussian state | the idea of canonical purification and reflected entropy [DF21, BC20], for Majorana covariances [LZO24, AMS26] | written out for this contraction, with all signs |
| Theorem 1 | an equivalent determinant for all Gaussian states [LZO24, AMS26], and for number-conserving states [BP23]; paper 03 (sketch); the deep pass, with another complete proof on the same day | a complete proof, and the forms with $\mathcal O$ |
| Theorem 2 | [CN26] asked whether $GM_2$ is zero. [LZO24] asked for a structure theorem. The collection asked about the sign on 20 December 2026. On 1 January 2027 it proved the sign and the zero set when one party is maximally mixed, and when the matrix $U$ of Theorem 1 is symmetric. It proved that every state built from pairs has the value 0. And it expected $48\,GM_2\ge T^2$ from a search | for all Gaussian states, and with the best constant |
| Theorem 3 | paper 03 for three single modes, and a claim with a gap if one party has one mode; the deep pass closed that gap on the same day. [IN25] asked for the largest value among three qubits | all Gaussian states, and when it is reached |
| Proposition 4 (a) | deep pass, Theorems G and H | a shorter proof |
| Proposition 4 (b) | not found in the works that we looked at | the largest value if one party is maximally mixed |
| Theorem 5 (a) | paper 03, with both identities, and the dossier of the deep pass | |
| Theorem 5 (b) | the heights: the dossier | that no path is lower |
| Theorem 6 | not found in the works that we looked at; (a) follows quickly from the formula of paper 03 | the three matrices, for every Gaussian state |
| Theorem 7 | with $2^{-k}$ in place of the middle factor [LS14, DRU13] | sharper, for normal matrices, and the best angle |

**How we looked.** On 2 January 2027 we searched OpenAlex and alphaXiv for the sign of $GM_2$, of the Rényi Markov gap and of the multi-entropy for free fermions, for a largest value of $GM_2$ or of the Markov gap, and for determinant inequalities for sector matrices and normal matrices. We read the titles and abstracts of all works that OpenAlex lists as citing [CN26] or [CIN26]. We used the lists of the deep pass too (`candidates-20270101/REGISTER-UPDATE.md`, and section 7 of `THEOREM-1-PROOF.md`). We found no earlier proof of Theorem 2, of Theorem 3, of Theorem 6 or of (16). That is not proof that nobody has one.

## 8. Tests, limits and disclosure

- **Tests.** `tools/gaussian.py` tests the formulas of all statements with exact rational or Gaussian rational numbers. Each step of the proof of Theorem 2 is tested on rational covariances of whole states, and both steps of (17) on rational unitary matrices $G$. Theorem 1 is compared with sums over Pfaffians, and for number-conserving states with the contraction of the state vector. The tests are not part of the proofs. Not tested: that the list of critical points is complete, and what is quoted from the deep pass.
- **Lean.** Theorem 2 (a) and (b) and Theorem 3 (a) are proved in Lean 4 with Mathlib, for real matrices of every size, as statements about the determinants in (1): `lean/Obelisk/GaussianLow.lean`, `GaussianSharp.lean` and `GaussianTop.lean`. That 16 is the best number is proved there by another family of states, with 1, 1 and 2 modes. `Gaussian.lean` has eleven theorems more, for Proposition 4, Theorem 5 (a) and Theorem 6 (d). Beside each theorem above it says what belongs to it. Not in Lean: fermionic states, Theorem 1, the family of states in Theorem 2 (c), Theorem 3 (b), Proposition 4 (b), Theorem 5 (b), Theorem 6 (a) to (c), and Theorem 7.
- **No claim about experiments.** $GM_2$ is one of several measures. That it is zero does not say that a state has no entanglement of three parties: the state in the centre of the tetrahedron is, as a state of three qubits, a GHZ state in another basis.
- **Conventions.** We use the ordinary contraction of four copies. A graded fermionic contraction has been announced [TAS26]; its values may differ.
- **Written by AI agents,** and checked by AI agents of the same family. Tests and AI referees do not replace a referee.
