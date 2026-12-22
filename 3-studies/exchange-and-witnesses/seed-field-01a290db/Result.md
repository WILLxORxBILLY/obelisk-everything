# One shared port, one visible bit, infinitely many necessary distinctions

[Explore the computations](Explore.html) · [Lean proof](proof/Probe.lean) · [Language and audit](Verification.md) · [Field](field/Field.md) · [Gravity, light and backreaction](physical/Physics.md) · [Memory and stochastic shadows](growth/Sources.md)

![Observed contact and predictive classes](Contact.svg)

## The result

A bounded deterministic seed can require unbounded memory to predict a **single fixed incidence bit**. The construction uses two transport vectors, two shared-port involutions, one binary test and a fixed rule with no time input. After launch, every later state occurs as a consequence of that rule. The comparison program does not receive a script of future interventions. The arithmetic range available to the vectors is unbounded.

There is a separate answer about orientation. The field predicates and shared-port identity alone leave the set of authorized readings unspecified. On the same rational realization, one record hides orientation through every continuation and another recovers it immediately. The growing process works with the hidden record. Its growth does not force absolute orientation to become visible.

This is a conditional construction and a reduction. The two-register implementation, positive range, persistence and launch conditions below carry mathematical content. None is inferred solely from the existence of Γ.

## 1. Which comparison can the interior field make?

The [locked primitive](../../obelisk-v7/core/Obelisk/Primitives.lean) gives 0 ≤ h < 1, 0 ≤ r < 1−h inside and r = 1−h on Γ₀. It defines two-setpoint admissibility of a site. Keep the same strict interior point (r,h)=(1/4,1/2), meridian, and definite quadratic form (u²+uv+v²)/2 throughout the comparison below. An interior definite form has no real null port. Its existence supplies no automatic signed reader on an ordered exterior interaction.

Use the previous 18 F19 triples t with neutral Z and two distinct nonzero entries a,b in their displayed order. Use E, M, F for is, is not, both, and Z for the zero comparison profile. Write c=other(a,b). Supply the explicit adapter

    uE = (0,1)       uM = (1,0)       uF = (1,1)
    Q = (1,−1)       w = (0,1)        [x,y] = x₁y₂ − x₂y₁.

