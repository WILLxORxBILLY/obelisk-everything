# What an occurrence of the anomaly would have to reveal

## What is forced

Take one ordered charged plane and the eleven-term integral cycle used in [the global construction](../joint-acquisition-frontier/QUATERNIONIC-GLOBAL-ANOMALY-20270102.md). Use normalized cochains, so the two terms containing the identity in a slot drop out. Number the eight quaternion elements by i^x j^y z^s ↔ x+2y+4s, using the **product** for the third axis. The surviving triples, with integer orientations, are

    −112  +121  −122  −132  −142  −152  −162  +212  +231.

The distinction between 2 and 6, or 0 and 4, matters even though the pinned cubic only reads their grades. [cycle.py](cycle.py) checks the integral normalized boundary in Q₈ including those signs.

Assume one common normalized source supplies the nine triple phases of either the identity associator or β, in an unknown but fixed junction gauge. Allow at least arbitrary binary changes of that gauge. Each query gives the phase of one of **these nine** triples. Their oriented product is respectively +1 or −1. **Every proper subpanel is useless in the worst case.** In binary gauge, all even flip patterns occur. To see this, use one independent rephasing for each normalized pair. Its column consists of the nine corresponding boundary coefficients mod two. The eight columns

    (1,1), (1,2), (1,3), (1,4), (1,5), (1,6), (1,7), (2,1)

span 256 patterns by direct XOR enumeration. Every pattern is even by the integral cycle. Local pair gauges extend to arbitrary pair gauges on G by setting other entries to zero. Thus the two hypotheses give the two parity cosets. Indistinguishable completions exist along every adaptive path missing a query. Under uniform independent pivot flips and a fair hypothesis, each proper subpanel has zero mutual information about the answer, the full one has one bit. The upper bound also works with arbitrary U(1) rephasings by retaining the orientations.

**Operational importance of the common reference.** A synchronized sign oracle which only enacts diag((−1)^fⱼ) on the nine active paths cannot distinguish the two hypotheses even with arbitrarily many ordinary calls. Complementing all nine signs interchanges parity and gives exactly the same channel. If a single coherent, fixed +1 bypass is added, the optimal exact cost for binary phases is **five** calls. Compare four disjoint pairs using superposition and a two-path interference read, then compare the ninth to the bypass. Each call gives an XOR. Fewer than five are impossible since amplitudes have multilinear degree at most the number of queries in nine independent signs, so the acceptance probability has degree at most twice that. Exact parity has degree nine by orthogonality. Purifying intermediate measurements gives the same bound for adaptive quantum circuits in this oracle model. All gates in the comparison can be real. For arbitrary phases a coherent oriented product experiment instead needs inverse access for the negatively oriented slots or explicit complex readout. No lower bound here concerns other cycles or linear combinations of bars as single queries.

## What is supplied

In [cycle.obl](cycle.obl) comparison columns come from the eight original profiles and the production expressions emitted by [native replay](NATIVE.md). For each coordinate i compute the two input bits by dual comparison and the third comparison η(k,eᵢ). Two nested changes multiply them, then other sums the eight terms. This computes F(g,h,k) by its definition. The generator reruns the same program in batches of 420 on all 6,720 ordered generators. The oriented integer numerators 1,−1,−3 occur 2,056, 2,608, 2,056 times. A second case domain explicitly enumerates the two gauge cosets just proved reachable. The interpreter checks covers for the full panel and all nine negative controls. This finite record test uses a generated truth column. It is separate from evaluating the cochain on actual products.

The classical implementation can compute into a temporary bit by reversible XOR and doubly controlled XOR, accumulate into an output, then reverse the local computation. In a direct serial implementation of the formula with free input bits and linear maps, each monomial needs one temporary AND, one doubly controlled toggle onto the answer and one inverse AND. Thus 216 such gates suffice for the nine bars, one clean scratch bit, inputs retained. This is a Boolean reversible upper bound. It neither counts F18 interactions nor establishes reversible behavior of the Rust evaluator itself. An oracle returning a source phase is an additional resource. Evaluating the formula alone cannot establish that a specimen realizes it.

## Minimum repair and controls

For a source-bound replay, attach a run identifier and the same ordered embedding, convention and gauge domain to each request. Reject mismatched runs or unresolved inverses. This only works if those bindings have independent provenance. With unconstrained separate gauges per bar, a single changed gauge can reverse the result while preserving every underlying class. Conversely a simulator replaying exactly the published outputs under a different occurrence gives an identical native transcript. No deterministic function of that transcript, nor a randomized test with the same conditional inputs, separates the two origins. Freshness and a phase-sensitive read cannot be inferred from grade closure. The same bypass must survive comparison, and no emitted record may distinguish the interfering alternatives. For pure residual records their overlap multiplies the interference term, so orthogonal histories destroy it.

## Next irreducible test

Demand two realizations of each of the nine triples with shared pair calibrations and complementary return paths. Change a junction convention on a pivot, then independently reverse the bypass. The first operation must preserve the oriented product. The second changes the binary answer because the support has odd length. A signal persisting when the path record is fully distinguishable fails the interference interpretation. These are predictions conditional on a supplied device.

Standard query comparisons follow the parity bounds of [Farhi et al.](https://arxiv.org/abs/quant-ph/9802045) and the polynomial method of [Beals et al.](https://arxiv.org/abs/quant-ph/9802049). The bank-specific step is proving the **entire** binary promise cube occurs by admissible gauges on a single nonabelian cycle.

[CycleGauge.lean](CycleGauge.lean) verifies integer gauge cancellation for the nine oriented bars without assuming a gauge bound, then reduces the local xxy pairing modulo two. This formalizes the normalized pairing calculation. Gauge pivot rank, global embedding and oracle cost use the separate finite and written arguments.
