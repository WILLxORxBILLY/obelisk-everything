# Quadratic acquisition of a reusable elementary geometry

Independent reduction, 31 December 2026. This is an exact mathematical acquisition theorem with a constructive decoder, conditional on the source-bound scalar cubic access of [Dynamics](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action) and the associative/certified Boolean-meet representation in [Reuse-rigidity.md](Reuse-rigidity.md). It does not derive these access rights or a physical activation law. It does not claim a new general-purpose learning architecture or literature priority.

## Main theorem

Let the unresolved part of a finite binary comparison space have dimension r and known nondegenerate coefficient metric g congruent to I. The actual unknown elementary basis is g-orthonormal. One scalar query returns

```
C(x,y,z) = sum_i g(f_i,x) g(f_i,y) g(f_i,z)
```

at freely chosen actual inputs on a stable installation, with no supplied factor labels. Here aggregate-coordinate inputs in the original probe can be translated through known invertible L. All sums are over F2. The goal is unordered frame reconstruction, not fitting an arbitrary cubic tensor. Assume no spurious candidate outside the reusable product class; if the class itself must be certified, charge that separate task.

**There is a randomized adaptive exact reconstruction algorithm requiring at most r(r-1) scalar queries in expectation, and polynomial computation**, with no possibility of a wrong answer. The worst-case query count is finite O(r^3). Any exact algorithm, even randomized with instance-dependent stopping, requires worst-case expected scalar count at least log2 M_r, where

```
M_r = (2^(r(r-1)/2) / r!) * product_(j=1)^floor((r-1)/2) (1 - 4^-j).
```

Thus the asymptotically optimal scalar acquisition scale is Theta(r^2), not the Theta(r^3) dimension of the ambient alternating cubic defect space. As r grows, the expected-query upper bound is within asymptotic factor two of the information lower bound. The guarantee is exact, for every lawful hidden frame in this unrestricted mathematical class, not an average-case assumption about which frame was installed. Small rank panels from Aperture.md can further improve constants.

### Decoder construction

For any currently recovered joint cell W of dimension s, the actual factors in W are still an unknown orthonormal basis. Find any reference g-orthonormal basis e_1,...,e_s of W by linear algebra; this is not hidden membership access. Orthogonal complements and every cell metric are nondegenerate. The characteristic vector c_W=sum e_i is independent of the reference choice: g(c_W,y)=g(y,y). It equals the sum of the actual factors in W.

Choose x uniformly among W minus {0,c_W}. This is equivalent in *any* unknown orthonormal coordinate basis to a uniformly random nontrivial binary mask. Recover the projection M_x:y↦x*y on W by scalar queries:
- Matrix entry i,j is C(x,e_i,e_j).
- The matrix is symmetric. Its diagonal entries equal g(x,e_i)=x_i by x*x=x and symmetry of C.
- M_x c_W=x, hence every offdiagonal row has even parity. Query only distinct pairs with i,j<s; the last row and column follow by row parity.

Thus one split costs exactly c(s)=binom(s-1,2) scalar queries in this algorithm. The images of M_x and I+M_x are known orthogonal subspaces spanned by the actual factors with selector 1 and 0. Both are nonempty because x is neither trivial vector. Recursively repeat in each resulting cell only when s≥4. At size ≤3 every binary orthogonal transformation is a permutation, so any reference orthonormal basis equals the unordered actual one. No additional comparisons are necessary there.

Finding a reference orthonormal basis is polynomial: repeatedly choose a norm-one vector from a spanning basis of the remaining subspace and project the other basis vectors to its orthogonal complement. If the remaining nondegenerate space is alternating, take a hyperbolic pair p,q and an already peeled norm-one vector a. Replace those three with mutually orthogonal norm-one vectors a+p,a+q,a+p+q. Project out p,q and repeat. Because the initial cell is nonalternating, an anchor exists before an alternating remainder. Membership, rank, images and all basis changes are finite binary elimination. At most r−1 successful splits occur; each uses O(r²) measurements and polynomial linear algebra. The procedure always stops, no probabilistic inference is used to decide a frame.

### Expected cost

For s≥4, a split of a versus s-a factors occurs with probability binom(s,a)/(2^s−2), independently of the unknown frame. Write E(s)=0 for s≤3. The exact recurrence for this decoder is

```
E(s) = binom(s-1,2) + sum_(a=1)^(s-1) binom(s,a)/(2^s-2) [E(a)+E(s-a)].
```

