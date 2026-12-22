# The hidden action of a reciprocal fusion gate

[Interactive experiment](index.html) · [Static figure](Return.svg) · [Receipts and scope](Evidence.md) · [Prior reduction](../projector-01a2915b/Proof.md)

**Finding.** A complete active three-defect test forces the otherwise unknown gate into a family indexed by one self-adjoint involution W on its retained workspace. The bare central exchange acts there by W. One edge of the local four-defect comparison exposes it. A three-use circuit cancels it without learning it. In the reversible permutation model below three uses are optimal for synthesizing one fixed coherent mixer.

This is a realization theorem for a declared port experiment. The original comparison axioms do not compel a coherent experiment or a first action.

## 1. Get the exchange from the ports

[The mixed star](../reference-01a2915b/Boundary.md) with demands 14, 15 and 16 gives the pairwise sums 45, 46, 56 and the total sum 23. The two-turn rule on generated profiles induces (h,k) → (k,1+h). Encode j=h⊕k and b=h. A half-turn fixes j and exchanges b. Call that exchange X.

Independently, [the finite multiplicity calculation](../otherness-01a290db/Boundary.md) obtains a center and two leaves. On directed incidences M exchanges source type, while S changes the leaf exactly at the center. The joined word MSMS changes the leaf on both sides. [Probe.lean](Probe.lean) applies the frozen central_sign theorem directly. These are identifications of actions. A choice to enact them coherently and a common identification of the two alternatives are additional inputs.

The abstract order-two exchange is the only compulsory action used in the next test. We never set its eigenvalue by hand.

## 2. Remove the known mixing gate from the local recoupling

Start with the aligned three-defect wiring of [the local recoupling study](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/two-defect-fusion/RECOUPLING.md). The actual [checker](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/two-defect-fusion/triple_check.py) uses fixed Hadamard and controlled phases. The zero-neighbor branch admits a more informative test. The following generalization is ours.

Let x and y be alternative two-valued port labels. Keep an arbitrary nonzero finite-dimensional workspace K, including all records that matter. A single unknown unitary U acts on one label and K. The opposite traversal is U†. Both locations access **the same** U and K. A routed XOR toggles x when y is one, acting identically on K. No relative signs are appended to the XOR. Standalone basis blanks are required. No balance, mixing angle, real structure on K, dimension of K, or clean-factor assumption on U is used.

Start with left fusion bit zero and both residual labels zero. Undo the left fusion, follow the other tree and align the survivor. The inactive controls on the left do nothing. The third, zero neighbor stays fixed. In traversal order the remaining circuit is

    x,y = 0,0      U† on x      U on y      x ← x⊕y      U† on x.

In the old implementation the input of the first controlled phase on reversal has neighbor zero, as do the next fusion and move. This is why those phase gates drop out on this column. The action of U still includes all of K. Testing the actual fixed implementation and solving for an unknown replacement are separate steps.

### The measured premise

For every unit vector h of K, require the survivor x to return to zero and its entire retained K state to return to the same ray. The new fusion label y must have a nonzero probability of being one on at least one preparation. No output phase or probabilities on y are prescribed.

In a closed unitary circuit, a pure marginal on x,K factors from y. Linearity on h, including sums of basis vectors, makes the remaining y vector the same for all h. In detail, preservation of any two nonorthogonal rays forces the y factors to have inner product one. An overlapping spanning family suffices. Thus the output equals

    |0⟩ₓ (u|0⟩ + v|1⟩)ᵧ |h⟩,       |u|²+|v|²=1,  v≠0.      (1)

This probes one fixed visible input of the two-tree operation. It does not test the bare exchange on U. The distinction matters because the bare exchange can fail maximally while (1) holds. Inactive identity is the counterexample when activity is dropped.

For known dim K = d, d independent inputs with connected nonorthogonality graph are sufficient, for example a first basis vector and its normalized sums with the other d−1. With fewer than d unentangled test rays a rival can use the live scalar Hadamard on their span and identity on the orthogonal complement. No such list certifies (1) universally. Alternatively one test state of full Schmidt rank with a retained external reference suffices by comparing coefficients in its Schmidt basis. These are exact process conditions, not single-shot statistical certificates.

## 3. Rigidity of an active return

In the label basis write U in blocks A,B,C,D acting on K. Applying the final forward U to both sides of (1) to undo the last inverse gives four equations

    A A† = u A       A B† = u C
    C B† = v A       C A† = v C.                       (2)

Indeed the first inverse supplies blocks A†,B†. The second forward gate multiplies them on the left by A or C. The conditional exchange reverses their order in the C row.

**Theorem.** Condition (1) holds exactly for

    U = γ / √2  [ I    W ]       |γ| = 1,    W† = W,    W² = I.
                 [ W   −I ]

For these gates u=v=conjugate(γ)/√2. In particular the two outputs are equally probable and have equal amplitude. They were not assigned that way.

**Proof.** If u=0, then AA†=0, hence A=0, then CA†=vC forces C=0. This violates the first-column isometry. Since u,v are nonzero, A†h=0 implies Ah=Ch=0, hence h=0. Taking the adjoint of AA†=uA gives uA=conjugate(u)A†. Thus A is also injective. Cancel A from A A†=A(uI) to get A†=uI.

