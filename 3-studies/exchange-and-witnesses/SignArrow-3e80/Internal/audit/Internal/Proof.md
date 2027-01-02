# Who moved first, and how long can the answer last?
## Causal Boundary Rigidity · The internal order record

A matching pair can contain a fresh order degree of freedom. An autonomous closed writer can make that order look classical to both partners for N successive steps. In the symmetric six-cycle model below the smallest hidden dimension is **2⌈N/2⌉**. No fixed finite hidden space suffices forever.

This statement concerns a repeatable visible record. It never assumes a conscious reader, measurement collapse, random choice of a particular universe, or an externally operated reset. It does assume a quantum implementation, an initial sector and a repeated update. These assumptions matter.

### 1. The Six-Cycle Theorem

Superimpose two perfect matchings of six occurrences. Pair antipodes on each alternating cycle, retaining doubled edges. The 15 matchings have labels 1 through 15 in swap.py. The checker traces all 225 ordered comparisons and verifies x ★ y = x XOR y for distinct labels, and x ★ x = x. Endpoint permutations preserve this comparison.

Adopt the following boundary rules from the preceding experiment. Each live triple T contains three distinct matchings. D(T) is the triple of pairwise comparisons. Public triples must be disjoint. Move A updates the left triple by comparing every entry with the unique element of its intersection with the right public triple, holding if there is no unique element. B acts on the right by the same prescription. A hit p transforms {p,p+b,p+c} to {p,b,c} in binary coordinates. The new public line {p+b,p+c,b+c} misses the partner line containing p, since b,c,b+c are on the old disjoint line. Repetition restores the original triple.

A conflict means simultaneously using both old public lines violates disjointness. A start is anonymous if some endpoint permutation together with exchange fixes it. Keep the roles distinct when counting states. Write h₀=s, and follow A,B,A,B,A,B. On each conflict this traces a six-cycle. The other order takes the opposite direction. Here is one entire cycle.

| j | left triple | right triple | first move from the nearer blank |
|---|---|---|---|
| 0 | 6 7 15 | 2 9 15 | blank |
| 1 | 1 6 9 | 2 9 15 | A |
| 2 | 1 6 9 | 6 13 15 | A |
| 3 | 8 9 15 | 6 13 15 | blank |
| 4 | 8 9 15 | 6 9 11 | B |
| 5 | 6 7 15 | 6 9 11 | B |

Here and below “blank” means a recognized initial configuration, with no extra label attached. It does not mean an empty physical state.

The finite proof in test.py enumerates all 35 public lines, every ordered disjoint pair, and the triples δ+L with δ outside L, including zero. This is exhaustive because δ is the XOR of the original triple and the three pairwise sums are its translate. Of 94,640 states there are 20,160 conflicts. The checker verifies closure, the involutions and the six distinct vertices before return. It tests the symmetry predicate on orbit representatives under all 720 endpoint permutations and the two role choices. Conjugation preserves that predicate. It partitions the cycles as follows.

| anonymous vertices | cycles | anonymous starts |
|---:|---:|---:|
| 0 | 720 | 0 |
| 2, always antipodal | 2,520 | 5,040 |
| 6 | 120 | 720 |

Thus exactly 7/8 of anonymous conflict starts have a unique anonymous vertex on their three-state serial orbit. The remaining 720 belong to a single symmetry orbit. These fractions count states, with no physical distribution implied.

### 2. The Internal Order Theorem

On the two-blank cycles write P for the antipode on blanks, m₀(s)=As, m₁(s)=Bs. The 10,080 marked states are uniquely m_b(s). Their adjacent blank identifies the first edge and hence b. Let T swap the two vertices on each edge joining marked vertices. Then

    T m_b(s) = m_b(Ps).

The middle edge acts on the other partner. Consequently T preserves b. This binary distinction is relational. Swapping the roles complements it.

Within the existing matching Hilbert space put w_s = (|m₀(s)⟩+|m₁(s)⟩)/√2. The two-dimensional span is an encoded qubit. A first unitary exchanges each |s⟩ with w_s and fixes the orthogonal complement. These swaps have disjoint supports. A second unitary T completes both routes. Both commute with endpoint relabeling and role exchange. No ancillary qubit is needed for this two-stage procedure on the promised starts. The two orthogonal routes are available because the start occupies a proper subspace. Generic superpositions of matched states and the two staged gates are extra capabilities beyond the combinatorial rule.

