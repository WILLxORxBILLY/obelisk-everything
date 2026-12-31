# A · When the two optima coexist

## One experiment, two duties

Fix the [commissioned plant and tariffs](Plant.md). The initial job must authenticate both banks, answer the same historical query on both, deliver a correct E/U pair, and write only that pair to the six-unit preparations. Later the receiver must restore the tapped profile exactly and recover the same pair correctly on whichever time parity is offered. Initial errors count even if later corrected. Count refusals as failures. No retries. Consult [the source allocation](Source.md) for the weighted outer problem. Here fix one attainable profile. Allow an arbitrary independent protected payload of dimension $d$ in a separate identity channel. There are $k$ **classical labels** for the frame pair at this profile. All four committed pairs use a fixed deterministic code. No additional confidence, program counter, timing, phase, outcome, or correlated random seed crosses the interruption. Stochastic decision rules inside a stage are allowed.

An honest E/U pair $w=(a,b)$ is unknown. Encode E as zero. Each correct Origin comparison is complemented and transmitted through an independent binary symmetric channel with crossover $1/10$, once per bank. These are actual numerical laws of this model. The scalar learner gets no individual root, chart, pool, or internal hit readings. It knows the tapped profile privately. The historical answer is exact on admitted runs. Branch $i=0,1$ reveals the even or odd walk experiment on the corresponding committed bit. The optional revisit tariff requires a new authenticated Origin vote on the **other** bank if the retained class is ambiguous. Singleton classes need none. This decision is fixed before the readout. Reserve the maximum cost. The new vote bears on the true source. On paths counted as success, true and committed bits agree. Calls and walk coins are independent given the world. The offer may be worst for each world, without seeing private coin tosses.

## A sharp factorization criterion

Fix a code, acquisition plan, release contract and reservations. Index coordinates by world and offer, repeating initial-stage coordinates across offers. Let $\mathcal G,\mathcal C$ be the downward closed correct-probability regions of initial commissioning and recovery conditional on a correct commit. Include stage-specific admission probabilities. On a correct path the transmitted label and conditional future experiment are fixed by world and offer. This and independent stage controls give exactly
$$
 V=\max_{g\in\mathcal G,c\in\mathcal C}\min_j g_j c_j .
$$
The attainable regions are compact convex polytopes for finite randomizable stage controllers and finite extreme response laws. Use independent stage coins. Conditional rectangular uncertainty suffices if each worst continuation can follow each earlier history. A side channel through an unbilled persistent variable invalidates this reduction.

**Theorem 1.** For positive isolated optima $G=\max\min g$ and $C=\max\min c$, equality $V=GC$ holds **if and only if** a single probability vector $\lambda$ supports both, meaning
$$
 \max_g \lambda\cdot g=G,\qquad \max_c \lambda\cdot c=C .
$$
This is for a fixed compatible interface. For a union of codes one must also bound every competing code. A common supporting distribution is a dual witness. It never replaces the source weights.

**Proof.** Sufficiency follows from the weighted geometric mean bound applied twice as in [11 C](../11/Paid.md). Conversely use downward closure to work at the constant vectors $G,C$. The convex set of directions $(g-G)/G+(c-C)/C$ contains zero. A direction strictly positive everywhere would improve every product by moving a small common fraction towards $g,c$, despite any quadratic term. Separate this set from the open positive orthant. The normal is nonnegative, nonzero and normalized to total one. Holding either stage constant gives the two supports. This proves necessity. More generally a proposed positive joint solution is optimal exactly when some probability on its bottleneck coordinates separately supports $g,c$ with weights $\lambda_j/g_j,\lambda_j/c_j$. Apply the same argument on active coordinates and use the tangent bound for log. With shared costs one must maximize over feasible **joint** reservations first. No independent budget multiplication follows.

## The exact four-entry price

Let $H_i$ be the downward binary ROC region in **correct** coordinates for a visible bit against the specified walk. Write $t(H)=\max\{z:(z,z)\in H\}$. Let $J_i$ denote the corresponding region with an extra independent 90% vote on this bit when revisits are commissioned. Under a known XOR this is the opposite bank's vote with the known complement applied. Without revisits set $J_i=H_i$. Put $s_i=1$ without revisits and $s_i=p^{8-2i}$ otherwise, where $p=63/64$ is site survival. These are late admissions only. Initial admission multiplies the final values once. Write
$$
 f=\min_i s_i t(H_i),\qquad t=\min_i s_i t(J_i),\qquad G=81/100 .
$$
For the certified menu the hardest binary games admit a supporting prior in $[.1,.9]$, and in revisit mode $\max_i t(H_i)<Gt$. Both tests are made before using the formulas. The local optima are
$$
 V_1=G f\,\begin{cases}1/2&\text{without revisit},\\9/10&\text{with revisit},\end{cases}
 \quad V_2=Gt,\quad V_4=G .
$$

