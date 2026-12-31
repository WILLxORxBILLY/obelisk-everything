# Appendix A · From joint equations to a bound

## A1 · An effective sufficient test

**Theorem 14.1.** Fix any finite graph forced by a saturated balanced window. If the deletion test below finishes with no plane or surviving line, it computes an integer $B$. On every stationary solution almost every trajectory has one endpoint periodic with period dividing $Q=\operatorname{lcm}(1,\ldots,B)$. The endpoint may vary with the component. Infinite stationary feasibility then equals finite feasibility, decidable at common period $12Q$. It suffices to test $r_{\rm mix}\le\sum_{n=1}^B\varphi(n)$ or a common temporal Gram rank at most $12Q$.

**Graph input.** Use a length $h+1$ saturated law. Keep precisely the blocks possible with positive mass in at least one feasible solution. These are edges from prefix to suffix, vertices labelled by the first triple. For homogeneous balance and moment equations, demand sum one on the as yet unseen edges and remove newly positive edges from that demand until infeasible. Normalize each solution. This computes the union by rational elimination or LP. Every stationary solution lies on the resulting graph almost surely. An empty graph rejects. Any certified larger support also works. Keep recurrent strongly connected components, since stationary edge mass is a circulation. [Extraction](support14.py).

For a component with $v$ vertices define, over the rational function field,
$$
 D(z)_{ue}=[u=\mathrm{head}(e)]-z[u=\mathrm{tail}(e)],
 \qquad Z_e=(A,C)_{\mathrm{tail}(e)}^{\mathsf T},
 \qquad U(z)= Z\ker D(z).
$$
This subspace of a plane has four cases. Zero or an axis bounds at least one endpoint. A plane stops the test without a conclusion. Each other line has form $(r(z),1)$ with nonzero rational function $r$. Keep all those lines initially. The indeterminate represents a shift in a proof. No new measurement is requested.

<!-- page -->

## A2 · What can cancel?

In a stationary process let $X$ be the vector of current edge indicators, restricted to a single component by multiplying by its invariant indicator. Incoming flow equals next outgoing flow, an identity of random variables on whole paths. With $S$ the unitary shift, $D(S)X=0$. The joint spectral measure of the coordinates is positive semidefinite. Concretely its $ef$ entry integrates $z^j$ to $E[(S^j X_e)\overline{X_f}]$. Take densities relative to the sum of all trace measures. The relation forces their ranges into $\ker D(z)$ almost everywhere, by applying it to the squared norm of $D(S)X$. Hence the two-sign density has range in $U(z)$ wherever evaluation preserves the ranks.

Products between distinct components vanish at every lag. Saturation says the sum of AC spectral entries is $k$ times the point mass at one, since all Laurent moments agree. Off one it is zero. An axis pays no cross term. A line pays exactly $r(z) p(z)$ with $p\ge0$ the C density. Thus a line can be present only if
$$
 -r_i(z)\ \in\ \operatorname{cone}_{\mathbb R_{\ge0}}\{r_j(z): j\ \text{still available}\}
$$
in the complex plane. Including $i$ on the right changes nothing by moving its term to the left. This argument uses the full oriented lag sequence. A test on the real part alone discards the skew information.

**Exceptions.** A nonzero minor of $D$, or of D augmented by either or both rows of Z, has degree at most $v$. These ranks determine the type and, by solving on a pivot, the generic line except at finitely many roots. Record a bound $B_0=\max(1,2\max v^2)$. At a root of unity of order $n$ among these exceptions, $\varphi(n)\le v$ by irreducibility of cyclotomic polynomials and $n\le2v^2$ by [13 A2](../13/DECISION.md). An axis therefore gives finite spectrum on its missing side, apart from the harmless constant. A finite spectrum gives a deterministic finite-valued recurrence as in A4.

<!-- page -->

## A3 · Deletion and the converse for the relaxation

Use $z=(1+it)/(1-it)$. Multiply each ray by a positive denominator norm. Partition the real axis at zeros of nonidentically zero determinants and dot products of the resulting pairs, including squared lengths. On each open cell membership in the cone is constant. Indeed it takes at most two generators. Check a positive collinear ray or inclusion in an oriented sector of angle strictly between zero and a half turn.

Delete any line that fails membership in one such cell. Repeat. For each deletion keep a rational interval $(a,b)$ inside the cell, or with roots only at its ends. Its normalized arc length is at least
$$\eta=(b-a)/(4(1+\max(a^2,b^2))).$$
Include $\lceil(16/\eta)^4\rceil$ in the maximum B along with $B_0$. This is a finite computation by real root isolation. [Code](modes.py) also returns the rational functions, intervals and deletion order.

Earlier deletions leave only finitely many spectral points by A4. Thus the failed test removes an open arc from **both** endpoint spectra of this line, except for finitely many points. Those points will already have bounded order. There is a smaller open gap. An isolated failed direction with no surrounding gap would not justify deletion.

**Exact scope of the converse.** Relax paths to independent PSD spectral matrices on edge coordinates at each conjugate frequency, constrained by $D$, aggregate AC cancellation, complex conjugation and the rule that a used endpoint has support at every primitive conjugate. Omit prescribed moments, indicator products and path consistency. A surviving core admits simultaneous nonzero endpoint spectra at arbitrary large prime orders in this relaxation. Avoid the finite exceptional and cell-boundary set. At each primitive root take a nonnegative cancellation positive on each line in turn and add. Each ray matrix lifts by a preimage in $\ker D$. Pair conjugates. A plane alone can lift the identity. Conversely the deletion argument and A5 bound at least one endpoint per component in this relaxation, using conjugate support directly. This is an exact limitation of these frequency tests. The constructed matrices need not be moments of signs.

