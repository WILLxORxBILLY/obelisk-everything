# 39.5 · Force the distinction, then test execution

## What is forced

The eight-pair saturation in §39.1 would require an entire parity class of 128 joint addresses. Exactly seven fixed binary comparisons recover one full address given parity. A different comparison on the actual 16 basis labels requires four polar reads and two changes, although its answer is one bit. In a five-qubit perfect-recovery sender even that last bit cannot be read perfectly on the message.

## What is supplied

Apply the [original algorithm §4.1](inputs/Algorithm4.1.md) with the [32-word dictionary](inputs/Dictionary.md), [D and F chain](inputs/spec) and [ten-case source](inputs/source.json). [words.py](words.py) reconstructs four hyperbolic pairs by the F8 polar $B(x,y)=q(x)+q(y)+q(x+y)$ over the binary field, checks the 256 signed matrices and their multiplication signs. F18 optional turns enter the inherited real-chart theorem. The native runs study **sufficiency** and the mathematical sender studies **execution**. Supplying an incidence table, a joint target or the label itself does not supply measurement access.

## Minimum repair and proof

**Formulate and strip.** In the sign proof, label each simultaneous answer by an eight-bit word. The even toggles are transitive inside either parity and do not mix parities. A reflection of a single pair need not preserve the chosen connected component of frames, so granting all toggles without proof would double the bound. In the source problem use the first generators of the four hyperbolic pairs to label the sixteen coordinate lines from the zero coordinate. The script checks their actual signed images. Declare the nonlinear question $f(x)=x_0x_1+x_2x_3$ by other and change. It selects six lines.

**Test and certify.** [force.py](force.py) finds positive F8 probes by exhaustively comparing polar readings, then emits [Orbit.obl](Orbit.obl) and [Local.obl](Local.obl). One parity needs at least seven bits by cardinality. On even addresses the selected grades 41, 73, 134, 97, 146, 148, 104 recover seven independent coordinates. On odd addresses the same readout is affine with a known translation. Every single deletion fails covers. This finite orbit calculation checks the necessary joint count. The existence of simultaneous projections under saturation was a separate proof.

For $f$, the blank class forces neither answer uniquely. Both occur, with first opposite pair 0 and 3. The four selected grades are 39, 27, 3, 1. Removing them in turn leaves twins $(2,3),(1,3),(8,12),(4,12)$. The native runs test covers, force and derive, including composing the two changes by other and comparing to the actual target. All nineteen verdicts are reversed together per file and also one by one.

**Rival repairs.** For any Boolean demand $g$ the translation stabilizer $H_g$ is a subspace. A linear bank works exactly when its kernel lies in $H_g$. Thus the optimum fixed polar count is $4-\dim H_g$, since the selected probes and unrestricted binary linear combinations span the dual. Every nonzero mask is itself realizable by a positive probe on this maximal singular plane. In hyperbolic coordinates choose the paired component equal to the mask and a first component evaluating to one. Direct enumeration gives the following counts including constants.

| Fixed reads | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| Boolean questions | 2 | 30 | 280 | 2,760 | 62,464 |

The polar of $f$ is nonsingular so its stabilizer is zero. A product of two affine readings has polar rank at most two. Thus even with free affine postprocessing a single change cannot suffice, and two do. With arbitrary direct access to the demanded answer one bit would suffice for just this game. That is a different access assumption.

**Compose.** All 65,534 nonconstant binary questions fail as exact unaided message readouts in the five-qubit budget by §39.3. In particular, retaining only the final one-bit comparison as a separate flag would change the resource model. The common encoder must handle the entire other input. No new rule, read or branch is derived from a formula.

## Next irreducible reduction

The native tests compare specified mathematical addresses. The isometry, its partial traces and the topology remain supplied mathematical structure. A solution must produce a compatible joint Gram or a contradiction to one without assuming the candidate chose to preserve these extra readings.
