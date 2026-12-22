# Two distinct cancellation thresholds and an exact crossover

Keep [the signed and unsigned return conventions](Threshold.md), with odd $r\to\infty$ and any positive even $q=q(r)$. Under a uniformly drawn ordered word conditional on endpoint return, let $\xi$ be its sign, including the supplied signing.

**Theorem.** Uniformly in signings and even lengths, in absolute error,
$$
 \boxed{\mathbb E[\xi\mid\mathrm{return}]=S_q/U_q
       =\exp[-q^2r/(6M)]+o(1).}
$$
Thus the negative fraction is $(1-\exp[-q^2r/(6M)])/2+o(1)$. In particular, the conditional sign vanishes iff $q/\sqrt{M/r}\to\infty$. The [per-letter factor](Threshold.md) vanishes iff $q/(M/r)\to\infty$. These are different assertions. The display does **not** estimate the logarithm of a very small conditional sign.

The proof uses the following three descriptions of the conditional sign. It is the positive-minus-negative fraction of returning words, the ratio $\tau H^q/\mathbb E Z^q$ from the preceding proof, and the $q$th power of the ratio of the corresponding normalized Schatten and classical moment norms. The argument works along arbitrary subsequences, including signing choices depending on dimension.

## 1. Paired letters at the first transition

Write $q=2m$, $N=Mr$. The anticommutation graph on edge letters is regular with fraction
$$
 \delta=2(r-1)(r-2)/N\sim 2r/M .
$$
Indeed either crossed incidence selects $r^2$ labels. Both select the $2r-1$ edges through either endpoint and $r-1$ opposite edges of squares. Exactly one incidence is the anticommutation condition.

Assume $q=O(\sqrt{M/r})$. Then $U_{2m}\sim (2m-1)!!/N^m$ and conditional on return the word consists of distinct doubletons with probability tending to one. Here is a coefficient proof. With $Z$ as before, put $W=\sqrt N Z=X^t F Y$, $F=A/\sqrt N$. Replacing independent Rademachers by independent standard Gaussians only increases the even moments, term by term in the expansion since $F$ has nonnegative entries. For $G=FF^t$, $\operatorname{Tr}G=1$, $\|G\|=r/M$, and $\operatorname{Tr} G^2\le 3/M$ by the codegree-two count. The Gaussian generating function in variable $z=t^2/2$ is
$$
 \mathbb E e^{t g^t F h}=\det(I-2zG)^{-1/2}
 =e^z D(z),\quad D(z)=\exp\!\left[\sum_{l\ge2}
          2^{l-1} z^l\operatorname{Tr}G^l/l\right].
$$
All coefficients are nonnegative. Dividing its coefficient at $m$ by $1/m!$ gives at most $D(m)$ since $(m)_l\le m^l$. The logarithm of $D(m)$ is $O(m^2/M)=o(1)$ by the geometric series since $2mr/M=o(1)$. The distinct-doubleton lower count is $(2m-1)!!(N)_m$ out of $N^{2m}$ words. Its ratio to the Gaussian baseline tends to one.

Conditional on that pattern the labels are distinct and uniformly sampled and their positions uniformly shuffled. Replacing the labels by iid draws costs $O(m^2/N)=o(1)$ in total variation. Form their anticommutation graph. Put $\lambda=\binom m2\delta$. When $q/\sqrt{M/r}\to a<\infty$, $\lambda\to a^2/4$. With probability $1-o(1)$ this graph is a matching, since the expected number of adjacent pairs of edges is $O(m^3\delta^2)=o(1)$. Its number of edges converges to Poisson with mean $a^2/4$. For a direct proof, count ordered distinct $k$-tuples of graph edges, with fixed $k$. The disjoint part has expectation $(m)_{2k}\delta^k/2^k$. A pattern with $v$ vertices and $c$ nontrivial components has expectation $O_k(m^v\delta^{v-c})$ by revealing a spanning forest using regularity. If any edges meet then $v>2c$, so this tends to zero. For bounded $m$ use the first moment directly. These factorial moments give the claimed limit, or use alternating finite inclusion-exclusion bounds on the probability of zero after independently retaining each graph edge with probability $2/3$.

