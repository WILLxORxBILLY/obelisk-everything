# The cost of reading who moved first
## Causal Boundary Rigidity · clean distributed observation

A fixed two-message architecture has an exact answer in whole qubits. A separate recurrence result forces bidirectional interaction to recur after a first clean read under finite closed autonomous dynamics. The existence of perfect combinations alone permits silence.

### The experiment

The fifteen perfect matchings of six occurrences are labeled in swap.py. Superimpose two matchings and take antipodes of alternating cycles, retaining doubled edges. The 225 cases in test.py give XOR for distinct labels and the same label on identical arguments. A register holds a triple x of distinct matchings. Its three pairwise comparisons form its public line D(x). Two lines must be disjoint. The A move compares each left entry with the unique member of x ∩ D(y), holding unless there is one. B is its mirror. A conflict means that applying both from stale lines loses disjointness.

The enumeration in test.py verifies the six-cycle model from scratch. All triples above L are δ+L with δ outside L, since δ is the three-way XOR. It checks the alternating A,B walk closes after six distinct states on each conflict. An anonymous vertex is fixed by exchange combined with some endpoint permutation. On 2,520 cycles there are two such vertices, antipodal, called blanks. Each of the four remaining vertices has a unique blank neighbor. Set f(x,y)=0 for first move A and 1 for B from that neighbor. A second alternating move preserves the answer and changes the nearest blank. The resulting marked domain D has 10,080 ordered pairs of triples with 360 possible local triples per side. Both initial orderings and all coherent superpositions in their span are allowed. No one supplies a starting frame.

We ask for a clean isometry

    |x⟩ₐ |y⟩ᵦ |ready⟩ᵦ  ↦  |x⟩ₐ |y⟩ᵦ |f(x,y)⟩ᵦ.

No residual data-dependent phases or garbage are allowed. Thus ignoring the pointer dephases different orders while preserving all within-order coherence. Merely disrupting each individual pair of paths is easier and does not solve this problem. The quantum model, dynamics, access to the marked span, separated laboratories and the clean reading demand are operational assumptions.

## I. The Clean Round-Trip Theorem

A sends one quantum message, B sends one quantum message back, then A finishes locally. B retains the order. Allow arbitrary local isometries, local pure workspace and e borrowed Bell pairs returned exactly. No free classical channel. All other workspace returns to fixed product states. One use, fixed-size messages, exact on D. The whole-qubit feasible region is the upward closure of the following row for each budget.

| Available Bell pairs | A → B | B → A | Total transmitted |
|---:|---:|---:|---:|
| 0 | 4 | 4 | 8 |
| 1 | 3 | 3 | 6 |
| 2 or more | 2 | 2 | 4 |

This includes the unassisted optimum and the optimum with unrestricted borrowed entanglement. The same per-direction lower bounds hold if unused ancillas are purified locally. The finite-rank tradeoff assumes the restored state has the same Schmidt rank as the initial resource. The numbers price communication, excluding endpoint memories and the output pointer. They do not settle fractional log-dimensions, additional rounds, approximate observation or an unread dephasing-only channel.

### Attainment

The explicit [16-label code](codes.txt) assigns a number c(x) in 0…15 to every local triple. Its rows are the three sorted matching labels and the message. For each y, every compatible x with the same code has the same answer. By **Obelisk.recovery_iff_constant_on_fibres** this is exactly the existence of a decoder d(c(x),y)=f(x,y) on the domain. The checker constructs the 4,188 reachable decoder entries and tests all 10,080 pairs. The code uses a chosen endpoint labeling. It implements the correct equivariant logical operation, with no assumption that intermediate messages themselves transform by a fixed physical permutation representation.

A coherently copies c(x) into four clean qubits. B uses the code and y to control the pointer write without altering either input, then returns the message. A reverses the copy. This erases every trace of x in the workspace. The argument on basis vectors extends linearly even with an external reference.

With k=min(e,2), encode 2k of the four bits by applying controlled X and Z to the traveling halves of k Bell pairs. The four Bell labels per pair are orthogonal. Send those k halves and 4−2k ordinary qubits. B coherently decodes the Bell labels, controls the pointer, reverses the Bell decoder and returns the same systems. A applies the exact inverse, including the correct Pauli order. No measurements and no shared randomness are required. All borrowed pairs are restored.

### Two different constraints on communication

On the 360 possible x, join x,z in F if some common y gives different orders. Join them in H if they have both a differing column and an agreeing column, each legal for both rows. The [integer replay](verified.txt) counts 34,110 and 21,060 edges respectively.

