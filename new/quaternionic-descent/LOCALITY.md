# Can a distant substitute keep the data while the socket is used?

The intervention is in one room. The unknown input and output deadline are in another. The two rooms can start with unlimited entanglement. There is no causal path carrying the input or anything from its room to the intervention room before the reply is complete. A **single qubit** sent back suffices to attain a precise fraction of the best possible detached simulation. Even unlimited return bandwidth cannot make it perfect.

For the native 16-level port, with one private use of the [orbit-uniform masked intervention](CONTINUITY.md), the optimal pass probability of this separated substitute is as follows. Each entry concerns a Bell projection, with acceptance probability one for the transparent connected ideal. No physical run is claimed.

| One-way return budget | Maximum pass |
|---|---:|
| No signal | 1/256 |
| Two classical bits, no shared entanglement | 33/8192 |
| Two classical bits, prior entanglement | 129/16384 |
| One qubit, prior entanglement | 129/16384 |
| Two qubits, prior entanglement | 33/4096 |
| Three qubits, prior entanglement | 9/1024 |
| Four qubits, prior entanglement | 3/256 |
| Arbitrary one-way quantum return | 3/256 |

The sharp unrestricted replacement result in [Continuity §4](CONTINUITY.md) gives the last value. Here the direction and dimension of the communication are priced. The proof gives a new pair of exact formulas in this lane and an explicit two-bit translator from the native polar and square readings. The attaining strategies include teleportation. Excluding classical control alone cannot exclude a detached implementation.

## 1. Formulation and stripped assumptions

Use [§4.1 of the algorithm](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) in acquisition and enactment. The ordered finite cases for the correction problem are the 256 return grades. The larger physical cases are arbitrary finite-dimensional causal circuits with the following wiring. The target reading is average Bell acceptance. The repair budget is the number of symbols that can arrive before the output deadline. These are extra physical assumptions beyond the [original 32 words](NATIVE.md).

* A verifier supplies one half of a maximally entangled d-level input to room B. The reference R is isolated. Room A has one physically located use of a privately drawn operation U on a d-level socket. Neither room receives a label describing U, including timing or pulse records. A may supply any probe, keep an ancilla and measure the returned system in any way. B has no access to that intervention except through a permitted message from A.
* Allow arbitrary shared resources established before the trial independently of the input and the challenge, unless explicitly restricting to shared classical randomness. B cannot transmit to A during the trial. This is a **one-way** physical hypothesis. A single bounded register may travel A to B. Include timing and routing choices in the register size if they convey information. All trials count. If the transmission is absent the cut is no-signalling.
* B must deliver one d-level output O before the deadline. The verifier tests it with R against the normalized Bell vector of U. The challenge is a uniform independent native grade mask followed by a word whose conjugation sends every fixed nonzero grade uniformly through its orbit. The mask removes cross terms. Grade signs and lifts are those of [the signed bank](NATIVE.md) and [the three path extensions](BRACKET.md). The complex Bell experiment is used even when the challenge rotations are real or quaternionic. The other operations may be complex.
* Without a private intervention, a spare in B can produce the advertised known operation. Even with the intervention, if an input path B to A and sufficient return capacity become available, the actual data can be transferred to the socket and returned, including by teleportation. If the operation label leaks, B can implement that known operation without the socket. Neither a high nor a low score by itself identifies the material source.

For a simple timing implication, suppose the rooms are a distance L apart, all input and control choices start at time zero, and the last A-to-B transmission must leave A before L/v for a propagation speed bound v. Neither post-start messages from B nor their effects can enter the returned packet. An output deadline strictly below 2L/v suffices for that restriction if all paths obey the distance bound. The packet still needs time to travel from A. All other paths, including nearby substitute hardware, must be included in the chosen partition. A violation rejects this causal placement, with no unconditional claim about where the component resides.

## 2. The crossed test

Put D=d². Write |T⟩=(I⊗T)|Φ⟩ and P_T=|T⟩⟨T| with |Φ⟩ normalized. There are D grades J_t. Their Bell vectors are orthonormal even in the quaternionic realization on a complex port. Write C(t) for the orbit of t, N_t for its size, and r for the number of nonzero orbits. The identity orbit is a singleton. The values are

| Port and challenge | Nonzero orbit sizes | r |
|---|---|---:|
| Original real 16 | 120, 135 | 2 |
| Real 32 | 496, 527 | 2 |
| Quaternionic 32 | 528, 495 | 2 |
| Complex 32 | 1023 | 1 |

