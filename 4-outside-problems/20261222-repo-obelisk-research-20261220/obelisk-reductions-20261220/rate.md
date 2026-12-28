# The reversible memory cost of the last letter

## Statement

Fix a finite nonempty alphabet $X$ and density matrices $\rho_x$ on $\mathbb C^d$. A machine for horizon $T$ consists of one initial density matrix $\omega$ on $\mathbb C^D$, one unitary $U_x$ on that space per letter, and one fixed output channel $\Phi$ to $\mathbb C^d$. All can depend on $T$. Only the unitaries run before the chosen stopping time. There are no intermediate discards, measurements or injections of fresh randomness. Write $U_w=U_{x_t}\cdots U_{x_1}$ for $w=x_1\cdots x_t$ and $\Delta(A,B)=\|A-B\|_1/2$. The error is

$$
e_T=\sup_{1\le t\le T,\ w\in X^t}
\Delta\bigl(\Phi(U_w\omega U_w^\dagger),\rho_{x_t}\bigr).
$$

The cost counts the whole memory, including the clock. We impose no bound on the descriptions of the unitaries or the channel. All logarithms are base two except $\ln$.

**Theorem.** Every sequence with $e_T\to0$ has $\liminf_T T^{-1}\log D_T\ge C$, and a sequence with pure initial states attains $\lim_T T^{-1}\log D_T=C$, where

$$
C=\max_{p\in\mathcal P(X)}\chi(p,\rho),\qquad
\chi(p,\rho)=S\left(\sum_xp_x\rho_x\right)-\sum_xp_xS(\rho_x).
$$

For fixed $\varepsilon>0$, the minimum dimension $D_T(\varepsilon)$ with $e_T\le\varepsilon$ satisfies

$$
\lim_{T\to\infty}\frac{\log D_T(\varepsilon)}T
=R(\varepsilon)
=\min_{\tau:\ \forall x,\ \Delta(\tau_x,\rho_x)\le\varepsilon}
\max_p\chi(p,\tau).
$$

Both conclusions extend to arbitrary alphabets in fixed output dimension as specified below. With **exact** pure targets $\rho_x=|v_x\rangle\langle v_x|$, the minimum dimension is $r^T$ where $r=\dim\operatorname{span}\{v_x\}$. Vanishing error allows a different rate from exact simulation. The theorem does not prescribe a speed of convergence for $e_T\to0$.

## Entropy lower bound

Draw each letter independently with law $p$. Let $A_t$ be the average memory state after $t$ steps, $A_0=\omega$. Put $B_{t,x}=U_xA_{t-1}U_x^\dagger$ and $\tau_{t,x}=\Phi(B_{t,x})$. The latter averages over prefixes followed by $x$, hence lies within $e_T$ of $\rho_x$ even if $p_x=0$. Unitary invariance and data processing of Holevo information give

$$
S(A_t)-S(A_{t-1})
=\chi(p,B_t)\ge\chi(p,\tau_t).
$$

Summing and using $0\le S(\omega)$ and $S(A_T)\le\log D_T$ gives the converse by uniform continuity in finite dimension. Explicitly, for $e_T\le1/2$ the entropy continuity bound applied to each letter and to the mean gives

$$
\log D_T\ge S(\omega)+T\left[C-2h_2(e_T)-2e_T\log d\right],
$$

