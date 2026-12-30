# 02 · Passing obligations between components

Use the finite partial presentation of [Report 04 §01](../report-04/01-collision.md). A root is a permitted preparation. One permutation or unitary per command, a fixed terminal channel per named request and the whole persistent memory are charged. We allow mixed preparation. A missing request is a promise. Treat a reported refusal as a result, including any required continuation in the graph. The physical inverses used below are proof operations. In the upper constructions in this chapter commands are independent generators. Explicit physical inverse equations are discussed below and in Report 04. The graph itself is arbitrary, including partial menus, multiple roots, cycles and one-way interfaces.

Write $r(S)$ for the maximum, over request names, of the minimum enclosing trace distance of the targets required at members of $S$. Ignore absent requests. Even a request absent at one member can bind other members. For each nonempty profile $S\subseteq Q$ let $aS$ be the set of defined successors, with an empty result giving no edge. A profile means all its demands apply simultaneously, with every legal future from each member. It is carried by a **single** physical state.

## Theorem 3 · Two thresholds and a finite saturation

The following computation uses only labelled graphs before taking terminal radii.

1. Start with the singleton roots. Close under all nonempty images $S\mapsto aS$.
2. Use the directed graph of current profiles with just these image edges. In each strongly connected component $C$, fold internal edges by forward and backward equality for a common letter, as in [Report 04 §03](../report-04/03-entropy.md). Only internal edges are used in the fold. The class graph of internal edges has partial injections.
3. For a class $v$ let $B_v$ start as the union of its profiles. For every internal class edge $v\xrightarrow a w$ enlarge $B_w$ by $a B_v$ until stable. This includes exits of other members under that same letter. Add all $B_v$ to the profile family, close under images and repeat. Stop when no profiles are added.

There are at most $2^{|Q|}-1$ profiles. Call the final family $\mathcal F$ and define $e_{\rm rec}=\max_{S\in\mathcal F} r(S)$. Let $e_{\rm bd}$ be the threshold from balanced transport, equivalently the maximum radius of simultaneous **group-value collisions** from Report 04. Then $e_{\rm rec}\le e_{\rm bd}$. The following regimes hold for independent generators.

| Tolerance regime | Dimension law for both models |
|---|---|
| $e\ge e_{\rm bd}$ | Bounded |
| $e<e_{\rm rec}$ | $\log_2 D_T(e)=\Theta(T)$ |
| $e_{\rm rec}<e<e_{\rm bd}$ | Unbounded, $\log_2 D_T(e)=o(T)$ |

At $e=e_{\rm rec}$ one gets subexponential dimension with worst error at most $e+o(1)$. In particular **vanishing-error** subexponential realization for independent letters is equivalent to $e_{\rm rec}=0$. For unboundedness under vanishing error use $e_{\rm bd}>0$. These statements decide the robust regimes for arbitrary reducible graphs. At the single remaining boundary $e=e_{\rm rec}<e_{\rm bd}$ the proof using excess error does not decide the exact-tolerance regime in general. Chapter 03 gives exact tests for deterministic registers and additional matching cases.

### Converse with a quantitative constant

A state serving $S$ to depth $n$ serves $aS$ after the update to depth $n-1$ at the same error. Mixtures of states serving the same profile still serve it. Suppose states for every profile in one component are available through depth $n$ with error $u$, in a common machine of dimension $D$. Put $h$ equal to the directed diameter and use $m=\lfloor n/2\rfloor$. In the first $m$ steps form the entropy-maximizing centers of reachable mixtures at each profile, starting with all those states. They still serve their profile for at least $n-m$ more steps. In a window $[t-h,t+1]$ of size $h+1$, transport of a global entropy maximizer from depth $t-h$ puts entropy at least $c_{t-h}$ at every vertex at depth budget $t$, where $c$ denotes the global maximum. Both the next center and the image of a neighboring center are available by depth $t+1$ at the target. By the entropy of their mean and Pinsker their trace distance is at most $\sqrt{2\ln 2\,(c_{t+1}-c_{t-h})}$. Among disjoint windows inside $[0,m]$ one has simultaneous edge error at most
$$
 b=\sqrt{2\ln2\,\log_2 D/\lfloor m/(h+1)\rfloor}.
