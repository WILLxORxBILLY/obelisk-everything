# Intrinsic weight five down to distance four

**Theorem.** For every \(k\ge3\) and integer \(D\ge4\), the minimum length of a binary ordinary CSS HGP with full GL logical permutation action, intrinsic generator weight at most five and distance at least \(D\) satisfies
\[
 N_{\rm HGP}(k,D;5)=\Theta\bigl(D\max\{D,kF_k\}\bigr),\qquad
 F_k=\prod_{j=1}^k(2^j-1).
\]
The proof uses all nonleaf layers. A singleton that cannot be assigned a short literal representation at one layer cancels in a difference between two layers. The only other obstruction is a three-row representation of an inactive singleton. The exceptional pair then forces its third row to be short, and one degree-two layer reveals every short literal row.

This written proof extends [IntrinsicFive.md](../../b03a-frontier-20261220/IntrinsicFive.md). Use the intrinsic active grid of [Converse.md](../../b03a-frontier-20261220/Converse.md), with no change to the input matrices. In its orientation \(A,B\), write \(K=\ker B\), \(I=\operatorname{supp}r\) for the one-dimensional kernel of A, and \(J\) for the active coordinates of K. The logical actions identify layer and column permutations on \(I\times J\). We have \(|I|\ge D\), and all nonzero words of K have equal weight at least D. For the proof assume \(d(K)>4\). This is automatic for \(k\ge4\), since full GL forces equal multiplicities of the nonzero coordinate functionals and hence \(d(K)\ge 2^{k-1}\). The omitted case \(k=3,D=4\) is a single fixed pair and the absolute constant in the lower bound can be reduced to include it by \(n\ge D^2\).

## Nonleaf layers replace centroids

Write \((L,R)\) for the horizontal and vertical blocks. All pure sector stabilizers of weight at most five span their sector. Use the connected intrinsic graph on I from [the layer argument](../../b03a-frontier-20261220/IntrinsicFive.md). Its edges are exactly the pairs whose two-entry incidence vector is a literal row of A. The graph argument needs only \(d(K)>2\) and \(|I|\ge2\). In detail, restriction to J and the [graphic obstruction](../../b03a-frontier-20261220/Five.md) give an active B column of weight at least three. A short X stabilizer hitting such a column on I either uses that column alone twice with three vertical entries, or uses two columns on the same layer pair with a single vertical entry. The latter columns differ in just one B row. This follows from horizontal evenness and \(LB^T=A^TR\), since two distinct B columns are nonzero and independent. In both cases a literal A pair row is forced by the equation on all layers. The short X projections span the even space separately on every column, including inactive columns. Thus these pair rows connect I. Conversely each such layer pair can be realized at every active column by using a single column of weight at most three or the difference of a heavier column with its distance-one partner. This characterizes the graph intrinsically.

Call a layer internal if it has at least two distinct neighbors in this graph. Fix one actual A row for every edge. A Z stabilizer has \(L=\Gamma B,R=A\Gamma\), so along edge \(ij\)
\[
 R_{ij}B=L_i+L_j.
\]
Here \(R_{ij}\) is the row at the selected edge index. For a short Z stabilizer with \(\ell=|L_i|\ge2\), every neighbor contributes at least one to \(|L_j|+|R_{ij}|\). At an internal layer this gives \(\ell\le3\). Since \(5-\ell\le3\), at least one neighbor contributes exactly one. The only possibility is \(L_j=0, |R_{ij}|=1\), because \(R_{ij}=0\) would force \(L_j=L_i\). Thus **every nonsingleton internal projection is a literal B row**.

If \(\ell=3\), the two neighbors cost one each and exhaust the budget. All other horizontal entries vanish, and R has precisely those two entries. The identity \(AL=RB\) then forces column i of A to have weight exactly two, including parallel and nondisplayed graph incidences. Conversely at any such layer the choice of a single entry of \(\Gamma\) realizes every nonzero B row of weight at most three as the full horizontal projection of a short Z stabilizer. This consequence is important for singleton correction.

## The intrinsic restricted rows and pivots

Take \(\mathcal R\) to be all distinct nonempty restrictions to J of the internal projections above. A projected singleton is necessarily inactive. The restrictions have size two or three, are invariant, and span \((K|_J)^\perp\) because at any fixed internal layer the unrestricted row \(\Gamma_i\) is arbitrary. Each restricted row in \(\mathcal R\) is represented by at least one light literal row.

The high-pair argument of [IntrinsicFive.md](../../b03a-frontier-20261220/IntrinsicFive.md) now applies verbatim with internal layers in place of centers. Here are the details needed for the extension.

