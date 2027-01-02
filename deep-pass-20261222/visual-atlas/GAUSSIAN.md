# Three-party correlations of fermionic Gaussian states

**What this is.** A proof of a determinant formula for a four-copy contraction of fermionic Gaussian states, and what follows from it: the Rényi-2 genuine multi-entropy $GM_2$ is never negative when one of the three parties is maximally mixed, and it is zero exactly for states that are built from pairs. The general case is open. Here it becomes a short question about three positive matrices.

**Who wrote it.** AI agents. No human expert has reviewed it. Each of the four theorems has a complete proof on this page, and its formulas have an exact test. Lean has checked the matrix part of Theorem 2, the bounds of Theorem 3, and identity (5) of Theorem 4. One AI referee has read the note; its corrections are in `REVIEW.md`, part G.

**Where it comes from.** Camargo and Nishida asked whether $GM_2$ vanishes for all fermionic Gaussian states [CN26]. It does not [LZO24]. Is it at least never negative? A manuscript of 19 December 2026 in this collection (paper 03) states the determinant formula with a sketch of a proof. An audit of 20 December asked about the sign. The deep pass of 1 January 2027 built two theorems on the formula, and listed its proof as an open task (`candidates-20270101/CROSS-FAMILY.md`, Theorems G and H). This note closes that task. It shortens the proofs of both theorems, gives a short proof for three parties with one mode each, and adds Theorem 4. Section 5 says for each statement what was known.

## Words

- A *mode* is one fermionic degree of freedom: empty or filled. A *party* owns some of the modes.
- $\rho_A$ is the state that party $A$ sees. $\operatorname{Tr}\rho_A^2$ is its *purity*: 1 if it is pure, and as small as possible if it is *maximally mixed*.
- $M\succeq0$ says that a matrix is positive semidefinite. $\operatorname{sym}N=\tfrac12(N+N^*)$.

## 1. Setting

### Definition 1 (state, covariance)

Parties $A,B,C$ have $n_A,n_B,n_C$ modes. Put $n=n_A+n_B$. The modes stand in the order $A,B,C$, and operators act through the Jordan–Wigner representation in that order. Let $c_1,\dots,c_{2(n+n_C)}$ be the Majorana operators of all modes, those of $A$ and $B$ first: they are self-adjoint, and $c_jc_k+c_kc_j=2\delta_{jk}$. A pure state $\psi$ is *Gaussian* if Wick's rule holds: products of an odd number of Majorana operators have mean 0, and for $j_1<\dots<j_{2k}$
$$\langle c_{j_1}\cdots c_{j_{2k}}\rangle=i^k\operatorname{Pf}\big(\hat\Gamma_{j_pj_q}\big)_{p,q},\qquad\hat\Gamma_{jk}=-i\langle c_jc_k\rangle\ (j\ne k).$$
The *covariance* $\hat\Gamma$ is real and antisymmetric, and orthogonal, for the state is pure. Let $\Gamma$ be its block on $A$ and $B$. It is real and antisymmetric, and $\Gamma\Gamma^T\preceq1$. Every such matrix occurs if $n_C\ge n$. Its blocks are
$$\Gamma=\begin{pmatrix}X&Y\\-Y^T&W\end{pmatrix},\qquad X\text{ on }A,\ W\text{ on }B.$$

**Note.** A Gaussian pure state has a fixed parity. All this is standard [BRA05].

### Definition 2 (the contraction, and the multi-entropy)

Let $\rho=\rho_{AB}$. Its *realignment* is the matrix $R_{(a,a'),(b,b')}=\langle a\,b|\rho|a'b'\rangle$. Put
$$Z=\operatorname{Tr}\big[(R^*R)^2\big],\quad E_A=\operatorname{Tr}\rho_A^2,\quad E_B=\operatorname{Tr}\rho_B^2,\quad E_C=\operatorname{Tr}\rho_C^2=\operatorname{Tr}\rho^2,$$
$$GM_2=-\tfrac12\log\frac{Z}{E_AE_BE_C}.$$

**Note.** $Z$ is the contraction of four copies of the state in which $A$ is joined by $g_A=(12)(34)$, $B$ by $g_B=(13)(24)$ and $C$ by $g_C=e$ [PWW22]. $GM_2$ is the Rényi-2 genuine multi-entropy of [GKS22, IN25], and equal to $\kappa$ of [LZO24]. It is zero for every state in which one party is not correlated with the others.

