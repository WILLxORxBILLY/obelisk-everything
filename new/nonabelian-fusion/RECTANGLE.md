# The two-diagonal theorem at total τ

> **Subsequent result.** [Theorem N](NINE.md) with [O](THICKENING.md) settles the nine-constituent vacuum case under actual common inclusion. The earlier arguments below stop at their stated boundaries.

**Theorem J.** Two arbitrary partitions, arbitrary finite Fibonacci cell objects, fixed output τ, all local morphisms and any relative braid lifts sorting whole cells. Assume nonzero represented space. For each cell e record which of $1,τ$ it contains. An absent cell has support $\{1\}$. Call a pattern active at precisely the cells assigned τ. Retain the patterns supported by the cells with at least one active cell.

Then **the complete index is 2 if both diagonals of some rectangle occur as entire active patterns, and 1 otherwise**. More precisely the common algebra is the cell algebra with exactly the following simple blocks joined, independently, by full matrix corners.

```text
      c  d                 c  d
  i   τ  1             i   1  τ
  j   1  τ      ↔      j   τ  1        every other entry 1
```

This is an exact classification for arbitrary incidence graphs. In particular, any forced τ anywhere rules out excess, as does a graph without a four-cycle. For a braid on constituents, the dimension cannot exceed the same formula. Under actual cell inclusion and no allowed rectangle the meet is exactly the cell algebra. Theorem K below recovers saturation under inclusion alone.

For the original $2×L$ grid with every lower cell τ, **one** passive τ at global vacuum already suffices for descent, for every $L≥2$. This is minimal there since without it the vacuum index exceeds one. It is strictly weaker than [faithfulness](FREE.md). For general Fibonacci grids two passive τ's are necessary and sufficient as a uniform guarantee among counts of passive τ's. Zero fails on the original grid. One fails on four cells each $1⊕τ$, where all 15 nonempty patterns have multiplicity one, two merge and the intersection has dimension 17. Two suffice by Theorem I. Only the active strands may be operated on.

## Proof

Use the symmetric characteristic-five fiber of [Theorem I](FREE.md). Appending an external τ, denoted *, realizes the active τ output at total vacuum. The external strand is passive. In characteristic zero and in residue, if a cell pattern a has n active entries, its sector is
$$ U_a ⊗ W_a,\qquad W_a=\operatorname{Hom}(1,τ^{⊗ n}⊗τ_*), $$
where $U_a$ is the product of its local multiplicity spaces. The cell algebra acts fully on $U_a$ and identically on $W_a$. The row and column algebras both contain it for whole cells. Therefore, fixing a matrix coordinate between two U spaces, it suffices to bound the allowed maps $W_a→W_b$. In residue every braid sorts by the ordinary symmetric action. All coarsenings below take place only there.

### Tools in the residue field

Write $P_{ij}$ for the vacuum projector on two τ's. The transposition acts as $2P_{ij}-I$. For any set S of m active τ's its total-τ projector is
$$ T_S=(m+\tfrac32\binom m2)I-\sum_{i<j\in S}P_{ij}. \tag{1} $$
This is the first-order identity of [v6 §Prime reduction](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/research/categorical-overlap/fibonacci.md). Indeed at $ε=ζ-1$ the full twist is $I+ε(-2mI+2T_S)$ modulo $ε^2$ by balancing. Each pure pair factor contributes $ε(-2I-2P_{ij})$. Cancel ε before reducing. At total vacuum, $T_S=T_{S^c}$ by rigidity.

On any fixed terminal fusion space the transpositions generate the full matrix algebra. Formula (1) supplies all prefix charges and thus every individual path projection. Between paths differing at one internal label with both neighbors τ, the adjacent vacuum projection has nonzero off-diagonal entries by the F block. Every path connects to the one with every optional intermediate label τ by removing internal vacuum labels one at a time. Matrix units follow. Star transpositions $(i,*)$ alone generate all transpositions.

### Step 1. Two rows, arbitrarily many columns

