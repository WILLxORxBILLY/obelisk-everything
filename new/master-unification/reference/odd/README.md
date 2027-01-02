# Odd registers, a preserved controller and the price of the final sign

[Phase-limited recovery theorem](PHASE.md) · [Core XI](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md) · [Native compiler](replay.py) · [Receipts](data/receipts.json) · [Run](replay.log) · [Seven Lean components](Fold.lean)

## Partition theorem

For odd n write Ωₙ(σ) for the Core XI state on n real 16-dimensional registers, extended by linearity to complex states if required. For a fixed partition into blocks of arbitrary sizes let k be the number of **odd-sized blocks**. Then k is odd. The minimum trace distance to the set of states separable across those blocks is exactly

    dist(Ωₖ(σ), fully separable on k registers),

with Ω₁(σ)=σ. The identity is valid for arbitrary input σ and for either real or complex separability, using the same convention on each side.

Consequently every Ωₙ is separable across **every bipartition**. Every pure nonstabilizer target from Core XI gives a state of entanglement depth exactly two. Indeed the fixed grouping into pairs and one singleton is separable, while complete separability fails. On each flat ray the distance for any fixed partition is either zero (k=1) or precisely 5/8 (k≥3), by the [Core XI distance theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md). The order of the inaccessible correlation can be arbitrarily large while the preparation depth in this sense stays two. A convex hull over different blockings is a different target set.

### Derivation

Write d=16. Let Jₓ be the real signed grade units with central cocycle η. The grade pairing is B. Expand the state as

    Ωₙ(σ) = d⁻ⁿ Σₓ tr(Jₓᵀσ) Jₓ^⊗n.

The expansion follows from the odd address permutation. In a binary hyperbolic chart put the XOR of the addresses first and the first address XOR each other address in the remaining positions. The joint sign of any diagonal word is evaluated on the XOR, and a simultaneous shift moves only that first output. Odd multiplicity retains the sign of a word representative. The first input is the XOR of all outputs. [Lean](Fold.lean) proves the parity and inverse-first identities at every odd size. Even multiplicity loses the first input. No choice of amplitudes repairs this particular linear permutation.

Apply this local inverse in each odd block. Its unused factors are normalized identities. In each even block group the registers into pairs. On a pair, in the real Bell basis |b⟩=vec(J_b)/√d, the observable Jₓ⊗Jₓ has eigenvalue (−1)^B(x,b). Thus all even blocks split into ordinary independent uniform Bell labels. Conditional on their sum s, the odd logical registers carry Ωₖ(σ) conjugated by J_s on just the first logical register. Normalization is immediate from the identity term since k is positive. This proves the decomposition even with external reference blocks by linearity.

For the distance upper bound prepare the same classical flags and noise, substituting a closest separable approximation on the odd registers and conjugating conditionally. The trace norm of the block-diagonal difference is unchanged. For the lower bound read the local flags, communicate s, reverse that conjugation and discard the local junk. This is a channel preserving separability across the designated blocks. Trace distance is contractive. On a singleton receiver with all other registers paired, the measurement is nondisturbing on Ω inputs and the output after correction is the input logical state including all external reference correlations. Reading every pair separately costs eight bits per pair. A central receiver needs only the eight-bit sum if helper aggregation is supplied. The [classical message lower bound](PHASE.md) proves sharpness of eight bits at that cut. Across independent helper pairs, exact noninteractive aggregation needs eight bits from each pair, since fixing the other labels leaves 256 possible sums requiring different corrections.

