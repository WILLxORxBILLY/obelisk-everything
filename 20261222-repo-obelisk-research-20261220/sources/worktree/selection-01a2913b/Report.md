# The cost of a carry in Obelisk

[Interactive instrument](explorer.html) · [What survives](Reading.md) · [Proof of the two-use construction](Phase.md) · [Evidence and reproduction](Evidence.md) · [Original cyclic update](../frontier-01a290db/Cycle.md)

A four-state record can respond to the same four interventions by adding two bits independently or by carrying between them. Its visible size never changes. **The minimum size of the degrees of freedom outside the record depends sharply on that composition law.**

For n ≥ 1 encounters the exact minima in the model below are

| Rule on the four amplitudes | Uses of each unknown intervention | Minimum final environment dimension |
|---|---|---:|
| Bitwise XOR | One | 2 |
| Cyclic addition | One | 2ⁿ |
| Cyclic addition | One at k fixed positions, consecutive pairs elsewhere | 2ᵏ |
| Cyclic addition | Two | 1 |

**How much of that space is readable?** With all four inputs allowed, the last parity is the finest error-free reading of history guaranteed in every one-use cyclic implementation. One minimum-size realization preserves every parity. Another can give *the same exterior state* for 010 and 122, despite their different earlier parities. Both histories add one modulo four. [Proof and three wirings](Reading.md) · [Interactive comparison](explorer.html#read)

An environment of dimension one means no extra carrier is required. The last line uses complex gates. Over real amplitudes, two uses suffice with one extra two-state factor restored to its initial state. No real orthogonal four-dimensional implementation works at any fixed number of ordinary uses. The [phase proof](Phase.md) derives an eighth root at every successful fixed use count and classifies the generator pairs at the two-use minimum.

These are deductions in a specified Obelisk reading. The report does not assert priority, an external physical law, a supply of arbitrary quantum operations from Γ, or a proof that contact occurs without an enabling relation.

## 1 · What enters the encounter

Start with [the earlier choice between two exterior contacts](../frontier-01a290db/Cycle.md) and the [signed pairing continuation calculation](../bsd-reading-01a2913b/Report.md). The [original X and Z exchanges](/Users/will/Developer/obelisk-v7/core/Obelisk/Distinctions.lean#L62) act in the chosen two-component chart. Set J=XZ. On two path slots write D=Z⊗Z and T=−J⊗J. The commuting eigenvalues (−1)^u and (−1)^v specify this Bell basis, including its phases,

    |m⟩ = (|0,u⟩ + (−1)^(1+u+v) |1,1−u⟩)/√2,     m = u + 2v.

Let S|m⟩=|m+1 mod 4⟩. One supplied intervention is the real operator A_w = X^a Z^c ⊗ X^b Z^d for w=(a,b,c,d) in the previous four-element family. The machine receives the operation, with no announcement of its label. Set e=a XOR b and z=1−a, t=e+2z.

| w | t | e | z |
|---|---:|---:|---:|
|1101|0|0|0|
|1011|1|1|0|
|0001|2|0|1|
|0111|3|1|1|

Cyclic addition updates u to u XOR e and v to v XOR z XOR ue. Independent addition omits only ue. The previous current-sign guard gave this cyclic order on the labels. We now ask for the **same relative amplitudes** in this fixed chart for arbitrary input superpositions, including inputs entangled with a reference. This is a stronger target. Different choices of phase for individual Bell vectors change the matrix that this sentence specifies.

Normalize a call by applying A₁₁₀₁† afterwards. The four relative operations B_t, up to global scalar, are I, X₀, Z₀, X₀Z₀, with

    X₀ = −Z⊗X,       Z₀ = −X⊗X.

Both are Hermitian involutions and they anticommute. Consequently B_i†B_j and B_j†B_i agree up to scalar for every i,j. This single identity drives the lower bound. Challenges are classical alternatives. There is no assumption of coherent access to a register labelling them.

**Access model.** Each independent unknown is supplied in an ordinary gate slot in a fixed causal order. All other maps are fixed isometries, possibly on larger carriers. A second use means access to that same operation again, in two slots for the same encounter before moving to the next. No controlled bypass of the call, label side channel or indefinite order is granted. Workspaces start in fixed pure states. A closed accounting keeps measured records, outputs sent elsewhere and discarded systems as part of the final environment. A laboratory device can reset and reuse its own hardware by exporting the record. The dimension here bounds a closed realization, not the live RAM needed by such an open device. Fixed complex gates are allowed for the headline bounds. Later subsections distinguish braids, measurement and added gates.

## 2 · Why a single use forces a distinction

Suppose the whole machine implements the exact unitary U_w on the payload. Its final isometry must have form

    W_w |ψ⟩ = U_w |ψ⟩ ⊗ |η_w⟩.

Indeed the output of every pure input on the payload is pure, so the joint state is a product. Applying linearity to sums of basis vectors makes the environmental vector independent of the input. It may include a global phase.

For one call, write W_i=C(B_i⊗I)A with fixed isometries. Therefore W_i†W_j is proportional by a unit scalar to W_j†W_i. Substitution yields

    ⟨η_i|η_j⟩ U_i†U_j ∝ ⟨η_j|η_i⟩ U_j†U_i.

For cyclic addition the two permutation matrices shift by j−i and i−j. Whenever the difference is odd, they have disjoint nonzero positions. The environment vectors must then be orthogonal. **Every perfect realization leaves an accessible distinction between even and odd advances.** Two environment dimensions are necessary. That claim concerns the program, independently of the incoming Bell state.

The [native engine](native/discover.log) computed the sector actions and their squares from the compiled matrices. It found a collision on a constant record. Among all seven nonconstant two-way partitions up to relabelling, exactly one binary reading recovers the squared action. It is e. This is the physical content of the quotient by two steps in the earlier cycle. [Carry.necessary](proof/Probe.lean) derives the factorization using Obelisk’s recovery theorem.

## 3 · A stronger lower bound, even when only the end matters

No correctness requirement at intermediate contacts is needed. Fix all twice-used positions to t=0. At the k positions used only once let the labels range over 0 and 1. Denote the resulting final isometries by W_x for binary words x, and their payload shifts by s(x) = sum of the bits modulo four.

Take any distinct x,y. At their **last differing single use**, exchange the two supplied labels between the words, giving x′, y′. Every later gate is common to the two executions, so its isometry cancels from W_x†W_y. The earlier prefixes can be arbitrarily different. Reversing this one relative oracle product changes only a scalar. Hence

    W_x†W_y = λ W_x′†W_y′,     |λ|=1.

But s(y′)−s(x′) differs from s(y)−s(x) by two modulo four. The two relative payload permutations have disjoint supports. Evaluating at a nonzero entry of the first forces ⟨η_x|η_y⟩=0.

There are 2ᵏ mutually orthogonal environmental states. The argument uses only two of the four labels. It does not say that every pair of four-letter histories is orthogonal. For a uniform distribution over these binary words the environment is maximally mixed on its 2ᵏ-dimensional span. Its entropy is exactly k bits. This is dimension and information accounting, with no thermal assumptions.

[Carry.split and Carry.zeroBlock](proof/Probe.lean) check the arbitrary-length mismatch and support argument assuming the swap implication on matrix entries. The isometry derivation of that implication is the written proof above. [Independent finite check](native/history.log) covers every distinct binary pair through nine contacts.

**Quantitative version.** Suppose for every word the physical isometry is within operator norm δ of the displayed product isometry with some unit environmental vector. Each two-word product then differs by at most 2δ. The same entry test bounds the modulus of every off-diagonal environment overlap by 4δ. For N=2ᵏ, applying Cauchy–Schwarz to the nonzero eigenvalues of the Gram matrix gives

    dim(environment) ≥ N / (1 + 16(N−1)δ²).

This bound uses a dilation-level error guarantee. A success rate on four basis states alone does not supply δ.

**Generality.** The same proof works for any two allowed inputs whose relative operations are projectively self-adjoint and whose intended responses are identity and a unitary S with S² nonscalar. At the swap, the two powers differ by two, hence are linearly independent. Disjoint supports strengthen the quantitative argument in this particular model.

## 4 · Attainment with a single spare pair

In addition to the four-dimensional payload take a two-state factor s initialized to zero. Use bit order (s,v,u). Write X_s for a bit flip, Z_v for a sign, and similarly for other factors. Choose a fixed real change of basis sending the two relative generators to

    X₀ ↦ X_s Z_v X_u,         Z₀ ↦ X_v.

They still square to identity and anticommute. A direct construction pairs an orthonormal basis in the positive eigenspace of the second with its images under the first, and does likewise at the source. The [exact real implementation](native/coherent.py) constructs both bases.

On a basis input the call now gives, up to a challenge-dependent common scalar,

    |e, v XOR z, u XOR e⟩  times  (−1)^(e(v XOR z)).

The controlled Z between s and v cancels this phase. Flip v precisely when s=1 and the new u is zero. This is the carry because the old u was then one. The result is

    |e⟩ ⊗ S^t|ψ⟩.

It remains valid on the entire input space by linearity. This gives the one-bit upper bound without touching the record with a measuring device. Fresh factors for the k single uses attain the history lower bound. The other positions use the two-call circuit in [Phase.md](Phase.md).

The last bit flip is a negative-control Toffoli. Fixed Clifford gates and any fixed number of unconditioned Pauli calls cannot perform the whole unknown cyclic conversion without an additional resource. Commuting calls through a fixed Clifford circuit leaves the different executions related by Paulis. With a product output environment their relative payload operations would likewise be Pauli up to phase, whereas S has projective order four. With a classical measurement of the spare sign, the carry becomes a classically chosen Clifford correction.

### Where the reading sits in the actual boundary

Use eight vacuum strands with three path slots. The adjacent signs are

    Q₁,…,Q₇ = Z_s, X_s, Z_s Z₁, X₁, Z₁ Z₂, X₂, Z₂

in the physical path basis before the two-slot Bell decoding. A signed letter j means (I−i sign(j)Q_|j|)/√2 after stripping a common phase. Execute +2,+3,+4,+5,+6,+7, then the normalized challenge on the last two slots, then the inverse word. This transports the first measured pair to endpoints 1,8 and back. The spare sign flips by e. In Bell coordinates the same phase correction and carry work. [Exact check](native/coherent.py)

The native quantum operation tested every adjacent sign on the maximally mixed four-dimensional payload under both possible classes. Only Q₁ is deterministic for all admitted inputs. The other six are fair on that mixture. Since an extremal probability on the full-rank code mixture is extremal on its entire support, this separates a payload-independent witness from a state-specific coincidence. The two rank-four code subspaces are exactly the two Q₁ sectors. Their distinguishing projector is unique up to outcome exchange. This uniqueness refers to the prepared code and the given intervention family. It does not derive that code from a symmetric empty boundary.

[An alternative using only the displayed braid words plus a measured guard](native/contact.py) uses the raw challenge. With spare bit r, read the returned spare as r XOR 1 XOR e. Correct by the squared-letter word for the representative 1101 or 1011, reset r, then use the coherent one-step braid below when e=1. After the counterword and spare reset, the two possible residual payload operations before the odd correction are identity and S². The [twelve-strand extension](native/history.py) acts on the last three slots of the previous study. There the spare sign is Z₂ = Q₁Q₃Q₅. Its initial value must be known or measured. Reading the product as a joint instrument is different from separately measuring the three factors. An arbitrary already entangled spare cannot silently be treated as a fresh one.

## 5 · Control with the same inputs and the same four labels

For independent XOR, a fixed conjugation instead sends the relative generators to X_s X_u and Z_s X_v. The anticommutation is now carried by the spare. The entire operation factors as a Pauli on s and the desired XOR on the payload, even when s has been used before. The same qubit works for every length. [Exact full-space intertwining](native/history.py)

Dimension one is impossible for n≥1. Hold every other input fixed. With no exterior dimension, the intervening isometries on a four-dimensional path have to be unitaries. The two relative operations would be conjugates of anticommuting matrices. The target XOR translations commute. Global rephasing cannot change that sign. Thus the exact cost is two dimensions. The native squared-action test gives zero extra probe bits here. That particular test cannot see the separate commutation obstruction. This is why comparing squared actions alone would have given the wrong total cost.

## 6 · What a fixed braid can do by itself

On six vacuum strands, let D=Q₃, T=Q₂Q₃Q₄ and E=−Q₁Q₂Q₃Q₄Q₅. With these signs the vacuum constraint gives E=DT. Both words below transform their three readings to (−D,E,−T). The carry is therefore a signed permutation of three present pair readings. No branch on the unknown record is needed for this **known** step.

| Execution order | Action on column m of the fixed Bell frame | Minimum |
|---|---|---:|
| +1,+2,+2,+5 | Advance with phases (−1,−i,1,i) | 4 for labels |
| +1,+4,+4,+3,−5 | Advance with a single common phase (−1−i)/√2 | 5 for the chosen coherent target |

[Exhaustive search](native/minimum.py) traversed the 11,520 projective matrices reached by the ten signed generators. Breadth-first search finds the minimum number of letters in this representation. With equal input components 0 and 2, the four-letter output is orthogonal to the coherent target. The same is true for 1 and 3. [All six native interference tests](native/fringes.log)

The physical meaning depends on the allowed phase convention. Rephasing individual Bell vectors can absorb the relative column phases of a single cycle. The stated five-letter lower bound compares both operations with one fixed phase reference. The one-use environment bound survives conjugation of the entire task by a common basis change.

## 7 · What this resolves for Obelisk

The current signed pairing can advance a known cycle. A new unknown encounter requires a further distinction for a coherent response. In the single-use realization that distinction is the response of the spare pair, uniquely determined up to sign by the two code subspaces. The next contact can use that reading while leaving the information encoded in the original Bell amplitudes intact.

The [readability theorem](Reading.md) sharpens the conclusion. With the high bits fixed, the low-bit histories form a full orthonormal basis of every minimum-size environment. Allowing the high bits to vary can change that basis. The last parity is the exact distinction common to all implementations. Only a wiring that preserves earlier readings licenses treating them as an accessible history.

A closed model remains Markovian on its full present state. The single-use lower bound explains why the reduced four-state description can remain predictively sufficient for the visible update while the physical realization has to carry other distinctions. Giving each intervention a second availability changes which distinctions can be returned to their starting state. No common clock, spatial metric or spontaneous first encounter is assumed. The positions in the proof order actual calls. They do not impose a global tick on Γ.
