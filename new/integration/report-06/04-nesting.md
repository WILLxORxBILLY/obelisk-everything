# 04 · A hierarchy of fixed graphs at fixed tolerance

## Theorem 4

The ten-vertex graph is the starting member. Define $B_2$ to be exactly that graph. For every integer $k\ge2$ we construct a finite graph $B_k$, independent of horizon and error, with one terminal request, such that for either kind of mixed memory and each fixed $0<\varepsilon<\gamma/2$,
$$
 \boxed{\log_2 D_{B_k}(T,\varepsilon)=\Theta_{k,\varepsilon}(T^{(k-1)/k}).}
$$
The positive-error assertion needs only two distinct fixed output states, of distance $\gamma$. With the original pure targets the exact cost in bits is $\Theta_k(T)$, as is the deterministic classical cost below the midpoint. These examples answer the question about other powers at **fixed** tolerance. They do not classify all possible exponents on arbitrary partial graphs.

### A launch with a shared terminal name

For $B_k$, $k>2$, take two upper vertices, resets and exit as in 01, then just two positions on each of two permanent sides. Both position resets are available. A launch is enabled at left position 0 or right position 1. It enters the root of $B_{k-1}$, retaining the side as a context. Within either copy use exactly the same child letters, distinct from all parent letters. A common return letter $y_j$ from any vertex of the child returns to parent position $j$ on that side. There are no inverse equations. A stop is required in a child copy **only** for the child's $A$ demands on the left and $B$ demands on the right, retaining the corresponding answer. There are no other parent demands. The number of vertices satisfies $v_2=10$, $v_k=6+2v_{k-1}$.

The child graph, including all of its legal paths, is the same in both contexts. Thus if their memory preparations are close, a single one of them serves the child's full menu with little loss. This last inference requires one common decoder. A readout informed of the outer side would invalidate it.

## Lower bound by entropy gain from an arbitrary preparation

Strengthen the claim. For any serving state $\rho$ at the root, there exists a distribution over legal words of length at most $T$ whose average final memory has entropy at least
$$
 S(\rho)+b_{k,\varepsilon} T^{\alpha_k},\qquad \alpha_k=(k-1)/k ,
$$
for all sufficiently large $T$. The distribution is for the proof and can depend on the device. Use the supremum $d$ of that entropy gain. It bounds the expected gain of any proof tree that ends with mixtures over legal words, by concavity on forgetting the tree and side. Conditional updates by reversible words cannot decrease entropy on average when their mixtures are taken **within** each state. For $B_2$ the proof in [Report 05 §07](../report-05/07-stretched.md) uses just this budget in both the upper resets and the conditional trials. Indeed after the chosen upper step each side is a unitary image of the same previous mixture of entropy at least $S(\rho)$. Hence the same lower bound holds with this $d$.

Let $\alpha=\alpha_{k-1}$, $n=\lfloor(T-1)/16\rfloor$, $p=n^{-1/(2-\alpha)}$, $m=\lfloor1/p\rfloor$ and $J=\lceil4np\rceil$. For sufficiently large $n$, $p\le1/4$. Use the same entropy-cheap creation of two sides during at most $n$ upper steps and exit. Try $n$ forced vs opposite-biased position trials as in 01, stopping the trials after $J$ launches. A forced trial launches, uses at most $m$ child steps and returns to position zero. The maximum length is $n+1+n+J(m+2)\le T$ for all large $n$. A coupling with $n$ independent coins shows the active probability before each trial is at least $3/4$, by Markov's inequality. Stopped nodes simply keep their current states in the proof.

Write $h$ for squared quantum Hellinger distance and $G$ for the mean of the two fair position entropy gains at an active node, zero on stopped nodes. The forced squared distance $h_f$ is measured immediately after the two complementary resets. Use a **common distribution of child words** on the two sides conditional on the node. The launch and return are common, so this cannot increase $h_f$ by joint convexity. Consequently the paired estimates of Report 05 apply unchanged,
$$
 \sum_{t<n}\mathbb E G_t\le2d,\qquad
 \frac1n\sum_{t<n}\mathbb E[\mathbf1_{\rm active}h_{f,t}]
 \le(24/n+32p)\ln2\,d.
$$
In detail the initial squared distance is at most $4\ln2\, d/n$, the one-step expected increase at most $8p\ln2\,G$ by the crossed square identity, and $h_f\le2h+8\ln2\,G$. This also justifies the estimates for adaptive node-dependent choices below.

