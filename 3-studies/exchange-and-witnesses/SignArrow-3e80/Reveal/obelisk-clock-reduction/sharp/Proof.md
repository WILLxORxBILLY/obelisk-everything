# The Two-Port Visibility Theorem

**The sharp coherent escape horizon on the alternating hexagon is 2d+1.** The bound includes arbitrary complex interference within each monitored history.

Let Pᵢ resolve the identity into six rank-d fibres on the vertices of a hexagon. Let U be unitary, supported on the two incident edges at each vertex. Label the alternating matchings A and B and denote the corresponding move blocks by Tₐ. A word acts in chronological order, first letter on the right of the operator product. A word escapes if it visits at least four distinct vertices, counting its starting vertex. This is independent of the starting vertex by color-preserving rotations and reflections. Write

    Eₙ = Σ K(w)† K(w)       over escaping words of length n.
    S  = sum over arcs C of the largest U- and vertex-reducing space in C.

Use the same fairness premise as the parent study, excluding any nonzero invariant subspace carried on a single edge. For every d ≥ 1 the theorem is

    ker E₂𝑑₊₁ = S.

Here the horizon concerns exact word effects. A state with arbitrarily small escape probability need not be classified reliably in a single trial. The theorem does not assert a sharp time for every possible measurement outside this model.

The earlier proof gave 4d−1. The difficulty in improving it was that the first switch might select either of two different arcs. Waiting for the switch and then starting a second clock overcounts the available dimensions. We charge every return to a side vertex against the dimension it actually occupies. Then a spectral argument separates the possible sides of a coherent input.

**Verification boundary.** This document gives the full mathematical argument. The new Lean file checks the central abstract two-port separation argument with its hypotheses exposed. ReturnBudget.visits and ticks certify the dimension count from the successful suffix and the failed splices. Small checks the d=2 permutation pair. The construction of the two-port system from the hexagon, the feedback and perturbation arguments, and the scalar interpolation data are written deductions. There is no end-to-end Lean declaration of the displayed hexagon equality. Earlier Lean results are identified by declaration below.

## 1. What the record forced

### The Four-Vertex Closure Lemma

The inclusion S ⊆ ker Eₙ holds at every n. Conversely take a vector in the kernel at N=2d+1. Positivity kills each escaping product. Every escaping prefix up to N also vanishes, since the sum of the two next effects is I. We can take a single initial vertex component because each word acts along a vertex permutation. This is the mechanism of the parent lemmas test_iff and localWord.

Choose any nonzero first move and call its directed edge X→Y. Replace the initial input by a lift x at X for which Ux=y is exactly this selected branch at Y. Such a lift exists by ClockReduction.lean, liftMove. In brief, two different source vertices share at most one destination, and unitarity makes their images orthogonal on that overlap. Hence the inverse image of the selected component lives at X. The lifted input still passes the tests, since all its words begin with the selected move.

Write the four consecutive sites as K–X–Y–L. Use Tᵢⱼ for the map from i to j, and set P=T_XY and R=T_YX for this section. Let C_X be the span at X of all returns from x using the two round trips XYX and XKX in any order. Define C_Y from y using YXY and YLY. Each is generated using at most d−1 round trips. The span begins in dimension one and any equality of successive spans propagates.

Set

    H_X = C_X + R C_Y               H_Y = C_Y + P C_X
    H_K = T_XK C_X                 H_L = T_YL C_Y.

Their vertex-direct sum H is invariant. Here are all the checks.

* K and L return entirely into C_X and C_Y. An outward move from K or L would already be a fourth site by time 2d or 2d+1 respectively, tested on the short generators just given.
* P H_X ⊆ H_Y and R H_Y ⊆ H_X follow from closure under the round trips.
* For R C_Y → K, a generator that never visited L already arrived in C_X. A generator that visited L cannot then reach K, since that would escape by time 1+2(d−1)+2=2d+1. Likewise a generator of C_X that visited K cannot go through Y to L by time 2(d−1)+2=2d. For the neutral generators P x=y and repeated internal returns give membership in C_Y. This proves the remaining inclusions.