On a six-blank cycle each endpoint of a completed route has two possible starts with opposite orders. By **Obelisk.recovery_iff_constant_on_fibres**, order cannot be recovered from that endpoint. One extra bit is sufficient and necessary by the same criterion. Even without demanding readability, two columns of an isometry on the three-state serial orbit supported on both neighbors share exactly one nonzero output. They cannot be orthogonal without an auxiliary flag. Since the six-blank starts form one orbit, no equivariant domain can admit a nonempty proper subset of them. This proves maximality for exact balanced two-route motion and endpoint readout on invariant domains of anonymous starts. No conclusion about arbitrary other protocols follows.

### 3. The Missing Stage Theorem

A state reached after the first step from s is also reached after the second from Ps with the **same** order. Label the two blanks by u ∈ {0,1}, order by b, and stage by t=0,1 for the first and second steps. In marked coordinates the visible map is

    (u,b,t) ↦ (u XOR t, b).

By **Obelisk.recovery_iff_constant_on_fibres**, b descends, stage and origin do not. Every fibre has two elements, so exactly one extra bit repairs full history by that same theorem. Postprocessing the visible pair cannot separate them. Internal.lean checks these statements via Obelisk.Recovery and Arrow.exactRepair. This is the mechanism behind an order record without a readable clock.

The record is joint. For fixed known s, the two completed product basis states differ on both registers, as checked exhaustively. Tracing either partner kills the cross term, so each reduced state equals the corresponding fair mixture. A joint inverse can reveal the phase. Without knowledge of s, for uniform usable starts and fair orders the optimal success probability from just one live triple is **9/14**. The two conditional ensembles are diagonal, so any POVM reduces to a decision rule on the basis labels. Summing the larger count per label gives 6,480 of 10,080 for each partner. The joint decoder succeeds with certainty.

### 4. The Even Memory Theorem

Fix N≥1. A single time-independent unitary W acts on the matching pair and a d-dimensional internal memory initially in an invariant pure state e. It commutes with endpoint permutations and exchange, with an ordinary unitary symmetry action on memory independent of the visible state. For every usable blank s require that, at steps j=1,...,N, the visible state is the equal **incoherent** mixture of

    m₀(P^(j−1)s), m₁(P^(j−1)s).

Thus both partners remain in the device and the complete visible pair lacks interference. The first two steps have the native route endpoints. Subsequent steps cross the middle edge repeatedly, preserving the first-mover answer. This is a specified durability experiment. There is no resetting, external intervention or assumed access to a clock. The minimum d is

    d(N) = 2⌈N/2⌉.

**Lower bound.** Fix a reference blank s and for each j start from s_j=P^(j−1)s. The N states v_j=W^j|s_j,e⟩ all end on the same pair of marked states. They are orthogonal. For k>j cancel the common j powers. The remaining inner product pairs a blank with a positive-time marked state, hence vanishes.

Choose a symmetry r exchanging roles and fixing s. It also fixes Ps because the antipode is intrinsic. On the two marked states it swaps them. Write R for its memory action. Invariance gives

    v_j = (|m₀(s)⟩ a_j + |m₁(s)⟩ R a_j)/√2.

The a_j are unit vectors, and orthogonality of v_j implies orthogonality of a_j. Thus d≥N. The required vanishing cross term gives ⟨a_j,R a_j⟩=0. Applying r twice gives R²a_j=a_j. If d=N the a_j are a basis and R is a unitary involution on this space with trace zero. Equal numbers of +1 and −1 eigenvalues force N even. This proves the lower bound even if internal paths could interfere between sampled steps.

**Attainment.** Take d the least even integer ≥N. Use slots 0,...,d−1. Endpoint permutations act trivially on slots and exchange swaps each adjacent pair via i↦i XOR 1. Start with e=(|0⟩+|1⟩)/√2. For each j,s,b define

    q(j,s,b) = |m_b(P^(j−1)s)⟩ |(j−1) XOR b⟩.

These are mutually orthonormal across all triples of indices. For fixed b the slot identifies j, and the visible state then identifies s. Different b have disjoint visible supports. Exchange flips b and the low slot bit together. Set W to send each blank with e to the symmetric combination of the two q(1,s,b). Send q(j,s,b) to q(j+1,s,b) for j<N. Send the symmetric combination at N back to the blank with e, and the antisymmetric combination at N to the antisymmetric combination at 1. Fix the unused complement. In the symmetric and antisymmetric bases these are disjoint cycles, hence a single equivariant unitary. Distinct order slots erase the visible cross term at each step. This construction also preserves each individual branch until the return. It reaches the bound.

