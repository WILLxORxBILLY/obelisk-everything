# Linked conditional positivity has two different detection scales

Use the cube, letters and normalizations of [the powered calculation](Proof.md). A star means all edges incident to **either** kind of vertex. The width of a set is the least number of stars covering it. A table assigns an unnormalized physical matrix to each choice of the displayed signs. We require exact agreement under summing out signs. Full conditional tests mean arbitrary positive physical effects **within a displayed event**. A different test takes the unconditional Gram of signed letters on a union of stars, allowing only degree-one linear combinations and the identity. A test depending on a sign outside the displayed event increases the set of signs being used.

**Theorem.** For all sufficiently large odd r there are linked tables with formal second moment $J_*\to1$ that pass every full conditional test up to width $\Omega(r^{1/4})$. They fail such a test by width $O(r^{1/4})$. Their unconditional linear Gram matrices pass through width $\Omega(\sqrt r)$ and fail by width $O(\sqrt r)$. These orders describe this construction. They do not identify the maximum width of all possible imitations. The table fails powered stationarity already on a word of length three.

## Construction

Take $\mu=1/\sqrt r$, $d=\lceil 8\log_2 r\rceil$, $t=2\mu r/(r-d)$. Choose a uniform d-subset D of the directions, a fair bit $\beta$ and a fair sign $\epsilon$ independently. Discard directions in D. The two endpoints of a surviving edge have the same projection on D. Activate labels whose bit parity is $\beta$. Distinct active labels differ in at least two positions. This rules out both cross incidences and makes their physical letters commute.

For a displayed edge set S let E range over its nonempty surviving active label classes. Form
$$
 F_E=I+t\sum_{\substack{\varnothing\ne F\subseteq E\\
              \text{all edges in F have a common vertex}}}
                 \prod_{e\in F}(\epsilon s_e P_e),
 \qquad
 R_S^*(s)=\frac{\mathbb E_{D,\beta,\epsilon}\prod_E F_E}{2^{|S|}2^M}.
$$
Count each singleton once. Each product inside the sum is commuting. The individual sums need not be made out of mutually commuting summands. Across labels the factors commute. Every nonempty selected edge set is a disjoint union of stars, hence a forest. For a scalar Pauli product the site degree parities must vanish by its X component, then the center degree parities must vanish by invertibility of A in the Z component. A nonempty forest has a leaf, so only the empty term contributes to trace. Signs are uniform. Summing out a sign deletes exactly the terms using it. This gives simultaneous overlap identities on every intersection, even beyond the range of positivity.

## Full physical tests

Suppose S is covered by k vertices. In each E sum the polynomials
$\prod_{e\ni v}(I+\epsilon s_e P_e)-I$ at vertices of degree at least two in E. Each is bounded below by $-I$. Subtract the repeated singletons on edges joining two such vertices, and add isolated edges. Each correction costs at most I. At most $2\binom{k}{2}$ outside vertices have degree at least two since any two distinct vertices have at most two common neighbors. Their incident edge count is at most $4\binom{k}{2}$ by $j\le 2\binom j2$ for $j\ge2$. There are at most $k^2$ edges internal to the cover. High-degree cover vertices and isolated edges together cost at most k, since each isolated edge uses a distinct unused cover vertex. Thus
$$
 F_E\succeq(1-4tk^2)I .
$$
Commuting positive factors have positive product. This proves full positivity through $k_0=\lfloor(4t)^{-1/2}\rfloor$, including arbitrary lists of physical test operators on each event. A joint test on multiple events holds whenever their union is within the width bound.

Any two distinct letters sharing a vertex have signed moment
$$
 q=\frac t2\frac{(r-d)(r-d-1)}{r(r-1)}=\mu\frac{r-d-1}{r-1}.
$$
Now fix an odd vertex o. Select k neighboring sites $o+e_i$ and the two edges to $o+e_i+e_j$ from the corresponding sites for each $i<j$. Set opposite signs at each such outer center. Test against the all-positive Y eigenstate. Only sets with even degree at every center survive, since the center parity vector must be killed by A. Thus whole pairs must be selected. An intact pair requires both directions outside D and hence the projection of o. All intact pairs lie in a single class. Two different intact pairs cannot together form a star. Within one pair $P_{ij}P_{i'j}=Y_iY_{i'}$ in site-center notation. The test divided by the maximally mixed baseline is exactly
$$
 1-q\binom{k}{2}.
$$
It turns negative first at $k_1=\min\{k:q\binom k2>1\}=(\sqrt2+o(1))r^{1/4}$. This proves failure of a global positive extension agreeing with these larger specified records. The test does not rule out a different completion from narrow records alone. The next calculation rules out even a completion from pair data.

## Energy and the linear test

A disjoint pair in one class contributes zero. For independent uniform edges, both directions survive with probability $(1-d/r)^2$. Conditional on survival the projections are independent uniform labels, distinct and active with probability $1/4-2^{-d-1}$. These contribute $t^2$ each. Counting equal edges and the $2(r-1)$ distinct neighbors per edge gives
$$
 J_*/r=1/N+2(r-1)q/N+\mu^2(1-2^{1-d}).
