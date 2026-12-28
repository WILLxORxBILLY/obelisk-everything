# Conditional coherence across overlapping stars

Let $r\ge3$ be odd, $M=2^{r-1}$ and $D=2^M$. On one cube component let $Q_j=\prod_{i\sim j}Z_i$ and write
$$
 T=\sum_i T_i,\qquad
 T_i=(M\sqrt r)^{-1}\sum_{j\sim i}\sigma_{ij}X_i Z_i Q_j,\qquad
 B=\|T\|,\quad H=T/B,\quad k=Mr.
$$
Use real signs maximizing the norm. For the arguments below it suffices that $B$ has a constant positive lower bound. Maximizers have this by the [product witness](../../../../../../../../../README.md). Global Z negates $H$, so both endpoints occur. $H_+$ replaces negative eigenvalues by zero. Use
$$
 W=\operatorname{Tr}H_+^{2k}=Z_k/2,\qquad \rho^+=H_+^{2k}/W .
$$
Its diagonal $p$ agrees with the even prefix. Entropies use nats. $H(p)$ denotes Shannon entropy and $S$ denotes von Neumann entropy. Results for an arbitrary state below use its own diagonal.

## 1. The literal gap separates into two positive terms

Let $\Delta_A$ dephase the sites in $A$ in Z. Write
$$
 C(A)=H(p)-S(\Delta_{A^c}\rho),\quad c_i=C(\{i\}),\quad
 G=H(p)-\sum_i c_i.
$$
The full record for $A$ is the matrix of $\Delta_{A^c}\rho$, equivalently its conditional blocks on $A$ with the probabilities of all outside strings. For a family of blocks we observe the union of their entries, including phases. There is no postselection cost built into this mathematical record.

The entropy of a block diagonal matrix is the entropy of its block weights plus the average normalized block entropy. Thus
$$
 G=\underbrace{H(p)-\sum_i H(Z_i\mid Z_{-i})}_{\text{dual total correlation of the diagonal}}
 +\underbrace{\sum_i\mathbb E S(\rho_{i\mid Z_{-i}})}_{\text{conditional qubit entropy}} .
$$
The first term is nonnegative by a chain rule and conditioning. It survives on pure inputs. The second term vanishes for every pure input. A different quantity, $G-S(\rho)$, measures the loss from conditioning each coherence on all the other bits instead of dephasing sequentially. Lean checks the bookkeeping in `split` and `obstruction`.

## 2. Overlap and fractional covers

