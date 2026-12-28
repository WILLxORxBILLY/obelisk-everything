# Strong converse: the sharp scale for recovering a reference

This strengthens the dimension lower bound. Use $m\ge2$ equally spaced samples and the notation of `Precision.md`, $m\le L-1$. Measure channel error in **half** diamond norm. The memory may be a direct sum of finite quantum blocks with arbitrarily many classical labels. Write $e=\sqrt\epsilon$, $K_m=(\pi/\tau)^{m-1}$, $\tau=1/[4(m-1)]$.

* Fields alone force recovery on a fixed-weight code of dimension $\binom m{\lfloor m/2\rfloor}$ up to error $600mK_m e$.
* Add the bond at zero. The encoder must allow recovery of the **entire $2^m$ matrix factor** from `Theorem.md`, with arbitrary spectators and references, to error at most $F_m e$ where $\ln F_m=m\ln m+O(m)$. In particular for $m=L-1$ this is a uniform recovery map on the full even sector, not just a lower bound on memory.

Take the minimum with one for both errors. For the full interval with the bond, put $R=\ln(1/\epsilon)$. For any fixed $0<\xi<1$, as $L\to\infty$:

$$\begin{array}{ll}
R\ge(2+\xi)L\ln L &: \text{every valid encoder admits recovery with error tending to zero},\\
R\le(2-\xi)L\ln L &: \text{some valid encoder has best recovery error tending to one}.
\end{array}$$

The upper line needs only $L$ questions. For the lower line take $s=\lceil(1-\xi/4)L\rceil$ in the random-mode encoder. Here the earlier two-tail example with $2s<L$ does **not** apply. Instead use dimension: on a maximally entangled input, any decoded state through memory dimension $d$ has Schmidt number at most $d$. Its overlap probability with the original maximally entangled vector is at most $d/2^{L-1}$ (Cauchy–Schwarz on each pure component). Thus half diamond error is at least $1-d/2^{L-1}\to1$. Stirling makes the stipulated probability tolerance attainable. The coefficient two is a leading-scale separation, not a claim about the critical window.

## 1. Coherent extraction lemma

Suppose memory unitaries $\widetilde U_p$ intertwine through $V$ with input unitaries $U_p$ to operator error $\delta$ each. On a factor of dimension $q$, let the $U_p$ act as $P_p\otimes I$ with their uniform average conjugation exactly depolarizing on that factor. This may hold only on a specified code, in which case restrict the input to it. Append a uniform coherent index and apply the controlled output unitaries. The resulting isometry differs by at most $\delta$ from the ideal isometry $N^{-1/2}\sum_p |p\rangle\otimes VU_p$ by orthogonality of index labels, with $N$ their count.

In the index, the vectors $\sqrt{q/N}\sum_p(P_p)_{ab}|p\rangle$ are orthonormal in $(a,b)$: evaluate the depolarizing identity on $|b\rangle\langle d|$ and inspect entry $(a,c)$. Map these vectors isometrically to $|a,b\rangle$ (add space for the complement). In the ideal isometry the input index $b$ is now output coherently, while $a$ forms a uniform pair with the old input factor before $V$. Discard everything but $b$. The actual decoder therefore has half diamond error at most $\delta$ by the pure-state distance bound, also with any reference. All controlled operations act **after** encoding, with no access to $V$ or the environment. Block-diagonal output lifts work with genuinely classical labels.

## 2. Field-only code

Fix spectator occupations compatible with sampled weight $k=\lfloor m/2\rfloor$. The signed permutations of the orthonormal modes in `Precision.md` depolarize this code: independent signs kill different patterns, permutations average the diagonal uniformly. Sign changes are $\exp(i\pi n(w_r))$, lifted by $\exp(i\pi M_r)$ at cost $120\pi K_m e$ each. A star swap with the first mode up to signs is the $\pi/2$ rotation of §3 there, cost $18\pi K_m e$. Any permutation uses at most $3m$ star swaps by transposition decomposition. Correct signs at the end with at most $m$ sign flips. Thus the lemma applies with error at most $600mK_m e$.

With arbitrary free classical storage and quantum block size $d_Q$, the same Schmidt-number argument gives $d_Q\ge(1-600mK_m e)_+\binom mk$. In particular the leading memory law of `Precision.md` holds even for **charged quantum storage alone** when $L\to\infty$ and $\epsilon\downarrow0$, since the binomial loses at most $\log_2(m+1)$ qubits. At fixed $L$ do not drop that term.

## 3. Conditioning the missing direction

For the bond we need the unit vector in the direction $z=(1-P_W)f_1$. Merely dividing the error for an arbitrary sampled rotation by $\|z\|$ could double the exponent. Instead we bound the coefficients of the *specific* projection $g=P_W f_1$ independently of the ill-conditioned inverse frame.

