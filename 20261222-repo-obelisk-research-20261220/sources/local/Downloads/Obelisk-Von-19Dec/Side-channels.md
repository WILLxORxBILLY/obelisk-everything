# When a discarded subsystem stops being free purification

Private working note for Will · 19 December 2026. Written mathematical derivation from the U04 setup. Not a Lean certificate, literature-priority claim, or edit to the live project.

## Result

Let $N$ be any finite-dimensional quantum channel. Use output-only trace distance and input rank as in Atif–Pradhan–Winter, [Definition 27](https://arxiv.org/abs/2306.12416v3). No reference system needs to be simulated. Define $r_N(n,e)$ as the largest, over attainable outputs of $N^{\otimes n}$, of the least input rank simulating the output within trace distance $e$ (half the trace norm). Write

$$R(N)=\sup_{0<e<1}\limsup_n n^{-1}\log_2 r_N(n,e).$$

Give the sender a second input $K$ and a side channel

$$F(X)=\sum_j \operatorname{Tr}(P_jX)\,\sigma_j,$$

where the nonzero projections $P_j$ resolve the identity orthogonally. The output states need not commute or be distinguishable. Merge exactly identical outputs by adding their projections. Let $V$ index the vertices of the convex hull of the remaining output states, and put

$$m=\min_{v\in V}\operatorname{rank}P_v.$$

**Claim.** With arbitrary correlations between the main and side inputs, and across all uses,

$$\boxed{R(N\otimes F)=[R(N)-\log_2 m]_+.}$$

In particular the rank of a sector preparing an *interior* output need not enter the answer. The mechanism is not distinguishability of all the side outputs. It is the dimension left for purification when the hardest exposed output is requested.

## Upper bound, including exact simulation

After regrouping tensor factors, any attainable output on $n$ uses is a convex sum of terms $N^{\otimes n}(\rho_w)\otimes\sigma_w$, indexed by sector strings $w$. Here $\sigma_w$ is the product of their output states and $\rho_w$ can be entangled across all main inputs. Decompose each nonvertex output as a convex sum of vertices and combine equal vertex strings by averaging the corresponding $\rho_w$. Thus only vertex strings are necessary.

Replace each main input conditionally by one of rank at most $r_N(n,e)$ giving error at most $e$. The total error is at most $e$ by convexity. For every vertex string, its sector has dimension at least $m^n$. Purify its replacement using that sector and a **common** auxiliary space of dimension $s=\lceil r_N(n,e)/m^n\rceil$. Superpose the purifications with coefficients equal to square roots of their probabilities. The resulting vector is normalized by orthogonality. Trace out just the common auxiliary space, leaving input rank at most $s$. The channel kills all off-diagonal sector blocks, giving precisely the mixture wanted. Thus

$$r_{N\otimes F}(n,e)\le \lceil r_N(n,e)/m^n\rceil.$$

At $e=0$ this is equality: target a worst exact main output tensored with $\sigma_v^{\otimes n}$ for a minimizing vertex. Each side marginal being extreme forces the simulated input to be supported on $P_v^{\otimes n}$. Its main marginal has rank at most its joint rank times $m^n$.

## Converse for approximate simulation

For a single distinct side output the previous rank argument applies at every error, without projecting. Otherwise choose a minimizing vertex $v$. A vertex of a finite polytope is exposed. Rescale a separating Hermitian functional to an effect $0\le H\le I$ so that $a=\operatorname{Tr}H\sigma_v$ exceeds every other distinct side expectation by at least $g>0$.

Target an arbitrary attainable main output times $\sigma_v^{\otimes n}$. Let the candidate joint input have rank $r$ and error at most $e$. In each coordinate the probability of finding its input outside $P_v$ is at most $e/g$, by testing the output effect $H$ there. No independence of the candidate input is needed. Project on at most $\delta n$ defects. At most $e/(g\delta)$ of the input mass is removed by Markov's inequality. For $e<g\delta$ the normalized projection has rank at most $r$ and trace distance at most $\sqrt{e/(g\delta)}$ from the input: project a purification and use the pure-state distance formula.

Writing $k=\dim K$ and $0<\delta<1/2$, the retained side dimension is at most

$$D_{n,\delta}=\sum_{i\le\delta n}\binom ni m^{n-i}(k-m)^i\le m^n\,2^{n[h_2(\delta)+\delta\log_2 k]}.$$

Tracing out the side gives a main input of rank at most $rD_{n,\delta}$ and output error at most $e+\sqrt{e/(g\delta)}$. Maximizing over main targets gives

$$r_N(n,e+\sqrt{e/(g\delta)})\le r_{N\otimes F}(n,e)D_{n,\delta}.$$

Take normalized logs and limsup in $n$ first, then $e\downarrow0$, then $\delta\downarrow0$. Combining with nonnegativity and the upper bound proves the claim. This uses neither capacity additivity nor a strong converse.

## The proposed replacement invariant obeys the same law

The live U04 draft ends by asking whether $R=I_{\rm cov}^{\infty}$. For a channel $M$ let $c(M)$ be the supremum, over attainable output states, of the positive part of the smallest coherent information on their input fibre. Then, for each $n$,

$$c((N\otimes F)^{\otimes n})=[c(N^{\otimes n})-n\log_2 m]_+.$$

To see this, realize $F$ isometrically on sector $j$ by routing its input into a distinct orthogonal environment summand and tensoring it with a fixed purification of $\sigma_j$ shared by receiver and environment. On a vertex word $w$ of dimension $d_w$ choose a minimizing main input for its conditional main output and independently use the maximally mixed sector input. Take a *classical mixture* of these joint inputs with the weights from the vertex decomposition above. This realizes the requested joint output. Environment entropy equals the entropy of the word distribution plus the average of the conditional entropies $S(E_w)+S(\sigma_w)+\log_2 d_w$, where $E_w$ denotes the main environment state. Receiver entropy is at most that same classical entropy plus the average of $S(B_w)+S(\sigma_w)$ by the entropy-of-mixing bound. Subtracting gives the upper bound, since $d_w\ge m^n$.

For the reverse direction fix a minimizing vertex word $v^n$ and an arbitrary target main output. Every exact joint preimage lies in that sector. Whatever correlations it uses, the environment entropy is at most $S(E)+n\log_2 m+nS(\sigma_v)$ by subadditivity, where $E$ is the main complementary output of its main marginal. The receiver has entropy $S(B)+nS(\sigma_v)$. Minimize over preimages and take the supremum over main targets. This proves the block identity without assuming attainment of the outer supremum.

After regularization, $I_{\rm cov}^{\infty}$ therefore transforms by the same positive-part subtraction as $R$. **If the proposed replacement equality holds for $N$, it holds after adjoining any such side channel.** Moreover if the side channel has even one rank-one exposed sector, both quantities are unchanged, so it cannot create or remove a counterexample. With $m>1$, clipping can hide an existing gap.

## A fixed-dimensional discontinuity

Let $F_t=t\Delta_k+(1-t)\mathcal D_k$ on $k\ge2$ dimensions, with complete dephasing $\Delta_k$ and replacement $\mathcal D_k(X)=\operatorname{Tr}(X)I/k$, $0\le t\le1$. For $t>0$ there are $k$ distinct rank-one vertex sectors. At $t=0$ they merge into one sector of rank $k$. Therefore

$$R(N\otimes F_t)=\begin{cases}R(N)&t>0,\\[R(N)-\log_2 k]_+&t=0.\end{cases}$$

The diamond distance to the endpoint is at most $2t$. Taking $N=\mathrm{id}_2$ and $k=2$ gives a one-bit jump among bistochastic channels on four dimensions. For all $t$ their weak and strong converse quantum capacities are one qubit: the first factor transmits perfectly and, conditioned on the classical output of the second factor, a reference and receiver share a mixture of pure states of Schmidt rank at most $2^n$. Local decoding cannot increase that ensemble bound. Squared overlap with an $L$-dimensional maximally entangled target is at most $2^n/L$.

## Where the jump occurs if the channel changes with block length

Use the same rate definition with $N^{\otimes n}\otimes F_{t_n}^{\otimes n}$ at block length $n$ (a sequence, not a single stationary channel). For fixed $k\ge2$:

* If $\sqrt n\,t_n\to0$, the rate is $[R(N)-\log_2 k]_+$.
* If $\liminf_n\sqrt n\,t_n>0$, the rate is $R(N)$, including the critical scale $t_n=c/\sqrt n$ for any fixed $c>0$.

For the first assertion, conditional on an input basis string, each side output letter has law $(1-t_n)u+t_n\delta_j$ with $u$ uniform. Its relative entropy to uniform (nats) is bounded by its chi-squared divergence $(k-1)t_n^2$. Pinsker and additivity bound the block distance to the constant channel by $t_n\sqrt{n(k-1)/2}$ uniformly even with an arbitrary main system, by convexity over the input basis strings. Comparing target and simulator costs at most twice that vanishing error. For each fixed tolerance compare the two channels at tolerances half and twice as large, then take the rate limits.

For the second assertion target the all-zero side input. Put $a_n=(1-t_n)/k+t_n$, and let $S$ count zero output symbols. Given any input basis string with $b$ nonzero positions, its conditional mean is $na_n-bt_n$ and its variance is at most $n/4$. Define $Z=(na_n-S)/(nt_n)$. Under the target its mean is zero. Under a candidate it is $\mathbb E[b/n]$, and under either distribution $\mathbb E Z^2\le 1+1/(4nt_n^2)\le C$ eventually. An error of at most $e$ gives total variation at most $e$ on these counts. Couple the counts with mismatch probability at most $e$ and use Cauchy–Schwarz on the mismatch event to get $\mathbb E[b/n]\le2\sqrt{Ce}$. The projection argument above now removes mass at most $2\sqrt{Ce}/\delta$, with $m=1$. Taking the same limits gives the full rate; the upper bound holds uniformly by the conditional-input construction with $m=1$.

This is a statement about vanishing-error rates, not perfect distinguishability at the critical scale or a fixed-error strong converse. It leaves open the universal fibre-minimized coherent-information formula in the live U04 draft.
