# The modular law of an interval counted by passages

**Result.** The same finite cut weights select a local generator and, under a measured condition, its limiting modular coefficient. There are three logically separate claims.

1. Counts of separated partners can be maintained in any order of bin insertions. In a specified CAR implementation, exact compatibility of a nearest-neighbor generator with the sea forces those weights up to one factor. In the reverse direction compatibility of the counts with a common infinite state fixes its two-point function up to density and contrast. A sharp zero-defect condition and one sign select the full state, without assuming Wick factorization.
2. For the selected state, on **all** actual eigenvalues $|t|\le A\log n$ of the count matrix, at any fixed $A>0$, the occupation log odds are
$$
\log\frac{c_n(t)}{1-c_n(t)}
=\pi\left[t+\frac{t^3-t}{4n^2}+
\frac{t(21t^4-50t^2+17)}{64n^4}+\cdots\right].
$$
The expansion to any fixed order has the uniform remainder proved in [Connection](CONNECTION.md). The coefficient $\pi$ is calculated, not fitted. With velocity-normalized boost $-J_n/2$ this gives $2\pi$.
3. The **full many-body** interval state converges in trace distance to the count Gibbs state. The distance is asymptotic to $\sqrt{23/(840\pi)}\,\sqrt{\log n}/n^2$. A range-three correction removes that leading error. [Thermodynamics](THERMODYNAMICS.md) proves this and the sharp stability threshold against contrast loss. All logarithms are natural.

## I. A comparison process without a preferred insertion order

Use the witnessed F2 pair $a,b$, $c=a+b$ and the F19 passage $R$ from [N3](../CROSSINGS.md). Each unordered pair of different bins of the v6 host has exactly one off-diagonal mirror orbit. Realize that orbit by its own ordered register. Supply a once-only activation of each bin and a reliable notification to every incident register. Apply the **same** $R$ on each notification. Starting at $(a,b)$, the states after zero, one and two notifications are $(a,b),(c,a),(b,c)$. For first slot $r$ read $B(a,r)B(b,r)$ with `change` on two comparisons. This gives $0,1,0$. A single uniform final $R$ after both notifications on every register resets the bank since $R^3(a,b)=(a,b)$. No first/second flag is needed. These assertions hold at settled cuts in any insertion order and in any interleaving preserving local counts. The visible bit alone cannot certify readiness for a single final reset since zero and two collide. The already available bit $B(a,r)$ resolves this collision. Repeating a notification is a fault. No global uniform dwell, preselected spatial order of insertions or sampling law is used.

If $m$ of the $n$ bins have been activated, exactly $K_m=m(n-m)$ orbits read one. This is the cut size in a complete graph. Conversely for symmetric nonnegative multiplicities, dependence of cut size only on cardinality at sizes one and two forces constant multiplicity. Indeed a singleton gives the common degree $d$, a doubleton gives $2d-2w_{ij}$. For $n=2$ constancy is automatic. Independence of insertion order forces the complete equal-weight model in this class. Zero passes all the symmetry tests too, hence a nonzero witness is required. The mirror bank supplies multiplicity one. The run uses $n(n-1)$ notifications, $3n(n-1)/2$ positive passages and one register per unordered pair. Completion, acknowledgments, provisioning and lookup are supplied. Causal order alone guarantees no progress.

There is an exact interface change here. Use **rank of the settled cut** $m$ as the address of bond $(m-1,m)$ in a separate length-$n$ chain. Define
$$
a_m=K_m/n,\quad a_0=a_n=0,\qquad
(J_n u)_j=a_j u_{j-1}+a_{j+1}u_{j+1},\quad 0\le j<n .
$$
The denominator is fixed by unit near-end slope in the large-interval limit. The transfer of an integer to a real hopping amplitude and the one-dimensional chain ordering are added. They are not F19 operations. The rank chain survives permutations of the original labels. A phase accrued on a particular history need not.

## II. The two inverse tests

**Added representation.** Take one complex fermion per site on the integer line with canonical anticommutators $\{c_i,c_j^\dagger\}=\delta_{ij}$ and $\{c_i,c_j\}=0$. This can be implemented on finite strings using a Pauli parity prefix and $(X+iY)/2$. The binary anticommutation signs are available from direct sums of F8 planes. Operator addition, complex scalars, a positive normalized expectation, the chosen prefix and the representation are extra data. Write $C_{jk}=\langle c_k^\dagger c_j\rangle$. Positivity and CAR give $0\le C\le I$ by testing linear combinations and their adjoints. No distribution on histories is invoked.

For the clean zero-temperature limit of the [v6 seam](SOURCES.md) hopping $-1$, dispersion $-2\cos\theta$, fill the negative band. The covariance $P$ is convolution with
$$
p_d=\frac{\sin(\pi d/2)}{\pi d},\quad p_0=1/2.
$$
This follows by integrating the indicator of $|\theta|<\pi/2$ with Fourier measure $d\theta/(2\pi)$. Let $P_n$ be its restriction. It is strictly between zero and identity since a nonzero trigonometric polynomial cannot vanish on either open half-circle.

