# The full state, its error and its physical price

The [logarithmic-window theorem](CONNECTION.md) controls individual occupations. Here we count the relevant modes, dispose of the rest, and determine the leading **many-body** error. The trace distance convention is $\frac12\|\cdot\|_1$. Probabilities used in this argument are eigenvalues of the selected density matrix, never a law imposed on the F19 histories.

## 1. Two finite spectral facts

**Ordering.** The eigenvalues of $P_n$ increase strictly with the corresponding $t$ of $J_n$. Here is a proof to specify exactly which pairing is used. Deform the positive arc to $|\theta|<\alpha$, $0<\alpha\le\pi/2$. Keep the bonds and add diagonal $2\cos\alpha\,(j-(n-1)/2)^2/n$. Substitution in the commutator in [Theorem](THEOREM.md) gives zero by the sine addition formula. The tridiagonal has simple spectrum throughout.

The arc restriction also has simple spectrum. Otherwise two eigenpolynomials of degree at most $n-1$ give a nonzero combination $U=(z-e^{i\alpha})Q$ vanishing at that endpoint. Test its eigenvalue equation at $c\in(0,1)$ against $(z-e^{-i\alpha})Q$. On the circle the product of $U$ and the conjugate test is $2e^{i\alpha}(\cos\alpha-\cos\theta)|Q|^2$. After removing the phase its integral against $\mathbf1_{\rm arc}-c$ is strictly negative, impossible.

At $\alpha=0$ the tridiagonal preserves polynomial degrees in the site index $j$: subtract its constant row sum and act on $j^k$ by the two weighted first differences. The leading coefficient becomes $-k(k+1)/n$. Its descending eigenvectors are therefore discrete orthogonal polynomials of degrees $k=0,\ldots,n-1$. At small $\alpha$, analytic perturbation in $\cos\alpha-1$ changes degree by at most two per order in this basis (the perturbation is multiplication by a quadratic, and the reduced resolvent at zero is diagonal). Explicitly, fixing the component along degree $k$ to one, each Taylor coefficient outside $[k-2l,k+2l]$ at order $l$ vanishes by induction in the eigenvalue equation. Thus for the $k$th vector $v$, $\sum_j v_j e^{ij\alpha u}$ on $|u|\le1$ starts at order $\alpha^k$ with a polynomial in $u$ having nonzero degree-$k$ coefficient. The arc integral of its squared modulus has order $\alpha^{2k+1}$. This proves the ordering near zero. Simplicity continues it. Staggering by $(-1)^j$ at half filling sends $J_n$ to $-J_n$ and $P_n$ to $I-P_n$.

**Mode count.** For fixed $a<b$,
$$
\#\{a<t\le b\}=\frac{b-a}{\pi}\log n+O_{a,b}(1).
$$
For $1\le T\le A\log n$ the count in $[-T,T]$ is $O_A((1+T)\log n)$ and there is a positive node in $[T,2T]$ for $T=A\log n$ and sufficiently large $n$.

Here are the error details. Discard $m=\lceil 100(1+T)\rceil$ rows at each end by principal restriction, changing an interval count by at most $4m$ by interlacing. For this proof take $n>4m$. Start the remaining recurrence at $(u_m,u_{m-1})=(1,0)$, and use the positive original outgoing bond on the last step with Dirichlet test $u_{n-m}=0$. At site $j$ the transfer on $(u_j,u_{j-1})$ is
$$
M_j=\begin{pmatrix}s_j&-r_j\\1&0\end{pmatrix},
\quad s_j=t/a_{j+1},\quad r_j=a_j/a_{j+1}.
$$
With $d_j=\min(j,n-1-j)$ and $|t|\le2T$, $|s_j|=O(T/d_j)$, $r_j=1+O(1/d_j)$ and their consecutive differences are $O((1+T)/d_j^2)$ by $1/a_j=1/j+1/(n-j)$. Pair steps. Direct multiplication gives
$$
M_{j+1}M_j=-r_j I+s_j\begin{pmatrix}0&-1\\1&0\end{pmatrix}
+O((1+T)^2/d_j^2).
$$
The angular advance on every vector on the continuous branch near $\pi$ is $\pi-s_j+O((1+T)^2/d_j^2)$, since $r_j$ is close to one. Replace $s_j$ by $(s_j+s_{j+1})/2$ within this error. An unpaired step contributes $\pi/2+O((1+T)/m)$. The final angle is therefore
$$
(n-2m)\pi/2-t\log(n/m)+O(1+T)
$$
by summation. It is strictly decreasing in $t$: differentiating the recurrence gives
$a_{j+1}(u'_{j+1}u_j-u_{j+1}u'_j)=\sum_{k=m}^j u_k^2$.
Each passage through $\pi/2$ modulo $\pi$ gives exactly one Dirichlet root. This proves all assertions, including a growing-window bracket without extrapolating fixed-$T$ asymptotics.