At N=2 a single internal qubit serves both the first branching and the second move. At N=3 the required hidden dimension jumps to four. For powers of two ≥2, N protected steps cost log₂ N hidden qubits. The memory is initially prepared and is additional to the visible matching pair. The construction assumes general joint unitaries, with native basis paths on the promised inputs. It does not synthesize such gates from matching permutations alone.

**Coherent variant.** If the visible target is instead the pure w at each step, the same orthogonality argument gives d≥N. Use j−1 as slot independent of b, trivial action on slots, and cycle each blank through N symmetric states then back. This achieves N. In particular one homogeneous visible-only unitary cannot implement both stages for every blank, even though two externally selected unitaries can.

### 5. The Infinite Return-Time Theorem

For a permanently dephased visible record in the same repeated-unitary experiment, the least hidden Hilbert dimension is countably infinite. The finite lower bounds exclude every finite d. To attain the bound take slots indexed by all integers. Exchange swaps 2k with 2k+1 for every integer k. Keep the same invariant initial e. Use q(j,s,b) for every integer j, taking slot j−1 for b=0 and its paired neighbor for b=1. Parity defines every power of P. All these states are orthonormal by the finite argument. For each s shift the antisymmetric combinations forward one step for all integer j. Shift the symmetric combinations forward too, inserting the blank with e between positions 0 and 1. Fix the unused complement. These bilateral shifts are bijections on an orthonormal basis, commute with symmetry, and give the required mixtures at every positive step. No phase has been destroyed globally. The inverse shifts still exist.

The negative half of the same construction also gives marked states before the distinguished blank. Thus the blank can be the unique unmarked point in a two-sided trajectory. The sign of time is absent from the property of being marked. In particular, no global irreversible arrow follows even from a record that persists for every positive step. The infinite supply of slots and the selected blank remain physical premises.

### 6. The Absorbing Record Theorem

An operationally irreversible implementation exists with a specified discard. Use a fresh hidden qubit with exchange X. On blanks and marked states define an isometry

    |s⟩      ↦ (|m₀(s),0⟩ + |m₁(s),1⟩)/√2
    |m_b(s)⟩ ↦ |m_b(Ps),1−b⟩.

Distinct blank images are orthogonal. Marked images are orthogonal. Where the two classes share visible support their hidden bits are opposite. The map is equivariant. On other visible sectors use identity with |+⟩. Discard the hidden output at every application. The resulting channel writes a fair classical order mixture, then preserves the two marked sectors forever. Dimension two per pure dilation is minimal because a blank has rank-two visible output. For classical histories, **Obelisk.recovery_iff_constant_on_fibres** identifies the lost distinction between entering and revisiting a marked state. For the quantum channel there is a direct stronger witness. A blank and the equal mixture of the two marked predecessors have identical output. No recovery channel can restore both inputs.

This channel needs no observer. It needs an irreversible boundary or a continuing supply of fresh internal degrees of freedom. Its visible record is a classical mixture. A unique absolute outcome is not proved by unitary entanglement.

In finite dimension a closed unitary that preserves a marked subspace maps it onto itself by equality of dimensions. Its orthogonal complement is then invariant too. It cannot write into that absorbing subspace from a blank. Even the weaker finite-horizon test above requires unbounded dimension as N grows. For any particular finite closed unitary, arbitrarily close returns also follow by packing its powers into finitely many small matrix-norm balls and cancelling two powers in the same ball.

### 7. The Stationary Countermodel

The same perfect combinations admit identity evolution, the reversible writer with exact return, and, with a discarded register, the absorbing channel. The first two already disprove compulsory irreversible passage. The directed update, chosen blank sector, quantum linearity and exclusion of the return are substantive additions. What follows conditionally is a quantitative cost of hiding the return, and a native distinction between knowing who moved first and knowing how far the interaction progressed.

### Verification

Run python3 test.py with assertions enabled and sh check.sh from Internal. The first checks the finite enumeration, distinct supports, uniform local readout and slot indexing through horizon 100. Lean 4.36.0 checks the reduced fibre, repair, continuation and cyclic-return lemmas. The all-N Hilbert-space arguments above are written proofs. No priority claim is made.