**The three parties are alike.** Multiply all three permutations by $g_A$ and rename the copies: $(e,(14)(23),(12)(34))$ is the same pattern with the parties exchanged. So the contraction treats the three tensor factors alike. To write the parties in another order, neighbouring blocks are exchanged, if need be several times. An exchange multiplies a basis vector by $(-1)^{xy}$, where $x,y$ are the parities of the two blocks. Let $z$ be the parity of the third block and $p$ the total parity, which is fixed. Then $(-1)^{xy}=i^{x}\,i^{y}\,i^{-(x\oplus y)}$ with $x\oplus y=p\oplus z$. So the sign is a product of local phases, and no quantity above changes.

## 2. The determinant formula

### Theorem 1 (the contraction is a determinant)

Put $\mathcal O=(1+\Gamma)(1-\Gamma)^{-1}$. This matrix is orthogonal. Let $\mathcal O_A,\mathcal O_B$ be its diagonal blocks. Let $P_A,P_B$ be the projections onto the two blocks, and $J=\sigma_z\otimes P_A+\sigma_x\otimes P_B$. Then
$$E_A=2^{-n_A}\det(1+X),\qquad E_B=2^{-n_B}\det(1+W),\qquad E_C=2^{-n}\det(1+\Gamma),$$
$$Z=E_C^2\,\det\tfrac12\big(1+\mathcal O_A\mathcal O_A^T\big)=E_C^2\,\det\tfrac12\big(1+\mathcal O_B\mathcal O_B^T\big)=4^{-n}\det(J-1\otimes\Gamma).$$