**Proof.** Report the two noisy bits initially. With one label guess the hidden bit fairly or use the new vote. With two labels use XOR. With four remember both. For the matching supports use a hardest branch, a supporting visible-bit prior and an independent fair hidden bit. Reading each commissioning bit unchanged maximizes posterior probability by the prior test. With one label the posterior factors and the missing bit contributes the stated factor. For XOR the known diagonal preserves exactly that visible prior. Without revisits the two-label converse even allows an arbitrary dimension-$2d$ protected carrier by [11 Theorem 3](../11/Paid.md). With revisits a deterministic two-label partition other than XOR merges an edge. Offer its varying coordinate. The other-bank vote is then uninformative and even perfect commissioning cannot meet $Gt$ on this edge. Four labels are limited by commissioning on the uniform pair. These statements also show why simply granting the late vote to the least favorable prior from 11 would need a new argument.

**Theorem 2.** Write $P$ for the intersection of $s_0J_0$ with either $s_1J_1$ or its axis reflection (exchange the two correct coordinates). Maximize over both orientations. Then
$$
 V_3=\max_{P,\,(x,y)\in P}\min_{(a,b,u)\in L}
 \frac{u}{a/x+b/y+2/9},\qquad
 L=\{(1,1,9/5),(1,1/81,1),(1/81,1,1)\}.
$$
Use value zero if a denominator coordinate is zero. This is an exact function, including at blind ages.

**Proof.** Any partition into three nonempty classes merges two messages. A diagonal can simulate any edge under the no-revisit contract, since the edge is blind on one offer and each diagonal can at least guess blindly. With revisits the varying-coordinate edge bound above suffices. Coarser codes have the bounds already proved. On the merged diagonal, $(x,y)$ must be simultaneously achievable under both offers. Separate decoders per offer attain the intersection. Singleton messages are known on a correct commit.

Relabel so the merged messages are 00 and 11. To earn $\gamma$ the four commissioning success targets in lexical order are $(X,\gamma,\gamma,Y)$ with $X=\gamma/x,Y=\gamma/y$. The three facets
$$
 aX+bY+2\gamma/9\le u
$$
are necessary by optimizing the weighted prior $(a,1/9,1/9,b)$ separately in each noisy column. The maximum is the sum of the four largest weighted likelihoods, one per received word. [Exact audit](game.py) checks all three.

For sufficiency keep each singleton report with probability $\gamma/.81$ and split remaining probability across the two merged verdicts. In units of one hundredth this leaves $L_0=18(1-\gamma/.81)$ points of extra correct mass to distribute. The facets imply $\gamma\le.81$ since $x,y\le1$. Write $A=100X-81,B=100Y-81$. Assign $u_0$ of these points to 00 and the rest to 11. Switch fractions $r,s$ of reports 00 to 11 and conversely. We need
$$
 A\le u_0-81r+s,\qquad B\le L_0-u_0+r-81s.
$$
If both requests are at most $L_0$ take $u_0=\max(0,A)$, $r=s=0$. Otherwise if $A>L_0$ take $u_0=L_0,s=A-L_0,r=0$. The second facet ensures feasibility including $s\le1$. Reflect for $B>L_0$. This is the [Lean routing lemma](Cuts.lean). Thus all constraints are sharp. The optimum exceeds $V_2$ for every displayed menu.

## Exact separation on the actual channel

In [the 16-copy example](witness.json), no revisit, the minimax binary accuracy is 0.527624 approximately. Separate optimization gives 0.427375416. Any isolated optimal commissioning rule reports each observed string unchanged because the uniform Bayes maximizers are unique. Three labels then do no better than two. Joint optimization gives **0.448589476**. Merge 01 with 10. In coordinates relabeled by complementing the second bit, preserve diagonal reports. For a singleton report keep it with probability 0.5538142 and route the rest to 00 and 11 with probabilities 0.2593339 and 0.1868519. The paired delayed accuracies are about 0.5236371 and 0.5317351. The asymmetric split is deliberate. Exact rational rules, orientations and upper bounds are in the witness. With the paid revisit the corresponding values before initial refusal are 0.642705671 and **0.656259813**. Mandatory issuance even on singleton states would change the facets.

This failure already occurs with zero draws. The three-label value is $81/190$ against the separate $.405$. Recovery supports the two merged cases, whereas the initial learner can redirect mass to both. Adding a shared error mechanism can break even the product representation. For example a common fair outage shutting both stages together gives joint availability $1/2$ at marginal availabilities $1/2$, while complementary outages give zero. The observed failure history belongs in the state.

## Computable general law

For any finite candidate family, observation kernel $K(o|j)$ and fixed partition, the commissioning region has support $\sum_o\max_j w_jK(o|j)$ for nonnegative weights. For coordinates duplicated by offers first sum their weights. The recovery support sums the analogous maxima over retained cells, offers and observed outputs. With feedback use backward induction at each information set, charging the allowed actions. Intersect the log-product inequalities with these regions, or decide by finite polynomial feasibility. Enumerate the permitted partitions and cost reservations. This proves an all-rank finite law for a fixed deterministic seal. A randomized seal, optional strategies keyed to confidential votes, or post-cut adaptation to an unobserved variable requires a larger game, for instance [11 Theorem 4](../11/Paid.md). We make no three-label quantum or arbitrary mechanism claim.
