# Finite precision: why the coefficient is one half

Use the encoder and error metric in `Theorem.md`. All lower bounds below already hold for the fields. All upper bounds include the bond. No determinant integral is needed for this part.

## 1. An encoder retaining a random extra mode

For every integer $2\le s<L$, put $h_s=\min(s,L-s)$. There is a memory with

$$d\le h_s 2^{s+1},\qquad \epsilon_s\le\frac{h_s+1}{(s!)^2}+\frac{2}{(2s)!}.$$

Use the exact $2^{L-1}$ memory whenever smaller. Let $P_r$ project onto the first $\min(r,L)$ folded complex modes. By the Krylov support from the folding argument and the integral Taylor remainder of a unitary orbit,

$$\|(1-P_r)v_t\|\le\frac{(4|t|)^r}{r!}\le\frac1{r!}.$$

Choose $j$ uniformly among the $h_s$ modes with indices $s,\ldots,\min(2s,L)-1$. Retain its **address**, the first $s$ modes and mode $j$. This is a physical channel: order those modes first by a fermionic change of basis, trace out the rest, and store a direct sum over addresses. Even observables on the retained modes are represented locally in this ordering. The bond is inside the first two modes. The choice does not depend on the later question.

For the field, write $a=P_s v_t$, $b_j$ for the one-mode projection of $v_t$ onto $j$, $b=\sum_j b_j$. Measure the field on the normalized direction of $w_j=a+h_s b_j$ (the head is nonzero). Write $Q(w)=i\gamma(w)\gamma(Jw)$, a quadratic function on the real vector space, with norm $\|w\|^2$. Averaging the *unnormalized* quadratic keeps the cross term exactly:

$$\mathbb E Q(w_j)-Q(a+b)=h_s\sum_j Q(b_j)-Q(b).$$

Its norm is at most $(h_s+1)/(s!)^2$. Normalizing costs at most $\mathbb E|1-\|w_j\|^2|\le(h_s+1)/(s!)^2$, since the head is orthogonal to the tail. Replacing $a+b$ by $v_t$ costs at most $2/(2s)!$ by the product difference bound. Divide the total by two for probabilities; the displayed bound rounds the last term upwards. A deterministic cutoff alone gives a first-order tail estimate. Random selection and amplitude rescaling remove that first-order loss **without** requiring a heralded success event.

## 2. Conditioning the orbit by a polynomial, not a determinant

Take $2\le m\le L-1$, $\tau=1/[4(m-1)]$, $u_j=\bar v_{j\tau}$ for $0\le j<m$ in the number convention. Orthonormalize these in order to get $w_0=u_0,\ldots,w_{m-1}$. We claim each $w_r=\sum_{j=0}^r\alpha_j u_j$ can be taken with

$$\sum|\alpha_j|\le(\pi/\tau)^r\le K_m:=(4\pi(m-1))^{m-1}.$$

Before complex conjugation the residual is $p_r(e^{i\tau h})f_0$ for the norm-minimizing **monic** polynomial of degree $r$. On the spectral measure at $f_0$ there are $L$ distinct nodes on an arc of angular width at most $2<\pi$. The polynomial has all roots in the unit disk: projecting an exterior root radially onto the disk strictly reduces distances to every node, and not all other factors vanish there. Thus its coefficient 1-norm is at most $2^r$.

For each root $z$ take the closest point $e^{i\tau\mu}$ on the continuous arc $-4\le\mu\le4$. For every spectral $\lambda$,

$$|e^{i\tau\lambda}-z|\ge\tfrac12|e^{i\tau\lambda}-e^{i\tau\mu}|\ge (\tau/\pi)|\lambda-\mu|.$$

Multiply and take spectral 2-norm. The monic degree-$r$ polynomial $\prod_z(h-\mu_z)$ applied to $f_0$ has an outer coefficient of magnitude $2^r$, unaffected by lower powers. The residual norm is at least $(2\tau/\pi)^r$. This proves the claim after normalization. Bounding a whole determinant instead of a single residual would lose the required exponent.

## 3. Turning accuracy for individual fields into a decoder

Let $V$ be the Stinespring isometry of any candidate memory. Omit implicit tensor identities on its environment. For an output effect $N_j$ simulating the minus outcome $n_j=d\Gamma(P_j)$, $P_j=|u_j\rangle\langle u_j|$, the probability condition gives $\|\Delta_j\|\le\epsilon$ for $\Delta_j=V^*N_jV-n_j$. Since $N_j^2\le N_j$,