For an entanglement-assisted classical return of at most M symbols set K=min(D,M). For an entanglement-assisted quantum return of dimension m set K=min(D,m²). Then

    p ≤ (rD+K)/D².                                                (1)

Equality holds for K≥4 on the two-orbit banks and K≥2 on the single-orbit bank. In particular this gives every positive integer qubit price. At K=1 direct no-signalling gives exactly 1/D instead. We do not claim a sharp value for arbitrary assisted two- or three-symbol classical returns on the two-orbit banks.

**Proof.** Open the circuit at U. Keep the would-be input X and feed the post-socket process half of a fresh normalized Bell pair with reference Y. Keep the original reference R and terminal output O. Denote this normalized state by ρ. Contracting XY against ⟨U̅| places U into the open slot with vector factor 1/d, by expanding in the standard basis. Consequently

    p = D tr[ρ E(P_{U̅}^{XY} ⊗ P_U^{RO})].

Cross the pairs. The normalized vector inside the expectation is

    |U̅⟩_{XY}|U⟩_{RO} = (1/d) Σ_t |J̅_t⟩_{XR} |U J_t U†⟩_{YO}.

At identity this is completeness of the orthonormal Bell basis, with one copy conjugated. Acting on Y and O gives the general formula. Conjugation by the independent mask supplies the native character (−1)^B(mask,t). Distinct t dephase exactly. Every surviving grade is uniformly permuted in its orbit, and its scalar phase drops out.

The XR outcome |J̅_t⟩ has probability 1/D, since R is independent of X and maximally mixed. Conditional on that outcome let f(t,u) be the probability of Bell grade u on YO. Thus

    p = (1/D) Σ_t [Σ_{u in C(t)} f(t,u)] / N_t.                   (2)

The critical point is that the conditional experiment has a **deterministic wiring**. Replace B's input by J_t applied to X, which A can make available to B before the fresh Y-pair is supplied. Indeed the contraction of X and the reference R of B's original input against ⟨J̅_t| is exactly that wiring times 1/d. Since B has sent nothing to A, this contraction can be done before any operations on the data. X is independent of the new input. The prearranged resource has changed, but the message capacity after that input is unchanged. There is no postselection advantage.

For each t, f(t,0) is now a Bell transmission probability through the bounded message. With M classical symbols let σ_j be the subnormalized state of Y and B's available prior systems conditional on symbol j. Their sum is I_Y/d ⊗ σ_B by no-signalling. Replacing each σ_j by this sum bounds its contribution after B's decoding by 1/D. With a quantum register C of dimension m use ρ_{YBC} ≤ m I_C ⊗ ρ_{YB}, by pinching in any basis of C and bounding each block by the sum. Since I_C has trace m this gives m²/D. The same bound holds for every chosen u by an output correction. In (2) the identity term is therefore ≤K/D². Each other orbit contributes at most 1/D by summing probabilities. This proves (1). With no signal the physical output is independent of U, and just averaging the independent mask gives 1/D exactly. ∎

## 3. Exact attainment from a two-bit correction

Pre-share two d-level Bell pairs. The first has halves X in A and L in B. Put X through U. Teleport the result to B using the second pair. A keeps the Bell outcome c, transmitting only its class. B Bell-measures its unknown data and L with outcome t. With Bell outcomes labeled so the pending corrections are the grades themselves, the state at B has operator

    J_c U J_t

on the input up to scalar. This follows by contracting both Bell vectors. Transposition and inversion of a grade change only its scalar. The outcomes c,t are independent uniform grades for each U. The two operations can be in either order with no message from B. B now knows t and the class of c. A correction J_z† passes exactly when the image of t equals c+z.

For each class we want two corrections, one making every possible c+z charged and the other making every possible c+z nonzero singular. In each of the three quadratic charts choose e=6 and f=33 from [the original calibration](CALIBRATION.md). They satisfy q(e)=q(f)=0 and B(e,f)=1. Compute

    b = 1+B(e,c),          h = 1+q(c+b f),
    w = c+b f+h e.

Then B(e,w)=1 and q(w)=1. So w+e is nonzero singular. Send just (b,h). For t charged take z=b f+h e, for t nonzero singular take z=b f+(h+1)e. For t=0 choose any one representative of the reported class as z. All four classes have D/4 elements, since translation by f changes the first bit and translation by e within the selected half-space interchanges the two square choices.

