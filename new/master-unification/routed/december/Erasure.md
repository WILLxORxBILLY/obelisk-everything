# A coherent gate with a recoverable hit audit

The [December 20 release theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/obl-final-20261220/Report.md#L245-L278) glues equalities and colors conflicts to withstand known erasures. The [34-contact gate](../../branches/Feedback.md) adds a different constraint. An exposed tag must preserve the off-diagonal tests of the signed gate. Combining them gives an exact price for a retrospective audit.

## Contract and result

Supply the 32 little-endian leaf inputs (u,f,v,c,d). Write w=uv and g(x)=(u,f,v,c+w,d+w). Take the actual hit word H from [Gate.obl](../../branches/Gate.obl), equivalent on this placement to (u,w,ud,uc). A later **classical** audit asks for H given a deterministic public tag T(H) fixed before erasure, plus surviving coordinates of g(x) and the identity of the missing coordinates. This can be a final basis read on a separate run. No physical erasure correction on an unknown quantum input is assumed.

On arbitrary coherent inputs the earlier [gate-and-panel service](../../CLEANUP.md) must still work if the tag has escaped. All remaining work and phases are presumed clean. With orthogonal tags this requires and suffices that T(H(x))=T(H(gx)) for every x. Indeed tracing the tag preserves the matrix element between x and gx precisely at equality, and these pairs support the only off-diagonal generator. The condition composes under repeated applications and reversal on this placement. A full coherent identity service would force the public tag to be constant.

| Maximum known missing coordinates | Minimum safe alphabet | Minimum raw hit probes |
|---|---:|---:|
| 0 | 1 | 0 |
| 1 | 3 | 2 |
| 2 or more | impossible | impossible |

In the middle row the two actual hit positions **1 and 5** achieve the minimum by direct exposure. There are **48** optimal pairs among 34 positions. Every optimal three-symbol tag gives the same partition up to relabeling. On the equally counted bank the masses are 1/2, 1/4, 1/4, giving 3/2 bits, or two fixed bits. This prices only which already generated hits to retain. It neither clears unwanted hits nor assumes an actuator that records selectively.

## Derivation by force and closure

First run the historical clock and Study 7 specimens and challenge each with a false polarity. Clock loses one predecessor bit. Study 7 has six one-hot side columns. With one erased position all original positions can be recovered. With two, every specified pair can coincide for some loss. The same tag must distinguish all five possible answers. [loss.py](loss.py) recomputes the entire historical curve from the interpreter's generated answers.

Then run the 34-contact trace, read its computed hit columns and final basis, and identify the pairs the tag must merge. The tag is a function of H, so it glues equal-hit rows. Glue x to gx as well. On these classes, place a conflict wherever two raw rows have unequal H and outputs differing on at most k coordinates. Exactly those pairs can coincide after some allowed erasure. A loop rules out every tag. A proper coloring suffices since each received color and surviving output has a unique attained answer. This is the December criterion with the added coherence requirement. The ceiling against disclosing more than H holds automatically.

There are nine hit classes and seven glued classes. For no loss invert g. At one loss the zero-hit class is adjacent to all six active classes by flipping u. The active classes form a connected bipartite graph. Indeed at u=1 the remaining coordinates v,c′,d′ form a cube, with the two antipodal pairs on its v=1 face identified. Those identifications preserve parity. Thus the graph has one universal vertex plus two forced color classes, with exactly six proper three-colorings. A concrete triangle uses pairs (0,1), (1,9) and (8,9), with 0 and 8 glued. A safe coloring is

    (u, w + uc + ud) = (h₁,h₅).

At u=0 its second coordinate is zero. At u=1 this is the parity of v,c′,d′. From any four remaining logical coordinates and the two tag bits, fill the missing coordinate if needed and invert the gate. Columns 1 and 5 require no new product, and the binary lower bound excludes one raw probe. Two missing target coordinates make rows 5 and 29 indistinguishable in the surviving data, while H differs and the signed service forces their tags equal. This is a two-case obstruction and is minimal in erasure radius. A single wrong coordinate of unknown position is already fatal since radius-one errors on those two outputs can coincide.

The ternary optimum also composes for n independent placements with a separate allowance of one missing coordinate per placement. The triangle of glued classes gives a clique of size 3^n under independent erasures. For two distinct triangle tuples pick a conflicting representative pair at each differing coordinate and identical representatives elsewhere. The two full hit words differ and all output agreements can be realized with the allowed erasures, so different colors are necessary. The product of the native tags attains the bound. Fixed binary capacity is ceil(n log₂ 3). This assumes the individual gate tests and independent input tuples. Repeating on one placement produces the same invariant tag each time.

The program searches the hit positions, sends both successful recoveries and failed deletions through native covers and checks the updated tag by force. The [log](loss.log) retains collisions and receipt digests. [Lean](Loss.lean) verifies the loop principle and all three nontrivial bounds after removing the unused bit f. Its removal preserves the lower bounds by restriction to f=0. For the upper bound, a loss of f leaves the other coordinates intact. The all-size result below is a written argument.

## Multiple targets and a parity obstruction

Supply m ≥ 1 targets t toggled together by w, arbitrary u,v,t, and the audit panel (u,w,ut) with the same two demands. This is a generalization of the logical experiment. It assumes no particular multi-target F18 implementation. The minimum alphabet against one missing output coordinate is

    impossible for m=1,    3 for even m,    5 for odd m≥3.

Erasing all m targets is impossible for every m. The moving pair on the all-zero and all-one targets witnesses that obstruction.

**Proof.** As before there is a universal zero class. At u=1 start from the cube on (v,t′), where t′ are final target bits. Identify antipodes of t′ only on the v=1 face. A proper coloring on this quotient is equivalent to a cube coloring invariant on those antipodes. For m=1 this creates a loop. For even m ordinary parity coloring works and the active graph has edges.

For odd m≥3 restrict to v=1. If three colors worked, identify them with integers modulo three and assign each oriented cube edge the unique increment ±1 equal to its color difference modulo three. Around each square the sum is even, divisible by three and of absolute value at most four, hence zero. This lifts the coloring to integer heights on the cube. Indeed commuting two consecutive distinct flips preserves the path sum by a square, and deleting consecutive equal flips preserves it by reversal. Sorting and canceling reduces all paths with the same endpoints to the same word. Complementation preserves all increments by equal colors of antipodes. Thus the height difference under complementation is constant. Applying the involution twice forces that difference to vanish, impossible at odd distance. Four active colors suffice. Assign nonzero binary pairs 11,10,01 to the first three target coordinates and 01 to each remaining coordinate, assigning 11 to v. XOR weighted coordinates. Every edge changes the color, and the target weights sum to zero. Adjoin the separate zero class, proving sharpness. ∎

The active coloring is affine in the available audit coordinates once gated by u. Compute it from w and ut using t′=t+w·1 and uw=w. Forming the supplied logical panel directly on raw inputs costs exactly m+1 binary products with free affine operations. Its m+1 quadratic monomials are independent modulo affine functions, and each paid gate can add at most one independent wire modulo that span. Reading a retained projection of an already present panel incurs a different cost. No clock, heat law, occurrence guarantee or permission to erase an inaccessible record follows.