After the first transmission, let ρ_x be the receiver's state on the message and B's resource share before using y. Receiver preprocessing can be delayed by retaining its local input. For an F edge a common column must yield opposite certain pointer values. Hence ρ_x and ρ_z have orthogonal supports. This follows because the two eigenspaces of a distinguishing effect with eigenvalues zero and one are orthogonal.

For the return argument take a snapshot after B's action with the return message still on B's side. Include every B-side purification in the output. B's later local operations can be moved before sending since nothing subsequently comes from A. For each compatible pair, A's last isometry must yield exactly |x⟩, the fixed restored entanglement and fixed ancillas, while B holds |y,f(x,y)⟩. Apply the adjoint of A's last isometry to that target. The snapshot therefore factors as

    |y,f(x,y)⟩ᵦ ⊗ |ξ_x⟩_{A,return,B-resource}

with fixed ancillas suppressed. Crucially ξ_x is independent of y, including when the outcome changes. Let τ_x be its marginal on the return message and B-resource. For an H edge, take an agreeing column. The forward supports were orthogonal because of the differing column. B's isometry preserves their orthogonality, and the common |y,f⟩ factors out. Thus τ_x and τ_z have orthogonal supports. Keeping the pointer at B matters here. A separate retained output at A changes this factorization.

### The numerical inequalities are exact

For either graph take a positive semidefinite matrix M, zero off its diagonal and edges. Suppose the corresponding states have supports P_x and some common density σ satisfies tr(σP_x)≥1/K. Then

    K ≥ (sum of all entries of M) / trace M.

To prove it, purify σ to a unit vector h. Normalize (P_x ⊗ I)h to u_x, and divide u_x by its overlap with h to obtain v_x. These vectors have squared norm at most K, overlap one with h and orthogonality on edges. Their Gram matrix minus the all-ones matrix is positive semidefinite by projecting off h. Take its trace product with M. Only diagonal terms contribute to the Gram part, proving the inequality.

For a d-dimensional message and a fixed other marginal ω of rank r, every state lies in a space of dimension dr. Take σ maximally mixed there to get K=dr. Independently K=d² works even with unlimited entanglement. Indeed any joint state ρ satisfies ρ≤d I⊗ω. Pinch on the message basis, using Cauchy–Schwarz on the sum of the d components of a test vector to get ρ≤d pinch(ρ), and bound each diagonal block by their sum ω. With σ=I/d⊗ω the support bound follows by tracing against P_x. The forward marginal is fixed by no signalling and the return marginal by restoration.

The two supplied integer certificates give

    min(d_forward r, d_forward²) ≥ 6826/523 > 13
    min(d_return  r, d_return²)  ≥ 3018/349 > 8.

The checker verifies the zero patterns and positive definiteness directly. Each certificate M comes with an integer factor B such that 10¹² M − BBᵀ is symmetric and strictly diagonally dominant with positive diagonal. The inequality 2|ab|≤a²+b² proves positivity term by term. Floating-point search was used to find candidates only. The replay requires no optimizer. Substituting r=2^e and rounding message dimensions to powers of two proves the table. The exact integer lower bounds on arbitrary unassisted dimensions from these witnesses are 14 and 9, with upper bounds 16 and 16.

## II. The Autonomous Reader Theorem

Use a three-state internal pointer with labels ready, A, B. At each tick execute the same reversible round trip, with the receiver transposing ready and the decoded order and fixing the other value. The live inputs never change. For a correct blank pointer the even ticks are blank and odd ticks hold the order. The second read erases the first coherently, restoring interference. A three-state pointer is exactly sufficient and necessary if readiness and both answers must be distinguishable in the pointer alone, since three pairwise perfectly distinguishable states need orthogonal supports. An ordinary binary output need not identify readiness.

The round trip is a repeated circuit. For a finer autonomous description, use two internal location sectors for the message. On the outbound sector encode and deliver to B. On the inbound sector perform B's controlled transposition, return and decode at A. Swap sectors on each transition. Each block is unitary on its full workspace after extending the decoder arbitrarily on unreachable entries. The resulting off-diagonal block unitary is fixed. Location is a phase reference and has an initial condition. Each full tick uses the same two transmissions. This does not derive a flow of time from an unclocked set.

