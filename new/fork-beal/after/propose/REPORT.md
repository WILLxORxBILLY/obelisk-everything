# Report 08 · Can exclusion make a certificate frequent?

[Interactive atlas](atlas.html) · [Replay index](README.md) · [Exact data](atlas.json) · [Report 07](../replace/REPORT.md)

**The general implication remains open.** On fully disclosed circuits a uniform frequent low-degree proposal for a sound bit verifier would already give deterministic binary recovery. The converse takes a constant proposal with an empty proof and the recovery algorithm as verifier. Under $D_m$ this equivalence survives a substantial weakening. We can dispense with the raw proposal evaluator, and for complete gate assignments even dispense with a single frequent witness. A separate conditional theorem explains why proving the missing uniform construction by a relativizing argument would settle a larger derandomization question.

Start from $C$ of encoded length $H$, with at least half its seeds enabled and the same payload on every enabled seed. $D_m$ supplies one wrong colour from $m+1$ on that promise. The [joint enumeration theorem](../exclusion/PROMISES.md) gives a deterministic list of at most $m$ possible words for **one** common nonblank output. Listing possible answers is insufficient unless the corresponding proofs can be checked. Failure of a restriction or a reply outside the promise supplies no answer.

## 1. Interpolation works even when the sampler blanks

[Proof and clocks](SPAN.md) · [Blank-row plate](figures/span.png) · [Sampling plate](figures/density.png)

Suppose one independently verified word occurs on at least an inverse polynomial fraction of **all** tapes. On the retained tapes only, allow the proposal to choose arbitrarily between $t$ unknown degree-$d$ maps of the tape and add an unknown error from a fixed subspace per map of rank $O(\log H)$. Both $t$ and $d$ are constants. This includes logarithmically many extra shared products over bounded-degree features, with arbitrary reuse and affine output. There may be exponentially many different verified words. Neither the maps nor the hidden choices need to be computable from the syntax.

**Under $D_m$ these conditions suffice for deterministic recovery.** Collect observed pairs and span their joint monomial rows. At a fixed test tape the union of possible candidate lists over *every* training batch stays polynomial. Although the sampler can blank at every test tape, the expected missed mass of the frequent word is at most $R/K$ for $K$ draws and $R$ tape features. A single explicit test set and averaging give one fixed test tape that lists a valid word often. Residue filtering creates at least one genuinely legal single-word branch. Verify independently even when the other branches fail. All new exclusion queries can be prepared before reading their replies.

On the [76-bit circuit and 335-bit formula](native/README.md), tapes 101, 110 and 111 all supply 11. Their augmented feature rows XOR to the row for 100, which is always blank. The checked interpolation trial first reaches half-density at 13 draws. A quadratic perturbation fits the same observed pairs but changes the value at 100. This finite example tests the mechanism. It is not the general generator.

## 2. The tape degree cutoff is exact for this method

[Proof](DEGREE.md) · [Rank plate](figures/degree.png) · [Encoding plate](figures/budget.png)

| Hidden cover with a frequent verified word | Sufficient tape degree in the joint span |
|---|---:|
| $t$ affine maps | $t-1$ |
| $t$ degree-$d$ maps with $d\ge2$ | $dt$ |

At every smaller nonnegative degree there are actual half-enabled even-parity circuits and specified samplers where **every valid seed passes at every anchor**. This holds even with arbitrary word dependence in the features. Below the bound a linear test cannot distinguish the observed rows from those missing pairs. With growing $t$ this defeats a fixed-degree full-span list argument in general. The zero seed still works directly. No computational lower bound on all algorithms follows.

## 3. What would suffice on arbitrary syntax?

[One-level reduction](SHIELD.md) · [Query plate](figures/shield.png)

Let R ask for deterministic dense seed search with a binary promise decision oracle, working for **every** consistent completion on illegal queries. The algorithm sees all of the enable circuit and may make adaptive questions. Under R, each fixed $D_m$ is equivalent to deterministic dense seed search.