Choose $b=(\gamma/2-\varepsilon)/2>0$. Either $d\ge c/p$ for a sufficiently small fixed $c>0$, or the mean probability of being active and having $h_f\le b^2$ is at least $1/2$. In the latter case on every such launch the **left** state serves both child demands at tolerance $\varepsilon+b$. For right-only requirements transport the two preparations through the identical legal child path and use trace distance at most $\sqrt{h_f}$. This works also for mixtures of incoming words since all have the same relevant obligations after launch. By induction choose a word distribution increasing the left entropy by at least $b_{k-1,\varepsilon+b} m^\alpha$ and apply it on both sides. The right entropy cannot decrease. On other launches use the empty word. The expected conditional entropy gain therefore gives
$$
 d\ge np\, b_{k-1,\varepsilon+b}m^\alpha/4.
$$
Both alternatives cost $\Omega(n^{1/(2-\alpha)})$. This proves the stronger induction and the dimension bound including the preparation entropy.

## Upper bound by sampling all levels on one clock

Set $K=\lceil T^{1/k}\rceil$. Independently for each of the $k-1$ levels sample a uniform subset of $q=\lceil C T/K\rceil$ times (cap at $T$). Use one global bit per sample. During an active episode at that level record the position at a sampled position-setting update. These are exit, position reset, return, and at the bottom a bank gate. Each launch or bottom gate has such an update immediately before it. A hit determines the side for the rest of **that episode**, so all deeper activity may be ignored until the episode ends. After $K$ misses freeze that episode as a failure instead. On the bottom level use the bank log until freezing. On higher levels start a child episode at every miss before the cutoff. A previously closed child's stored bits are never used in a new episode.

For any one stop at most $k-1$ episodes on its ancestry matter. Their identities in the legal word exist independently of the sampling, even for ignored episodes. In each, failure needs the first $K$ distinct preceding indices to miss. Its probability is at most $\exp(-qK/T)$ when $q<T$ and zero otherwise. A successful ancestor supplies the right answer for every required stop below it by the context rule. If the first relevant frozen episode failed, return the midpoint. Earlier failures in finished episodes have no effect. Choose $C$ for a fixed strict slack. A uniform list of $O_{k,\varepsilon}(T+1)$ combined plans suffices by Hoeffding and a union bound over the fixed alphabet. There is no union bound over all visits in the error of a single stop.

Here are explicit storage details. At most $1+K+\cdots+K^{k-2}$ episodes start. Give each a record in start order containing its level, parent, start, exit, freeze and end times as applicable, an active count and a freeze flag. Counters need at most $K$. At the bottom reserve $K$ bank bits per possible bottom episode. Time markers identify the sampled index supplying a successful side. During an ignored descent the current frozen episode needs to recognize only its own parent's return letters, which are level-specific and end that episode even if deeper activity was ignored. Use start and end times to reconstruct the open stack. A launch creating a child appends its record. Its inverse for that letter and layer deletes the new record and decrements the parent's count. A return closing a child marks its end without deleting it. A new freeze is distinguished by time and the fixed sampling plan determines the hit or miss. Every sampled write and bank append is on a designated blank coordinate. These updates recover the prior record uniquely given letter and clock, also when a frozen sector ignored the command, as changes in record status carry the current time. They extend to permutations. The bit budget is
$$
 O_k(q+K^{k-1}+K^{k-2}\log(T+2)+\log(T+2)).
$$
The index of the list costs logarithmic seed entropy or admits pure coherent preparation. This proves the matching order.

## The support mechanism and its limits

For $k>2$ use the two parent position intersections across sides, through time $t$, of smaller dimension $d_t$. Let their common intersection have dimension $w_t$. Resets give $d_{t+1}\ge2d_t-w_t$. Launch sends the common intersection to both child contexts. Choose fixed child words to an $A$ and a $B$ obligation. Images of the same $w_t$ directions along these two words are direct by the terminal support test, one using the left and one the right obligation. The **same return** $y_j$ maps both into the next position intersection. Thus for a fixed maximum macro length $M$ including launch and return, $d_{t+M}\ge2w_t$ and $3d_{t+M}\ge4d_t$ by monotonicity. Upper resets and exit start this growth as in Report 05 §05 with base $(4/3)^{1/M}$ up to constant rounding. A full tape gives the exponential upper. This argument uses zero support intersection for exact mixed devices, or disjoint tolerance balls for deterministic classical points.

Removing the side-dependent launch guard allows a common launch from a single synchronized position. In that modification, if the entire child is already exponentially expensive at the chosen error, so is the parent by one entropy-cheap outer reset followed by a common launch. More directly the forced branch then needs no complementary reset. Repeating the same bounded-length pair of child scripts from the close outer states and returning on each trial forces linear entropy by binary Pinsker, since their answers are separated across the two contexts, and common mixtures preserve the initial closeness. By contrast, making just one side eligible for every launch makes every demanded answer the same and one state suffices. Pairwise terminal supports by themselves cannot determine the growth power.