Consequently $(\log n)^{-1}\sum_t F(t)\to\pi^{-1}\int_{\mathbb R} F(t)\,dt$ for continuous exponentially decreasing $F$. Use interval sums on compact sets, the count bound on successive shells up to $A\log n$, then the trivial $n$-term bound with sufficiently large $A$. For true occupations, use the node in $[A\log n,2A\log n]$, (1) there and ordering. Outside $|t|\le2A\log n$ the smaller weight is $O(n^{-\pi A})$. The same holds for the approximate states below. We may take $A$ arbitrarily large and fixed.

## 2. A sharp state-level result

Write $y_0=t$, $y_1=t+n^{-2}Y_2(t)$, and $\sigma_n^{(j)}$ for the product in the common eigenbasis with weights $q=f(y_j)$, $j=0,1$. The first is the velocity-normalized count ansatz. The second uses $J_n+(J_n^3-J_n)/(4n^2)$, of range at most three. Write $\rho_n$ for the exact sea restriction. Let $p=2j+2$, $H=Y_p$, and
$$
K_H=\pi\int_\mathbb R H(t)^2 f(t)(1-f(t))\,dt .
$$
Then
$$
D(\rho_n\Vert\sigma_n^{(j)})\sim\frac{K_H}{2}\frac{\log n}{n^{2p}},\qquad
\frac12\|\rho_n-\sigma_n^{(j)}\|_1\sim
\sqrt{\frac{K_H}{2\pi}}\frac{\sqrt{\log n}}{n^p}. \tag{2}
$$
The constants are $K_{Y_2}=23/420$ and $K_{Y_4}=73673/14784$. In particular, the logarithmic factor in trace distance survives the continuum limit after multiplying by $n^2$.

*Proof.* Restrict first to the logarithmic window. The logit differences $\delta_t=\log(c_n/(1-c_n))-\pi y_j$ equal $\pi n^{-p}H(t)+O(n^{-p-2}(1+|t|)^D)$ by (1). They vanish uniformly there. The product log normalizer is a sum of softplus functions with second derivative $q(1-q)$ and absolute third derivative at most the second derivative. Throughout each small step this curvature changes by a relative factor $1+O(|\delta_t|)$. Hence relative entropy is asymptotic to half
$$
V_n=\sum_t q(1-q)\delta_t^2\sim K_H n^{-2p}\log n .
$$
This uses the mode count and exponential envelope, since $y_j=t+o(1)$ in the window. Outside it the relative entropy per term is bounded by the cross entropy, $O((1+n)n^{-\pi A})$ because $|t|\le n$, $|y_j|=O(n)$, and the dominant signs agree. The total outside trace distance is bounded by the sum of the smaller weights of both laws. Choose $A$ large compared with $p$.

For the window, under the product eigenvalue law of $\sigma$, let $X_t$ be occupation and $Z=\sum_t\delta_t(X_t-q)$. Its variance is $V_n$ and the sum of the third absolute moments of the summands is $O(n^{-3p}\log n)$ by the same mode count. The Lyapunov ratio tends to zero. Thus $Z/\sqrt{V_n}$ tends to a standard normal and its first absolute moment converges by bounded second moments. The likelihood ratio is $e^{Z-\psi(1)}$ with $\psi(b)=\log\mathbb E e^{bZ}$. The softplus estimate gives $\psi(1)=O(V_n)$. Moreover $e^Z-1-Z\ge0$ has expectation $e^{\psi(1)}-1=O(V_n)$, so the likelihood ratio minus one differs from $Z$ by $O(V_n)$ in mean absolute value. Half the mean absolute deviation is therefore asymptotic to $\sqrt{V_n/(2\pi)}$. This proves (2) without assuming that a distance bound from relative entropy is sharp.

The variable with density $f'(t)$ has moment generating function $z/\sin z$ near zero by substitution $u=f(t)$ and the beta integral. Its second, fourth and sixth moments are $1/3,7/15,31/21$. Expansion through degree ten gives the constants above. For a scalar recalibration $y=t(1+b/n^2)$ with fixed $b$, replace $H$ by $Y_2-bt$. The unique minimum is $b=1/10$ and the residual constant is $9/175>0$. **Retuning the temperature cannot remove the leading error.** This is a minimum in the specified scalar family.

