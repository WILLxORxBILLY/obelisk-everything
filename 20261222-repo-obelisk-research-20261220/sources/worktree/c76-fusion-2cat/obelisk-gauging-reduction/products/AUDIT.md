# Audit of the input claim

**Claim.** For a normalized group law on the marked carrier V × F₂, V = F₂³, with the first projection a homomorphism and known unit (0,0), the ten listed kernel coordinates identify the law. No shorter worst-case binary record works. For the two given tables, one kernel square is enough.

**Verdict — proved as written** for the marked model with the stated mixed evidence. The initial Lean lower bound in the input is about coordinate strings. Its use for laws needs their realizability, which the report explicitly assigns to the enumeration. Scalar rephasing equivalence would change the claim.

## Dependencies and checks

Visible addition and cancellation imply the extension form. Associativity gives a normalized cocycle. The ten-coordinate reconstruction gives injectivity. The exact enumeration supplies 1,024 realized inputs. The binary counting argument then applies. The new proof of the count in Kernel.lean is separate from this review.

| Obligation | Result | Evidence |
|---|---|---|
| Law domain, unit, orientation and bit order | Passed | Source law_shape, rowD, rowQ and the two 16 × 16 tables. The low three bits are visible. |
| Ten coordinates separate | Passed | Replayed enumerate_products.py and independently generated all 64 triangular forms times 16 normalized changes of lift. Checked the 512 cocycle equations for each table and 1,024 distinct signatures. |
| Existence of every ten-bit string in the source Lean argument alone | Not addressed there | nine_signs_fail quantifies over strings. The supplied Python computation verifies realization. |
| Rival values and group curvature control | Passed | Replayed both curvature requests, the collision, the one-bit repair and the local recovery fixture. Compared every product with the formulas for the two rivals. |
| Derivation of an actual kernel-character meter from fusion-category operations | Conditional | The kernel character and ability to measure it on the output are supplied. |
| Replacing the kernel by scalar comparisons modulo arbitrary phases | Failed | Multiplying the lifts of 2, 3, 6 and 7 by i carries one scalar table to the other. |

The eight visible translations are permutations. Nonzero translations do not fix zero. They cannot be used as additive automorphisms of the same eight-element electric group. The marked argument only needs their composition law. The independent closure experiment in this study uses a different action.

## Provenance and limits

Self-review of the files under /Users/will/Developer/obelisk-frontier/lanes/c76fusion/step-02-table. The initial receipt check passed. During this run two external sources ceased to match that checkout's own receipts. The version comparison below records the observed mismatch. No cause is inferred.

| File | Initial receipt | Later observed SHA-256 |
|---|---|---|
| BoundaryProducts.lean | ea2e25b412f6894916e02d4093beeb3e60a433db508fa1cd152e16201175a582 | 39c68cc2d322643ea0f8c3ee90350a4a4051f10f685e43abbfe68c6267612153 |
| build_boundary_products.py | 9010bbd4b2138b62c75c13f1e418d7e7acbe517863cd82f8d6041ce8afb950e1 | 5675719c6f3f740b1532354161b122ca4784c4153e4ec4f6303e62f55fcad1af |

The 17 files listed in inputs.sha256 retain their original hashes. Run bash replay.sh here to verify those files and the new study. The frontier Lean source and generator are neither imports nor required to rerun the proof. The earlier Lean transcript is not a fresh certification of either changed file. A future check on a stable revision could recompile its own theorem file and compare the output. No edit to that study was made here.

A later directory listing included seven additional local-suite fixtures. All twelve request/result pairs present at snapshot time are pinned in fixtures.sha256. Replay uses the local inputs/ snapshot to avoid tracking subsequent changes in the other workspace.
