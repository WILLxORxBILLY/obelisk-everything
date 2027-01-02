# Exact active rigidity up to 511 levels

[Original finite test](FINITE-RIGIDITY.md) · [Additional trials](threshold.py) · [Arithmetic and saturation](Threshold.lean) · [Signed native source](packed.obl)

**The active system need not be known to have 256 levels.** Under the closed stationary hypotheses of [Finite rigidity](FINITE-RIGIDITY.md), suppose only that its dimension k is **less than 512**. A finite extension of that test forces the entire reachable active space to have dimension 256, and both physical channels there to be the prescribed actions in one common basis. Empty extra levels are harmless. At 512, one fully used extra qubit defeats the conclusion even with unlimited trials of this kind. It preserves the logical bank. The threshold concerns identification of the **whole reachable active space**.

There are two sufficient menus. The shorter one assumes k≤362 and uses at most 399 calls in a trial. The general one allows k≤511 and has a conservative upper bound of 6,789,208. The number of trial types is very large. This is an exact result for a perfect probability law, with no claim of a practical sample budget.

## 1. Move the native question to a different launch

Use [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) with the actual two-channel deployments as cases. The disputed target is full active dynamics, including every reachable path. The old collision is a possible multiplicity in the zero-message fiber. Test that same fiber again after further native issues. Charge length, available active levels and reachable levels separately.

Keep the original perfect finite tests. C is the active space, F all passive systems including a purification. Each letter acts on C by one fixed trace-preserving channel with all memory included. No other account of the prefix reaches the terminal reader. Late questions can be measured jointly on CF. A chosen preliminary word P is allowed to change the decoder. For each fixed P and late question z, **the same decoder** must be used across all the additional histories below, regardless of length, message or inserted loop. This is a physical condition. No numerical memory bound applies to F.

Let G be the 16-dimensional binary space of the two grade bytes, of size N=65,536. The [39-call encoder](FINITE-CUT.md) gives words Dₜ implementing the chronological pair Jₜ then the 19-letter baseline B, up to scalar. The [sixteen words Eᵢ](finite_rigidity.py) of length at most 26 implement a basis eᵢ of G. All these are targets derived from the original comparisons, signs and positive production. Only their classical scripts are supplied to the device.

Choose one of the 270 single-slot real questions z. Use the same suffix as the original code to measure z in the frame just before B. On the partner ask for the signed pullback U_P† J_z U_P, a question in the same orbit. Apply the known sign corrections. The answer should be b(t,z) for P followed by grade t and B. [The ticket builder](threshold.py) handles the actual packed byte and sign. The signed table derives from the [all-word execution](PACKED.md). The separation of the resulting 65,536 strings uses the nondegenerate native comparison. At least 64 answers differ for any two distinct t.

Fix P. The spans of resulting vectors for distinct t have to be orthogonal. Indeed for one distinguishing question they are supported in the zero and one eigenspaces of the same binary effect. This holds also before a common terminal channel, by pulling back the effect. A channel output on a purified input has support spanned by all Kraus path vectors. The argument applies to their linear combinations by linearity, without access to internal paths.

## 2. A short test through 362

Use every P of length at most 180, optionally insert any W from the [identity loops](finite_rigidity.py), then issue Dₜ and the late question. Total length is at most 180+138+39+42=399. For fixed P let X be the span of the path vectors after P or PW and before Dₜ. For each t write Yₜ for the span of all images of X under Kraus maps of Dₜ. The Yₜ are pairwise orthogonal.

Every nonzero x in X has Schmidt rank at least p=⌈N/k⌉. All N channels applied to x produce nonzero outputs in the active space times the passive Schmidt support of x, and those outputs are distinguishable. The initial passive support has dimension at most k. Thus Σ dim Yₜ ≤ k² < 2N, so one Yₜ is a line.

**X is a line too.** Otherwise choose one Kraus map K of that message nonzero on X. Some nonzero x in X is killed by K⊗I, so the kernel of K has dimension at least p. But an input y in X with nonzero image produces a pure output for this message. Its passive marginal is unchanged by the whole trace-preserving channel, so its output Schmidt rank is at least p. The nonzero vector (K⊗I)y is on that output line. Hence rank K≥p too. This contradicts 2p>k.

