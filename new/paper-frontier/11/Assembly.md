# Sharing one bit across many sites

Now allow choices of local products and require agreement of named scalar outputs. This differs from [overlapping subalgebras](Glue.md). Here we retain an orthogonal sum of the [positive rank-six switches](../10/Bank.md). Local calibration, unit and the eight scalar constraints there leave exactly the masks $100,010,001,111$. The first three are reusable products of cost six. The last passes all basis tests but fails reuse and costs ten positive residents. Assume the public product is block diagonal and that cross-block positive productions are forbidden by the orthogonal alternating pairing.

At each site assign its three slots to distinct binary wires. A wire may now reach any number of sites. Unused slots are fixed zero. A wire requires the same bit at every incidence. Let A be the site-by-wire incidence matrix with no empty row or column. For exact agreement, the following are equivalent descriptions on the same choices z of wire values.

| Demand | Exact condition |
|---|---|
| Basis checks only | $Az=\mathbf1$ over the binary field |
| All local minima and a common reusable product | $Az=\mathbf1$ over the integers with binary z |
| Prescribed one-hot marginals p in a common reusable law | p belongs to the convex hull of the integer solutions |

The integer equation is exact cover. The first two equivalences follow since the menu admits every nonzero odd mask and only the singletons are reusable. Conversely the local resident lists construct the whole product from z. For the third, draw one integer solution and hold it through all continuations. Necessity follows by conditioning on the realized product. The mixture can use at most one more than the affine dimension of that hull in support size. A law on an infeasible fibre is undefined. No minimum of an entropy functional can repair it.

**Exact failed-assembly cost.** For each selected local mask $a_v$ charge $b_v\ge0$ for 111 and $c_{ve}\ge0$ per incidence disagreeing with the common estimated wire bit $z_e$. The estimate is a free binary decision. It is eliminated by taking weighted majority on each wire. Equivalently eliminate the masks first. For fixed z sum the independent minima
$$
 \min_{a_v}\left(b_v[|a_v|=3]+\sum_{e\ni v}c_{ve}[a_{ve}\ne z_e]\right)
$$
and minimize the sum over z. Recording minimizers gives a construction. With common b,c and full three-slot sites the four costs at incoming weights $0,1,2,3$ are $c,0,c,\min(b,2c)$. In positive resident units set $b=4$ and add six per site. With independent unrestricted binary product channels set $b=2$ by [the width proof](Audit.md).

On a tree decomposition of the wire graph joining co-occurring variables, place each site in one containing bag. Such a bag exists by the subtree intersection property for a clique. Tabulate the sum of local costs and child minima for each bag assignment, minimizing over forgotten bits at the parent. Agreement on bag intersections glues the witnesses by connectedness of each wire's bags. With bags of size at most $w+1$ this costs $O(2^{w+1})$ table entries per bag, with linear overhead for factors and intersections. Sum-product in place of minimum computes the partition function of weighted exact covers. At width two of **wire incidence** (at most two sites per wire) one can do better than enumeration even with unbounded treewidth.

## Where polynomial assembly stops

For two occurrences eliminate the common bit at the lesser incidence price when they disagree. The [checkpoint 10 subdivision and apex](../10/Network.md) now gives a minimum T-join. For a singleton wire use just one incidence and a zero-cost apex link from its midpoint. Indeed each original vertex must have odd degree, each midpoint even and the apex parity equals the number of original vertices modulo two. Charging $b_v$ per selected incidence and twice the disagreement price on apex edges gives twice the objective plus $\sum b_v$. Distinct wires may be parallel. Exact assembly is the zero-cost decision with all finite prices strictly positive.

**At three occurrences exact assembly is NP-complete**, even for linear, three-uniform, three-regular incidences with uniform positive marginal candidates. Use Holyer's classical NP-completeness of three-edge-coloring simple cubic graphs ([1981, theorem](https://doi.org/10.1137/0210055)). For each graph edge e create a site with one slot per color. For each vertex v and color j create a site with one slot per incident edge. The wire $(e,j)$ is shared by the edge site and the two endpoint-color sites. No pair of distinct sites shares two wires. An integer solution gives exactly one color per edge and exactly one edge of each color at every vertex. Conversely any such coloring constructs the product. Verification is polynomial. If a coloring exists, a uniform cyclic permutation of its colors gives the prescribed $1/3$ on every wire. Thus even feasibility of this **specific** marginal table is NP-hard. A convex certificate can use polynomially many rational weights of polynomial bit size by basic linear algebra. Parity alone always passes by setting every wire to one. The reduction uses the lawful alternatives, with no inferred promise that a solution exists.

