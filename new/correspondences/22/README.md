# Papers 22 · From boundary defects to shared control

[Three scientific plates](Plates.pdf) · [Offline interactive atlas](atlas.html) · [Portable replay](release/Obelisk-Correspondences-22.zip) · [Instructions](Replay.md) · [Source audit](Audit.md) · [Handoff](Handoff.md)

**The finite boundary question in Haah §II.B has an exact answer for the matching model.** For an even disk, two free endpoints change the number of compatible central characters while leaving one ground state per character. Four give a qubit per character. Ten give a 16-dimensional ground space in each of two compatible characters. Fix one. Its eight binary logical coordinates can realize either of Obelisk's E and U comparison forms. They require different placements and a marked charge refinement.

![The seven-edge realization](strip.svg)

1. [Ground dimension and exact support criterion](Boundary.md). On an orientable surface the number of encoded qubits per compatible irreducible character is $2g+\max(0,(u+o)/2-1)$ for u unmatched vertices and o odd boundary circles. Disk access depends on the parities of the connected components. The finite calculation uses the restricted edge algebra.
2. [Seven-link construction](Wiring.md). The decagon needs seven physical red generators to span precisely the centralizer of h=3. One extra edge can double access. Another leaves it unchanged. The exceptional address costs three factors with the marked vertex isolated. Giving all separate pair turns still fails to synthesize its rotation.
3. [Common-word compiler](Controller.md). Six two-endpoint actors and one four-endpoint actor suffice. Only the 104 placement changes. From address 5 a single stream of at most 13 turns reaches any ordered pair of the 63 noncentral odd grades in each chart. This minimizes worst length within the stated restricted search. With coherent oriented lifts, 14 suffice for the 15,876 signed pairs. The earlier Core X menu is faster for unsigned labels but uses more four-endpoint actors.
4. [Positive metric test](Metric.md). For Takama–Grigoletto–Ohmori §3.4 there is a necessary and sufficient condition on the two maps per block, and a sharp exponential price for a global metric in the original bases. The algebraic split survives the negative example. Reutter–Zetto's dualizability theorem does not establish a dagger realization.

![Joint path](joint.svg)

## How the Obelisk algorithm enters

[Original register and F1–F22](Register.md) · [Frozen dependencies](inputs.tsv) · [v6](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/THEORY.md)

Use a proposed compression, find same-read alternatives, test continuations and pay for a separating repair. Here the red/blue monomials and their multiplication law are supplied. F2 otherness is instantiated by the swap bit, fusion on grades by addition, the separate charge by the marked quadratic refinement and F18 by the conditional transvection. On the marked nine-bit representative, charge is the XOR of all pairwise F9 change products because binomial(weight,2) has parity weight/2 on even weights. This direct evaluation uses 36 Boolean products given the bits. The actual F16 test has a sharp domain dependence. For the seven-link graph and all 256 logical labels the read map against W has fibres {x,x+h}. Any sequence of W turns commutes with translation by h, since B(W,h)=0. Inductively even adaptive W comparison transcripts preserve that collision. Adding 67 permits the comparison with 67, hot against h, hence repairs it with exactly one binary answer. Adding 92 fails. If the promise is instead *odd x inside W*, the two lifts have opposite charges, so no ambiguity remains. The graph is unchanged. This is a concrete continuation and compression test in the spirit of the Dec 21 material (inputs S0, S1, S12 and S14). A recovered numerical class, an oriented representative and a physical occurrence are separate claims.

The [E](E.obl) and [U](U.obl) programs use the original model, port, case, read, compare, other, turn, covers, force, prove and refute operations. A Python compiler constructs a shared shortest-path tree and the Rust reader executes and checks both projections. The compiler emits reference tables and a fixed order. It supplies neither spontaneous scheduling nor physical acquisition. [Lean](Bridge.lean) independently checks the placements' comparison values, endpoint panel, unique changed pairing, one extremal path with reverse, and the ordinary split. The algebra, metric and optimality proofs have separate written and executable evidence.

![Metric price](metric.svg)

The papers share a question about operations available after a completion or restriction. Their physical models are different. The disk is a finite restricted observable algebra. The chain uses a supplied tensor product. The higher completion supplies categorical data. No implication between their full phases or between simulated and authenticated execution is assumed.