Let S_P be the active support of the ray after P. Its dimension is at least p. For every Kraus product L of W, L restricts to a scalar identity on S_P by equality of the two path rays, including the zero image. For fixed L the scalar is the same for every P since any two such supports intersect nontrivially. Their span is the entire reachable active space R. In fact the span through depth j+1 is obtained by adjoining images under all letter maps to that through j. Once stable it stays stable, and starting from dimension at least p it stabilizes by depth k−p≤180.

Every tested loop is therefore the identity channel on R. The two order relations make both letters unitary there. For example every Kraus path of the identity is scalar. Choose a nonzero product and vary one factor, cancelling the other invertible factors. Each letter has only one Kraus direction. The grade relations now give the homomorphism H of [Finite rigidity §2](FINITE-RIGIDITY.md#2-derive-the-grade-algebra). Its 65,536 unitary representatives are linearly independent, since applying them to the launch and then B gives orthogonal nonzero vectors.

The commutator form β of these representatives is preserved by every native axis transvection. For each axis v the functional β(v,·) is either zero or b(v,·), by the transvection argument. The choice is constant on each connected component of the hot-axis graph by symmetry of β. The original graph is connected in each bank and the compiled exchange interchanges them. If β were zero all representatives would be simultaneously diagonalizable, giving dimension at most k for their span. Hence β=b. The eight hyperbolic pairs force dim R to be a multiple of 256, so here it is exactly 256. The [six displacement relations](FINITE-RIGIDITY.md#3-remove-the-residual-grade-shifts) complete the identification.

## 3. A different test through 511

Use only P empty, a or c. Follow it by **any** sequence of at most 511² of the sixteen Eᵢ, then B and the late question. The desired message is the XOR of the eᵢ used. The largest length allowed by this rule is bounded by

    1 + 26 · 511² + 19 + 42 = 6,789,208.

The preliminary word is excluded from the XOR. This menu supplements the original tests without needing §2.

Fix a nonzero vector v from a particular Kraus path after P. Normalize it. From v consider all block paths and group the output vectors by their XOR t **before** B. Through the prescribed depth, their spans Xₜ are pairwise orthogonal by §1. Their total dimension starts at one and is at most k². It cannot increase strictly at each of 511² steps. Equality of the sum at a step implies equality for each t, since each span includes all shorter paths of its own label. Appending a block then preserves this family indefinitely. Thus all finite paths satisfy the same orthogonality. This derives closure from a finite menu.

### The recurrent algebra

Now as a mathematical construction, apply independent uniform random blocks Eᵢ, recording the running XOR in a separate classical label starting at zero. Take Cesàro averages of the resulting joint states, including depth zero. The limit exists because a finite-dimensional trace-preserving positive map has bounded powers, so eigenvalues on the unit circle have no nontrivial Jordan blocks and averaging keeps just the fixed space. The same applies to the averaged maps. The grade marginal is uniform in the limit, since the walk is irreducible and doubly stochastic. Periodicity has no effect on this average.

Write σₜ for the conditional limit states and Πₜ for their support projections. These are nonzero and pairwise orthogonal, with ranges in Xₜ. The passive marginal is the same as that of v even conditional on t. Let R be the support of the average active marginal ρ. Stationarity implies every block Kraus map preserves R and maps the range of Πₜ into that of Π_{t+eᵢ}. In this paragraph restrict to R times the finite passive support. The sum Q of the Πₜ is invariant as a subspace. It is reducing for all block Kraus maps. Indeed the adjoint average channel sends Q to an effect at least Q, since vectors in Q remain there. The faithful invariant state ρ times the maximally mixed passive state gives equality in expectation and hence as operators. No vector orthogonal to Q can flow into Q under any Kraus map. Therefore for each block i and its Kraus map L,

    (L⊗I) Πₜ = Π_{t+eᵢ} (L⊗I).

Form the unital complex matrix algebra A on R generated by the active matrix coefficients of all Πₜ in a passive basis. It is closed under adjoints. Shifting the labels by eᵢ gives an automorphism of A. To check relations, for a polynomial f in the coefficients write f′ for the formal shift. The displayed equation gives L f′ = f L since the shift is involutive. If f=0 then all L annihilate f′, hence f′=0 by trace preservation. The shifts commute and give an action of G.

### The price of a block orbit

Use the finite-dimensional matrix decomposition of a complex unital star algebra, a sum of full matrix algebras acting with multiplicities. It follows by splitting minimal central projections and transporting bases between equivalent minimal projections by matrix units. The grade action permutes the central blocks. Pick one orbit of size 2^l with matrix size m. Its cost in active levels is at least 2^l m. Each block sees some nonzero Πₜ because the active marginal is faithful on R.

The stabilizer H has rank 16−l. Each automorphism of M_m is conjugation by a unitary, by matching matrix units. Choose implementers V_h for h in H. They multiply up to scalar. They are linearly independent. Indeed on the chosen block, apply V_h tensored with identity on multiplicity and passive systems to a fixed nonzero vector of a Πₜ there. The resulting vectors belong to distinct orthogonal Π_{t+h}.

The scalar commutators form an alternating binary form on H of rank 2b with radical of dimension r=16−l−2b. The 2^r radical matrices commute and are independent, so have at least 2^r simultaneous eigenspaces. Each is invariant under every V_h and has dimension a multiple of 2^b by splitting b hyperbolic pairs. Consequently

    orbit cost ≥ 2^(l+r+b),       l+r+2b=16.

Below 512 the only possibility is l=r=0 and b=8. There is just one block, of multiplicity one and size 256, since its size is a multiple of 256. In particular R has dimension 256 and A is the full matrix algebra. Every Kraus map of a given block on R is proportional to its implementing unitary by the intertwining equation. The block channels there are unitary, act irreducibly and compose according to the grade sum up to scalar.

### Exclude a transient launch

The Πₜ now all have equal rank by unitary transport. Their total rank is bounded by 256·511 < 2N. Hence each σₜ is pure. Their common passive marginal has rank exactly 256 since they are N orthogonal vectors with active size 256. In fact they form a basis on these two supports, so summing their projections gives a tracial passive marginal.

Take the Cesàro channel on the active system conditioned on XOR zero. This means retaining the zero component of the averaged maps starting at label zero and multiplying its limit by N. It is trace preserving because the classical walk is input independent. It fixes all matrices supported on R by the grade action there. On v it produces precisely σ₀.

Choose Kraus maps of this channel so the first restricts to identity on R and all others vanish there. This follows by rotating the vector of scalar coefficients on R, whose norm is one. Trace preservation makes the first Kraus map send R-perpendicular into R-perpendicular. Its output on v is supported on R, since the total output is. Every other map contributes zero on v because its rank is at most k−256<256 whereas every nonzero output vector must be on the pure σ₀ ray of Schmidt rank 256. Norm preservation on v now forces v itself to be supported on R. Its active support fills R.

Repeat for each starting vector after the three P choices. Any two resulting spaces R intersect nontrivially because 2·256>k. Their intersection is invariant under every common physical block Kraus map, and those maps act irreducibly on each space. Thus all R agree. The original launch has full active support there, and every nonzero single-letter path stays there. Hence R is invariant under both physical letters and equals the entire reachable active space. Apply the original [finite identification theorem](FINITE-RIGIDITY.md) on this space.

## 4. Exact obstruction and scope

At 512 take the ideal two banks and an active qubit initially pure. Each button applies its ideal target and replaces the qubit by the tracial state, discarding its previous value. The terminal decoder ignores it. Every tested law agrees, and the reachable active support has dimension 512 already after one button. Each button is irreversible on that support. This is a real change on a reachable input. No fixed basis makes the whole channel the prescribed unitary. The logical tensor action survives exactly. Identifying an external material bearer is a separate question. An unobserved passive sector never reached from the launch remains free at every size.

Run `python3 -B threshold.py` after [the native compiler replay](BUTTONS.md), then `lean Threshold.lean`. Python checks the signed block actions, all identity loops on 540 signed questions, 14,850 example tickets, orbit costs and call bounds. Lean checks the integer implications, rank constraint and finite chain stopping lemma. The operator, conditioning and irreducibility arguments are mathematical proofs. The two trial bounds are sufficient, with no claim that either length is optimal. These are prospective tests with no hardware data.