**Entropy and modular energy.** For $S$ in nats,
$$
S(\rho_n)\sim S(\sigma_n^{(0)})\sim(\log n)/3,\qquad
S(\rho_n)-S(\sigma_n^{(0)})\sim-\frac{\log n}{30n^2}.
$$
Indeed integrate the binary entropy of $f$ using $u=f(t)$, giving $\pi^{-2}\int_0^1[-u\log u-(1-u)\log(1-u)]/[u(1-u)]\,du=1/3$. The tails cost at most $O(n^{1-\pi A}\log n)$ by monotonicity of binary entropy near zero. Subtracting two leading asymptotics would not prove the second claim. Instead use the exact identity
$$
S(\rho_n)-S(\sigma_n^{(0)})=-\pi\sum_t t\,(c_n-f(t))-D(\rho_n\Vert\sigma_n^{(0)}).
$$
The linear term is $-(\log n)n^{-2}\int tY_2(t) f'(t)\,dt$ to leading order. The integral is $1/30$. Thus the modular-energy response and its strict entropy remainder have different orders.

**Finite certificate.** For any common finite mode list, the exact affinity is $B=\prod_t(\sqrt{c_t q_t}+\sqrt{(1-c_t)(1-q_t)})$. Then $1-B\le D_{\rm tr}\le\sqrt{1-B^2}$ by pointwise minimum and Cauchy–Schwarz. A stronger directly computable interval comes from keeping any subset of modes. Its exact product trace distance is a lower bound by marginalization. Add $\sum_{\rm omitted}|c_t-q_t|$ for an upper bound by telescoping products. These inequalities hold for exact input weights. Decimal evaluations in the accompanying table are numerical, not interval arithmetic certificates.

## 3. No small local substitute for the global state test

For a centered attenuation $P_n^\epsilon=(1-\epsilon_n)P_n+\epsilon_n I/2$ choose the gauge-invariant quasifree state with this covariance, $0\le\epsilon_n\le1$. It commutes with the same **exact** count generator. If $n\epsilon_n\to b\in[0,\infty]$, then its full trace distance from either the exact sea or the count ansatz tends to
$$
1-e^{-b/2}.
$$
For the upper bound couple the independent eigenmode occupations using common thresholds. Agreement probability is at least $(1-\epsilon_n/2)^n$. For the lower bound discard the $O(\log^2 n)$ central modes in the logarithmic window. On the remaining modes take the event that all occupations have their dominant sign. The sea probability tends to one by the tail estimate. Under attenuation it is at most $(1-\epsilon_n/2)^{n-O(\log^2 n)}$. The ansatz has the same limit by (2). This proves the threshold, including $b=\infty$. In particular $\epsilon_n=n^{-1/2}$ converges on every fixed block but becomes perfectly distinguishable on the full interval. Fixed contrast losses describe consistent infinite mixed states. The $n$-dependent family is a sequence of imperfect preparations, not the restrictions of a single such state.

The quasifree hypothesis in this threshold matters. With the **same covariance** the density matrix $(1-\epsilon_n)\rho_n+\epsilon_n I/2^n$ has distance at most $\epsilon_n$ from the sea. The latter is a mixture of two entire preparations. Pair information alone cannot certify independent faults. This is an F15 collision even after all two-point readings are given.

## 4. Physical calibration

At the exact reduced state the modular first law is $\dot S=\operatorname{Tr}(\dot\rho[-\log\rho_n])$ for normalized paths on its support. Every finite sea interval is faithful. For a normalized path with one-body tangent $\dot C$ supported in $|t|\le T$ fixed, the replacement by $2\pi$ times the count boost has error at most
$$
\pi n^{-2}\big(\max_{|t|\le T}|Y_2(t)|+O_T(n^{-2})\big)\|\dot C\|_1
$$
by the diagonal logit formula and trace duality. With the range-three correction the bound begins at $n^{-4}$. This is not a uniform log estimate for arbitrary growing-energy perturbations. A pure product that opens support still has the divergent slope in [N3](../PHYSICS.md).

The count boost is dimensionless. If the physical perturbation changes bond energies by $\delta E_m$ joules in the clean hopping convention, the leading first law reads
$$
k_B\delta S\simeq\frac{2\pi k_B}{\hbar v_F}
\sum_{m=1}^{n-1}\frac{aK_m}{n}\,\delta E_m .
$$
Here $\delta E_m$ denotes the expectation change of the signed bond Hamiltonian with coupling fixed. This weight is a length. Neither the physical time of a notification nor the input work equals that expectation. For a sharply localized perturbation the nominal inverse energy scale is $2\pi\ell(L-\ell)/(L\hbar v_F)$, subject also to the stated spectral error test. The first law does not assert an actual reservoir or heat engine.

At fixed physical length with $a=L/n$, finite nonzero $v_F$ requires $E_{\rm hop}\propto n$. Fixing the hopping energy instead drives that speed to zero. A calibrated matter model can supply the interval boost coefficient to [the null test](../PHYSICS.md) only with an additional identification between the laboratory perturbations and the null stress moment, including speed, transverse multiplicity and length. A one-dimensional interval has two ends and logarithmic entropy. It gives neither a transverse gravitational area coefficient nor the four-dimensional geometry. Rescaling all physical hopping energies by the same factor leaves the state and dimensionless generator unchanged.
