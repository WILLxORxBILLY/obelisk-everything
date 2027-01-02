# A game against any adaptive compiler

This strengthens [the seven-contact proof](Deadline.md). There is a short zero-sum test for a deterministic deadline. It dispenses with the requirement that supports be affine. It works even when the free protocol has arbitrary classical memory and takes different routes in different branches.

## 1. Forced obstruction

Pad any shorter successful protocol to n calls on independent sharp blanks, with its delivered output isolated. Apply it to the paired input that would make a four-mode cat. Keep transcript refinements as before. Fix a leaf with report string r. A bra orthogonal to the desired cat, together with any final ancillary refinement, gives the zero polynomial

$$\sum_h b_h M_{r_n,h_n}\dotsm M_{r_1,h_1}=0.$$

This holds even if the leaf is impossible, since then every amplitude vanishes. The scalars are arbitrary complex amplitudes from the remaining operations. No denominator or stabilizer phase argument is needed.

Call a subset of slots S **extractable** for r if every polynomial identity of that form has
$$\sum_{h:h|_S=u} b_h=0\qquad\text{for every assignment }u.$$

Then the following artificial replay of the same leaf must also have zero forbidden amplitude. At marked slots in S project individually onto the two fine occupations determined by u and r. At every unmarked slot sum coherently over the first bit, which is just ideal projection onto the reported XOR. Remove the memory matrices. This replay is a proof about sums of coefficients, with no assertion that these replacements can be installed in a physical device.

### Force a contradiction online

Start a simulated paired state and follow the real controller. Pick any nonzero free outcomes, refining discards. Paired states remain paired on each such branch. At a raw slot there are only two possibilities:

* **Forced.** Only one parity occurs. Append its report without a mark. The XOR projector has done nothing on that state.
* **Open.** Both parities occur. Choose either parity and mark this slot. Pick a nonzero fine occupation pair with that parity. Two ordinary pair projections preserve pairing.

The controller sees the report, never the mark or private fine choice. Along the simulation the state stays nonzero and paired. The fictitious history could be impossible on every real device, so the controller is completed arbitrarily out to n on any undefined records. Those records correspond to zero branch polynomials, also covered by the test. A simulated pure final paired ket with spectator modes cannot have the required pure cat as marginal. No endpoint in that cat can have a sharp partner inside the cat, or across a product cut. Some forbidden bra has nonzero amplitude. If S was extractable, the same amplitude is zero. This is the contradiction.

Write W(r,m) for a winning simulation, with a binary mask m for past marks. Terminal value is extractability. The exact recursion for this sufficient adversary is

~~~text
W(r,m) = W(r0,m0) AND W(r1,m0)
                  AND ( W(r0,m1) OR W(r1,m1) ).
~~~

The first two obligations cover forced reports that the adversary cannot choose. The last requires a viable choice on an open report. Induction proves that a true root excludes every deterministic protocol within the cap. A false root would defeat this particular adversary only.

## 2. What is supplied

A device-independent compiler must work for every pair of matrices in each sector, with no advice identifying them. As in [Five](../25/Five.md), universal unnormalized amplitude equalities on unitaries extend to formal generic matrix identities by analytic continuation. The simulated free tools must preserve pure paired refinements. In particular this does not grant arbitrary continuous Gaussian rotations, hidden inverses or a free non-Gaussian catalyst. The known two-sector relation in [Construction](Construction.md) would prevent the independent-matrix substitution used here.

## 3. Exact finite certificate

[mask.py](mask.py) computes a **sufficient** terminal test by imposing fewer polynomial coefficient constraints than the full generic identity. Specialize the first of the four matrices to diagonal form, read only starting column zero, and expand the two endpoint rows into commuting monomials. A word's multidegree is fixed by the number of fine ones and the number of fine ones in sector one, since r is fixed. Different multidegrees cannot cancel. Within each group perform sparse rational column elimination while retaining the corresponding relations on words. Coefficients are integers and fractions throughout. The exponent slots use four bits, sufficient at the tested lengths. Terms coinciding in both endpoint rows may be summed, again only weakening the test. All true relations lie in the resulting kernel. Check all fibre sums of each kernel basis vector, which suffices by linearity over the complex numbers. Sector exchange covers leading report 1.

The replay recomputes the entire [policy](policy.json), including all reachable masks and their chosen responses. The tree has three possible moves at each node under that strategy, meaning forced zero, forced one and open. [Transcript](mask.txt) records the exact depth and number of leaves. This is a computer-assisted lower bound with a short independent mathematical reduction. The kernel computations themselves are outside Lean.

## 4. Nine calls still cannot suffice

Use the same recursion with one extra terminal rule. For this rule choose the forbidden bras in a stabilizer basis on the output containing the desired cat. Complete all spectator projections in an occupation basis. A nonzero paired replay still has at least one nonzero forbidden component in this basis. For each such bra the history coefficients before any formal substitution are a stabilizer vector or zero. Indeed in an auxiliary calculation copy each queried first occupation to a clean record by an ordinary Clifford gate, project the XOR and forget the memory matrices. In a Jordan–Wigner frame all the free operations on a fixed branch are Clifford operations or Pauli projections. This device is a mathematical construction to compute the coefficients, absent in the actual protocol. Diagonal stabilizers cut out an affine subspace and the translation parts of the other stabilizers span its direction by rank-nullity. They relate all amplitudes by fourth roots of unity. Thus a nonzero vector can be normalized to Gaussian integers with support of size a power of two, as in [Five](../25/Five.md).

For each normalized report string form the same rational relation basis K as above. Each dependent word has a column in K equal to its own unit coordinate across the basis. The program verifies this pivot condition. Whenever every basis entry is integral, the coefficients of a normalized stabilizer vector in this basis would themselves be Gaussian integers, read at these free coordinates. Modulo 1+i every nonzero entry of the vector becomes one. Its support must therefore occur in the binary row span of K. If no nonzero binary combination has power-of-two weight, **all** forbidden history coefficients are zero for this report, for every allowed forbidden bra. Every mask then passes. This is stronger than fibre cancellation for arbitrary complex coefficients. When the dimension exceeds twelve or integrality is absent, the code simply omits this sufficient shortcut.

[nine.py](nine.py) recomputes the rational elimination, checks the free coordinates, tries this additional rule and verifies the true root at depth nine. Word indexing reads the last chronological slot at the least significant bit. Multiplying entries along paths in this order reverses the products, harmless since transposing all four matrices and the final product reverses every word. A column and row specialization can only enlarge the space of relations. The resulting theorem covers arbitrary interleaved paired protocols with a common finite deadline of nine, and even a controller with unlimited classical storage. There is no claim that a deadline of ten is attainable. The interactive tree shows the simpler eight-slot policy so its entire display is independent of the phase test.