**Proof.** *Majorana products.* For $S\subseteq\{1..2n_A\}$ and $T\subseteq\{1..2n_B\}$ let $c_Sc'_T$ be the ordered product. These $4^n$ operators are unitary and pairwise orthogonal for the trace, so $\rho=2^{-n}\sum_{S,T}\langle(c_Sc'_T)^*\rangle\,c_Sc'_T$. By Wick's rule the coefficient is 0 for odd $|S|+|T|$. For even $|S|+|T|$ it is $\zeta^{|S|}\zeta^{|T|}C_{ST}$ with the fixed phase $\zeta=e^{-i\pi/4}$ and the real number $C_{ST}=\operatorname{Pf}(\Gamma_{S\cup T})$; put $C_{ST}=0$ for odd $|S|+|T|$.
*Product form.* Let $P$ be the parity of $A$. Then $c_S=\sigma_S\otimes1$ and $c'_T=P^{|T|}\otimes\tau_T$. In all terms that are not zero $|S|\equiv|T|$, so $c_Sc'_T=u_S\otimes\tau_T$ with $u_S=\sigma_SP^{|S|}$. The $u_S$ are unitary. They are pairwise orthogonal: for $|S|\equiv|S'|$ because the $\sigma_S$ are, and otherwise because $\sigma_S^*\sigma_{S'}P$ is a product of an odd number of Majorana operators up to a phase.
*Singular values.* Realignment sends $u\otimes\tau$ to the rank-one matrix $|u\rangle\langle\bar\tau|$. So $R=2^{-n/2}\,V_A\,C'\,V_B^*$ with isometries $V_A,V_B$ and $C'_{ST}=\zeta^{|S|}C_{ST}\zeta^{|T|}$. Hence
$$Z=4^{-n}\operatorname{Tr}\big[(CC^T)^2\big],\qquad E_C=\operatorname{Tr}R^*R=2^{-n}\operatorname{Tr}CC^T.$$
*Purities.* $\operatorname{Tr}CC^T=\sum_K\operatorname{Pf}(\Gamma_K)^2=\sum_K\det\Gamma_K=\det(1+\Gamma)$. In the same way for $\rho_A$ and $\rho_B$. This holds for every Gaussian state, and we use it again below.
*A second Gaussian state.* Take new fermionic modes $a_1,\dots,a_{2n}$, one for each Majorana operator of $A$ and $B$, and the vector $\omega=\exp\big(\tfrac12\sum\Gamma_{jk}a_j^*a_k^*\big)|0\rangle=\sum_K\operatorname{Pf}(\Gamma_K)\,a_K^*|0\rangle$. Its coefficients are the numbers $C_{ST}$. So $CC^T/\det(1+\Gamma)$ is the reduced state of the unit vector $\omega/\|\omega\|$ on the first $2n_A$ modes, and $\operatorname{Tr}[(CC^T)^2]/\det(1+\Gamma)^2$ is its purity.
*Its covariance.* We have $a_j\omega=\sum_k\Gamma_{jk}a_k^*\omega$. With $p_j=a_j+a_j^*$ and $q_j=-i(a_j-a_j^*)$ this reads $(1-\Gamma)p\,\omega=-i(1+\Gamma)q\,\omega$, that is $p_j\omega=-i\sum_l\mathcal O_{jl}q_l\omega$. The operators $\tfrac12(p_j+i\sum_l\mathcal O_{jl}q_l)$ annihilate $\omega$ and obey the anticommutation relations. So $\omega$ is the vacuum of these modes, and it is Gaussian. Its coefficients are real, the $q_l$ have imaginary matrices, and $q_kq_l$ is anti-self-adjoint for $k\ne l$; so $\langle q_kq_l\rangle=\delta_{kl}$, and in the same way $\langle p_kp_l\rangle=\delta_{kl}$. Therefore $\langle p_jq_k\rangle=i\mathcal O_{jk}$. So its covariance is $\begin{pmatrix}0&\mathcal O\\-\mathcal O^T&0\end{pmatrix}$ in the basis $(p,q)$. Its restriction to the first $2n_A$ modes is Gaussian with $\mathcal O_A$ in place of $\mathcal O$. By the formula for purities, the purity is $2^{-2n_A}\det(1+\mathcal O_A\mathcal O_A^T)$. This is the first formula for $Z$.
*The second formula.* Write $\mathcal O=\begin{pmatrix}\mathcal O_A&L\\M&\mathcal O_B\end{pmatrix}$. Since $\mathcal O$ is orthogonal, $\mathcal O_A\mathcal O_A^T=1-LL^T$ and $\mathcal O_B^T\mathcal O_B=1-L^TL$. And $\det(1-\tfrac12LL^T)=\det(1-\tfrac12L^TL)$.
*The third formula.* $J^2=1$ and $\det J=1$, so $\det(J-1\otimes\Gamma)=\det(1-J\Gamma)$; we write $\Gamma$ for $1\otimes\Gamma$. Now $1-J\Gamma=\tfrac12\big[(1+J)+(1-J)\mathcal O\big](1-\Gamma)$. The matrices $\tfrac12(1\pm J)$ are complementary projections. So the determinant is $\det(1-\Gamma)^2$ times that of the compression of $\mathcal O$ to the eigenspace $J=-1$. This space is the range of the isometry $\xi\mapsto(\tfrac1{\sqrt2}P_B\xi,\ P_A\xi-\tfrac1{\sqrt2}P_B\xi)$, so the compression is $\begin{pmatrix}\mathcal O_A&-L/\sqrt2\\-M/\sqrt2&\mathcal O_B\end{pmatrix}$. Let $\mathcal O_A$ be invertible. The $B$ block of $\mathcal O^{-1}=\mathcal O^T$ gives $M\mathcal O_A^{-1}L=\mathcal O_B-\mathcal O_B^{-T}$. So the determinant of the compression is $\det\mathcal O_A\det\tfrac12(\mathcal O_B+\mathcal O_B^{-T})$, and this is $\det\tfrac12(1+\mathcal O_B\mathcal O_B^T)$, for $\det\mathcal O_A=\det\mathcal O_B\det\mathcal O$ and $\det\mathcal O=1$. The general case follows by continuity.

**In the form of the source.** Paper 03 gives $4^{-n}\det(1-J\Gamma)$, written as a matrix of four blocks. Put $U=W-Y^T(1-X)^{-1}Y$. The $B$ block of $(1-\Gamma)^{-1}$ is $(1-U)^{-1}$, so $\mathcal O_B=(1-U)^{-1}(1+U)$, and $\det(1-\Gamma)=\det(1-X)\det(1-U)$. So
$$\frac{Z}{E_AE_BE_C}=\frac{\det(1+UU^T)}{\det(1+W)\,\det(1-U)},$$
which is its second form, in the notation of the deep pass.