* If four restricted rows contain \(q\), the B column there has weight at least four. It has a distance-one neighbor \(p\) by the short X classification. The pair is isolated in the distance-one graph on all B columns. Otherwise a path of two flips containing \(q\) leaves at least two of the four selected literal rows containing all three positions. Both rows have weight at most three and would coincide.
* If both endpoints had weight above three, every short X projection on I would agree on the two endpoints, contradicting unrestricted even-column spanning. Hence their weights are four and three respectively. The exceptional row \(t\) contains only \(q\) of this pair. The four indices at \(q\) give distinct restricted rows and exhaust all its incidences. Different pairs have distinct exceptional indices since \(d(K)>4\).
* If \(p\) is active it is visible on the active grid in any short X hit on \(q\). Otherwise two short X hits on distinct edges \(ij,ih\) intersect off the grid in precisely \((i,p)\). Indeed their single vertical entries use different A rows. The recovered physical site detects whether an internal Z projection through \(q\) uses \(p\). Taking the union over internal layers identifies the one exceptional restriction invariantly.

Delete the exceptional restrictions and merge each active pair into its sum coordinate. For an inactive partner keep \(q\), interpreted as that same sum. All other rows contain both members of a full pair or neither. Consequently every resulting row and column has weight at most three after duplicates are discarded. The issue is whether this operation enlarges the kernel.

## Why the all-layer singleton does not enlarge the kernel

Let \(U\) be the span of the full nonsingleton internal projections and all singleton internal projections **except** singletons on inactive partners of high pairs. If there is no inactive partner then \(U=\operatorname{row} B\) immediately. Suppose there is an inactive partner \(p\) at \(q\). Each of the three shared rows must have the form \(e_q+e_p+e_y\) with \(y\) active, since its restriction cannot be a singleton. At least one internal projection therefore has weight three. We proved above that **all B rows of weight two or three belong to U**, including rows with empty active restriction. Also any singleton literal B row belongs to U, since none can be an inactive partner by the support counts just proved.

**Short singleton lemma.** If \(e_p\) is a combination of at most three literal B rows then \(e_p\in U\). In a representation with distinct indices, pairing with \(e_q+e_p\) forces use of row \(t\). The remaining rows must cancel the q entry, so exactly one of them is a shared row \(u=e_q+e_p+e_y\). Both t and u are in U. Any third row must equal
\[
 e_p+B_t+B_u=B_t+e_q+e_y.
\]
Its weight is at most three since \(B_t\) contains q and has weight at most three. Thus it too belongs to U.

There are two adjacent internal layers. Indeed the graph is connected, has at least four vertices and has a vertex of degree exactly two from the weight-three projection. A connected graph with just one internal vertex is a star, whose unique internal vertex has degree at least three. With two or more internal vertices, a shortest path between two of them uses only internal vertices.

Fix adjacent internal layers \(i,h\). For **every** short Z stabilizer we claim \(L_i+L_h\in U\).

1. If some layer in I has zero horizontal row, sum the selected R rows along a simple path to it. Each singleton at an internal layer then has a representation costing at most \(|R|\). For \(|R|\le3\) the lemma applies to any excluded singleton. For \(|R|=4\) with a singleton, the whole horizontal block consists of that singleton. Both edges to two distinct neighbors then give representations whose combined cost is at most four, so one costs at most two. All other nonzero projections are already in U.
2. If no layer in I is zero, then \(|R|\le5-|I|\le1\). Thus \(L_i+L_h=R_{ih}B\) is zero or a literal row. If any horizontal row has weight at least two, the total budget forces \(R=0\). Otherwise both rows are singletons and their difference has weight at most two. In either case the difference belongs to U.

The differences at this **one fixed edge** span \(\operatorname{row}B\), since the short stabilizers span and \(\Gamma_i+\Gamma_h\) is arbitrary on unrestricted Z stabilizers. Thus \(U=\operatorname{row}B\). There was no need to bound the representation cost of a singleton repeated unchanged across all layers.

## Finish

Lift any compressed solution by choosing arbitrary splits of the active sums and setting inactive bits initially to zero. Every nonexceptional generator of U vanishes. This includes projections with empty restriction. Each exceptional equation is corrected independently by adding its pair difference since \(B(e_q+e_p)=e_t\) and the pivot indices are distinct. The retained singleton generators of U are unchanged. Since U spans, the corrected lift lies in K, hence vanishes on all inactive bits. The prescribed sums were unchanged. Conversely K maps into the compressed kernel, and the distinct pivots give injectivity.

The map is equivariant by the intrinsic recovery above. All compressed coordinates are active. For an active pair, equal functionals would make every shared restricted row just that pair, contradicting the three distinct shared restrictions. One-weightness and activity imply connectivity by restricting to components. The [subcubic graph estimate](../../b03a-frontier-20261220/Subcubic.md) gives \(|J|\ge(k-1)F_k/12\). Combining \(n\ge |I||J|\) and \(n\ge D^2\) with the replicated-flag upper construction in [Converse.md](../../b03a-frontier-20261220/Converse.md) proves the theorem.

### The same proof covers a triangle of three layers

If \(|I|=3\) and all three layer edges occur, every vertex is internal. For the only changed case, suppose no layer is zero. If \(|R|\le1\), either R vanishes so the differences vanish, or one edge avoids its unique entry, and in fact two distinct triangle edges do. These edges connect the three layers, so all three rows agree. If \(|R|=2\), every horizontal row is a singleton. Two paths between adjacent vertices are edge-disjoint, so their difference has a representation of cost at most one. A nonzero difference is then a literal row of weight two. This proves the same spanning claim. For \(d(K)>4\) the cubic lower bound therefore also holds for three layers with a triangle. In the three-layer path case it still holds if no high vertex has an inactive partner.

