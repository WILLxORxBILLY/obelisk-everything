# A fusion test can save an otherwise impossible instruction

Take the six named occurrences, modulo complement on the even words. Give an odd within-triple permutation g as the target. Suppose a fixed return can implement **every** even permutation of the six followed by an arbitrary translation of the quotient. In a second model restrict the permutation to preserve each named triple. This restriction concerns only the linear part. Translation need not preserve a quadratic form.

For each possible input x let E(x) be the actions returning gx. A reading can select one word precisely when E has nonempty intersection on each occupied fibre. This is [Selection.lean 11–26](../../repair-lattice/foundation-map/Selection.lean#L11). For the present model write D for the span of differences within the fibre. A common word exists precisely when D perpendicular contains a nonzero pair t, restricted to same-triple pairs in the second model. With origin fixed use the span of the fibre itself.

To prove this, cancel g, leaving an odd permutation fixing every difference. Each nonzero difference has exactly one weight-two representative. A permutation fixing each such pair setwise can only permute sites with equal columns in the pair incidence table. An odd one exists exactly when two columns coincide within a permitted block. Their transposition fixes D. On the fibre that transposition changes x by a constant, removed by a translation before g. This is a test of **one instruction shared by all inputs**. It does not charge for sensing, resetting or rejected branches.

## Minimal forbidden subsets

| Authorized permutations | Origin fixed | Translation allowed |
|---|---|---|
| All even | 840 quadruples | 2,688 quintuples |
| Even preserving both triples | 18 pairs, 72 triples, 9 quadruples | 96 triples, 144 quadruples |

With translations every pair succeeds in both models. For split wiring the three points 0, 14, 25 already fail. The difference plane is its own perpendicular with nonzero vectors 14, 25, 36, all mixed. For general wiring failure requires an affine basis. Therefore neither affine problem reduces to recovering **one predetermined target on the original inputs** for every possible record. Every pair can be merged by a valid record so such a target would be constant, while the constant record fails. See [Represent.lean 72–84](../../repair-lattice/foundation-map/Represent.lean#L72).

Independent finite calculation used Python with the following exact enumeration. Every minimal obstruction is independent in the applicable linear or affine sense since dropping a dependent point preserves D. Thus no omitted set larger than five can be minimal.

```python
from itertools import combinations
from collections import Counter
w=lambda t:bin(t).count('1')
V=[i for i in range(32) if not w(i)%2]
def dot(i,j): return w(i&j)%2
def q(i): return (w(i)//2+dot(i,7))%2
for affine in (0,1):
 for split in (0,1):
  def bad(c):
   return not any((not split or q(j)) and
       all(dot(i,j)==(dot(c[0],j) if affine else 0) for i in c)
       for j in V[1:])
  small=[c for n in range(2,6) for c in combinations(V,n)
         if bad(c) and not any(bad(p) for p in combinations(c,n-1))]
  print(affine,split,Counter(map(len,small)))
```

For a fixed probe panel, make one synthetic pair per forbidden set, each pair alone in its record class. Give the two rows opposite targets, and return probe values 0 and [probe varies on this set]. Recovery for these rows is equivalent to splitting every obstruction. On the entire space with mixed linear tests, D perpendicular is the panel span. Thus any one mixed test works for general affine wiring. Split affine wiring needs two mixed tests sharing one site, with 18 optimal pairs. Requiring one particular same-triple sum leaves just three such pairs. A two-cell partition exists in the split case if a same-triple test is freely available.

## What changed in the source record

[REPAIR](codex://threads/01a28369-7fa2-7673-a307-bbffa6f6d34b), original lines 12–2109, reduced 48 menus to 27 column-cut classes and 24 abstract lattices. Lines 2120–5051 changed the issue to reusable acquisition, then removed reuse, shifting the joint horizon from seven to nine. Lines 5058–19360 strip guards, reject a proposed 17-write upper bound by a concrete machine and resume interrupted certification. [Connections](../../repair-lattice/foundation-map/Connections.md#L12) locates the intermediate claims. Continuation lines 628, 1425 and 2476 are essential. Under Core and one oriented triangle the sharp all-budget horizon 18 uses seven historical refutations. Two-symbol-only sharpness at 16 still requires six machine exclusions in the cited [offer study 44–55](../../repair-lattice/offer-bound/README.md#L44). Its stronger inference for fusion is [Bit.minimal](../../repair-lattice/offer-bound/Bit.lean#L145). Even matching the entire menu and joint budget curves and first double can leave permanent offer prices 2 and 3. At joint price four the decisive lost observation is a 3+1 split of keys across lamps through 17. Likewise a surviving-set size alone misses whether its perpendicular contains a same-triple pair.

[v8 SPEC 11–34, 53–57](../../../obelisk-v8/SPEC.md#L11) separates authority to alias, remember and add amplitudes, then requires permission and updates under reuse. The choice criterion alone verifies a static selection. At lines 67–73 the 33-pattern bank versus 99 receiver states illustrates the cost of a stronger use. [v7 worktree comparison 5–35](../../../obelisk-v7-wt/topological-twist/research/v7/topological-twist/Comparison.md#L5) computes an order difference by four writes. Basis-only policies cannot distinguish a coherent realization from its dephased rival. Matching a classical odd turn cannot by itself certify coherent phase recovery. [Portfolio 16–18](../../../portfolio-board/BOARD-VIEW.md#L16) records deferred instrument versus proof work and an unassigned owner. This is an administrative status only.

Scope covers the two REPAIR public message streams by programmatic screen with inspection of prompt and final excerpts, selected proofs and their reports, relevant SPEC sections, one worktree comparison and the rendered portfolio. No replay of Lean, solver tapes or Obelisk was performed here.
