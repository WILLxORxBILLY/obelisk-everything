# Appendix A · Completing the partial language

## A1. The objects being minimized

Use a finite set of root preparations. At every finite public history $h$ (including its root), specify a menu of allowed actions. Each allowed $a$ gives a probability vector $p_h(o\mid a)$ on a finite alphabet, and a successor history $hao$ for every positive outcome. Include deterministic output and silent acknowledgement as special cases. Zero outcomes contribute zero probability. No conditional answer on a null history is required. Named deterministic tags read at a stop can also be required, without a transition. A random last read can be an emitted letter ending the experiment. This charges the randomness to the machine.

The experiment supplies the menu. It can use the released outcomes and the root. It has no access to private machine state. A missing action is unconstrained. Public availability flags are extra observations. A refusal with continuation has to specify its transition too. Different roots may prepare different distributions. If two roots must share a preparation, identify them and impose the joint requirements. The results assume consistent prescriptions on their union.

A closed classical device has $N$ persistent states, a distribution per root, a permutation $\pi_a$ and a pre-action output map $e_a$ for each action. A declared inverse pairing imposes $\pi_{\bar a}=\pi_a^{-1}$, including self-inverses. The outputs of paired actions are separate requirements. There is no fresh private random input. A controller supplies the chosen letter. The observer may keep its transcript outside, with no device access to that store. Later choices may depend on released data. Every action uses the same permutation at every occurrence and depth. Public time changes the contract if revealed to the device.

**Theorem 04.2 · Minimum over completions.** Give every allowed transcript its cylinder probability, the product of its specified branch probabilities. A completion is a consistent nonnegative total outcome language agreeing with these cylinders and any stop tags. For the formula below, encode tags as repeatable identity reads only if authorized as such. Alternatively use the direct coloring test in A2 with terminal tags. For the released language alone,
$$N_*=\min_{\mathcal C}\operatorname{rank}(\mathcal C),$$
where the minimum is over finite-rank completions satisfying [Report 03](../03/REPORT-03.md) §5 and the inverse pairing equations on the predictive span. The empty minimum is infinity. Rank includes mass and uses the reachable span of all starts.

**Proof.** Every device defines a completion by running its actual permutations everywhere as a mathematical test. Inverse equations descend to the predictive quotient. Conversely the finite-order and idempotent-selector theorem constructs the extreme predictive points as an independent basis permuted by the summed actions. Equations for inverse pairs therefore hold on those states. The required cylinders follow by restriction. Adaptive policies only multiply each branch probability by the policy's own choice factors. This is an existence statement. It does not license a new experiment on the original apparatus.

<!-- page -->

## A2. Sharp finite minimum without unknown completions

Consider a finite prefix tree. Fix free action names and any declared inverse pairs. A self-inverse cancels itself. Use reduced action words, erasing adjacent inverse pairs by a stack. There are no other prescribed group relations in this construction. Additional identities, if required, must be imposed on the actual permutations.

**Theorem 04.3 · Plans and state refinement.** For each root list deterministic assignments of one outcome to each encountered pair (reduced action prefix, next letter). For each assignment follow **every** legal action, retaining just the assigned outcome. Reject a forbidden outcome, or conflicting stop tags at an equal reduced prefix. A plan is this reachable response tree with its labels. Find a probability vector on plans at each root so that for every specified cylinder $h$
$$\sum_{j:\,j\ {\rm follows}\ h} w_j=\Pr(h).$$
Then a finite closed implementation exists iff these systems are feasible. Its least state count is the least number of colors in the following joint problem, minimized also over feasible supports.

* Make a vertex for each reached pair (plan, reduced word), keeping plans from different roots distinct initially.
* Equal colors must agree on all common output or stop demands. Every edge has its prescribed input letter. Reverse the orientation of inverse-labelled edges to a common generator. For self-inverse letters insert both orientations.
* For any two edges of the same oriented generator, their source colors agree **iff** their target colors agree. There is no test across unrelated letters.