where $h_2$ is binary entropy. Dimension one is trivial. A related binary bound is [Nayak, Theorem 2.3](https://arxiv.org/pdf/quant-ph/9904093#page=2) on serial encodings. Knowing a suffix lets a decoder undo it before reading the preceding letter. The calculation here works directly with the output states.

## Capacity center

Choose a maximizing law $p^*$ and put $\sigma=\sum_x p_x^*\rho_x$. The [Schumacher–Westmoreland maximal distance condition, Eq. (17)](https://arxiv.org/pdf/quant-ph/9912122#page=8) gives

$$
D_{\rm rel}(\rho_x\Vert\sigma)\le C\qquad(x\in X).
$$

In particular $\sigma$ covers every output support. To see the condition directly, mix the maximizing ensemble with weight $u$ on $x$ and write $\sigma_u=(1-u)\sigma+u\rho_x$. Expanding the new Holevo information as an average of relative entropies yields

$$
C\ge (1-u)C+(1-u)D_{\rm rel}(\sigma\Vert\sigma_u)
+u D_{\rm rel}(\rho_x\Vert\sigma_u).
$$

Drop the nonnegative middle term and take $u\downarrow0$ using lower semicontinuity. Work on the support of $\sigma$, of dimension $m\le d$. Use spectral decompositions with strictly positive eigenvalues

$$
\rho_x=\sum_a\lambda_{xa}|v_{xa}\rangle\langle v_{xa}|,\qquad
\sigma=\sum_{k=1}^m s_k|k\rangle\langle k|.
$$

## One block

Start with a register of dimension $M$ and append up to $b$ output factors of dimension $m$. These factors are included in the clock spaces counted below. For each $x$, sort the multiset of events $j/\lambda_{xa}$ for positive integers $j$ and all its eigenindices $a$, breaking ties deterministically. Let $a_x(i)$ be the label of event $i$ and $n_{xa}(i)$ the count of label $a$ through event $i$. Set $n_{xa}(0)=0$. At time $z$ the event count is $\sum_a\lfloor z\lambda_{xa}\rfloor$, so event $i$ occurs between $i$ and $i+d$. Counting strictly earlier events for the lower bound handles ties. Thus

$$
i\lambda_{xa}-1\le n_{xa}(i)\le (i+d)\lambda_{xa}.
$$

For letter $x$ use the isometry on the rank register

$$
|i\rangle\longmapsto
|n_{xa}(i)\rangle\otimes|v_{xa}\rangle,\qquad a=a_x(i),
$$

leaving previous factors untouched. Equal labels have distinct ranks and distinct labels have orthogonal vectors. Every rank stays at most $M$.

For the moment take the starting register maximally mixed. For a fixed input block prefix $x_1\ldots x_l$, each eigenindex path $a=(a_1,\ldots,a_l)$ occurs with exactly the ranks $1,\ldots,N_a$, each of mass $1/M$. Indeed $N_\varnothing=M$ and $N_{a_1\ldots a_j}=n_{x_j a_j}(N_{a_1\ldots a_{j-1}})$. Induction gives

$$
\left|N_a-MP(a)\right|\le ld,\qquad
P(a)=\prod_{j=1}^l\lambda_{x_j a_j}.
$$

The path law is within $ld\,d^l/(2M)$ in total variation of $P$. Under $P$ the last factor averages to $\rho_{x_l}$. The last factor of the actual mixture is therefore within $bd\,d^b/(2M)$ in trace distance at every stop in the block.

## The common subspace

Fix $\delta>0$ and $F=2^{b(C+\delta)}$. In the raw completed space of dimension $Mm^b$, take the span $G_M$ of the basis vectors $|r\rangle|w_1\ldots w_b\rangle$ in the $\sigma$ basis satisfying

$$
1\le r\le M,\qquad r\le MF\prod_{j=1}^b s_{w_j}.
$$

This one subspace works for every input block. Summing the rank thresholds over $w$ gives $\dim G_M\le MF$. Its orthogonal complement will remain in memory.

To estimate the complementary mass, first sample $a$ under the product law $P$, then independently sample $w_j$ conditional on $a_j$ with probabilities $|\langle w_j|v_{x_j a_j}\rangle|^2$. This is only a calculation of squared projections. No measurement runs in the machine. The independent variables

$$
Z_j=\log\lambda_{x_j a_j}-\log s_{w_j}
$$

have means $\operatorname{Tr}\rho_{x_j}(\log\rho_{x_j}-\log\sigma)\le C$. Let $L\ge1$ bound the range width of all possible $Z_j$, finite for this family. Hoeffding bounds the probability of $\sum_j Z_j>b(C+\delta)$ by $\exp(-2b\delta^2/L^2)$. Under the actual path law this probability increases by at most $bd\,d^b/(2M)$.

On the remaining pairs $(a,w)$ the rank threshold is at least $MP(a)$. Of the $N_a$ consecutive ranks, at most $bd+1$ can exceed it, allowing for rounding. For each $a$ the conditional weights of the $w$ sum to one and do not depend on the rank. Summing over at most $d^b$ paths gives a uniform bound on the mass outside $G_M$,

$$
q(M)=\exp(-2b\delta^2/L^2)+(2bd+1)d^b/M.
$$

The argument uses overlaps of the two eigenbases and does not require the states to commute.

## Reversible transitions

Take $B=\lceil T/b\rceil$, $M_0=(2d)^b$, $M_{j+1}=\lceil FM_j\rceil$ for $0\le j<B-1$. For each block $j=0,\ldots,B-1$ choose independently a uniform unitary from a finite unitary 1-design on $M_j$ dimensions, for example the cyclic shifts times the diagonal Fourier phases. Averaging conjugation sends any matrix $A$ to $(\operatorname{Tr}A)I/M_j$. We first analyze the ensemble, then implement a short fixed list of choices.

At time zero start in a fixed basis state of the first register. At each positive time $t=jb+l$ with $1\le l\le b$, the active space is the rank register of dimension $M_j$ times $l$ output factors. The same clock layer also has a separate copy of each earlier block's whole complementary space $G_{M_i}^{\perp}$ for $i<j$. Call these the failure spaces.

* The first transition applies the first design unitary and the first letter isometry. Within a block use only the letter isometry.
* At $l=b$ the raw block still exists intact. **Only if another letter arrives**, map the good subspace isometrically into the next register, padding unused coordinates with zero amplitude. Apply that block's design unitary and the incoming letter isometry there. Send the complementary subspace isometrically to its own new failure space in the next clock layer.
* Each older failure space is copied forward by the identity identification between layers. Its contents never rejoin the active space. All these maps act on orthogonal summands with orthogonal images, retaining even the coherences between the summands.

For each $x$ the maps from clock layers $0,\ldots,T-1$ to their successors form a single isometry on their direct sum. Extend it to a unitary $U_x$ on the full sum of layers $0,\ldots,T$ by matching orthonormal bases of the unused domain and range. The clock is internal. The single final channel reads the clock and summand, returns the last factor on the active space, and returns a fixed state on failure spaces or time zero. In particular a stop on a block boundary uses the raw last factor before any split.

Condition on all preceding design choices. If the incoming active part has mass $\alpha$, averaging the fresh design puts $\alpha I/M_j$ on the new register. The diagonal active part evolves independently of cross terms because no failure space feeds it. Thus the expected new failure mass per completed split is at most $q(M_0)$, and the expected accumulated failure mass at any stop is at most $(B-1)q(M_0)$. By convexity, the **ensemble mean output** for each word has error at most

$$
(B-1)q(M_0)+bd\,d^b/(2M_0).
$$

## Fixing the choices

Let $N=\sum_{t=1}^T |X|^t$. Sample $K$ independent full lists of design choices. For each of the $N$ words, the real and imaginary parts of each output entry lie in $[-1,1]$. The probability that any empirical mean part differs from its expectation by more than $\eta$ is at most $4Nd^2\exp(-K\eta^2/2)$. Choose

$$
\eta=1/T,\qquad K=\left\lceil 2T^2\ln(8Nd^2)\right\rceil .
$$

Some fixed list of $K$ machines works simultaneously for every stop and word. The output trace distance from the ensemble mean is then at most $d^{3/2}\eta/\sqrt2$ by the Frobenius norm bound. Take the orthogonal direct sum of these machines, with block diagonal letter unitaries, a pure equal superposition of their initial basis states, and a final channel that first dephases the summand label. This implements exactly the empirical mean, with no outside seed.

Each clock layer has dimension at most $B M_{B-1}d^b$ including all failures. Since $F\ge1$, the recurrence gives $M_j\le F^j(M_0+j)$. Consequently

$$
\begin{aligned}
D_T&\le K(T+1)B M_{B-1} d^b,\\
\log D_T&\le T(C+\delta)+\log(M_0+B)+b\log d+\log(K(T+1)B),\\
e_T&\le (B-1)q(M_0)+bd\,2^{-b}/2+d^{3/2}/(\sqrt2 T).
\end{aligned}
$$

Here $(B-1)b<T$ and $K$ is polynomial in $T$ for fixed $X,d$. With $b=\lceil\sqrt T\rceil$ and $\delta=b^{-1/4}$, the failure bound is exponentially small in $\sqrt b$ up to polynomial factors, and the excess cost is $o(T)$. This proves achievability.

## Fixed positive error

Let $\mathcal B_\varepsilon$ be the product of the closed trace-distance balls around the targets within the density matrices. For any feasible machine, the entropy lower bound gives

$$
\frac{\log D_T}T\ge\max_p\min_{\tau\in\mathcal B_\varepsilon}\chi(p,\tau)
=\min_{\tau\in\mathcal B_\varepsilon}\max_p\chi(p,\tau).
$$

The minimax equality follows from compact convex domains and continuity. Holevo information is concave in $p$ by entropy concavity and convex in $\tau$ by joint convexity of relative entropy applied to $\sum_xp_xD_{\rm rel}(\tau_x\Vert\sum_y p_y\tau_y)$.

For a minimizer $\tau^*$ use targets $(1-u)\tau_x^*+u\rho_x$ with $0<u<1$. Their distance from $\rho_x$ is at most $(1-u)\varepsilon$, leaving $u\varepsilon$ for the vanishing-error construction. For each fixed $u$ this meets the required tolerance for all sufficiently large $T$. Taking $u\downarrow0$ and using continuity proves the claimed limit.

## Exact pure outputs

Let $S_t$ be the span of all reachable supports at length $t$, so $S_t=\sum_x U_x S_{t-1}$. A Stinespring isometry $V$ for the decoder takes $U_x S_{t-1}$ into $v_x\otimes E$ for its environment $E$. Indeed, a state with pure output has zero weight on the orthogonal output complement and positivity forces its whole support into the stated subspace. Take $r$ letters with independent target vectors. Their tensor subspaces form a direct sum, as seen by applying the dual functionals of those vectors. Thus $\dim S_t\ge r\dim S_{t-1}$ and $D\ge r^T$.

Conversely, initialize $T$ registers of dimension $r$ in one blank vector. Rotate the last register to the front and apply a letter-dependent unitary taking the blank to the target vector in its span. The arriving register is blank for each of the first $T$ steps. Decode the front register by the fixed embedding of the span. This achieves equality, including $r=1$.

## Arbitrary alphabets

For any nonempty $X$ in fixed dimension take the supremum of $C$ over finite subfamilies. The converse follows by restriction. For every $\gamma>0$ choose a finite trace-distance $\gamma$-net from the family, using total boundedness. Assign each letter its representative's unitary. This increases error by at most $\gamma$ and the net capacity is bounded by the stated supremum. For $\gamma=1/n$ choose increasing horizon thresholds beyond which each finite construction has error at most $1/n$ and rate at most its capacity plus $1/n$. Use the largest eligible $n$ at each horizon. This diagonal argument needs no uniform spectral gap.

For fixed $\varepsilon>0$ the same rate formula holds with the maximum over $p$ replaced by the supremum over finitely supported laws. Indeed, let $R_*$ be the supremum of the finite-subfamily optima. In the compact product of all allowed balls, impose one closed constraint per finite subset that its replacement capacity be at most $R_*$. Any finitely many constraints hold simultaneously by optimizing on their union. Compactness gives a simultaneous family, proving the minimum equals $R_*$. Apply the positive-slack argument to this family and use the net construction. Convexity bounds the capacity after mixing by $(1-u)R_*+u\log d$. The exact pure-output proof already applies to arbitrary alphabets.
