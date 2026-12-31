# Obelisk 10 · Three probes and one clock

**Hidden return · Tenth report**\
[Offline atlas](atlas/index.html) · [Exact tests](CUTOFF.md) · [Sharpness](SHARP.md) · [Full menu](FULL.md) · [Evidence](LEDGER.md)

**A wait order of twelve is sufficient and sharp for any four one-step comparisons.** This includes all four directed cross comparisons simultaneously. Either endpoint may respond very differently before and after the wait. No lower bound on the noise is required. A finite list of weighted cycles and separating inequalities decides every instance in this class.

**Five step comparisons can force order eighteen.** This is the smallest step count that can defeat twelve. The minimum of eighteen persists over an open box of strictly noisy targets. [Theorem 10.11](FULL.md) gives the exact law and exclusions. A second example with equal noise magnitudes needs sixteen.

![The first bar is an exact minimum. The other bars give sufficient orders for the same target after deleting one comparison.](atlas/06.png)

A general cutoff for all seven steps remains open. This report gives a decision procedure on 109 of the 128 step subsets for arbitrary tail value, sharp thresholds on 1,008 of 1,024 full sign directions, and a computable cutoff under a stated interior promise. It also proves why a fixed lag window fails even in a class with a finite decision.

<!-- page -->

## 1 · One law, three names, two answers

Keep [Report 09](../09/REPORT-09.md)'s recurrent entrance. At any date one can ask a named probe, actually undo it, wait a chosen number of ticks and ask another. All names, all dates and all allowed comparisons use **one preparation**. A finite machine has a permutation $W$ for the wait and three named operations with deterministic binary pre-action answers and actual silent inverses. The public script can choose the second probe after seeing the first answer. Matching each admitted whole pair law suffices for such choices since each transcript follows a specified branch. No third release or hidden supplier is available.

An experiment specifies fair marginals and rational product means. Name the probes $A,C,B$. The endpoint pair $AC$ has a single constant mean $k$ at all gaps from two onward in at least one direction. Finiteness lifts this to all pairs of dates. Indeed waiting whole orders after undo can put any desired relative offset beyond the threshold without changing either point. Conflicting supplied entries fail immediately. A time-reversed index in this argument never enacts a negative wait.