$$
Depth here is an upper budget, with no idle command assumed.

Give each reflexive comparison cost zero, each use of either fold rule cost two plus its premise cost and each transitivity step the sum of its costs. Isometric invariance in either direction proves that the physical distances of equivalent profiles are at most their costs times $b$. Let $L$ bound costs from class representatives to members. Representatives serve the initial unions with error $u+Lb$. On every class edge their transport error is at most $(2L+1)b$. Every added vertex obligation in the internal closure is obtained by following a path from an initial obligation in the graph of pairs (class, vertex). A shortest such path has length below $H=|C||Q|+1$. Thus these same representatives serve the enlarged $B_v$ with error at most
$$
 u+[L+H(2L+1)]b
$$
and remaining horizon at least $n-m-H$. In propagating an added obligation the actual letter needs to be legal only for the vertex whose obligation is being propagated. A channel can be evaluated on the comparison state even if that state did not arise from a history authorizing that request.

For each saturation round take common maxima of these finite constants. Ordinary image closure consumes at most $2^{|Q|}$ steps by shortest paths. There are only finitely many rounds, independent of $T$. Iterating the displayed bounds gives constants $K,T_0$ computable from these derivations such that
$$
 e_{\rm rec}\le e+K\sqrt{\log_2 D_T/T}\qquad(T\ge T_0).
$$
For example at each round use $n\ge T/3^j$ at its start for sufficiently large $T$ (allow one extra initial factor three for the first image closure), and $\lfloor m/(h+1)\rfloor\ge n/[4(h+1)]$. Sum the resulting square-root coefficients. This gives the exponential lower bound and comparison with the bounded threshold. The full word log gives the elementary exponential upper bound. No branch of a hypothetical public controller is being privileged in this proof.

### Sufficiency with arbitrarily small excess error

The difficult case is an exit whose **enlarged** profile can return to an earlier component. Treating every such transition as an ordinary descending edge would fail. We give a randomized preparation construction with a hard dimension cutoff. Fix the final graph and its internal class graphs as above. Each episode begins at an ordinary profile $S$. While following internal edges of its component, first track the actual profile for a chosen delay $M$, then switch to the folded class of the current profile. While folded, use the internal class transitions wherever present. Those transitions are injections, and the enlarged profile includes every actual successor. If no such transition exists, restart at the image of the enlarged profile. In the initial unfolded part an exit restarts immediately at the ordinary image. Nonempty restart images are in $\mathcal F$. At a stop use a common center for the current ordinary or enlarged profile. Each legal input history stays covered, independently of its preparation choices.

An unfolded exit moves strictly forward in the component DAG. A folded restart can move anywhere. Rank the components topologically $0,\ldots,h$ (give later components larger numbers). For any fixed remaining word at entry, let $t$ count steps until and including the first ordinary exit, or all remaining steps if none. When $M<t$, the folded episode lasts **at least** $t$ steps, because the corresponding class edge exists on each ordinary internal transition. It can last longer. If $M\ge t$ and an exit occurs, treat it as unfolded. An internal step number $M$ ends in the folded state, so this convention covers an exit exactly at step $M$.

Here are explicit choices showing that the expensive steps have small expected total count. Take a small $0<\delta<1/8$ and $L_0=\lceil1/\delta\rceil$. Assign a potential $V_0=0$ and at rank $r$ set
$$
 A_r=L_0,\qquad B_r=\lceil (A_r+V_r+1)/\delta\rceil,\qquad
 V_{r+1}=V_r+\lceil (A_r+V_r+1)/\delta\rceil .
