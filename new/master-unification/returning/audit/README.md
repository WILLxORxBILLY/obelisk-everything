# What one uninterrupted return log can certify

[Native derivation](audit.py) · [Issued banks](data) · [Exact replay](audit.log) · [Lean components](Audit.lean) · [Dependency edges](graph.json)

A return symbol shared by every suffix and a chain of pairwise shared symbols price two different physical tests. At a quarter per required incidence, the worst passive 95% budgets on 16 labels are **365** and **405** returns respectively. The ordered path attaining the second bound has no all-label symbol. Genuine intervention on the installed label reduces its 405 to **118**. The statistical conclusions below refer to a specified channel, not to an unseen copy of the raw readings.

## 1. Native question and repairs

Start with the [December register](../../native/README.md) and [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190). The primitive comparison of otherness and the charged positive productions give [VIII's two sensor tables](../../reset/SENSOR.md). We run the pinned CycleE, CycleU and Restore through the historical reader. On the actual terminal comparisons ask for the missing distinction between an attained four-sign suffix and a requested one. Cases are all 256 ordered pairs per chart. The reader computes the four relative bits by otherness. All four cover the required action, deleting any one leaves a collision. The four binary comparisons are minimal since the required translation takes sixteen values. The returned terminal tables select a grade implemented as the square of each of two positive actors in succession. Both charts realize all ordered label transfers, up to ray phase. No minimum pulse count is claimed.

For the next question take the attained labels in order. Choose a path of adjacent pairs, one private return symbol per edge shared by its two ends. Alternatively choose one common symbol. Allow additional private row symbols. The positive support and each single incidence deletion are admitted. Test whether the label graph remains connected, or whether some symbol covers every row, respectively. In both banks a single report set to one leaves the target free. The reader constructs the successive binary products by change, verifies coverage and refutes each deletion. Thus 30 and 16 incidence bits are individually necessary in these banks. A shared symbol may cover many edges elsewhere. The graph and physical detector menu are choices. The reader computes comparison, coverage, force and closure on finite banks. The host supplies candidate continuations and computes the graph targets. The following minimax proofs extend the collisions beyond these banks.

**Physical contract.** Each completed call issues VIII's eight reads and 49 positive turns in place, including when the initial carrier may depend on arbitrary prior events. The calibrated Lüders law gives a fresh uniform suffix Y on d=16 labels conditional on the full earlier history. A finite classical Z follows with conditional law W(z|Y), the same fresh channel each time. P(i,z)=W(z|i)/d. The audit sees the true pair in an outward log that cannot feed back. Only Z can return under this designation. A simultaneous hidden copy of Y defeats any inference to total leakage. Unaccounted substitution, erasure, detector changes and uninstalled actions invalidate this contract. The experiment does not derive the measurement law, continued eligibility, clean disposal of old records or absence of those extra wires from charge. No deterministic stopping follows. At a fixed budget we can report success by that many calls, with the probability guarantees conditional on an exogenously runnable protocol. Postselecting histories that lasted long enough can bias fixed-budget claims.

## 2. Exact cut distance and finite inference

For a nonnegative table u with labels as rows and return symbols as columns define

    D(u) = min over nontrivial label cuts A of Σ_z min(u(A,z),u(Aᶜ,z))
    C(u) = Σ_z min_i u(i,z)
    M = D(P),   G = C(P).

Two labels are joined if a symbol has positive mass at both. M>0 exactly when that graph is connected, since every cut must be crossed. G>0 exactly when there is a symbol common to all labels. C≤D. With counts c on one history, positivity forces the corresponding population statement, almost surely. This is the strongest zero-error inference from the pairs alone over unrestricted fixed channels with spare private symbols. Otherwise a channel supported on just the observations plus private symbols to complete empty rows realizes the log with positive probability and fails the statement. A strictly positive completion realizes it too. This latter ambiguity assumes an alphabet large enough to allow the negative instance.

D(c) is the exact minimum number of returned symbols to substitute to make the observed graph disconnected. Fix a cut, assign each symbol to the side with more observations, and replace every minority occurrence by a private symbol on its side. Any disconnection requires at least that many changes on its cut. For C(c), forbid one minimizing row at every symbol and replace its occurrences by private outputs, again necessary and sufficient. Here spare symbols are allowed and d≥2. Equivalently both costs minimize a count of contradictions with a fixed candidate explanation of failure. One changed observation shifts either cost by at most one. Thus a budget of b malicious substitutions requires an observed cost strictly greater than b to force success. Equality admits the repaired countermodel. To guarantee this trigger against b changes, a clean count above 2b suffices and is necessary for robustness, by applying an initial segment of a cheapest repair.

For either cost T, the null T(P)≤a gives at fixed n

    Pr[T(c) ≥ r] ≤ Pr[Binomial(n,a) ≥ r].

Indeed the *true* minimizing classifier (cut and side for every symbol, or excluded row per symbol) has contradiction probability at most a and the observed minimum is bounded above by its count. No penalty for searching cuts or symbols is needed. Even without independence the bound holds if a single classifier has conditional contradiction probability ≤a at each call, by induction comparing the remaining tail with the binomial recursion. Use r−b under b substitutions. Invert the tail for a one-sided confidence bound. Repeated peeks require spending error across looks or a sequential procedure. A switch of classifiers is substantive. Alternating disjoint pair partitions 01|23 and 02|13, with symbol names tagged by phase, yields connected accumulated support although each phase has a disconnecting cut.

A weighted bipartite graph on rows and symbols with edge weights c realizes D exactly. For fixed row sides, minimizing over symbol sides chooses each majority independently. Take the minimum of d−1 ordinary minimum-cut values separating row zero from one other row. Thus even variable d admits polynomial time. C is linear in table size. Store O(d|Z| log(n+1)) bits in the dense count model, plus symbol identities and any retained provenance. The replay independently checks all 32,767 unoriented nontrivial cuts of the path.

## 3. Sharp conversion to a spectral guarantee

Consider the particular classical transition which sends a label through W and resamples a label from its posterior for a uniform prior. Its kernel is

    Hᵢⱼ = Σ_z W(z|i) W(z|j) / Σ_k W(z|k),

omitting zero columns. It is symmetric stochastic and positive semidefinite by its Gram expression. Its gap obeys

    1 − λ₂(H) ≥ d M (1 − cos(π/d)).

For a cut write a,b for each column's two side sums of W. The cross flow is Σ ab/(a+b) ≥ Σ min(a,b)/2 ≥ dM/2. Order any real test vector increasingly. Each pair's squared difference dominates the sum of squared consecutive increments between the pair, since the cross terms are nonnegative. The Dirichlet sum over unordered pairs weighted by H therefore dominates dM/2 times the sum of squared consecutive increments. On the path the latter is at least 2(1−cos(π/d)) times the squared norm after centering. Indeed substituting cos(kπ(j+1/2)/d), j=0,…,d−1, gives the d distinct path Laplacian eigenvalues 2−2cos(kπ/d), k=0,…,d−1. Rayleigh minimization proves the claim.

Give each adjacent pair a separate symbol of probability p at each endpoint, with the remaining mass private, 0<p≤1/2. Then M=p/d and H=I−pL_path/2, attaining the bound for the entire stated interval. For d≥3 one has G=0. This proves a sharp constant and a separation. H is a specific resampling dynamics. No contraction of an arbitrary returning controller follows by renaming it H.

## 4. Acquisition law and exact worst histories in distribution

Suppose a fixed spanning tree has, for each edge, a fixed common symbol of conditional probability at least p at each endpoint, 0<p≤1/2. There are at most K=2d−2 distinct endpoint-symbol incidences to see. In the complete-column experiment suppose one fixed symbol has that floor on every row and take K=d. Knowledge of the witnesses is unnecessary for the passive test.

At fixed n the worst probability of reaching cost at least r≥1 is exactly the chance of collecting r of every one of K coupons in n independent draws with probability p/d per coupon and a blank otherwise. For the lower guarantee, thin every required incidence conditionally on the full past to probability p/d, then split blank mass to fill missing dummy coupons up to K. This coupling is possible since Kp/d≤1. These auxiliary draws have constant conditional law and thus are independent. The observed cost is at least the minimum required count. For equality use the path channel above, where cutting any single edge isolates its two endpoint counts from all other crossings. For the common test use the one shared symbol with probability p and private slack. Both costs then equal their minimum required count. For r=1 inclusion-exclusion gives

    Pr[success by n] = Σ_{j=0}^K (−1)^j binom(K,j) (1−jp/d)^n
    E[calls] = d H_K / p,    H_K = Σ_{j=1}^K 1/j.

For general r the probability is n! times the coefficient of x^n in

    exp((1−Kp/d)x) (exp(px/d) − Σ_{j=0}^{r−1} (px/d)^j / j!)^K.

This counts ordered draws by the multinomial formula. The floor bounds power. The actual certificate remains sound without the floor. Without any floor the weak bridge can have arbitrarily small probability, defeating every fixed budget uniformly. With positive slack there is still no sure finite deadline.

**Controlled alternative for r=1.** If the candidate witness design is known, install the desired row before the channel acts and collect its kᵢ distinct required symbols, row by row. Waiting with j missing takes stochastically at most a positive geometric wait of parameter jp by conditional survival multiplication. Conditional quantile coupling bounds total calls by a sum of independent such waits over rows and j=1,…,kᵢ. Each kᵢ≥1 and their sum is at most 2d−2 in the tree. If two counts differ by at least two, moving one from the larger to the smaller replaces one fast wait by a slower one. Balancing then filling to total 2d−2 gives the worst allocation, two rows of size one and d−2 of size two, feasible for p≤1/2. Its mean is (3d/2−1)/p. The path attains the entire law against any scheduling policy required to certify from observed support. Independent stacks of row outputs must each reach their own collection time regardless of interleaving. The common case similarly needs one per row with mean d/p. No optimality is claimed for unknown active designs.

At d=16 and p=1/4 the path's active mean is 92 calls. Exact 95% thresholds in the introduction use integer or rational recursions. Each active call can use the same eight reads and 49 pulses plus four correction pulses, after stock installation, and a controlled replacement of the sent label **before** W. Changing the retained ray alone cannot recall an earlier transmitted copy. Equality of controlled and passive W, the routing operation, symbol comparisons, causal evidence and outward log are additional physical costs. Tests of pass and any further score measurements cost extra. The count table does not reverse a dissipative read.

## 5. Anytime test with scores varying arbitrarily in the hidden past

On each passive call record also an actual pass bit. Write bₜ(i,z) for its conditional mean given the prior full history and that pair. The null requires that for every fully supported column in the tested set S, at each time and history, Σ_i bₜ(i,z) ≤ d−1. A missing row can be assigned score zero. Therefore

    Pr[fail, Z=z | past] ≥ min_i P(i,z).

This follows by pricing each conditional failure fraction at the smallest cell probability. Equality is possible by failing exactly on a fixed minimizing row q(z). Over all symbols the sharp conditional failure floor is G. If G is known, the all-pass probability by n is at most (1−G)^n, attained by this rule.

Even if W is unknown, fix S and 0<λ≤1 before observation. Let sᵢ𝓏 and fᵢ𝓏 count passes and failures and f𝓏 total failures per column. At any stopping time reject when

    E_n = ∏_{z∈S} min_i (1+λ)^{sᵢ𝓏} (1−λ)^{f𝓏−fᵢ𝓏} ≥ 1/δ

with 0^0=1. Under the null the probability of *ever* triggering is at most δ. Indeed the product of factors

    1 + λ 1[Z∈S] (1[Y=q(Z)] − 1[fail])

is a nonnegative supermartingale starting at one by the conditional bound. E_n is the pointwise minimum of these products over fixed maps q and is bounded by the true minimizing-row product. Stopping that latter product at its first crossing or at a finite horizon gives the bound by expectation, then let the horizon increase. E_n need not itself be a supermartingale. With only passes and λ=1 the statistic is 2 raised to the common-column count over S. One arm or the entire alphabet may be prespecified. To name an arm after search, allocate separate error budgets summing to δ.

A sharp small control illustrates the conservatism of the generic threshold. For two rows, one symbol and λ=1, *any* failure annihilates the statistic and crossing 2^r requires at least 2r passes for r a positive integer. Every conditional pass probability is at most 1/2 under this null. Before 2r calls the chance is zero, thereafter the worst chance of ever crossing is exactly 4^(−r). Pass only the first row on odd calls and only the second on even calls to attain it. The six-call adaptive recursion independently maximizes over the three vertices of the conditional score triangle after each observed history and recovers 1/16 at r=2.

The test challenges the null of no qualifying column throughout. A common time-independent physical upper envelope for bₜ transfers the conclusion to that envelope. A transient high score alone gives no future uniform lower bound. Uniform fresh rows, fixed W and faithful recording are indispensable to this argument. Predictable stopping of issuance can freeze the product but cannot force rejection.

## Verification and scope

Run `bash replay.sh /absolute/path/to/obelisk-lang` with Python 3, the historical reader from [native](../../native/README.md), the VIII Git object 3f829359d497667de3b06548daf57ab3d700f28b and Lean 4.36.0 on PATH. The script regenerates and compares seven positive banks and their opposites with two executions per polarity and hashed receipts. It checks the path kernel, cut histogram, exact waiting thresholds, three-row discrete score adversaries, 4,096 direct private replacement masks across 64 histories and the adaptive two-row stopping adversary. [Six Lean components](lean.log) cover the rational inequalities, substitution threshold and path crossing. Probabilistic, spectral and optimality arguments are written proofs. These are prospective acquisition laws. No physical run is claimed.

The methods use classical bipartite support connectivity as in Gács–Körner common information, ordinary cut minimization, the path Laplacian, coupon collection and Ville's maximal inequality. The specific transfer here is the matched pair of return criteria, observation and intervention budgets, extremizing detector channels, and hidden-history score test. Priority for the general tools is not claimed.
