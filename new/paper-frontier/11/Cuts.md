# D · An exact joint experiment

Use one of the two native frames per bank, a rank-six bit and a rank-eight bit. Protect a payload of dimension $d$ with total dimension $2d$ at the interruption. Count success of commissioning **and** later recovery. Use the six-unit table of C at six bins, ages 8 through 13, one offered parity, and cumulative detectors after bins $k=1,2,3$ counting from the left. Use the physical tick of [07](../07-walk/Acquisition.md). Binary replies have conditional probability drift at most $2^{-b}$ per address. Each accepted commissioning answer has conditional flip bound $1/10$. The pre-cut controller may choose which bank to query next. Hold eligibility, accounting, copy isolation and service as in A and C.

## Theorem 5 · Sharp paid thresholds

With $b=12$ and target joint success at least $2/3$, these are the exact minimum numbers of independent copies. Costs are reservations before additional rejections. Each accepted call includes the two linear diagnostics. Slot costs are multiples of twelve.

| Accepted cap | Diagnostic cap | Turn slots | Optimal fair-prior commissioning success | Minimum draws |
|---:|---:|---:|---:|---:|
| 7 | 14 | 276 | 0.96053040 | 5,311,801 |
| 7 | 14 | 300 | 0.97102800 | 4,875,629 |
| 8 | 16 | 312 | 0.97312752 | 4,792,249 |
| 8 | 16 | 324 | 0.97785144 | 4,609,153 |

The first row is unchanged with eight calls up to 288 slots. The second also holds with eight calls at 300, or seven calls with the slot cap removed. The last holds for any larger slot allowance at eight calls. The result applies to all programs with those caps, including randomized allocation, cut feedback and quantum storage. It prices clean attempts under the fixed linear service, with no informative timing or guard outputs. With an allowance of $f_j$ rejected attempts reserve another $2(f_6+f_8)$ checks and $36f_6+48f_8$ slots. For the lower bound one may exhaust those allowances on the respective first calls when the program must use both banks. We treat the allowances as separate retry reserves, unavailable for extra accepted calls.

At **eleven bits** all odd drift intervals overlap. Even a completely accurate commissioning stage cannot meet the target at $2d$ for any number of starts. At twelve bits **just the odd address $(t,k)=(9,2)$** survives. An optimal procedure repeats it. The even branch can use $(8,3)$. Thus the result is also a detector selection statement within the installed budget. For a single fixed detector, $k=2$ is necessary and sufficient at the displayed budgets. The even $k=2$ test also finishes with ample slack. The full continuous-rank duty, when requested separately, uses ten addresses on three installed cuts by [10 B](../10/Windows.md). It is not required to classify these four worlds.

## Proof of the crossing

