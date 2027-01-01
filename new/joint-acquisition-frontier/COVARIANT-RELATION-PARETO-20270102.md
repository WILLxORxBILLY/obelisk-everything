# Sharp relational repair frontier for all original-eight covariant signed differences

The [actual-eight obstruction](ACTUAL-EIGHT-COVARIANCE-20270102.md) forces one-pair-per-direction covariance to cost 256 sectors. The suggested escape was to retain a genuine relation of multiple admissible pairs per direction rather than choose one. Here the complete exact tradeoff on the same historical rank-eight charge bank is determined.

## Contract and computation

Use actual historical comparison row masks J=(22,41,73,134,97,146,148,104) with odd basis charges. Retain a set of unordered pairs {v,v+a}, for every nonzero difference a∈V, and require the full relation to be invariant under simultaneous action of the original eight fixed transvection actors on (a,v). No arbitrary direction-dependent phase reference is added. A source orbit for one selected pair is a two-case translation orbit with stabilizer a^perp, corresponding to its two characters as in the [nonfree signed memory/difference cover law](STABILIZER-SIGN-DIFFERENCE-COVER-20270102.md). Every retained pair is counted once. We price P, the number of retained unordered pair alternatives across all 255 differences, and D, the size of their union of signed character sectors, which is the exact charged carrier for sharp translation tests on the full declared bank under that law.

A feasible relation is a union of orbits of the actual eight generated permutations of the 32,640 possible unordered pairs (255 differences times 128 pairs per difference). If covariance transformations are themselves required as sharp spectral reads, the full larger observable algebra must be priced separately; D below is the translation-supported carrier cost, not that larger service.

## Exact complete orbit enumeration

The integer replay generates all pair states represented as (a,min(v,v XOR a)), applies each actor to both arguments and re-canonicalizes. Every orbit is traversed until closed. The partition has exactly eight orbits:

| difference charge | endpoint charge type | includes zero | directions | pairs per direction | total P | sector support |
|---|---|---|---:|---:|---:|---|
| 1 | 0,1 | yes | 120 | 1 | 120 | {0}∪q1 (121) |
| 1 | 1,1 | no | 120 | 28 | 3,360 | q1 (120) |
| 1 | 0,1 | no | 120 | 63 | 7,560 | all nonzero (255) |
| 1 | 0,0 | no | 120 | 36 | 4,320 | nonzero q0 (135) |
| 0 | 0,0 | yes | 135 | 1 | 135 | {0}∪nonzero q0 (136) |
| 0 | 1,1 | no | 135 | 28 | 3,780 | q1 (120) |
| 0 | 0,0 | no | 135 | 35 | 4,725 | nonzero q0 (135) |
| 0 | 0,1 | no | 135 | 64 | 8,640 | all nonzero (255) |

This is an exhaustive finite orbit classification for the actual original eight actors; no unverified assertion that these permutations equal a named full orthogonal group is needed. Every pair is in precisely one orbit. The endpoint and difference classes are invariant since every actor preserves q and zero. All orbits cover their entire difference class, directly checked.

## Exact Pareto law

Every feasible relation must cover nonzero charge-zero and charge-one differences. As each orbit covers one class completely, keeping additional orbits cannot lower either P or D. Consequently a Pareto optimum is the union of one orbit from each of the two groups of four. Enumerating all sixteen such choices yields exactly three undominated (P,D) points:

| retained pairs P | source dimension if each pair is its own two-case orbit | sharp translation sector cost D | construction |
|---:|---:|---:|---|
| **255** | 510 | **256** | aligned pair {0,a} for every difference |
| **3,900** | 7,800 | **121** | aligned pairs on 120 charge-one differences, all q1-q1 pairs on the 135 other differences |
| **7,140** | 14,280 | **120** | all q1-q1 pairs for every nonzero difference |

No invariant relation with a pair for every difference can have fewer than 120 sectors. To attain exactly 120 it is necessary to retain every one of the 28 q1 pairs for every difference. It cannot be achieved by choosing even 27 per direction under stated covariance, and the 121-sector alternative is the unique intermediate nondominated price.

The source dimension column is conditional on installing one two-case source translation orbit per retained pair; a physical implementation might reuse a time-multiplexed or relationally generated source, with distinct occurrence/history costs. It does not certify that all these pairs are native physical actuators. Thus a claim to save space by selecting only one candidate or time-multiplexing them must show the actual transition semantics and what is remembered.

## Why it matters

The ideal difference-cover exponent Θ(2^(r/2)) is not automatically composable with actual actors. Even after relaxing a single sign selection to a covariant relation, the 120-sector floor cannot be beaten on this specified full native symmetry contract. Exact minimal multiplicity quantifies how readily "no externally supplied reference" converts a putative memory saving into a source/occurrence cost. Conversely the 121-sector option shows that only one charge class needs high multiplicity if one extra reference sector is available. This is an exact Pareto choice linking critical binary differences, charge, full covariance, source multiplicity and signed sharp memory on this matched actual grade geometry.

The remaining frontier is to derive genuinely source-bound direction-dependent reference transport or sequential generation/cleanup that changes the contract without secretly reintroducing the erased record, or to prove a matching limitation under those more physical constraints. The original rank-four six-sector positive control remains valid. The present result is for the historical rank-eight model and its original eight transvections; no universal asymptotic frontier, physical enactment or novelty claim.

[Exact replay](covariant-relation-verify.js) checks the full orbit partition and all sixteen choices. Related proofs: [affine reference obstruction](AFFINE-REFERENCE-RIGIDITY-20270102.md), [rank-four exception](COVARIANT-CRITICAL-SIGN-SELECTION-20270102.md), [actual source stabilizer memory](NONFREE-SIGNED-ORBIT-20270102.md).