This also obstructs computing the minimum extra residents under exact wires or minimum mismatches under compulsory reuse. Zero distinguishes the coloring instances. Even a finite multiplicative approximation preserving zero would decide them. In contrast, branching on the h wires of incidence greater than two leaves a T-join for each choice. Keep each fixed high-incidence bit as a unary cost on its slot. For a prescribed zero charge $2c$ on the selected incidence in addition to b. For a prescribed one add a constant $2c$ and charge $-2c$ in addition to b. Both use a free apex link. Remove negative edges from the objective by XORing the trial join with the set of negative edges, toggling its boundary and adding their signed total. The new weights are absolute values. This proves a $2^h$ times polynomial algorithm. Finite dominant penalties, or the zero-cost test above, suffice for hard constraints.

The [OBL five-block reduction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c8ae8895e9f8544b79f5272766e5e8bdbb7f05cc/new/fork-beal/after/reuse/REPORT.md#L25-L30) already gives hardness for completion with a baseline. Here the restriction is different. Only identical positive menus and equalities of degree at most three are used. The uniform marginal witness and incidence threshold are part of the reduction.

## The cyclic family and its sharp price

For $n\ge7$ put one switch and one wire at each index modulo n. Site i reads wires $i,i+1,i+3$. The six nonzero oriented differences are distinct, giving a linear three-uniform, three-regular configuration. Write M for total inconsistent incidences after majority choice, T for triple switches. For these three-ended wires M counts nonconstant wires.

**The sharp inequality is**
$$
                         n\le 5M+7T .
$$
Indeed for any proposed wire word z take state $s=4z_i+2z_{i+1}+z_{i+2}$ and append $d=z_{i+3}$ to obtain $s'=(2s+d)\bmod8$. With potential $\phi=(3,2,5,1,4,6,0,5)$ in state order, every local mask satisfies
$$
 1+\phi(s')\le \phi(s)+5\,(\text{local mismatches})+7[111].
$$
The [Lean proof](Law.lean) checks all 64 transitions and telescopes along any closed walk. For equality, the only closed tight paths concatenate, up to cyclic shift, the two loops
$$
 0,1,3,6,4,0 \qquad\text{and}\qquad 0,1,3,6,5,2,4,0.
$$
This follows by substituting the four minimum costs with $c=5,b=7$. The additional tight edge $3\to7$ cannot return tightly. The loops pay one mismatch or one triple respectively. Both constructions attain majority cost, since reducing it would violate the inequality. In particular every nonnegative pair with $5M+7T=n$ is attainable.

* **Full reuse.** The exact minimum is $\lceil n/5\rceil$ mismatches. For $n\ge12$ and $n=8,9,10$, tile by that many loops of lengths four and five at one mismatch each. The four-loop is $0,1,2,4,0$. For eleven use two fives and the zero self-loop. For seven replace the sole triple of the seven-loop by a singleton at two mismatches.
* **Exact agreement.** Parity forces $z_{i+3}=1+z_i+z_{i+1}$ in the binary field. The state shift fixes 7 and permutes the other seven states in the displayed seven-cycle. Thus the minimum T is $n/7$ when seven divides n, and n otherwise. The all-ones word always supplies a solution.
* **Joint price.** Assign the local minimum cost to each transition. The minimum diagonal entry of the nth min-plus power gives the exact excess. Every closed walk is a cyclic wire word, including through the seam. [Code](ring.py) also propagates the undominated count pairs and returns witnesses. For fixed b,c the asymptotic price per site is $\min(c/5,b/7)$. Repeat the cheaper loop and use at most six zero self-loops, giving upper error at most $6c/n$. Exact agreement as a hard constraint has a different, oscillating limit behavior.

## Nine switches suffice even after divisibility

At nine the frontier $(M,T)$ consists exactly of $(0,9),(1,1),(2,0)$. The inequality and parity recurrence give the lower bounds. For one mismatch use the word 110101000, taking a nearest odd mask at each site. For two use 110001000 and take nearest singletons. The joint excess is
$$
                      \min(9b,b+c,2c).
$$
For fixed $b>0$ the intermediate construction is strictly best when $b<c<8b$. Exact agreement needs 90 positive residents or 72 unrestricted channels. Compulsory reuse costs 54 positive residents and two broken wires. Keeping all wire marginals uniform is an additional constraint on a repair, not included in this price.

Nine is the first possible nonempty order in this linear three-regular, three-uniform class **after** requiring divisibility by three. Three triples through one site need six distinct neighbors, and exact cover needs the divisibility. Without it the same cyclic family already fails at seven. The local fractional solution $z=1/3$ always passes. Nine also admits success with identical degrees and positive marginals. On a three-by-three grid take rows, columns and the three parallel slope-one lines as wires. Each parallel class covers once and their uniform mixture realizes all marginals. The [ten-switch graph obstruction](../10/Information.md) remains minimal in its original even connected graph class.

On every acyclic incidence restriction consistent probability tables on the factors assemble to a joint law. Draw from a root table and then from each child conditional on its shared variable. Zero conditioning events are never visited. Conversely any common law gives such tables. The three-ended cyclic example shows that this argument needs the acyclicity or a stronger compatibility check. The [earlier growing odd cycles](../10/Information.md) still exclude a universal cutoff by inspecting only bounded vertex restrictions across the larger model.