C cannot vanish since CB†=vA. Now CA†=vC gives v=u. Set γ=√2 conjugate(u). Divide U by conjugate(u), calling its lower left block W. The top left block is now I and the columns have squared norm two. The rescaled equations give B′†=W and WB′†=I. Hence W²=I. The first-column norm gives W†W=I, so W†=W. Column orthogonality gives D′=−I. Substitution verifies the converse. The proof also works for bounded unitary gates on a Hilbert workspace with the stated full test.

This is stronger than finding a working matrix. It describes all gates allowed by the test, including arbitrary coherent superpositions of the positive and negative W sectors. The [Lean lemmas](Probe.lean) formalize the cancellation and involution steps under their explicit algebraic premises. The operator derivation here is a written proof.

## 4. Why the complete echo can still fail

Let Z be the diagonal matrix with entries 1,−1. Direct multiplication now forces

    U (X ⊗ I) U† = Z ⊗ W,       U (Z ⊗ I) U† = X ⊗ W.

A public basis label always returns in the first experiment. The workspace goes from h to Wh. For W=X on a hidden bit and h=|0⟩, the returned joint state is orthogonal to its input. Yet (1) passes on every h. This counterexample is internal to the newly derived family, even with the entire three-defect workspace restored.

Exact equality with the prescribed signed operator requires W=I. Returning every workspace ray without demanding an absolute sign allows W=±I. A fixed selected h can return when W is nontrivial. These three claims have different quantifiers.

### A four-defect detector, and why a whole pentagon can miss it

Here we specify the neighboring gates. Use the earlier chart and replace each Hadamard in the original movement and fusion gates by the same derived U, with a common K. Keep the original controlled phase and XOR attachments. Strip the common scalar γ consistently, or use a matched phase reference between paths of unequal length. This normalization is immaterial to a single isolated channel but matters when paths interfere.

Let A,B,C,D′,E now denote the five aligned tree maps in the source convention. The retained intermediate bit is a, and c is the total twist. The open path from C to A is

    A = controlled-W on a, applied to C.

To prove this, first fuse the first pair in both trees. On branch a the early absorption changes the next position by Xᵃ and the other pending position by Zᵃ. Moving Zᵃ through the next U gives Xᵃ Wᵃ by the second identity above. The Xᵃ is exactly the later XOR of a into the total twist in tree C. Both residual position shifts then agree. Only Wᵃ remains. This argument uses the explicit local hole alignment of the source. No translation around the ring is allowed.

For a further check diagonalize W. On sector s with eigenvalue (−1)ˢ the elementary gate is Zˢ H Zˢ, where H is the ordinary real Hadamard. [Every column of both sectors](native/trees.py) gives

    B = H A,      D′ = Zᶜ B,      E = H D′ = Xᶜ A,
    A = Wᵃ C,                    E = Xᶜ Wᵃ C.

Thus both paths from A to E agree. Testing only the composite loses W because the two modified edges cancel. Testing the aligned A–C edge on the active branch recovers W. Agreement of the original five assigned edge operators forces W=I in this extension. This is a criterion for these local trees, not a theorem that every fusion category or every implementation must use their attachments.

For a matched coherent comparison of A and C with a=1 put q equal to the probability in the difference output. A path-control addition and subtraction belongs to the detector only. Three descriptions coincide

    q = ||(I−W)h||² / 4 = ⟨h|(I−W)/2|h⟩ = weight in the negative W sector.
    P(complete direct return) = |⟨h|W|h⟩|² = (1−2q)².

The signed path test distinguishes q=0 and q=1 even though the direct overlap probability is one in both. With a maximally entangled workspace and reference, q equals dim ker(W+I)/d. In particular any nonidentity W gives q≥1/d. With arbitrary pure test states the maximum is one for W≠I. A pure h or its retained purification is required for the displayed overlap. The [visualization](index.html) plots this identity.

## 5. Cancel the hidden action without a detector

Instead of demanding a clean elementary gate, take one blank helper h₀, the position x and the same retained K. Apply these fixed reversible operations in order.

1. Use U† on the helper.
2. Toggle the helper by the current x.
3. Use U on x.
4. Toggle the helper by the resulting label y.
5. Use U on the helper.

The sequence is a fixed composition. Neither test outcomes nor an instruction counter enter. In the sector W=(−1)ˢ, the helper becomes the normalized exchange eigenvector of that sign. The toggles multiply the amplitude by (−1) to the powers sx and sy. The middle gate contributes (−1) to the power xy+s(x⊕y), divided by √2. The unknown terms cancel exactly, and the helper returns. The scalar from the three gates is conjugate(γ)γ²=γ, independent of s. Consequently the circuit acts as

    γ H on the position, identity on K, and restores the helper to 0.

Linearity covers entanglement across different W sectors and with external participants. The program does not access W, its sector bit, its dimension or its eigenbasis. If the helper and position use different unchanged sector bits, the uncancelled exponent is their XOR times (x⊕y). Common access is necessary for this construction.