With potential Phi(s)=binom(s,2), the drop at a split is a(s-a). Conditional mean drop is s(s−1)/(4(1−2^(1−s))). Thus c(s)≤2 E[drop]. Sum conditional expectations over the finite recursion tree and telescope: E(r)≤2 Phi(r)=r(r−1). This counts scalar pre-contraction cubic reads, not full operator reads, native three-turn cost, scratch buffers, or the physical availability of a common still-bound recipient. A cell can be processed with a local reference carried in the adaptive decoder.

### Information lower bound and exact frame count

Every ordered orthonormal frame arises from an orthogonal change and each unordered frame has r! orderings. Binary orthogonal group O(2m+1,2) fixes the norm-one characteristic vector; its alternating orthogonal complement has dimension 2m and any symplectic automorphism extends by the identity on this vector. The symplectic order is obtained by choosing a first nonzero vector, a partner pairing to one, and recurring on the orthogonal complement: product_(j=1)^m (2^(2j)−1) 2^(2j−1). For even r, the group acts transitively on its 2^(r−1) norm-one vectors: each can be extended to an orthonormal basis using the elimination argument above, with its odd-dimensional orthogonal complement nonalternating. Its stabilizer is O(r−1,2). These recurrences give the displayed M_r. The product over j is bounded above by 1 and below by a positive constant, since sum_j 4^-j converges.

Each scalar query returns one bit; for fixed internal randomness the transcript of an exact stopping decoder is a binary prefix code separating the M_r equiprobable inputs. Its mean length is at least log2 M_r by Kraft/entropy. A zero-error randomized decoder is exact for almost every seed on all finitely many inputs, so averaging over seeds preserves this uniform mean lower bound and therefore the worst-frame expectation lower bound. Stirling gives log2 M_r = r(r−1)/2 − log2(r!) + O(1) = r²/2−O(r log r). This proves the order and factor-two comparison. It is not a lower bound against a stronger operator-valued read or retained hidden factor identity.

## Robust fixed panels (distinct stronger task)

One may also eliminate query adaptation altogether at the cost of a separate nonconstructive panel. Any difference between reusable frame cubics is an alternating three-form on the quotient by the common characteristic vector. A nonzero such 3-form has radical of codimension at least 3. Thus for independent uniform quotient vectors X,Y,Z, nonzero contraction in X has probability at least 7/8, then nonzero alternating 2-form contraction in Y at least 3/4, then a nonzero scalar evaluation in Z probability 1/2. Therefore a random scalar test distinguishes **every distinct pair of frames** with probability at least 21/64. Equality is attained by a single decomposable three-form in three quotient directions (e.g. the four-factor twin).

For q independent uniform triples, the probability that some pair of the M_r frames has identical response word is at most binom(M_r,2)(43/64)^q. In particular a fixed separating panel of O(r²) scalar reads exists. For any fixed frame, union bound uses M_r−1 instead of binom(M_r,2), giving a smaller randomized one-instance acquisition price. For any 0<eta<21/64, Hoeffding and the pair union bound show that the probability of any pair at Hamming distance less than (21/64−eta)q is at most binom(M_r,2) exp(−2 eta² q). Such a panel corrects arbitrary fewer than half that distance of bit errors by nearest word. At fixed eta the query count for existence, even with this adversarial error tolerance, remains O(r²). This robust fixed-panel result has no claimed polynomial-time decoder: exhaustive codeword search suffices mathematically. In contrast the adaptive noiseless decoder above is polynomial-time; robust efficient adaptive decoding remains an important open question.

## Why this matters

The raw defect space needs cubic-coordinate resources to learn completely. Reuse rigidity confines the realizable defects to a much smaller nonlinear frame orbit. The projection decoder exploits precisely that global compositional constraint; it never has to reconstruct the cubic array. This is an explicit conditional bridge from certified AND/reuse semantics to recoverable elementary geometry and quadratic resources.

For the CliffordNet research, use this as a distinct *binary* comparison benchmark: a model receiving only common ambient records still cannot distinguish twins. If genuine cubic access is provided, the exact decoder avoids cubic feature expansion. Compare task-specific learned projections versus certified adaptive acquisition and obtain stability in an actual overcomplete/noisy setting. Keep direct actual site association, source binding, continued operation, and basis certification separately accountable. No new adopted axiom follows from this theorem.
