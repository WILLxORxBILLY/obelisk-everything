# Obelisk 05 · How many seeds must survive?

**Hidden return · Fifth report**\
[Instrument and replay](README.md) · [Proof appendix](BARRIER.md) · [Evidence ledger](LEDGER.md)

The preparation cutoff left open in [Report 04](../04/REPORT-04.md) **does not exist in computable form** for the full exact problem. Even with a finite public guard and rational probabilities, deciding whether some finite closed classical device works forever is as hard as deciding whether a counter program halts. The reduction needs at most two released colors in a run. Each color alone is uniform. Only the joint laws and the physical cancellation between probes carry the constraints.

One can still decide the question at any given seed budget. The distinction is whether one can compute how many budgets to try. Theorem 05.1 rules this out even if the proposed algorithm reads the entire rational input. Every negative instance produced by the reduction works at every finite horizon with sufficiently many resources.

## Three ways to see the problem

* **A price one can calculate.** Under a fixed menu with flag probability $1/n$, the sharp minimum is $6n$ initial seeds and $6n^2$ persistent states. The same witness attains both. At zero probability finite realization fails.
* **A price one cannot bound algorithmically.** A finite menu of color comparisons enforces linear constraints on private event probabilities. An auxiliary sequence of checks makes a false counter branch impossible at every positive counter value.
* **A failure invisible to local tests.** For every odd number of signs there is a positive semidefinite correlation request that works on every proper subset, with mutually consistent laws there. It fails on the whole set. We compute its sharp total variation repair.

The model is the one-draw permutation device with deterministic emissions and no access to the observer's tape. The experiment supplies the waits, legal continuations, comparison laws and particular inverse equations. The result concerns this class of possible experiments. It does not claim that a particular historical Obelisk process implements a universal machine. The new mathematical result is the reduction and its resource consequences. No source law, inverse operation or selection rule is added.

<!-- page -->

## 1. The small public experiment

After a chosen number of silent time steps $W$ the controller may take any number of auxiliary steps $Q$. It may then ask for a color, undo that probe, optionally take one indicated advance, ask for a second color and stop. There are finitely many probe names. For every legal comparison the first color is uniform on three labels. A fixed table gives the conditional law of the second. The menu can distinguish entry, ordinary time and auxiliary positions. It need not count steps. Choosing the second question after seeing the first is allowed.

![The permitted input structure and one finite realization of the private elapsed event.](atlas/01.png)

**Why this can force a hidden computation.** At each point three palette probes are required to give mutually distinct colors. A fourth probe must differ from the third. This fourth answer therefore encodes a bit relative to the first two. Its own distribution can be perfectly uniform whatever the bit. A global relabelling chosen at preparation achieves that. Some pairs are deliberately missing. Their agreements can vary with time although all prescribed laws remain fixed.

Appendix A shows how allowed pairs impose arbitrary finite systems of local linear constraints on those private probabilities. The first read followed by true undo means the pair refers to the same original seed, even when the second location is different. An unpaired command called return would leave that inference unjustified. The observer retains the first color throughout.

<!-- page -->

## 2. Why a fractional branch cannot evade the test

Represent a counter $n$ by $x=2^{-n}$ and $y=4^{-n}$. At a tested decrement an alleged zero branch of mass $z$ leaves residual coordinates $(1-z,x-z,y-z)$. For a triple $(t,x,y)$ put $G_s=y-2sx+s^2t$. Two endpoint inequalities on each auxiliary step imply every dyadic test $G_{2^{-j}}\ge0$ at the original position. At $j=n$ the residual score is $-z(1-2^{-n})^2$. Thus a positive counter cannot divert even a small positive mass to zero. At zero the separate inequality $x\le1-b/2$ excludes positive decrement mass $b$.

![The proposed residual passes all earlier local scores. The first negative score here occurs at depth four.](atlas/02.png)

The [exact challenge data](data/tangent.csv) use $s=2^{-n}$ and $z=s^2/2$. Double the residual first moment and quadruple the second per step. The depth-$j$ score becomes
$$ (1-2^j s)^2-z(2^j-1)^2.$$
For $j<n$ the first term is at least $1/4$ and the loss is less than $1/8$. At $j=n$ the score is negative. This is a proposed partial assignment, rejected when the next question is admitted. The [Lean proof](proof/Cutoff.lean) establishes transport through arbitrary finite depths over rationals. Appendix A gives the real argument, including finite cycles for honest assignments.

<!-- page -->

## 3. The cutoff and the remaining exact searches

