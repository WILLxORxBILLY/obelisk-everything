# A finite list for the remaining gap

[Coarsening](Pressure.md) · [Line theorem](Eleven.md) · [Generator](profiles.py) · [All retained bit sets](profiles.json)

## 1. What the list covers

On an active line take ten optimal coordinates inside the twelve by the theorem. Identify the singletons and coupled pairs of [optimal equality](../price25/derivative/EQUALITY.md). The two other readings form a vector h in the binary plane. Subtract affine forms of the base. All local contributions to h may be chosen separately. There are at most two coupled pairs.

* Singleton. Put the triple at base value zero and subtract the affine interpolant through the three unambiguous labels. The three remaining residual values sum to zero, so are all zero, or zero and a repeated nonzero vector, or the three different nonzero vectors. The five tags are 0, 1, 2, 3 and 4 respectively for trivial, the three lines, and full. Permuting the three labels identifies all realizations of a given type. Such permutations preserve every even reading and the odd answer up to free correction. The triple position can be normalized by an affine base change. Its answer is the two-bit product modulo affine.
* Coupled. Write Z=x+y on the two copies of Γ. After subtraction the residual reads Lx. Ranks zero and one use the same trivial and line tags. Rank two has tag 4 or 5 according as the two rows pair to one or zero under the dual symplectic form. Its matrix is the off-diagonal-ones matrix since that matrix is its own inverse over the binary field in dimension four. Symplectic basis completion is transitive on independent ordered pairs with a given pairing and on nonzero rows. The simultaneous change on x,y takes Γ to a translate, so an affine adjustment of h and the answer is allowed. There are 1, 45, 120 and 90 maps respectively by these classes, checked on the actual six labels.

Sort the tags within each kind of block and allow a common invertible basis change of h, permuting line names. Require the local residual images to span the plane, since all twelve slots are independent. [profiles.py](profiles.py) generates the complete list up to these identifications. These are descriptions **with a chosen optimal coarsening**. No assertion of uniqueness across coarsenings, sufficiency for a circuit or equivalence of entire mixed banks follows.

For a literal description, `h[t]` in the JSON is the bit set of available residuals at the ten-bit base word t, so bit j is one exactly if residual j occurs. Read the singleton two-bit and then paired four-bit words in the listed order, most significant block first. For the coupled representative use the map in function L. All fibres are formed by actual Cartesian choices. The count `attained` is the sum of their sizes. These describe the line, without claiming any extension to another line.

## 2. Fifteen exclusions

| Pairs | Descriptions | Excluded here | Pending |
|---:|---:|---:|---:|
| 0 | 35 | 10 | 25 |
| 1 | 58 | 3 | 55 |
| 2 | 32 | 2 | 30 |

**Quadratic.** With no full singleton, every singleton permits the zero section. With no coupled block this gives a full ten-dimensional quadratic cube. As in [Eleven `1](Eleven.md), live masks are unchanged by specialization and this contradicts [the dependent-prefix theorem](sub/README.md).

**Single-line.** One coupled block contributes nothing to h, and all singleton tags are trivial or lines. Pick one line contributor, setting the other singleton contributions to zero at every base word. This restricts the disclosed circuit to exactly the rank-eleven situation with one active singleton and an inactive coupled pair, impossible already on an isolated line by [Report 29](../force29/Eleven.md). Raw rank on this section is eleven by the invertible twelve-slot map.

**One-pair-line.** With two coupled blocks, just one varying along a line, and no full singleton, set the singleton variation to zero throughout. This gives the rank-eleven two-coupling contradiction in [Eleven `4](Eleven.md).

**Odd phase.** The following useful general constraint removes the two inactive pairs with the full singleton. Suppose a fixed m-product circuit with raw inputs affine in (x,t) computes f(x)+g(t) on the product of a full x cube and a parameter set, with arbitrary affine correction. If any normalized Walsh coefficient of the sign of f multiplied by 2^m is odd, then g is affine on the parameter set. Indeed at this fixed frequency the [path equations](../force29/Spectral.md) for full paths do not depend on t and must have exactly one solution by parity. Its sign exponent is affine in t. Modulo four each unit skip contributes two regardless of sign, with the same path count for every t. Further skips disappear. Hence the sign of the odd residue, distinguishing 1 and 3 modulo four, is affine in t. That residue toggles precisely with g(t).

Apply this with x the eight bits of two coupled words, each F having all coefficients odd at scale eight. At scale 64 their product has all coefficients odd. The singleton parameter t ranges over six actual labels with odd sign, which cannot be affine. This argument allows unrestricted reuse.

## 3. Remaining obligation

The 110 entries marked unresolved are a **cover** of necessary cases after these tests. The [additional full-site restrictions](planes/README.md) concern the **fourteen** readings after appending the crossing gate. They cannot be imposed by silently treating the two missing rows as zero. A possible saving must choose an invertible raw realization on an allowed support, a six-gate triangular program with an independent mask pair and the active output, and satisfy the simultaneous [43-direction condition](../dual27/FULL.md). The shapes do not exhaust those circuits. The scalar parity test alone does not verify that shared condition.
