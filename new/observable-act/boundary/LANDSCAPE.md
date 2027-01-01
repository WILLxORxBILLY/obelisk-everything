# 05 · Eliminate the online gate and the separate supply

**Theorem for the original bank.** Put all five F18 contacts at every state. For each requested sign there is one fixed quadratic real potential on eight binary coordinates of the moving pair. The strictly downhill contacts are exactly the maximal [grant sets](GATE.md) at every reachable state. Each descends by one unit. Every other contact is flat or uphill. This realizes the entire 16-route result without evaluating the grant rule, a reservoir, an E detector, a progress counter or a script at run time. The preferred sign is programmed in the interaction coefficients.

A potential alone permits rest. Under the local dissipation law in §3, every time-complete solution from preparation makes all nine commitments by time 9 in normalized units. It can follow any of the eight words of the requested sign. The stationary fifth service is a full unit of downhill travel even though X remains at 228. There is no choice of a physical law in the original comparison algebra. This is a second conditional realization, independent of the [receiver model](DRIVE.md).

[Exact coefficients, contacts and obstruction](data/energy.json) · [Search and independent integer check](landscape.py) · [Lean](Landscape.lean) · [Native cut](data/Slope.obl) · [Core](data/slope.core.json) · [Interactive replay](Act.html)

## 1. Force the energy from the original distinctions

Use the same [source form and shared turns](SHADOW.md). Write z=(X,W) and let u encode the four A,B,C,D coefficients of X⊕128 in the low nibble and those of W in the high nibble. These are eight linear comparisons up to constants. For each mask m of weight one or two in ascending order from 1 to 255, write φₘ(u) for the parity of u AND m as a real zero or one. For sign g take

    U_g(z) = ½ Σₘ c_g(m) φₘ(u).

The 36 integer coefficients for each sign are the two lists in [weights](Landscape.lean). Constants cancel. Since XOR(x,y)=x+y−2xy on bits, this basis spans all real multilinear quadratics modulo constants. The digits are the original actor coordinates. Degree is relative to this coordinate convention.

Start with the obstruction to observing a grant through the requested sign, scalar level and actor alone. The same record requires opposite decisions. Reopen the cases to the ordered pair of endpoint states of each possible original turn, including contacts excluded from the desired words. For a granted edge z→t impose (φ(z)−φ(t))·c=2. For a rejected contact impose (φ(z)−φ(t))·c≤0. This is a simultaneous separation problem with shared coefficients across *all* cuts. Restricting to the scalar differences of a single function also enforces consistency around cycles. A separate intercept at each step is prohibited.

The discovery LP minimized the sum of absolute coefficient values subject to these constraints after dividing coefficients by two. Doubling the solutions yielded integers. The proof needs no optimality assertion and no floating-point inference. For each sign there are 29 attained pairs, 145 directed contact tests and 32 descending grants. The remaining 113 contacts have nonpositive drop. The loop in [landscape.py](landscape.py) next forgets the target tree and recursively follows only positive drops from (128,64). It recovers precisely the eight words per sign. The native and Swift fixtures check the resulting cut distinctions. They do not solve a real-valued LP. [Landscape.allContacts](Landscape.lean) checks the inequalities on both entire trees by kernel reduction using [Gate.step](Gate.lean). Rejected contacts include changes to W alone, as well as fixed points.

## 2. Sharp order of interaction

* Even arbitrary U=F(X)+G(W) fails. For positive, C must lower (199,7) to (132,7) and (132,3) to (199,3). This forces both strict orders between F(199) and F(132). For negative, B must lower (132,7) to (228,7) and (228,96) to (132,96). Thus cross terms are necessary. Fixed-sign minimum degree is two.
* A universal strict rejection margin at zero is impossible. D connects (132,96) and (132,3) reversibly. Neither endpoint grants the move. Both occur under either sign. Any exact potential must make that edge flat. A physically noisy realization needs a threshold or some other protection.
* With the sign as a ninth **input bit**, the minimum joint degree for exact downhill classification is **three**. Interpolate (1−g)U₊ + gU₋ for sufficiency. For necessity consider all 45 one- and two-bit parities of nine bits. Orient each difference as source minus destination on grants and the reverse otherwise. A quadratic solution would have nonnegative dot product on every row, strictly positive on grants. The [dual field](data/energy.json) lists 20 rows, indices, positive integer weights, vectors, grant bits and contacts. Their weighted sum vanishes in every coordinate, yet grant weights sum to 34. This contradicts strict positivity. [Reconstruction](landscape.py) recomputes the vectors and verifies all 45 cancellations over integers. No unit-drop restriction is needed for this lower bound.