**Theorem 05.1 · Consequence for resources.** Use a deterministic counter program with one distinguished entry, a reset from halt and an extra counter for elapsed ordinary steps. The previous test forces the exact program one step at a time. If it halts we can close a time cycle. Each of its points has a finite checking cycle. A single rational preparation grid and a choice of color order suffice. Otherwise the elapsed counter generates infinitely many different event probabilities.

In fact the initial support must grow at least linearly with the forced duration. Let $E_i$ be the private elapsed event at time $i$, viewed as a subset of the **original** preparation points. Its mass is $\delta 2^{-i}$ for a fixed $0<\delta\le1/4$. Through the first halt at time $T$,
$$ \Pr(E_i)>\sum_{j=i+1}^T\Pr(E_j). $$
Each $E_i$ contains a positive atom absent from every later event. These atoms are distinct. The union has mass less than one, so **at least $T+2$ seeds** are necessary. A computable support bound would bound halting time. No independence, nesting or equality of seed weights was used. Even the elapsed-coordinate demands alone attain this count using nested intervals split at the indicated probabilities.

**What remains effective.** At fixed support cap use [Report 04 A4–A5](../04/COMPLETION.md) to track all surviving subsets at simultaneous locations. At a proposed physical size use the finite guarded cylinder test. Positive instances can therefore be found and optimized by search. For a fixed permutation action, [Theorem 05.2](BARRIER.md) reduces the exact whole-language condition to a convex hull of common deterministic tables. The search over actions has no computable general stopping bound.

**Concrete witness.** In the [compiled example](data/device.json) the root enters an increment, the next test decrements, the following test takes zero and halt resets. There are five time points among 18 locations. The compiler uses 9,216 grid points and six color orders. Its 55,296 initial seeds and 995,328 physical points are explicit upper bounds only. The guard file stores the comparison tables once per public type.

<!-- page -->

## 4. A sharp family with a fixed guard

**Theorem 05.3 · Rare flags.** A time step is a silent permutation. At each position use the palette of Appendix A to hide two Boolean variables, a mark $X$ and a flag $F$. Use pair tests to maintain the palette along the wait. At the root require $X_0=0,X_1=1$. At every date impose the clause
$$\neg X_i\ \lor\ X_{i+1}\ \lor\ F_i\ \lor\ F_{i+1}.$$
Thus each descent meets a flag. The clause is implemented by the Boolean comparisons in A3 and copies across one step. At every date request the pair $(A,F)$ with true undo between its members, using the flag's color. Give each diagonal cell mass $(1-p)/3$ and each off-diagonal cell $p/6$. On a flag the answer is precisely $(A,B)$, revealing the whole palette order. Thus each order has flagged mass $p/6$ without a third read. No direct join with the mark is required.

For $p=1/n$, $n\ge2$, exactly $6n$ positive seeds and $6n^2$ physical points are needed. For $p=0$ no finite device works. All members use the same finite guard structure and a common finite bound on response rank. Only the flag law changes.

![Each row starts at date zero. A different choice of row selects a different flag date.](atlas/03.png)

This is a separate elementary obstruction to any bound depending only on guard size, alphabet and rank. Including the bit length of the probabilities could address this example alone. The reduction of Theorem 05.1 rules out such a repair in general.

<!-- page -->

## 5. Why the device pays twice

**Proof of 05.3.** The point starting on a positive seed eventually returns under the permutation. Its required initial rise must be followed by a drop somewhere on that cycle. Hence each seed eventually hits a flag. In the specified palette and flag cell it can weigh at most $p/6$. This already proves the seed bound and excludes $p=0$.

For each occupied cycle $j$ let $L_j$ be its length, $m_j$ the number of distinct starting points and $w_j$ their total mass. The rise at each start gives at least $m_j$ rises, hence at least as many drops. Distinct drops cannot share endpoints, so each needs a different flagged point. In particular $m_j\ge6w_j/p$. Average the prescribed flag probability over one common period. Each seed visits every point of its cycle equally often, independent of the initial weights. For $N$ physical points this gives
$$p\ \ge\ \sum_j w_j m_j/L_j\ \ge\ (6/p)\sum_j w_j^2/L_j\ \ge\ 6/(pN).$$
The last inequality is Cauchy–Schwarz and $\sum w_j=1$. This proof uses the **supplied** discrete clock and an arithmetic average for a lower bound. It assumes no stationary preparation.

**Attainment.** Choose one of the six color orders and $r\in\{0,\ldots,n-1\}$ uniformly. Make a separate $n$-cycle for each choice, starting at phase zero. Flag phase $r$. If $r>0$ set the mark high at phases 1 through $r$ inclusive. If $r=0$ set it high at all nonzero phases. The former drops from a flag and the latter drops onto one. Each column has one flag per order. The local coloring witnesses can be chosen before applying the global relabelling, so all required pair laws hold without further state.

