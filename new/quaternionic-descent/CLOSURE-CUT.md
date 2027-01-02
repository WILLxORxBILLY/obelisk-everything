# Finite identification at arbitrary active size by a binary overlap experiment

[Native edge program](closure_cut.obl) · [Encoder and checks](closure_cut.py) · [Lean](ClosureCut.lean) · [Previous minimum-size theorem](FINITE-RIGIDITY.md) · [Separated-reader experiment](BUTTONS.md)

**One extra type of comparison replaces the active-size premise.** Two independent launches can be compared by a binary symmetry measurement on their exposed outputs. Neither a dimension nor a gate, basis, state, inverse or separated reader is given. A finite list of exact probabilities forces the two native channels, in a common basis, on the whole reachable span. Even if the exposed system includes arbitrary passive parts, this conclusion descends to the reachable part of the actual active system, with an identity on multiplicities. The longest member of a pair uses at most **185 positive button presses**.

This changes the physical grant. A trusted overlap measurement reaching the complete output is substantive. It cannot be manufactured from the old classical replies. No apparatus was sampled.

## 1. The cut being tested

Follow [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol). The cases are finite-dimensional devices starting at one common unknown state ρ. Each letter acts by a stationary arbitrary quantum channel on the same exposed system. All memory affecting future operations belongs in that system. Inaccessible environments may be discarded at each use. The two launches produce a product of their individual output states. For chronological words u,v let

    r(u,v) = tr(ρᵤ ρᵥ).

The single measurement is projection onto symmetric versus antisymmetric subspaces of the two whole outputs, giving symmetric probability (1+r)/2 by the exchange trace identity. In particular r(u,u) tests purity. This is the standard SWAP test, distinct from the desired slot exchange inside a device. We need neither coherent control of a button nor physical access to a scalar phase. The record consists of these probabilities under the stated interventions. Cost here counts the longest stream and the number of challenge types separately. Zero error below concerns exact probabilities, often at interior points of the probability interval.

The target is action of the letters on the least subspace containing the input support and invariant under every Kraus map. The more specific target of identifying a particular external owner still has [transported duplicates](WORDS-ANCHOR.md). The target of identifying a channel on a never reached direct summand has a counterexample by adjoining any such summand.