$$
Choose $M=A_r$ with probability $1-\delta$ and $M=B_r$ with probability $\delta$, independently on each entry. Charge one for each unfolded step, **including** an unfolded exit. Also charge one for a folded restart step when it occurs. For the last episode assign terminal potential $V_{h+1}$. For any fixed word, conditional on the past, expected charge plus $V_r$ minus the expected next potential is at most $2\delta$ times the expected duration, as the three cases show.

* For $t\le A_r$ the potential increase pays for the entire episode.
* For $A_r<t\le B_r$ the late choice increases potential by at least $B_r$, paying for its own $t$ steps. To cover both choices even when $t$ is near $B_r$, use the combined bound $A_r+1+V_r+\delta t-\delta B_r\le\delta t$.
* For $t>B_r$ the bound is $A_r+1+V_r+\delta B_r$. With the ceiling this is at most $2\delta B_r$ by $A_r+1+V_r\le\delta B_r$.

If a fold continues to the end the same inequalities only improve. At most $T$ episodes occur on a nonempty word. Summing by conditional expectation gives expected total charge at most $2\delta T+V_{h+1}$. The potential is only a proof device. Bound the number of episodes deterministically by $(h+2)(1+T/L_0)$, since a folded restart takes at least $L_0$ steps and other restarts strictly descend in the DAG.

**Reversible implementation.** Pre-sample the delay decisions as a persistent tape. An integer counter indicates the episode. Store the phase and profile (or class), with the unfolded age up to $B_h$, and absolute time. At a charged step append the old finite control and its time to a log. At an uncharged step the folded shift is a partial injection for that letter in that component. To distinguish histories with a charged last step, the log records a subset of time positions. If different target components share a folded index, include the component name. To undo a charged step from its layer the old entry suffices, and an uncharged step has a unique inverse on its image. For a switch at the delay the step is charged. Thus each letter acts injectively on the prescribed states of each layer. On overflow save one final entry and freeze that sector permanently, increasing time without overwriting anything. Complete partial injections to permutations on the counted register. No command is made legal by completion.

For the cost bound there is no need to log an age of order $B_h$ at **every** charged step. Even doing so costs only $O(\log(1/\delta))$ bits per entry for a fixed graph, since the potentials grow at most polynomially in $1/\delta$. The episode counter can be reconstructed from a restart marker per entry. With charge cutoff $qT$, the time subset costs at most $T h_2(q)+O(\log T)$ bits for $q<1/2$, by the binomial bound. The finite controls cost $O(qT\log(1/\delta)+\log T)$ and the delay tape $O(1+\delta T)$ bits. Take $q=\sqrt\delta$ and, for example, $\delta=T^{-1/[4(h+3)]}$ for large $T$. Then $V_{h+1}=O(\delta^{-(h+2)})$ and the probability of overflow is $O(\sqrt\delta)$ by Markov for **every fixed legal word**, including every stop. Returning an arbitrary state on overflow therefore gives error at most $e_{\rm rec}+O(\sqrt\delta)$ and $\log D_T=O(T\sqrt\delta\log T+\log T)=o(T)$.

A smaller seed suffices. Sample $O(T^3)$ entire plans and average uniformly. Hoeffding and a union bound over all words, roots and stops give a list with at most $T^{-1/2}$ additional overflow probability on each for large $T$. Hardwire the choices by plan index and episode counter. This gives $O(\log T)$ preparation entropy, or a coherent initial superposition in the quantum machine with zero von Neumann entropy. It does not convert the guarantee into zero overflow. At fixed $e>e_{\rm rec}$ the slack absorbs both errors. The unboundedness claim is the sharp group-collision test of Report 04. No conclusion about exact equality at the lower threshold follows from the cutoff.

### Inverse discipline

The lower proof holds unchanged for devices with additional paired or involutive letter constraints. The upper proof uses free completion for each input. An actually callable reverse that is an independent letter is fully included in the graph. An equation identifying its unitary with the physical adjoint is stronger. In that contract the group-collision criterion of Report 04 includes the extra relations and may forbid even a finite word. The step clock used in the upper proof cannot simply be assigned to both directions. We do not infer its validity under that extra equation.