Fix a pattern. Each column contains zero, one or two active entries. Write D for the double columns, S for the single columns, H for the upper active entries and B for the lower ones. The possible terminal column tuples q have 1 at empty positions, τ on S and either on D, excluding the all-unit tuple. The column commutant supplies every matrix on the residual fusion space $W_q$ for each q, acting identically in every pattern where q occurs. This follows by collecting the internal column multiplicities together, leaving the terminal fusion as a tensor factor. Within a pattern the fusion at each column is multiplicity free. Thus a common operator on this pattern is scalar per q. The row commutant supplies $T_H,T_B$. By (1),
$$T_B-T_H=T_{H\cup\{*\}}-T_H=(1+\tfrac32 |H|)I-\sum_{i\in H}P_{i*}. \tag{2}$$
Change one double column from 1 to τ when another column carries τ. Exactly its own upper term can connect these q's. On its two τ strands and * at combined charge τ the entry is nonzero by the F matrix (permute the two strands if needed, giving only signs). The remaining columns admit total τ, so this block survives at vacuum. Both directions work. Adding τ's reaches the maximal tuple from every vertex. Consequently the joint commutants act irreducibly on $W_a$, indeed they generate all matrix units there.

A nonzero intertwiner between patterns must now be invertible and preserve the full set of q's. This set determines the nonempty columns and which are doubles whenever at least two columns are nonempty. With just one nonempty column the upper and lower charges distinguish the three possible patterns directly. In the other cases identify the simple active leaves of each single column in the same position regardless of row. Use the same upper/lower order on every double. In these coordinates the intertwiner is scalar per q. The connecting entries of (2) agree for the two patterns because they come from the same double. Hence these scalars coincide throughout.

Subtract the two equations (2). If $δ_i$ is the difference of upper membership at a single position and zero at every double leaf, then $\sum_iδ_i P_{i*}$ is scalar. When $n≥3$, conjugating by any active transposition gives
$$(δ_i-δ_j)(P_{i*}-P_{j*})=0.$$
The projectors differ by the three-leaf F block at total τ with $n-2≥1$ remaining τ's. All differences must be constant. A nonzero constant would require only singles and a swap of a completely upper pattern with a completely lower one, separated by $T_H$. When $n=2$ only two singles can give ambiguity. Their row totals distinguish every assignment except the two opposite diagonals. This proves the two-row upper bound, including arbitrary cell multiplicities.

### Step 2. Arbitrarily many rows

Let M be one matrix coordinate of a common map between patterns a,b. For **each** row i enlarge the row algebra by combining all other rows. The column algebra remains fixed. In this coarsening a cell in the second row is the product of all other objects in that column. Resolve its charge and internal multiplicity, including the original cell labels. By Step 1 the enlarged intersection acts by cell maps tensored with identity on remaining fusion, except for the two-diagonal corners.

* If row i is identical in a and b, the exceptional corners cannot operate between these patterns. At every active cell x of that row M intertwines the transposition $(x,*)$. Indeed ordinary coarse cell maps act on the cell multiplicities only. The simple x and external * are untouched. Original pattern projections and the extraction of U coordinates also respect this operation. In particular on **equal patterns** M is scalar by the star generation argument.
* If row i differs, only the exceptional corner is possible. The row must have just one active entry in each pattern and these must move to different columns. In the source, among the products in all the other rows, exactly the destination column must carry τ and the rest must carry vacuum. The transposed argument for each differing column also applies.

Thus the changed positions form disjoint alternating cycles. Each changed row and column has precisely one old and one new entry, with no other active entries. There cannot be three or more changed rows. After isolating any one such row, the others already give two or more distinct forced τ columns. Hence there is exactly one rectangle.

It remains to exclude a rectangle with unchanged active entries elsewhere. These would lie entirely outside the changed rows and columns. Denote their set by E. From the changed-row condition every unchanged column product must have vacuum charge in the source on which M is supported. In particular $M=M P_{E,1}$ for the total-vacuum projection of E. Yet M intertwines all $(x,*)$ for $x∈E$. These permutations act only on $E∪\{*\}$, and M vanishes unless this union has total τ. On that block they generate the full matrix algebra on its internal fusion by the prefix argument. If E is nonempty it admits total τ, and that can fuse with * to τ. Thus $P_{E,1}$ is a **proper** subprojection there. The complementary paths occur globally since the two changed active cells can fuse to τ. A map commuting across those internal matrix units and vanishing on that nonzero complementary summand must vanish everywhere. This excludes every added spectator inside the partition, completing the upper bound.

### Step 3. Return to complex braids