For any $0<p<1$ finite feasibility follows by mixing this law for $1/n\le p$ with an always-flagged two-phase rise and fall, keeping the mixture choice in disjoint components. At $p=1$ use the latter alone. Thus the feasibility boundary in this family is exact. The stated size equalities concern the reciprocal sequence.

<!-- page -->

## 6. Consistency beyond the odd ring

For fair sign probes with true undo, the complete criterion on a finite graph is membership of the requested edge vector in the convex hull of $(s_i s_j)_{ij}$ over all deterministic sign words. Necessity uses the shared seed. For sufficiency mix each word equally with its negative to get fair margins. Store the chosen word and read it by identity probes. For specified means include one fixed positive anchor and its edges. The equivalent separating inequalities use **all** real edge weights. Checking a positive semidefinite Gram and selected cycles can miss these inequalities.

**Theorem 05.4.** For odd $m\ge3$ prescribe common correlation $-1/(m-1)$ on all pairs. The Gram has eigenvalues zero and $m/(m-1)$. On $m-1$ signs mix a uniform balanced word with weight $(m-2)/(m-1)$ and independent fair signs otherwise. The balanced correlation is $-1/(m-2)$ by squaring the zero sum. Symmetry gives consistent restrictions on every proper subset. On all $m$ the requested mean square of the sum is zero, whereas every sum is odd.

![With five probes, consistent four-probe extensions and a positive Gram still miss the global obstruction.](atlas/04.png)

The average correlation must be at least $-1/m$. A pair correlation can change by at most twice TV. Uniform words with sum $\pm1$ attain the bound on every pair. Thus the sharp worst TV is $1/[2m(m-1)]$. For $m=3$ this is the $1/12$ gap at the quarter-error triangle in Report 04. No fixed proper-subset order suffices as the graph grows.

<!-- page -->

## 7. When an actual retained actor matters

