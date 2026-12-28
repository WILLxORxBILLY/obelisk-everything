# HC₄ | What composes

[18-slot program](Closed.obl) · [Transition and pair tables](closed.json) · [Composed circuit](Composed.bristol) · [Lean proof](Probe.lean) · [Axiom log](probe.log)

## Contract

This study concerns the [64 affine shifts](../hc4-native-repair/README.md). Inputs are u₀ through u₅ in generator order 516,144,9,2304,66,1056. The fixed reference function H is supplied. Frequency t reads the difference between the shifted and reference Walsh coefficients at t divided by 64, reduced modulo two. The Walsh transform is unnormalized. A known reference answer is XORed back for the original decision. The [dynamic check](dynamic.py) compares the correction for all 4096 inputs and all 64 shifts. This model does not compute H from scratch or obtain u for free from an unknown circuit.

For the chosen Walsh readings the common component is exactly Q(u) = u₀u₁ + u₂u₃ + u₄u₅ over F₂. Slot a is Q(u) + a·u. The XOR of slots a and b answers (a+b)·u. The polarization Q(u+v)+Q(u)+Q(v) is the alternating pairing on the three pairs of coordinates. The basis comparison table, permitted turns and their order are supplied. No metric, phase-sensitive equality or physical timing law is presumed.

## Executable paths

* [Shared.obl](Shared.obl) uses six input readings, three changes for Q, and other for the remaining computation. The first seven slots generate the remaining seven with zero additional changes. The [generated certificate](SharedCert.lean) has [273 checked declarations](cert.json) for 267 judgments. The emitted covers proofs concern evaluated tables. They do not by themselves prove the compiler correct. The tested differences vanish at zero, and [validation](validate.py) also compares every entry directly.
* [Target.obl](Target.obl) takes observed frequency columns as inputs for the 63 target-dependent pairs. The v8 Rust otherness engine checked joint injectivity for every selected set. Its supplemental label counts allow arbitrary labels, whereas the [original repair](../hc4-clever-fix/README.md) restricts available readings. Those costs differ.
* [Continuation.obl](Continuation.obl) generates all 64 cases from the six comparison ports. It projects them with compare against the partner port. The original 14-slot answers pass. States 0 and 1 agree on Q, yet turn by B distinguishes their successors. The compiled quotient for Q has 64 classes and passes reuse and reversible. See [execution](oprun.json).
* [Closed.obl](Closed.obl) checks 18 raw slots, 108 slot updates, all 63 pair decoders and four continuation judgments. [Execution](closedrun.json) passes 193 judgments. The original 14 slots suffice for static queries. Their closure under these turns contains 57 slots. The 18-slot alternative changes the selected frequencies.

## Why 18

Write j = i XOR 1. A basis turn updates uᵢ to uᵢ + uⱼ. Consequently Q changes by uⱼ and the slot index becomes a + (1+aᵢ)eⱼ. Each turn acts by an involution. On each two-bit mask block, 11 is fixed and 00,01,10 form one orbit. Three blocks give eight orbits. A slot set stable by permutation is exactly a union of those orbits. [Exhaustion](closed.py) tests all 256 unions for pairwise XOR coverage. The smallest has 18 slots. The chosen union consists of masks with exactly one of the first two blocks equal to 11 and the third block different from 11.

This minimum applies to the 64 readings Q+a·u with permutation-only updates for these six generators and pair XOR readout. It is not a minimum over arbitrary encodings. Six latent bits suffice if recomputation is allowed. [Probe.lean](Probe.lean) proves local turn arithmetic and that the pullback acts in reverse order on any finite word. It also uses the v7 fibre theorem and the language's reusable_along theorem. The finite orbit minimum is checked in Python.

## Checked lowering

The generic [readout](Readout.obl) synthesized correct answers but used 2, 4 and 6 effective bank inputs for 21, 35 and 7 outputs respectively. To preserve the access contract [lower.py](lower.py) connects three compiler-emitted [Cross](Cross.obl) instances, XORs their results, connects [Pack](Pack.obl), then connects each designated pair through its own [Pair](Pair.obl). The resulting Bristol file accepts six latent bits and returns all 63 corrections in increasing mask order. Its gate counts are 3 AND, 350 XOR and 9 INV. The two-reading cost refers to the slot interface, not total circuit size. The basic circuit is combinational. The six permutations are explicit external wiring choices. [Replay](lowering.log) checks the identity and each turn, 28224 output bits per implementation. No physical synthesis or timing test is claimed.

## Independent composition checks

[compose.py](compose.py) also runs v8 on the polarized comparison matrix. Q alone needs 36 supplemental labels for full state recovery, whereas the 14-slot record needs one. As a separate continuation law, the pinned core composes XOR updates on all 4096 ordered state pairs and decodes Q, parity mask 23, and the joint state. Their operational class counts are 64, 2 and 64. XOR translations and symplectic turns are distinct actions.

Run `python3.12 -B validate.py` here for the table checks. Run `bash replay.sh` for full regeneration with the adjacent repositories, installed binaries and read-only Lean cache. The script compiles copies of the four language dependencies in this directory. No Lake build is used. The [Rust .obl implementation](../fundamental-9d56c052/rust/src/engine.rs), [v8 bootstrap](../../obelisk-v8/README.md), native core and Lean are separate tools. This checks the stated interface across them. It does not assert compatibility with every proposed v8 feature.