For qubits this kind of sector decomposition is related to correlated Bell mixtures and activable bound entanglement, e.g. [Smolin's four-party state](https://arxiv.org/abs/quant-ph/0001001). Also compare the [odd-copy convolution construction](https://arxiv.org/abs/2306.09292). The odd-party payload, fixed-partition trace-distance reduction and the fidelity under a specified phase restriction are the exact contracts here. The derivation gives no global priority claim.

## Derive the native controls first

Use the historical [eight signed grades and two chart tables](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f143930a54a68abc8b9d849fb4825bb4eb383bc0/new/joint-acquisition-frontier/core-concordance-v1/TRIPLE-COPY-ENTROPY-AND-NATIVE-COMPLEX-SECTOR.md). The algorithm takes every possible Bell label b in the actual eight-bit grade bank, the available signed comparisons as probes, and all possible logical outputs as permissible tests after correction. Distinct s have distinct future action by nondegeneracy of B and trace orthogonality of the signed words. The model charges comparisons, contact attempts and conditional signed pulses separately.

1. [Join.obl](data/Join.obl) is the unchanged [First Act specimen](https://github.com/WILLxORxBILLY/obelisk-everything/blob/84b335c834776c4ea9aaab076dcae8ec1982e53e/new/first-act/data/Join.obl). The native signed commutator produces minus and the three-register read produces truth mask 150. [Witness.obl](data/Witness.obl) takes the ten cases from Master V. Product overlap gives E. U is the second supplied table. The native read profiles reconstruct both polar matrices. Positive production in E grows 8→20→68→120 and in U grows 8→28→76→120. All generated coordinates are checked against the respective ordered square law. The script checks these two sources independently before using their intersection.
2. In the shared charged stock, greedily add independent comparisons silent to h=3. The native programs [BellE](data/BellE.obl) and [BellU](data/BellU.obl) then return a remaining collision on the exact force fibres, including loss of the grade-96 character. The first positive repair outside the silent set gives the following eight keys and dual correction words, in order.

| Index | Bell reader | E correction | U correction |
|---:|---:|---:|---:|
|0|3|175|175|
|1|5|73|185|
|2|10|134|118|
|3|48|146|157|
|4|64|103|104|
|5|81|243|243|
|6|128|104|103|
|7|1|3|3|

The first seven joint sign bits determine precisely the unordered pair {b,b+3}. Averaging their unresolved error gives (σ+J₃σJ₃ᵀ)/2 and annihilates every hot coefficient. In particular **not measuring the last sign destroys the distinction addressed by Core XI**. Key 1 is genuinely outside the restricted menu. Each of these paired observables is real symmetric even for an individually skew key. Its Bell parity requires a paired measurement, distinct from the individual symmetric-word readings in the historical noisy parity experiment. Once the eighth bit is supplied every label is determined. Native covers rejects every one-column deletion. Eight binary observations are necessary since the case bank contains 256 labels.

3. To assemble each reader and dual without a chart read, start from the eight diagonal pairs of roots. Close under synchronized F18 turns by each original actor. The queue reaches all 14,400 ordered charged pairs. [RouteE](data/RouteE.obl) and [RouteU](data/RouteU.obl) execute the **same** shortest stock expressions on the two comparison tables. The comparison of the complete profiles checks exact equality to the separately derived words. See [paths](replay.log). Repeated recipes may share installed actors. Reversible routing with arbitrary access does not follow from a shortest single-label path.
4. Now derive a two-label control and a dirty target for one-turn XOR. Require the first actor to be silent on both targets and the second to exchange them. Exhaust the common silent stock until both comparison tables answer positively. The first solution uses controls (3,5) and target (48,53). Every label is silent to h, hence even a change of the recorded bit needs no new hot actor inside this logic. These are operational port labels. The phase-sensitive Bell test supplying the eighth bit remains necessary. There is no zero-step XOR. [ReturnE](data/ReturnE.obl) and [ReturnU](data/ReturnU.obl) execute all 32 five-site control streams on both starting marker values, and reverse them. All 65,536 ordered two-pair label folds are independently checked on each native table. [Lean](Fold.lean) proves the general reversal by recursion. Duplicated hits and misses count as attempted turns.

For m helper pairs an eight-bit marker thus takes 8m forward and 8m reverse grade turns. A nonzero unknown dirty initial value can be restored, but cannot be assumed to represent the sum. For a blank marker perform the conditional output correction from the accumulated bits and unwind in reverse on the same retained comparison operands. For a known initial marker compensate the initial value. A sequential one-bit architecture can fold and unfold a bit at a time with repeated access instead. An exact delayed one-pass receiver needing the entire label simultaneously requires eight binary places. This memory cost excludes the stored helper operands, the receiver and its coherent environment.

## Signed return on coherent Bell labels

An unobserved classical Bell sector is insensitive to a global minus. A preserved coherent superposition over sectors is not. Specify the stronger code by choosing the environment basis of Bell labels and the isometry on each label with data J_s ψ. This is a purification convention for the channel. It does not follow from the mixed state alone. Demand that after correction the output be ψ with every relative environment amplitude unchanged. The actual controlled implementation of a sign on such an amplitude is a separately priced operation.

Let zᵢ be the eight accumulated bits and dᵢ their dual correction grades. Then s=Σ zᵢdᵢ. Apply J_{dᵢ} on each hit in chronological order π, using the canonical η section. These multiply on the left. Every dᵢ is charged, so each such conditional action can be achieved by two same-sign conditional quarter pulses under the signed coherent pulse contract. A fixed list reserves sixteen conditional pulse slots. Before phase repair the terminal amplitude has sign

    δ(z) = Σ zᵢ + Σ_{i before j} η(dᵢ,dⱼ) zᵢ zⱼ.

Indeed the accumulated action contributes the opposite ordered triangle, and multiplication by the incoming J_s contributes η(s,s). The two copies of the opposite triangle cancel. This derivation fixes which triangle must be used. A lift of a route that introduces a known extra sign requires a corresponding linear correction. Unknown route phases are not covered.

Search all 40,320 chronological orders for minimum worst polar rank across E,U. No order has maximum below four. Choose

    π = 2,7,0,3,4,6,1,5.

The resulting residuals both have polar rank four. Therefore two products of binary linear forms plus a linear remainder suffice per known chart and fewer are impossible in this quadratic grammar, since each product contributes rank at most two. The decomposition is obtained by choosing a hot pair for the current polar form, subtracting the product of its two coordinate rows and continuing in the perpendicular complement. The leftover is linear. For a single expression on both charts write [k] for the XOR of the input bits selected by little-endian mask k. Then

    E sign = [31] + [252][193] + [48][104]
    difference = [84] + [6][5] + [88][244]
    repaired sign bit = E sign + B(1,32) × difference.

B(1,32) is a native comparison, zero in E and one in U. The programs issue it in the two Route runs and pass its value into the Phase specimen. Five binary products suffice in this uniform expression. No optimality for the uniform chart-selecting circuit is asserted. The applied phase is (−1)^δ. With a compatible coherent sign port, compute, apply and reverse the calculation before uncomputing the marker. The stated sixteen-slot protocol uses a blank marker. A dirty unknown marker can be restored by the fold but does not by itself provide a known correction label.

[PhaseE](data/PhaseE.obl) and [PhaseU](data/PhaseU.obl) independently check all 256 corrections by literal word multiplication. Hyperbolic pairs are found by finite comparison and the central gauge is verified on every ordered pair. In each table **128 signs are wrong before correction and none afterward**. This restores the stronger label-phase convention given ideal controls. Bare F18 controls act on grade profiles. Their inverse is one turn on grades. An actual inverse on amplitudes has to be the adjoint of the forward implementation. A bare hit that leaks into an external memory can destroy the superposition even when this entire logical test passes.

## Noisy parity and cost of the experiment

The six-position flat seed in the recovered hyperbolic chart has signed expectation −1/3 at grade 96 in E and U. The script checks absolute expectation 1/3 for all 135 symmetric nonzero grades on that seed in either chart. Choose the negative of the grade-96 read, giving λ=+1/3. The [three](data/Parity3.obl), [five](data/Parity5.obl) and [seven](data/Parity7.obl) register programs use exactly the attained rows with parity-even multiplicity two and parity-odd multiplicity one. Evaluating the commutator-generated minus gives the actual joint sign table. Every deletion leaves exactly three copies of every projected row and a native coverage failure. Derive recovers the first address from total and differences, while the [even control](data/Parity2.obl) fails.

This checks the measurement law conditionally on its counted source and independent preparations. The distribution follows analytically from the tensor expansion because proper-support terms vanish on partial trace. It is exactly the noisy parity input to the [December proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Parity.md). That classical common-information optimization is distinct from the eight-bit Bell sum and from the phase-limited fidelity. No common hidden-variable simulation of incompatible reads is implied.

Breadth closure costs at most eight outgoing tests per reached pair. The permutation search is factorial in key count, independent of m. For fixed keys the grade logic uses linear work in m and constant working width with comparison operands available for return. The explicit parity truth-table checks instead cost exponential space in n. The analytic all-m bounds need no such enumeration. The tests implement the comparison, sign arithmetic and inverse logic. They do not instantiate preparation of a coherent Bell observable, a physical phase gate, an external time source or guaranteed issuance.

## Replay

From this directory in the pinned repository run with Python 3.12, NumPy, Lean 4.36.0 and the [historical Rust executable with the documented v8 stand-in](../../native/README.md).

```bash
bash replay.sh /absolute/path/to/obelisk-lang
```

[Native log](replay.log) · [Axiom report](lean.log) · [Phase controls](phase.log). Each of 505 native verdicts is checked twice in both directions. The fixed-partition and full-amplitude channel interpretations are written proofs. The Lean file checks recursive binary components, with no axiom beyond propext in the reports.