$$(N_jV-Vn_j)^*(N_jV-Vn_j)\le (1-n_j)\Delta_j(1-n_j)-n_j\Delta_j n_j\le\epsilon I.$$

Write $e=\sqrt\epsilon$. A product of contractions then intertwines to within its length times $e$, by telescoping. This does **not** assume the actual POVMs can be used sequentially without disturbance.

For $r>0$ write $w=w_r=\sum\alpha_j u_j$, $c_j=\langle u_j,u_0\rangle$ (inner product linear in the second argument), $\beta_j=\alpha_j/c_j$. Since $|c_j|\ge\cos 1>1/2$, $\sum|\beta_j|\le 2K_m$. Set $C_j=[P_j,P_0]$. Direct multiplication gives the skew generator

$$G=|w\rangle\langle u_0|-|u_0\rangle\langle w|
=\sum_j\left(\Re\beta_j\, C_j+i\Im\beta_j\,\big([C_j,P_0]+2|c_j|^2 P_0\big)\right).$$

This formula is real-linear in the two quadratures, not a complex multiple of a skew commutator. Replace $P_j$ by $n_j$ to obtain $d\Gamma(G)$ via the CAR. Replace them instead by $N_j$ to get a skew operator $\widetilde G$ on the memory. The two commutators and the last term cost at most $4e,12e,2e$ respectively by the product bound. Hence

$$\|\widetilde G V-V d\Gamma(G)\|\le36 K_m e.$$

Exponentiate for angle $\pi/2$. Duhamel's formula costs only the angle times this error, since both evolutions are unitary regardless of generator norm. Conjugating $n_0$ by this rotation gives $n(w_r)$, by the commutator representation. Conjugating $N_0$ by the output rotation gives an effect $M_r$ satisfying

$$\|M_r V-V n(w_r)\|\le(1+36\pi K_m)e\le \delta_m:=120 K_m\sqrt\epsilon.$$

Use $M_0=N_0$. The rotation is essential: directly forming the quadratic in the poorly conditioned coordinates of $w_r$ would square the conditioning loss.

Every binary occupation pattern $x$ in this orthonormal frame has a unit input vector $\psi_x$ of the required parity, since $m<L$. On the output form the spectral projection $Q_r=1_{[1/2,1]}(M_r)$. For either correct bit the wrong component of $V\psi_x$ has norm at most $2\delta_m$. Measure these projections in order. The product of the correct projections differs on $V\psi_x$ from the identity by at most $2m\delta_m$ by telescoping. Thus one decoder recovers the whole pattern with probability at least $(1-2m\delta_m)_+^2$. For its POVM $D_x$ on dimension $d$, $\sum_x\operatorname{Tr}(D_x\rho_x)\le\sum_x\operatorname{Tr}D_x=d$. Consequently

$$\boxed{d\ \ge\ 2^m\left(1-240m(4\pi(m-1))^{m-1}\sqrt\epsilon\right)_+^2.}$$

No unknown state's data or environment was used in synthesizing the decoder. This lower bound counts the **total** memory dimension, not just the largest quantum block with free classical storage.

## 4. Matching leading term and a failure of robust reversibility

Set $b_R=R/(2\ln R)$, $R=\ln(1/\epsilon)$. Fix any $0<\xi<1$. For $m=\min(L-1,\lfloor(1-\xi)b_R\rfloor)$, the logarithm of the loss inside the positive part is at most $-\xi R/2+o(R)$, uniformly in $L$. Hence $C\ge m-o(1)$. For $s=\lceil(1+\xi)b_R\rceil$, Stirling gives $\ln((s+1)/(s!)^2+2/(2s)!)\le-(1+\xi)R+o(R)$. The upper cost is at most $s+1+\log_2 s$, or $L-1$ by retaining the input. For bounded $L$ the lower uses $m=L-1$ eventually; for growing $L$ rounding is negligible. Send $\xi$ to zero. This proves the claimed uniform asymptotic.

At any fixed positive tolerance choose $s$ from the upper bound independently of $L$. When $L\ge2s+2$, take two occupation basis inputs identical on the first $2s$ modes and differing by two occupied spectator bits. Their encoded states are identical. No recovery channel can approximate both inputs in trace distance better than $1/2$ in the worst case. More generally the same output serves $2^{L-2s-1}$ orthogonal completions, so the worst trace distance is at least $1-2^{-(L-2s-1)}$ by measuring their projectors. This gives an explicit nonuniformity, not simply a claim of poor numerical conditioning.
