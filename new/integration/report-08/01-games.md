# 01 · From a missed distinction to the exact price in games

## A finite formulation

Declare a finite extensive form. A case includes initial private types, initial wiring and whatever current facts the supplied law needs. The law specifies the causal order, including which moves are simultaneous, the information and recall of each owner at each move, joint chance kernels, actual announcements, permitted tests, refusal behavior and any callable inverses. A port shared by two units is the **same** value on the two sides of the contact. Do not multiply marginal kernels unless that coupling is specified. Retain all correlations that later contexts can use. Cyclic relational constraints alone do not give such a law.

For each retained history let $F$ include the complete required continuation table, indexed by legal experiments, with the legal domain itself, joint outcomes, required refusals, and actual undo obligations. In stochastic cases the entries are joint conditional laws, including the probabilities of the conditioning events when required. Do not condition on zero-probability events without a separate rule. A promised missing input is absent from execution. Where the domain must itself be reported, include that report. The two choices of tests are distinguished in 02–03.

A pure plan assigns a legal choice to every relevant information set of its owner, including its private observations. Use the actual admissibility convention on counterfactual branches. In a worst-case information set an action must work on every compatible case where the move is required. A refusal with consequences is an action or result, never a deleted edge. Restrict joint plans further by the allowed wiring, messages and required uniformity. A seed, when granted, is a distribution over complete plans drawn independently of the unknown case unless otherwise specified. Correlated types or a supplied state-dependent source belong inside the experiment. No conversion of private randomization to a shared lottery is automatic.

Let $i$ index a finite **scenario** consisting of an initial case and an opposing contingent plan. Include other permitted plug-ins and tests as needed. The opponent acts on its actual information along the run. It never sees the hidden plan index unless the game supplies it. A finite family of external contexts can be compiled together by wrapping it in a selector with the specified visibility. Let $z$ be the declared terminal label, including exactly the transcript cells priced by the observer. A declared terminal payoff can score this label against the initial facts visible to the evaluator. The evaluator and the policy may have different information.

Write $P_a(i,z)$ for the induced kernel of an ideal plan $a$ and $Q_b$ for a boundary plan $b$. Compute a cell by summing the probabilities of its complete compatible runs, glue before summing, and distinguish incompatible commitments to a common private history. Empty plan sets fail a required feasibility test before optimization. Assume feasible sets are nonempty below and boundary plans can be imitated on the fine interface. Extra actions or observations require a second, reverse comparison.

## Theorem 1 · A game loss equal to a simulation error

Give the boundary player an initial lottery over its lawful pure plans, with common randomness exactly within the coalition being treated as one player. Use the **same** lottery against every scenario. Define
$$
 \Delta=\max_a\min_{\lambda\in\Delta(B)}
 \max_i {\rm TV}\left(P_a(i,\cdot),\ \sum_b\lambda_bQ_b(i,\cdot)\right).
$$
Then all of the following numbers equal $\Delta$.

1. The least uniform error for one compiler taking the entire ideal plan as input before play and selecting a lawful boundary policy. The compiler has no scenario argument.
2. The largest loss of optimal expected reward over all declared scenario priors and scenario-indexed terminal rewards in $[0,1]$, when **all** such tests are admitted.
3. The largest loss of randomized zero-sum security value over terminal reward tables of oscillation at most one **within each row**, with independent row offsets and the environment choosing the worst scenario.

Here 2 allows the evaluator to price the scenario, for example through a private initial challenge, even when play does not reveal it to the player. Item 3 uses a scenario selected without observing the private lottery draw. For a smaller family of tests use the exact qualification below.

**Proof.** For 1 store one minimizing lottery per ideal plan, and draw once. Compose with an ideal random seed by first drawing the ideal plan. For 2 every payoff difference is bounded by the simulation error. Conversely fix $a$ and write total variation as a maximum over events $E\subseteq Z$. The minimization over $\lambda$ against tests $(i,E)$ is a finite matrix game with entries $P_a(i,E)-Q_b(i,E)$. Dualize. Its maximizing lottery specifies a prior $\mu_i$ and rewards $u_i(z)$ equal to the conditional probability of including $z$ in the drawn event. These are valid terminal scores and the optimal ideal action does at least as well as $a$. This is an explicit witnessing game, even for stochastic transcripts.

For 3 the same approximation gives the upper bound against every opposing pure plan and therefore mixtures. Take the witness of 2 for a worst $a$. Replace each score by
$$
 v_i(z)=u_i(z)-\sum_w P_a(i,w)u_i(w).
$$
The fine policy guarantees zero. Every boundary policy has $\mu$-average at most $-\Delta$, hence worst payoff at most $-\Delta$. This proves the identity for scores of **range at most one in each scenario**, allowing separate offsets. If a single global $[0,1]$ box is mandatory, the following detail matters.

### The global payoff box

For item 3 with all entries in $[0,1]$ the exact formula is
$$
 \max_{u\in[0,1]^{I\times Z}}\left[
 \max_{P\in{\rm conv}(P_a)}\min_i P_i u_i-
 \max_{Q\in{\rm conv}(Q_b)}\min_i Q_i u_i\right].
$$
It lies between $\Delta/2$ and $\Delta$ by $(1+v)/2$. Recentering around each ideal mean can exceed this box. The equality in item 3 uses **row oscillation** at most one, including the recentered scores. The zero-loss equivalence holds for either convention. A strict example appears below.

Thus **all games preserve value iff one compiler matches every full response table**, for this rich class and the stated information about the recommendation. Neither decision nor compiler is obtained from an incidence diagram without the declared data. For one fixed full-support prior and arbitrary row scores of oscillation at most one the corresponding loss uses weighted mean TV inside the minimum. The zero test is identical.