**Forward rigidity.** For a real symmetric zero-diagonal nearest-neighbor matrix $B$ with bonds $b_j$, endpoints $b_0=b_n=0$, one has
$$
[B,P_n]=0\quad\Longleftrightarrow\quad b_j=\gamma j(n-j).
$$
Indeed, at $d=j-k$ the commutator is
$(b_j-b_{k+1})p_{d-1}+(b_{j+1}-b_k)p_{d+1}$.
At distance two this is $-\Delta^3 b_k/(3\pi)$. A zero third forward difference gives a quadratic, with the stated endpoint conditions. Conversely the expression factors through $(d-1)p_{d-1}+(d+1)p_{d+1}=0$. For two sites the result holds directly. A real diagonal would have to be constant by distance one. A single wrong interior count is therefore detectable without second differentiation. With count errors $e_m$, the distance-two residuals are exactly $-\Delta^3 e_k/(3\pi n)$. They miss global rescaling. A unit calibration at one interior bond repairs that ambiguity.

**Reverse rigidity.** Suppose a state has Toeplitz two-point function $C_{jk}=u_{j-k}$, and $[J_n,C_n]=0$ for an unbounded sequence of interval sizes. Then
$$
C=dI+\alpha(P-I/2),\qquad
0\le d\pm\alpha/2\le1 .
$$
At displacement zero the equality makes $u_1$ real (take the left endpoint). At displacement $l\ge1$ the common factor is $(n-j-k-1)/n$. For fixed $l$ take $k=0,j=l,n>l+1$ to obtain
$(l-1)u_{l-1}+(l+1)u_{l+1}=0$.
Thus the even off-diagonal coefficients vanish, the odd ones alternate as $u_1(-1)^r/(2r+1)$ and $\alpha=\pi u_1$. The Fourier multiplier takes precisely the displayed two levels. These conditions also suffice. Even **vanishing fixed-entry commutators** along the sequence suffice for necessity, by the same limit. Translation invariance of the two-point function can be traded for compatibility on every translated interval including size two: a size-two commutator forces equal diagonal and real first bond on that pair. For the stronger Toeplitz conclusion with this trade, see the induction below.

For that induction, on a common interval of length $r+1$, $J_{r+1}$ has simple spectrum by the nonzero-off-diagonal recurrence. A commuting Hermitian matrix is therefore real symmetric and reflection invariant (both matrices are diagonal in a real eigenbasis of $J$). Reflection on **all** intervals sends any distance-$r$ pair to its unit translate by using length $r+2$. This proves Toeplitz, without a separately postulated translation symmetry. In fact it suffices to use all translates of any two consecutive lengths growing without bound. Compose the two reflections about centers half a site apart on the common subinterval. For a given pair choose a common subinterval containing it. The doubled reflection translates by one.

**State selection.** Require nonzero positive first bond and the measurable subextensive defect
$$
\lim_{n\to\infty}n^{-1}\operatorname{tr}C_n(1-C_n)=0 .
$$
Here the trace is on the one-particle space. It is not in general the variance of total charge without further correlation hypotheses. Indeed $\operatorname{tr} C_n^2/n=\sum_{|r|<n}(1-|r|/n)|u_r|^2$. Parseval and dominated convergence make the limit defect the average of $p(1-p)$ at the two multiplier levels. Both levels must belong to $\{0,1\}$. The sign excludes the equal pair and the reversed sea. Hence $C=P$. Under compatibility this defect test is necessary and sufficient with that sign. The empty and full vacua, the opposite filling and the constant-contrast mixed family are exact controls. Alternatively maximizing the real first bond alone over translation-invariant positive contractions selects the same sea by pointwise filling of positive cosine. This alternative is a ground-energy postulate.

A projection covariance fixes **every** finite correlation. For a vector in the empty subspace the annihilator kills the cyclic state vector by zero norm. In the occupied subspace the creator does. These operations extend to square-summable modes by CAR norm continuity. Split each mode by the projection. Moving killing operators right and their adjoints left by anticommutation reduces any word to scalar contractions, fixing its expectation, equivalently the vacuum pairing rule. On a finite interval diagonalize $P_n$. The same contractions are reproduced by the independent-mode density matrix with occupations its eigenvalues. Matrix units are generated by the CAR words, so this is the actual restricted density matrix. This proves the product form here, although a mixed covariance by itself would not prove it.

## III. Normalization and scope

Take the physical one-particle generator $-E_{\rm hop}$ times nearest-neighbor adjacency at spacing $a$ (meters). The dispersion has Fermi speed $v_F=2a E_{\rm hop}/\hbar$. Integrating energy with the interval weight $a\,m(n-m)/n$ at each bond and dividing by $\hbar v_F$ gives the dimensionless boost $-J_n/2$. Equivalently the weight in the physical interval of length $L=na$ is $\ell(L-\ell)/L$ at $\ell=ma$. This parabolic weight has been forced by the commuting nearest-neighbor test and a slope convention. The sign is the negative hopping convention. For a one-particle matrix $H$ write $d\Gamma(H)=\sum H_{ij}c_i^\dagger c_j$.

On the full interval Fock space the count Gibbs state is $\sigma_n\propto\exp(\pi\,d\Gamma(J_n))$. The number $2\pi$ multiplying the specified boost is a conclusion from the restricted sea, not an assumed temperature. A rescaled generator needs a reciprocal rescaling of the coefficient. The source of positivity is a supplied CAR implementation plus the selection test. This avoids assuming a wedge theorem, a smooth cut or a thermal occupation at the primitive layer. It does **not** construct exact finite-dimensional boost covariance, a finite-cell BW vacuum, Lorentzian spacetime, or an absolute physical ruler. In particular $C_{jj}=1/2$ throughout. The modular law is collective. The interval entropy in this construction is not the extensive Bell count of [the other implementation](../CROSSINGS.md).
