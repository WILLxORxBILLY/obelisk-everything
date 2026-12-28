# How close can a nonsymmetric table come?

**Exactly 26,392 of the 27,000 ordered signed crossings can agree.** This counts equality of the actual signed endpoints of [the two F19 histories](THRESHOLD.md), with repetitions and silent cases included. A table with even one failure has at least 608. Equality occurs precisely by changing a single unordered active pair in an interchangeable table. The pair and the table are unique in fixed names.

This addresses a different minimum from [the eight affected outputs](THRESHOLD.md). There we minimized how many *gaps* could show any error. Here we minimize how many *tests* fail. Neither measure of error is part of the survival criterion. All these examples still preserve every distinguishable future.

## Attainment

Take the [oriented table](../makers/native/VOLUME.md). Toggle the active answer for 02 with 12 in both orders, keeping all other gap pairs intact. This changes eight signed products, since both inputs admit both signs. This is the smallest nonempty edit respecting opposite orders. It passes every test except 32 on sites 012 and 192 each on 0123, 0124 and 0125. The squares of turns over 01 and 02 now move 16 and 12 states, so no product symmetry exchanges them. The [native program and Lean bridge](native/DISTANCE.md) check the example, including the direct count of all signed triples.

## Reduction to 20 faces and 15 tetrahedra

Fix the oriented reference table. Use the [relative bit](Signs.lean) of an unordered active pair for each of the 60 independent coordinates. Each belongs to the triangle of its three endpoints. Within each triangle there is one coordinate per choice of the common vertex, equivalently per output edge. Write its three bits as a majority bit with at most one exception. Call a face **mixed** if it has an exception. Write $m$ for the number of mixed faces.

[Cross.changes](Cross.lean) removes the input signs, giving eight copies of every label test. [Signs.vanishes](Signs.lean) gives its linear form. Out of $15^3=3375$ label tests, 2,175 have zero form. The nonzero forms consist of the following multiset.

* Each face contributes six tests. Each of the three pairwise differences of its bits occurs twice. Thus a mixed face contributes four failures and a constant face none.
* Each four-set $t$ contributes 72 tests. Let $b_{ij}$ denote the bit of the face omitting $i$ at common vertex $j$. For each of the six unordered pairs $i,j$ with complementary vertices $u,v$, start with $b_{ij}+b_{ji}$. Add $b_{ui}+b_{vi}$ or $b_{uj}+b_{vj}$ with multiplicity two each. Add $b_{ui}+b_{vj}$ or $b_{uj}+b_{vi}$ with multiplicity four each. All sums here are modulo two.

[Signature.census](Signature.lean) compares the two lists as multisets of bit masks. A bit position $15\min(x,y)+\max(x,y)$ names the unordered input pair. XOR cancels repeated appearances. The [independent calculation](incidence.py) uses six-site edge subsets and dense indices for the same 60 coordinates. It checks each support separately. This compares the forms on **all** assignments, without sampling tables.

Let $r_t$ count mixed faces in $t$, $p_t$ be the parity of the four majority bits and $C_t$ count the 72 tests that fail. Each test uses one bit per face. We can remove the four majority bits and put back just their parity. The four rows now each have four options, either no exception or one of three columns. The resulting $2\cdot4^4=512$ cases give

$$C_t\ge 4r_t,\qquad C_t+6r_t\ge30\quad(r_t>0\text{ for the second bound}).$$

For $r_t=0$ the cost is $72p_t$. For $r_t=1$ it is $24+24p_t$. [LocalCount.bounds](LocalCount.lean) verifies these formulas. The [independent histogram](logs/incidence.txt) also evaluates all 4,096 unreduced assignments.

## Global bound

The label count is $F=4m+\sum_t C_t$. Each face belongs to three tetrahedra, giving $\sum_t r_t=3m$. If $m>0$, fix a mixed face $A$. Among the three tetrahedra containing $A$, the sum of the $r_t$ is at most $m+2$, since each other face occurs there at most once. Use the second bound on these three and the first everywhere else. [DoubleCount.bound](DoubleCount.lean) gives

$$F\ge4m+4(3m)+90-10(m+2)=76+6(m-1).$$

If $m=0$, any odd tetrahedron requires another odd one in each of the two five-sets containing it. In a five-set each face appears twice. The other two tetrahedra are distinct, giving at least $3\cdot72=216$ errors whenever there is any error. See [ParityCount.three](ParityCount.lean).

Thus $8F\ge608$ for any failing table. Equality requires exactly one mixed face. The three tetrahedra containing it have minimum cost 24 exactly at even parity. All other tetrahedra must also have even parity. Conversely these conditions suffice. [Distance.minimum and equality](Distance.lean) prove the bound and equality criterion for the decomposed counts.

## Classification and scope

With every majority parity even, the majority bits are exactly changes of edge names. Set the change on edges through vertex 0 to zero and on every other edge to the majority bit of the corresponding face through 0. The parity equation recovers each remaining face. Undo those changes and only the one exceptional entry on the mixed face remains. It specifies the switched unordered pair. Taking majorities recovers the original table uniquely. Conversely every such switch works. Hence there are $60\cdot1024=61{,}440$ named minimizers, 60 classes under independent sign renaming, and one type under permutations of the sites.

The count of signed failures assumes the full menu and the uniform enumeration of ordered triples. It makes no assertion about probabilities along a trajectory. Lean checks the symbolic census, local truth tables, combinatorial bounds, equality criterion and the actual signed witness. The interpretation of the masks as linear forms, assembly of the local counts into `Distance.Decomposed` and the final sign-renaming classification above are mathematical arguments linking these results. There is no single Lean theorem taking an arbitrary signed table directly to its 27,000-test bound.