**In the collection.** Paper 03, `main.tex:40-50`, with a sketch. Checked by numbers in the deep pass, and called not fully proved there.

**Would be refuted by.** A covariance for which two of the forms differ, or differ from the contraction.

## 3. One party maximally mixed

### Theorem 2 (never negative, and when it is zero)

Let one of the parties be maximally mixed. Then $GM_2\ge0$. And $GM_2=0$ exactly if the state is *built from pairs*: after a change of the orthonormal basis of Majorana operators inside each party, the covariance of the whole state is a direct sum of blocks, and each block involves at most two parties.

**Proof.** The parties are alike, so let $A$ be maximally mixed: $X=0$. Put $b=(1-W)^{-1}$ and $N=YbY^T$.
*The ratio.* By Schur complements $\det(1+\Gamma)=\det(1-\Gamma)=\det(1-W)\det(1+N)$, and the $A$ block of $(1-\Gamma)^{-1}$ is $(1+N)^{-1}$. So $\mathcal O_A=2(1+N)^{-1}-1=(1+N)^{-1}(1-N)$, and $\tfrac12(1+\mathcal O_A\mathcal O_A^T)=(1+N)^{-1}(1+NN^T)(1+N)^{-T}$. Theorem 1 and $\det(1+W)=\det(1-W)$ give
$$\frac{Z}{E_AE_BE_C}=\frac{\det(1+NN^T)}{\det(1+N)}.\tag{1}$$
*The bound.* $b+b^T=b\,(b^{-T}+b^{-1})\,b^T=2bb^T$. So $\operatorname{sym}N=Ybb^TY^T$, while $NN^T=Yb\,(Y^TY)\,b^TY^T$. Since $Y^TY\preceq1$,
$$NN^T\preceq\operatorname{sym}N.\tag{2}$$
So $\|N\|^2\le\|N\|$, and the eigenvalues $x$ of $NN^T$ lie in $[0,1]$. There $1+3x\ge(1+x)^2$. Hence
$$\det(1+N)^2=\det(1+2\operatorname{sym}N+NN^T)\ge\det(1+3NN^T)\ge\det(1+NN^T)^2,\tag{3}$$
and $\det(1+N)>0$, because $\operatorname{sym}(1+N)\succ0$. So the ratio is at most 1.
*Equality.* Let the ratio be 1. Then both steps of (3) are equalities. The first gives $\operatorname{sym}N=NN^T$. The second gives $x\in\{0,1\}$, so $\Pi=NN^T$ is a projection. Write $N=\Pi+K$ with $K$ antisymmetric. Then $\Pi=NN^T=\Pi+(K\Pi-\Pi K)-K^2$. The trace of this is $\operatorname{Tr}K^2=0$, so $K=0$ and $N=\Pi$. Equality in (2) says $(1-Y^TY)^{1/2}b^TY^T=0$. So the range of $b^TY^T$, whose dimension is the rank of $Y$, lies in the eigenspace of $Y^TY$ for the eigenvalue 1, whose dimension is at most the rank of $Y$. So the two dimensions are equal, $Y^TY$ is the projection $P$ onto $r=\operatorname{ran}Y^T$, and $b^T=(1+W)^{-1}$ maps $r$ onto $r$. Hence $W$ maps $r$ into $r$, and so does $b$. Since $b$ is invertible on $r$, the rank of $N=YbY^T$ is that of $Y$. So $\Pi$ is the projection onto the range of $Y$, and $PbP=Y^TNY=Y^TY=P$. So $b$ is the identity on $r$, that is, $W$ vanishes on $r$.
*The blocks.* For a unit vector $v\in r$ we have $\|Yv\|=1$ and $Wv=0$. Since $\hat\Gamma$ is orthogonal, $\hat\Gamma v$ has no part in $C$. So $r\oplus Yr$ carries a block on $A$ and $B$. What is left of $A$ has covariance 0 with $A$ and with $B$, so $\hat\Gamma$ maps it isometrically into $C$: a block on $A$ and $C$. What is left is a block on $B$ and $C$.
*The converse, for every state.* Let the state be built from pairs. The determinants in Theorem 1 do not change under the change of basis, and the ratio is a product over the blocks. A block without $B$ has ratio $\det(1+X)/\det(1+X)=1$, and in the same way a block without $A$. A block $\Omega$ on $A$ and $B$ alone has $\Omega^2=-1$, so $\mathcal O=\Omega$. Let its parts have sizes $p$ and $q$, and put $d=\det\tfrac12(1+\Omega_A\Omega_A^T)=\det\tfrac12(1+\Omega_B\Omega_B^T)$. Then $\det(1+\Omega)=2^{(p+q)/2}$, $\det(1+\Omega_A)=(2^pd)^{1/2}$ and $\det(1+\Omega_B)=(2^qd)^{1/2}$. So its ratio is $2^{(p+q)/2}\,d\,/\,(2^{(p+q)/2}\,d)=1$.

