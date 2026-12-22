# Can charge and otherness force interaction to respect interaction?

Write F(q,x) for q acting on x. The proposed identity is

    F(q,F(x,y)) = F(F(q,x),F(q,y)).                       (SD)

## A purely combinatorial obstruction

Even give otherness an operational reading. A target changes exactly when it is other than its controller. On the same seven names 1 through 7 take otherness to mean inequality. Compare

* reflection, returning 2q−x modulo seven, using 7 for residue zero
* returning x if q=x and otherwise the binary XOR of q and x.

Both actions are involutions for each controller. Each fixes just its own controller, so even their complete tables of who changes whom agree. Each controller is identifiable by its unique fixed point. Both inputs matter. Reflection satisfies SD because both sides reduce to 2q−2x+y. XOR on distinct inputs gives 7 on the left and 6 on the right for (1,2,4). In particular, different outputs can arise from identical change records. Neither rule is claimed to be selected by bare inequality or invariant under every permutation of seven names.

## The exact boundary after binary completion

Take active charges in a nondegenerate alternating binary space of dimension at least four, including infinite dimension. F returns an active charge. **Proposed operational definition** for this section only

    B(q,x)=1  iff  F(q,x) ≠ x.                             (M)

This identifies a positive comparison with actual change. It is stronger than having a static comparison table. We assume no symmetry of F, no linearity of F, no preservation, and no reversibility.

**Theorem.** Under M the following are equivalent.

1. SD holds.
2. Both of the following local tests hold.
   * No new witness. If a is silent to q and x, it is silent to F(q,x).
   * No absorption. If q and x differ, F(q,x) differs from q.
3. F(q,x) = x + B(x,q)q.

**1 implies 2.** For a common silent probe a, use SD on q,x,a. The left side is a and the right side is F(F(q,x),a). By M this is precisely the first test. As in the [span argument](README.md), the row of F(q,x) vanishes on the common kernel of the two input rows, so it is a combination of them. Nondegeneracy puts the output in their span. On a positive pair, activity excludes zero and M excludes x. Thus only q and q+x remain.

Suppose F(q,x)=q for distinct inputs. They are positive by M. Pick nonzero z perpendicular to their positive plane and put y=q+z. Such z exists because a nondegenerate plane splits off and the dimension exceeds two. Then y differs from q, is silent to q and positive to x. SD requires

    F(q,F(x,y)) = F(q,y) = y.

But F(x,y) is either x or x+y. The first gives final result q. The second is positive to q, so gives either q or q+x+y. Neither equals y since q differs from both x and y. Contradiction.

**2 implies 3.** Silent targets stay fixed by M. On a positive pair the span argument leaves q or q+x. No absorption excludes q.

**3 implies 1.** Each F(q,·) is linear and preserves B by cancellation of the two cross terms in characteristic two. Applying this linear map to y+B(y,x)x gives exactly the right side of SD. Applying the same controller twice restores every target.

**Small exception.** With only one binary plane every distinct active pair is positive. Returning the controller always satisfies M and SD while absorbing every distinct target. There is no independent z. The equivalence of 2 and 3 still holds.

## Which extra assumptions matter?

Under independence of names in the [preceding study](Persistence.md), no new witness follows automatically. Every mathematical shear along a common silent probe fixes the inputs, so it fixes the output. With M, **no absorption alone is then equivalent to SD** in dimension at least four. Even one observed positive pair whose output differs from its controller suffices by transitivity on positive pairs. This observation must come from outside the assumed exchange formula.

* Keep M, full symmetry and no new witness. Return q on positives and x otherwise. In the two paired binary planes (1,2),(4,8) using XOR codes, SD gives 1 versus 5 on (1,2,5). A static profile, even read as actual motion, cannot forbid overwrite.
* Keep M, reversibility and no absorption. Use exchange except at controller 1, replacing swaps (2,3),(6,7) by (2,6),(3,7). Probe 8 is silent to 1 and 2 yet sees their output 6. SD gives 8 versus 14 on (1,2,8). Reversibility cannot replace confinement.
* Drop M. The [previous nine-rule calculation](Persistence.md) includes a reversible anonymous rule adding q only on distinct silent inputs. It fails SD despite passing both local tests.

The [Lean file](Collision.lean) proves the abstract silent-probe and collision steps and the three-name exception. The span and dimension arguments are written proofs. The [Python check](collision.py) checks every triple for the five examples and the separating construction for all 120 positive ordered pairs in four bits. Reproduce with `bash verify-probe.sh` and `python3 collision.py`. See [Lean log](probe.log) and [finite results](collision.log).