As U is a finite-dimensional isometry, UH=H. Consequently

    H_Y = P H_X ⊕ U H_L             H_X = R H_Y ⊕ U H_K

orthogonally. Indeed projection of UH onto Y gives the first sum. Incoming vectors from L are wholly in Y, so orthogonality follows from unitarity. The other identity is identical. Also U maps H_Y onto R H_Y ⊕ H_L. To see onto-ness, project UH onto H_X ⊕ H_L, where the only contributors are U H_Y and U H_K. The latter already fills the orthogonal summand U H_K in H_X. Similarly U maps H_X onto P H_X ⊕ H_K. Thus both internal directed spaces have the same dimension r ≥ 1, and each outer space has dimension at most d−r. This balance is derived on the reachable space. It is not assumed of the ambient device.

### The Return Budget Lemma

Use the directed internal space P H_X as the starting space of a round. At Y the unitary just obtained maps an internal input and a returning L input to an internal output and an L output. Identify U H_L with H_L by U. In this chart write the unitary as

    [ A  B ]
    [ C  D ].

An internal passage from Y to X after exactly j visits to L has matrix A₀=A or Aⱼ=B D^(j−1) C for j≥1. Use Bⱼ for the analogous passage from X to Y via K, with its own blocks. Thus one round has matrix Bₖ Aⱼ. A positive j marks L and a positive k marks K. The individual letters retain coherent amplitudes, including any destructive interference.

**Every product of at most r rounds bearing both marks kills y.** Suppose one were nonzero and stop at entry to the second distinct outer site. Before then only one outer site has been used. Minimize the number of visits to that first site over such nonzero prefixes within the same internal passage budget. Its arrival vectors there are independent. If a later one is a combination of earlier ones, apply the remaining suffix to the relation. Some earlier arrival gives nonzero output, splicing out a segment without increasing the internal count. The first site is still visited. This contradicts minimality.

There are therefore at most d−r visits to the first outer site. Starting at time 1 at Y, entry into the second outer site would occur by

    1 + 2r + 2(d−r) = 2d+1.

Each complete excursion adds two moves, one outward and one back. The final entry is already counted as the outgoing move of its internal half-round. The four sites would have been visited, contradicting the record. The splice uses vectors in a monitored branch, never a count of classical paths.

### The Feedback Phase Lemma

Use a separate phase for the number of bounces at each end. For the Y coin put

    A(z) = Σ zʲ Aⱼ = A + z B (I−zD)⁻¹ C,       |z|=1.

Define B(w) at the other end likewise. The contractions D have spectral radius strictly below one. A unit-modulus eigenvector would give a lossless bounce forever on its outer edge, forbidden by fairness. Hence the series and their derivatives converge absolutely. No approximation or averaging of the device is involved.

Write h_z=(I−zD)⁻¹ C. The coin sends (v,z h_z v) to (A(z)v,h_z v). Taking inner products at phases z and z′ gives

    I − A(z)† A(z′) = (1−conj(z)z′) h_z† h_z′.

Consequently A(z) is unitary, and differentiation in its angle gives −i A(z)† ∂A(z)=h_z†h_z. Its kernel consists precisely of v with Cv=0. Every positive-bounce coefficient and every phase difference kills such v. The identical statement holds for B(w).

Write U₀=B(w)A(z) on the r-dimensional round space, and define

    P = −i U₀† ∂θ U₀ = h_z† h_z,
    Q = −i U₀† ∂φ U₀ = A(z)† h_w† h_w A(z).

Here θ and φ are the two angles and h_w uses the other coin. These P,Q are positive response operators. We have changed notation from the directed blocks of the closure lemma.

Choose phases maximizing the number m of distinct eigenvalues of U₀. In a small neighborhood all m separated spectral clusters persist and none can split further. On each cluster with orthogonal projector E and eigenvalue λ, both EPE and EQE are scalar multiples of E, including at a persistent multiplicity. For detail, take a small circle enclosing only that cluster. Its projector is the integral of the matrix resolvent around the circle divided by 2πi, by diagonalizing the unitary. It is differentiable, with constant rank by continuity of its integer trace. The common eigenvalue equals tr(U₀E)/rank E. Differentiate U₀E=λE and multiply on the left by E. The terms containing the derivative of E cancel. Thus E(∂U₀)E=(∂λ)E, which gives the two scalar compressions. This step avoids a simple-spectrum assumption.

