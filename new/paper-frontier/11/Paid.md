# C · The paid parity theorem

## What success means

There are two supported installations, rank six and rank eight, with independent E/U choices $a,b$. Commission both before the interruption. **Both the actual commissioning verdict and its later recovery must be right.** A wrong initial verdict cannot be retroactively repaired by a lucky read. This is a reusable service with an initial duty. We also give the finite procedure for a final-answer-only duty below.

The first stage uses A's approved calls to commit a classical pair of estimates. Only this pair may drive the physical writer. For each copy use the [six-unit table of 10 A](../10/Borrow.md). In right-wall bin distances take $D_0=(3,1)+(2,0)-(2,1)-(3,0)$ as a signed table and $D_1=W(3,1)$ from [09 D](../09/Construction.md). A zero selects the negative part, a one the positive. Sum the two selected parts and divide by six. This is the minimal common-margin mass for the two parity duties when one increment is a fixed one-wall order-eight trade, by 10 A. Pay the controlled writer, empty registers and independent source copies. The writer has no channel for private confidence, timing or controller state.

On the actual path, later even ages reveal a binary experiment on the committed first bit alone. Odd ages do the same for the second. The schedule offers one parity, announced **after** storage, and any allowed addresses on it. One draw is one authenticated binary cumulative read on one independent walk at its commanded absolute age. Ages cannot be reset after the wait. A parallel prepaid implementation makes $N$ copies, evolves them from the common epoch, and chooses among available ages and sensors on distinct copies. If choices cannot be issued before the commanded tick, the causal scheduling restriction must be added. The fixed-age feedback example requires gated access to successive independent replicas of that age, e.g. held at that tick. It cannot be run by reading the same particle repeatedly. A sealed reservoir of addressable draws is a physical resource. No outcome from an unrequested age is exposed.

Count the protected payload as dimension $d$, and **all** surviving receiver storage as dimension $D$. Arbitrary payload references must be returned exactly on every allowed procedure, even on a decision error. No free public seed persists across the cut. The only post-cut inputs are this memory, the offered branch, a public program, fresh independent randomness and workspace, and the authorized responses. Commissioning and read noise can be adversarial within their conditional contracts. The model permits independent policies for each world and stage. The guaranteed success is the worst over worlds, branches and policies. We price a single interruption. At the writing cut the irreversible placement, the commission output and any discarded logs must be outside subsequent receiver access.

## Theorem 3 · When the exact product law holds

Write $R_i(N)$ for the minimax **error** in the fresh binary experiment on parity $i$ alone, with all its address, clock and precision restrictions, and $R=\max_i R_i$. Let each bank have a fixed odd accepted-call allowance $q_j$ and conditional flip bound $p_j<1/2$. Define
$$
 G_j=\Pr\{\operatorname{Bin}(q_j,p_j)<q_j/2\},\qquad G=G_6G_8.
$$
Require success of both stages as above. For $D=2d$, classical **or quantum**, the exact optimal success is
$$
 \boxed{G(1-R)}
$$
if some hardest branch has a least favorable visible-bit prior $\pi$ with $p_{\rm visible}\le\pi(0)\le1-p_{\rm visible}$. This includes $R\ge p_{\rm visible}$ because guessing the more likely bit bounds any Bayes error. It includes any interior reliability regime with the stated prior test, which is directly checkable on a finite menu. With adversarially bounded *counts* of flips, replace $G$ by one whenever $q_j\ge2t_j+1$, with no prior condition. Below that call count an adversary can keep both values possible by splitting disagreements, ruling out success above half.

*Proof.* Query $(3,1,4)$, retain an odd majority at each bank and write those results. The probability of both majorities correct is at least $G$ by coupling all flips with independent uniforms, including when the prior history affects the channel. Store just their XOR beside the untouched payload. Each post-cut binary optimum followed by XOR succeeds conditionally with probability at least $1-R$.

For the converse use independent binary symmetric channels at the two caps and honest contacts. Any informative call on a bank gives a calibrated copy of its bit up to known complement. An uninformative call can be simulated. Therefore the entire pre-cut controller can be simulated from two complete independent noisy strings of lengths $q_j$. Adaptivity and a quantum computer cannot improve the Bayes optimum on those classical strings. Choose the hardest branch, the least favorable prior on its visible bit $s$ and conditional response policies, and a fair independent hidden bit $h$. Majority is maximum posterior on the hidden string and also on the visible string. Indeed the least nonunit likelihood ratio for odd length is $(1-p)/p$ or its reciprocal. Thus the prior average of commissioning success $g_{sh}$ is at most $G$. The same argument covers $p=0$ by direct observation.

