# Binary × sign

The original wording is “the axiom is the algebra. y = binary x sign”. The dualities emerge. The executable interpretation below follows the four moves, the signed words and the reverse calculation in the archived sources. It keeps the question, the signed operator and the Hermitian matrix distinct.

## One exchange

In a nonempty type take the law \(s(x)=y\iff x\ne y\). Each position has exactly one other. Choose a reference position and call it zero. The labels are a choice. On a position and a mark, X exchanges positions and Z exchanges marks exactly at position one. Starting at 00, the successive moves Z, X, Z, X give 00, 10, 11, 01. The position returns. The mark changes.

Read the mark reversal as a minus sign. In this reading X² = Z² = I and ZX = −XZ. The real product J = XZ squares to −I. With an independent complex coefficient i, the Hermitian Y = iXZ squares to I. Taking i to be J acting on the same position would destroy this distinction. Signs require a coefficient system where −1 differs from 1.

| Reading | Objects | What survives |
|---|---|---|
| Comparison with the same two probes | O, X, Z, Y | 00, 01, 10, 11. The third nonzero response is the disagreement of the first two. |
| Projective lines | is, is not, both, neither | [0:1], [1:0], [1:1], [−1:1]. X swaps the first pair. Z swaps the second. A scalar phase is invisible. |
| Signed operator | W(x,z,p) = iᵖ Xˣ Zᶻ | Both masks and the central phase modulo four. |

The two-bit response of J equals that of Y. It cannot supply the missing phase. A nonzero symmetric comparison with zero diagonal has a positive edge. Extending expressions by disagreement against the same probe is the explicit lift. The comparison of arbitrary expressions then uses the bilinear form over GF(2). It need not be inequality on all formal names.

## How to compose without losing the sign

For left word (x,z,p) and right word (a,b,q), the product is

    (x XOR a, z XOR b, (p + q + 2 popcount(z AND a)) mod 4)

The last term counts the crossings. Bilinearity modulo two gives
z·a + (z+b)·c = b·c + z·(a+c) modulo two. Multiplication by two gives the same phase modulo four with either grouping. No optimization may delete this term. The right factor acts first. For a basis string t, the output is t XOR x with phase p + 2 z·t modulo four. Agreement on zero and the individual basis bits determines this affine phase on every string.

Use [core_algebra](../examples/core_algebra.json) with IXZJY strings or explicit x,z,p objects. Bit zero is leftmost. When a comparison is present, deterministic symplectic elimination selects pairs (aᵢ,bᵢ). Each name v contributes a word with xᵢ = B(v,bᵢ), zᵢ = B(v,aᵢ). A representative starts at p = 0 by convention. Every original comparison is checked against the corresponding commutator. Ordered products retain the resulting phase. Use the returned words again in any grouping. A zero form has no paired cells.

## Finite problems

[core_compile](../examples/core_compile.json) takes the same inputs as analyze. Supply targets and at least one of records, charges with words, or quantum preparations. Each source uses the same case order. The target labels never enter the state partition. IDs for observations, targets and states are assigned separately by first occurrence. Use the original label at the first matching target ID to translate a prediction back. Decimal labels must be strings. A new ordering can change IDs.

The difference between ZᵃXᵇ and XᵇZᵃ reads a AND b from a sign. Thus selection is no XOR (test AND (yes XOR no)). The compiler groups identical subtrees, removes redundant tests and checks each supplied row by that signed selection. This is a reduced ordered decision representation. It makes no claim to the globally shortest formula. A collision names two rows with equal input and distinct answers. A repair reports the smallest number of additional columns from the supplied list, breaking ties by the least mask. A repair needs those additional readings at use time.

For memory, refine equal observations until every action and both slots of the binary table preserve equality. The stable classes are sufficient by induction on contexts. Any valid equivalence must refine them by induction on refinement rounds. This gives the smallest deterministic state count for those observations and contexts. It is not a measurement of hidden state from one present observation. The compiler checks every original transition and table pair against the quotient. It keeps the target decoder and any remaining collision separate.

