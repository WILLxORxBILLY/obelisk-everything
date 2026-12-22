# Can an encounter force its third distinction?

[Rotate the three experiments](Index.html) · [Exact checks](check.py) · [Results](results.log) · [Previous growth model](../interaction-expansion/README.md)

**Interaction alone permits a cycle. A nontrivial action that respects comparisons and leaves nonpartners alone forces the third distinction on the dense growth path.** The sparse path needs a separate argument.

## What replaces sum closure

Keep the previous binary space V with nondegenerate alternating comparison B, where 1 means eligible to interact. S is the currently available subset of nonzero states. The old encounter produces two local labels. Here we investigate what each emitted label y can subsequently do as an actor on a target x. These are separate stages. For every available y assume a response map from S into V with three operational properties.

1. **Silence.** If B(x,y)=0 then the response to y leaves x unchanged. This includes y itself.
2. **Consistency.** Any two targets subjected separately to the same actor compare as they did before. Formally B(F_y(x),F_y(u))=B(x,u) for x,u in S.
3. **Activity.** At least one available target changes under y.

No formula, linearity, involution, output distinct from both participants, or closure under addition is required. We still assume deterministic actions, an ambient comparison space, and the ability to reuse possible outcomes across different trials. In each round retain S and admit all actual responses. Repeat on this enlarged repertoire. We never require that an actor and its target both receive a copy of the response. If both roles were updated simultaneously by the forced rule, their answers would coincide and violate the previous requirement for two compatible outputs.

## The Silent Witness Theorem

Fix an actor y. Let H be the span of the available targets silent under y. For any target x, consistency against each fixed witness w gives

$$B(F_y(x),w)=B(x,w).$$

Consequently the displacement belongs to the orthogonal complement of H. If H fills the hyperplane perpendicular to y, that complement is just the binary line through y. The only possibilities are x and x+y.

We only required activity somewhere. Write the response on eligible targets as $x+e_x y$, where the bit $e_x$ records change. Comparing the responses of any two eligible targets x,u changes their comparison by $e_x+e_u$. Consistency makes all these bits equal. Activity sets them all to one. Thus

$$F_y(x)=x+B(x,y)y.$$

Conversely this formula satisfies silence and consistency by expansion, and activity whenever y has a partner. The rule is reversible. Applying it twice restores x. On eligible inputs the changed state compares positively with both participants and differs from both.

For an individual target known to change, only preservation of its readings against the silent witnesses is needed. If H has rank r in dimension m, the fingerprint has exactly $2^{m-r}$ solutions in V, by nondegeneracy. For an eligible target zero is excluded automatically by the reading against y. So r=m−1 is the exact threshold for those readings alone to isolate one changed answer. Lower rank leaves room for other constraints to help.

[First encounter, four readings](first.svg) · [Last encounter, nine readings](last.svg)

## The One Exception Theorem

Let M be the size of V including zero. If fewer than 3M/8 nonzero states are missing, at most one available actor lacks the witness span above.

Indeed, if y is deficient, some v independent of y pairs to zero with every available silent witness. Thus the entire affine flat

$$B(y,w)=0,\qquad B(v,w)=1$$

is missing. It contains M/4 states. This flat identifies y uniquely. The linear functionals vanishing on it are exactly zero and the reading by y, since a functional constant there belongs to the span of the two defining readings and the second has value one. Distinct deficient actors therefore give different flats. They intersect in at most M/8 states since an intersection is empty or a proper affine subspace of each. Their union would consume at least 3M/8 holes.

Thus on **each eligible unordered pair**, one direction at least forces the third state. This conclusion does not need both directions to agree. The bound of one exceptional actor is attained by deleting the flat for y=1 and v=4 in the ten-bit coordinate convention. The checker finds exactly that exception among 767 actors.

## The Forced Expansion Theorem