**Proof.** A deterministic initial atom gives one plan, since paired actions cancel physically regardless of their emissions. It assigns the actual device state to each reached vertex. If several atoms have the same plan on the specified tree, put their weight on one representative. Its behavior suffices. This proves necessity. For existence with arbitrary size, give every vertex its own color. Reduced-word multiplication is injective and the construction has glued all equal reduced prefixes in a plan. For a general admissible coloring the edges specify a partial injection per generator. Match unused sources bijectively to unused targets. For symmetric edges fix all remaining points. Use the prescribed emissions and fill unused outputs arbitrarily. Prepare the color of the plan root with its weight. Induction realizes the tree, proving minimality.

For independently selectable starts it suffices to search vertices of the plan weight polytopes. A dependent support admits a two-sided weight perturbation preserving all equations. Move to a boundary and delete a plan, which cannot increase the colors required. Thus finite rational data admit exact linear elimination and finite search. The [solver](plans.py) uses joint tables on open scripts and verifies its synthesized witnesses. The general tree test includes action choices contingent on earlier observations.

<!-- page -->

## A3. Infinite horizons and finite budgets

**Theorem 04.4 · The exact all-horizon price.** With finitely many roots, letters and outcomes and consistent growing trees,
$$N_*=\sup_H N_*(H).$$
Each finite-horizon number is given by A2. The same formula holds for a fixed uniform TV tolerance imposed by closed inequalities on the specified finite experiments, replacing exact matching in the plan program by the relevant inequalities. For adaptive TV, constrain the full transcript for each deterministic policy tree. Mixtures of policies inherit its bound. For this comparison permit mismatches, counting exits from target support as failure leaves. In the plan test include these leaves instead of rejecting such plans. Conditional error on null events needs its own convention.

**Proof.** A bounded collection of horizon witnesses can be padded with idle points to the same size. Pass to a subsequence with identical permutations and emission functions. The finite product of preparation simplexes is compact. Every fixed finite test is eventually imposed and continuous in the preparations. Its closed constraints survive the limit. Necessity is immediate. This argument optimizes persistent size even when preparation support is unrestricted. It gives a finite certificate for each excluded budget. It need not produce a finite witness of *unboundedness*.

**Effective cutoff at any proposed size.** Suppose a finite public guard of size $g$ determines the menus and its next vertex from the action and observed outcome. A nonnegative $m$-dimensional linear experiment supplies the unnormalized branch matrices and mass. Use exact rational or real algebraic input. For a proposed $N$, enumerate permutations and deterministic outputs respecting the inverse equations. For each choice find start weights matching all legal cylinders through
$$H=g(m+N)-1.$$
This finite feasibility test is exact.

In fact take the direct sum of the target and candidate, each in its current guard block. The block letter $(a,o)$ applies the corresponding branch map and changes the guard. Disabled letters give the zero map on **both** sides for this calculation only. Test the difference of their masses. Close this row under right products, increasing dimension by at least one until stable. The ambient dimension is $g(m+N)$. Hence equality through $H$ forces all words and the start conditions are linear. Track positivity through supports in the guard where necessary. Deterministic stop tags use additional rows, including the probability of a wrong label. Silent actions have a single outcome.

On a finite graph of observable conditional prescriptions with successor $q'$ given $q,a,o$, one target coordinate per guard vertex suffices in the block calculation. The bound becomes $g(1+N)-1$. This is a bound for exact equality. Approximate inequalities do not propagate by taking signed linear combinations.

If the guard is truly external, there is no right to credit its state as internal memory. If the machine must itself announce availability, add the flags to the observations. The resulting minimum can be strictly larger.

<!-- page -->

## A4. A decision without a device-size cutoff

There is a second, independent budget. A preparation may contain at most $k$ initial atoms per root, even when the device has many more states. These are the possible initial deterministic seeds. First fix positive weights $w_i$ summing to one and a single root of a finite conditional graph. Write $w(S)=\sum_{i\in S}w_i$.

