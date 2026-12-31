# Beyond quadratic observations, even if the compiler chooses the order

[Report 15](REPORT.md) · [Base cut lemma](LIFT.md) · [Grid implementation](switch.py) · [Data](switch.json) · [Log](switch.log)

## S1. What can be added without assuming a simulator?

For each sign required by the [field construction](LIFT.md), allow a different order of the raw variables. One can select these orders from gate references. Restricting a raw prefix now fixes scattered positions in the internal order. Bypass the corresponding layers by their fixed transitions, retaining their signs. Ranks on any remaining internal cut decrease or stay the same because rows and columns are deleted. The LIFT proof still applies, including its synchronized change to exact summation. A triangular change, if used, is applied in **raw prefix order first**, before choosing the internal order on transformed bits.

There is also a more general width notion. Write the sign as a quadratic phase times a bounded function $f$ given by a product of rational transition matrices, one matrix per read bit with two possible settings, contracted with fixed boundary vectors. Bond dimensions are at most $W$. A verified Boolean sign circuit suffices for boundedness. At any split the matrix of values $f(u,v)$ has real rank at most $W$. Only that rank and the pointwise bound one enter the cut estimate. Indeed the right rows, after absorbing right-only phases, have normalized Euclidean norm at most one and lie in a space of dimension at most $W$. Against a Walsh character their inner product squared is bounded by its squared projection onto this space. Summing over distinct frequencies costs at most $W$ by Parseval on an orthonormal basis. This is a proof using real arithmetic. The algorithm uses rational matrices only. The low-rank branch propagates a length-$W$ vector per residual linear phase using matrix multiplication.

**Automatic production for a syntactic class.** At each gate one can construct the matrix representation of a Boolean value from its inputs by direct sum for addition, tensor product for multiplication, and $1-x$ for negation. Reduce immediately in a fixed order. Here are details to avoid assuming an optimal representation. Span reachable row vectors successively from the left by extending retained words by each bit and keeping independent rows. Do the same from the right for suffix columns. Their pairing at a cut has exactly the rank of the full evaluation matrix there. Pick independent actual prefix and suffix words giving an invertible square minor. To update each retained prefix by a bit, express its new row on the next retained suffixes by solving that minor. These coordinates are valid on all suffixes by rank. Start from the empty prefix and end by evaluation. Treat a zero function separately. Each minor entry is an actual Boolean value, so determinant bit lengths are $O(W\log(W+1))$ at reduced width $W$. Products of two reduced gates need only transient width $W^2$. Common layer denominators have polynomial bit length, and lengths add over layers. The reachable-span tests use actual partial products of this representation, with the same polynomial bit bound.

Abort at a fixed polynomial cap. This works whenever **every gate** of the attempted stream circuit has polynomial real separation rank in the selected order, even without knowledge of any bases. It includes a trailing address selecting a bit from an earlier length-$N$ binary array. Its data-first deterministic residual count is $2^N$, but the sum of $N$ terms “data bit times equality of address to index” has rank at most $N$ at each split, including the partial sums as gates. The same basis reduction applies to the particular character combinations, checking intermediate widths too. This is an additional construction in the proof. The running examples use literal cofactor merging or the specialized grid routine.

## S2. A crossing count for cubic and higher phases

The following lemma replaces quadratic rank. On a cut suppose the restricted binary phase is

$$ \sum_{i=1}^j u_i v_i w_i + Q, $$

where the triples are disjoint, $u_i,v_i$ are on the left, $w_i$ on the right, and $Q$ is any quadratic. The other variables may be fixed. After absorbing the left and right terms, the right frequency as a function of left bits is $(u_i v_i)_i$ plus an arbitrary affine map. Each frequency has probability at most $(3/4)^j$.

**Proof.** In a fixed fibre, replace any factor $u_iv_i$ in a square-free monomial by the affine right hand side of that equation. Degree strictly decreases after multilinearization. All functions on the fibre are spanned by the surviving monomials since indicators of individual words are polynomials. There are only $3^j$ surviving monomials on the $2j$ bits. This proves the bound with equality at the zero frequency without shifts. The projection proof in S1 now gives absolute correlation at most $\sqrt{W(3/4)^j}$. The orientation can also be reversed. The finite reversal checks every affine shift at $j=2$.