**Two warnings.** *Built from pairs* does not mean that the state is a product of two-party states: a block may take one single Majorana operator from each of two parties. The state in the centre of Theorem 3 is such a case. And it matters that the state is Gaussian: paper 03 has a state of four modes with fixed parity and $GM_2=-0.0253$.

**In the collection.** Theorems G and H of `CROSS-FAMILY.md`, there given the formula of Theorem 1. Lemma F there is a more general matrix inequality; (2) and (3) are its steps 4 and 5, in the case that is needed.

**Would be refuted by.** A Gaussian state with one maximally mixed party and $Z>E_AE_BE_C$.

### Theorem 3 (three parties with one mode each)

Every state of fixed parity on three modes is Gaussian. Up to local phases, and up to an exchange of empty and filled in one mode, it is $\sqrt{p_0}|000\rangle+\sqrt{p_1}|011\rangle+\sqrt{p_2}|101\rangle+\sqrt{p_3}|110\rangle$ with $p_j\ge0$ and $\sum p_j=1$: one point of a tetrahedron. There
$$Z=\Big(\sum p_j^2\Big)^2+16\,p_0p_1p_2p_3,\qquad E_A=(p_0+p_1)^2+(p_2+p_3)^2,$$
and $E_B,E_C$ with the pairs $02|13$ and $03|12$. Then
(a) $0\le GM_2\le\tfrac12\log\tfrac{125}{81}$. It is 0 exactly on the six edges and in the centre. The maximum is reached exactly in the centres of the four faces.
(b) Each way from the centre to an edge passes a state with $GM_2\ge\tfrac12\log(4-2\sqrt2)\approx0.0792$. This is the best such bound.