The key step spends $k-1$ reserved replies on a $k$-colour source and two on a binary auxiliary question. Under the guessed source colour the auxiliary can be simulated. In any other colour its reserved symbol is protected even when the auxiliary always blanks. A reserved reply therefore excludes a source colour immediately. When the simulated search ends, either an actual seed is verified, or its failure excludes the guess. This descends from $D_k$ to $D_{k-1}$.

R is **also necessary** for a specified interface with disclosed enable circuit and an opaque common mark, allowing arbitrary exclusion replies. It is a sufficient extra premise for ordinary disclosed circuits. Necessity there is unproved. A solver using the entire payload syntax could exploit information absent from the marked interface.

## 4. A conditional barrier to a proof that works with every oracle

[Exact hierarchy proof](ORACLES.md) · [Arithmetic plate](figures/oracle.png)

Assume a base oracle with finite minimum exclusion parameter $t$ and failure of deterministic dense search. For any fixed $q\ge2$ one can construct another oracle with minimum **exactly $qt$**. There is also a variant with no fixed bound but a joint list growing arbitrarily slowly. These quantify over solvers inspecting the whole oracle-circuit description with the same oracle access. The base premise is conditional. We have not constructed an unconditional separating oracle.

Consequently a proof for any fixed $m>1$ that $D_m\Rightarrow D_1$ relative to every oracle would prove [Fortnow’s Conjecture 1.1](https://salil.seas.harvard.edu/sites/g/files/omnuum4266/files/2025-01/ACM%20SIGACT%202024.pdf#page=2). Set $t=1,q=m$. A failure of dense search under $D_1$ would contradict that implication by producing minimum $m$ elsewhere. Dense search then decides Promise-RP by verification, giving the cited Promise-BPP consequence. This explains the strength of any universal proposal proof that relativizes. It does not preclude a proof exploiting ordinary circuit syntax.

## 5. Complete CNF assignments change the target

[Proof and edit bounds](TRACE.md) · [Witness plate](figures/trace.png) · [Exact models](wires.json)

For complete gate assignments the check is a system of quadratic equations. With the hidden cover of §1 on those assignments, only **inverse-polynomial total success** is needed. Some branch and fixed offset carry enough verified tapes. Substituting that branch into the equations keeps degree bounded. Interpolation at a common test point now gives a fixed verified word even if none was frequent in the original sampler. The even-parity control has $2^h$ equally likely full models, with every coordinate of degree at most two.

Appending arbitrary gate histories can destroy this structure. The counterfamily has $h$ independent blocks, $b$ disjoint product columns per block and an exact-half enable test. For pair products and one affine branch with an error subspace of rank at most $s$, the chance of verified success with at most $e$ edited blocks is at most
$$
 \min\left(1,\binom he(3/4)^{\max(0,b(h-e)-s)}\right).
$$
At zero errors and zero data edits the exact full-assignment optimum is $(3/4)^{hb}$. At two products this is 9 of 16 data starts. On just the product wires the three rank-one spaces give 12, 12 and 10 starts. A single growing family forces any bounded-degree, polynomial-branch proposal of this type with inverse-polynomial success to change almost every block on almost all successful trials. The constant zero seed solves that family globally.

**Remaining question.** Can fixed exclusion synthesize such a low-degree cover of successful complete assignments on arbitrary dense circuits? For seed recovery this is equivalent under $D_m$ to deterministic dense search. A less demanding bit proof may hide all seed information. Neither general construction follows here. The original cap equivalence still needs its [separate NP and RP premise](../sensitivity/COLOURS.md). No separation, class collapse, selection rule or totalization has been assumed.

## 6. Checks

[Verification index](README.md) · [Lean](rebuild.log) · [Native and reversals](native/verify.log) · [Rank controls](controls.log) · [Wire controls](wires.log) · [Atlas tests](render.log)

Four handwritten Lean modules check the listed rank, interpolation, character and exclusion lemmas with 22 dependency reports. Native Obelisk checks 48 judgments with 48 individual reversals. The unused missing dictionary import and both certificate routes are documented. The full asymptotic proofs, exact-degree construction, uniform reductions and oracle diagonalizations are written mathematics. The computations are finite controls. This is new work after §07, with no claim of historical recovery or literature priority.
