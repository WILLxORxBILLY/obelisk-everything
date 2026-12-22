# A signed word, a coherent reference, and an exact outcome

**Decision 17.** The F8 comparison plane and its alternating commutator determine neither a unique central lift nor a Euclidean metric. Both D₈ and Q₈ realize the same F8 plane and commutator. Their square responses are distinct under a controlled, phase-referenced interface. Treat the signed lift, permitted channels and reference, and any chart or metric as versioned parts of the formulation. This fixes where to place each choice without imposing a single lift. [F8](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md:3) · [D6](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md:37) · [Lean reference](Reference.lean)

**Decision 08.** The first quantum reasoning task can be a researcher and their sealed agents reproducing a two-qubit controlled square and determining which one of two declared lift models is consistent with the result. The witness computes an exact distribution, explains the collision when only native channels are admitted, and checks the literal gate recipe against the signed-word semantics. It requires neither a hardware device nor a sampled bit. A signed term, quantum channel, coherent control capability, and declared measurement basis have distinct formal roles. The runtime should return exact distributions by default. A sampled physical result, if authorized in a different runtime profile, enters as a recorded event with its declared measurement. [Mission](/Users/will/ArkenOS/qntm-oblsk/obelisk/project/MISSION.md:5) · [Independent receipt](check.json)

## Same comparison, different squares

Use the candidate convention W(x,z,p)=iᵖXˣZᶻ, where x,z are bits, p is modulo four, X interchanges |0〉 and |1〉, and Z negates |1〉. A product W(x,z,p)W(u,v,q) uses the right factor first and has normal form (x⊕u,z⊕v,p+q+2zu). Its commutator sign with reversed order is (−1)^(zu⊕xv). That sign is exactly F8 on this plane. The Rust emitter's chronological z followed by x also realizes XZ, consistent with the calculation. Native Y is iXZ. The set consisting solely of Hermitian Pauli matrices and their negatives fails multiplication closure, since XZ=−iY. Phase-4 words and a chosen eight-element signed subgroup need distinct types. [BinarySign multiplication and action](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/BinarySign.lean:74) · [Product acts right first](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/BinarySign.lean:96) · [Rust normal form](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/dictionary.rs:780) · [Emitter order](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/codegen.rs:445)

Take two lifts with the same three nonzero quotient labels.

| Declared lift | Representatives for the two axes and their sum | Square signs in that order | Group elements whose square is the identity |
|---|---|---|---:|
| D₈ | X, Z, XZ | +, +, − | 6 |
| Q₈ | iX, iZ, −XZ | −, −, − | 2 |

Each lift contains both signs of its representatives and ±I. The independent code checks eight distinct elements, closure, unitary normal forms and the square counts. A group isomorphism preserves the count, so no sign convention or relabelling within either group identifies the lifts. Replacing a representative by its negative preserves its square. Multiplying an axis representative by i changes its square and still gives the same ordinary projective action. More generally if the basis lifts obey a²=(−1)^α and b²=(−1)^β, anticommutation gives (ab)²=(−1)^(α+β+1). The possible sign patterns on the nonzero labels contain either exactly one negative or three negatives. The two models therefore even differ in the permutation-invariant statistic “how many nonzero labels square to the negative center?” This proof uses the explicit assumptions that the lift has center {±I} and the selected axes anticommute. The full candidate phase-4 word family includes both subgroups. [Dihedral realization in v7](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/SignedWords.lean:119) · [Quaternion realization in Palomar](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/unified/internal/Internal.lean:14) · [Closure and square checks](Reference.lean)

## The separating continuation and its controls

A unitary representative W induces the channel ρ↦WρW†. Replacing W by iᵖW leaves the channel exactly equal. Substitution into any ordinary circuit that accepts only this channel preserves all outcome probabilities, including with auxiliary systems, conditioning on past classical outcomes or adaptive instruments. The Lean witness and independent Python check the equality on the four matrix units for each of the 16 one-qubit words and four shifts. The general claim follows by linearity and by cancellation of the scalar against its conjugate.

Coherently controlling the **representative** is an extra capability. Supply an authorized reference qubit in |+〉 and a controlled lift C(W)=diag(I,W) relative to that reference. Run two controlled copies and read the reference in the X basis. For W=X the branches are (|ψ〉,X²|ψ〉)/√2=(|ψ〉,|ψ〉)/√2. For W=iX they are (|ψ〉,−|ψ〉)/√2. The target returns to |ψ〉 in both and the reference is |+〉 versus |−〉. A Hadamard then a Z read gives outcome 0 versus 1. The formula holds for any normalized target and the finite checks use both computational basis preparations. The following recipes are literal Clifford instructions on reference r and data t. In Q₈, an S on r and CX from r to t implements controlled-iX. The second S is essential.