The ideal deployment has two 16-level slots and a passive reference of dimension 256. Prepare a 256-level Bell pair between the slots jointly and the reference. The buttons on the slots are the [two positive targets](BUTTONS.md#2-the-ideal-deployment-that-generates-the-tests)

    Uₐ=R₁ ⊗ I,                 U_c=(V ⊗ I) SWAP,
    Rₓ=(I+Jₓ)/√2,              V chronological 2,4,8,32,128,64,16.

Here J comes from the eight original profiles. The comparison acts on *two copies of this entire deployment*. A single stream never needs to know the word on the other.

## 2. Native probes and finite probability conditions

Take the [sixteen basis words Eᵢ and their product H(t)](FINITE-RIGIDITY.md#2-derive-the-grade-algebra) with t a two-byte grade. H(0) is empty. The [implementation](finite_rigidity.py) writes inverses as positive powers and compacts powers of the ideal orders. All tests use the resulting literal strings. We do not assume a device already satisfies the order relations. Denote by pₜ the output after H(t), and set N=65,536.

For the edges use the charged addresses

    1, 21, 27, 29, 35, 71, 167, 229

in each of the two slots. These are eight **odd** addresses. The bit singled out is the first input coordinate, not a physical parity. The [replay](closure_cut.py) takes the earliest independent odd charged addresses sorted by the larger of their two compact positive-turn costs, breaking ties by grade. It executes the [all-32-word program](packed.obl) and checks the [native comparison table](closure_cut.obl) for joint separation and every single deletion. A nondegenerate polar comparison makes separation equivalent to spanning. Hence the 16 resulting two-slot directions d give a connected graph on the grades. For every unordered edge t,u=t+d with t<u prepare eₜᵤ by H(t) followed by the compact compiled positive turn of d. The maximum turn length here is 25. Only the observations below are assumed about the resulting states.

Let P comprise the N vertices and 524,288 edge preparations. Write θ for the uniform mixture of vertex outputs. Each overlap with θ is a random choice of vertex, independently on each occurrence. For m a letter and p a preparation write mp for its output after appending m. The same notation applies to whole words W. Test the following.

1. **Distinct vertices.** Each vertex has purity one. Require tr(θ²)=1/N.
2. **Connected rays.** Every edge has purity one and overlaps 1/2 with each of its endpoints.
3. **Closure.** For each m in {a,c} require tr(θ mθ)=1/N.
4. **Relations.** For every preparation p in P and every W in [relation_words()](closure_cut.py) require tr(p Wp)=1. These are the 170 distinct strings obtained before the last six displacement tests in [the earlier code](finite_rigidity.py). They include the orders a⁴, c²⁴, the Eᵢ squares, the pair squares, and the two conjugations for each Eᵢ.
5. **Diagonal returns.** Put hₐ=1/2 and h_c=1/32,768. At each vertex p require tr(p mp)=hₘ. On every edge t,u for c, and every edge except direction 1 in the first slot for a, require

       tr(pₜ mpᵤ) = tr(pᵤ mpₜ) = 0,     tr(eₜᵤ m eₜᵤ) = hₘ.

Products in these traces denote products of output density matrices. In item 3, for example, mθ means the channel on the mixture. The maximum stream cost is bounded by 56+25+104. There are many tests. A condition that is an average of nonnegative defects can equivalently be tested by sampling with positive probabilities and checking its exact zero mean. We make no inference from a small finite sample to population perfection.

### Direct attainment

In the ideal example H(t) enacts Jₜ up to scalar, with Jₜ the tensor product on the two slots. The corresponding Bell vectors form an orthonormal basis by the native grade trace table. Each edge is a balanced superposition of its two endpoints. Closure and the relations hold on their whole span. In this basis a diagonal element of either button is its normalized trace τ. An off-diagonal element between adjacent vertices is, up to phase, the corresponding grade coefficient. For a only grades 0 and 1 occur. For c use tr[(M⊗N) SWAP]=tr(MN). Its coefficient at the two labels x,y is proportional to the coefficient of V at x+y. The seven successive positive turns expand on all 128 distinct subsets of axes other than 1, each with absolute coefficient 1/√128. Thus precisely the even sums occur. Every chosen edge has odd sum. The diagonal coefficient has absolute value 1/(16√128). These calculations prove all the returns in item 5, even without knowing the phases of the edge superpositions.

## 3. Derive closure before deriving any dimension

By item 1 the off-diagonal contributions to tr(θ²) are nonnegative and sum to zero. The vertices are orthogonal pure rays |t⟩. Their span S has dimension N, and θ=Π_S/N. The edges lie in S and have two nonzero amplitudes of equal magnitude by item 2.

By item 3 the state mθ has all its mass in S. Positivity forces each Kraus map of m to preserve S, since θ is faithful there. Every vertex came from the input by a button word, and the empty input itself is a vertex. Therefore S is exactly the reachable span. This equality excludes the delayed clock *inside this tested model*. In particular, a clock changing the full output cannot be omitted when performing the comparison.

A relation word W fixes each vertex ray by item 4. Every Kraus map then acts diagonally on S. On the two nonzero coordinates of a fixed edge it must act by one common scalar, since the edge output is also that same pure ray. Connectedness forces each Kraus map separately to be scalar on S. Consequently W is the identity channel there. The orders imply that the two restricted buttons are unitary channels. Indeed a nonzero Kraus path of a power equal to identity must be a nonzero multiple of I. Every factor is invertible on S. Varying one Kraus factor and cancelling the others makes all Kraus maps of that letter proportional. Trace preservation fixes normalization.

These deductions establish the tested orders, so all literal power reductions are now justified. As in [finite rigidity](FINITE-RIGIDITY.md), the 16 Eᵢ generate a projective unitary action H of the binary grade space on S. The letter conjugations are exactly the two ideal grade maps Sₐ,S_c. Since H(t)|0⟩ is the ray |t⟩, each H(x) permutes the basis rays by t↦t+x. In particular its normalized trace vanishes for x≠0. The dimension of S is N, **not** the previous 256-level minimum. At this stage commutation of representatives is still a live alternative.

## 4. Derive the signed algebra and both channels

Let A,C denote unitary representatives of the buttons on S. For either matrix M denote its diagonal elements by zₜ. Item 5 gives |zₜ|²=hₘ. On a tested edge both off-diagonal entries vanish, so the edge return is |(zₜ+zᵤ)/2|²=hₘ. Equality forces zₜ=zᵤ. For the excluded edges of A, A²=H(1) as a channel and A commutes with its square. Its square interchanges those endpoint rays, hence their diagonal elements agree too. By connectedness,

    |τ(A)|²=1/2,                     |τ(C)|²=1/32,768.

This alignment uses only squared overlaps. Separate basis return probabilities alone cannot justify replacing the average of squared moduli by the squared modulus of the average.

The commutator signs of the H representatives define an invariant alternating binary form β. Indeed the commutators are scalar and each square is scalar, so the commutators square to one and multiply in each argument. On 16 bits an alternating form has 120 binary entries. The two invariance conditions have joint rank **119**, verified by [eliminating their rows](closure_cut.py), and the native two-slot b solves them. Thus β=0 or β=b.

In the normalized Hilbert–Schmidt inner product I and A² are orthonormal since A² shifts the basis by 1. The sum of squared coefficients of A on them is 2|τ(A)|²=1. Hence A is a linear combination of I and A². If β=0 every H(x) commutes with A², hence with A. This contradicts the tested transvection of grade 2 to 3 by a and distinctness of the vertex rays. This is precisely the first native hot pair. Therefore **β=b**.

The hyperbolic-pair argument in [Packed](PACKED.md) now identifies H(x) projectively with Jₓ⊗I_K on S in one common basis. In particular dim K=256. Removing the prescribed target from each letter leaves an operation preserving every grade line. Its line signs are a character, thus given by a polar grade shift. The remaining commutant acts only on K. Hence the letters have form

    Mₘ=(J_{rₘ} Uₘ) ⊗ Dₘ.

The nonzero traces imply rₘ lies in the grade support of Uₘ. As computed in §2 this is {0,1} for a and the 15-dimensional even-sum subspace for c. For each letter these supports equal im(I+Sₘ) by direct binary elimination. The joint map u↦(u+Sₐu,u+S_cu) has rank 16, the sum of the individual ranks 1 and 15. A single conjugation by Jᵤ therefore clears both shifts. This replaces the earlier six displacement tests. Now |τ(Mₘ)|=|τ(Uₘ)|>0 forces |τ(Dₘ)|=1, making each Dₘ scalar. **The restricted channels are Uₐ and U_c on the same 256-level factor, tensored with identity.**

Since the input has zero expectation on every nonidentity grade, its marginal on the derived factor is tracial. It is a Bell vector with the 256-dimensional multiplicity in suitable coordinates. Repeated usage, every compiled positive turn and exchange follow on S. Absolute unitary phases and physical parity remain outside the test.

### Corollary. Retaining only 65,535 edge preparations suffices

Order the eight displayed directions in the first slot followed by those in the second. For each nonzero grade t delete its highest nonzero coefficient in this basis and connect t to the resulting predecessor. Use the same smaller-integer endpoint as the preparation start on each retained edge. This gives a tree since every predecessor chain reaches zero in at most sixteen steps. Restrict all edge tests to that tree. The interaction between the two trace arguments matters here. First apply the relation tests to **every tree edge** to make the Kraus coefficients agree on S. Only after obtaining A²=H(1) as a channel may one infer equality of the A diagonal elements on the tree edges in direction 1 without a midpoint test. Every other tree edge still has the midpoint test for A, and every tree edge has it for C. Both diagonal alignments therefore still propagate to every vertex. The size bound on each stream is unchanged.

This count is sharp for the auxiliary task of certifying an arbitrary channel as identity on a given orthonormal frame by fixing all its vertex rays and selected two-point edge rays. Fewer than N−1 edges leave disconnected components. Applying one constant phase per component fixes every selected ray and can still change a superposition between components. This does not prove optimality among all possible button tests or preparations with larger supports.

## 5. Descend to any proposed active specimen

Suppose the exposed device factors as L⊗F and every letter acts on L alone, leaving F passive. Let R⊂L be the span of the contractions P_f S by all spectator bras f. Equivalently R is the support of the active marginal of θ. It is the reachable active span, by induction over Kraus paths and contraction of the initial pure input.

On S each letter Kraus map Kᵢ⊗I restricts to αᵢ Mₘ. Thus Kᵢ P_f = αᵢ P_f Mₘ on S. Choosing any nonzero coefficient defines a common active map Tₘ on R by dividing the corresponding restriction by αᵢ. Every Kᵢ restricts to αᵢ Tₘ since the projected ranges span R. Trace preservation and Σ|αᵢ|²=1 make Tₘ unitary on R. Every polynomial relation in the two M letters and adjoints passes to the T letters by the same intertwining. The M letters generate M₂₅₆(ℂ)⊗I because the grades are their words. Hence R carries a unital star representation of that full matrix algebra. Matrix units give

    R ≅ ℂ²⁵⁶ ⊗ K′,       Tₘ ≅ Uₘ ⊗ I_{K′}.

No upper bound on dim L or on dim F was assumed. This is uniform over all physical decompositions satisfying the stated premise. It does not select a named location among jointly transported alternatives.

## 6. Strip the new grant

If the comparator sees only the old logical data, append an unexposed finite counter and leave it unchanged by observation. Advance it on each call, simulating the ideal buttons until after the longest tested stream and then replacing one button by identity. These are stationary channels on the enlarged system. Every exposed finite test agrees, but a later call can fail. If the entire counter is included in the comparison, the closure and return tests above preclude this inference failure. Independence of the two launches is also required. A joint source can, for example, produce an exchange-symmetric entangled pair with both individual states mixed and symmetric outcome certain. A freely programmable reader given both strings could simply compute all target probabilities. These collisions explain the new premise. They do not imply the SWAP test is a unique possible physical primitive.

### Reproduction and scope

Run `python3 -B closure_cut.py "$OBELISK_LANG"` after the [native build](NATIVE.md) and `lean ClosureCut.lean`. The replay executes the original 32 words through [Packed](packed.obl), regenerates the edge program, checks nine native separation claims, compact rotations on 270 questions, every relation word on those questions, the alternating form rank, trace supports and simultaneous shifts. The [Lean file](ClosureCut.lean) checks the two-coordinate cancellation, propagation along paths and the integer midpoint consequence. The quantum argument is a written proof. No hardware outcomes are claimed.

The two-copy symmetry measurement is established, for example [Buhrman, Cleve, Watrous and de Wolf](https://arxiv.org/abs/quant-ph/0102001). Connected sets of rays for process identification have precedents including [Mayer and Knill](https://arxiv.org/abs/1805.04491). The new calculation here concerns the uncalibrated reachable span, the actual 32-word controls and the trace constraints for this button pair. The finite test is exact at the level of probabilities. A robust channel estimate from noisy overlaps remains open.