For fixed τ, the dimensions of the represented partition algebras are field-independent. Decompose each block into simple charges. Keep each tuple of block charges whose product admits τ, and use all matrix units on its internal multiplicities once. These are integral bases of the images in both fields before transport. Apply the difference-map rank argument of Theorem I to those bases. This gives the residue upper bound for arbitrary constituent lifts as well, since their reductions sort by permutation.

For cables in characteristic zero, both diagonal patterns have the same row totals and the same column totals. Each final fusion space in either grouping is one dimensional, because only two τ's remain. The full local algebras therefore supply every matrix between the two pattern multiplicity spaces, supported on those two patterns alone. Indeed row matrix units select the specified cell labels and local bases in each row, and there is a unique terminal path. The same holds for columns. Any braid phases on that path are immaterial. Together with the cell algebra this saturates the upper bound
$$\dim R=\sum_a(\dim U_a)^2+2\sum_{\{a,b\}\text{ paired}}\dim U_a\dim U_b.$$
Distinct pairs are disjoint. On a joined block the trace-preserving expectation deletes the two off-diagonal corners. Its complete index is 2 by writing it as the average with conjugation by the relative sign, with equality on an equal superposition of one vector in each summand. On untouched blocks the index is 1. This proves J without a length cutoff, a density hypothesis or the six-strand preprint.

## Stronger transfer. Actual inclusion is enough

**Theorem K.** Even for arbitrary constituent braids the full conclusion of J holds if a common cell algebra N actually embeds on both sides, presented by a sorting braid for the same identified atoms. In the original vacuum $2×L$ problem with two upper strands per cell and one lower strand per cell, actual inclusion likewise suffices for the v6 answer at $L=2$ or $L≥4$ and for the **alternatives** 6 or 11 at $L=3$. Individual endpoint projector transport is unnecessary for these conclusions.

Here is the change-of-coordinates lemma. Work in the original ambient fusion basis. Let A be either one of the transported partition algebras. Present N by its specified sorting braid and let $N_A$ be the canonical cell algebra obtained by first sorting into A's blocks and then inside each block. Write E and F for corresponding full systems of matrix units of N and $N_A$, indexed by the surviving patterns a and their multiplicities. Choose the same within-cell order. All their matrices are integral at the prime of [I](FREE.md). They agree in residue because the underlying permutations agree there. Under inclusion both systems lie in A. Then
$$ S_A=\sum_{a,i} F^a_{i1} E^a_{1i} \in A,\qquad S_A E^a_{ij}=F^a_{ij} S_A,\qquad S_A\equiv I.$$
Thus $S_A$ is invertible, its inverse is integral locally, and conjugation within A aligns the two systems. The inverse lies in A by Cayley–Hamilton. The polar unitary also intertwines because $S_A^* S_A$ commutes with E. Use S itself for reductions, with no integrality claim for the polar factor. Neither map is being asserted to be a braid.

For J the canonical full corner between the diagonals belongs to each A. Pull it back by $S_A$ inside A. It is still the **entire** space of maps between the corresponding pattern sectors of N since each residual fusion space is one dimensional. This proves the same lower bound and hence equality. In fact for this step the simpler sum of products of matching pattern projections suffices.

For the vacuum grid take the upper-pair cell presentation of [the earlier transfer](BRAIDS.md), or align both sides as above. In canonical row and column fusion coordinates the relative change now preserves the cell patterns exactly, reduces to the cable change, and need not be unitary. The generated commutant algebra on each pattern is similar to its original star algebra. More explicitly, the adjusted change is the original change flanked by invertibles in the row and column algebras. The row factor commutes with the upper row charge T, and the column factor commutes with every terminal column matrix unit. Thus the joint action is merely conjugated by the column factor. Ranks, zero blocks, shared copies and complete reducibility are unchanged. Use the polar versions separately if orthogonal coordinates are wanted. The forced edges of v6 follow in both directions from the integral version, and the weight-zero and weight-one row scalars are unchanged. The support and index argument in [v6, Which copies coincide and Index calculation](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/research/categorical-overlap/fibonacci.md) now applies. At three columns the possible extra connection is a characteristic-zero question. The change-of-coordinates lemma supplies no six-strand braid word for a nine-strand action. The explicit same-permutation failure in BRAIDS.md remains a necessary warning.
