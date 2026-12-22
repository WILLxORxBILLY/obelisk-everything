# A sign invisible on closed braids, and the size of a shared boundary

[Main result](Report.md) · [Interactive checks](explorer.html) · [Phase and boundary tables](native/frames.json) · [Evidence](Evidence.md)

## 1 · Access model

The official [linear crossing C](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/YetterDrinfeldR4.lean#L69) permutes basis vectors by B(x,y)=(2x−y,x). Extend its rational matrix to complex amplitudes. Encode two records in four successive binary path heights on **ten** σ strands in the vacuum sector. Use the same normalized Bell basis on each block,

    |m⟩ = (|0,u⟩ + (−1)^(1+u+v) |1,1−u⟩)/√2,    m = u+2v.

The two bits specify eigenvalue signs of D=ZZ and T=−JJ, with J=XZ. Globally this is a 16-dimensional path space. This particular encoding and the origin of its cyclic labels are choices. We grant arbitrary adjacent Ising braid letters and inverses on the ten strands, no additional modes, measurements, arbitrary external controls or postselection. An overall scalar phase is free.

Count each use of an extra interaction (I−iH)/√2 or its inverse where H is a Hermitian unitary product on four Majorana endpoints. This is a specified angle in a representation. It introduces no primitive angle for Γ. A single fixed quartet with either sign suffices, because free braids bring any quartet to it and can change its orientation. The sign can also be changed by a Pauli pulse. The [source's interacting example](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/Pairing/Majorana.lean#L626) includes a quartic term on six modes. It does not supply this calibrated ten-mode operation. On six modes a quartic support is complementary to a pair within a fixed parity sector. The distinction is essential on ten.

## 2 · Why there is an exact cost

Ignore phases temporarily. A Pauli on the path space is an even subset of the ten endpoints up to complement. Addition is symmetric difference, and the commutation exponent is intersection parity. One direct proof uses the nine bonds Qⱼ=iγⱼγⱼ₊₁. The path edges form a basis of even subsets. A label commuting with every bond has equal adjacent membership bits, hence is empty or full. The full product becomes a scalar in the fixed vacuum sector, leaving 256 distinct Pauli labels. Compare the [earlier endpoint proof](../frontier-01a290db/studies/a09/Report.md).

A braid permutes endpoints with signs and therefore takes each pair to a pair. The extra rotation on support M acts on the labels by

    τ_M(S) = S                     if |S∩M| is even
             S symmetric-difference M   otherwise.

This follows by expanding the two factors of the conjugation. Any braid followed by one such gate and another braid can therefore be put in the form one braid **then** one oriented quartet in the output frame. Its inverse has the same label action. There are exactly 210 four-subsets to test. Free squared braids generate all sign corrections from even Pauli words.

Number endpoints from 1. The four input observables D₁,T₁,D₂,T₂ have respective supports 34,25,78,69 where digits denote endpoint sets. Their forward conjugates under the desired label permutation have supports

    78, 69, 34, {2,3,4,5,7,8}.

For example the last input bit is the XOR of the two outgoing low bits and the first outgoing high bit. This follows by inverting the formula in §2 of the [main argument](Report.md). The last support has minimum size four after complementing. Thus zero extra rotations cannot give even the required basis readings. The same obstruction for the double crossing follows from the images of T₁ and T₂.

For a single extra rotation, undo its transvection on those four supports. All four must become disjoint pairs. The first three pairs must remain intact since a one-point intersection would turn a pair into a four-set. The last support has representative {1,6,9,10}. For it to become a pair up to complement, the quartet must contain both 6 and 9 and exactly one of 1,10 and one of 2,5. This gives exactly four possibilities. The argument uses the complement and the requirement that the resulting pair be disjoint from the first three.

For each possibility a permutation sending the input pairs to the required output pairs exists. The two remaining endpoints make a fifth pair. Orient the first four pairs to fix their signs and use the fifth to satisfy the signed permutation determinant. All such orientations are attainable since squared adjacent braids flip any even set of endpoint signs.

## 3 · A phase ratio that rules out every one-rotation realization

Write the lifted action as

    |x,y⟩ ↦ φ(x,y) |2x−y,x⟩,         |φ|=1.

**Completeness of the phase enumeration.** For a fixed final quartet and sign, any two successful implementations differ on the input by a braid fixing the four commuting sign observables individually. That forces preservation of each of the four endpoint pairs and the unused fifth pair, with its orientation. On each pair the remaining signed permutations are rotations by multiples of a quarter turn. The spin representation therefore contributes, up to one common phase,

    i^(s₁u + s₂v + s₃w + s₄t + s₅(u⊕v⊕w⊕t)),     sⱼ ∈ {0,1,2,3}.

Here x=u+2v and y=w+2t. The fifth eigenvalue is the product of the other four up to a fixed sign, absorbed by the choice of s₅. Conversely independent rotations within the five pairs are available. Reversing the final quartic angle differs by a Pauli correction, which can be pushed to the input. The 1,024 exponent choices give 512 distinct functions, since the only redundancy is adding two to all five coefficients. Test singleton and two-bit inputs to see this.

Consider the ratio

    Ω = φ(0,2) φ(1,1) / [φ(1,3) φ(0,0)].

All five contributions above cancel. Each of the four pairs of records in this expression crosses by ordinary interchange, so a common arbitrary rephasing of the single-record basis also cancels. The formula even cancels a global gate phase. Here are four reference calculations. Entries are exponents modulo four after setting φ(0,0)=1.

| Final quartic support | 02 | 11 | 13 | 00 | Ω |
|---|---:|---:|---:|---:|---:|
| 1,2,6,9 | 2 | 2 | 2 | 0 | −1 |
| 1,5,6,9 | 3 | 0 | 1 | 0 | −1 |
| 2,6,9,10 | 3 | 0 | 1 | 0 | −1 |
| 5,6,9,10 | 2 | 0 | 0 | 0 | −1 |

The [four reference words](native/references.json) and [operator construction](native/lifts.py) determine this finite calculation. The exact phase arrays of the four classes have disjoint orbits in the enumeration. Thus **all 2,048 one-rotation lifts have Ω=−1**. The official linear crossing has Ω=+1. This proves a two-rotation lower bound independent of local phase conventions in this encoding.

**Upper bounds.** [The compiled words](native/lifts.log) give C using two extra rotations, C² using one, and the required labels with one. The first word applies adjacent generators in the recorded order followed by quartets {1,3,4,5} and {1,2,6,9}, then Q₇. The second uses generators 3,5,7, quartet {1,2,9,10}, then Q₅,Q₇. The sign convention for each quartet is specified by the generator below. The matrix check compares every entry up to a single common scalar, including relative phases. A simpler assembly by applying C twice would cost four. Compiling the entire return removes three of those interactions.

To reproduce the orientation, for a listed set take its representative excluding endpoint 10, using the complement if needed. Multiply Qⱼ in ascending j for which the set has odd intersection with {1,…,j}. If this product is skew, multiply by i. This is H. The compiler discards the common normalization at intermediate steps and checks proportionality at the end.

## 4 · Closing the braid hides a real difference

Require actual complex Yang–Baxter equality and agreement on identical inputs up to one overall phase, normalized to φ(x,x)=1. With b(x,y)=2x−y and φ=i^p, expansion of 121 and 212 gives

    p(x,z)+p(b(x,y),b(x,z)) = p(y,z)+p(x,b(y,z))  mod 4.

Of the 2,048 lifts, 64 pass this equation, 128 have the prescribed diagonal, and **16 pass both**. The [table of all 16](native/frames.json) includes a word, sign corrections, a dimension and a constructive boundary frame for each. The computation also directly checks both triple products on every triple.

For each of these 16 lifts one surface has the −1 sign on the exchange of its two distinct labels, the other +1. This is a relative exchange phase, without assigning fermionic particle statistics to either surface. For example, lift 01 sends the superposition (|0,2⟩+|1,3⟩)/√2 to (|2,0⟩−|3,1⟩)/√2. The reference sends it to the plus state. The outputs are orthogonal. The two sectors can have identical separate reduced populations. The experiment requires a phase-sensitive joint preparation and readout.

For the **uncalibrated** family, two identical uses suffice. Superpose the two composite inputs (02,11) and (13,00). Project onto the plus superposition of their correct outgoing pairs. Its probability is (1+Re Ω)/2. One use cannot distinguish the whole family with certainty, even with an arbitrary ancilla. Fix a one-rotation lift. Precompose it by every ±1 character of the input bits. These 16 choices remain in the family. The overlap with the reference for an input with populations qⱼ is the signed transform of the entries qⱼφⱼ. If all overlaps vanish, orthogonality of the characters forces every entry to vanish, contradicting normalization. A mixed input can be purified. This is a discrimination result under the promise of either the reference or one of the lifts.

## 5 · The exact shared boundary dimension

Seek one complex boundary space with a fixed unitary Aₓ per label. It passes once through the records in order, with no access to other labels. After x then y, the unitary is Aᵧ Aₓ. Require the identity

    Aᵧ Aₓ = φ(x,y) Aₓ A_{2x−y}                                      (1)

on **all boundary inputs**. This is the precise implementation contract. Independent scalar rephasings cannot do it. No limit on the number of records is needed.

**Construction.** A table row gives a basis register g, an update key k and a cost h. Apply

    Aₓ |g⟩ = i^h(g,x) |g XOR k[x mod 2]⟩.

For lift 01, k=(0,1), h has rows (2,3,3,0), (1,1,0,0). For lift 09, k=(1,2), h has rows (0,0,2,2), (0,2,2,0), (0,0,0,0), (0,0,0,0). Each is unitary because it permutes the basis with phases. Substituting every g,x,y verifies (1). [Lean checks](proof/verify.log) cover all 16 tables. The basis index is an internal state, with no absolute position or time.

**Lower bound for arbitrary unitaries.** Write a=0 or 1 for the surface with φ(a,a+2)=−1, and b=1−a. Since these pairs simply interchange, Aₐ and Aₐ₊₂ anticommute. In finite dimension their determinants force even dimension. Put

    η = φ(a,b) φ(a,b+2).

Conjugation twice in (1) gives Aₐ⁻² A_b Aₐ² = η A_b. In eight cases η=+1 and the two-dimensional witness attains the lower bound. In the other eight η=−1. In those cases A_b exchanges the λ and −λ eigenspaces of Aₐ². Both Aₐ and Aₐ₊₂ preserve each eigenspace and anticommute there. Each nonzero eigenspace therefore has even dimension, and the two dimensions in a pair agree. The total dimension is divisible by four. The four-dimensional witness attains it. This argument allows arbitrary complex unitaries, including ones outside the table construction.

**An observable for the cost.** In this family the gauge-independent ratio

    Ψ = φ(0,1) φ(0,3) / [φ(0,2) φ(0,0)]

equals −1 at minimum dimension two and +1 at four. Rephasing the input and output label bases by the same single-record phases gives reciprocal factors on 01 and 03. The denominator is unchanged. The [native two-path test](native/measure.log) checks this along with Ω. The dimension interpretation is conditional on the 16-member promise. A clean reference also gives Ψ=+1 and is separated by Ω.

**All lengths.** Define F(x₁,…,xₙ)=Aₓₙ⋯Aₓ₁. At any adjacent crossing the input F equals the output F times φ. The untouched prefix and suffix multiply both sides of (1). The inverse gives the opposite phase. Composition telescopes. Every braid returning its ordered labels has phase one, because F is invertible. More generally the trace of every braid word equals the trace for the reference, since only fixed labelled configurations contribute. A closed labelled path is stronger than merely returning the underlying strand permutation.

Let D act on a register and boundary by applying F controlled on the register word. For lifted exchange R and the official C, D R = (C ⊗ I) D, including spectator factors. Apply D⁻¹ before an entire braid network and D after it to obtain the reference network with the boundary restored. This trades per-contact interactions for two boundary passes with controlled operations supplied. It does not make those controls free Ising braids. The dimension theorem concerns (1), without a claim of minimum among every circuit architecture.

The operational result is sharp. A whole family of closed observations can miss a distinction that is necessary to compose open encounters in a common phase frame. A shared finite state accounts for it. No previous encounter log enters the update.