There remain two free local products $AB,CB$ and seven one-step products. A prime means the next tick. For reference the ten positions are
$$
 (AC, AB, CB, BB', AA', CC', AB', CB', BA', BC').
$$
Missing comparisons have no requirement. The trial must obey every specified row exactly. The four cells of a fair pair with mean $r$ are two copies each of $(1+r)/4$ and $(1-r)/4$. A strictly noisy comparison means all four are positive.

A **common period** $p$ means that every supported word may be written cyclically at length $p$. One phase clock can have disjoint orbits. Its order is their least common multiple. Physical points also pay for the word choice, phase and signed copies in our implementation. Seed counts, observable transcripts and the number of probe names are separate quantities.

<!-- page -->

## 2 · What the cutoff buys

[Theorem 10.1](CUTOFF.md) gives a constructive test. Find a template containing the requested step positions, allowing an exchange of endpoints or a reversal of word order. Keep the requested columns of its verified vertex table. A rational probability mixture giving the target is necessary and sufficient. If the test fails, a separating linear form rules out *every* finite order. If it passes, sample the indicated signed word and phase just once. Advance along that word on a wait. Identity reads with identity undos are enough. For $m$ specified coordinates the proof gives at most $24(m+1)$ physical points in this construction.

![The labels give the number of certified step subsets over the number possible. The zero section is computed separately.](atlas/02.png)

In particular this solves the three-probe case if “asymmetric steps” means requests between distinct probes. The remaining candidates in the wider reading need at least five step positions, hence at least one self step. For arbitrary $k$, 19 patterns lie outside the templates. At $k=0$ the count drops to 15. These are counts of patterns left by the proof. Individual vectors there can still be settled.

The size of the menu matters independently of the number of command names. The lower bound on the number of names for general undecidability stays at three. Neither the earlier fixed-family reduction nor its two-probe exclusion is changed.

<!-- page -->

## 3 · A test that needs the whole orbit

A finite plan is a periodic answer table with weights. One may average over a common shift and a common sign in the proof. This converts a question about arbitrary starting seeds into a stationary moment question. It does not impose a new physical law. Local inequalities can then be proved by adding terms whose mean is known to vanish, and telescoping a potential around each cycle.

One additional inequality is essential. On a word, let
$$L=(A+A'-B'+B)/2.$$
Its time average is that of $A$, and $L$ is integral. Multiplying that average by the average of $C$ and using $|L|\le L^2$ yields
$$|k|\le E[L^2]=1+(AA'-BB'-AB'+BA')/2.$$
The two averages multiply correctly because the endpoint constraint holds at every pair of dates. Factoring a single contemporaneous expectation by independence would be invalid.

![Two different impossible targets. Each fits an entire balanced window, with an actual stationary trial law.](atlas/04.png)

[Appendix B](SHARP.md) gives the exact window tradeoff. A fixed lag test first fails at four positions, precisely 3468 and its endpoint exchange. In [C1](FULL.md) the failure survives a positive lower bound on every pair cell arbitrarily close to $1/6$. This is a family of inputs varying with the test radius. It does not prove undecidability or give a single nonrealizable target that passes every radius.

<!-- page -->

## 4 · Why twelve fails on the full menu

Consider the vector
$$x=\frac{63}{227}(-1,-1,1,1,-1,1,-1,1,1,-1).$$
Its forward and reverse edge products disagree on both arms. Every requested cell is either $41/227$ or $145/454$. Every part of this vector is rational. A length-sixteen law exists. For each shorter candidate order we give a bound that holds for every word after adding multiples of the endpoint equations. These additions vanish in the mixture. This last qualification matters since an individual word can violate the tail.

At order ten the maximum is $179/645$, the best value below sixteen. The gap is $2/146415$. [Appendix C](FULL.md) gives the dynamic program that verifies the upper forms and the exact plans that attain them. The [interactive atlas](atlas/index.html) lets the reader vary the order and trace a component. Replacing a clock by a larger one preserves feasibility under divisibility. Numerical order alone gives no such guarantee.

![Equal-magnitude directions. The unresolved orbit includes the example above at its proved lower endpoint.](atlas/05.png)

For independent amplitudes in the full menu, the largest universally feasible centered cube has radius $1/5$. Four dates suffice throughout it. The six signs at consecutive times prove the upper bound. The equal-magnitude test goes beyond that cube along most directions.

<!-- page -->

## 5 · A general cutoff with a joint margin

**Theorem 10.10.** Fix the tail and all specified same-date moments. Work in the coordinates of the requested one-step moments. Let $K$ be the closure of the union of all finitely realizable vectors in this slice. Under the promise that a feasible input $x$ has a supplied positive maximum-norm margin $\rho$ in $K$, period $n=\max(2,\lceil2/\rho\rceil)$ decides finite realization. This works with all seven steps. No separation promise is required on infeasible inputs.

**Proof.** Apply the join estimate of [Report 07 §5](../07/REPORT-07.md) in this fixed slice. Let $Q_n$ be the compact convex set of mixtures of length-$n$ words satisfying the fixed rows and the full endpoint constraint modulo $n$. Let $P_n$ use a balanced law on $n$ consecutive columns with the fixed rows, the endpoint constraint for every pair inside, and the step rows on internal edges. Balance means equality of prefix and suffix distributions of length $n-1$. Both descriptions are rational linear programs. Restriction of a stationary finite table to a block gives
$$Q_n\subset K\subset P_n.$$
Take any vector from $P_n$. Sample one block, join it into a cycle and choose a uniform phase. Every pair of endpoint slots still has mean $k$, including across the join. Local entries are unchanged. Only one of $n$ edges is replaced for the steps. Each product is between minus and plus one. Therefore
$$P_n\subset Q_n+[-2/n,2/n]^m$$
for $m$ requested steps. This argument uses the single cross tail in an essential way.

Suppose the radius-$\rho$ cube about $x$ is in $K$. In every direction $a$, the support maximum of $Q_n$ is at least $a\cdot x+(\rho-2/n)\|a\|_1$. Separation gives $x\in Q_n$. The empty case is immediate. Enumerate the $8^n$ words and [solve the mixture equations](period.py). A positive answer is always sound. The promise makes rejection conclusive.

In fact $K=\bigcap_{n\ge2}P_n$ by the same approximation. Parallel inner and outer tests settle all interior points and all points outside $K$. Boundary points may fail to terminate by this argument. Positive individual cells alone do not give a joint margin.

<!-- page -->

## 6 · What remains to prove

The sharpest outstanding test here is the single sign vector of §4. Its maximum feasible amplitude lies between $63/227$ and $7/25$ in the sense of a supremum. A finite plan attains the lower end. The upper follows from an inequality using five lags. Whether a longer order improves the lower end, or a stronger whole-orbit inequality lowers the upper end, is unresolved. Settling this one orbit would finish the equal-magnitude classification. General inputs would still require a proof for unequal coefficients.

Within this equal-magnitude family, consider a proposed uniform period of sixteen or less. Any plan on that direction with amplitude above $63/227$ refutes it. Conversely, a bound at length sixteen alone cannot prove it. The upper proof must survive *arbitrary* joins. This is the same distinction that separated orders eight and twelve in the smaller menus.

**How to check the result.** [Appendix A](CUTOFF.md) gives the menu classification, edge and orbit inequalities, and the double description argument. [B](SHARP.md) supplies both lower examples and the exact lag tradeoff. [C](FULL.md) covers noise, sign directions and all nine period certificates. The [ledger](LEDGER.md) names the proof objects and their scopes. The [reader guide](README.md) gives commands and the [atlas](atlas/index.html) supplies six synchronized studies, as well as the earlier experiments.

The universal statements combine written proofs with finite integer and rational certificates. Lean checks fifteen parts, including the orbit inequality, telescoping and path comparison. Rust verifies the closed minima independently of the witness tables. Two native experiments check finite distinctions on the indicated clocks. Their generated Lean proofs are retained with the original missing-import failure and an explicit, single-line adaptation. They establish finite judgments only.

The sole geometry in the trajectory display is the previous signed diagnostic under its declared law. There is no assumed embedding of the correlation polytope, no new occurrence law, and no physical reverse command inferred from a posterior or a reversed index.