For $i\notin A$, $C(A+i)-C(A)$ is the relative entropy to dephasing $i$ after bits outside $A+i$ were dephased. This marginal is nondecreasing in $A$ by contraction under further dephasing, which follows from joint convexity and unitary averaging. See the [finite relative entropy derivation](../../Proof.md#4-how-many-near-top-levels-are-forced). In particular $C$ is supermodular, $C(\emptyset)=0$ and $C([M])=H(p)-S(\rho)$.

Choose nonnegative weights satisfying $\sum_{A\ni i}w_A=1$ at every site. For any order take $d_i$ to be the increment when adding $i$ after all its predecessors. Telescope on $A$ in the induced order. Then
$$
 \sum_{i\in A} c_i\le C(A)\le\sum_{i\in A}d_i,
 \qquad
 \boxed{S(\rho)\le G_w:=H(p)-\sum_A w_A C(A)\le G}.
$$
This handles overlaps with no independence assumption. Lean checks the fractional summation in `cover` and `sandwich`. Equivalently $G_w$ is the sum of $H(p)-\sum_A w_A H(Z_A\mid Z_{A^c})$ and the weighted conditional block entropies. For the incidence stars use $w_A=1/r$. For any orbit of $b$-site sets under a transitive symmetry group use equal weights totaling $M/b$. On an invariant state this gives $G_A=H(p)-(M/b)C(A)$ for a representative. Every fixed-size fractional cover is a convex average of those individual scores, even if the weights are asymmetric. Uniform averaging over size $b$ gives a nonincreasing bound with $b$, since the expected successive increments of $C$ along a random permutation are nondecreasing. At $b=M$ it equals $S(\rho)$.

## 3. A bound special to the exact power

Define $E=\operatorname{Tr}(H\rho^+)$, $P=\operatorname{Tr}\exp(2k(H-I))$. For every state $\tau$ with the same signed energy or greater,
$$
 \boxed{S(\tau)\le S(\rho^+)+2M/(r-1)+e^{-(2-\ln 2)M}.}
$$
This requires no sign symmetry beyond normalization with a positive endpoint. In particular it applies to every completion of the singleton record and to every completion of the star record. Each summand of $T$ flips just its site and has an outside diagonal coefficient.

Indeed $\ln x\le x-1$ gives $W\le P$. For $1-1/r\le x\le1$, the opposite estimate $\ln x\ge -(1-x)/x$ gives
$$
 e^{2k(x-1)}\le x^{2k}\exp(2M/(r-1)).
$$
Below this window the entire exponential trace contributes at most $D e^{-2M}$. Use $W\ge1$ to bound $\log(P/W)$ by the displayed error. Relative entropy to the normalized exponential gives $S(\tau)\le\ln P+2k(1-E)$. On the positive eigenspace,
$$
 S(\rho^+)=\ln W-2k\mathbb E_{\rho^+}\ln x\ge\ln W+2k(1-E).
$$
This proves the claim. For energy tolerance $\eta$ add $2k\eta$.

More precisely let $S_*$ be the maximum entropy consistent with the given complete singleton or star record of $\rho^+$. For the corresponding upper bound $G_w$, one has
$$
 G_w-S(\rho^+)=(G_w-S_*)+(S_*-S(\rho^+)),\quad
 0\le S_*-S(\rho^+)\le 2M/(r-1)+e^{-(2-\ln2)M}.
$$
The second term is below the requested scale $s=M(\ln r)^\gamma/r$, $0<\gamma<1/10$. A large **excess** on the actual prefix would have to come from the first term. This is an entropy comparison, not an upper bound on the unknown $S(\rho^+)$ itself. Also $\ln W$ and $S(\rho^+)$ may differ by $2k(1-E)$ or more.

## 4. Large gap arbitrarily near the optimum

Set $u=1/(r\sqrt{\ln r})$, $L=Mu$, $h$ binary entropy. Then $M h(u)\sim M\sqrt{\ln r}/r\gg s$. There is a maximizing signing (allow transposition) and a unit positive top vector $v$ with computational entropy at least $M\ln2/2$. Indeed the two gauges have mutually unbiased bases, and the [prior unitary](../../../../../Proof.md#1-two-lists-of-bits-and-a-transpose-symmetry) negates and transposes the Hamiltonian. Restore positive sign by global Z. The entropy sum bound also follows by applying the complementary dephasing to the relative entropy of a pure state to its Z diagonal. For a prescribed signing one may use the better of the two gauges. No uniqueness is assumed.

Independently apply each $Z_i$ with probability $u$, writing the resulting mixture as $\omega$, and $v_F=Z^Fv$. Then
$$
 S(\omega)\ge v_*M h(u),\qquad
 v_*=4z(1-z)>0.39,\quad h(z)=\tfrac12\ln2,\quad z<1/2 .
$$
For clarity, a purification attaches independent environment letters $\sqrt{1-u}|0\rangle+(-1)^{x_i}\sqrt u|1\rangle$ to each Z string. Bound the entropy of each next letter conditioned on the preceding ones from below by conditioning on the whole preceding classical string. At conditional bit probability $q$ the letter mixture has determinant $4q(1-q)u(1-u)$. Binary entropy as a function of four times the determinant is increasing, concave and zero at zero. This follows by differentiating with $t=\sqrt{1-4\det}$, since $\operatorname{artanh}(t)/t$ increases. The letter entropy is at least $4q(1-q)h(u)$. The chain rule and Jensen with the same concave function give mean conditional variance factor at least $v_*$. This reuses the [low-cost noise lemma](../../Proof.md#4-how-many-near-top-levels-are-forced).

Every row changes sign only under its own mask bit. With $a=1-2u$,
$$
 \mathbb E\|(H-a)v_F\|^2=4u(1-u)\sum_i\|T_i v/B\|^2
 \le 4ur/(M B^2).
$$
The centered signs remove all off-diagonal Gram terms. The bound uses $\|T_i\|\le\sqrt r/M$. Lean verifies the centered variance, Gram averaging and tail arithmetic. For the band $J=[1-3u,1-u]$, the lost probability is at most
$$
 \epsilon=4r/(MuB^2)=O(r^2\sqrt{\ln r}/M).
$$
The second moment alone suffices for a relative bound at scale $M h(u)$. Locality gives a much sharper statement.

### An exponentially accurate spectral window from star overlap

Let $H_i=T_i/B$, $b=\sqrt r/(MB)$. Two rows commute unless their sites share a star, so each row has at most $r^2$ possible interfering rows, including itself. Conjugate by the random mask. The centered matrix is
$$
 Z^F(H-aI)Z^F=a(H-I)+\sum_i \xi_i H_i,\quad \xi_i=(-1)^{1_{i\in F}}-a.
$$
For an even integer $n\le M$ expand its $n$th moment on $v$. For a fixed pattern with $j$ random letters, only tuples with no singleton among the $j$ random indices survive. There are at most $2^j(Mn)^{j/2}$ such tuples. Mark the first occurrence of each index, assign it in $M$ ways, then every repeat in at most $n$ ways. There are at most $j/2$ first occurrences. Absolute centered coefficients cost at most $2^j$.

Process the deterministic letters from right to left. For a product $A$ already on the right, $(H-I)Av=[H,A]v$. Only rows interfering with some letter of $A$ contribute, at most $nr^2$ choices. Expanding the commutator gives two products each. Every resulting word has norm at most $b^n$. This also handles the empty right word, whose commutator is zero. Summing all patterns gives
$$
 \mathbb E\langle v_F,(H-aI)^n v_F\rangle
 \le [b(4\sqrt{Mn}+2nr^2)]^n.
$$
Take $n$ the largest even integer below $Mu^2/(10^4 r^3)$. Since $B\ge1/2$, the bracket is eventually at most $u/2$. The spectral mass outside $J$ is at most $2^{-n}$. This holds unchanged with $n$-wise independence. For distance $d$ in trace distance, the entropy difference in dimension $D$ is at most $d\ln D+(1+d)h(d/(1+d))$. Indeed add the opposite Jordan parts of the difference, normalize by $1+d$, and use the two binary mixture entropy bounds. Normalized projection into $J$ moves a state of leakage $\delta$ by at most $\sqrt\delta$ in trace distance by purifying it first. All entropy errors here, even after summing $O(M)$ dephasings, are $o(1)$.

### A commuting example from the actual spectrum

Consequently $\ln\operatorname{rank}1_J(H)\ge v_*M h(u)-o(1)$. Divide $J$ into at most $1+2u k^2$ bins of width at most $k^{-2}$. Some bin retains log rank at least $v_*M h(u)-O(\ln k)$. Condition the actual positive power on that bin. Its nonzero eigenvalues have ratio at most $\exp(2k/(k^2(1-3u)))$ by the mean value theorem. Its entropy, and therefore every $G_w$, exceeds $(v_*-o(1))M h(u)$. This example commutes with $T$, has exactly positive spectral support and lies within $o(1/r)$ of the top. The commuting example is a **conditioned** power. There is no lower bound here on that bin's unconditional probability. Per level the power suppresses the band by at least a factor $e^{2ku}$. Dropping the actual weights is a material change.

## 5. Collision across all small blocks, even after adding energy data

Use the independent mask law and set $t=\lfloor0.05 Mu\rfloor$. Store all moments $\mathbb E(-1)^{|F\cap A|}$ for $|A|\le t$, together with $\mathbb E\langle v_F,H^jv_F\rangle$ for $0\le j\le2Mr$. The latter entries are optional. Convex elimination gives a second law with exactly these records on at most $2+2Mr+\sum_{j=0}^t\binom Mj$ masks. To see this, whenever the vectors of statistics augmented by a constant are dependent, vary the positive coefficients along a dependence until one vanishes. No signing or new state optimization is required.

Let $\omega'$ be the corresponding density. Its rank is at most the support size and therefore $S(\omega')\le(0.05+o(1))M h(u)$ by the binomial entropy bound. Yet every entry at distance $\le t$ is identical to that of $\omega$, since its multiplier is precisely the Walsh average on the difference set. This includes every conditional block of size at most $t$, every overlapping star, and **all unions of up to $\lfloor t/r\rfloor$ stars**. Every associated fractional-cover gap satisfies
$$
 G_w(\omega')=G_w(\omega)\ge v_*M h(u),\qquad
 G_w(\omega')-S(\omega')\ge(v_*-0.05-o(1))M h(u).
$$
This is an exact collision of records with different targets $S$ and $G_w-S$. It does not make $G_w$ ambiguous, as that quantity is itself read from the blocks.

Both laws have the high moment of §4 since $n\le t$. Projection onto the same positive band gives two states supported in $J$ whose entropy separation persists. The records after projection agree to exponentially small error, not necessarily exactly. Each dephased state changes by at most $2^{-n/2}$ in trace distance. The total weight of nonempty blocks in any fractional cover is at most $M$, so $G_w$ changes by $o(1)$ uniformly. All normalized power expectations change by at most twice the trace distance. Energy proximity and any such fixed-precision local test cannot enforce the requested scale.

## 6. Order of the repair for the dephasing experiment

Specify the rival class carefully. The source is the independent Bernoulli mask law. Rivals are arbitrary mask laws matching its moments through order $t$. The target is the output entropy up to $o(M h(u))$. The probes are all mask moments of the permitted order. If the initial vector has full computational support these are equivalent to the corresponding density entries. In the presence of zeros the moment model can be more informative. No conclusion about optimal tomography of all states is implied.

The preceding collision proves a lower bound $\Omega(Mu)$ on the required order. Conversely $t=\lceil12Mu\rceil$ suffices for exponentially accurate total variation. For any function $f$ on masks with $|f|\le1$, form
$$
 P(F)=\sum_{A\subseteq F,\ |A|\le t}\sum_{B\subseteq A}(-1)^{|A|-|B|}f(B).
$$
The expectation of this polynomial is determined by the moments, since membership bits are affine functions of signs. It agrees with $f$ by inclusion-exclusion on $|F|\le t$. At larger sizes $l$,
$$
 |P(F)|\le \sum_{j\le t}2^j\binom lj\le 3^t\binom lt ,
$$
using $\binom lj\le\binom lt\binom tj$. Both laws have $\mathbb E\binom{|F|}t=\binom Mt u^t$. Hence the difference of expectations is at most $4(3eMu/t)^t$ by the triangle inequality (`sparseTail`). Apply this to events and then to the prepared densities by convexity of trace distance. Entropy continuity proves the claim. This gives order $\Theta(M/(r\sqrt{\ln r}))$ for this measurement family. The optimal constant is open. The order concerns mask degree, not the number of real numbers in a moment table.

## 7. Exact location of the loss with quantum side information

Purify the actual state, writing the vector as $\sum_z\sqrt{p_z}|z\rangle|v_z\rangle$. Measure the first register in Z and keep the purifying system $E$. This gives a classical-quantum state with a pure conditional vector on every occupied string. For any set $A$,
$$
 C(A)=H(Z_A\mid Z_{A^c} E).
$$
Indeed $S(ZE)=H(p)$ and $S(Z_{A^c} E)=S(\Delta_{A^c}\rho)$, since at each outside string the two conditional reduced matrices of a pure state have equal nonzero spectra. Hence the loss has three equivalent expressions. In the last expression choose **any** site order, with strict predecessors and successors denoted by $<i$ and $>i$.
$$
 \begin{aligned}
 G_w-S(\rho)
 &= H(Z\mid E)-\sum_A w_A H(Z_A\mid Z_{A^c}E)\\
 &=\sum_A w_A \sum_{i\in A} I(Z_i;Z_{A^c\cap\{>i\}}\mid Z_{<i} E)\\
 &=\sum_A w_A\sum_{i\in A}
 [H(Z_i\mid Z_{<i}E)-H(Z_i\mid Z_{<i}, Z_{A^c\cap\{>i\}}, E)].
 \end{aligned}
$$
This follows by applying the chain rule inside every block and the fractional cover condition. In particular the difference between singleton and star bounds measures the information supplied by later bits **inside** the same star after conditioning on all its outside bits and the predecessors. Both identities use the original quantum side information, with no measurement of $E$ or independence assumption.

There is an equivalent two-step test specific to the requested power. Write $\mathcal P=\ln P$ from §3 and $d=2k(1-E_0)$ with $E_0=\operatorname{Tr}H\rho^+$. The two inequalities in §3 applied to $\rho^+$ give
$$
 0\le \mathcal P-\ln W\le \xi,\quad
 0\le S(\rho^+)-\ln W-d\le \xi,\quad
 \xi=2M/(r-1)+e^{-(2-\ln2)M}.
$$
Thus $G_w$ differs from $\mathcal P+d$ plus the displayed conditional information sum by at most $\xi$. All three summands are nonnegative. At scale $s$ this is an equivalence: bounding $G_w$ is equivalent to bounding **each** of the pressure, the energy deficit times $2k$, and the weighted conditional information sum by $O(s)$. Only the pressure is needed to control log multiplicity. The other two are extra demands imposed by the local entropy route. This still leaves the eigenvector condition in the Bell argument.

One can combine the first two demands into a single sufficient pressure test. Apply Gibbs variation at half the inverse temperature to $\rho^+$. This gives
$$
 \ln W+d\le S(\rho^+)\le \tfrac12 d + \ln\operatorname{Tr}e^{k(H-I)},
 \qquad S(\rho^+)\le 2\ln\operatorname{Tr}e^{k(H-I)}-\ln W .
$$
Thus the half-inverse-temperature log partition function and the information sum suffice. The relevant inverse temperature is $k$, half of $2k$.
