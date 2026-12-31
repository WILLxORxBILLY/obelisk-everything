# X7 · The cost of restricting all minors

**Result.** For the degree-$j$ part of the [04 field](../04/Spectrum.md), the joint Xu restriction pays a precisely computable exponential cost. At the interior transition its logarithm per row tends to approximately **0.55225434**. Near the top it costs $4^{N-j+o(N-j)}$. This is a sharp barrier for a particular second-moment proof on the full centered polynomial space. It is not a lower bound on how well a circuit can approximate the target. The transfer itself gives a stronger unrestricted sufficient amplitude than [04 §5](../04/Transfer.md).

Throughout, $X$ is an $N$ square matrix of independent standard complex Gaussians, $P=I-J/N$, $Z=PXP$. Let $j=N-\ell$, $b_j=q_j/N^j$ as in 04 and $C=\binom Nj$. Our target line is
$$U_j=\sigma_j(Z)/(\sqrt{j!}\,C b_j),\qquad 2\le j\le N.$$
Input centering is a conditional expectation on holomorphic polynomials. We may first project a circuit onto degree $j$ and substitute $PXP$. This preserves the pairing and contracts the norm. The projected output $f$ has the same pairing with $\sigma_j(X)$ as with $\sigma_j(Z)$.

## Fixed margins and the joint estimate