**Proof.** *The states.* The states of even parity are the unit vectors of $\mathbb C^4$. The Gaussian unitaries of three modes act on them as $SU(4)$, which moves each unit vector to every other, and the empty state is Gaussian. Three local phases and a global one act on the four phases of the amplitudes by an invertible linear map, so all phases can be removed. The exchange of empty and filled in one mode is a local unitary, and it turns even parity into odd.
*The quantities.* Party $A$ is empty with probability $p_0+p_1$, and so on. Put $r_j=\sqrt{p_j}$. The matrix $R$ of Definition 2 splits into the two blocks
$$\begin{pmatrix}p_0&p_1\\p_2&p_3\end{pmatrix},\qquad\begin{pmatrix}r_0r_3&r_1r_2\\r_1r_2&r_0r_3\end{pmatrix}.$$
For a $2\times2$ matrix $\operatorname{Tr}(M^TM)^2=(\operatorname{Tr}M^TM)^2-2\det(M)^2$. So $Z=(\sum p_j^2)^2+4(p_0p_3+p_1p_2)^2-4(p_0p_3-p_1p_2)^2$, which is the formula.
(a) *The lower bound.* Put $s=\sum p_j$, which is 1. By expansion
$$3\big(E_AE_BE_C-s^2Z\big)=4\sum_{\{i,l\}}p_jp_k\,(p_i-p_l)^2\,K_{il},$$
$$K_{il}=3p_i^2+4p_ip_l+3p_l^2+3(p_i+p_l)(p_j+p_k)+2p_jp_k.$$
The sum runs over the six pairs, and $j,k$ are the other two indices. No term is negative. When are all six 0? If two of the $p_j$ are 0, then all six are: this is an edge. If not, let all six be 0. For each pair $i,l$ with $p_j,p_k>0$ we have $K_{il}>0$, so $p_i=p_l$. If one $p_l$ were 0, this would give $p_i=0$ for a second index. So all $p_j$ are positive, and then all are equal: this is the centre.
*The upper bound.* $Z$ and $E_AE_BE_C$ are symmetric under all permutations of the $p_j$. So let $p_0\ge p_1\ge p_2\ge p_3$ and write $p_3=x$, $p_2=x+y$, $p_1=x+y+z$, $p_0=x+y+z+w$ with $x,y,z,w\ge0$. The homogeneous polynomial $125\,s^2Z-81\,E_AE_BE_C$ then has 81 monomials, and **all their coefficients are positive integers.** So it is at least 0. It is 0 exactly if each monomial contains a variable that is 0. This holds when $x=z=w=0$, which is the centre of a face, and in no other case.
(b) Use the local parities $\alpha=p_0+p_1-p_2-p_3$, $\beta=p_0+p_2-p_1-p_3$, $\gamma=p_0+p_3-p_1-p_2$. Then $8Z=1+\alpha^4+\beta^4+\gamma^4+4\alpha\beta\gamma$ and $8E_AE_BE_C=(1+\alpha^2)(1+\beta^2)(1+\gamma^2)$. Put $\varrho=\alpha^2+\beta^2+\gamma^2$, $q=\alpha^2\beta^2+\beta^2\gamma^2+\gamma^2\alpha^2$ and $\mu=|\alpha\beta\gamma|$. Put $t=\sqrt2-1$ and $k=\tfrac14(2+\sqrt2)$, and take the sphere $\varrho=3t^2$. The centre lies inside it. Each edge lies outside, for there one parity is $\pm1$, so $\varrho\ge1$. On the sphere $q\ge3t\mu$: if $\mu\ne0$, put $u=\alpha\beta/\gamma$, $v=\beta\gamma/\alpha$, $w=\gamma\alpha/\beta$ with absolute values; then $\varrho=uv+vw+wu\le\tfrac13(u+v+w)^2$, and $u+v+w=q/\mu$. So
$$8(kE_AE_BE_C-Z)\ge k(1+\varrho+q+\mu^2)-(1+\varrho^2-2q+4\mu)\ge g(\mu),$$
$$g(\mu)=k\mu^2+\big(3t(k+2)-4\big)\mu+k(1+3t^2)-1-9t^4.$$
One finds $g(t^3)=0$ and $g'(t^3)<0$. And $\mu\le(\varrho/3)^{3/2}=t^3$. So $g\ge0$ on the sphere, and there $GM_2\ge\tfrac12\log(1/k)=\tfrac12\log(4-2\sqrt2)$. On the straight way from the centre to a corner, $\alpha=\beta=\gamma$, this value is the largest one: the slope is 0 only where $\alpha(\alpha^2-1)(\alpha^2+2\alpha-1)=0$, and inside the way that is $\alpha=t$.

**Other critical points.** There are six more inside, between the centre and the middles of the edges, at the height $\tfrac12\log\tfrac{1+\sqrt2}2\approx0.0941$. From each of them two directions lead down and one leads up. That there are no others is from the deep pass (`fermion/DOSSIER.md`, by computer algebra). We checked the values and the signs of the second derivatives, and not that the list is complete.

**In the collection.** Paper 03, Theorem 3, with certificates in Lean. For the upper bound it uses positive coefficients in an ordered chart too. The dossier has a proof of (a) by critical points. The identity for the lower bound was found by the AI agent that wrote the Lean proof, and part (b) by the AI referee of this note.

**Would be refuted by.** A state of three modes with fixed parity and $GM_2$ outside these bounds.

## 4. The general case

### Theorem 4 (three positive matrices)

(a) Let $\psi$ be a state of $N$ particles in $N$ orthonormal orbitals, a Slater determinant. Let $\alpha,\beta,\gamma$ be the parts of the matrix of orbitals in $A,B,C$, and put $a=\alpha^*\alpha$, $b=\beta^*\beta$, $c=\gamma^*\gamma$. These are positive semidefinite $N\times N$ matrices with $a+b+c=1$, and every such triple occurs. Then
$$Z=\det\big(a\otimes\sigma_x+b\otimes\sigma_y+c\otimes\sigma_z\big)^2,\qquad E_A=\det\big(a^2+(1-a)^2\big),$$
and $E_B,E_C$ with $b$ and $c$. Here $\sigma_x,\sigma_y,\sigma_z$ are the Pauli matrices.
(b) $GM_2\ge0$ holds for all fermionic Gaussian states if and only if, for all $N$ and all positive semidefinite $a+b+c=1$,
$$\det\big(a\otimes\sigma_x+b\otimes\sigma_y+c\otimes\sigma_z\big)^2\ \le\prod_{x\in\{a,b,c\}}\det\big(x^2+(1-x)^2\big).\tag{4}$$
(c) If $a,b,c$ commute, then (4) holds. With $\sigma=a^2+b^2+c^2$ and $t=abc$ on each common eigenvector,
$$GM_2=\tfrac12\sum\log\frac{(\sigma+2t)^2+4t^2}{\sigma^2}\ ,\qquad0\le GM_2\le\tfrac N2\log\tfrac{125}{81}.$$
It is zero exactly if $abc=0$. This covers every state of one particle, in any number of modes.