Each isolated anticommuting pair of doubletons has six equiprobable relative orders. Two alternate, producing a minus sign, and four give plus. Relative orders on disjoint groups are independent, as seen by assigning independent continuous times to the occurrences. All other letters commute across the groups. Supplied edge signs square away. Conditional on a matching with $k$ edges the mean is $(1/3)^k$. The limiting average is $\exp[-(2/3)a^2/4]=\exp[-a^2/6]$.

## 2. A positive density of doubletons under the actual return condition

We need a different argument when $q/\sqrt{M/r}\to\infty$. First suppose $q\le C M/r$ for any fixed finite $C$. Longer subsequences with $qr/M\to\infty$ are already covered by [the per-letter theorem](Threshold.md). In this range triple and higher multiplicities and non-paired cycles need not have negligible total probability.

Let $X_2$ count edge labels appearing exactly twice in a uniform returning word. We prove $2X_2/q\ge\kappa_C$ with probability tending to one for some $\kappa_C>0$. Use the classical variable $Z$ from [Threshold.md](Threshold.md) and give the sign lists density $Z^q/U_q$. Call this probability $\nu$. Define $Y=q/(N Z^2)$ on its support. For each fixed integer $k\ge1$, eventually $q>2k$ and
$$
 \mathbb E_\nu Y^k=(q/N)^k U_{q-2k}/U_q,\qquad
 \mathbb E[(X_2)_k\mid\mathrm{return}]
  =\frac{(N)_k(q)_{2k}}{2^kN^{2k}}\frac{U_{q-2k}}{U_q}(1+o(1)).
$$
The latter equality plants $k$ labeled pairs in disjoint positions. The remaining shorter return has uniform one-letter marginals by cube edge transitivity, so it avoids those labels with probability at least $1-kq/N$. This is a relative estimate, independent of how rare a return is.

For every even $q\le CM/r$ the distinct-doubleton count gives $U_q^{2/q}\ge c q/N$ with fixed $c>0$ eventually, using $(N)_m\ge(N/2)^m$. Moment monotonicity then gives $\mathbb E_\nu Y^k\le c^{-k}$. Thus $2X_2/q$ and $Y$ have matching ordinary moments to $o(1)$ at each fixed degree. Moreover $\mathbb E_\nu Y^{-k}=(N/q)^k U_{q+2k}/U_q\le C_1^k$ eventually for each fixed $k$, with $C_1$ depending only on $C$. Indeed interpolate between degrees $q$ and $2q$ by Hölder, bounding $U_{2q}^{1/q}\le C_2 q/N$ by the determinant estimate and using the lower bound on $U_q$. Explicitly $U_{q+2k}/U_q\le (U_{2q}/U_q)^{2k/q}$, so $C_1=C_2^2/c$ suffices.

Take any subsequential joint weak limit of the two variables (their coupling can be independent). Such limits exist along further subsequences by tightness. The positive moment bounds at every fixed order imply uniform integrability of each fixed power. Thus both limiting variables have the same moments and are bounded, by Markov applied to arbitrarily high powers. They have identical laws by polynomial approximation on a compact interval. The inverse moment bounds imply the second variable in the limit is at least $1/C_1$ almost surely, by truncation and Markov. The first is therefore also at least $1/C_1$. Taking $\kappa_C=1/(2C_1)$ proves the claim.

## 3. Find an exact sign-reversing swap in a short initial segment

Select $n$ with $\sqrt{M/r}\ll n\ll\min(q,M/r)$, for example the geometric mean of the two endpoints rounded to an integer. Conditional on the multiplicities, the positions are a uniform shuffle. With high probability $\Omega_C(n)$ of the doubletons occur exactly once in this segment. Indeed the count of positions from doubletons is hypergeometric with mean at least $\kappa_C n$ and variance at most $n$. The expected number of doubletons entirely in the segment is $O(n^2/q)=o(n)$.

