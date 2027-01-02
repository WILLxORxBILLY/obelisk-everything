# Coherent mobile carrier versus tensor registers: exact Pauli-phase information gap

31 December 2026. Composition is an input to the resource theorem, not an innocuous coordinate choice. This result joins the [signed charge reconstruction](Quantum-Causal-Substrate.md), [non-Abelian contact-kernel law](NONABELIAN-CONTACT-KERNEL-20261231.md), F09 retained signed information, and the .obl compiler contract. Standard Pauli/Heisenberg algebra and projective unitary equivalence are prior art; the exact three-way labelled effect fibre under the specified graph protocol is the in-session synthesis. No native Lean or physical implementation is claimed.

## Declared common graph and internal charge transport

Use a connected graph of m≥3 resident sites (when m is even the unsigned grade realization by F18 pair transvections above applies without an additional spectator). Each site has the same n-mode nondegenerate signed Pauli algebra, n≥1, with the exact normal form H=P_n={i^p X^x Z^z: p∈Z₄, x,z∈F₂^n}. Its order is 2^(2n+2); the center is C₄=⟨iI⟩, its derived subgroup is {±I}, and abelianization is C₂^(2n+1). These follow from multiplication of the signed words: commutators are the binary pairing interpreted as ±1 and p parity survives abelianization. For quantum readings use the matrix representation dimension 2^n obtained in the earlier signed algebra proof, conditional on its hypotheses. We do not stipulate that geometry was forced from comparison alone.

The installed closed transport paths generate all of H; this requires enough independent graph cycles for the relevant generator set, and is an explicit assumption. A labelled edge swap moves the two site labels by inverse group transports; the resulting signed effect group is K⋊S_m from the preceding theorem. Work over one fixed complete unsigned permutation for all fibre counts. With tuple labels i^(p_j)X^(x_j)Z^(z_j), the kernel K consists exactly of tuples with XOR_j x_j=0, XOR_j z_j=0 and XOR_j (p_j mod2)=0. Therefore |K|=2^((2n+2)(m−1)+1).

The same group can be represented in at least two different compositional contracts:
- **Mobile coherent carrier**: ⊕_(j=1)^m C^(2^n), with block permutation and Pauli label on each incoming block. Coherence between different resident positions is permitted, and the whole conjugation channel can be compared. No independently supplied external coherent control of the entire channel.
- **Tensor registers**: ⊗_(j=1)^m C^(2^n), with permutation of independent factors and Pauli label on each incoming factor; the complete conjugation channel on the tensor product can be compared. No independent coherent "which-factor label is applied" branch. Relative central phases of factor operators multiply to a single global phase.

Both are representations of the same local swap/transport algebra; neither carrier is presumed physically obtainable merely because its representation exists. In the algebraic signed-operator comparison one can also distinguish full actual block labels (including common phase with a supplied external signed/controlled reference). Keep these three output demands separate.

## Theorem: exact hidden-effect widths

Let c_m=2 if m is even, c_m=1 if m is odd. Minimal extra fixed binary effect record width, conditional on knowing the complete unsigned permutation, is:

| Output demand | Number of distinct effects per unsigned permutation | Exact width |
|---|---:|---:|
| Full signed label tuple | 2^((2n+2)(m−1)+1) | (2n+2)(m−1)+1 |
| Complete coherent mobile/direct-sum unitary channel | 2^((2n+2)(m−1)+1−c_m) | (2n+2)(m−1)+1−c_m |
| Complete independent tensor-register unitary channel | 2^(2n(m−1)) | 2n(m−1) |

In particular even after the full tensor-register quantum channel is known, the coherent mobile channel can still carry exactly 2m−1−c_m=2m−3 (even m) or 2m−2 (odd m) additional relative phase bits per fixed permutation. This gap grows independently of internal rank n. It is a causal-composition distinction, not an entropy measure of input ensembles. It does not imply a quantum hardware advantage: the representations have different access and carrier contracts.

