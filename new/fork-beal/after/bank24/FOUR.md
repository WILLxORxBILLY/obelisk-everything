# 24.6 · What changes when the fifth actor is removed?

[Measured four turns](core/README.md) · [Symmetry proof](core/atlas/README.md) · [Five-turn price](FUTURES.md) · [Compiler](four.py) · [Exact checks](four.log)

This uses the same cases, tariff, two-call output program and independently selected futures as 24.5, with just the four original turns on the captured register. Write H for the columns generated from the routed answers, m for the site count, r for rank, p for the number of distinct columns and $a_j$ for the number of independent subsets of size j, including $a_0=1$. No column vanishes since the terminal is present.

**Theorem.** Including the unit, the exact dimension of the full joint-question span is
$$ B=\sum_{j=0}^r a_j13^j2^{r-j}. $$
Write $L=B-1-4m$. The unrestricted optimum S obeys
$$ L+[p<m]\le S\le L+m-p. $$
In particular the price is exact for every simple image and for one duplicate. Computing the price is #P-complete under polynomial-time Turing reductions on **simple images**, even when the supplied data consist only of the two-call switch program. The minimum continuing record is still $4m$ bits. For higher parallel multiplicities the displayed interval is a bound.

## Direct sum over exactly the available contrasts

Let q be the initial sign, V the span of local differences $q_w+q$. Here $\dim V=13$ and $1,q$ are independent modulo V by the zero and five-cell tests. The four raw coordinates belong to V. Write $t_i=q(z_i)$ and $Y=Ht$. For each independent subset I let $H_I$ denote the span of its columns. The summand indexed by I consists of the linear span of
$$\left(\prod_{i\in I} d_i(z_i)\right) g(Y\bmod H_I),\qquad d_i\in V,$$
with g arbitrary. This has dimension $13^{|I|}2^{r-|I|}$. Indeed the quotient ignores I, and the other sites attain every quotient value. On those sites g expands in products of the $t_i$. Distinct I use distinct positions occupied by V in the local direct sum $1\oplus\langle q\rangle\oplus V$ (here 1 denotes the constant line). Tensor independence follows from full Cartesian support.

For equality with the required span, expand a requested Boolean function f of future rows at Y by the commuting translations $1+d_i\Delta_{h_i}$, where $\Delta_h f(y)=f(y+h)+f(y)$ and $d_i=q_{w_i}+q$. A product of such differences is zero on dependent sets by pairing. On independent I it is constant on the cosets of $H_I$. Conversely the image of $\prod_{i\in I}\Delta_{h_i}$ contains every such g. Choose one point of each coset, give it the g value and set the others to zero. Equivalently multiply the desired function by the product of the dual coordinates. Summing over the I corners between the chosen futures and the original signs isolates the term, and varying the choices spans V independently. These are ordinary Boolean functions of the answers, hence linear combinations of the full products. This proves equality. For a degree ceiling d the same argument truncates the summands to $|I|\le d$ and the quotient functions to degree $d-|I|$, by using dual coordinates. The following product price is for the full bank.

## Why the lower bound can be met without forming all local signs

The raw coordinates are among the demanded directions. Dimension gives L. [Elimination on the actual cells](four.json) starts with a,b,c,d, then adds nine independent products remaining inside V. At each step number available wires from zero. Apply the following pairs of XOR masks to select the two factors.

```text
(1,2) (1,4) (2,8) (1,64) (2,32) (3,12) (4,10) (1,1032) (2,1024)
```

The result is a basis of V and $q=ad+$ the XOR at mask 4975. Every identity is checked on all sixteen cells. Build every pure tensor over independent supports of size at least two at one gate each, using its prefix. In particular **every cross term $a_i d_j$ for distinct nonparallel sites is now available**.

For a basis row of H let J contain one representative per included column class. Calculate
$$\sum_{i\in J}a_i d_i=\left(\sum_{i\in J}a_i\right)\left(\sum_{i\in J}d_i\right)+\sum_{i\ne j\in J}a_i d_j.$$
This costs one more product, exactly its one new demanded direction. Pay once separately for $a_i d_i$ at each nonrepresentative site and reuse it in every row. Add the free corrections to obtain the baseline basis rows. Finally for each independent I choose a basis of row combinations vanishing on I by elimination. Products of those quotient coordinates span all its Boolean functions. Extend each pure tensor by these factors one at a time, one product per new direction. For empty I, singleton baseline factors have already been built. Thus all B directions beyond raw inputs and the unit cost exactly one each in the construction, plus $m-p$ extra gates. The proof uses earlier joint products in forming the baseline itself.

## Why duplicates cost something beyond rank

If S equalled L, **every** paid wire would lie in the required span with the unit, by equality of dimensions. Fix all but two equal-column sites to cell zero. The restriction of every such wire must be
$$c+v_1(z_1)+v_2(z_2)+\epsilon(q(z_1)+q(z_2)),\qquad v_i\in V.$$
Indeed this is the displayed direct sum for a parallel pair. No two-site term survives. At least one required answer has $\epsilon=1$ since the terminal does. Consider the first product acquiring that coefficient. Its factors have coefficient zero. Discard their constants, which affect only earlier directions. Write their nonconstant local parts $u_i,v_i$ vanishing at zero. At site one, $u_1v_1$ must lie outside V. Hence $u_1,v_1$ are independent since equal bits multiply to themselves. Separability forces
$$u_1\otimes v_2+v_1\otimes u_2=0.$$
Independence gives $u_2=v_2=0$, making the required second coefficient impossible. This proves the strict lower bound. The smallest example has two parallel sites. L is 19 and [Parallel.obl](Parallel.obl) attains 20. The five-turn version costs the same 20 but the dimension argument alone now suffices.

## Complexity and replay

The subdivision in [24.5](FUTURES.md) has no repeated columns even for a loopless multigraph. On simple images the gate count is the number of basis indices except the constant and four raw directions per site. Guess an independent support, one of thirteen local basis indices per included site and one subset of the deterministically selected quotient coordinates, rejecting every invalid or unpadded field. This gives #P membership (output zero outside the simple family). The price yields $B/2^r=\sum a_j(13/2)^j$. In the subdivision proof replace 14 by $13/2$. The effective forest weight becomes $(13/2)^2/(1+13)=169/56$. The point $(1+56/169,1)$ gives the same one-call hardness. This argument does not assert membership for optimizing arbitrary repeated images.

`four.py compile` reads a path on one line. `four.py run` additionally reads the 45m spelling bits on the next line and emits basis values in support preorder starting with the empty support, lexicographic V labels, then increasing quotient mask with the global unit omitted. The initial 1 is status. `bounds` prints L, the lower and upper bounds on a validated path. The compiler materializes its outputs. Polynomial work per output by indexed operations and repeated elimination suffices, or $O((b+m+B+1)^8)$ tape steps and $O((b+m+B+1)^4)$ bits even with repeated full scans and writing the expressions. These are explicit-output bounds. The one-step continuing state update remains linear in the stored coordinates under a specified action.

The [checker](four.py) evaluates every generated wire against the direct formula on all $16^m$ inputs for eight paths, using bit-parallel truth vectors, and replays the critical parallel instance natively with failed reversals. The [three-parallel example](four.log) remains between 29 and 30 products. No endpoint is inferred from that gap.