With t≠0, for each c the correction lands in exactly the required orbit and succeeds with probability 1/N_t under the private challenge. For t=0 exactly four possible c are guessed. Split any classes into nonempty subclasses to raise this count to K without changing the two nonzero corrections. With just a single nonzero orbit, two nonempty classes suffice. For each class choose z outside it for every t≠0. Entanglement-assisted transmission of K≤m² classical symbols by one m-dimensional quantum message uses the ordinary maximally entangled shift-and-phase code. Thus (1) is attained.

**Minimality within this translator model.** On d=16 even covering all possible c by three translates of the charged set fails. Normalize one translate to zero. [Replay](locality.py) checks all remaining choices and finds at least 36 uncovered grades, or 72 with only two shifts. Therefore four labels are necessary for always landing in the charged orbit by this kind of bucketed teleportation and grade correction. The broader quantum upper bound in (1) did not assume this model.

The same saturation price 3/D for the real and quaternionic interventions here counts nonzero orbits. The earlier 1/496 versus 1/495 distinction prices an individual compensating error in a *different* promise class. Neither statistic alone establishes a physical scalar field.

## 4. Removing the prior entanglement

Keep the real d=16 intervention. Allow arbitrary *complex* local devices, shared randomness, but no initial entanglement and only a classical reply of M symbols. The optimum for 4≤M≤256 is

    p = (256+2M)/256².                                           (3)

For larger M it saturates at 3/256. With M=1 it is 1/256. The following upper bound applies also at M=2,3 without a claim of equality there. This separates the shared entanglement price at every M from four through 255.

Condition on the shared randomness. A's probe and measurement give positive effects E_j on the XY Bell space with

    Pr(j|U)=tr(E_j P_U),       Σ_j E_j = H ⊗ I,       tr H=d.

Indeed purify the probe, write it as (L⊗I)|Φ⟩ and pull the measurement back through L. B can apply any channel for j, with normalized Choi state τ_j on the same coordinate space. Since U is real, replace both E_j and τ_j by their entrywise real parts, preserving positivity, trace constraints and scores. In particular tr_output τ_j=I/d. For any such τ define

    G(τ)=D E[P_U tr(P_U τ)]−I/D.

Let Γ denote partial transpose on the input and σ=tr_input τ. The exact coefficient formula is

    G(τ) = (17τ − τ^Γ − I⊗σ)/2160.                                (4)

To see this expand P_U=(1/D) Σ_t J_t ⊗ U J_t Uᵀ by real Bell completeness. In the second moment only like t terms survive mask averaging. The coefficients on pairs of skew basis grades are multiplied by 1/120 and those on pairs of traceless symmetric grades by 1/135. All other pairs are removed, with the identity term canceled in G. With a real symmetric τ the first projection is (τ−τ^Γ)/2. The second is (τ+τ^Γ)/2−I/d⊗σ since the input marginal is uniform. This gives (4).

Now τ^Γ + I⊗σ ≥ (2/d) τ. For τ=P_I this is the fact that twice the symmetric projector dominates twice the Bell projector, divided by d. Apply an arbitrary output filter to get the inequality for every rank-one positive term. Sum a decomposition for the general case. Thus G(τ) ≤ (2/D) τ. Also tr(E_j τ_j) ≤ tr[(H⊗I)τ_j]=1. We get

    p = 1/D + (1/D) Σ_j tr[E_j G(τ_j)] ≤ 1/D + 2M/D².

**Attainment.** A measures the Choi program of U in the grade Bell basis. For grade readout c and B's chosen output grade z, the contribution to p multiplied by D² from (4) is

| c+z | Value |
|---|---:|
| zero | 3 |
| charged | 1 |
| nonzero singular | 1−2/135 |

For example conjugate by the output grade z to reduce to the identity response and use the swap eigenvalue (−1)^q(c+z) in P_I^Γ. The native codebook starts with **any quaternionic plane** {0,a,b,a+b} where a,b are charged and hit. For any c the four values q(c+z) sum modulo two to B(a,b)=1. Hence at least one valid charged correction exists. Add any M−4 other grades. Report c itself when in the list and a charged correction otherwise. This gives M rows scoring 3 and D−M scoring 1. The physical output at B may be computed from the classical report and the original data with no prior entanglement. Every one of the 1,120 original Q₈ planes attains the optimum.