**Theorem 04.5 · Synchronized subsets.** An obligation $(q,S)$ means that exactly the nonempty seed subset $S$ survives a possible transcript at graph vertex $q$. Form all ledgers $L$, sets of obligations, including the empty ledger. A permitted oriented edge $L\to L'$ for action $a$ has a **single vector** $e=(e_i)_{i=1}^k$ of emitted outcomes. For every $(q,S)\in L$ where $a$ is legal require
$$S_o=\{i\in S:e_i=o\},\qquad
w(S_o)=p_q(o\mid a)\,w(S),\qquad
(qao,S_o)\in L'\quad\text{if }S_o\ne\varnothing.$$
Here $qao$ denotes the specified successor. Check all deterministic stop labels on each atom across its obligations. For paired inverses require also the opposite edge test with its own output vector. A self-inverse needs both directions. On a self-loop the two tests coincide.

Use a common nonnegative mass $c_L$ on ledgers. Require at least one unit total on ledgers containing the root obligation $(q_0,[k])$. For each generator find a transport $x^a$ supported on permitted pairs with both marginals equal to $c$. Require symmetry for self-inverse generators. These **finite linear constraints are necessary and sufficient for a finite closed device with that preparation budget**. The common mass is for existence. Its sum need not be the physical state minimum.

**Necessity.** Run every initial seed in parallel on each input word, even after its output has departed from the current transcript. Each word takes the ordered seed tuple to another tuple. On the finite orbit of the original tuple, every action is a permutation. At each tuple collect all obligations achieved by legal transcripts arriving there. The same tuple determines the output vector, even for obligations with overlapping surviving subsets. An action feasible in one history need not be called in all the others. The actual permutation still acts on the whole tuple. Counts of tuples and of their directed edges provide the desired transports, including words reached only in the mathematical completion.

This step is essential. Matching the separate probabilities by fresh partitions of the seeds at each visit could satisfy every one-step equation while failing a later return.

<!-- page -->

## A5. Construction, finite stopping and limits

**Sufficiency.** The permitted pairs are fixed Boolean data. A feasible rational transport exists by rational linear feasibility. Clear denominators. Make $c_L$ tuple locations for each ledger, matching copies by each transport. For a self-inverse pair match the two off-diagonal populations in pairs and fix diagonal copies. Attach a witnessing output vector per edge, respecting the paired obligations. Use actual device states $(i,\text{location})$. Keep $i$ and permute the location. Start at one root location, choosing $i$ with probability $w_i$. Induction gives precisely the survivor set and the displayed mass equation after each branch. Thus every legal transcript has its requested probability. The [Lean cylinder lemma](proof/Partial.lean) proves the multiplicative step over an arbitrary legal word with denominators cleared.

This produces at most $k\sum c_L$ physical states. For multiple separately preparable roots, test them separately and take the disjoint union for an upper bound. Then search A3 up to that bound for the true shared minimum. Impose the support cap on the initial probabilities in A3 by enumerating subsets. If the weights are prescribed, enumerate the assignment of atoms to initial states. If weights are free with cap $k$, enumerate which of the finitely many local subset equations are required, solving the simultaneous linear constraints with $w_i>0$. One may require a subset of valid equations and simply omit unselected edges. Enumerate supports of size at most $k$. This decides existence without first guessing the device size. For a single permutation and its inverse the flow test reduces to a directed cycle through a root ledger. See the [exact cases](ledgers.py).

**Finite reduction for hidden linear targets.** At a fixed guard vertex choose a basis of future cylinder tests by A3's row closure on the target alone. Restrict each reached *unnormalized* state to these rows. Each entry is the probability of a longer legal cylinder from the root, so for $k$ initial atoms it belongs to at most $2^k$ subset sums. At a vertex with $d$ basis rows more than $2^{kd}$ different restrictions disprove the budget. Enumerate by breadth first search, discarding zero branches. Equality of restrictions gives the same mass and next restrictions by prefixing. Either the cap is exceeded or a finite conditional graph closes. Apply A4. This also works with algebraic weights.

**Unrestricted preparation.** If there are only finitely many positive histories with a genuinely random next choice, use a support bound of one plus the number of positive children of those choices. Preserve their cylinder totals and normalization while shrinking the support of any feasible device as in A2. All other requested branches are deterministic and remain so. This yields an unrestricted decision in that class. In general A2–A3 remain exact and A4 decides each seed budget. No uniform stopping rule for the search over unbounded seed counts is claimed. A bounded number of random observations per run alone gives no such support cap, as the delayed reads in §6 show.
