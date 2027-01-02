# An uninstrumented region can be forced from the endpoints

**No special probe, command, preparation or readout at the candidate region is required.** A source and a receiver with a causal geometry can force the need for an intervening physical influence. Even a single missing classical bit can be decisive. What the argument identifies is a necessary region or link in a specified physical network. Replacing the interior by a different body with the same input-output process preserves that test.

[Original word execution](native-plane.obl) · [Native correction test](causal.obl) · [Replay](causal.py) · [Arithmetic](Causal.lean) · [Privately commanded socket game](LOCALITY.md)

## 1. Formulate the regional question

Use [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) at acquisition and enactment. The finite cases X are the 256 pending correction grades. S is the information delivered through surviving routes. T asks for the complete correction. The legal native constructions are comparison, discrepancy, selection and signed enactment on the produced bank. C counts bits actually conveyed. The adjacent physical model extends the cases to arbitrary finite-dimensional devices respecting the wiring. The target channel is identity from one input at the source to one output at the receiver, with the receiver deadline enforced. A fixed externally known unitary can be removed at the receiver.

* The endpoints are supplied. At launch give the source half of a fresh maximally entangled state Φ on two 16-level registers. Shield the reference and later bring it together with the already collected receiver output. Pass on the single projection onto Φ. The input is independent of all network memory. There are no postselected trials.
* The network is a finite directed acyclic graph of events. A wire carries a specified number of noiseless qubits or classical bits. Include timing, presence, omitted calls and all other distinguishable communication. Include every bypass. Long-lived memory wires count wherever they cross a cut. Grant arbitrary local processing and arbitrary prior shared entanglement, independent of the fresh input. Prescribed, reliable capacities are needed for attainment. Mere upper bounds suffice for exclusion.
* Remove the candidate region and all incident wires. In the remaining graph, assign capacity one per classical bit and two per qubit. Let C be the least total capacity out of a vertex set containing the source but excluding the receiver. Any returned signals crossing that cut the other way remain unrestricted. No assumption identifies which particular degrees of freedom live at the deleted site. Call every implementation possible on the remaining graph a bypass.

A prerequisite for exact honest identity is at least eight bits of this capacity on the full graph. Assume that prerequisite when comparing honest and substitute implementations. The new game has **no private unknown unitary at the middle site**. [Locality](LOCALITY.md) has one, changing its price.

## 2. The exact price of removing the region

Let d=16 and D=d²=256. The greatest bypass pass probability, even with arbitrary prior entanglement, is

    β = min(1, 2^C / 256).

Moreover no other one-use test accepting perfect transmission with certainty can lower this worst bypass pass. The least half-diamond distance between identity and a bypass channel is exactly 1−β. Thus C<8 is necessary and sufficient for a nontrivial certificate of regional necessity in this model.

**Converse.** Pool the vertices on each side of a minimum cut into two parties and respect the order of all events. Replace every forward quantum transmission by exact teleportation with twice as many classical bits. This upper-bound construction may add unlimited prior entanglement. Pad every forward packet to its declared width. The complete forward transcript has at most 2^C values.

Fix one putative forward transcript t. At the receiving side replay those packets as constants, keeping all reverse operations, responses and correlations in place. The sending side still produces its actual forward messages and keeps a private equality flag, with no postselection or announcement. In this experiment no fresh information can flow forward. By trace preservation, even with feedback and shared entanglement the unconditioned reference and output have product state (I/d)⊗σ_t. Their Bell pass is 1/D. Its positive subensemble in which every message matched t contributes at most 1/D. This subensemble has **exactly** the passing mass of transcript t in the actual experiment, by composing the same instruments along the matched history. Sum over t. This argument permits quantum backward traffic and arbitrary correlations between the classical messages.

**Construction.** Integral maximum flow supplies b=min(8,C) bit paths, accounting for shared edge capacities. Each qubit edge can carry two classical bits by dense coding with a prior pair on that edge. The source teleports the input using a separate source-receiver Bell pair. In the original basis the 256 equiprobable Bell outcomes are the grades J_t. Transposition and inversion only change their scalar. Send the first b native comparisons against the eight original generators. For each received string the receiver uses the inverse of the first compatible grade. These are 2^b different representatives because the form is nondegenerate. The residual channel is a mixture of grades, with identity weight 2^b/256. The other grades have zero trace. Therefore every remaining case fails the Bell test with certainty, and the converse is attained.