Use [Xu v1, (2)–(4), p 3](https://www.alphaxiv.org/abs/2612.gaussian-correlation-permanent-circuits.pdf#page=3) on a $j$ square, with active order $m$, $m^K\le j$, $m\to\infty$, and output divided by $\sqrt L$. Write $T$ for the random map, $Y$ for the unit target, so $\mathbb ETg=\langle g,\mathrm{Per}_j/\sqrt{j!}\rangle Y$. For any fixed $0<\theta<1$,
$$\mathbb E\|Tg_{\lambda\mu}\|^2\le(1+o(1))\frac{\|g_{\lambda\mu}\|_G^2}{(\lambda!\mu!)^\theta}.$$
Here $g_{\lambda\mu}$ has fixed row and column degree vectors, with factorials multiplied componentwise. This strengthens the final norm choice using the Gaussian norm already present in [Xu §4 (10)–(12), pp 5–6](https://www.alphaxiv.org/abs/2612.gaussian-correlation-permanent-circuits.pdf#page=5). Keep the exact copy-bijection identity $\|F\|_2^2=\|g_{\lambda\mu}\|_G^2$. In (12) charge $z^a$ for exceptional positions to $(\lambda!)^{1-\theta}$, using $\lambda!\ge2^z$ for $z$ missing labels and $z^a 2^{-(1-\theta)z}\le(C_\theta a)^a$. Likewise on the other side. The remaining RMS sum has terms bounded by
$$ (C'_\theta m^{C_3})^{a+b+d}j^{-\max(a,b,d)/2}$$
with leading term one. Here $d$ is the number of boxes below the first row, and $C_3$ can be the same absolute power as in Xu's summation. The dimension gain follows from Xu Lemma 3.1. The geometric sum tends to one with the same sufficiently large $K$. Different margin pairs are orthogonal in the phase average. This step uses **one choice per exceptional label**, and does not treat its copies as independent draws.

Restrict to independent uniform $j$-sets of rows and columns by setting the rest to zero. Let $R$ be that restriction and $\mathcal T=(C/b_j)TR$. Then $\mathbb E\mathcal T f=\langle f,U_j\rangle Y$ on centered inputs. For a global row margin $\lambda$ with $s$ positive entries, the exact probability of survival is
$$\binom{N-s}{\ell}/C=(j)_s/(N)_s.$$
In particular $h$ occurrences of one label survive together with probability $j/N$ for every $1\le h\le j$. Different surviving margins still differ. Thus
$$
\mathbb E\|\mathcal T f\|^2\le
\frac{1+o(1)}{b_j^2}\sum_{\lambda,\mu}
  D_\theta(\lambda)D_\theta(\mu)\|f_{\lambda\mu}\|_G^2,\qquad
 D_\theta(\lambda)=\frac{\binom{N-s}{\ell}}{(\lambda!)^\theta}.
$$
The maximum $M_\theta$ is the maximum over $1\le s\le j$ with
$$\lambda!=(a!)^s(a+1)^r,\qquad j=as+r,\quad 0\le r<s.$$
This follows by smoothing unequal positive occupancies. For $z=j-s$ one also has
$$D_\theta\le\binom{\ell+z}{\ell}2^{-\theta z},\qquad M_\theta\le(1-2^{-\theta})^{-\ell-1}.$$
The last inequality sums the negative binomial series. These formulas give a test for individual outputs as well. If Xu's pointwise cosine bound on $TRf$ is $e^{-H_j}$, the degree cosine is at most $e^{-H_j}$ times the displayed RMS bound divided by $\|f\|_G$, capped at one. No spectral hypothesis enters.

## A matching lower bound on this map

We give test vectors for the actual second moment. The statement concerns its operator norm, so these test vectors need not be small circuits. Identify the row occupancy vector with the unit Fock monomial $v_\lambda=x^\lambda/\sqrt{\lambda!}$, using homogeneous tensors as in [04 §1](../04/Transfer.md). For row and column vectors $v_\lambda,v_\mu$, the simultaneous tensor $v_\lambda\otimes v_\mu$ has matrix coefficients $\sqrt{\lambda!\mu!/j!}/\alpha!$ at contingency tables $\alpha$ with these margins. Its copy function $F$ in Xu (10) is identically one. Consequently on every surviving restriction for which all active labels are singletons, the output squared norm is exactly $1/(\lambda!\mu!)$ by (11). This also follows by summing the active permutations and the free tail separately.

Take $\lambda=\mu$ and project each vector by $P^{\otimes j}$, normalizing each projection. The original joint margin then has squared coefficient $p_\lambda^2$ where $p_\lambda=\|P^{\otimes j}v_\lambda\|^2$. Other margins cannot cancel it after the phase average. With $h$ singleton labels this proves
$$\|\mathcal T\|_{\rm RMS,centered}\ \ge\
 p_\lambda\frac{D_1(\lambda)}{b_j}\frac{(h)_m}{(j)_m}.$$

For bounded occupancies and $j/N\to u>0$, $p_\lambda\to 1/(1+u)$. Indeed this is the probability of zero occupation in the uniform mode. Its $k$th falling factorial moment, by applying the $k$th power of $N^{-1/2}\sum_i\partial_i$, is
$$N^{-k}\sum_{|v|=k}\binom{k}{v}^2\prod_i(\lambda_i)_{v_i}.$$
For fixed $k$ the repeated-index terms are $O_k(N^{-1})$. The distinct part tends to $k!u^k$. These are the factorial moments of a geometric variable of mean $u$. Tightness follows from the first moment, uniform integrability of each power from the next one, and uniqueness from the geometric exponential moment. This proves convergence including the atom at zero. At $j=N$ for singleton margins the exact $p_\lambda=\mathrm{Per}(P)$ is consistent with [05 B2](../05/Simplex.md). B2's sharp maximality is for full matching coefficients only. No arbitrary occupancy ordering by B2 has been used.

## Sharp rates and a circuit stress test

For $j/N\to u\in(0,1)$ let $x=s/N$, $a=\lfloor u/x\rfloor$. Define with $0\log0=0$
$$
\begin{aligned}
d_u(x)={}&(1-x)\log(1-x)-(1-u)\log(1-u)-(u-x)\log(u-x)\\
&-x\log(a!)-(u-ax)\log(a+1),\\
b(u)={}&\sqrt u-u-(1-u)\log(1+\sqrt u)+u\log\sqrt u .
\end{aligned}
$$
Then
$$\lim N^{-1}\log\|\mathcal T\|_{\rm RMS,centered}
=\max_{0<x\le u}d_u(x)-b(u).$$
For the upper bound use Stirling and $M_\theta\le M_1^\theta C^{1-\theta}$ then send $\theta$ to one. The maximum stays away from zero since the factorial penalty diverges there. For the lower bound approximate any maximizing occupancy by balanced counts with at least $m$ singletons, moving $O(m)$ units among $O(m)$ labels if necessary. This changes the log weight by $O(m\log N)=o(N)$ and the sampling penalty is at worst that order. Use 04 for the $b_j$ rate. At $u_*$ the maximum is at $x=u_*/2$. The derivative on each piece is $\log((u-x)/(1-x))-\log(a!)+a\log(a+1)$, decreasing with $x$ including downward jumps. The left derivative is positive precisely for $u>4/11$, which holds by the [certified bracket](Precision.md). The right derivative is negative for $u<2/3$. The two contributions are about $0.30741001$ and $0.24484433$.

Even the **upper-bound functional** has an exponential repeated-label penalty on easy centered circuits. For even $j$ near $u_*N$, take $j/2$ disjoint two-by-two blocks and multiply the squares of the unit alternating linear forms $(X_{11}-X_{12}-X_{21}+X_{22})/2$ on them. Under normalized squared Gaussian coefficients the two draws per block choose independent row and column bits. The row collision count and the column collision count are independent $\mathrm{Bin}(j/2,1/2)$. The exact weighted RMS multiplier is $\mathbb E[\binom{\ell+Z}{\ell}2^{-\theta Z}]/b_j$. The central term alone grows exponentially even before dividing by $b_j$. This tests the estimate, not the circuit's true correlation.

For $\ell\to\infty$, $\ell=o(N)$, take $z=\ell$ doubles and $j-2\ell$ singletons. Then $\log D_1=\ell\log2+o(\ell)$ and the sampling log loss is $O(m\ell/j)=o(\ell)$. Conversely use the negative binomial bound and send $\theta$ to one. From the gamma moment [05 B3](../05/Transition.md), $b_{N-\ell}=2^{-\ell-1}\exp(O((\ell+1)^2/N)+o(1))$ in this range. Indeed on $Y<N/2$ change the gamma rate to two. The remaining exponent $Y+(N-\ell)\log(1-Y/N)$ lies between $-2Y^2/N$ and $\ell Y/N$. Jensen on the truncated law gives the lower bound and the gamma generating function the upper. The tail up to $N$ is exponentially small by the gamma tail. Beyond $N$ bound the absolute moment using $|1-Y/N|^j\le(Y/N)^j$ and $N!/(\ell!N^j)=e^{-N+o(N)}$. Therefore
$$\log\|\mathcal T\|_{\rm RMS,centered}=(\log4+o(1))\ell.$$

## Unrestricted amplitude theorem

Let $\Lambda=N^{3/2}/|\tau|$. Suppose the pointwise Xu saving in natural logs is at least $H_N$ uniformly for $j=N-o(N)$, with $H_N\to\infty$, $H_N=o(N)$ and $H_N\gg\log N$. It suffices to have this for $\ell\le K_0 H_N$ with a sufficiently large constant $K_0$. For any fixed $\epsilon>0$, all circuits in that Xu budget have cosine at most $\exp(-\Omega_\epsilon(H_N))$ against the whole background whenever
$$\boxed{\Lambda\le (1-\epsilon)H_N/\log2.}$$

**Proof.** In units of the unprojected top RMS the order $N-\ell$ has norm
$$ b_{N-\ell}\frac{(N+\ell)!}{N!}\frac{\sqrt{(N)_\ell}}{\ell!|\tau|^\ell}
=\frac12\frac{(\Lambda/2)^\ell}{\ell!}
\exp(O((\ell+1)^2/N)+o(1)) $$
uniformly up to $K_0H_N$. Further out the [X3](../03/Cells.md) majorant $(2\Lambda)^\ell/\ell!$ gives an exponentially small tail for large $K_0$. Within the cut, the Poisson weights of mean $\Lambda/2$ outside distance $\epsilon H_N/(4\log2)$ from that mean are exponentially small by Chernoff. This holds also for squared normalized weights since the maximum Poisson mass is at least inverse polynomial in $H_N$ and the perturbation costs $e^{o(H_N)}$. In the central band the weighted bound above costs at most $\exp((\log4+o(1))\ell+o(H_N))$ by taking $\theta$ sufficiently close to one (or first allowing an arbitrarily small fixed error). This leaves a fixed fraction of $H_N$ in the exponent. Combine by Cauchy over orthogonal degrees. If $\Lambda\ge(1+\epsilon)H_N/\log2$ and $\Lambda=O(H_N)$, on typical degrees the **uniform RMS multiplier** already exceeds $e^{H_N}$. This locates the sharp limit of this norm argument with the stated saving.

**Concrete budget.** Use [Xu Lemma 6.1 and §7, pp 8–10](https://www.alphaxiv.org/abs/2612.gaussian-correlation-permanent-circuits.pdf#page=9), including the external price inputs listed in [03](../03/Xu.md). For size $(2N)^p$ use the proof with size power $p+1$ at $j$ and its admissible $\delta_0>0$ in (16). There $k=\lceil j^{2\delta_0}\rceil$, $W\ge(\xi/2)\log_2 j$, and (15) has slack after the grouping term. Hence for some positive $a_p$, one may use $H_N=a_p N^{2\delta_0}\log N$ and up to $\exp(H_N)$ summands, by reducing $a_p$ to fit both inequalities. The change of norm above does not change the pointwise circuit calculation. This gives the sufficient amplitude $C_p N^{3/2-2\delta_0}/\log N$. This uses Xu’s **proof parameters**, not just the black-box conclusion of Theorem 1.1. There is no numerical value of $a_p$ certified here. No uniform circuit upper bound at constant $c>c_*$ follows. At $c=c_*$ the constant circuit already has limiting cosine $0.704997\ldots$.

Under the additional [03 X2 expander derivation, steps 4–6](../03/Xu.md), the same substitution permits $\delta_0=c'/((p+1)^2\sqrt{\log(2p+2)})$ for a sufficiently small absolute $c'$. Indeed the mixed-array price bound there leaves a fixed multiple of $kW/\sqrt{\log(2d)}$ both for the log summand count and for the negative log cosine. For fixed $p$, this is of order $N^{2\delta_0}\log N$. This variant uses the X2 gadget and price assumptions, separate from the conservative original-Xu parameter choice.