<!-- page -->

## A4 · Why a spectral gap makes a sign periodic

Here is a proof for bounded finite-valued stationary processes, including sign times component indicator. A missing open arc in the spectral support of $X$ implies a deterministic prediction of $X_0$ from finitely many **successors** almost surely. The uniform error needed for this implication is stronger than small mean square error.

Center a Fejér kernel $F_N$ of mean one inside the missing arc. Explicitly use $N^{-1}|1+\zeta+\cdots+\zeta^{N-1}|^2$ in the rotated variable. On a neighborhood of the compact support it is below $1/2$ for large N, by the geometric sum bound. The real trigonometric polynomial $1-F_N$ has zero mean. Write it as the real part of a polynomial $g$ with zero constant by doubling positive Fourier coefficients. Approximate $\exp(-g)$ uniformly on the disk by a polynomial $p$ with $p(0)=1$, using its exponential series. On a neighborhood of the support $|p|\le\rho<1$.

Choose a smooth circle cutoff $\chi$ equal to one on the support and supported in this neighborhood. The Fourier coefficients of $\chi p^m$ have sum of absolute values tending to zero. Indeed its uniform norm and that of its second angular derivative are $O(m^2\rho^{m-2})$, and two integrations by parts bound the nonzero coefficients by this bound times $1/j^2$.

In spectral calculus $p(S)^m X=(\chi p^m)(S) X$. The right side is a sum of translates with arbitrarily small total absolute coefficient. Its essential supremum tends to zero. On the left the constant term is X, the other terms use finitely many successors. Rounding to the nearest alphabet value recovers X once the error is below half the separation. Apply the result at every integer date on one full-measure set. The finite successor blocks have a deterministic predecessor. Stationary support is a union of cycles of that map, so the process is periodic with bounded period. This also covers spectra supported on finitely many possibly irrational points. Prediction backward in this argument issues no inverse.

<!-- page -->

## A5 · Arithmetic cutoff and compilation

Take any positive periodic word from A4. Its nonzero Fourier modes have spectral mass under the law, since conditioning on a periodic orbit gives uniform phases and nonnegative auto spectra add. At a mode of order $n$, integer-valued words have nonzero coefficient at all primitive conjugates by cyclotomic irreducibility. An arc of normalized length $\eta$ contains at least
$$
 \eta\varphi(n)-2^{\omega(n)}
$$
primitive modes of order $n$. Count multiples in the open rescaled interval by inclusion and exclusion over distinct prime divisors, with error at most one per square-free divisor. The bound $2^{\omega(n)}\le8 n^{1/4}$ follows by multiplying $2/\ell^{1/4}$ over primes below sixteen for the possible excess. Also $\varphi(n)\ge\sqrt{n/2}$. Thus $n>(16/\eta)^4$ forces a primitive root in the arc.

Induct in deletion order. If $n$ exceeds all earlier bounds and $B_0$, no exception or earlier deleted spectrum can meet these primitive roots. The arc forbids one of them, a contradiction. This proves the bound B for both signs on deleted lines. The missing side on axes already has the exceptional bound. A periodic sign using only these orders has period dividing Q and rank at most the stated totient sum.

**Compilation.** In each invariant component remember the entire Q-periodic chosen endpoint pattern with its current phase, together with the two other current signs. Its edge flow balances. A simple cycle has length $mq$, $m\le4$, for the phase period $q\mid Q$, since each phase has at most four vertices. The vertex law knows every AC lag in the direction of the predictable endpoint. The other direction follows by stationarity and its Q-periodicity. Cycle extraction preserves all these expectations and the step data. Combine the components with their original masses before testing $k$. This gives order dividing $12Q$. The graph was a necessary consequence of the requested data, so no extra language constraint has to be enforced. Solving a common rational LP on words of length $12Q$ now decides existence. The displayed bounds favor transparency over running time.

<!-- page -->

## A6 · Two raw inputs that force a joint equation

Number the sign triples $(A,C,B)$ lexicographically from 0 with minus first. Both displayed inputs force graphs with eight vertices and ten edges already at radius one. On each graph neither endpoint has finite shift span on all walks by the test in [13 A5](../13/DECISION.md). The new slope is respectively $(z^3-1)/(z^3+1)$ or $-z^3/(z^2-z+1)$. With only one nonzero line there is no other ray to pay for it.

**Positive.** Use $(0,1,0,-1,1,-1,1,2,1,-2)/3$. On all 16 length-four paths $A_0+A_3=C_3-C_0$. Each side's four individual columns are independent on these paths. But the two sums are orthogonal by saturation. Their equality forces both zero almost surely. Thus A is antiperiodic at three and C is periodic at three. The order must be even and divisible by three since $e=-1/3$. The word $0,2,1,4,7,5$ realizes the minimum six. Every cell is strictly noisy.

**Negative.** Use $(-1,-1,1,1,1,-3,-5,1,3,-3)/5$. Word $0,3,5,4,6$ passes the saturated radius-one test. All 18 four-date paths obey $A_0-A_1+A_2=-C_3$. Multiply by $C_3$ and average. This gives $k=-1$, impossible. Even radius three fails.

**Reproducible proof of support.** In [filters.json](data/filters.json) each cost list specifies an intercept, ten slopes, two extra slopes for $AC',CA'$ and eight potentials. On edge $u\to v$ take the affine cost plus potential at u minus potential at v. The [exact check](modes.py) verifies nonnegativity on all 64 edges, zero target expectation and the displayed identities on every surviving path. [Independent extraction](support14.py) recovers exactly these graphs. The extra controls compare slopes $1,1/z$ with $1,-1$ and demonstrate a partial deletion on $1,-1,1/z$.