### The Spectral Separation Lemma

Center the letters at the chosen phases. In a round use A(z) or a positive-bounce Aⱼ on the right and B(w) or a positive-bounce Bₖ on the left. Only the positive-bounce choices are marked. Add derivative letters divided by i, marked at the corresponding end. The unmarked round is exactly U₀. The two single derivatives give U₀P and U₀Q. The simultaneous derivative letter is U₀QP, by the product factorization. All mixed words through r rounds still vanish by absolutely convergent expansion. Crucially, an unmarked letter is the phase sum, not the zero-bounce coefficient.

A P-marked letter kills ker P. A Q-marked letter without P kills ker Q. Setting all but two marks to the unmarked round therefore yields, for 0≤a≤a+t≤m−1,

    Q U₀ᵗ P U₀ᵃ y = 0       for t≥0,
    P U₀ᵗ Q U₀ᵃ y = 0       for t≥1.

The same-round order matters. In Lean these are the two Mixed conditions, obtained in ordered and bondSeparation. We now prove they split y.

Let n=m−1. Let f(s)=∏λ(s−λ) over distinct eigenvalues, with descending coefficients 1,c₀,…,cₙ. Define b₀(u)=1, bᵢ₊₁(u)=u bᵢ(u)+cᵢ, and vᵢ=bᵢ(U₀)y. Polynomial division gives

    Σᵢ₌₀ⁿ sⁿ⁻ⁱ bᵢ(u) = (f(s)−f(u))/(s−u).

In particular the sum is zero at distinct roots and f′(λ)≠0 at a repeated argument λ. These are precisely the scalar data of FilterData. Form two vectors

    W(P) = Σᵢ₌₀ⁿ U₀ⁿ⁻ⁱ P vᵢ,       W(Q) = Σᵢ₌₀ⁿ U₀ⁿ⁻ⁱ Q vᵢ.

They are orthogonal term by term. For the Q term at i and P term at j≤i, cancel the common unitary powers and move Q across the inner product. Then Q U₀^(i−j) P vⱼ vanishes because vⱼ uses only powers through j. For j>i use the other order. This is Sharp.perp.

On the other hand the divided difference identity gives

    Eλ W(P) = f′(λ) Eλ P Eλ y = f′(λ) pλ Eλ y,

and the same with qλ for Q. Taking their inner product gives the decisive equality

    0 = Σλ |f′(λ)|² pλ qλ ‖Eλ y‖².

Each term is nonnegative. On every occupied eigenspace either P or Q vanishes there by positivity. Therefore y=y_P+y_Q, where P U₀ʲ y_P=0 and Q U₀ʲ y_Q=0 for all j≥0. The proof uses no cancellation between measurement records. This is the content of Sharp.focus, separate and split.

### The First Mark Lemma

A centered word whose first mark is P kills y_P. A word whose first mark is Q alone kills y_Q. In the simultaneous case take P first. For a mixed word of at most r rounds, the whole input is killed, so the other component is killed as well. It follows that **every** word with a P mark through length r kills y_P, and every word with a Q mark through length r kills y_Q.

For one specified mark, let Vₛ be the vectors annihilated by every word carrying that mark of length at most s. Start at V₀ equal to the whole space. Intersect the kernels of all marked letters with the preimages of Vₛ under every letter to obtain Vₛ₊₁. A plateau propagates forever. Dimension r forces stability by r. Hence the two prohibitions hold at every length, as checked in Sharp.bondSeparation.

Recover the physical zero-bounce coefficient by subtracting all positive-bounce terms from the phase sum, separately at each end. Any physical word containing both marks expands into centered words that retain both marks. Thus **all finite mixed words vanish on y**. A nonzero history ending at the second outer site could be completed to a whole round with nonzero amplitude. Otherwise its state would be forced to bounce forever on one edge, or would be killed by a trace-preserving complete set of branches. Both are impossible. Since the reachable four-vertex system is closed, a fourth site requires both outer sites. So every escape word at any length kills the selected branch.