### What is actually observable

If payoff tests only use $F(x)$ and a terminal decision, identify indistinguishable evaluator cells before comparing. For fixed allowed priors and linear scores the exact condition is equality of support functions of the attainable tables on the allowed linear functionals. For a linear test subspace and both signs this is equality of the **projected convex hulls**, by finite separation. For each prior separately project the prior-weighted joint law. Do not infer a common simulation across priors from differently projected hulls. Example with two scenarios and a binary answer: the ideal can print the scenario and the boundary can print either constant. All games scoring only the printed bit with a common score in both rows have identical values. The two-row identity cannot be simulated. An action revealing a missing distinction only after the last opportunity to act can likewise be strategically irrelevant.

For randomized minimax with a restricted terminal score $u$ and arbitrary allowed offsets $c_i$, the exact test for all offsets is equality of
$$
 \{\,((P_i u_i)_i)-v:P\in{\rm conv}(P_a),\ v\ge0\,\}
$$
and its boundary counterpart. Indeed checking a guarantee vector $b$ is the test $\max_P\min_i(P_i u_i-b_i)\ge0$. With no offsets use just the common-threshold intersections required by the payoff menu. These restrictions matter in games with private information. A Nash equilibrium selected by an unspecified convention is not a value in this theorem.

**A strict box example.** The ideal has Bernoulli means $(1/4,3/4)$ and the boundary has two plans with means $(0,3/4)$ and $(1/4,1/2)$. Allow the ideal also both boundary plans. Then $\Delta=1/8$. For payoff slopes $s_i=u_i(1)-u_i(0)$, a nonpositive slope lets a boundary endpoint dominate the ideal point, giving zero loss. Otherwise let $a_i$ be the expected row payoffs at the ideal point. Put $t=\min_i a_i$. The boundary mixes the two endpoints with weights $w_1,w_2$. It can guarantee $t-\delta$ iff $w_i\le4(a_i-t+\delta)/s_i$ can sum to one. Take $\delta=1/12$. For $t\le\delta$ the guarantee is trivial. Otherwise $s_1\le4(1-a_1)/3,\ s_2\le4a_2/3$ by the box constraint. The two upper limits sum to at least $3\delta/(1-t)+3\delta/t\ge1$ by monotonicity in each $a_i\ge t$. At $t=1/2$ take both slopes $2/3$ with intercepts $1/3,0$. The loss is exactly $1/12$. This excludes the unqualified global-box identity.

## Different quantifiers require different certificates

* **Pure guarantees.** A pure compiler matching full laws requires actual membership of each $P_a$ in the pure list. For deterministic transcripts convex inclusion already implies it, since a point mass is extreme in each row. With chance, a fair coin can be in the hull of the two constant outputs but be absent from the pure list. All linear Bayes games agree in that example. For deterministic security under all row scores and offsets the precise condition is containment, for each score, of the downward sets above **without** convexification. Equivalently each ideal guarantee vector for that score must be dominated by one boundary plan. A fixed requested family of scenario-dependent optima is attained simultaneously exactly when the corresponding constraints have a common feasible plan, or lottery, respectively. To match pointwise maxima, a lottery must be supported on their common maximizers. Equal minimax values for one payoff need not provide this.
* **Private compilers.** If a compiler at owner $j$ sees only the local recommendation $a_j$, lift the rows to $(a,i)$ and enumerate tuples of maps $a_j\mapsto b_j$ obeying the permitted information and communication. Take the hull of those tuples only if shared randomness is allowed. Compare the single stacked target table against this hull by the same TV game. This tests one local compiler against all simultaneous recommendations. For example two isolated owners asked to output parity $xy$ of private input bits in XOR shares can meet each fixed pair by a central choice. Four local equations are inconsistent after XOR summation. Shared randomness wins at most $3/4$ uniformly and can attain it by mixing the four one-error tables. No signalling wire follows from gluing. With independent private seeds use products of the local simplices. Row-by-row exact simulation is a polynomial feasibility test and an exterior hyperplane detects only failure of the convex hull. Two independent fair bits cannot be identical almost surely. A common coin can give exactly that missing law.
* **Bayes and log-loss.** Under a specified full-support law, a truthful distribution optimizing expected logarithmic loss is the conditional law by nonnegativity of relative entropy. The loss against knowing a deterministic future label is $H(F\mid R)$. At a sequence of adaptively reached questions use the conditional law of the actual next observation given the legal information. Summing proper-score regrets requires the same trajectory law or explicit accounting for the policy's change of trajectory. Never replace the entropy of a joint transcript by a sum of marginal entropies.
* **Quantum strategies.** In a fixed architecture replace columns by actual feasible response kernels from local states, unitaries, allowed instruments and the common terminal decoder. If the class is convex and compact, the same separation proof works by finite-dimensional minimax. A free classical flag making it convex changes a charged dimension bound. Without convexity all linear Bayes games see only the closed convex hull. Exact single-strategy implementation requires membership itself. For example a qubit cannot perfectly supply both sharp bits of four strings on demand, since every pair would need orthogonal supports. Known entanglement or quantum messages are extra access assumptions. The formulas here compare classical input and output games. Coherent queries in superposition require a channel test family and are not identified with classical rows.

The argument is a finite comparison-of-experiments reduction using strategic forms and minimax. Its operational content below is how to compute the actual set of columns, close it under contacts and price a common carrier. This also specifies the limits of an appeal to the elementary preservation rule.