**Exchange symmetry.** A designated receiver was part of the exact price above. To remove that preference run mirrored copies on separate workspaces, each storing whether its own side moved first. The two writes agree after complementing one local convention because f(y,x)=1−f(x,y). Their controlled operations commute on the preserved data. Encode both messages, exchange simultaneously, write locally, exchange back and erase. Swapping roles swaps the two identical circuits. With k pairs per copy this uses 2(4−k) qubits per direction per full tick and 2k borrowed pairs. This is an upper bound for the symmetric two-pointer problem. No optimality for arbitrary joint two-pointer implementations is asserted.

## III. The Recurrent Interaction Theorem

An additional conclusion survives arbitrary finite internal memory and arbitrary microscopic implementations. Suppose a single fixed finite-dimensional unitary U on two complete laboratories, including their memories, produces the clean read at some positive tick m from the common ready resource. Include every carrier in the two laboratories at sampled times. Assume arbitrary coherent preparations on D, with the same initial resource. Then there is a finite bound on the gaps between intervals of length m whose actual evolution can signal **in both directions**. This is an operational statement about alternative preparations, not a count of observed communications on one basis trajectory.

Here is the witness, with entries verified by the checker.

| x versus y | 1 5 7 | 9 11 15 |
|---|---|---|
| 1 6 9 | A | A |
| 1 4 11 | B | A |

Fix the first column and change rows. B's pointer gives orthogonal outcomes, so A can signal to B. Conversely prepare an equal positive superposition of rows and choose a column at B. The first column leaves A maximally mixed on the two rows, the second leaves A pure. A's plus-test probabilities differ by 1/2. Thus even reading a single bit at B requires a return influence. This uses coherence across distinct marked inputs.

For any ε>0 there are relatively dense nonnegative powers t with ‖U^t−I‖<ε in operator norm. Cover the compact closure of the powers by finitely many ε-balls centered on powers U^j, with largest chosen index J. For any n≥J one such center is within ε of U^n. Cancel U^j to find t=n−j in [n−J,n]. This gives bounded gaps, without a practical estimate on J.

At such a t, each of the above prepared states is within ε in trace distance of its initial state. The same holds at t+m relative to its first read. In either signalling test the receiving side's two local inputs at time t differ by at most 2ε, while its two local outputs at t+m differ by at least 1/2−2ε. Choose ε<1/8. Any interval admitting no influence toward that receiver contracts the local trace distance, a contradiction. Both directions must therefore occur within each such interval. The argument also applies when m is a single full tick. It does not force a new independent fact, a fresh external message or entropy growth on every recurrence. The inputs may simply be restored.

## IV. The Silent Countermodel Theorem

Every matching configuration admits identity evolution. For an active counterexample both parties can repeatedly apply the same endpoint permutation to their own triples. This preserves the legal domain and the order value, leaves initially blank pointers untouched and requires no communication. If the law itself must commute with all endpoint permutations, identity still qualifies. Even nontrivial equivariant local motion is possible in the added quantum model by applying the same phase according to the local triple's invariant shape. No order is registered.

By **Obelisk.recovery_iff_constant_on_fibres**, a constant blank pointer cannot recover the two different order values. The silent realization meets the matching axiom anyway. Hence the axiom alone does not force the first observation. A finite closed autonomous law that actually performs the first clean read does force recurrent bidirectional influence. Reversal is still possible, so this does not force an irreversible arrow.

### Verification boundary

Run sh replay.sh in Observe from the extracted package. The standard-library Python verifier checks the finite domain, the two integer matrices, the code, the rectangle and the pointer logic. Lean 4.36.0 checks the fibre criterion, read and silent cases, alternating pointer recurrence and arithmetic cutoffs. Orthogonality, purification, the dimension bounds and the compactness argument are written proofs. No full Lean formalization or claim of historical priority.

### Replay notes

Unzip the archive, enter Observe, and run `sh replay.sh`. The package includes the parent Arrow and Recovery sources. Python 3 and Lean 4.36.0 suffice. The independent replay uses the stored certificates, without the candidate search scripts. The verifier reads triples ordered first by the number of shared matching edges and then lexicographically. The certificate factor files have scale 10⁶. The three initial lines of codes.txt, for example, specify three distinct inputs and their encoded labels, not probabilities.

The autonomous reader is internal in the sense that the pointer belongs to a partner and a single law drives its evolution. Its gates and initial ready state are supplied. Erasing the pointer by repeating the gate assumes no external copy is being kept. The recurrence result gives no positive lower bound on a universal read rate across different devices.