**Uniform extension.** Permit an arbitrary quadratic and a polynomial of fixed maximum degree $D$ whose monomials of degree at least three each meet only boundedly many other such monomials. It suffices to bound each variable's occurrence in this high part by a fixed $\Delta$. Add a polynomial-width stream in its chosen order. Require these bounds on each **compiled character**, with the higher part found by bounded ANF arithmetic, the stream by a width scan. In particular this includes arbitrary bounded-occurrence higher terms sharing inputs with unrestricted quadratics and high-degree streaming functions. The proof below produces a conservative certificate in polynomial time.
At a starting node of this computation process the **current highest degree** $D\ge3$ first. Take the co-occurrence graph of the degree-three-and-up monomials on the remaining variables, of maximum degree at most $D\Delta$. At a fixed cut, from each crossing degree-$D$ monomial choose a triple containing bits on both sides. Greedily retain triples whose closed one-neighbourhoods are disjoint. Each selected triple conflicts with only a constant number of candidates by the degree and occurrence bounds. Keep the larger orientation class. Thus $m$ crossing monomials supply at least $m/C$ triples for a fixed computable $C$, for example $6\Delta(1+D\Delta)^2$.

Fix all other variables uniformly. No surviving term of degree at least three can involve two selected triples. The coefficient on each triple is a nonzero polynomial of degree at most $D-3$ in its own outside neighbours. The original monomial occurs once. These coefficient functions use disjoint inputs. Each is one with probability at least $p=2^{3-D}$, since on the coordinates of a highest monomial every restriction to the other bits has odd weight. After also fixing inactive triples, apply S2 on the active ones. Averaging and Cauchy give
$$
 |\mathbb E \chi|^2\le W(1-p/4)^{m/C}.
$$
All constants can be compared by integer powers, rounding the number of retained triples down if necessary.

Take the smallest integer threshold $m_0$ with $W(1-p/4)^{\lfloor m_0/C\rfloor}\le\delta^2$. This is $O_{D,\Delta}(\log(W/\delta))$. At each deeper raw prefix count the maximum crossing load of surviving **degree-$D$** terms. This depends only on the positions fixed since the starting node. These terms can disappear but cannot be newly created at the top degree. While the load is at least $m_0$, use the bound above. At the first lower layer, absorb *all* residual degree-$D$ monomials into the stream. Keep one partial product bit for each open term and emit its contribution when its last variable is read. This costs a factor at most $2^{m_0+1}$ in width, polynomial. Recurse from that layer on the remaining degree at most $D-1$ polynomial, which includes all lower terms generated by restrictions. Occurrence bounds are preserved, since each term descends from a unique original monomial before cancellation. There are at most $D-2$ such changes. Fixing the starting node anew at each change matters because lower coefficients can depend on the bits already read.

For clarity about **child consistency**, at base degree two the uniform upper and lower total errors are at most $2\delta m_v$ by LIFT. If the next lower algorithm has errors at most $c\delta m_v$, use signed charges $\pm(c+1)\delta m_v$ on the high-load region. At the switch both children enter the lower algorithm. Their upper sum is at most the true parent total plus $c\delta m_v$, at most $(1+c)\delta m_v$. The lower proof is symmetric. This gives $c+2$ as the new error constant. Thus at degree $D$ one may use $2D-2$ independent of depth. Reconstruct switch ancestors by walking the queried prefix, never enumerating the switch layer. Each new width is a fixed power of earlier width and $1/\delta$, with a fixed number of stages. Charge this whole computation. Choosing $\delta$ smaller by a factor $2D$ suffices in LIFT §3. Arbitrary field packing, rational LP prices and merged residuals continue to work within their stated budgets.


## S3. A barrier against arbitrary orders, with genuine slack

