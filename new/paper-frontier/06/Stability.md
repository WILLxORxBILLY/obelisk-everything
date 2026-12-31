# N2 · Sharp stability for the permanent

**Written result for [Nguyen §11, question 4](https://arxiv.org/pdf/2612.40351v1#page=19).** For a row-stochastic $n$ by $n$ matrix use $F=\prod(1-a_{ij})^{1-a_{ij}}$. Fix $k\ge2$. At $k=2$ impose no cap. Otherwise impose $a_{ij}\le1/k$. Set $\rho_k=(k!)^{1/k}k^{-1}(k/(k-1))^{k-1}$ and
$$D=\log(\rho_k^n F/\mathrm{per}\,A)\le n\epsilon.$$
Let $\omega_k$ be the smallest common tolerance that guarantees at least $(1/k-\omega_k)n$ row- and column-disjoint $k$ by $k$ blocks within $\omega_k$ entrywise of $1/k$, uniformly in $n$. As $\epsilon\downarrow0$,
$$\omega_2\sim(3\epsilon/32)^{1/5},\qquad \omega_k\sim\sqrt{\epsilon/c_k}\quad (k\ge3),\qquad c_k=1+\log(1-1/k).$$
With separate tolerances, the number of missing blocks at entry threshold $t$ is $O_k(D/t^4)$ or $O_k(D/t)$ respectively for small $t$. The common tolerance matters. Tilting every block misses the sharp obstruction.

## Local estimates

Let $\sigma$ have Gibbs law proportional to the matching weights, $p_i$ its individual row marginals. Put $f(x)=(1-x)\log(1-x)$ and $\Phi_a(p)=\Lambda(p)+\sum p_j\log a_j$ in [Nguyen (1.3)](https://arxiv.org/pdf/2612.40351v1#page=2). Then
$$D=\sum_i(d_i+E_i),\quad d_i=\log\rho_k+\sum_j f(a_{ij})-\Phi_{a_i}(p_i).$$
$E_i$ is the expected KL divergence of the conditional row law given random reveal order and earlier assignments from $p_i$ restricted and renormalized to unused columns. This is exactly the loss in [Prop. 2.1](https://arxiv.org/pdf/2612.40351v1#page=6). All terms are nonnegative.

For a sufficiently small fixed threshold $\eta_k$, retain rows with $d_i+E_i\le\eta_k$. Each has a set $S_i$ of $k$ entries close to $1/k$ **in both laws**, as close as desired by choosing the threshold. At $k=2$ this follows from [Lemma 8.2](https://arxiv.org/pdf/2612.40351v1#page=15), with entry errors $O(d_i^{1/4})$. More precisely, write $x$ for either large entry of $a_i$, $u=1-x$, $b$ the rest normalized by $u$, $v=1-\sum b_j^2$. By [§4, (4.3), (4.6), (4.8)–(4.10) and Lemma 4.5](https://arxiv.org/pdf/2612.40351v1#page=9), retaining the binary KL loss,
$$2d_i\ge B(2x-1)+0.00018v+D_{\rm KL}(\mathrm{Ber}(p_{ij})\Vert\mathrm{Ber}(r_*)),$$
$$B(z)=(1+z)\log(1+z)+(1-z)\log(1-z)-\log(1+z^2),\quad
r_*=\frac{x^2}{x^2+u^2 M(b)}.$$
Here $j$ indexes $x$, and $\sum b_j^2\ge1/2$ by closeness. $B(z)=2z^4/3+O(z^6)$. The tail of $a_i$ is $O(d_i)$ since $\max b_j\ge1-v$. Also $1-O(v)\le M(b)\le1$ by the largest summand as on p. 15. Pinsker gives
$$p_{ij}=\tfrac12+2(x-\tfrac12)+O(\sqrt{d_i}).$$
In particular its row tail is $O(\sqrt{d_i})$.

For $k\ge3$ the proof of [Prop. 7.2, (7.1)–(7.2)](https://arxiv.org/pdf/2612.40351v1#page=14) works with $m=1/k$ as an upper bound throughout. Its final strict slope gap gives
$$d_i\ge0.024\sum_j a_{ij}(m-a_{ij}).$$
Indeed the two slopes there are greater than 0.674 and less than 0.6492 respectively. Below $m/2$ this controls total mass, above it total shortfall, each by $2d_i/(0.024m)$. Hence exactly $k$ large entries for small $d_i$, with entry errors $O_k(d_i)$. To see marginal closeness uniformly in dimension, take $q$ uniform on these $k$. Then $\Lambda(q)=\log(k!)/k$ and $\Phi_a(q)$ is within $O_k(d_i)$ of the row upper bound by smoothness on the large entries and $|f(x)|\le x$ elsewhere. Concavity of $\Lambda-H/2$ (p. 6) at the midpoint of $q,p_i$ gives a gain over the average of at least $\|q-p_i\|_1^2/16$ by Pinsker. The midpoint obeys the same upper bound, proving closeness.

## Why the sets must tile

There are $O_k(D)$ discarded rows. Each column belongs to at most $k$ retained sets, since its marginal sum is one and all listed marginals exceed $1/(k+1)$. Thus at most $O_k(D)$ columns have degree below $k$ by counting incidences.

**Overlap lemma.** Two retained sets which intersect coincide. Suppose $j\in S_i\cap S_r$ and $l\in S_i\setminus S_r$. Write $c=1/(k+1)$. With probability at least $c/6$, $r$ takes $j$ before row $i$ and $l$ is still unused at $i$. Indeed if $r$ takes $j$, its order relative to $i$ and the owner of $l$ gives probability at least $1/6$ for this pattern (at least $1/2$ if $i$ owns $l$). On that observable event the restricted predictor assigns $l$ probability at least $c$. Thus
$$\Pr(\sigma(r)=j,\sigma(i)=l)\ge c^2/6-\sqrt{E_i/2}.$$
Now consider orders where all owners of $S_r\setminus\{j\}$ come before $i$, and $r$ comes after $i$. On this joint assignment these are $k+1$ distinct rows, so the probability of this order is $1/(k(k+1))$. The history at $i$ can test that $r$ is later, $j$ is unused and all those other columns are gone, without knowing the future. On this event the predictor gives $j$ at least $c$. If $i$ takes it, $r$ must go outside $S_r$. Consequently
$$p_r(S_r^c)\ge\frac{c}{k(k+1)}(c^2/6-\sqrt{E_i/2})-\sqrt{E_i/2}.$$
This contradicts marginal closeness for small enough fixed $\eta_k$. The two uses of Pinsker average over histories by Cauchy–Schwarz. No independence of the two assignments was used.

Every distinct retained set therefore occurs $k$ times, except for sets touching deficient columns. This produces $n/k-O_k(D)$ blocks. Removing those with entry error above $t$ now proves the separate tolerance bounds by summation.

## Leading constant and extremizers

At $k=2$ a retained block failing tolerance $t$ costs at least $(32/3-o(1))t^4$ in summed $d_i$, uniformly as $t\to0$. It suffices to treat summed cost $\le12t^4$. Each of its two marginal tails is $O(t^2)$, so each inside marginal column sums to $1+O(t^2)$ by double stochasticity. The linear expansion above forces the other row's same-column error to be opposite up to $O(t^2)$. Each row therefore costs at least $(16/3-o(1))t^4$ by $B$. Add the $O(D)$ missing blocks. Taking $t$ just above $(3\epsilon/32)^{1/5}$ by any fixed relative factor proves the upper asymptotic.

For the converse, among $n/2$ flat blocks replace just over $tn$ by
$$\begin{pmatrix}1/2+h&1/2-h\\1/2-h&1/2+h\end{pmatrix},\qquad h>t.$$
Each costs exactly $B(2h)$. Cross-block zeros prevent alternative blocks. For $t$ below the asserted scale by any fixed relative factor, take $h/t$ sufficiently near one and $n$ sufficiently large. This defeats tolerance $t$ within budget.