Let $c_{sh}$ be recovery success conditional on a correct commit, averaged over the chosen response policy for $s$. If a commit probability vanishes the worst success is already zero. Otherwise each conditional stored density for a maximally mixed payload is bounded by $I/d$. Conditioning here is on the classical verdict before recovery. Exact payload preservation forces every positive-probability subchannel followed by recovery to be a scalar identity channel, by extremality of the identity Choi ray. The conditioning probability is payload independent. Equivalently use the orthogonal-isometry decomposition of [10 A](../10/Borrow.md). The future response law conditional on a correct commit depends only on $s$. Its random policy is not available to the encoder.

For a terminal public path and guess remove the response probabilities from the receiver effect. Bounding the stored density by $I/d$, summing $h$ with weight $1/2$ and maximizing the remaining prior-weighted likelihood over $s$ bounds the average of $c_{sh}$ by $1-R$. This is the ordinary binary Bayes decision with request strategy simulated on $I/(2d)$, including any internal measurement history. Thus separately
$$
 {\mathbb E} g\le G,\qquad {\mathbb E} c\le1-R .
$$
An average of products would not give the result. Instead the minimum of the products is bounded by their weighted geometric mean, at most $({\mathbb E}g)({\mathbb E}c)$ by Jensen twice. This proves equality. The proof allows a controller that trades errors between different messages and both stages.

For a prescribed failure ceiling $\delta$ in this regime the exact budget test is $G\ge1-\delta$ and
$$ R(N)\le 1-(1-\delta)/G . $$
At equality in the first condition the second demands zero error. Account for $q_j+f_j$ attempts per bank, two diagnostics per attempt on the two-choice promise, $6j$ turn slots each, then $N$ actual independently prepared copies. Choose among allowed odd allocations by maximizing $G$ under the physical costs whenever the prior condition holds throughout. If either parity can disappear entirely, its $R_i$ is $1/2$.

With zero supplementary bits ($D=d$), an unobserved fair bit remains unknown even after seeing the visible value, so joint worst success cannot exceed $1/2$. For these odd caps the same prior proof under a uniform pair bounds success by $G/2$ with no memory of the decision. When the visible bit is noisy, the stronger exact no-memory formula under the same least favorable prior condition is $G(1-R)/2$. The upper bound uses the same trace calculation on $I/d$ with the factor $1/2$ left over. Guessing the other bit fairly attains it. With two retained bits ($D=4d$) storing both commits attains $G$ without any subsequent observation, optimal by the uniform prior. These are the whole-bit thresholds. An extra coherent level is a separate resource as in [10 A](../10/Borrow.md). In particular storing the two committed bits in a tetrahedral ensemble at $3d$ attains $3G/4$ without draws, sharp for that blind setting by the same trace and geometric-mean argument. We make no interpolation claim for arbitrary coherent dimension and informative future observations.

## Theorem 4 · General paid classical frontier

The following gives a finite sharp test for any hard budget of calls, including interleaved adaptive quotas, and any finite conditional interval menus. It avoids assuming an odd quota or a common supporting prior. For a deterministic supplementary bit of the committed pair beside an untouched payload and target success $\tau>1/2$, define

* $\mathcal G$, the achievable downward-closed vector of four correct commissioning probabilities under allowed controller trees, costs and scalar error policies.
* $\mathcal H_{i,z}$, the downward-closed binary correct-probability region under the future budget for branch $i$ and retained XOR $z$. Its two coordinates correspond to the visible value. Only appropriate legal depths are admitted.

Then the exact test is feasibility of
$$
 g\in\mathcal G,\quad c_{i,z}\in\mathcal H_{i,z},\qquad
 g_{ab}\ c_{i,a\oplus b}(s_i)\ \ge\ \tau
 \quad\text{for each }a,b,i,\quad(s_0,s_1)=(a,b).
$$
Each region is a rational polytope for rational data. The positive product constraints are convex after taking the sum of the logarithms. Equivalently use rotated quadratic cones or exact real quantifier elimination. This is a decision procedure even for a schedule in which capacities depend on time. If unspent resources themselves survive observably, their state must be included in the retained alphabet. The formula uses fixed stage reservations.

*Proof.* In every row and every column of the two-by-two array, equal retained bits give identical experiments on one branch. The sum of the two conditional success probabilities is at most one under a common response law. Hence the two entries must differ. The only binary encoders are XOR and its complement, as checked by [10 Cut](../10/Cut.lean). After the commit and the cut, the only remaining choice is a separate binary procedure for each branch and state. Nature can attain each worst pre-cut conditional success and then the worst compatible post-cut conditional success. This proves both directions. Each stated polytope is the projection of mixed strategies over finitely many programs with one family of linear inequalities for each pure endpoint policy. Conditional intervals suffice because probabilities are separately affine on the histories.