**Optimal test and distance.** Every perfect-completeness test must accept the identity component of this bypass mixture. The same linearity gives minimum worst-case acceptance (1−α)β when false rejection at identity may be α, attained by an additional independent rejection coin. The Bell test lower bounds half-diamond distance by 1−β for *every* bypass. The mixture achieves this by convexity, since half-diamond distance between channels is at most one. The endpoint verdict is a single bit. If C≥8, the bypass can implement the actual identity channel even on entangled continuations.

**Every scalar score, including deliberate failure.** The full set of exact Bell probabilities compatible with the bypass is

    C = 0      {1/256}
    C ≥ 1      [0, β].

With no forward path the channel is constant, and every such channel has exactly 1/256 Bell pass. With one or more forward bits, flip one conveyed comparison at the decoder. Every residual grade is now nonzero, giving probability zero. Mixtures with the optimal decoder realize the whole interval. Thus even *below* 1/256 a perfectly calibrated result can witness causal influence across a disconnected cut. The test concerns dependence, even when the device fails at faithful transmission.

A single measured population probability p therefore defines the complete family of regions indispensable **to reproduce this statistic**. For each candidate deletion calculate its directed minimum cut and exclude it exactly when p lies outside the corresponding set. Equivalently, p=1/256 needs zero bits, 0≤p<1/256 needs one bit, and p>1/256 needs precisely ⌈log₂(256p)⌉ bits. Each feasible deletion has its own witness network. It need not be possible to avoid all individually dispensable regions at once. For instance either of two disjoint eight-bit routes can be omitted separately, though one must retain some route for perfect transmission. A fixed candidate requires only a standard polynomial-time maximum-flow calculation on the declared graph. Listing all candidate subsets can itself require exponentially many entries.

**What is the smallest fresh setting?** A Bell input needs no random classical setting. In the alternate classical game ask the sender to convey a uniform private label from M≤256 native grades, read once by the receiver. Under the same entanglement grant the exact bypass success is min(1,2^C/M). The fixed-transcript proof now has unconditioned guess probability 1/M, and sending a representative address per class attains it. Thus the least classical challenge alphabet which can force a gap is 2^C+1 when C<8. For C=0 the first two native grades suffice. This asks for influence only. A private label delivered separately to the receiver would defeat the inference.

## 3. What the result forces even without a physical clamp

For a fixed implementation let p be its true Bell pass. Imagine replacing the entire region by any previously prepared independent output resource, discarding all inbound systems there. Such a replacement is already available to the bypass by prior sharing at the remaining vertices. If p>β the implemented channel has half-diamond distance at least p−β from **every** such clamped implementation, by the same binary measurement. At C=0 the corresponding lower bound is |p−1/256| from the full scalar set. No clamp had to be physically installed. In particular no realization can move all fresh influence away from the region while retaining the same behavior within the capacity limits.

The lower bound is sharp. For a parallel b-bit bypass and 8−b additional bits through the region, use the b native comparison bits everywhere. Put the remaining bits through the region with probability h, otherwise use a constant suffix. Clamp to that suffix. One may use any linear section of the received prefix by completing its address with zeros. Then

    p = β + h(1−β),    half-diamond change = h(1−β).

The second equality follows from the grade mixture and the Bell lower bound. A **classical preselected** mixture between a bypass and an unrestricted route must have active weight at least (p−β)/(1−β). A coherent process without such a mixture has the distance conclusion. An individual passing trial does not by itself identify the route.

For n trials under the bypass null the chance of n passes is at most β^n if the assumptions hold conditional on every past record, including a fresh input each time. Independent saturation attains it. For a predeclared conditional upward error allowance ε, use min(1,β+ε) instead. These are prospective probabilities.

## 4. A spatial anchor with no trusted interior

Place source and receiver at −L and +L along one axis with L>0. Time runs from 0 to T in a specified common frame. Every influence follows a continuous path of speed at most v. For T≥2L/v every such path must cross the median plane within the disk of radius

    R = √[(vT/2)²−L²].