Repeat for each nonzero first move and each starting component. In particular the original vector is killed by the escape test at 4d−1. The earlier Lean theorem ConfinementClock.Device.fourVisibility identifies that kernel with S. This proves the claimed equality. The parent kernel_mem and available results put the projector in each local dynamical algebra. The center/outer clock and its 2d support test are unchanged.

## 2. What it did NOT force

### The Last Tick Theorem

For d≥2 take the following cyclic strings of site labels. Equal labels at different positions mean different orthogonal slots.

    P = 0 1 2 1 (0 1)^(d−2)
    R = 0 5 4 3 (2 3)^(d−1) (4 5)^(d−1)

Use two separate cycles P and R in the trapped case and one cycle PR in the escaping case. Each site occurs d times. Every join is adjacent, and every cycle visits at least three vertices. Start at the first slot of P. The first 2d moves agree, including the return to site 0. The next destination is 1 versus 5, so the second path visits a fourth site exactly then. This proves sharpness even if arbitrary coherent unitaries are allowed, since permutation matrices belong to the class. At d=1 a clockwise six-cycle has no permanently confined sector and requires three moves for its first fourth-site visit. That last statement is about the escape kernel, without a promise that both classes occur at d=1.

### The Coherent Fifth Tick Theorem

The bound is attained with branching amplitudes as well. The d=2 example in exact.py has slots 0 through 5 over sites 2,2,1,1,3,0. It sends slots 0→4, 1→2, 4→1 and 5→3, and mixes the other two inputs by

    U|2⟩ = (3|0⟩+4|5⟩)/5
    U|3⟩ = (−4|0⟩+3|5⟩)/5.

The remaining six slots run around the cycle 3,4,5,0,5,4 to complete the equal-rank hexagon. The exact sum of switch effects at length four has rank 12, excluding a permanent edge. The escape ranks from lengths one through five are 0, 0, 4, 8, 12. Slot 1 is a coherent input to the branching dynamics with zero escape through step four.

| Word at step five | Vertex history | Probability | Fourth site? |
|---|---|---:|---|
| BAAAA | 2 1 0 1 0 1 | 144/625 | No |
| BAABA | 2 1 0 1 2 3 | 256/625 | Yes |
| BBAAB | 2 1 2 3 2 1 | 9/25 | No |

The core monitor run applies the two move Kraus operators four and five times. For this initial state at those two times, final slot 4 detects escape exactly. It returns 0 and 256/625. The native eight-slot embedding pads the six active slots by two inactive identity slots, excluded from the geometric claim. The independent Python replay handles all twelve physical slots and verifies word normalization, routing, unitarity and ranks with fractions. The operator run records the signed rotation. The coin run independently evaluates the precomputed escape effects as well as the first split. No fitted thresholds enter these checks.

## 3. Exact minimum repair

For the d=2 permutation pair the record ABBA collides. The target is which device escaped its arc eventually. By Obelisk.recovery_iff_constant_on_fibres, an appended record admits a decoder exactly when its two values differ. Small.minimum proves this criterion. One bit suffices and is necessary on this pair. Small.attained gives a physical probe. Append move five, then decode A as trapped and B as escaping. Local recovery returns two required auxiliary symbols at length four and one at length five. The memory witness has four advance actions because its initial observation already shows move one. Native finite checks the collision and one-probe repair.

The operational distinction is important. The one-bit claim is a minimum on the two promised rows. The universal 2d+1 theorem is a support identity, not a sample-complexity bound. The coherent example has 369/625 probability of still seeing no escape at that depth.

## 4. Next foundational reduction

The exact support obstruction is settled for finite routed unitaries with fairness. The quantitative problem is stability. For example, one can measure the smallest positive eigenvalue of E₂𝑑₊₁ on the escaping sector under a specified lower bound on the edge leakage. Without an additional separation hypothesis a small escape probability and an exact zero are operationally different. The irreversible fork from the prior study remains outside the hypotheses. The proof here uses reversibility both to close the reachable four-site device and to turn a lossless return into a positive phase derivative.