Use three disjoint even $m\times m$ vertex grids. Each nearest-neighbour edge has one fresh private bit. For grid $i$ put
$$P_i=z_i+\sum_{e=uv}x_ux_v y_e,$$
with independent tag bits $z_i$. The marker asks for all three zero. Its density is exactly $1/8$. It has linear gate count and $O(m^2\log m)$ written bits. Give the compiler a **quarter** budget, twice the actual load. This is an auxiliary structural challenge, not the G1 rarity promise.

Consider an arbitrary signed price $w=\sum_j c_j f_j(-1)^{Q_j}$, where $Q_j$ is any quadratic on the raw variables. Each $|f_j|\le1$ has real rank at most $W_j$ on every cut in **its own arbitrary variable order**. Suppose $w$ majorizes the marker pointwise with mean at most $1/4$. Then

$$
 \sum_j |c_j|\sqrt{W_j}\ \ge\
 \frac{3}{28}(4/3)^{\lceil m/28\rceil/2}.
$$

Indeed for each nonempty XOR of the three tests, pick an included grid and take the cut after half of its vertices in the order of the price term. At least $m/2$ grid edges cross. Either at least $m/2$ rows are mixed, or there is a full row on each side, so every column is mixed. Greedily take a matching losing at most seven crossing edges per choice, including the edge itself. Each matched edge and its private bit forms a split triple. At least $\lceil m/28\rceil$ have the same orientation. Fix all other variables. Unselected edges have their private bit fixed, so any remaining contribution is at most quadratic. The arbitrary quadratic in the price is absorbed as well. S2 bounds each correlation uniformly in the restriction and the chosen order.

Write $B$ for the marker. Since $\mathbb E(wB)\ge1/8$, expanding $8B$ as the sum of eight characters gives total correlation at least $3/4$ over the seven nonconstant masks. Apply the above inequality to each price term and use the triangle inequality. In particular polynomial total absolute weight and polynomial width fail together. A floor allowing a further $1/M$ in the mean replaces $3/4$ by $3/4-1/M$. This also excludes LP certificates that induce such a pointwise price at their leaves and upper bound its mean at the root. **Polynomial bit length alone does not bound absolute price.** The theorem permits enormous cancelling coefficients, different nonlinear raw coordinate programs, conditional local costs and other proof systems to evade it. It gives no computational lower bound against those methods.

S2 covers these same cubic phases without any change of coordinates. The implementation below solves the slack challenge directly. This is stronger than an exact representation separation in its allowance for excess slots, and narrower in its restriction on the forms of prices.

## S4. The actual printed experiment

[switch.py](switch.py) recognizes the XOR/product templates on actual AND/NOT streams, verifies private edge identifiers and checks that the three tags precede all vertices, which precede all private bits. In a fixed mask, a free private bit averages its sign to zero if both endpoints are one. On earlier prefixes the mean is therefore a signed fraction of independent vertex sets subject to forced zeros. A free tag makes the exact mean zero.

Search the surviving free edges from highest lower endpoint down, greedily matching. Fixing a raw prefix removes only a tail of this scan. Seven disjoint edges give the uniform absolute mean bound $(3/4)^7$. Apply this bound before using any values, including the tags. Below seven matches their endpoints form a vertex cover of size at most twelve. Enumerate those assignments and count the freely assignable remaining vertices after forced zeros and neighbourhood exclusions. If any private bits have been fixed, every vertex is already fixed and the remaining phase is affine. The high-to-exact switch again occurs by depth alone. The root price for the two larger fixtures is
$$ (1+7(3/4)^7)/8 = 0.24179840087890625.$$

| Side | Inputs | Printed bits | Reserved fraction |
|---:|---:|---:|---:|
| 2 | 27 | 1,582 | 0.125 |
| 4 | 123 | 10,894 | 0.24179840087890625 |
| 6 | 291 | 29,525 | 0.24179840087890625 |

The same file checks all 8,191 prefixes for three single edges with a lower switch threshold, all 1,024 affine shifts in the frequency bound, and a separate disjoint triples family. For the latter, trying the variable order of first literal use yields a width-five machine on the tested larger ranks where a raw-order width-eight trial aborts. The fixed-order obstruction by itself would miss that escape. [Exact data and paths](switch.json) include both experiments. These are calculated measurements on printed circuits. No favourable order is supplied by a witness.