~~~text
D₈   H(r), CX(r,t), CX(r,t), H(r), measure Z(r)
Q₈   H(r), S(r), CX(r,t), S(r), CX(r,t), H(r), measure Z(r)
~~~

| Experiment | D₈ distribution over 0,1 | Q₈ distribution over 0,1 |
|---|---|---|
| Controlled square, preserved reference, X read | (1,0) | (0,1) |
| Controlled square, preserved reference, Z read before any recombination | (1/2,1/2) | (1/2,1/2) |
| Controlled square, reference dephased in its arm basis before X read | (1/2,1/2) | (1/2,1/2) |
| Compare X then Z on one arm against Z then X on the other in their respective lifts, X read | (0,1) | (0,1) |

The final row is a positive sign detector and a negative lift-class detector. The two ordered products differ by −1 in both lifts. It disambiguates a frequent conflation in the language arc. Evidence of one antisymmetric crossing cannot identify the quadratic square refinement. The same binary comparison gives two different correct answers once the authorized query is squared phase in an explicit reference. One final classical bit is necessary and sufficient on the two-candidate domain with that protocol. An ordinary uncontrolled repeated application, granted only as a channel, cannot authorize this controlled construction. In particular the transformation Channel→ControlledLift would have to return different channels on two equal inputs. [Exact reference, order and dephasing proofs](Reference.lean) · [Independent gate certificate](check.json)

This small model uses an external phase reference by design. It agrees with the architectural distinction in the project’s stronger phase examples. Palomar's phase-echo work finds that complete native endpoint operations with diagonal readout stay blind, while a repeatable homogeneous interruption with additional coherent operations can separate a relative sector. Its visibility is for combinations of histories and not an absolute hidden lift of a basis history. The halfway-transport study exhibits a passive trivial representation which composes but makes a phase invisible, alongside a phase-active comparison in an explicitly supplied paired-row model. Those studies and this witness differ in their carriers and available operations. They share the requirement that an algebraic sign has a specified active representation and a measurement capable of reading it. [Phase echo, inherited obstruction](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/phase-echo/README.md:7) · [Relative sector and remaining blindness](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/phase-echo/README.md:83) · [Halfway transport and passive control](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/halfway-transport/README.md)

### Geometry control

For directions e=(1,0), f=(0,1), g=(1,1), use the oriented determinant bracket [a,b]=aₓbᵧ−aᵧbₓ. Compare this realization with the same labels assigned after the shear M(x,y)=(x+y,y). Since det M=1, the entire ordered bracket table, including magnitudes and signs, agrees. Yet e·f=0 and (Me)·(Mf)=1 with the usual Euclidean dot product, and f has squared norm 1 before and squared norm 2 after. The angle from e to f is 90° in the first realization and 45° in the second. The standalone proof checks the integer tables. It is a countermodel to recovering Euclidean geometry from this incidence and pairing contract. A fuller chart or physical field model can impose further geometry by explicit hypotheses. [Geometry theorem](Reference.lean) · [Port transvection model with declared additional hypotheses](/Users/will/Developer/obelisk-v6-wt/seed-field-01a290db/Result.md:44)

## Profile to admit

- The **signed** input carries the normal form and its chosen realization, with exact p modulo four. Composition certifies the relevant equality. Conversion to a projective value drops p explicitly.
- The **ordinary quantum** input carries an exact channel on a declared register. It grants use of the channel, not coherent access to an implementation arm or a particular representative.
- The **coherent reference** input carries a reference preparation, authorized data register and a controlled signed lift calibrated to its unchanged branch. The reference must survive until recombination. If this capability is absent, the implementation can return the proved channel collision for the lift question.
- The **measurement** request includes the register, basis and output mode. The first profile returns an exact distribution. Reading an externally sampled bit requires an event carrying its measured outcome. The coherent quantum state and the classical outcome have different access and retention rules.
- The **proof graph** links the program, signed-word convention, representative/control map, reference preparation, realized gate sequence and distribution. Add the negative control alongside the successful output. Geometry annotations carry chart and metric IDs. Promotion of an emitted backend requires an exact transformation or distribution comparison at the named interface.

### Reproduce the fresh checks

~~~sh
/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean   -j1 -DwarningAsError=true Reference.lean
python3 -B check.py
~~~

The standalone Lean file imports Init and uses integer complex coordinates and explicit normalization denominators. The gate-recipe witness tracks the two Hadamard normalizations separately from the integer amplitudes. The independent Python check uses exact integer pair arithmetic and rational probabilities. This study exercised neither an existing project compiler nor a physical device.