For clarity about independence, first reveal every non-doubleton label and its multiplicity and the unlabeled partition of doubleton positions. The parity event depends only on non-doubleton labels. Hence the remaining labels of the doubletons form a uniform injection into the unused pool. Reveal also the labels of the doubletons occurring twice or zero times in the segment. There are $l=\Omega_C(n)$ positions still to label inside it. Their labels are sampled without replacement from a set of size $N-O(q)=(1-o(1))N$. The other positions are fixed, possibly repeated.

The anticommutation graph on the full label set has degree $N\delta$. Removing $O(q)=o(N)$ vertices loses $o(N^2\delta)$ ordered edges by regularity. The expected number of anticommuting pairs among the $l$ sampled labels is therefore $(1+o(1))\binom l2\delta\to\infty$. Its variance is $o(l^4\delta^2)$: identical pairs contribute $O(l^2\delta)$, overlapping pairs contribute $O(l^3\delta^2)$, and the probability for two disjoint pairs is at most $(1+o(1))\delta^2$ by counting two ordered graph edges. These bounds are uniform in the revealed data.

The expected number of these pairs having any third neighbor in the segment is $O(n^3\delta^2)=o(l^2\delta)$. For three random positions use the degree bound twice. For a fixed third label reveal the random endpoint adjacent to that fixed label first, then its random partner. Multiplicities of the fixed labels are harmless because the count is over positions. Thus with high probability some anticommuting pair has no third neighbor **in the segment**.

Now forget the auxiliary conditioning. Given the segment multiset and the ordered suffix, choose an isolated anticommuting pair deterministically by its two labels. The two labels must occur exactly once each in the segment since a duplicate would be another neighbor. Exchange their locations. They commute with all intervening factors and anticommute with one another. Their swap negates the entire operator product, preserves the return and all supplied edge signs, and is a fixed-point-free involution. There is no need to commute past anything in the suffix. The conditional sign on these multisets is exactly zero. The other multisets have probability tending to zero.

This finishes the intermediate regime. For arbitrary sequences extract subsequences on which $q/\sqrt{M/r}$ has an extended limit, and if infinite do the same with $qr/M$. The cases above exhaust them. All bounds are independent of the supplied signing.

**Proof status.** This is a written asymptotic proof. [Probe.lean](Probe.lean) checks the ring identity for the swap, the involutive sum, six-order arithmetic and other finite implications. The Gaussian comparison, occupancy limit, counting and sampling are not mechanized. The exact enumeration and finite-dimensional trace checks are independent diagnostics.

## 4. A finite error envelope for the first transition

The viewer also evaluates a finite analytic bound. For $q=2m$, $2mr/M<1$, let
$$
 d=\frac{3m^2/M}{1-2mr/M},\quad v=\binom m2/N,
 \qquad \lambda=\binom m2\delta .
$$
Then
$$
 \left|S_q/U_q-e^{-2\lambda/3}\right|
 \le 2(d+v)+2v + 2m\binom{m-1}{2}\delta^2 +4m\delta\lambda .
$$
Indeed $D(m)\le e^d$ by the series in §1 and the distinct-doubleton probability is at least $(1-v)e^{-d}$, so the first two errors cover pattern exclusion and iid replacement. Next pay twice the expected number of intersecting conflict edges to use $(1/3)^W$ with $W$ the count of conflicts. For $f(s)=\mathbb E s^W$ on $[1/3,1]$,
$$
 |f'(s)-\lambda f(s)|\le4m\delta\lambda.
$$
For each candidate edge $e$ remove it and every edge incident to it from the count, leaving $W_e$ independent of its indicator $I_e$. In $\mathbb E I_e s^{W-1}$ the replacement by $W_e$ costs at most $2m\delta^2$ by pairwise independence of distinct indicators. In $\delta f(s)$ the same replacement costs at most $2m\delta^2$ by a union bound. Summing and integrating backward from 1 proves the estimate, because the integrating kernel $e^{-\lambda(t-s)}$ is at most one. For $m=1$ the binomial count is zero. For $q=0$ use the empty word. The chart clips this bound to $[0,1]$ and uses rounded display coordinates. It is an analytic bound, not statistical confidence.
