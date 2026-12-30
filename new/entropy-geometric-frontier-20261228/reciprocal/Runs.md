# How long can a faulty return look memoryless?

[Study](README.md) · [Dispatch interface](../enact/README.md#the-operational-problem) · [Exact controls](runs.py) · [Output](runs.log)

## 1. What the clock observes

Use the **existing** dispatch rule. One tick costs one attempted arrival, including a mismatch. Keep the receiver on a mismatch or a matched agreement. On a matched disagreement call the same deterministic, name-preserving $S$, even if its answer fails. The next tick uses the actual resulting state. There is no reset within a run. Include any private controller in that state. No fresh random seed may enter $S$.

Arrivals are independent draws from the law under test, independent also of the initial receiver. Grant the packet's 286 forced names of positive masses $a_f$ and eight varying names of common positive mass $b$, with fair signs within each varying name. The initial law $\pi$ of the held state has full support and may differ from the sender. The observed flag $Y_j$ says whether service succeeded on tick $j$. The results below concern exact population probabilities.

On a varying name write $q=b/2$ and $c(x)=[X(Sx)\ne X(x)]$. Whatever the state, the three possibilities of mismatch, matched agreement and call have probabilities $1-2q,q,q$. Their flags are $0,1,c(x)$. An observed success need not be a call.

The [enact criterion](../enact/Criterion.lean) tests whether every active word pivots and each name has mass $1/294$. We derive two alternative tests of that same conclusion. Neither imposes a target success rate. Each has its own observation requirements.

## 2. A single positive factorization from uninterrupted successes

Let $F_0=1$ and $F_j=\Pr(Y_1=\cdots=Y_j=1)$. The following statistic also needs $q$, obtainable from the matched-agreement frequency on any known varying name. Form

$$
B_n=\sum_{j=0}^n {n\choose j}(-q)^{n-j} F_j.
$$

Let $L\ge1$ be large enough that any state pivoting on its first $L$ consecutive **applications** of $S$ will continue to pivot. The maximum number of states at any one varying name suffices in a finite deterministic system. Indeed among $x,Sx,\ldots,S^Lx$ a repeat must occur. An involution allows $L=1$.

**Theorem.** Under these hypotheses the unrestricted minimax law holds exactly when

$$
\boxed{\quad B_{2L}=B_L^2>0.\quad}
$$

**Proof.** Introduce the linear operator $C f(x)=E_x[Y_1 f(x_{\rm next})]$. On a forced name $C f=a_f f$. On a varying name $C f=q f+q\,c\,(f\circ S)$. By independence of the next arrival $F_j=\pi C^j\mathbf 1$ and hence $B_n=\pi(C-qI)^n\mathbf 1$. Subtraction here is analysis of run lengths. No signed transition is executed.

On a flat the integrand is $(a_f-q)^n$. On a varying state it is $q^n\prod_{j=0}^{n-1}c(S^jx)$. Thus $B_L=E_\pi W$ and $B_{2L}=E_\pi W^2$, where

$$
W(x)=
\begin{cases}
(a_f-q)^L &\text{on flat }f,\\
q^L &\text{if every application pivots on this active trajectory},\\
0 &\text{on any other active trajectory}.
\end{cases}
$$

The positive factorization forces $W$ constant and nonzero at every state. Varying states exist, so this constant is $q^L$. Every varying state pivots. On a flat $|a_f-q|=q$ and positivity excludes zero, giving $a_f=2q=b$. Normalization sets the rate. Conversely those conditions make $W\equiv q^L$. This proof needs neither a permutation nor a stationary held law.

For an involution the test reduces to $F_2=F_1^2$ together with $F_1\ne q$. Omitting nonzero signal lets the idle actuator pass at $a_f=1/302$, $b=2/302$. Its flags are independent at every horizon. More generally, any finite actuator with no perpetual pivots at those masses passes the zero factorization once $L$ is large enough, even if some calls succeed.

**Exact stability.** Put $\Delta=(B_{2L}-B_L^2)/q^{2L}$ and $z=B_L/q^L$. Whenever $z\ne0$ the fraction of active starting states by initial mass that eventually fail to pivot is at most $\Delta/z^2$, measured against the entire initial population. This follows by retaining just their terms in $\operatorname{Var}(W/q^L)$. If this bound is below the least active atom, every active word pivots. Now write $\pi_A$ for the initial active mass and $\pi_f$ for the mass on flat $f$. The independent-pair formula for variance gives

$$
\Delta\ \ge\ \pi_A\sum_f\pi_f\big[(a_f/q-1)^L-1\big]^2.
$$

For odd $L$, $|u-1|\le2|u^L-1|$ for $u\ge-1$, by considering negative and nonnegative $u$ separately. Hence $|a_f-b|\le2q\sqrt{\Delta/(\pi_A\pi_f)}$. These are bounds in exact transformed moments. Large powers of $1/q$ can make their recovery from samples ill-conditioned.

## 3. A sharp ten-tick test without knowing the active mass

Suppose instead that the observer knows the initial name and can measure the **joint flag distribution** at each name. Ask whether the flags through tick $n$ are independent Bernoulli trials with the same unknown parameter $s$ at every name. Also require at least one witnessed successful matched disagreement. The latter can be a separate existence check on the admitted inputs. This test never asks for the value of $q$.

**Theorem.** If one varying name has fewer than $2^n$ possible initial states, these requirements are equivalent to the unrestricted optimum. On the unaugmented 512-word banks, **ten ticks suffice and nine can fail**. The sharpness concerns this test on the class of prescribed permutations, with no additional restriction on their internal implementation.

For the proof fix a varying name. Let $D_j$ be the joint law of the first $j$ bits $c(x),c(Sx),\ldots$ under the conditional initial law, with $D_0(\emptyset)=1$. These bits are consulted only at calls. For a binary flag string $y$ of length $n$, put $v(0)=1-2q$ and $v(1)=q$. Summing according to the set $J$ of call times gives

$$
\Pr(Y_{1:n}=y\mid\text{name})
=\sum_{J\subseteq\{1,\ldots,n\}}
q^{|J|}\prod_{t\notin J}v(y_t)\ D_{|J|}(y|_J).
$$

This holds because the conditional call probability is always $q$, and the intervening noncalls hold the state. The full set contributes $q^n D_n(y)$. Every other term is determined at shorter lengths. Induction therefore recovers $D_n$ uniquely at the given $q$.

The one-tick equation gives $r=s/q-1\in[0,1]$. If the consumed bits were independent Bernoulli trials of parameter $r$, the displayed sum would give independent flags of parameter $s$. By uniqueness this must be the actual law of the first $n$ bits. The correction witness and full support give $r>0$. If $r<1$, all $2^n$ bit strings occur at each varying name, impossible on the stated smaller name because each initial state determines only one string. Thus $r=1$. Full support forces every active application to pivot, so $s=b$ and all flat masses equal $b$. Conversely a perfect actuator at equal name masses has a flag equal to the name-match bit throughout, and a successful correction is possible.

### A permutation that hides its failures for nine ticks

Use $a_f=3/890$, $b=4/890$, and start the receiver on the same population as the sender. The ratio per flat to per active word is 384. Let $k\in\{2,\ldots,9\}$. Take a cyclic binary de Bruijn word of order $k$ as the list of pivot decisions. Every length-$k$ block occurs once. Integrate the decisions by flipping the sign at precisely its ones. The parity closes because there are $2^{k-1}$ ones.

For $k\le8$, pair that cycle with its sign complement and repeat the pair to fill each bank. At $k=9$ the [explicit Euler tour](runs.py) integrates to exactly 256 signs of each kind, so a single cycle fits each bank. Assign actual twelve-bit words of each sign at the fixed visible triple to the corresponding slots. Advance one slot on every call. Preserve all flats. This gives a record-preserving permutation and preserves the fair conditional word law. It uses the granted class of prescribed maps. It makes no claim that a single F18 turn or a fixed F19 braid could implement that permutation.

From uniform phase the first $k$ decisions consumed are independent fair bits. The flags are therefore independent with probability $q(1+1/2)=3/890$ on every name through tick $k$, yet half of active states fail to pivot. At tick $k+1$ a run of $k+1$ pivoting calls is impossible, since a run of $k$ ones occurs only once in the cycle. In the all-success probability only the all-call term differs from the independent comparison. Thus

$$
(3/890)^{k+1}-F_{k+1}
=8b(q/2)^{k+1}=\frac{32}{890^{k+2}} .
$$

The [exact computation](runs.log) tests all 4,096 words, then every flag string via integer path propagation on the phase quotient. An independent recursion checks the transformed run moments. For any fixed shorter test an additional private phase register can enlarge the banks so that complementary cycles of the required order fit. A bound on persistent memory matters.

## 4. What hidden-return can tell us about the law

In the [hidden-return experiment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d412c188ebbf05616f29aebd6e2b5ac403a3c130/new/hidden-return/CYCLES.md#L5-L19), the joint masses, both margins and the available gates are supplied. The [reuse and gate identities](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d412c188ebbf05616f29aebd6e2b5ac403a3c130/new/hidden-return/proof/Return.lean#L19-L63) separate pathwise recovery from count arithmetic. We can specialize the same measurement question to the packet without adopting any example prior.

With arbitrary positive name masses $p_i$ write $m_i=E[X\mid i]$, $\mu=EX$, $U=E[1-m_i^2]$, $V=\operatorname{Var}(m_i)$. In the name-sign table $w_{ix}=p_i(1+xm_i)/2$ the support has 302 edges, 294 name vertices and two sign vertices. It is connected. If both margins alone are given, the [cycle count](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d412c188ebbf05616f29aebd6e2b5ac403a3c130/new/hidden-return/CYCLES.md#L21-L35) gives $302-296+1=7$ undetermined directions. Indeed change the two cells at one active name by $(\epsilon,-\epsilon)$ and compensate on a fixed eighth name, independently for each of the first seven. Around the balanced table a vector of such changes with $\sum_i\epsilon_i=0$ lowers $U$ by $4\sum_i\epsilon_i^2/p_i$. Conditional sign fairness already forbids every such perturbation. It still does not choose the row masses.

There is a second connection to the [conditional averaging product](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d412c188ebbf05616f29aebd6e2b5ac403a3c130/new/hidden-return/experiment.py#L54-L73). Compose conditional expectations from records to signs and back. On records this gives

$$
K_{ij}=\sum_{x=\pm1}\frac{w_{ix}w_{jx}}{p_i\Pr(X=x)}
=p_j\left[1+\frac{(m_i-\mu)(m_j-\mu)}{1-\mu^2}\right].
$$

The constant vector and $m-\mu$ are orthogonal in $L^2(p)$. Their eigenvalues are $1$ and $\lambda=V/(1-\mu^2)$ respectively when the latter vector is nonzero. The orthogonal complement is killed. In particular for $n\ge1$,

$$
K^n_{ij}=p_j\left[1+\lambda^{n-1}
\frac{(m_i-\mu)(m_j-\mu)}{1-\mu^2}\right].
$$

With $U>0$, $\lambda<1$ and every row converges to $p$. The reverse product on signs is $\lambda I+(1-\lambda)\mathbf 1\Pr(X=\cdot)$. These are projection identities for **each** law. Only when independent conditional redrawing is explicitly authorized can a product be read as one tick of a stochastic process. Such a clock recovers the particular prior used to build it. It supplies no principle selecting that prior.

The [December return](../fork/README.md#inverting-the-return-on-the-same-law) gives $M=(1-V)/2$ and $Z=U^2/4$ on its own independent conditional preparation. Thus the same pair recovers $\lambda=(1-2M)/(1-2M+2\sqrt Z)$ when the comparison is nonconstant. At the crossing $\lambda=35/39$. A redraw of the sign conditional on the record changes it with probability $U/2=2/147$ at stationarity. The prescribed perfect intervention changes it with probability $U=4/147$. The quarter turn $JT$ acts on the minimal comparison plane. These three operations have distinct signatures.

Finally, alter two positive flats from $1/294,1/294$ to $1/588,3/588$. This preserves the three totals of the bias classes $+1,-1,0$. It preserves the entire sign product, $M,Z,\lambda$, and every law of the repeated sign chain from equilibrium. The perfect actuator's worst service probability nevertheless falls to $1/588$. The labeled record kernel sees the change. Its sign projection alone cannot certify blind service.

## 5. Verification boundary

These are written proofs. Run `python3 -I runs.py | diff -u runs.log -` here with Python 3.12.14. Only the standard library is used. The script checks the cycle constructions, run counterexamples and projection identities for the displayed examples using integers and fractions. The same-sign classes in the projection check are grouped by bias and individual mass, so each class has a constant kernel row. No archived executable or hidden-return probability table is needed.