## A sharp obstruction to this compression at three layers

The three-layer path has a single internal layer. The following example shows why replacing it by two layers in the proof is substantive. There are genuine full-GL HGP codes of intrinsic weight five where **deleting the identified pivots adds kernel dimensions**. This example refutes the proposed compression step at distance three. It does not refute a possible length theorem there.

Start with the complete-flag presentation and attach the same gadget at every type-one chamber site \(i\). Such a site has two old incidences. Add variables \(x,q,p,y_1,y_2,y_3,z_1,\ldots,z_4\), and the following rows in binary notation.

* Add the link \(i+x\), the pivot \(t=q+x\), and the three rows \(u_a=q+p+y_a\).
* Add each singleton \(z_j\), and put \(v=\sum_j z_j\) and \(w=v+x+y_1\) in the list too.

Thus all new variables except p and the z variables equal the old variable, while p and all z variables vanish. The GL action transports the entire gadget by its attachment point. The column q has weight four and its inactive partner p has weight three. All other columns have weight at most three. In a path product with three layers, replace the X check at q on each interval edge by its sum with the p check. This preserves the span and reduces its weight to five.

All ordinary Z checks except those indexed by v and w already have weight at most five. A coefficient vector on B rows placed at an endpoint of the path has weight cost equal to the weight of its row combination plus the size of that coefficient vector. The combination \(v+\sum_j z_j=0\) uses five indices, giving only five vertical qubits at either endpoint. The combination
\[
 t+u_1+v+w=e_p
\]
uses four indices and costs five at either endpoint. Also place the latter combination simultaneously at all three layers. It then costs three because every vertical incidence cancels. These short checks span all Z checks. Indeed the endpoint relations recover v and then w individually at both endpoints. The constant three-layer combination supplies the middle-layer combination for \(e_p\). The constant three-layer relation for v is the zero physical vector, hence its two endpoint copies supply its middle copy as well. This recovers both missing middle checks.

At the unique internal layer every nonsingleton projection is literal of weight at most three by the two-neighbor argument, and all those literal rows occur there. Neither v nor w is visible. The restricted gadget therefore contains \(q+x\) and \(q+y_a\) as its four distinct rows through q. Deleting \(q+x\) detaches the three y positions and q from the input, contributing one unwanted dimension per gadget. The heavy rows enforced a relation through an inactive singleton that cannot be recovered by the literal-row deletion rule. The local representation cost of \(e_p\) really is four. It requires t and one shared row. Using just one additional row would require \(x+y_a\), absent from the list.

For controls at four and five layers replace the z variables, their singletons and the two heavy rows by the one literal row \(x+y_1\). The inactive bit now has cost three and the internal row family captures its extra equation. At four layers the graph is a path, and at five layers it has a unique centroid. The two adjacent internal layers suffice in either case.

## Matched tests and exact short-span deficits

Keep the *same* heavy-row gadget at four and five layers as a negative control. Its combinatorial compression still fails. Now the necessary weight-five Z spanning condition fails too, and the deficit is exact. Let T be the span of all B rows of weight at most three. The quotient of the B row space by T has dimension 21 in the finite test, with basis the 21 inactive partner singletons. Indeed the equations in T leave one additional free bit per gadget, and the other inactive singletons are all literal. Here T is exactly U from the proof before imposing short spanning. The argument at any two adjacent internal layers shows the corresponding difference of any short Z stabilizer lies in T. Thus all \(L-2\) internal projections agree modulo T on a path of L layers. In the unrestricted Z space those projections are arbitrary. This loses at least \(21(L-3)\) dimensions.

The explicit short list reaches this upper rank. Use the endpoint and constant-layer checks above. For the zero relation \(v+\sum_j z_j\), also put the combination simultaneously at each prefix of the path. Each prefix costs just five vertical incidences on its one outgoing edge. No assumption that a short generating list exists was used in deriving the deficit.

Run `python3 -B frontier_check.py` from this directory. The script constructs the actual indexed product matrices at \(k=3\), compares full and short-list ranks, checks all mixed commutators for the short lists, checks the six elementary coordinate transvections on the classical construction, and computes compressed kernel dimensions. Sector distances use the interval formulas and the verified equal active multiplicities. The first three lines keep the heavy-row gadget and change only the layer count. The last two use the light-row control. Zgap measures the rank deficit of the short Z span.

```text
L Q M n rankX rankZ dX dZ high compressed Zgap
3 259 280 1337 518 816 88 3 21 24 0
4 259 280 1876 777 1096 88 4 21 24 21
5 259 280 2415 1036 1376 88 5 21 24 42
4 175 175 1225 525 697 88 4 21 3 0
5 175 175 1575 700 872 88 5 21 3 0
```

All five codes encode three qubits. The first has 21 distinct high pairs and 21 spurious dimensions under deletion despite weight-five spanning. The next two cannot be generated at weight five. The final two meet the budget with the same number of high pairs and no extra dimensions.