### Proof

Two unitaries define the same complete conjugation channel iff their relative operator is scalar, since it commutes with the entire full matrix algebra. In the mobile representation and for a fixed permutation, relative block labels must therefore all be the **same** scalar z∈C₄. Such a common phase tuple lies in K iff [z]^m=1 in H_ab. Because [iI] has order two, there are exactly 4 common phases when m is even and 2 when odd. Quotienting by this group gives the middle count.

In the independent tensor representation a tensor product of factors is scalar exactly when each factor is scalar: conjugation restricted to each factor's full matrix subalgebra forces that factor to commute with its matrix algebra, and the converse is immediate. Thus all site-central tuples in K are erased, rather than only common central tuples. There are 4^m/2=2^(2m−1) such tuples, since the parity of their i exponents must sum to zero. Dividing |K| by this yields 2^(2n(m−1)). Both quotients' counts apply to every fixed permutation because each is a coset of K. Exact readout record width now follows from fibre cardinality for the specified demanded effect, using unrestricted exact numbering of the finite class. The achievable finite numbering is a decoder, not a claim that an optimal physically priced encoder has been synthesized.

Equivalently the tensor quotient keeps only the binary Pauli grade of each final label. Their XOR is zero; the final grade is forced by the other m−1. The mobile quotient additionally retains all allowed **relative** central phase assignments up to the one common phase. A mobile spectator or a controlled-application reference could make a common phase visible, but is expressly absent from this channel contract; adding it changes the question.

For the abelianized label record, the raw tuple fixes each phase parity and grade; it has 2^((2n+1)(m−1)) possibilities. At the operator level the residual fibre is 2^m independent derived signs. To compare with the mobile channel rather than the signed operator one must first quotient the abelianized tuple by the common phase it cannot see: the common odd phase flips every parity when m is even, and is disallowed when m odd. The correctly projectivized abelianized record then leaves exactly 2^(m−1) residual coherent-mobile possibilities, i.e. m−1 relative derived-sign bits in either parity of m. Comparing against a raw phase-parity tuple that depends on an unobservable global phase would misstate the quotient.

## Exact examples and independent replay

| Internal Pauli modes n | Resident sites m | full signed operators | coherent mobile channels | tensor channels |
|---:|---:|---:|---:|---:|
| 1 | 3 | 512 (9 bits) | 256 (8) | 16 (4) |
| 1 | 4 | 8,192 (13) | 2,048 (11) | 64 (6) |
| 2 | 3 | 8,192 (13) | 4,096 (12) | 256 (8) |
| 2 | 4 | 524,288 (19) | 131,072 (17) | 4,096 (12) |

Every tuple in these four finite cases was enumerated via exact binary grade constraints and exact mod-four phase quotient; the mobile gauge orbits, tensor quotient and projectivized abelian quotient were independently counted and matched. See pauli-composition-replay.js and JSON. This verifies finite group counting, not a physical device or a fresh formal proof.

## Foundational seam

The same signed charge group, graph, reversibility and unsigned operation can cost different exact record widths depending on what composition makes physically readable. A single output probability, signed parity, local channel, or global coherent channel is not interchangeable. This connects to native .obl `word`, `turn`, `compose`, `enact`, `covers`, `compile`, and `reversible`: the compiler must expose which of these three future experiments it promises to support, derive or explicitly supply the corresponding carrier, and certify the minimum surviving signed distinctions. The proof furnishes a falsifying control for any claimed universal architecture that assigns one state/bit cost to all these contracts.

Pauli group normal forms and projective equivalence are standard; see [Gottesman, Stabilizer Codes and Quantum Error Correction](https://arxiv.org/abs/quant-ph/9705052). The precise finite group action kernel was established in the companion non-Abelian theorem. The architectural comparison is conditional and novelty of the exact specialization has not been globally certified.