# Matched J8 recovery experiment

## 1. What is forced

Make four accepted hits on the compiled J8 path, starting and ending at mask 85. The unknown signal and the test paths both come from this same set. The only answer on one request is $J_I(X,Y)$ of [History](HISTORY.md), where the requester chooses the probe return $Y$. **The minimum number of answers to determine the unknown signal is eight fixed or seven adaptive in the worst case.** The following is a reproducible finite proof.

Order histories by the sequence of hit-edge indices in increasing lexicographic order, as in [the replay table](data/menu.json). The 109 possibilities give 109 possible questions, with a symmetric binary matrix since the same starting mask is used. The native interpreter supplies transitions through [Hits](data/Hits.obl). The verifier derives the full matrix from the actual path table and the quadratic formula. Eight of the columns are also evaluated directly by signed-word squares in [Returns](data/Returns.obl).

**Fixed upper bound.** The zero-based probe indices 10, 43, 27, 55, 35, 42, 96, 49 give 109 distinct answer tuples. The seven binary bits of the signal index are recoverable as certified by native `covers`. Each single deletion fails to recover its deleted column. The stronger lower bound needs the other columns too.

**Fixed lower bound.** For a proposed set of seven, any one question must split the 109 rows into cells of size at most $2^6=64$. This leaves exactly 30 eligible columns. In increasing candidate order, enumerate prefixes of possible seven-element sets. At depth $d$ discard a prefix if any answer cell contains more than $2^{7-d}$ rows or there are too few indices remaining to complete seven. Both tests preserve every possible solution. The numbers of surviving prefixes after capacity tests at depths 0 through 4 are 1, 24, 128, 22, 0, where at each selection enough later indices have been reserved. No seven exist. A shorter solution could be padded to seven. [Audit](audit.py) implements the entire recursion with exact integer bit sets.

**Adaptive lower and upper bounds.** Six binary replies allow only 64 leaves. The tree stored in [report.json](report.json) uses internal triples `[probe,zeroChild,oneChild]` and integer signal indices at leaves. The verifier follows the real answers from every signal and checks exact recovery. Nineteen terminate at depth six and ninety at depth seven. The total external path length 744 is optimal even among unrestricted binary questions. At a minimum there are no unary nodes. Combining two deepest sibling leaves into their parent and splitting a shallowest leaf strictly improves the sum if depths differ by at least two. So an optimum is balanced over two consecutive depths, yielding these counts. This is a sum over a finite bank, with no prior on actual runs.

## 2. What is supplied

The same unknown signal is available for each comparison. If reading destroys it, either extra preparations or a copy must be supplied. The fixed strategy can be prewired. The adaptive strategy requires feedback, a reliable selector and the current decision-tree node. The seven-versus-eight conclusion prices answers. It does not rank total physical work.

## 3. Costs and countermodel

| Charged item | Fixed | Adaptive worst case |
|---|---:|---:|
| Probe returns | 8 | 7 |
| Probe hit steps | 32 | 28 |
| Aligned profile XORs | 24 | 21 |
| Charge evaluations | 24 | 21 |
| Binary XORs of charges | 16 | 14 |
| Feedback-dependent probe choices | 0 | 6 |
| Stored probe index entries in the direct design | 8 | 108 internal nodes |
| Identification outputs | 109 possible labels | 109 possible labels |

In addition, obtaining the signal costs four hits once with a stored path, or four per probe with fresh identical preparations. Each probe needs root preparation and either its four edge addresses or a seven-bit index and a shared enumerator. The fixed direct answer-index table can use 256 seven-bit slots and a validity convention. A direct tree can store one seven-bit question and two eight-bit child pointers per internal node and one seven-bit label per leaf. Addresses, comparisons, input storage, timing and register costs are not included in the binary answer counts. The response computation uses the squared-word representation of a grade. Evaluating each fused mask separately takes at most eight letter inputs and seven compositions plus one square and a sign read, with a separate fixed zero identity. The native program shares named grades. The program source and receipts preserve the actual finite trace.

If cuts one and three are XORed before the charge evaluation, paths with interior masks (86,85,86) and (89,85,89) collapse. The same ordinary probe (86,85,77) gives identity-wired answers 0 and 1. [Lost](data/Lost.obl) verifies the pooled collision and then deliberately asserts the false coverage claim.

## 4. Next irreducible reduction

Instruments must establish whether a probe can be selected after the signal, whether the same signal can be reused, and how feedback is routed. A logical choice among permitted probes is separate from physical selection.
