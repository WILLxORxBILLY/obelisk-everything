# 03 · When waiting becomes impossible

## 1. What is forced

Static algebra admits an indefinitely unchanged realization. The stronger question is whether one can **derive** progress from an independently stated local constitutive law, without a next-letter script, tick input, scheduler fairness, probability distribution, per-act progress axiom or external start pulse after preparation.

Here is one sufficient realization with an exact converse in its model. The mechanism uses the [two operands and grant network](GATE.md), one finite source and a bounded receiver. A standing pressure difference drives flow. An act is the only ordinary way to clear a unit of receiver capacity. Waiting is allowed. The constitutive law contains no lower bound on the number of acts.

**Result.** With equal normalized capacities, receiver limit C≥1, at most L total diverted units from the source, and a grant tree requiring N unit commitments on every path, every admissible time-complete trajectory finishes in finite time exactly when

    S > (N−1) + 2C + L.

For the original nine commitments with C=1, L=0, this is S>10. At 10, eight changes occur in finite time and the ninth can remain pending forever. At 11 with unit conductance, in the lossless model all possible runs finish at time log(55)/2 ≈ 2.00366659. Their words depend on tie resolution. Their requested sign does not.

**Application to the two-operand gate.** Let m be the Hamming weight of the live coefficients p of X⊕128. The number of completed commitments on every reachable pair is m if Q(W)=0 and 9−m otherwise. This is a proof quantity, never a clock input. A granted paid hit changes X. E instead changes W. Thus each debit can be coupled to a nonidentity change on the pair. The identity B(X,W)=1 keeps the flow path open until the controller halts. The controller need not be told that E happened. Its own next comparison recovers the evidence.

## 2. What is supplied

This is an additional autonomous hybrid model in mathematical language, **not a new .obl word**. The positive flow path, loaded initial imbalance and exclusive discharge coupling are specified implementation assumptions. It is an existence proof for a class of realizations, not an empirical discovery of a physical Obelisk law.

Let s start at S, y at 0 and j at 0. Source and receiving amounts are nonnegative. While a grant is available the continuous equations between commitments are

    f = κ B(X,W) max(s−y,0),        κ > 0
    ds/dt = −f,                     dy/dt = f.

Allow optional source loss with nondecreasing cumulative amount ℓ≤L, subtracting dℓ from ds, including an initial diversion up to S. Equivalently s+y+j+ℓ=S at all times. Require y≤C. There is no overflow, saturation cutoff, independent drain, or feedback reducing κ to zero at capacity. A discrete commitment may occur when y≥1. It spends exactly one unit by y ← y−1 and performs exactly one of the current grants on both operands. No other state writes. There is no rule requiring a commitment as soon as one is enabled. Once no grant remains, disconnect the source. Time is continuous, paths are right-continuous with one post-jump state at each instant for C=1. One may serialize multiple simultaneous grants for larger C. A trajectory must account for all future times, or be maximally extendible under these dynamics. An arbitrary truncated log is not a claim about its future.

A pressure law of this form also results by maximizing (s−y)f−f²/(2κ) over nonnegative flows on an open contact. Completing the square gives the stated unique maximizer. The variational law is another specification of the coupling. It does not follow from a binary comparison. Between events, the quadratic storage (s²+y²)/2 decreases at rate κ(s−y)₊² on an open lossless path. A unit discharge decreases it by y−1/2 ≥ 1/2. No added drive is needed after initialization in this idealization.

## 3. Minimum repair and proof

**Upper bound on waiting.** Assume a prefix is unfinished. By the grant proof it has j≤N−1, some permitted next act and B(X,W)=1. At every such time,

    s−y = S−j−ℓ−2y ≥ S−(N−1)−L−2C = δ.

For δ>0 the inflow is at least κδ. The integrated flow, however, is j+y ≤ N−1+C while unfinished. Thus no unfinished trajectory extends past (N−1+C)/(κδ). This is a derived bound. Even an adversary choosing contacts, consumption times and loss placement cannot maintain a pending state indefinitely. At y=C a discharge is allowed, and time cannot continue with positive flow and no discharge. At y<C ordinary flow or a permitted jump extends a finite prefix. There are at most N jumps, preventing a Zeno escape. There are actual trajectories: wait to C at each step and then take any grant. This verifies nonvacuity, including the stationary service.

**Sharpness.** Divert min(L,S) initially and write M for what remains. Wait for y=C before every service. From a state with j debits and no more loss, y approaches (M−j)/2 from below whenever s>y, and otherwise stays still. For M−j>2C it reaches C in finite time. At the first j with M−j≤2C the trajectory can keep waiting forever. Such a j≤N−1 exists whenever the strict inequality fails. Immediately after any previous discharge y=C−1 and the equilibrium is above C−1, so the construction is feasible. The same counterexample works on every branch. More generally the worst-case number of guaranteed commitments is min(N,max(0,⌈S−L−2C⌉)). The [45,684 exact rational cases](flow.py) check the threshold and witness recurrence.

**Exact times for C=1, L=0.** A debit before fullness is illegal and continued waiting at fullness is inconsistent with positive pressure. The first hitting time is therefore forced when finite. At j debits y starts at zero. Until the next debit,

    y(t) = (S−j)(1−exp(−2κt))/2
    Δtⱼ = log((S−j)/(S−j−2))/(2κ)    when S−j>2.

At equality the receiver approaches one strictly from below. For S=11 the nine ratios telescope to 55. No threshold comparison of a software time variable is needed by the grant logic. [All trajectories and exact exponential ratios](data/drive.json)

**Independent finite cut.** Suppose D is the amount already released, including diversion, in integer units. An unfinished realization must satisfy D≤8+C+L. In [Balance.obl](data/Balance.obl) and [Swift](data/balance.core.json), C=1,L=2. D=11 admits both outcomes, 12 forces completion. This is a delivered amount, not initial S. [Drive.lean](Drive.lean) derives the terminal sign from a locally admitted sequence and the strict cut inequality for arbitrary integer-scaled quantities. It also checks the headroom implication. The real ODE, integration, maximal extension and mechanical interpretation above are written mathematics, outside the Lean kernel.

**Strip the coupling, one hypothesis at a time.**

| Removal | Admissible failure |
|---|---|
| Positive mobility | κ=0 leaves the initial state unchanged for any S. |
| No cutoff | A float valve stops the inflow at capacity. The buffer can stay full forever. |
| Exclusive work | An independent drain can spend units while leaving X,W untouched. |
| Finite loss bound | The entire initial load can be lost. |
| Correct paired update | A discharge can move W alone or perform the wrong contact. Mass balance then counts discharges, not the desired services. |
| Grant availability | A broken contact disconnects the source in a nonterminal state. If inflow is instead required to continue into a full sealed chamber, there may be no time-complete run. |
| Strict overdrive | The last threshold becomes an asymptote at equality. |
| Capacity ≥1 | No unit debit is possible. Overpressure may make the model inconsistent. |

## 4. Next irreducible reduction

A measurable imbalance, bounded storage and unique discharge coupling can replace a fairness postulate for this implementation. The missing physical result would be independent evidence for those premises, especially continued inflow near the threshold and the impossibility of discharge without the authorized state change. The equations do not establish those facts about arbitrary hardware. A static table alone admits the stopped extension. If every permitted continuation can be extended by silence forever, a universal finite-time act cannot follow. The boundary has moved to a precise, falsifiable interface.