**Arbitrary randomized classical memory.** There is a more expensive exact test with no deterministic-encoder restriction. It also handles the final-answer-only task, where assuming that both answers must be right would overcharge. Enumerate feasible pure pre-cut programs $j$ and pure post-cut programs $k$ with the permitted memory states. For each world $w$, branch $i$ and allowed extreme adversarial policy $e$, compute $P_{wiejk}$ by summing path probabilities, counting the required answer events. Use one policy on the whole observation history available to nature. Supply the post-cut program only its retained state. The exact feasibility test is
$$
 \alpha,\beta\text{ probability vectors},\qquad
 \sum_{j,k}\alpha_j\beta_k P_{wiejk}\ge\tau\quad\text{for every }w,i,e.
$$
Separate choices of programs use independent fresh coins. Any correlation intended to survive the cut must be encoded in the state. The post-cut pure program can prescribe actions for every state and branch. One can also impose zero payload error by excluding positive mass on any pair of programs with a reachable payload error. This proves the test by pre-sampling each stage's private randomness, without giving nature those hidden coins. These finite polynomial inequalities are decidable for rational data. Their size can be prohibitive. A mixed encoding need not satisfy the deterministic coloring argument.

## Why optimizing the two stages separately can fail

Use the six-bin experiment in D at 44 draws, three accepted rank-six calls and **two** rank-eight calls, common $p=0.03$. With a fair tie at eight, the two isolated optima give success 0.5463821442. The isolated commissioning bound follows from a uniform prior and the two binary symmetric strings, including random ties. Instead choose zero in a tied rank-eight vote with probability 0.55. Conditional on the correct first vote the two second-stage commissioning successes are $(1-p)(1\pm0.003)$ at the worst channel. The randomized threshold is monotone in the two reported votes. Use the two odd-branch rules from [the exact policy](feedback.json) with first mixing weight 0.6096843805, rounded here, and the even control from D. The weight equalizes the two paid odd successes. The even success still exceeds them. Joint success rises to **0.5465404504**. [Exact check](feedback.py) proves the strict improvement. This is a counterexample to multiplying the two independent optima in general. We claim a strict improvement in this even-quota example, without claiming this particular feasible point is globally best.

## If every source draw needs fresh paid acquisition

For a distinct interface, assume the retained XOR is correct, e.g. by B's bounded-error service. Suppose each independent delayed replica must itself be written from fresh authenticated E/U votes on the same true frames. No shared noisy estimate controls several replicas. Reserve an odd $l_j$ accepted calls on each bank **for each copy** before it starts. No individual vote leaks to the reader. For branch $j$ let $e_j=1-G_j(l_j)$ and let a read have true conditional probabilities $P_0<P_1$ after relabeling. The other vote drops out by parity. With additive probability drift $\eta$ the closest endpoints are
$$
 P_0+e_j(P_1-P_0)+\eta,\qquad
 P_1-e_j(P_1-P_0)-\eta.
$$
If these meet or cross, the intervals overlap. A conditional vote failure in $[0,e_j]$ and independent walk randomness give the formula by mixing, with both ends attainable by the symmetric channel and signed drift. This needs the conditional bounds at the actual requested address. If the copy is prepared before selection, no screening by hidden vote quality is allowed. Independent maximal vote errors and address-dependent drift realize the same worst experiment. With shared persistent noise that reuses one bad estimate for all draws this reasoning fails.

The exact minimax rule of 10 applies with the new intervals and $N(l_6+l_8)$ paid acceptances plus the initial acquisition and rejection budget. In particular the precision threshold becomes $(1-2e_j)\Delta_j>2\eta$. For a menu of such fresh operations at costs $c_a$ and nearest squared Hellinger scores $J_a$, fixed-risk optimal total work is of order $\min_{a:J_a>0}c_a/J_a$ in the branch. Repeat the maximizing rate, and truncate costs at the budget for the converse. At each node the drop of path affinity is half the local squared distance times the current prefix affinity. Summing with costs, the affinity-weighted work is at most the pathwise budget by arithmetic-geometric mean under the two laws. Thus a constant affinity drop requires the claimed work even with feedback. This price allows on-demand access at commanded age. With copies prepaid for an unknown parity, reserve both banks and a common stock. The exact finite controller must respect that stock.
