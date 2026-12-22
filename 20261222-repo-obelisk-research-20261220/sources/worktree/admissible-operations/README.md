# Which operations does a charge determine?

The [propagation proof](../Otherness-Propagation/README.md) confines a response to the span of its inputs. The [population study](../charge-persistence/README.md) takes the turn as given. Here we derive the complete turn on active targets under two comparison tests. We also identify exactly what survives as an independent choice.

## Starting point

Use the completed binary model. Reports add by XOR, identical profiles have been identified, and comparison is a nondegenerate alternating bilinear form B over the two-element field on a nonzero space V. In particular B is symmetric. Bare inequality does not supply this completion.

Hold one active controller q fixed. Ask for a deterministic output F_q(x) in V for every active target x (active means nonzero). This choice of inputs and output is itself a specification. The two tests are

1. **No new witness.** If a probe a gives zero on both q and x, it gives zero on F_q(x).
2. **Positive comparisons survive.** If B(x,y) = 1, then B(F_q(x),F_q(y)) = 1.

The second compares two possible targets under the same control. It is a substantive requirement on change. Neither test demands motion.

**Classification.** For each q there is exactly one bit e(q) such that

    F_q(x) = x + e(q) B(x,q) q.

Every assignment of those bits works. Thus every enabled charge acts on every positive target, and every silent target stays fixed. Linearity after fixing zero, full comparison preservation and reversibility follow. No dimension bound is needed.

## Proof

Write u = F_q(x). The functional B(u,·) vanishes on the kernel of a ↦ (B(x,a),B(q,a)) by test 1. It therefore factors through the image of this map. Extending that linear functional to the two-bit space expresses B(u,·) as a combination of the two rows. Nondegeneracy puts u in the span of x and q.

Every active target has a positive partner, so test 2 excludes zero outputs. Consequently F_q(q) = q. Comparing a positive target with q now leaves only x or x+q.

Take x distinct from q and silent to it. The two rows are independent, so there exist z and y giving respectively (1,0) and (1,1) on (x,q). The output on z lies in the span of z and q, hence is silent to q. Test 2 on x,z excludes output q on x. The output on y is y or y+q, both silent to x+q. Test 2 on x,y excludes output x+q on x. Only x remains.

For positive targets write the output as x+d(x)q. When x and y are also positive to each other, the output comparison is 1+d(x)+d(y), forcing equal bits. If they are silent to each other, x+q is positive to both and to q. The bits thus agree across all positive targets.

Conversely, the displayed formula passes test 1. In comparing two outputs the two cross terms cancel and B(q,q) vanishes. The comparison with q stays constant, so applying the map twice restores x. A positive partner of q distinguishes the two choices. This proves the classification. If neutral targets are included, fixing zero gives the linear extension. Test 2 alone says nothing about a neutral input.

## When the menu also follows

Suppose the whole rule is independent of names, meaning F_{gq}(gx) = gF_q(x) for every comparison automorphism g. For any a the mathematical relabeling T_a(z) = z+B(z,a)a preserves comparison by the same cancellation. Its use as a change of names assumes no executable gate. When a is silent to both inputs, T_a fixes both, hence fixes the output. This proves test 1 from independence of names.

These relabelings act transitively on active charges. For B(q,r) = 1 use T_{q+r} to send q to r. Distinct silent charges have a common positive partner by independence of their rows, giving a two-step route. Thus e is constant. Both choices respect all automorphisms since comparison automorphisms preserve addition by uniqueness of rows. **One observed change anywhere now forces every turn.** The idle rule shows exactly why that observation matters.

In finite dimension, if arbitrary finite sequences are permitted, all turns together generate every comparison automorphism. To see this, align the image of the first member of a positive pair with its desired value q by transitivity. To align the second from x to y while fixing q, use T_{x+y} if x,y are positive to one another. Otherwise, if distinct, first apply T_q, then T_{x+q+y}. The corrected map fixes the pair and preserves its orthogonal complement. Repeat on that complement, whose turns fix the pair. The dimension falls by two until zero.

## What cannot be recovered

* Even reversible, name-independent motion need not pass test 2. In dimension at least four, swap x with x+q for every silent x outside the line of q and leave all other targets alone. The pair x,y from the silent case above loses its positive comparison. This rule is an involution and passes test 1.
* Without test 1 a fixed extra axis r can act by T_r regardless of q. Take x=q positive to r. The output lies outside the supplied line.
* For an unlabelled set of permitted moves, even symmetry, motion, transitivity, composition and inverses together leave ambiguity. On the binary plane the three active charges are pairwise positive. Permit the identity and the two three-cycles, or permit all six permutations. Both menus respect every renaming as sets. Only the second contains a turn fixing one active charge and swapping the others. A set of moves and a deterministic response indexed by one charge are different specifications.
* A generated permutation has no intrinsic implementation price here. The [Pauli comparison](../theorem-audit-2026-12-12/Composition.md) uses additional physical controls. Exact charge-label permutations alone do not specify phases, hardware, timing or cost.

## Independent finite enumeration

Run `python3 check.py` in this directory. [The checker](check.py) allows even zero as an output, filters candidates by probe sets, and branches on remaining outputs subject to positive comparisons. It compares the solutions with the formula only after enumeration. It then counts invariant menus and closes the turns under composition. [Recorded output](verify.log)

| Bits | Active controls | Menus passing both tests | Invariant menus | Permutations from all turns |
|---|---:|---:|---:|---:|
| 2 | 3 | 8 | 2 | 6 |
| 4 | 15 | 32,768 | 2 | 720 |

This is a written proof with small-case computational checks. No priority claim is made.

[Follow-up proof and one-bit test for preservation](Persistence.md)

[Independence and exact local conditions for the composition law](Collision.md)

[Absorption, simultaneous updates and exact trace cost](Absorption.md)

[When an unordered pair must produce a shared result](Shared.md)

[How two controls enact the shared distinction and how to test the converse](Action.md)

[Two uses and one internal comparison](Readout.md)

[Resolution of the 15-charge ambiguity and two repairs](Calibration.md)

[Can an unnamed relationship supply a new witness?](Witness.md)

[Reconstructing hidden context and the exact size of a reusable extension](Extension.md)

[Preparing the hidden readings from a blank register](Preparation.md)

[What can force coupling between sectors?](Coupling.md)

[How a boundary emerges from one anonymous graph](Boundary.md)

[December 17 cross-session direction and local boundary recognition](SessionDirection.md)