$$
This is the average of the formal Gram entries. It need not be the squared norm of a vector.

Before averaging the hidden variables, each active class has mean $t\epsilon\mathbf1$ and one-letter Gram $(1-2t)I+t C^tC$ for unsigned vertex-edge incidence C. Between classes the entries factor as products of means. Discarded and inactive letters have zero mean and identity Gram. For real coefficients v on a class put $X=\|Cv\|^2$, $Y=\|v\|^2$. Sum Cv on the cover to get a, and sum v on internal edges to get b. Then $\sum v=a-b$, $a^2\le kX$, $b^2\le k^2Y$. For $t\le1/4$, $kt\le1/2$, [Scale.compression](Scale.lean) gives
$$
 t^2(a-b)^2\le tX+(1-2t)Y .
$$
Hence the covariance of each class is positive semidefinite. Adding back the means proves the linear test with identity, also for complex coefficients by separating real and imaginary parts.

For the converse take L to be the mean of k full rows at neighboring sites of o. Two such sites share two centers. Any disjoint pair from different rows needs both differing coordinates in D to have distinct active labels. Its contribution is at most $(t^2/2)(d/r)^2$. Thus the formal pairing satisfies
$$
 (L,L)\le \frac1{kr}+\frac qk+\frac{2q}{r^2}+\frac{t^2}2(d/r)^2.
$$
At $k=\lceil 2\sqrt r\rceil$ this is strictly below $J_*/r$ for large r. Average $(L,L')$ over cube translates and direction permutations of the entire configuration. By transitivity and invariance this average is $J_*/r$, and every copy has the same self-pairing. Some difference $L-L'$ has negative square on at most 2k stars. Its entries are already fixed by the two-sign records. [stress.py](stress.py) uses the first k making the displayed upper estimate smaller than $\mu^2(1-2^{1-d})$.

## A shorter powered obstruction

Every coefficient of a distinct-letter set containing a conflict vanishes in the construction. Choose
$a=(\varnothing,\{1\})$, $b=(\varnothing,\{2\})$, $c=(\{1,3\},\{1,2,3\})$.
Only a and c conflict. Here $p_{ab}=q$, $0\le p_{cb}\le(t^2/2)(d/r)^2$. Every summand in $L_{abc}$ vanishes because its four distinct letters include a and c. Thus the deficit in [the exact stationarity identity](Proof.md) is $(1+o(1))/\sqrt r$. Even an extension allowed to change unspecified higher moments fails if it must preserve these four-letter data. Length-one commutator tests vanish since conflicting pairs have zero coefficient. Length-two tests vanish by orientation symmetry. Length three is the first failure among unconditional signed-word commutators for this table.

## Compatibility with the earlier random panel experiment

For $n\le c r\log r$, $0<c<1/e$, draw independent uniform edge names. Except with probability at most $n(n-1)r/M$ they form an induced matching. With probability tending to one, **every** projection D has at most $L=\lceil\log^2 r\rceil$ panel edges per site label, by the bound
$\binom rd2^d\binom nL2^{-dL}=o(1)$.
On such panels all conditional matrices stay positive even with k arbitrary stars adjoined if $4t(k+L)^2\le1$, using a separate cover per class.

On the matching the conditional matrices are diagonal in the joint letter measurement with equal eigenspace dimensions. Fix $\epsilon$. For fixed D the probability of any projection collision is at most $\binom n2 2^{-d}$. Off collisions the signed outcomes are conditionally independent with biases $\epsilon u(e)$, where $u(e)=t$ on surviving active edges and zero elsewhere. Replacing the panel law by this product mixture costs $o(1)$ in mean total variation on good panels, since each component there is positive even on collisions.

For the idealized experiment compare the mixture to independent bias $\epsilon\mu$. The expected squared density difference relative to uniform, including the random names, equals
$$
 \mathbb E_{D,\beta,D',\beta'}(1+\mathbb E_e u(e)u'(e))^n-(1+\mu^2)^n .
$$
Indeed every component has mean bias magnitude $\mu$ over names. For distinct masks the parity characters are independent on even sites since neither their difference nor either mask is empty or full. The overlap equals $t^2(1-|D\cup D'|/r)/4=\mu^2(1+O(d/r))$. This gives an absolute error $O(r^{c+o(1)}d\log r/r)=o(1)$. Equal masks have overlap at most $2\mu^2/(1-d/r)$ and probability $1/\binom rd$, negligible even after the power. Cauchy–Schwarz gives the claimed total variation approximation, and averaging the fair orientation preserves it.

Thus the previous [named panel channel](../Proof.md) with the **hypothetical** bias parameter 1 can be reproduced locally. No equality to the actual powered prior or actual near-top spectral weights is assumed. The imitation cannot arise from one physical state per full signing.
