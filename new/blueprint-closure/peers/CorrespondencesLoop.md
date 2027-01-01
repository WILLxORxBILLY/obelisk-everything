# 2 · Six local swaps supply a relative phase inside one block

## Contract and result

Assume the calibrated three-slot regular pointed interval of Correspondences 09, with a coherent wall in the central slant image. Pair splitting gauges are normalized, shared across translations within a test, and otherwise arbitrary circle phases. Require addressable reversible **individual pair transpositions**, applied on the whole interval, with their prescribed phases, identity on the unused pairs, up to a global phase per call. No route control, clock bypass, independent bulk sample or coherent choice of which gate to execute is needed. A terminal ability to compare the two words coherently is priced in [3](Readout.md).

Write $z=-1\in Q_8$. All four graph comparisons fit in one length-three block of total **z**, independently of which central reduction is being tested. The block product z is distinct from the compactification flux. At fixed total d use the prefix coordinates
$$|X,Y\rangle=|X,X^{-1}Y,Y^{-1}d\rangle.$$
In a left-adapted basis a left pair swap interchanges two X values at fixed Y. A right pair swap interchanges two Y values at fixed X with transition coefficient $F(X,Y')/F(X,Y)$ where $F(X,Y)=f(X,X^{-1}Y,Y^{-1}d)$. This follows from the matrix-unit conjugation law of 09 I. Each is a unitary transposition of just two basis words within this block. Absolute entrywise observations see the same permutation for every twist.

## A shorter closed cycle

In graph pq put $A=it^p$, $B=jt^q$, $C=AB$. Then $AB=C, BC=A, CA=B$, and $A^2=B^2=C^2=z$. In the normalized integral bar complex the following is a cycle:
$$L=[A|B|C]+[B|C|A]+[C|A|B].$$
Indeed the first boundary is $[B|C]-[C|C]+[A|A]-[A|B]$. Add the rotations and every pair cancels. Each triple has the same total z. Thus the three phases multiply independently of all normalized pair phases. Direct substitution in xxy, xaa, yaa gives respectively $1, q(p+q)+pq=q, (p+q)p+pq=p$ in bits. This gives the complete sign $(-1)^{b+uq+vp}$ on T. The same calculation with trivial class gives +1. This argument computes exactly the needed characters. It does not presume integral equality of this cycle with the older four-term cycle.

Apply the six swaps taking the first word successively along
$$
(A,A)\to(A,C)\to(C,C)\to(C,B)\to(B,B)\to(B,A)\to(A,A).
$$
The off-diagonal cells reached by right moves have triples ABC, CAB, BCA. The three diagonal cells have middle letter 1. By normalization the product is exactly the cycle value. The second word $(1,A)$ is untouched throughout and has the same total. Thus on this ordered pair the product acts by $\operatorname{diag}((-1)^r,1)$ up to a common phase. This statement is restricted to the two rails. The other five hexagon vertices need not be restored. The input promise matters.

The two starting words differ by a **single left resplitting**. For a single fixed terminal device use $(1,1)$ and $(z,1)$ instead. First move $(1,1)\to(A,1)\to(A,A)$, do the loop, then apply the two setup swaps in reverse. Neither setup touches $(z,1)$. Their unknown relative transport phases cancel on return. Hence ten unconditional swaps work with one fixed pair, six with a movable pair. The construction uses one total block of 256 basis states in one regular interval, with two occupied modes at the decision cut. No fourth tensor slot is used during a reading. Verifying that arbitrary interval data extend to length four remains a separate task.

## Sharpness for individual transpositions

Price one call per normalized individual left or right pair swap. Consider one word with a fixed spectator or two distinct words acted on by the same calls, each required to return to its own starting basis label. The observable is their relative phase. Demand a nonconstant answer independent of all normalized circle pair gauges. Six calls are necessary in this model, even allowing a different fixed total d.

**Proof.** For either word discard stationary steps. Consecutive moves on one line telescope, also across the cyclic seam. A closed path with nontrivial phase needs at least four moving steps. Below six the reduced path is a rectangle since axes alternate. Two nontrivial paths of at most five calls would have at least three calls moving both words. On the cyclic list two such calls are adjacent. A transposition moving both must swap the two current labels, hence the next shared call undoes it. Removing both leaves fewer than four. Thus only one nontrivial rectangle matters.

Here is the finite remainder with exact input and verification. For each of 16 totals form the 256 triples above. At each cell record the integral pair boundary and the three-bit vector of exponents of the basis representatives. For each of the $16\binom{16}{2}^2=230400$ rectangles take the alternating sum of the four boundaries. This is zero exactly when all normalized pair rephasings cancel, since each nondegenerate pair phase varies independently. The exponent is the XOR of the four bit vectors. [hexagon.py](hexagon.py) finds 228 zero-boundary rectangles, **all with zero response vector**. The finite test compares two sparse column differences for each row pair, keeping integer multiplicities. This proves the claimed minimum. It excludes no joint swap, externally calibrated gauge, ancillary measurement or longer-word strategy outside this menu.

The gauge qualifier is material. Reducing the same boundary test mod two admits 258 trivial rectangles and eight each detecting u, v or u+v. These shorter mixed-coordinate answers can fail after circle rephasing. None detects b. This mirrors the distinction between signed and integral certification in 09 VII.

## Scope of the improvement

Compared with the four-triple construction of 09, three closed readings now require 18 pair swaps with movable rails, or 30 with one fixed pair. The comparison and reset resources are additional. The small price assumes coherence and the reduction family. An arbitrary faulty phase table can agree on every visited triple. No certification of that promise follows from the six-step loop. For arbitrary normalized phases the 09 integral schedule still applies.