Take the full even-dimensional input of the earlier [Minimum Expansion Theorem](../interaction-expansion/README.md#the-minimum-expansion-theorem), d at least six. Its hypotheses are essential dependence on both arguments, symmetry of local answer equality under comparison relabeling, and compatible outputs under role reversal. Choose minimum output dimension. The previous counting proof gives dimension 2d−2 and at least $2^d(2^d-1)/6$ emitted states. Thus for $M=2^{2d-2}$ at most $11M/32$ nonzero states are absent. This is strictly below 3M/8, and availability only increases.

By the One Exception Theorem actual responses include every eligible sum. Here is a short proof of the remaining two-round bound. For h missing nonzero states D, a state z still missing after a round needs at least M/4 missing positive neighbors. Its M/2 neighbors pair up as u and u+z. Either endpoint missing from each pair is necessary. Therefore

$$s(z)=\sum_{w\in D}(-1)^{B(z,w)}\le h-M/2.$$

Summing squared s over V gives Mh because cross terms cancel by nondegeneracy. At most $Mh/(M/2-h)^2\le352/25$ states survive missing, hence at most 14. A second round leaves none since M/4 is at least 256. The earlier minimum growth recurrence $d_{j+1}=2d_j-2$ follows under the stated reuse rules. Minimum capacity is used for the density guarantee. The witness proof itself only needs density.

The [input matching](input.json) attains two rounds. In this example every actor has sufficient witnesses. The checker filters all nonzero candidates by silent readings and removes the unchanged input before comparing the survivor to the sum. The counts are **672 → 1,022 → 1,023**. In particular 5 under actor 2 gives 7, and 3 under actor 2 gives the final missing 1. Integers denote bit strings, with adjacent bits paired. These are possible experiments, not one trajectory. [Full repertoire](growth.svg)

## The Six Tip Cycle Theorem

Take six tips forming a basis with every distinct pair comparing positively. For each actor fix that tip and cycle the other five in increasing index order with wraparound. This permutes a basis, preserves all comparisons, fixes the only silent available tip and changes every eligible target. Each actor has different behavior and every target can respond. Yet only the original six tips ever appear. No pair sum is a basis tip. This counterexample even extends to linear isometries of the ambient space. It does choose a preferred ordering.

## The Symmetric Tip Theorem

For n at least six mutually compatible tips in their **minimum** binary realization, add the requirement that permuting tip names commutes with the response, including relabeling the output. This is stronger than preserving equality of records. Now every eligible response is forced to be the third state, restoring the [New Mark Theorem](../interaction-expansion/README.md#the-new-mark-theorem) without inserting a sum rule.

The comparison matrix has zero diagonal and ones elsewhere. Its kernel is zero for even n and the line of the all-ones vector for odd n. The minimum realization is therefore the coordinate space modulo that kernel. Denote the total of all tips by t. For fixed target x and actor y, the output is invariant under permutations of the other tips. Its coefficients on those tips must be equal. Even in the odd quotient a transposition changes at most two coefficients and cannot change them all. Thus the output lies in the span of x,y,t.

The coefficient of x must be one, since otherwise symmetry gives the same output for every partner of y, contradicting their positive mutual comparisons. Comparison with y must stay one. For even n this excludes the t term since B(t,y)=1, and for odd n t already vanishes. Only x and x+y remain. Symmetry and activity exclude x. The forced law is itself equivariant. Its outputs together with the tips identify all edges of the complete graph on n+1 marks, by drawing each tip as an edge to one new mark and each pair response as the edge between the original marks. No further states are needed for the next graph encounter.

## Verification and limits

Run `python3 check.py` to rebuild the offline viewer and compare the output with [results.log](results.log). The checker uses bit masks for candidate filtering, verifies the exceptional example and exhausts six-tip stabilizers. Run `node browser.cjs` with Playwright and Chrome for desktop and mobile checks plus SVG and 16,000 × 12,160 PNG exports. Display coordinates split a ten-bit label into groups of four, three and three bits. Distances carry no physical meaning.

The universal arguments are written proofs. The finite calculations test examples. No claim of priority, physical expansion, or formal machine proof is made. The next unresolved issue is whether consistency across different targets follows from a more primitive account of interaction. The earlier two-output rule alone does not supply a family of such actions.