Indeed a crossing at transverse distance r requires at least √(L²+r²)/v time on **each** side. At that radius its time lies in [√(L²+r²)/v, T−√(L²+r²)/v]. The bound is sharp for speed alone. Two straight segments through the midpoint time realize every allowable radius. For any smaller closed disk a bent route avoiding it is possible if sufficient capacities are available there. At T=2L/v there is just the central crossing at time L/v. At shorter deadlines no source-to-receiver path exists even through the proposed region.

Removing the entire disk in its permitted time window leaves no causal route, hence C=0 for every such graph. At any true pass probability different from 1/256, the experiment forces physical influence through that spacetime region, **even though nothing was addressed there**. One can intersect this conclusion with a known restriction on propagation paths to obtain a smaller separator. The example L=3, v=1, T=10 gives radius 4. A single co-located endpoint with free local storage supplies no such separation from a remote candidate.

A calibrated geometry, causal speed bound, source independence and a receiver outside the device remain supplied premises. For identifying a particular object, one must further exclude other carriers crossing the disk or charge their bypass capacity. A symmetric exchange of all interior carriers preserves the endpoint statistics. Teleportation shows that a **classical correction** can be the entire intervening influence. Even a forced crossing cannot locate a particular known rotation there. Executing it at the receiver instead gives the same channel.

## 5. When is a quantum resource compulsory?

Refine the model to a **single one-way cut** between two laboratories. Give the forward link q qubits and c classical bits. Bound the initial shared state's Schmidt number by 2^s. Grant arbitrary shared randomness. The exact analogue is

    β(q,c,s) = min(1, 2^(2q+c−8), 2^(q+s−4)).

The preceding bound still applies. On each pure component the Schmidt rank across the labs starts at most 2^s, with reference and fresh input both on the source side. Sending a qubit at most doubles rank by expanding in its two basis vectors. Condition on classical branches. Local operations and classical messages never increase this rank in a branch. After tracing out residual systems the joint reference-output Schmidt number is at most 2^(q+s). A unit vector of Schmidt rank r has squared overlap at most r/d with Φ by Cauchy–Schwarz on its Schmidt decomposition. Averaging gives the last bound. Quantum return traffic would change the initial-resource accounting.

For attainment take q≤4, sending that many input qubits directly. Of the rest assign ℓ=min(s,4−q) to teleportation. Spend u=min(c,2ℓ) classical bits on comparison labels for these Bell outcomes. On z=min(c−u,4−q−ℓ) more qubits measure in the computational basis and send the result for repreparation. Output a fixed state for any residual inputs. The direct channels have fidelity one, the ℓ block contributes 2^u/4^ℓ, each measured wire contributes 1/2, and each constant one contributes 1/4. The whole grade mixture may use completely mixed constants so that the identity component has weight 2^(2q+u+z)/256, exactly the displayed minimum. Larger q allows exact identity. This also proves the same minimax statement. Perfect transmission requires and suffices that both 2q+c≥8 and q+s≥4. In particular four transmitted qubits are compulsory at s=0, however many classical readings are supplied.

## 6. Exact execution and scope

Run `python3 -B causal.py "$OBELISK_LANG"` and `lean Causal.lean`. [Python](causal.py) first executes the original [all-32-word plane](native-plane.obl) and uses its actual comparison columns, produced point and ordered signed products for the four-address example. It then regenerates [the bank program](causal.obl) from native production. Every prefix is tested for coverage of the address and the clean verdict. With seven bits delivered the eighth command separates the cases, while clamping the last bit fails. The replay checks 47 judgments across these two programs, all 65,536 Bell overlaps, 225 cut profiles, and an explicit seven-bit bypass with a one-bit regional repair. [Lean](Causal.lean) verifies the integer transcript sum, the dimension-independent capacity minimum and perfect threshold, and the endpoint gap. The operator and spacetime proofs are above.

The physical arguments use ordinary no-signalling, [teleportation](https://doi.org/10.1103/PhysRevLett.70.1895), [dense coding](https://doi.org/10.1103/PhysRevLett.69.2881), and [integral network flows](https://doi.org/10.4153/CJM-1956-045-5). These are additional mathematical facts, not new language words. The archived interpreter is used with the [documented stand-in](NATIVE.md). No hardware observation or absolute source identity is claimed.