**Proof.** (a) The one-particle matrix of $A$ is $\alpha\alpha^*$ up to complex conjugation. Its eigenvalues $\lambda$ give $E_A=\prod(\lambda^2+(1-\lambda)^2)$. It has the same nonzero eigenvalues as $a$, and $\lambda=0$ gives the factor 1.
For $Z$ put $v=\binom\alpha\beta$ and $H=2vv^*-1$. On the complexified space of Majorana operators $\Gamma$ is $iH$ plus its complex conjugate, up to a common sign. So by Theorem 1, $Z=4^{-n}|\det(J-iH)|^2$ with $J=\sigma_z\otimes P_A+\sigma_x\otimes P_B$ on $\mathbb C^2\otimes\mathbb C^n$. Now $J-iH=(J+i)-2i\,vv^*$, $(J+i)^{-1}=\tfrac12(J-i)$ and $|\det(J+i)|=2^n$. By Sylvester's identity
$$2^{-n}|\det(J-iH)|=|\det(1-i\,v^*(J-i)v)|=|\det(c\otimes1-i\,a\otimes\sigma_z-i\,b\otimes\sigma_x)|,$$
because $v^*Jv=a\otimes\sigma_z+b\otimes\sigma_x$ and $1-v^*v=c$. Multiply by $1\otimes\sigma_y$: $\sigma_y(c-ia\sigma_z-ib\sigma_x)=a\sigma_x-b\sigma_z+c\sigma_y$. A rotation of the three axes gives the form in the theorem.
(b) Every triple occurs: take $\alpha=a^{1/2}$, $\beta=b^{1/2}$, $\gamma=c^{1/2}$. So (4) says $GM_2\ge0$ for all Slater determinants. Now let $\Gamma$ be any covariance, and $H=-i\Gamma$. This is a self-adjoint contraction on $\mathbb C^{2n}$, so $\tfrac12(1+H)$ is the one-particle matrix on $A$ and $B$ of a Slater determinant with $2n_A$ and $2n_B$ modes there. For it $(1+iH)(1-iH)^{-1}=\mathcal O$. So by Theorem 1 its $Z$ and its purities are the squares of those of $\Gamma$, and its $GM_2$ is twice that of $\Gamma$.
(c) Take a common eigenvector, and numbers $a,b,c\ge0$ with $a+b+c=1$. Then $\det(a\sigma_x+b\sigma_y+c\sigma_z)^2=\sigma^2$. Put $z_x=(1-x)-ix=1-(1+i)x$. Then $|z_x|^2=x^2+(1-x)^2$, and by expansion $i\,z_az_bz_c=1-2(ab+bc+ca)+(2+2i)abc=\sigma+2t+2it$. So
$$\prod_x\big(x^2+(1-x)^2\big)=(\sigma+2t)^2+4t^2\ \ge\sigma^2.\tag{5}$$
And $t/\sigma\le\tfrac1{27}/\tfrac13=\tfrac19$, which gives $(11^2+2^2)/9^2=125/81$.

**What is known about (4) beyond this.** It holds if all eigenvalues of $a$, or of $b$, or of $c$ are in $\{0,\tfrac12,1\}$. This is Theorem 2, after the eigenvectors for 1 are split off. It holds near every state in which $A$ and $B$ are not correlated, unless both have a pure mode, and it holds if $U$ is symmetric (deep pass, Propositions D′ and B). Paper 03, Theorem 4, claims $0\le GM_2\le\tfrac12\log\tfrac{125}{81}$ whenever one party has one mode; its proof has a gap. An atlas of 21 December in the collection claims this if the covariance between two parties has rank at most 2; its proof is not recovered.