These minima concern this exact maximal menu, fixed coordinates, no hidden operands and strict descent. A subset of the words, other encodings, auxiliary bits or a different decision law could change the cost.

## 3. Derive actual progress in a specified dynamics

Make a finite metric graph on the pair states (X in 128+V, W in V). Give each undirected, nonidentity simultaneous F18 turn a unit edge, retaining actor labels. Involutivity supplies the reverse. Use linear interpolation of U along each edge. This is an explicit continuous interpolation assumption. There is one moving point, hence a single contact in transit. Endpoints are completed writes. Position on an edge is physical state, inaccessible as an extra sensor for selecting an actor.

At any graph point let D be the largest positive rate of energy decrease per unit distance in an incident direction, or zero if there is none. Inside an edge D is the absolute slope. Consider locally absolutely continuous trajectories on [0,∞), with metric speed v, satisfying on every finite interval [a,b]

    U(z(a)) − U(z(b)) ≥ ½ ∫ₐᵇ (v² + D²) dt.

This is a local energy-dissipation inequality with unit mobility. It does not specify any actor or deadline. It is substantially stronger than just requiring nonincreasing energy.

**Proof.** At almost every interior time −U′≤Dv≤(v²+D²)/2. On the preimage of any vertex both derivatives of position in the metric sense and of energy vanish almost everywhere there, by density and absolute continuity. There are finitely many vertices. Integrate and use the inequality to force equality almost everywhere, so v=D and −U′=Dv. At a vertex with D>0 the set of residence times therefore has measure zero. Any nonconstant traversal must descend, since uphill travel would increase energy and a flat edge has zero speed in its interior.

Starting from a reachable nonterminal vertex, every descending exit has slope one. On such an edge the trajectory moves at unit speed and cannot turn back. In detail, each connected interval in the preimage of an open edge, begun at a vertex, must cross to the other endpoint in one unit of time. A constant interior interval cannot be entered along a flat edge from an endpoint. Disjoint unit crossings cannot accumulate in finite time, so there is a first crossing, starting immediately since waiting at the vertex has measure zero. Apply this successively. By the finite contact theorem the ninth crossing reaches a local minimum with no downhill exit, where the solution stays. Conversely, following any of the eight paths at unit speed and then resting satisfies the inequality with equality. Thus existence, forced completion and real choice of histories all hold. No fairness, simultaneous discharge or independent act postulate is used. The dynamical proof is on paper. Lean checks the finite slopes and terminal tree.

**Sensitivity.** For a dry-friction version replace the integrand (including its half) by v²/2 + τv + (D−τ)₊²/2. The same inequality gives v=(D−τ)₊, and downhill motion when v>0. Perturb each vertex energy by at most ε and interpolate again. With τ=1/2 and ε<1/4, unwanted directions have descent at most 2ε, and every grant has descent at least 1−2ε. Exactly the prescribed exits remain mobile. Completion takes at most 9/(1/2−2ε). At ε=1/4 lower the initial vertex by 1/4 and raise every granted neighbor by 1/4. All slopes there are at most 1/2, so perpetual rest now satisfies the law. This is the sharp uniform error radius at that threshold.

## 4. What remains supplied

Contacts, the common write, unit edge geometry, calibrated interactions, starting pair and nonzero mobility are preparation or constitutive assumptions. The dynamical law carries the prohibition on waiting at a positive slope. Ordinary energy monotonicity alone admits the constant trajectory. Without the common write E can act as a self-loop. Neither model establishes a material coupling by measurement. A decisive test would measure all competing contact slopes, including the two-way flat D edge, then release the prepared system with no scheduling input. Recovering which of four paths reached the same final pair still requires independent history evidence.
