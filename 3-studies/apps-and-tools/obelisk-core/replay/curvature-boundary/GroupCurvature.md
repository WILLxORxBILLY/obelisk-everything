# Group structure and the flat curvature reading

In the [original three-register construction](../../../gravity-complexity/hardness.md#L19), the flat reading is attainable exactly when the source triples contain an exact cover. Suppose there is one triple $(a,b,L(a,b))$ per cell of a Latin square of order $q$. An exact cover is then a transversal, a choice of $q$ cells using every row, column and symbol once.

## A polynomial rule with sparse deletions

Choose a row $a_0$ and column $b_0$. Label rows by $L(a,b_0)$ and columns by $L(a_0,b)$. The resulting operation on symbols has identity $L(a_0,b_0)$. If the original table is a group table after independent relabelings, write its entries in group coordinates as $\alpha(a)\beta(b)$. The relabeled operation is $u*v=u(\alpha(a_0)\beta(b_0))^{-1}v$. Right multiplication by $(\alpha(a_0)\beta(b_0))^{-1}$ identifies this operation with the group product. Conversely, if the normalized table is associative, its identity and Latin property give a group. This makes recognition a cubic-time test on the explicit table.

For that group, a transversal exists exactly when its Sylow 2-subgroup is trivial or noncyclic. To test cyclicity for order $s>1$, find an element $g$ with $g^s=1$ and $g^{s/2}\ne 1$, using repeated squaring. Such an element generates a subgroup of the full Sylow 2-order. Hall–Paige supplies the existence theorem. [Hall–Paige theorem and hypotheses](https://arxiv.org/abs/2003.01798)

If the parent group table has a transversal, deleting fewer than $q$ cells always leaves one. The transformations $(a,b,ab)\mapsto(xa,by,xaby)$ are transitive on cells and permute transversals. If there are $N$ transversals, each cell appears in exactly $N/q$ of them. A set of $d<q$ deleted cells meets at most $dN/q<N$ transversals. Deleting all $q$ cells in a row shows that this threshold is sharp over arbitrary deletion sets. If the parent has no transversal, all its subrelations also lack one.

The parent can be recovered without being supplied when $2d<q$, with $d$ the number of blanks. There is a complete row and column for normalization. For a missing normalized entry $ab$, consider the at least $q-d$ complete columns $t$. The known entries $bt$ are distinct in row $b$. At most $d$ of these give a missing $a(bt)$, so some complete column supplies both values. In any associative completion, the entry $ab$ is the unique row index whose value in column $t$ is $a(bt)$. Apply this rule to each missing entry using the original known cells. Check the completed table for the Latin and associative laws. This either gives the unique group parent or rules one out in this range.

The native [group_curvature operation](../../Sources/GroupCurvature.swift) implements these tests. A table outside its certified domain returns an applicability result without a curvature verdict.

## Exact obstructions to local summaries

For $q=4$, take $L(a,b)=a+b\bmod 4$ and $L(a,b)=a\mathbin{\mathrm{XOR}}b$. Uniform mass on the 16 cells in either table gives the same uniform marginal on every pair of registers. Each table has a fractional cover of weight $1/4$ on every cell. The cyclic table cannot have a transversal. Its row, column and symbol totals would all be $0+1+2+3\equiv 2\bmod 4$, but its symbol total must be the sum of the row and column totals. The XOR table has a transversal with columns $(0,2,3,1)$ and symbols $(0,3,1,2)$.

The same comparison works for every $q=2^d$, $d\ge2$, between the cyclic and binary-vector groups. On the cyclic side the sum of all elements is $q/2$ modulo $q$. On the vector side use a linear map $T$ for which both $T$ and $I+T$ are invertible. Use blocks of sizes two and three, with maps $(x,y)\mapsto(y,x+y)$ and $(x,y,z)\mapsto(y,z,x+y)$. Their kernels and fixed spaces are zero over the binary field, and every integer $d\ge2$ is a sum of twos and threes. The cells $(a,Ta,(I+T)a)$ form a transversal. Thus even all pairwise marginals and the candidate-table entropy together leave the curvature bit ambiguous across this family.

Adding signed-integer feasibility to fractional feasibility still leaves a gap. The [second Lean fixture](GroupMarginals.lean) lists 12 triples with three incidences per label. Weighting all triples by $1/3$ gives a feasible nonnegative fractional cover. The explicit weights $1,1,-1,0,0,1,0,1,0,0,1,0$ give the same margins over the integers, so the unrestricted linear equations are also consistent modulo every integer. Exhausting the $3^4$ choices of one triple in each first-register class gives zero binary covers. Lean checks the exact margins and absence of a binary cover.

## Native replay

From the workspace root:

```sh
./obelisk-core/obelisk run < obelisk-core/replay/curvature-boundary/group.request.json
./obelisk-core/obelisk run < obelisk-core/replay/curvature-boundary/lattice.request.json
```

The group replay applies the new rule, then independently encodes the original packet counters and solves their exact Boolean equations. The cyclic and XOR cases have zero and eight flat histories respectively. Each has one curved baseline. Their maximum-entropy laws on **distinct readings** have zero and one bit, and their normalized support Hessians are zero and $1/4$. The replay then checks one blank, three specified deletions and removal of a full row from the XOR table. The signed-integer fixture has zero flat histories and one baseline. Receipts are pinned in both requests.

Independent enumeration compared the rule with direct transversal search on all 63 reduced Latin squares through order five. Thirteen were recognized as group isotopes and their verdicts matched, including the order-one case. The other 50 were declined. Direct search also checked both order-four tables under all 697 deletion sets of size at most three, 1,394 runs in all. Another 100 runs recovered an order-eight dihedral group parent from three blanks. The finite certificates and those tests supplement the cubic-time argument.

The proof audit checks the local-summary implication against exact counterexamples, the group rule against Hall–Paige under verified group hypotheses, and the integer relaxation against a finite Lean certificate. The unrestricted step is still evaluating flat attainability on arbitrary triple lists. Neither the recognition rule nor the counterexamples establish a universal runtime bound for that step.