Use [Blueprint's two-target control](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ddec84acad45adf724a4f89182199d8e64b6b8d/new/blueprint-cyclic/REPORT-03.md). Initialize independent target bits $X,Y$, each one with probability $1/4$. A fair bit $K$, independent of the targets, acts first on $X$, then on $Y$. The two controlled XOR updates permute the eight points. The first output is $A=X\oplus K$ and the second is $B=Y\oplus K$. Their XOR is $X\oplus Y$ on **every** history. Separate fair readings alone would miss the associated constraint on the pair moment.

![The lower row gives the outcomes retained by the test that the first mark is one.](atlas/05.png)

The exact law in order 00, 01, 10, 11 is $(5,3,3,5)/16$. Keeping the first one gives conditional probability $5/8$ of a second one. Replacing the actor for the second toggle with an independent fair draw gives $1/2$. A Bayesian update changes the conditional prediction by $1/8$ under reuse. The actual redraw is a change of mechanism. A closed machine could store that second independent actor from the start at an additional preparation cost.

The [native actor control](native/Actor.obl) proves cancellation and checks what the displayed bits alone can recover. At the moment of dispatch, the operation needs the actual bit or an equivalent retained control. Knowing the posterior does not supply it. For the historic sign with weights two to one, reuse instead gives the three-state closed stream of [Report 04 §9](../04/REPORT-04.md). No fair prior has been substituted there.

<!-- page -->

## 8. A sharp boundary at a single read

**Theorem 05.5 · One terminal color.** Consider finite deterministic public graphs with silent permutation steps and at most one final read, on an independent single preparation. Prescribe a distribution for each legal terminal name. Use dedicated read letters which are never silent steps. The finite profile test in [integration 03](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8f41295217755cd5b8b6367d8f985274123e4c22/new/integration/report-03/01-partial.md) decides existence even when the device must emit the final color deterministically from its initial randomness. In this class it gives an effective support bound.

**Proof.** A finite machine supplies a tuple orbit of all initial seeds. At each tuple collect the public vertices reached there. Each common terminal name has the same law at that tuple because silent steps have not conditioned the preparation. These sets are compatible profiles. Counting locations and each letter's edges gives the two equal transport marginals and root coverage. Conversely clear denominators of a feasible rational transport. Match the copies to obtain a finite permutation action carrying all needed distributions. For paired letters impose the reverse requirements on each edge as in Report 04.

For each location and name cut the unit interval into intervals of the specified outcome probabilities. Refine all these partitions together. Sample one resulting interval at preparation. Keep it unchanged while moving the location. It now determines every required terminal color. With $d$ locations and alphabet sizes $b_a$, this costs at most
$$1+d\sum_{a\ {\rm read}}(b_a-1)$$
seeds. A read may act as identity. Unused names need no cuts. No pair join is prescribed, so these simultaneous choices are legal. This upper bound can be loose.

A terminal stochastic sampler in integration is a different size contract. Here the interval index is charged. The reduction of A1 uses the same public finiteness but permits a second color after undo. Thus for these finite public graphs the jump from one to two releases is enough to lose decidability. A legal pair can always be packaged as one joint **name** if its component semantics are discarded. That replacement erases exactly the shared-probe and cancellation constraints used here.

<!-- page -->

## 9. Controls against overextension

**Delayed independent reads.** With first date fixed and delays 1 through $H$, [04.7b](../04/REPORT-04.md) forces $N\ge H+2$. Equality forces uniform weights and all dates pairwise independent. Four seeds and six states work at $H=3$, where five would violate divisibility by four. The simultaneous subset equations must respect the translated sign columns. A separate return command that swaps two fair bits bypasses the true-undo condition. An infinite tail containing every positive delay is already excluded by recurrence.

**Availability and refusal.** Two live sources with different marks and two identical public sinks give three predictions and four physical states under observable phase and a promised single advance. Reporting availability is a terminal demand. A repeatable command that refuses and stays at the sink forces $2(H+1)$ states through horizon $H$ from the two starts. At unequal depths cancel the common power in a putative collision. This would identify a live mark with a sink. The required distinct points can be put on two cycles. No internal completion makes a missing letter callable.

**Nontransitive overlap.** On three points let the same probe request zero, be absent, and request one respectively. The middle is compatible with each outer point. The outer points conflict. The two possible minimum assignments have no common greatest compatible quotient. Reporting a disabled flag forces a third class. The compiler never fills an omitted correlation with a probability zero.

**Pulse.** Read $K$, choose $a$ and execute $(U,V)\mapsto(V,U\oplus V)$ and $K\mapsto K\oplus aU\oplus e$. For fresh independent error probability $0<q\le1/2$, even $H$ holds from a known start give $2^H$ positive error transcripts. Every seed gives just one. With only an end sign the expectation from a point is instead $\pm(1-2q)^H$. At full refresh the positive-date terminal distribution alone takes two deterministic prepared colors. With every sign released, the obstruction persists at every finite budget. With a supplied actual visitor slot, [Blueprint](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ddec84acad45adf724a4f89182199d8e64b6b8d/new/blueprint-cyclic/REPORT-03.md) instead prices reachable live copies and digits.

<!-- page -->

## 10. What the comparisons license

[Integration's growth result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8f41295217755cd5b8b6367d8f985274123e4c22/new/integration/report-03/07-growth.md) uses common sharp future distinctions. Its [conditioned terminal decision](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8f41295217755cd5b8b6367d8f985274123e4c22/new/integration/report-03/02-conditioned.md) can close predictive rows using loop powers. The reduction already has finitely many public conditional rows. The obstruction is in the unasked comparisons of those rows on one shared preparation.

[Entropy 19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8ec9bc91759ce7f0ae5a849160651d4206a82374/new/entropy-geometric-frontier-20261228/signed/README.md) obtains higher bias moments from repeated signed comparisons $T_n(m)=\cos(n\arccos m)$. Realizing those as measured time correlations requires a separate clock and instrument. The auxiliary tests here are linear inequalities on masses. The atlas plots only the proved signed scalar chart for a declared diagnostic $X=\pm1$ and record $R$. With $d=|EX|$ and $U=E[1-E(X\mid R)^2]$, radius and height are $\sqrt{d^2+U},1-d$ or $\sqrt U,d$ on the fold. The diagnostic need not be a legal controller read.

[Finster's support comparison](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ac7a8aabeb040693ef3d556d64d12bdf99a9154/new/open-exploration-20261228/finster/support/README.md) uses angular statistics of independent operators and a rooted triple consistency condition. Here all selected probes concern the same prepared atom. The shared methodological lesson is to test whether the proposed pair data can coexist. The finite sign example has obstructions of arbitrarily high order. It implies no bound on an operator price or on the number of angular samples.

**Verification.** The general reduction is a written proof. [Lean](proof/Cutoff.lean) checks the rational tangent transfer, arbitrary-depth induction, branch exclusions and triangle gadget. [Rust](checks/independent.rs) and [Python](compiler.py) check finite controls independently where indicated in the [ledger](LEDGER.md). Raw native certification lacks StandardComplexity. The replay preserves the failure and verifies 19 judgments after deleting only the unused import in separate copies.

**Remaining target.** Decide the one-silent-generator problem with true probe inverses and two released colors. Our computation uses a separate checking direction. The rare-flag family forces large supports with one wait and only pair requests. It excludes bounds independent of the numerical data but leaves the decision question open.