**Minimum for the fixed mixer.** Permit computational basis blanks restored exactly, arbitrary basis permutations, and a fixed number of unconditional uses of U or U†. Require H on an unknown bit up to a global phase, uniformly over the derived family. Zero uses cannot split a basis state. One use fails on the pair H and ZHZ. The input basis values must enter the same two-element mixing pair to have identical output support. Before and after relabeling, the two sign tables then differ on exactly two entries and cannot be proportional. Two uses fail already for U=H because every matrix element is an integer multiple of 1/2. A returned-blank output requires modulus 1/√2. Thus three uses are optimal in this menu. This does not price a binary verdict, a postselected gate or an implementation with additional coherent primitives.

### Composition with the previous preparation

Now act on b of each orbit position (j,b). Apply the clean compiled H, then the earlier reversible [Sew.obl](../projector-01a2915b/Sew.obl) permutation on blank branch labels, then undo the compiled H. The common scalar cancels. The odd vector dⱼ=(|j,0⟩−|j,1⟩)/√2 returns unchanged. The even vector eⱼ=(|j,0⟩+|j,1⟩)/√2 goes to d₁₋ⱼ with a distinct branch label. The spectator K is unchanged on every input. Disregarding the branch labels implements the prior preparation E. On every raw position its reduced state is (I−C²)/4.

Keeping the labels permits exact uncomputation. For any specified contact of constant exponent parity p, remove the fixed common shift Cᵖ after the contact. The remaining even displacement multiplies the entire prepared sector by (−1)^((k−p)/2). Reversing preparation restores all raw positions, all helpers, the branch registers and all of K. This preserves the four earlier contact channels, including arbitrary input coherences. Comparing words of different parity against an independently oriented bypass still has the distinct complex-phase requirement found earlier.

## 6. The irreducible test left at Γ

The static axioms cannot force this result alone. A reversible identity port is silent. A gate with unobserved environmental motion passes a visible test. The nontrivial condition used here is more local than assuming full coherent recoupling, a specific Hamiltonian, or all five fusion trees. It asks for one active aligned two-tree return on a fixed visible input, with the retained workspace intact, and reversible reuse of the same operation on either position.

The actual fixed local checker supplies such a realization in its gate convention. Whether a proposed physical port supplies these capabilities can be falsified by a change of the survivor or of a retained coherent reference, a silent second branch, a mismatch of the shared operation, or an extra phase in the ostensibly plain XOR. None of those capabilities follows by merely giving the two labels names.

## 7. Stability under imperfect coherent return

Here is a conservative bound in finite dimension. Use the operator norm throughout. Suppose the map of the zero column in section 2 differs from the ideal map (1) by at most ε, for a specified normalized pair u,v, both nonzero. This is an amplitude bound uniform over the whole workspace. It is stronger than a visible count rate. Assume the adjoint and XOR wires themselves are exact.

Write α=|u|, β=|v|, l=min(α,β)−ε. Require l>0. Each equation in (2) has error at most ε and the two equations containing A† have stacked error at most ε. Since [A;C] is an isometry, the minimum singular value of A† is at least l by comparison with [uA;vC]. Hence ‖A†−uI‖≤ε/l. Divide U by conjugate(u) and call its four blocks a,b,c,d. Put

    L = 1/α,   δ = ε/(αl),   η = ε/α²,   m = √(L² − (1+δ)²).

Require m real and positive. Then ‖a−I‖≤δ, all block norms are at most L, and the minimum singular value of c is at least m by column normalization. With r=v/u we obtain

    ‖b†−c‖   ≤ t = η+δL                         from ab† ≈ c
    |r−1|    ≤ e = δ+η/m                        from ca† ≈ rc
    ‖c†c−I‖  ≤ f = 2e+e²+2δ+δ²                  from c†c=L²I−a†a and L²=1+|r|²
    ‖c²−I‖   ≤ g = Lt+η+e(1+δ)+δ                from cb† ≈ ra
    ‖c−c†‖   ≤ h = (f+g)/m                      from (c−c†)c=c²−c†c.

Here each approximate block equation has residual at most η. By polar decomposition c is within f of a unitary. The Hermitian part of c is within f+h/2 of the same unitary. Therefore its eigenvalues have absolute values within f+h/2 of one. Taking the spectral sign, choosing either sign on any zero eigenspace, gives a self-adjoint involution W within z=f+h of c. Then ‖b−W‖≤t+z and ‖d+I‖≤(t+δL)/m by a†b+c†d=0. Bounding the block operator norm by the Frobenius norm of the matrix of block bounds proves that U differs from an exact gate of section 3 by at most

    Δ = α √(δ²+(t+z)²+z²+((t+δL)/m)²) + |√2 α−1|.

The three-use circuit differs from the ideal clean action on the blank subspace by at most 3Δ, by telescoping. Use the trivial bound two whenever the preconditions fail or an estimate exceeds two. For α=β=1/√2 and ε=0.0001 the compiled norm error is at most 0.01252. [Evaluation](noise.py) · [Numerical bounds](proof/noise.log). No optimality is asserted for these constants.
