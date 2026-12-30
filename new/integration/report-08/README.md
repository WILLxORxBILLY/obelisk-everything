# Report 08 · Games, repair and reversible realization

[Offline interactive atlas](index.html) · [Dependency diagram](figures/01-bridge8.png) · [Commitment game](figures/08-design8.png) · [Verifier](verify.sh) · [Source map](09-dictionary.md)

The central question is **what must already be installed when a challenge arrives**. A forced future can be represented by a table that no authorized player can consult. An accessible table may still require extra memory for a reversible update. These differences produce measurable losses in finite games.

### Operational reduction

Fix the cases, the legal game with actual private information, the observations retained at each decision, the couplings of shared ports, the initial resources and the permitted terminal tests. For each design form one column for each lawful **whole strategy**. A row is a complete adversarial challenge, including the opposing contingent plan, and if needed a recommendation that must be compiled. Store the law of the priced terminal label at each cell. Identical local decision keys must have identical prescriptions. Gluing means equality of a shared witness on the actual run before marginalizing it.

In the finite shared-lottery model, test a candidate response table by minimizing the largest row total variation over a **single mixture** of columns. For unrestricted access to the ideal plan take the worst ideal plan. For local compilers stack the recommendations into the same test. For fixed hardware put the minimum over designs outside that comparison. Acceptance produces a working compiler. A failed test at a design produces a game of terminal events witnessing the loss. In the rich class of [Theorem 1](01-games.md) this is exactly the greatest Bayes value loss and greatest randomized security loss, with the stated row offsets. Restricted payoffs, independent seeds and a charged quantum carrier require their own feasibility sets. [Theorems 9–10](10-commitment.md) show how both changing the order of choice and requiring physical reuse change the result.

The smallest example with all binary questions on three cases gives the following exact worst-case errors.

| Access after encoding | Error |
|---|---:|
| One bit, request known before encoding | 0 |
| One bit, request arrives later, private coins only | 1/2 |
| One bit, request arrives later, common random code index free | 2/9 |
| One qubit, request arrives later, even after any number of cyclic ticks and inverse ticks | 1/5 |

For singleton questions equality in the dimension bound is equivalent to an equiangular tight frame with the required unitary action. A cyclic port requires equal multiplicities of nonzero ordered spectral differences. A static qubit tetrahedron attains error $1/4$ on four such cases. Requiring a single reusable four-cycle raises the exact minimum to $1/3$. This is a separation for mixed preparations as well as pure ones.

### Proofs and dependencies

| Chapter | Acceptance criterion or result | Inputs |
|---|---|---|
| [01 · Interactive comparison](01-games.md) | Contingent response tables, dual games and the strict $1/8$ versus $1/12$ payoff-box example | Actual causal and payoff rules |
| [02 · Least repair](02-repair.md) | Minimal incompatible families give the exact message alphabet. Pair conflicts suffice for deterministic audited decisions | 01 and message access |
| [03 · Common carrier](03-carrier.md) | Invariant covers or transported projections for permutation calls. Partial actions by bounded Gram feasibility | Legal joint cases, challenges and inverse equations |
| [04 · Clocks](04-clock.md) | Exact Fourier and divisor optimizations for promised pairs. A common tick costs $3^k$ quantum dimensions on the specified product | 03 and the promised endpoint menu |
| [05 · Signed returns](05-defect.md) | $D=L^*L$, the polynomial prediction game, Toeplitz feasibility and geometric entropy | Supplied sign law and retained projection. Periodic completion uses 04 |
| [06 · Growth powers](06-powers.md) | Every rational $0<a<1$ occurs as $\log D=\Theta(T^a)$ on a fixed partial graph at fixed interior tolerance | Reports 05–06, no released outcomes |
| [07 · Release frontier](07-frontier.md) | Finite tests at unlimited depth for independently periodic positive delays. Allowing an exceptional delay one admits an RE-complete family | Actual restored point. Hardness from hidden-return 08 |
| [08 · Precision audit](08-intervals.md) | A localized paired spectral inequality and a smaller sampling bound | The ten-vertex experiment of Reports 05–07 |
| [09 · Source audit](09-dictionary.md) | Original D4–D7, F15–F22, all 32 dictionary entries and the peer results with their distinct assumptions | [Branch snapshot](../pins/52.tsv) and [inventory](../pins/inventory-52.txt) |
| [10 · Commitment](10-commitment.md) | One compiler across challenges, exact bit and qubit games, equality under reversible transport | 01 and 03. Cyclic averaging from 04 |

The counted December control has 294 occupied record labels. Adding the actual sharp sign costs two repair symbols, 302 total labels, eight additional linear dimensions, one scalar polynomial residual direction, or four dimensions for the complete scalar rotation orbit, depending on the specified resource. Fourth return one coexists with positive defect. A game paying for both bits on a common run can require a witness invisible in either marginal.

**Scope.** The exact rational-power result gives examples, not a classification of all finite graphs. Irrational powers remain undecided here. The paired interval stress tests preserve the fixed-rate theorem. For inverse-polynomial error on its original graph the new upper bound is $O(\sqrt{T\ln\ln T})$ against $\Omega(\sqrt T)$ in log dimension. The logarithmic gap remains. The earlier unrestricted hidden-predecessor Bloch optimum also remains open. The delay theorem does not supply a universal compiler, and classical hardness alone does not imply quantum hardness. No public date, command history, unlisted inverse, intermediate result or external receipt is granted to the closed terminal devices.

### Evidence

The general results are written proofs. [Lean](Operational.lean) checks 23 discrete lemmas. [Native Obelisk](Operational.obl) checks 22 judgments with 22 independent single reversals and no new primitives. The [receipt](certificates/finite.log) lists the judgments and axiom checks. The three flagged dictionary entries are checked against the actual executable. None of these tests constitutes formal verification of the analytic theorems.

* [Finite comparisons](checks.py) reconstruct games, contact counterexamples, clocks, the counted parity table, operator identities and delay lifts. [Commitment checks](commitment.py) independently enumerate 16,738 classical encoders for the dual game, compute the exact trine, tetrahedron and square tables and test 55 spectral menus. [Guard tests](guards.py) build seven actual graphs, covering 722 vertices.
* [Matrix and tail audit](audit.py) uses exact rationals and directed Arb arithmetic on 300 noncommuting pairs including 192 singular cases, with $2^{-100}$ relative allowance for the 16,200 hinge comparisons. This numerical allowance is confined to the stress test. The theorem is an analytical inequality. [Data and receipts](certificates/) · [Replay log](certificates/replay.log).
* [Build](build.py) embeds the sources and prior interactive fixtures. [Browser checks](render.py) exercise the new controls and prior precision controls across five viewport widths. [Interaction receipt](certificates/render.log). Static plates cover [strategies](figures/02-play8.png), [clocks](figures/03-clock8.png), [returns](figures/04-signed8.png), [powers](figures/05-power8.png), [releases](figures/06-limit8.png) and [mobile](figures/07-mobile.png). Power plots show the functions in the order bounds, without fitted constants.

Build the pinned engine as described in the archive and set B to its executable. From the archive root run

~~~sh
bash new/integration/report-08/verify.sh --render
~~~

Omit the flag for the full mathematical and native replay without Chromium. The archive contains Reports 01–08, their sources, the earlier channel proofs, the engine projection and an integrity manifest. The historical documents and peer proofs linked at pinned commits are external sources.