**1. Optimize commissioning against a fair source.** Give nature independent symmetric bit flips at the cap. Any informative answer is a calibrated copy of its bank's bit. A noninformative query can be simulated by ignoring the copy. For the fair prior let $a,b'$ be signed vote imbalances, positive toward zero. The four likelihoods up to a common normalization are the product of the two pairs $(9^a,1),(9^{b'},1)$. Let $V(n,c,a,b')$ be the maximum unnormalized correct mass with $n$ calls and $12c$ slots left. On exhaustion ($n=0$ or $c<3$) it is $9^{a_++b'_+}$. Otherwise take the larger available value of
$$
 \frac{V(n-1,c-3,a+1,b')+9V(n-1,c-3,a-1,b')}{10}
$$
and its counterpart changing $b'$ at cost four. One may ignore extra answers, so stopping cannot increase this upper bound. Divide the root by four to get $G$ in the table. This maximizes average commissioning alone and bounds every joint scheme.

For the attaining program break equality toward the bank with smaller absolute imbalance and then the six bank. Use majority at exhaustion. Break a six tie fairly. On an eight tie use probability $3/4$ for zero, or the mirrored rule $1/4$. For every true pair the [integer program](joint.py) evaluates worst correct probability by backward induction. At each call with correct and incorrect successor values $l,h$, take $\min(l,(9l+h)/10)$. It checks that both hidden choices have the same success, and the two visible successes are $G\pm e$ for the first rule, reversed for the second. By randomizing the tie we can attain at least every such pair between those endpoints. This verifies robustness against conditional flips. The charged counts are hard caps on every outcome path.

**2. A harmonic-mean converse.** Take the odd branch. For the other odd addresses let nature use identical probabilities under both labels. At the sole separating address use the closest endpoints. Any adaptive policy is then simulated from $N$ independent Bernoulli trials at that address with free independent coins. The count is sufficient.

For true odd bit $s$ and hidden bit $h$ let $g_{sh}$ be correct commissioning probability and $c_{sh}$ correct recovery conditional on success for the symmetric front channel and those future laws. Average over fair $h$ to obtain $g_s,c_s$. If the joint guarantee is $v>0$, then $g_s c_s\ge v$ by Cauchy–Schwarz, since both original products are at least $v$. As $g_0+g_1\le2G$,
$$
 v\le G\frac{2c_0 c_1}{c_0+c_1}.
$$
Moreover $(c_0,c_1)$ is dominated by a binary receiver's correct-probability pair. Indeed the dummy-state argument in C works with **every** nonnegative weighting of the two labels. Separation from the downward closed convex decision region would contradict one of those inequalities. This also explains why the result permits arbitrary quantum encoders of the allowed dimension.

For count distributions $P,Q$ choose any positive $x,y$. The harmonic mean is bounded above by its tangent with coefficients
$l=2y^2/(x+y)^2$, $h=2x^2/(x+y)^2$, by squaring the cross difference. Therefore
$$ v\le G\sum_k \max(l P_k,h Q_k). $$
At each tabulated $N-1$, a rational tangent makes this strictly less than $2/3$. Monotonicity excludes all smaller budgets.

**3. Attainment.** Take the integer count threshold and randomization in [joint.json](joint.json). Guess zero for high counts and randomize there on equality. At the fourth row the threshold is **163,233**, the high-guess probability there is 0.44128530427. The weight on the zero-favoring tie rule for commissioning is 0.536277839594. The vote policy balances the two products. The untouched payload and a single XOR suffice. Conditional drift is worst at the two closest endpoints for the actual monotone test by uniform coupling. On the even branch a likelihood test already has both errors below $10^{-3}$ by the product affinity bound. The code verifies the same inequality at both cuts 2 and 3.

**4. Numerical proof without a tail approximation.** For probability $a/D$ start the unnormalized binomial mass at its mode with integer weight $R_0=10^{36}$. Extend in both directions by the exact adjacent rational ratios, rounding down at every step. Those ratios never exceed one, so lost weight is at most one more per step. Even if the recurrence hits zero early the sum of all omitted weight is at most $N(N+1)$. Normalize the rounded masses. Total variation from the true count distribution is at most $N(N+1)/R_0$ by the missing-mass decomposition. Apply this bound to the threshold probabilities and to both tangent terms. All decisive inequalities use integers and rational arithmetic. SciPy proposes $N$, threshold, randomization and tangent. The proof needs only the two consecutive integer checks. At 324 slots the validated upper bound at $N-1$ is below 0.666666661, and attained success at $N$ exceeds 0.666666679.

## Finer calibration and actual feedback

For **fixed** accepted quotas 3 and 5 at the same error cap, $G=3011499/3125000$. The required future error is at most $2784497/9034497$. The [single-address certificates](sizes.json) give the following optima among one repeated address per branch. At any proposed subthreshold sample count with error above the target the least favorable prior condition of C holds. Hence checking the binary risk is sufficient for this converse. The unrestricted lower column uses the product affinity bound under a fair prior, valid even with adaptive query choices. The upper and lower columns coincide operationally at twelve bits because all other odd queries can be made uninformative.

| Fractional bits | Best even address and starts | Best odd address and starts | Adaptive odd lower bound |
|---:|---|---|---:|
| 12 | (8,3) 3,413 | (9,2) 5,177,486 | 5,177,486 |
| 13 | (8,3) 3,121 | (9,2) 323,597 | 205,237 |
| 14 | (8,2) 2,980 | (9,2) 171,158 | 108,555 |

The weaker raw affinity lower bound at twelve bits in the JSON is superseded by the unique informative address. The front cap difference matters. Fixed quotas 5 and 3 have the same product with 324 slots. At that budget adaptive allocation saves **568,333** copies at twelve bits. At thirteen and fourteen bits we leave the unrestricted large-sample crossing bracketed.

For a finite menu the exact binary frontier starts at the two constant guesses. For each setting with endpoint probabilities $p,q$, combine two preceding conditional-error frontiers by scaling their coordinates with $(p,q)$ and $(1-p,1-q)$ and taking the Minkowski sum. Convexify the union and keep the lower boundary. Use closest probabilities in the drift intervals, discarding overlaps. This is a lower bound on performance costs by adversary choice. It is attainable because at a positive supporting prior the continuation after a reply favoring zero minimizes a larger relative weight on zero error, so it has smaller zero error and larger one error. This follows by adding the two optimality inequalities. Thus worst drift at the node is the selected endpoint, recursively. Randomize between adjacent supported policies for equal errors. [Market](market.py) verifies four adaptive policies against the full contingent enumeration at five starts.

Feedback can be strictly necessary. In the six-bin menu **ages 2–7** at zero drift, all informative odd settings except $(3,2),(3,3)$ are garblings of $(3,2)$. For binary outcomes this follows by solving the two linear equations for output probabilities of a stochastic postprocessor. The two endpoint likelihood ratios must lie within the original range. The [feedback check](feedback.py) verifies those inequalities, optimizes every allocation of two settings by the same recursion with a fixed multiset, and takes their convex hull for arbitrary randomized open-loop schedules. The odd minimax errors agree through 43 starts. At **44** they are 0.435225044394 with feedback and 0.435244647500 without. Repeating $(2,3)$ on the even branch attains error below 0.427. Thus the strict gap matters to the joint worst branch. The [decision graph](feedback.json) gives both randomized roots and each subsequent choice. These are independently addressable replicas at one age. A clock with only one simultaneous batch at that age permits the open-loop experiment instead.