**A known inequality that (4) sharpens.** For a unitary $\mathcal O$ with $\mathcal O+\mathcal O^*\succeq0$, (4) says $|\det(1+\mathcal O)|\,\det\tfrac12(1+\mathcal O_A\mathcal O_A^*)\le|\det(1+\mathcal O_A)\det(1+\mathcal O_B)|$. With $2^{-k}$ in place of the middle factor, $k$ the size of the smaller block, this is the Fischer-type inequality for matrices with numerical range in a sector [LS14, DRU13].

**Two ways that fail.** (i) $|\det(a\sigma_x+b\sigma_y+c\sigma_z)|\le\det(a^2+b^2+c^2)$ is true: average the square of the left matrix over conjugation with $1,\sigma_x,\sigma_y,\sigma_z$, and use that $\log\det$ is concave. But the square of the right side can be larger than the right side of (4). For $a=\tfrac16\begin{pmatrix}4&2\\2&1\end{pmatrix}$, $b=\tfrac13\begin{pmatrix}1&-1\\-1&1\end{pmatrix}$ and $c=\begin{pmatrix}0&0\\0&1/2\end{pmatrix}$ it is $\tfrac{289}{1296}$ against $\tfrac{260}{1296}$. (ii) Let $T$ be the $A$ block of $(1+iH)(1-iH)^{-1}$, and $H_A$ that of $H$. The matrix $\operatorname{sym}[(1+T)(1-iH_A)]-(1+TT^*)$ would do if it were positive, and for one mode it is. For two it need not be: take $H=\tfrac14\begin{pmatrix}0&1&1\\1&0&0\\1&0&0\end{pmatrix}$ and $A$ the first two modes. Its determinant is $-\tfrac1{5184}$.

**Would be refuted by.** For (4): three rational matrices. We searched and found none. Samples with a badly conditioned normalisation can show false violations of the size of the rounding error.

## 5. What was known, and what is new here

| Statement | Known before | Here |
|---|---|---|
| Nonzero $GM_2$ for fermionic Gaussian states | [LZO24], with a covariance method for all Majorana covariances | |
| $Z$ as a purity of a doubled Gaussian state | the idea of canonical purification and reflected entropy [DF21, BC20] | written out for this contraction, with all signs |
| Theorem 1 | paper 03 (sketch); number-conserving states [BP23] | a complete proof, and the forms with $\mathcal O$ |
| Theorem 2 | deep pass, Theorems G and H, given the formula | a shorter proof, without that premise |
| Theorem 3 (a) | paper 03, and the dossier of the deep pass | the lower bound from one identity that can be checked by hand |
| Theorem 3 (b) | the heights: the dossier | that no way is lower |
| Theorem 4 | not found in the works that we looked at; (a) follows quickly from the formula of paper 03 | the three matrices, and the commuting case |
| $GM_2\ge0$ in general | open; asked in the collection on 20 December 2026 | open; equivalent to (4) |

We looked in the works cited here and in the lists of the deep pass (`candidates-20270101/REGISTER-UPDATE.md`). That is not proof that nobody has it.

## 6. Tests, limits and disclosure

- **Tests.** `tools/gaussian.py` tests the formulas of the four theorems with exact rational or Gaussian rational numbers. Theorem 1 is compared with sums over Pfaffians, and for number-conserving states with the contraction of the state vector. The tests are not part of the proofs. Not tested: that the list of critical points is complete, and what is quoted from the deep pass.
- **Lean.** `lean/Obelisk/Gaussian.lean` has eleven theorems about real numbers and real matrices. Beside each theorem above it says which of them belong to it. Not in Lean: fermionic states, Theorem 1, part (b) of Theorem 3, and parts (a) and (b) of Theorem 4.
- **No claim about experiments.** $GM_2$ is one of several measures. That it is zero does not say that a state has no entanglement of three parties: the state in the centre of the tetrahedron is, as a state of three qubits, a GHZ state in another basis.
- **Conventions.** We use the ordinary contraction of four copies. A graded fermionic contraction has been announced [TAS26]; its values may differ.
- **Written by AI agents,** and checked by AI agents of the same family. Tests and AI referees do not replace a referee.
