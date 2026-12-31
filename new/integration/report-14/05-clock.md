# 05 · A paid clock for an actual encounter

[Origin 38](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b8dcd68c/new/relational-origin/REPORT-38.md) separates recurrence on a move graph from identifying its operands. [Origin 39 §4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b8dcd68c/new/relational-origin/REPORT-39.md) asks for permanent completion. Here is a second application of (1) with a different optimum from the three arms. We obtain an exact weighted divisibility game, including its converse for arbitrary private mixtures, and a sharp finite quantum separation.

## Actual-step interface

A genuine step advances on a cycle of $l$ observable phases with one required event per step. A trusted source delivers exactly one common letter per actual advance, beginning at a known initial phase. No bypass, clock value, other record, timing observation, released answer or reset. Retain phase exactly at every age forever. At the one terminal stop, also predict whether **all** events have happened since preparation, with worst error at most $\eta$ through age $T$. This means age at least $l$. The judgment is about the declared steps. If a bypass can emit exactly the same letter on a non-event, the opposite occurrence answers with identical logs are already a two-row impossibility. Replacing one genuine event by a spoof during the first tour suffices at age $l$.

### Theorem 14.6 · Exact phase reduction and weighted divisibility

Let $K=\lfloor T/l\rfloor$. Write $s(K,\eta)$ for the least size of a one-command device distinguishing time zero from times $1,\ldots,K$ with worst error $\eta$. In either model the price is exactly
$$
                        l\,s(K,\eta).
$$
Here arbitrary private mixed blanks and a common terminal read are allowed on both sides. The permutation model has the following complete formula for $K\ge1$,
$$
 \begin{aligned}
 \tau(S)&=\min_{\lambda\in\Delta(S)}\max_{1\le k\le K}
                   \sum_{j\in S:j\mid k}\lambda_j
        =\max_{\nu\in\Delta([K])}\min_{j\in S}\sum_{k:j\mid k}\nu_k,\\
 s_C(K,\eta)&=\min_{\varnothing\ne S\subseteq[ K+1 ]}
              \left\{\sum_{j\in S} j:\frac{\tau(S)}{1+\tau(S)}\le\eta\right\}.
 \end{aligned} \tag{7}
$$
The empty horizon $K=0$ costs one per phase. For $\eta<1/2$ a deterministic point blank needs $K+1$ points per phase even if its read is randomized.

**Proof.** The supports over all ages of a given phase span a sector. These $l$ sectors are orthogonal. The common step sends each into the next, so their dimensions are equal and the inclusions onto. The return map after $l$ steps on the first sector must solve the $K$-test. Conversely use $l$ copies of that device, move between equal coordinates and apply its update exactly on wrap. At age $kl+i$, $0\le i<l$, the logical time is $k$. This proves both directions, including payment for the phase.

Decompose a permutation on the return sector into cycles. On length $j$ let $\alpha_j$ be the **total contribution** to the probability of reporting unfinished at zero from all cycles of that length. These are nonnegative and sum to $a\ge1-\eta$. At positive time $k$ every cycle with $j\mid k$ contributes exactly its original amount. All other contributions are nonnegative. For $a>0$ take $\lambda_j=\alpha_j/a$. Thus $\eta\ge a\,\tau(S)$, where repetitions cannot help. A cycle exceeding $K$ already spends $K+1$, which buys exact service. Conversely prepare one marked point in each chosen cycle with mixture weights $\lambda$. Report unfinished only on the marked points and there with probability $1/(1+\tau)$. This attains the displayed error. All cycle points are charged. The second formula for $\tau$ is finite minimax. The matching adversary places mass $\tau/(1+\tau)$ on zero and the remainder on positive multiples drawn using $\nu$. The average error is at least that mass since the positive-time error averages at least $a\tau$. For a single prepared point a shorter period repeats zero at a required opposite stop. This proves (7).

**Finite replay.** For $1\le K\le12$, [clock.py](clock.py) checks [274 distinct support trials](certificates/clocks.json) with total length at most $K$. Every such support is covered by divisors of one or two times through $K$. One time forces error $1/2$. Two times with equal conditional weights force at least $1/3$. Whenever an improvement is possible, a least-cost support escaping a single time is a pair of periods whose least common multiple exceeds $K$. Equal mixture gives error $1/3$. Thus below $1/3$ the full $K+1$ is needed on this range. For $K=10$ periods 3 and 4 cost seven and attain $1/3$. This prices 42 versus 66 points at the sixty-step six-phase example, depending on tolerance.

### An exact 18 versus 42

Take $l=6$, $36\le T\le41$, so $K=6$. Throughout
$$
           \frac{2}{11}\le\eta\le\frac14
$$
the exact prices are **18 quantum dimensions and 42 classical points**. With zero error both prices are 42.