### Same price on the quaternionic port after a transpose sign reversal

Equation (3) extends to both two-orbit 32-level choices, replacing 256 by D. Here are details because the partial transpose sign changes. Write ε=+1 for real control and −1 for quaternionic control. Set T=I or XZ⊗I respectively, so Tᵀ=εT. Use the ordered basis J_t appropriate to the chart. Each J_t is fixed by T K, in the sense T J̅_t T†=J_t. Both the vector U and its projector are invariant under the simultaneous antiunitary (T⊗T)K on the two Bell factors. Thus the measurement effects and response states may each be averaged with that symmetry. This preserves the probability, input marginal and positivity conditions.

On a single factor put L(A)=T Aᵀ T†. On J_t or its conjugate L acts by (−1)^q(t). For the symmetrized response τ, application of L on both factors fixes τ since τ is Hermitian. Therefore only like types remain. Use the basis J̅_t⊗J_u for both the Bell expansion and the response. The two type projections are (τ−L₁ τ)/2 and (τ+L₁ τ)/2−I/d⊗σ, where L₁ acts on the first factor. With Q=d(d−ε)/2, S=D−1−Q the counterpart of (4) is

    G(τ) = [(d+ε)τ − ε L₁ τ − I⊗σ]/(d S).

Indeed the second moment acts by 1/Q and 1/S on these projections. At τ=P_I the operator ε d L₁ τ is a Hermitian involution with eigenvalue +1 on the Bell vector. The output-filter proof gives I⊗σ+ε L₁ τ ≥ (2/d)τ for all responses. Since d(d+ε)−2=2S, the same bound G(τ)≤(2/D)τ follows. On a Bell grade t, ε d L₁ P_I has eigenvalue (−1)^q(t), by moving the swap through T⊗I. So the codebook table changes only by replacing 135 by S. The old Q₈ planes still exist in both new charts, and the four-way cover identity applies to every ten-bit c.

## 5. Causal consequences and replay

The communication curve is a concrete alternative model for the replacement collision. For instance the interval above 33/8192 and through 129/16384 can refute a separated two-bit scheme without entanglement and still be attained by a separated two-bit scheme with entanglement. A population acceptance above 3/256 rules out all the described one-way replacements in the real 16-level test. For successive fresh settings, if the applicable causal hypothesis and resources hold conditional on every prior history, multiply the corresponding caps for the probability of consecutive passes. A certified unconditional calibration error on each conditional trial must be added to the corresponding cap. Losses count as failures. No claim is made about the causal partition from an uncalibrated observed frequency.

The messages in (1) and (3) may be implemented as smaller classical registers. Recovering the full detached ceiling requires at least eight classical bits or four transmitted qubits with prior entanglement in dimension 16. The result is about a single use of the privately masked gate. It is independent of the source command bound in [Balanced](BALANCED.md), where the device receives an index in a list of advertised histories. The present apparatus only receives the physical output of an intervention.

From this directory run

~~~sh
python3 -B locality.py "$OBELISK_LANG"
lean Locality.lean
~~~

[locality.obl](locality.obl) regenerates the actual original bank from the same expressions as the [32-word execution](NATIVE.md), then computes all eight coordinates by dual comparisons, the quadratic refinement from twelve hit products and eight linear terms, and the two reply bits. It verifies coverage and the failure of either bit alone for this code. [locality.py](locality.py) checks code classes and correction orbits, native judgment hashes, 1,120 plane covers, three-shift omissions, a Walsh verification of the unassisted response table and all classical list sizes from four to 256. [Locality.lean](Locality.lean) proves the Boolean translator, uniqueness for these shifts, and denominator-cleared implications of the analytic bounds. The causal model, operator inequalities and entanglement resources are proved or stipulated in the text, outside those finite checks.

The component techniques include [quantum networks](https://arxiv.org/abs/0904.4483), [teleportation](https://doi.org/10.1103/PhysRevLett.70.1895), [dense coding](https://doi.org/10.1103/PhysRevLett.69.2881), and the real second moment in [real randomized benchmarking](https://arxiv.org/abs/1801.06121). Compare the entanglement-assisted [one-use calibration](CALIBRATION.md). The claims here concern the two resource curves and native corrections for this physical cut. No general priority claim or observation of a laboratory system is intended.