[core_apply](../examples/core_apply.json) evaluates a supplied program on IDs. Constants are nodes 0 and 1. Node i+2 contains [input bit, yes node, no node]. Roots give output bits least significant first. A binary program packs left + (right shifted by right_shift). Supply actual left and right arrays. The evaluator enforces domain, bounded depth and backward references. It cannot authenticate an arbitrary pasted program. Use [problem_flow](../examples/compile_flow.json) to pass outputs directly. This example compacts addition modulo four into a two-state parity computation and runs its composition and decoder. The output IDs are [0,1,1,0].

Quantum preparation, binning, measurement, transport, stochastic transitions and allowed tests are explicit inputs or specified model conventions. Numerical results may depend on the platform. Exact recovery of a rounded bin is a statement about the bin. Neither these physical choices nor a unique encoding of a natural-language problem follow from the exchange law.

## Obelisk applied to its own product

[Run the calculation](../scripts/check_core.py) with the local interpreter. The 16 one-cell signed words are the states, their product is the composition table, and the target is the full word. All 4,096 triples were checked for associativity. The [receipts](core-results.tsv) cover all 256 pairs under each of four observations.

| Kept now | Current classes | Classes with both contexts | Recover full word from the closed state |
|---|---:|---:|---|
| Exchange mask | 2 | 2 | No |
| Both masks | 4 | 4 | No |
| Sign bit floor(p/2) | 2 | 16 | Yes |
| Full signed word | 16 | 16 | Yes |

There is a short independent check. Write h for the high bit of p. Observing h on W and iW gives both phase bits, since h(iW) XOR h(W) is the low bit. Observing h on ZW and WX and comparing each with h(W) gives x and z respectively. These tests require both composition slots and the complex scalar. A single sign reading by itself only gives two classes. Conversely no left or right multiplication can make the masks depend on the initial phase. Saving only the masks irreversibly discards it.

## Original sources and scope

Find these paths in the extensions collection via research_search and research_read. The [inventory](extension-access.tsv) has every packaged hash. Use lean_supplement with these IDs to recheck originals.

| IDs | Source | Role |
|---|---|---|
| 55, 58 | one-law/Other.lean and Words.lean | Four-move equivalence and word composition |
| 59 | minimum-recovery/basis/Basis.lean | Positive edge and assumptions behind comparison lifting |
| 56, 57, 54 | minimum-recovery/calculus and asymptotic | Signed formulas and eventual agreement |
| 60–71 | forcing/universal and forcing/axiom | Separate one-operation law, consequences and model computations |
| 72–77 | charge-recovery/forcing | Charge, lifting, context and recovery |
| 78–85 | disagreement-bridge/input and minimum-recovery | Calibration, Born assumptions, balance, entropy, inverse and binary sign |

Read one-law/README.md, minimum-recovery/recursive-otherness/README.md and minimum-recovery/reverse/BinarySign.md alongside the formal results. The rational [core_exchange](../examples/core_exchange.json) implements the sample, pull, push and biconditional in forcing/axiom/One.lean. For distinct anchor columns in P it uses P Z P⁻¹ up to scalar. Coincident anchors give identity. Anchor reversal changes only an overall scalar. The t and u witnesses are optional. See forcing/axiom/README.md for the model argument. This is one realization of a separate candidate law. No equivalence of the two axiom systems or derivation of all applications is asserted.

## Replay

Run from the installed folder.

```sh
./obelisk run --receipt < examples/core_algebra.json
./obelisk run --receipt < examples/compile_flow.json
.runtime/bin/python -IB scripts/check_core.py
.runtime/bin/python -IB scripts/self_duality.py
```

For a later replay, pass the previous digest with the run option --expect. The CLI and MCP compare canonical JSON from two executions. MCP supplies the digest in result metadata under obelisk/sha256. The digest covers the version, sealed source digest, tool, input and answer. Key order is normalized, arrays preserve order, and no tolerance is used. A repeated timeout or failed assertion remains a diagnostic. Inspect statuses before drawing conclusions. Save the exact request privately to replay it. Two agreeing runs do not prove mathematical correctness, universal determinism, or identical future language-model prose.