* A permutation on at most six points has order at most six. This follows by enumerating the partitions of six, padding by fixed points. Its first positive return to the identity gives opposite demands on identical states. Seven points on a cycle suffice.
* On a qubit the return unitary acts on a Bloch vector by rotation. Among the first seven relative angles, including age zero, two have circular separation at most $2\pi/7$. Their positive index difference is at most six. At that return time the trace distance to the initial density is at most $\sin(\pi/7)<1/2$, including mixed blanks. Any successful read would require distance at least $1-2\eta\ge1/2$. A one-dimensional model is included by padding.
* In dimension three start with equal amplitudes on exponents $0,1,3$ of a seventh root of unity and apply their diagonal phases on wrap. These exponents have each nonzero ordered difference exactly once. At positive powers one through six the squared return overlap is $(3-1)/9=2/9$. Use $(9/11)$ times the initial-ray projection for unfinished. Errors are exactly $2/11$ both at zero and later. This is the small cyclic difference set of [04 §02](../report-04/02-clocks.md) with a balanced binary test. The construction does not establish optimal error within three dimensions.
* At zero error, if $i<j\le K$ the two states at those ages of the return map have the same distinguishability as zero and $j-i$. Hence their supports are orthogonal. This costs $K+1$ per phase.

The three-arm optimum does **not** price every genuine all-word test. The truth here is a threshold on a tally, and each independent case of Chapter 02 instead generates its own parity character.

## Fixed precision and long horizons

For fixed $l$ and $0<\eta<1/2$, as $T\to\infty$ the prices in dimension are
$$
 \Theta_\eta(l\log K)\quad\text{quantum},\qquad
 \Theta_\eta\left(l\frac{\log^2 K}{\log\log K}\right)\quad\text{classical with private mixtures}.
$$
These orders follow from [04 §§01–02](../report-04/01-collision.md) after the exact phase reduction. For clarity, among $M^{s-1}+1$ powers of the return unitary two lie in the same boxes of relative eigenangles of width $2\pi/M$. The intervening power differs from a scalar by at most $2\pi/M$ in operator norm. Trace distance is at most this large. Choose $2\pi/M<1-2\eta$. Consequently $K<M^{s-1}$. Conversely sample $s$ exponents uniformly and independently modulo $K+1$ at **design time**. For each positive power through $K$ the mean of the corresponding phases has squared modulus at most $\eta$ except with probability at most $4\exp(-s\eta/4)$ by the two real Hoeffding bounds. A union bound gives a single fixed list of logarithmic size. Use uniform amplitudes, diagonal phase update and initial-ray read. No seed is kept for the design choice.

Classically the permutation order must exceed $K$. Landau's bound $\log g(s)\sim\sqrt{s\log s}$ gives the lower order. Use all prime lengths in $[x,2x]$, $x=C_\eta\log K$. By the prime number theorem there are asymptotically $x/\log x$ such primes. Each $k\le K$ is divisible by at most $\log K/\log x$ of them, so uniform weights in (7) work for large enough $C_\eta$. This proves the upper order. Unbounded permanent accuracy with any positive advantage is impossible at fixed dimension. The same asymptotic orders **for fixed $l$** hold with arbitrary starting phase supplied through a preparation port. One fixed start gives the lower bound. At most $l$ paid copies with relabeled phase and initial sector selected by that actual port give the upper bound. The precise finite 18/42 claim uses the known start only.

## Other interfaces at the same cut

[Blueprint 13](https://github.com/WILLxORxBILLY/obelisk-everything/blob/431045e0/new/blueprint-reference/CONSUMER.md) gives a profile-only handoff to a fixed installed consumer. The handle enters an actual slot with 63 wired sites. The 64 requested reference classes including off need six logical bits. Requiring both submitted lifts back distinguishes twice as many inputs. The 57 optimal scalar products for simultaneous one-hot indicators count gates. Neither scalar count is the price for authenticating which transition really took place.

[Entropy's causal budget](https://github.com/WILLxORxBILLY/obelisk-everything/blob/391b4079/new/entropy-geometric-frontier-20261228/receipt/Budget.md) charges the observable choice kernel. Under a declared sampling law, with $V$ the recipient's view, $A$ the disclosed choice including delays and addresses, and $Y$ the response, the gain is $I(\Theta;A\mid V)+I(\Theta;Y\mid V,A)$. The first term vanishes for a choice drawn solely from that view with fresh independent randomness. If a private controller discloses its law-dependent skipped index, the recipient's conditioning data have changed. Even a zero merger loss at one law can fail after hiding earlier evidence, as in [conditional closure](https://github.com/WILLxORxBILLY/obelisk-everything/blob/391b4079/new/entropy-geometric-frontier-20261228/receipt/Closure.md). This is why (1) starts with actual preparations and the full declared information pattern. [Updated peer snapshot](refresh.tsv).
