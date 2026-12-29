# Which continuation tests force the weights?

[All-size prefix equivalence](Predictive.lean) · [Lean log](lean.log) · [Independent replay](check.py) · [Finite counts](check.log) · [One-bit criterion](../../sweep/README.md)

Fix the reversible packet extension and the command clock of the [single-turn study](../../sweep/README.md#the-records-and-the-allowed-experiment). The finite alphabet $A$ of $m$ permitted turns acts transitively on the extended states $S$. Grant every finite command word. Write $D$ for the raw record, $q$ for the bit asking if any early sign was negative, and $G$ for the generated permutation group. Composition acts on the rightmost argument first. We distinguish three operational tasks.

* With enough selectable input preparations, exercising every observable transition for an unknown input in the fewest command ticks forces the weights **exactly**. We characterize precisely which preparations suffice.
* Even perfect frequency balance of every command block up to any one finite length $k$, full support at every state and exhaustive transition coverage leave a **sharp detectable discrepancy**. Observations are specified below.
* Exercising every length-$k$ command word in asymptotically minimum time forces the weights **in the limit**.

These are implications from stated testing tasks. [F21](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) and [F22](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) specify the future equivalence for a chosen view. They do not prescribe exhaustive tests, efficiency or a start ensemble.

## Exact test for an unknown input

For a prefix acting as $g$, the view is failure if $D$ cannot recover $q\circ g$. Otherwise record its answer function on all raw inputs. The raw map is onto, so this function is unique. This is [F15](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) applied to a proposed terminal experiment, including its availability. No named initial state is supplied. Future words act by $g\mapsto tg$.

**Proposition.** The minimal future classes of this view are exactly the cosets $gH$, where
$$
H=\{h\in G:D\circ h=D\}.
$$

First, the recoverable terminal questions separate distinct raw records. The [path construction](../../sweep/README.md#what-the-terminal-words-can-and-cannot-see) yields the indicator of the curved side minus any chosen curved atom. These separate any two curved words and distinguish a curved word from a flat by excluding a different word. Exchanging one flat with a curve different from the exceptional profile separates it from any other flat.

If $h\in H$, a read factors through $D$ with a given answer table iff its composition with $h$ does. Use $h^{-1}$ for the converse. Thus $g$ and $gh$ agree under every continuation. Conversely, if $g,g'$ agree, set $h=g^{-1}g'$. For any recoverable question $q\circ v$, apply the future $vg^{-1}$ to both prefixes. The answer table agrees on $D(x)$ and $D(hx)$ for every $x$. Separation implies $h\in H$. [Lean](Predictive.lean) proves this equivalence given separation and closure. Factoring the immediate read only, without all futures, can merge more prefixes.

For the XOR implementation put ranks in tree coordinates. Tree swaps generate every bare permutation of the 294 records. An extra edge followed by the same tree-path swap produces a pure equal shift on its two endpoints. Conjugation moves that pair anywhere, and transitivity forces the shifts to span all nine bits. All translations with zero total XOR are obtained by accumulating shifts against a fixed last vertex. Conversely each actor has zero total shift, a property closed under products. Thus
$$
|G|=294!\,512^{293},\qquad |H|=512^{285},\qquad |G/H|=294!\,512^8.
$$
Indeed $H$ fixes each record and can shift only the 286 flats, with zero total. No normality of $H$ is needed.

## A sharp preparation bound

Suppose a tester can evaluate the same raw recovery table after a choice of input preparation $u$ from a fixed nonempty menu $B\subseteq G$. This means testing $q\circ g\circ u$ for each $u$, before and after every future suffix. These are alternative experiments on a copy. Preparation times are not included in the main command clock. The previous proposition gives future classes $gK$ with
$$
K=\bigcap_{u\in B}uHu^{-1}.
$$
Let $C$ be the eight curved records and let $E$ be the union of their visible images under these preparations. Conjugation permutes the rank-shift coordinates. Thus $K$ consists of zero-total shifts supported off $E$. In particular $K$ is trivial precisely when $|E|\ge293$.

**Theorem.** Demand one execution of each pair (future class, next command). For this task the shortest cyclic list has $m|G/K|$ ticks. **Every** shortest list achieves all the raw weights from **every** input if and only if $|E|\ge293$. The minimum number of preparations is therefore **37**, which may include identity. This minimum concerns the stated universal guarantee. The 4,096-position witness meets a different objective.

Every class has $m$ exits and $m$ entrances because each command acts by a permutation. The graph is connected and has a closed Euler tour from $K$. The minimum follows, and every minimizer uses every pair exactly once. For $K=1$ the prefix permutations then enumerate $G$ with common multiplicity $m$. For any input $x$ the number of transformations sending it to $y$ is independent of $y$ by composing with a transformation carrying one output to another. Thus every extended state occurs equally often and the raw masses follow by erasure. Each preparation can expose eight records and every eight-element subset is available since the visible group is symmetric. This proves sufficiency and attainability of 37.

For arbitrary $K$, every minimizer gives exact visible weights on one pass because the visible output is constant on a coset for a fixed initial record. It gives exact extended weights for every start in $E$, since $K$ then fixes the input pointwise. In particular the single identity preparation suffices **for curved inputs**. A flat input outside $E$ can carry a shift into a later curved word. Its raw answer there can depend on the representative of the coset.

### Why 36 can fail even with perfect transition coverage

Suppose $K\ne1$ and choose an unexposed record $x$ where some element of $K$ shifts the rank. Choose representatives $r_V$ of the cosets, with $r_K=1$. An edge $V\xrightarrow{a}W$ carries the label
$$
k(V,a)=r_W^{-1} a r_V\in K.
$$
Walking from representative $r_V$ multiplies the accumulated labels on the left. The group $K$ is abelian. Opposite arcs of each involution have inverse labels, so every Euler tour from $K$ lifts back to the identity, including the ranks.

There is a closed walk with nonzero accumulated shift at $x$, since every element of $K$ can be spelled from the alphabet. Pick a shortest such closed walk among all base vertices. Splitting at a repeated vertex would shorten it, so it is a simple cycle $L$. It cannot use both directions of the same labeled edge since that backtrack contributes zero. At some vertex $V$ on it, the visible image of $x$ is curved. Indeed the nonzero shift requires the image to move at some step, and every move has a curved endpoint. Rotate $L$ to begin there.

At $V$ choose a letter $a$ idle on that curved image and not used by either incidence of $L$ there. The other seven curved names each have an incident letter, providing enough choices. Take the two-step backtrack $J=aa$. It lifts to the identity. After removing $L$ and $J$ the remaining directed edges are balanced and connected in the undirected sense. All edges of $L$ still have their reverses. The sole lost undirected edge of $J$ has an alternate path. Choose a letter $b$ sharing exactly one visible endpoint with $a$, possible by connectedness. The two transpositions have product of order three, also on ranks since the XOR shifts cancel after three repetitions. Hence $babab=a$. The six successive visible permutations along the alternating hexagon are distinct, so the alternate path avoids the deleted edge even in the quotient.

The remaining graph thus admits a closed Euler tour from $K$ through $V$. Insert $LJ$ or $JL$ at that visit. Both resulting tours are shortest. The entering transformation at $V$ is the same for both. The runs from record $x$ see the same ticks except on $J$. The two silent ticks of $J$ occur on the same curved profile at ranks differing by the nonzero accumulated shift of $L$. Both tours return exactly. Their curved word counts differ, so at least one fails. This proves necessity.

**Small independent check.** Three flats, two curves and a one-bit rank give 1,920 transformations. Refining the one-bit read by actual successor classes gives $17,216,360,456,480$ classes at horizons zero through four. An optimal 2,400-tick tour with identity preparation yields curved counts $(380,100,354,126)$ from a flat input instead of $(240,240,240,240)$. A second preparation produces all 1,920 future classes. [Replay](check.log).

Even when $K=1$, two additional ticks can defeat the exact conclusion while leaving coverage intact. Insert a backtrack at a flat on which it is silent. The added ticks go entirely to that flat for the designated start. A single extra tick is impossible for a closed test by parity on the visible permutation.

## A sharp obstruction for each finite horizon

Fix two aligned flats $f,f'$. Let $B_0$ be the letters idle on both, $p=|B_0|/m>0$, and $k\ge1$. Compare a reference run with every extended-state and length-$k$ command-word pair equally frequent to another run of the same length. Require equal histograms of windows retaining the command word, the complete recorded trajectory with just the two flat names merged and pad bits erased, and every successful exchange with both extended endpoints. This includes all sign words, comparison bits, curvature bits, the one-bit question itself, and all correlations within such windows. It excludes counterfactual terminal probes separating the two names. The test uses ordinary realized trajectories.

**Bound.** The frequency of $f$ can differ by at most $p^k/294$. For any fixed word outside $B_0^k$, the first command touching either name distinguishes the two possible starting records by success or silence. For words inside $B_0^k$ only their joint mass is known. In the reference each of the two records contributes $p^k/294$ to these words. This proves the bound. Full support makes it strict.

**Realization.** Every rational fraction $0<\lambda<1$ of this bound occurs. The paired schedules have the same length, both have identity product, and the window agreements hold **from every initial state**. Every state and every length-$k$ command word occur together with positive frequency. Even the frequency of each command word alone is exactly $m^{-k}$.

Use vertices $(g,w)$ with $g\in G$ and $w$ a word of length $k-1$. For each $k$-word $a_1\cdots a_k$ use the edge
$$
(g,a_1\cdots a_{k-1})\longrightarrow(a_1g,a_2\cdots a_k)
$$
emitting $a_1$. This graph is strongly connected. Consume the queued letters, then follow an arbitrary route in $G$ to the required transformation, appending the desired final queue. Fix a distinguished start $x_0$. Set $\epsilon(g)=1$ when $gx_0$ lies at $f$, $-1$ when at $f'$, and zero otherwise. Give the edge rational weight
$$
1+\lambda\epsilon(g)[a_1\cdots a_k\in B_0^k].
$$
The reference uses $\lambda=0$. The constant part is balanced. At a vertex with its queue in $B_0^{k-1}$ the extra outgoing and incoming terms coincide because $B_0$ preserves $\epsilon$. Else they vanish. After clearing common denominators the positive edges give an Euler circuit starting over identity. Its cyclic length-$k$ windows are exactly the indicated edge words.

Pair $g$ with $sg$ where $s$ swaps $f,f'$ and fixes other states by [path conjugation](../../sweep/README.md#what-the-terminal-words-can-and-cannot-see). The perturbations cancel for each word. For all perturbed windows and every start, the two paths are identical or stay silently within the merged pair. Thus their reported windows agree. This holds also for all shorter horizons by marginalization. For $x_0$ the increase at $f$ is $\lambda p^k/294$, as claimed. The entire signed law and geometry survive. A recoverable terminal probe exchanging $f$ with a nonexceptional curved profile gains exactly this amount.

**One tape can exhibit both laws.** For a second start $y$ on a different record, define $\epsilon_y$ by the same signs according to the position of $gy$. In the biased schedule replace $\epsilon$ by
$$
\epsilon(g)+[\epsilon(g)=0]\,\epsilon_y(g)/292.
$$
This stays within $[-1,1]$, has the same cancellation under $g\mapsto sg$ and remains unchanged by all $B_0$ letters. It leaves the sharp discrepancy at $x_0$ unchanged. Yet its sum for each fixed extended output $gy$ is zero. Given $gy$ at $f$, the visible output of $x_0$ runs equally through the other 293 records by the permutation subgroup fixing $gy$. The exceptional contribution $-1$ at $f'$ cancels 292 contributions $1/292$. At $f'$ the signs reverse, and elsewhere the two exceptional terms cancel directly. Thus $y$ has the exact reference law on state and command-word pairs. These two runs have identical command streams for all time and equal reported window histograms through length $k$ on the very same tape. The discrepancy is detectable by the extra terminal intervention.

The [finite replay](check.py) independently constructs the two cyclic lists for $k=1,2,3$ and the additional one-tape refinement for $k=1,2$. It tests all ten starts. It uses $p=3/5$ and $\lambda=1/2$. The exact gains are $3/50,9/250,27/1250$.

## Asymptotically efficient word testing

There is a weaker objective yielding a limit theorem without any state or sign targets. Exercise every command word of length $k$ in a cyclic list of length $L_k$ where $L_k/m^k\to1$. A length-$m^k$ list exists by an Euler tour on overlapping queues alone. On repeated execution, every input's empirical state frequencies converge to the uniform law as $k$ grows, including inputs chosen separately for each list. This theorem uses all words over the given menu. It need not hold for restricted command languages.

**Proof.** For a state $y$, put $b(x)=[x=y]-1/|S|$ and let $Ph(x)$ be the arithmetic mean of $h(ax)$ over the alphabet. The equation $h-Ph=b$ has a solution. The kernel consists of constants by propagating a maximum through the connected action. The image consists of all zero-sum functions by rank and the permutation property. Put $M=\max|h|$.

For a fixed input and a word of length $k$ with successive states $x_j$, set $Z_j=h(x_{j+1})-Ph(x_j)$. Under finite counting over all words these terms have zero mean conditional on the prefix through $x_j$, hence vanishing cross products on average. Each has size at most $2M$. Telescoping gives
$$
\sum_{j<k} b(x_j)=h(x_0)-h(x_k)+\sum_{j<k}Z_j.
$$
By Cauchy–Schwarz, the average over words of the **maximum over all starting states** of the absolute block mean is at most $2M/k+2M\sqrt{|S|/k}$. To see the maximum bound, take the square root of the sum over all starts of the squared $Z$ sums before averaging. This permits arbitrary dependence of the input on its window.

Over a full return, the mean of the overlapping block means is the original state-frequency error. Each command word appears at least once per list, so its absolute value is bounded by
$$
2M/k+2M\sqrt{|S|/k}+(L_k-m^k)/L_k .
$$
All terms vanish. No law of random execution was used. The arithmetic mean above counts words required by the testing task.

The same argument proves convergence along a single infinite deterministic stream when each fixed-length word has limiting frequency $m^{-k}$ for unbounded $k$. For example, concatenate in increasing lengths all words of each length in lexicographic order. For fixed $k$, in completed length-$j$ batches the internal occurrences are exactly balanced at each offset, and boundary losses are at most $(k-1)/j$. For partial batches, split the initial segment of the lexical list into at most $m-1$ full subtrees of each suffix length. Subtrees with suffix length below $j-\lfloor\sqrt j\rfloor$ contribute $O(jm^{j-\lfloor\sqrt j\rfloor})$ ticks, negligible relative to the preceding batch. In all others the fixed prefix and boundaries cost $O((\sqrt j+k)/j)$ and the remaining internal occurrences balance. A final partial word costs at most $j$ ticks. This gives the asserted limiting word counts for the packet alphabet.

## Evidence boundaries

Use the [prepared study environment](../../Verification.md#reproduce). Run these commands in this directory.

~~~bash
bash replay.sh | diff -u lean.log -
python3 -I check.py | diff -u check.log -
~~~

Both checks exited zero in the pinned environment. [Lean](lean.log) covers the all-size prefix equivalence. The group count, Euler constructions, necessity argument and limiting theorem are written proofs. The small finite replay checks the action directly. None of the test objectives is an execution requirement inferred from the passive packet.
