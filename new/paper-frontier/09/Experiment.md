# C · A joint experiment with a physical address

Use the [source tick](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/PairFold.lean#L14-L44) and [07 A](../07-walk/Acquisition.md). The device assumptions below specialize the [Observer contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d505bd48c469712a4d82ab3dae94cb89f7db7517/new/observer-composition/REPORT-38.md#L13-L42) and [reusable quotient criterion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a45c65e21596bb06ee8af2ed6e516bdd6a617b8d/algorithm-20261223/ALGORITHM.md#L201-L213). They are additional resource choices.

## One interface and one optimization

There are $n$ bins and $m=n-1$ cuts. Install the leftmost $\lceil m/2\rceil$ physical cumulative detectors. Choose a single full-rank list $B$ of $r=m(m-1)/2$ distinct positive tick and cut addresses through deadline $T$. This rank requirement preserves continuous observability. The installation lower bound applies at deadline $m-1$ and is imposed here even with extra time. Public exact margins select repetition counts, at least one per address, in a fixed public order. Each trial prepares a fresh pair from the same table. A bound switch routes the actual commanded detector at the commanded time. Delivery is reliable. Each result is a bit with conditional probability in $[p-2^{-b},p+2^{-b}]\cap[0,1]$, $p$ the ideal probability. Even independent starts can have adversarial readout drift within that interval. The receiver reports a table with worst error at most $1/3$ and must be able to replay the entire observed bit string from final memory. A supplied clock and program, public margins, reversible permutations and output functions are available. Charge mutable transcript memory, starts and deadline separately. No bound on decoder gate count is assumed.

For two tables on the same fibre and one address, take the closest two Bernoulli parameters $u,v$ in their intervals, using equality on overlap. Define
$$
 J(B,b)=\min_{\text{distinct pair}}\max_{a\in B}
 [2-2\sqrt{uv}-2\sqrt{(1-u)(1-v)}],\qquad
 J_*(T,b)=\max_{B} J(B,b).
$$
The minimum includes all public fibres. A missing basis is infeasible.

**Joint law.** Feasibility requires $J_*>0$, equivalently some basis has uniform gap strictly greater than $2^{1-b}$. With this condition the optimal worst starts are
$$ N_*=\Theta_Q(r+1/J_*) .$$
At finite $b$ the exact minimum worst mutable transcript bits at that optimum is $N_*$. At fixed risk, sufficiently many bins and any constant slack in calibration relative to the guaranteed gap, [08 B–D](../08/Design.md) give simultaneously
$$
 T=\Theta_Q(n^2),\quad b=K(Q)\log_2 n+O_Q(1),\quad
 N_*=\Theta_Q(n^{2K(Q)}).
$$
At five these are eight precision powers in the gap and sixteen powers in starts and replay bits. The sequential tick cost has exponent eighteen. The [multiscale converse](../08/Lower.md) and [two-edge upper bound](../08/Upper.md) enter unchanged. In particular $o(n^2)$ loses constant-factor optimality, even allowing adaptive starts. The $n^2/\log n$ distinction for preserving exponents versus constants remains exactly as in [08 D](../08/Design.md).

For the lower bound choose the worst pair for the chosen basis and the closest allowed laws at every address. An overlap throughout permits identical histories. Otherwise the affinity of $N$ outcomes is at least $(1-J/2)^N$, forcing $\Omega(1/J)$ by the total variation bound (use at least one sample when $J$ is large). Also pay for all $r$ addresses. For sufficiency maximize $J$, then for every pair in the supplied fibre select a maximizing address. Test by the likelihood ratio for its two nearest parameters. It is a monotone count threshold. Under drift its error is bounded by the endpoint experiment by coupling each trial with a uniform variable. Each endpoint error is at most the affinity $(1-J/2)^l$ for $l$ repetitions, by summing the smaller likelihoods. A union bound over at most $\binom{Q!}{2}$ pairs gives the claimed rate. Choose the candidate winning every comparison when it exists. With slack in the gap, squared Hellinger is bounded below by squared residual gap. The hard pair for the reverse direction can always use zero drift.

Under finite $b$ every length-$N$ string can occur on each input by a choice of interior probabilities. Replay therefore requires $2^N$ states for that public program. XOR each incoming bit into its own initialized slot by a permutation. The clock permits undo in reverse order, re-emitting each stored bit and clearing its slot with that bit supplied to the inverse. Decoding is a function of the same slots. The bound charges neither external clock nor a copy exported to a recipient. A receiver required only to preserve future answers may use less space.

An exact, expensive finite optimization of $N_*$ is also possible. Search total starts increasingly, enumerate bases and positive allocations on every fibre, then enumerate deterministic decoders on bit strings. For each candidate and table propagate its zero-one error up the history tree by maximizing the affine expectation at the two interval endpoints at every node. This is exactly the allowed drift. All comparisons are rational. The upper bound supplies termination when feasible. This specifies the joint optimum without a separate independent minimization of resources. We compute the information objective below, not this exponential decoder search.

Without binding, even a perfect payload can fail. A switch silently stuck on a single address shared by the two inputs can produce identical laws under every command. On the padded witness the entire even-time record agrees. Redirection there defeats arbitrary repetition and any receiver memory. A typed refusal on detected mismatch gives safety, while guaranteed success still requires progress on every required address. No protocol for building the switch or a physical enactment is inferred.

## Six bins, five units

[Exact search](six.json) and [all basis comparison](joint.json) use all 106,754 unequal pairs within legal public fibres, with 3,964 distinct signed directions up to sign in the gap search. Tick four is earliest by dimension and achieves the all-time best gap $1/320$ by the [tail test](../08/finite.py). Thus ten fractional calibration bits are necessary and sufficient even with extra time. At four ticks exactly 14 of 66 lists are bases and twelve attain this gap. **Nine** maximize $J$ at ten bits. It is exactly
$$2-2(\sqrt{39463616512}+\sqrt{1236685750272})/1310720.$$
The gap-optimal basis in six.json gives only $1.42508\cdot10^{-6}$ versus $2.66988\cdot10^{-6}$ at the joint optimum. [Integer square-root enclosures](joint.py) separate the values and the winning radicals agree. These are exact optima for $J$ at this deadline. The minimizing number of starts need only agree within the proved factors.

Use zero-based basis 8. Read all three at ticks one and three, cuts 0 and 2 at tick two, cuts 1 and 2 at tick four. This one basis attains all three finite targets and contains the four native reads.

## From a cancellation to a reusable expression

[Compiler](native.py) converts positive and negative atoms to physical bins, pads both by $(0,0)$, enumerates the full nine-table triangular margin fibre, evolves positive masses and clears each probability denominator $5\cdot4^t$. The four columns are addressed $(3,1),(4,1),(3,2),(2,2)$. The [program](Trade.obl) proves mutual coverage with the table index. For the positive witness, take low if the first count is below 50 and high if the third exceeds 74. The integer data leave at least one count of clearance, exceeding ten-bit calibration error at tick three. On accurate estimates the same predicates apply. The external preprocessing is explicit and is not performed by the language.

[Native derive](native.json) refutes low alone on indices 4 and 7 and high alone on 0 and 4. Together they yield the one-change expression

    other(bit(0), change(read(0), other(read(1), bit(0))))

It is conjunction. See the [interpreter](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L2309-L2354). Reuse is legal on this preparation fibre with the same column semantics. For any finite separated fibre the same construction can threshold between separated intervals for every pair, and derive each desired predicate from the resulting bits by full coverage. For a reversible output append a fresh target bit and XOR in the derived answer, retaining the transcript. This cannot remove sampling error, certify origin or justify substituting another preparation. The [I/II control](../06/Walk.md) remains in force.