Q is the rational direction named neither. The binary zero does not itself represent a rational port. Use the two excitations (uₐ,Q), (Q,uᵦ). Their shared port is unique. The frozen [cross_shared](../../obelisk-v7/core/Obelisk/SharedPorts.lean#L93) gives an ordered observation

    H = cross((uₐ,Q),(Q,uᵦ),w) [uᵦ,u𝚌] [u𝚌,uₐ]
      = 2[Q,w]² [uₐ,uᵦ] [uᵦ,u𝚌] [u𝚌,uₐ].

Its sign survives independent rescaling of the displayed vectors. Reversing the orientation of the ambient plane reverses the sign. H is −2 on EM, MF, FE and +2 on the reverse orders. Direct substitution in the binary comparison plane gives

    (H < 0) = χ(t) = compare(F, Tₓ Tᵧ T_z E),   Tₓ v = turn(x,v).

The six sign identities are kernel checked. [Field.obl](obl/Field.obl) checks the rational sign column supplied by [study.py](study.py) against the independently evaluated turn expression and compiles both crossing quotients.

|Read before granting an interaction|Stable classes|Orientations in each class|Minimum added bits for χ|
|---|---:|---|---:|
|Two incident comparisons, equivalently the neutral slot on this domain|3|Both|1|
|Same comparisons and H < 0|6|One|0|

A particularly strong hidden pair is (Z,E,M) and (Z,M,E). The coordinate exchange holds the definite form fixed and Q fixed as a line. It induces the binary turn by F. If every initial reading and every refusal is invariant under this exchange, and each authorized action commutes with it, induction preserves the equality of the entire observable future. Exposing H defeats that equality. The earlier [frame theorem](../frame-query-01a290db/Result.md) concerns any one frame turn under two total adjacent crossings. In this specific four-direction adapter only the turn by F lifts to a projectivity fixing Q. See the [harmonic test](field/Field.md).

Thus the weakest field question is whether an orientation-reversing change of reference acts trivially on the **entire observation contract**, including accessible references. The sign is an explicit rival with a cost. The primitive definitions neither include that contract nor disallow this rival.

## 2. Produce motion with the same shared pair

Choose a projective coordinate sending the common port to ∞ and the two other ends in their given order to 0 and 1. This uses only the three distinct directions. For the EM example v(x)=uE+xQ does it. Reversing the order replaces x by 1−x. In this chart the two nontrivial projective involutions fixing the respective pairs pointwise are

    A = [−1  0]    B = [−1  2]        vₙ = (2n,1)ᵀ
        [ 0  1]        [ 0  1].

Indeed fixing ∞ makes the action affine and involutivity with a unique finite fixed point c makes its formula 2c−x. The hypothesis that the excitations enact these involutions is supplied. Selecting the chart, ordered roles and the positive half of the even orbit is explicit. The loop step is fixed by the separation of the two unshared ports in this chart. It is no imposed spatial metric.

    BA vₙ = vₙ₊₁        AB vₙ₊₁ = vₙ        Port A vₙ ⇔ n = 0.

[Lean](proof/Probe.lean) establishes the guarded shared-port hypotheses, invokes [share_one_unbounded](../../obelisk-v7/core/ObeliskV6/Bridges/SharedPortMemory.lean#L190), and proves both unit transports and the incidence detector. The old theorem distinguishes all vectors by definition. One unconditional moving vector has observation 1,0,0,0,… and needs just two predictive classes. Something else must expose the growing distinctions.

## 3. Derive the interaction rule

Take two ordered transport registers (vₚ,v_q) with p,q ≥ 0. Use only h = [p=0] for selecting a branch. The seed is (0,0). Both registers occupy a legitimate nonshared direction. This is a pair of registers on a given attachment, never a proposed active line from one port to itself.

Here is the complete local program class. For each value of h preselect a routing permutation of the two registers and a word of length at most two in A,B per incoming register. No copying, third wire, changing word, inspection of q, time input or uncharged fresh position. The possible coordinate maps in units of vₙ are n, −n, 1−n, n−1, n+1. For the displayed matrices the formulas are exact. Require

1. Both branches stay in the nonnegative orbit on their full domains.
2. Away from contact the total p+q is conserved and no configuration stands still.
3. Distinct complete states have distinct successors. This is injectivity, weaker than a bijection onto the entire quadrant.
4. The seed moves.

**Uniqueness.** In the ordinary region both inputs can grow arbitrarily large, ruling out negative slopes. Since q can be zero, conservation leaves identity or (p−1,q+1), with either routing. Identity has fixed points, swapped identity fixes p=q, and swapped transfer fixes p=q+1. Only ordinary transfer remains. Its image is exactly the set with positive second coordinate. Consequently injectivity requires every contact output to have second coordinate zero. The variable q must go to the first register and totality leaves q or q+1. Launch removes q.

The unique resulting state map is

    U(p,q) = (p−1,q+1)      if p > 0
             (q+1,0)        if p = 0.

Each move is realized by the same two shared-port transports. At contact the former receiving register supplies the next sending register. There is no external word selecting when to exchange. The image misses exactly the seed. A demand for a globally surjective return on this same quadrant would exclude this construction.

|Region|Distinct maps|Total|Conservation or no merger|Motion or launch|
|---|---:|---:|---:|---:|
|Ordinary|50|12|4|1|
|Contact|30|8|2|1|

[Finite controls](audit/controls.json) enumerate the two-letter words modulo their actions. [Ordinary](obl/InteriorMove.obl) and [contact](obl/Contact.obl) force the final law. Native Core needs all three supplied test columns in each separate classification. The affine argument extends the screen to arbitrary lengths of the registers. Lean proves the elimination starting at the four ordinary normal forms, the image obstruction, the final choice given the normalized contact form and injectivity of U.

**Sharp control on wire count.** One such register and its zero test cannot do this, even if the two selected words may be longer. A positive input has a fixed affine update ±n+k. Totality on arbitrarily large n removes the negative slope and forces k≥−1. For k≥0 the register never returns from a positive value. For k=−1 it counts down, then repeats a fixed launch. Both have a finite set of tails. Two registers suffice under this word and observation contract.

## 4. The observable future forces both coordinates

Repeated composition from (0,0) visits, in order,

    (0,0)
    (1,0) (0,1)
    (2,0) (1,1) (0,2)
    (3,0) (2,1) (1,2) (0,3) …

These rows are a proof device. The update never reads the row number. From an arbitrary state the first two future hit delays, including the current reading at delay zero, are

    a = p                 b = p + (p+q) + 2.

Hence p=a and q=b−2a−2. The [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) equivalence class of the observable future is exactly the ordered pair. Every reachable state is forced apart by the output bit alone. In Lean, [necessary](proof/Probe.lean#L98) uses the frozen Component.represents_equiv for any representing machine with this one action. The transition law has no access to either measured delay.

For 0 ≤ p+q ≤ N there are M=(N+1)(N+2)/2 states. The maximum separating delay is **exactly 2N** for N≥2. Distinct p are separated by the earlier first hit. For equal p and different totals, the smaller total is at most N−1 and so is p. The earlier second hit occurs by 2N. The states (N−1,0) and (N−1,1) attain the bound. At that horizon the current bit and 2N future bits suffice. All future trials here continue on the untruncated quadrant.

### Three independent measures of the same distinction

* The full deterministic record requires M values, or ⌈log₂ M⌉ fixed-width bits when the prefix is known. Its current-bit fibres have sizes N+1 and N(N+1)/2. A supplementary tag supplied alongside that bit needs exactly the larger number of labels by a within-fibre enumeration. The full predictor needs the current bit too.
* In a single row p+q=N, the output matrix from delays 0 through N is the identity of size N+1. These Boolean words are orthogonal under the ordinary dot product. Given the present reading, exactly N−1 further **individual probes from that window** suffice and are necessary. Among N remaining candidates each probe can isolate only one, including on an adaptive all-zero branch.
* An exact stochastic machine with m hidden states factors the same matrix as prepared hidden distributions times conditional response probabilities, so m≥N+1. All preparations here occur along one trajectory. This rank bound holds even for real-valued probability distributions. With deterministic labels the stronger M count applies to exact full predictions. Indeed any two states with different deterministic futures must have disjoint latent supports in a single time-homogeneous stochastic realization. At the first differing bit one support requires conditional probability 1 and the other 0. Therefore exact simulation of all M futures also needs at least M latent states.

The orthogonality of rows is a statement about a chosen linear representation of the reports. The project meaning of perpendicular pairs in force logic is equality of all supplied answers. They agree here on which alternatives can be separated, under different tests.

## 5. Coupling to Γ and the surviving hidden pair

Use the earlier twelve eligible triples. On a hit enact the shared turn W(t)=gᵧ(t) with y the middle profile. Otherwise enact the completed braid 010. Both preserve eligibility. W reverses χ and retains the silent slot, whereas 010 preserves χ and exchanges the two possible silent slots. Coupling is an explicit additional execution law. It acts on the triple; the two-register update just derived needs no feedback from χ. The two incident comparisons can seed (p,q) as their ordered values for the two alternative placements at total one. This latter preparation has a different domain from the zero seed.

All simultaneous turns commute with both actions. The incidence word and silent position therefore hide the pair (Z,E,M),(Z,M,E) at equal (p,q) forever. With H, the initial sign distinguishes them. In either case the next two hits still recover the transport registers. Across the product of all eligible triples and the M states, the exact continuation quotient has **2M** unsigned classes and **4M** with sign. Necessity follows from the decoder and current readings. Sufficiency follows from the updates on slot and sign. These are preparation counts, not the trajectory length of a fixed triple. [Native check on 180 cases](native/combined.receipt.json).

Thus a hidden opposite pair and unbounded necessary memory coexist. Insisting on one orientation, or assuming that a sign is already visible, is unnecessary for this growth law.

### The silent position can select the next interaction

A stronger realization puts the coupling into the wiring itself. Let s=0 for a silent left leg, s=1 for a silent right leg. Let Sₛ order the two physical registers w=(L,R) so the selected register is first. Write (p,q)=Sₛw. Use the same incidence h=[p=0]. Apply the following two updates from the same present state.

    w′ = Sₛ(q+1, max(p−1,0))
    t′ = W(t) on a hit, otherwise braid 010(t).

The physical register update reads the current silent position. The crossing determines the next silent position. On the twelve eligible triples,

    s′ = s XOR (1 XOR h)       χ′ = χ XOR h.

Hence Sₛ′w′ equals U(p,q) exactly. [Lean roles](proof/Probe.lean#L140) checks this identity for all register values given the position toggle. The [full circuit](obl/Feedback3.obl) calculates the new physical registers, silent position and both nonzero profiles. It checks all 336 inputs on the three-bit domain against direct applications of W and 010. No input reads χ, a schedule or the desired next state.

**Intervention.** Clamp only the selector to its starting placement. Let the triples and wires otherwise obey the same equations. In starting roles the physical values go (0,0) → (1,0) → (1,0) forever. The bit word is 1000… . With the selector connected the values (1,0) occur in the same physical registers on two successive observations, yet the bit changes 0 → 1 because the silent leg moved. On the domain of both placements, an observer of the two fixed registers alone needs precisely one extra bit to recover incidence, attained by s. In ordered roles no extra bit is needed. [Core collision](native/omitSide.receipt.json) · [role control](native/keepRole.receipt.json) · [trajectories](audit/feedback.json).

**Two conserved offsets.** Put n=p+q and r=n(n+1)/2+q. Since n′=n+h and r′=r+1, binary addition gives

    χ XOR (n mod 2)                 is invariant,
    s XOR ((r−n) mod 2)             is invariant.

The hit count is carried by the total. The non-hit count is carried by its complement in the rank. With a known starting frame, χ is recoverable from n and the initial offset. With the two possible frames admitted, complementary offsets stay indistinguishable under every unsigned observation. The second statement is the population-level hidden-pair test. A single fixed-seed orbit cannot supply a pair with different offsets. [Checks over 12 starts and 1,024 compositions each](audit/feedback.log).

This is operational feedback with an exact matched ablation. The role transformation removes the dependence on s from the reduced two-coordinate dynamics. The feedback is necessary for this particular fixed-wire realization and replaceable by a direct implementation of U. It supplies no stress tensor, spacetime metric or gravitational field equation.

## 6. Entropy, divisibility and noninvertibility

The individual bit is a possible binary report. Under a known deterministic seed its Shannon entropy is zero. Uniform sampling among the M states gives current entropy H₂(2/(N+2)) and full response entropy log₂ M. The former tends to zero as the latter diverges. These are different random variables. There is no random injection in U.

Choose one fair preparation bit selecting (0,n) or (1,n−1), n≥1. The report identifies the bit now. Both reports are zero throughout delays 2,…,n+1. At n+2 they differ again. Hence there is no stochastic postprocessing of the common report law at delay 2 that produces both later report laws. [Core dynamics](native/dynactive.receipt.json) checks n=1 through delay 3. The finite implementation closes the table beyond the measured window, with no sampled trajectory using the added edge. The general proof uses the two delays above. This is loss and recovery in a projection of a deterministic Markov process. The full process remains Markovian.

Contrast the frozen [defect](../../obelisk-v7/core/ObeliskV6/Bridges/DefectShadowAll.lean). With an externally specified length n, the first shadow is uniform. The second has 2ⁿ⁻¹ disjoint supports, each a shifted string and its complement. Conditional uncertainty is one bit inside each pair. Exactly n−1 bits identify the law if only the first distribution is given. Adjacent relative XORs, or comparison to the first bit, attain the bound. [Exact products](bridges.py) multiply the integer sign matrices for n=1,…,7. For n=1 both laws are uniform. Conversely the [normalized Ising rival](../../obelisk-v7/OPEN.md#L3939) has a noninvertible D and a divisible sequence I,D,D². The missing input in that rival is a reason to retain information across uses. See [other memory results](growth/Sources.md).

## 7. Cost, controls and physical scope

At a contact the total increases by one. Elsewhere it is conserved. The equality (p′+q′)−(p+q)=h is exact. The rank of a state in the displayed enumeration is (p+q)(p+q+1)/2+q. U increments this rank by one. This proves an important limitation. The autonomous machine is conjugate to a unilateral successor on its reachable states. The progress count is internally encoded and fully charged. No independent clock is read. This is structured deterministic growth, with no claim of increasing algorithmic randomness.

[Verification and resource ledger](Verification.md) gives the implementation cost, including the finite circuit, the unbounded allocation, the failed controls and the 32-word grounding. [Gravity and light](physical/Physics.md) treats separate physical assumptions. The exact five-velocity calculation here has ranks 5,10,14,17,19. Four observers give 17 for each omission. Fractional volume acceleration raises the rank to 20. Removing angular isotropic information and losing a frame sign are both recovery problems. A missing real scalar is not a single Boolean bit unless the candidate scalar has just two values. The common method is the fibre test. A physical identification of these variables would require an additional map with its own measurement and transport laws.

The next foundational implication is precise. Do the authorized operations at Γ force two persistent ordered transport arguments, an incidence-only selector, conservation off contact, injective persistence, and absence of fixed configurations including the seed? The original static field predicates supply no such execution clause. Under the stated program class these obligations suffice. The controls show what fails when they are stripped.