Write $U$ for the matrix of sampled vectors in the eigenbasis, $y=Af_0$, $\mu$ the spectral probability measure of $h$ at $f_0$. For a row subset of size $r$ the absolute exponential determinant with column times $s$ lies between $5/6$ and 1 times

$$|\Delta(\lambda)\Delta(s)|\big/\prod_{a=1}^{r-1}a!$$

by `Theorem.md` §3, with derivative columns interpreted by confluence. Each row also carries the endpoint factor of modulus $\sqrt{\mu_\lambda}$. The sum of squared spectral Vandermondes times their row weights is the Gram determinant of $1,x,\dots,x^{r-1}$ under $\mu$, by Cauchy–Binet. Its ratio from $m$ to $m+1$ is $4^m$: the monic orthogonal residual of $h^mf_0$ has norm $2^m$ by the triangular Krylov basis. For $[U,y]$ the confluent time Vandermonde adds $\prod_{j=1}^{m-1}j\tau=(m-1)!\tau^{m-1}$, and the factorial denominator adds $m!$. Thus

$$\|z\|=\tfrac12\sqrt{\det([U,y]^*[U,y])/\det(U^*U)}\ge Z_m:=\frac56\frac{(2\tau)^{m-1}}m.$$

Next, the least-squares coefficients of $P_W y$ are a convex average of square interpolation coefficients on the $m$-row subsets, weighted by $|\det U_I|^2$. Indeed Cramer's rule for the normal equations replaces one column of $U^*U$ by $U^*y$; expand numerator and denominator by Cauchy–Binet. For each subset, replacing column $j>0$ by the derivative at zero bounds the ratio by

$$\frac65\,\frac{\binom{m-1}j}{j\tau}.$$

This is the absolute derivative at zero of the corresponding Lagrange basis polynomial times the integral ratio. For column zero, differentiate instead the determinant with that time variable: the log Vandermonde derivative has magnitude at most $m/\tau$, while the derivative of the normalized integral has modulus at most 4 since the conjugated diagonal entry lies in $[-4,4]$. Thus the zero coefficient is bounded by $m/\tau+24/5$. Since $f_1=y/2+Jf_0$, $g$ has coefficient 1-norm at most

$$A_m=4+(m+2^m)/\tau.$$

These are coefficients in the sampled vectors themselves, not in the orthogonalized frame. Conjugating mode coordinates preserves their absolute values.

## 4. Lift all Clifford generators without paying twice

Let $b=i\gamma(f_1)\gamma(f_0)$ and $\widetilde b=2N_B-I$ for its plus effect. Its intertwining error is at most $2e$. We want a unitary $U_*$ negating $f_0,g$ and fixing $z$ in the Majorana action, so $(b-U_* b U_*^*)/2=i\gamma(z)\gamma(f_0)$.

* If $\|z\|\ge1/2$, negate the entire sampled span by the $m$ sign changes. This costs at most $120\pi mK_m e$.
* Otherwise $\|g\|>1/2$. The mode $g/\|g\|$ is complex orthogonal to $f_0$, with coefficient norm at most $2A_m$. Use the skew formula of `Precision.md` §3 directly with this vector and angle $\pi$. It negates just these two complex modes and costs at most $72\pi A_m e$.

Subtract the conjugated lift, divide by $2\|z\|$, and use the same operation on the input. The output lift is self-adjoint, possibly large. Its error is at most $B_m e$ where

$$B_m=2(2+120\pi mK_m)+(2+72\pi A_m)/Z_m.$$

The key is the **sum**, not $K_m/Z_m$. Exponentiation at $i\pi/2$ lifts the first Clifford generator up to scalar phase with error at most $\pi B_m e/2$. To rotate $f_0$ into any real frame direction $w_r,Jw_r$, first apply the phase on the first mode if needed, then the star rotation. The rotation lift costs at most $(\pi+18\pi K_m)e$, and conjugation costs twice that. This works equally in conjugate mode coordinates since both phase signs are available.

All ordered subset products of the $2m$ resulting Clifford generators twirl the factor to scalars: the average is invariant under conjugation by each generator, and the generated matrix algebra is full. The product error is bounded by $F_m e$ with

$$F_m=2m\left(\pi B_m/2+2\pi+36\pi K_m\right).$$

Apply §1. Since $\ln K_m=(m-1)\ln m+O(m)$, $\ln A_m=O(m)$ and $\ln(1/Z_m)=(m-1)\ln m+O(m)$, the announced exponent follows. This argument recovers a quantum subsystem, not the outcomes of a classical tomographic experiment.
