# 24.6 · What changes when the fifth actor is removed?

[Measured four turns](core/README.md) · [Symmetry proof](core/atlas/README.md) · [Five-turn price](FUTURES.md) · [Compiler](four.py) · [Exact checks](four.log)

This uses the same cases, tariff, two-call output program and independently selected futures as 24.5, with just the four original turns on the captured register. Write H for the columns generated from the routed answers, m for the site count, r for rank, p for the number of distinct columns and $a_j$ for the number of independent subsets of size j, including $a_0=1$. No column vanishes since the terminal is present.

**Theorem.** Including the unit, the exact dimension of the full joint-question span is
$$ B=\sum_{j=0}^r a_j13^j2^{r-j}. $$
Write $L=B-1-4m$. For each distinct column c let $k_c$ count the sites carrying c, and let $K=\max_c k_c$. The unrestricted optimum S obeys
$$ L+K-1\le S\le L+[K>1]+\sum_c \max(k_c-2,0). $$
In particular the price is exact for **any number of singletons and pairs and at most one larger class**, including the case of m parallel sites. Computing the price is #P-complete under polynomial-time Turing reductions on **simple images**, even when the supplied data consist only of the two-call switch program. The minimum continuing record is still $4m$ bits. With two or more classes of multiplicity at least three the displayed interval is a bound. This improves [the first interval](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f1ceb6c49ca68dbaf499f62a4fa195e7d6e65f93/new/fork-beal/after/bank24/FOUR.md).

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

For any J containing at most one site per class calculate
$$\sum_{i\in J}a_i d_i=\left(\sum_{i\in J}a_i\right)\left(\sum_{i\in J}d_i\right)+\sum_{i\ne j\in J}a_i d_j.$$
Call this one-product sum D(J). Number each class locally starting at one.

* Once for the entire bank, take D of the first sites of **all** nonsingleton classes together, omitting this step if there are none. Build individual diagonal terms for sites numbered three and up.
* For each independent baseline row, take one new D. Include its active singletons. In each nonsingleton class take site two if the class participates and site one if it does not. XOR the shared sum and the terms from index three onwards for participating classes. An inactive pair cancels. An active pair contributes both sites. The chosen set is nonempty because the row is nonzero.

This pays one extra product across all duplicated pairs, plus one for each site beyond the first two in its class. Two independent duplicated classes need just one shared correction. Charging one extra per duplicate would overstate the minimum. [Tests](defect.log) check 107,205 row patterns.

Add the free corrections to obtain the baseline basis rows. Finally for each independent I choose a basis of row combinations vanishing on I by elimination. Products of those quotient coordinates span all its Boolean functions. Extend each pure tensor by these factors one at a time, one product per new direction. For empty I, singleton baseline factors have already been built. Thus all B directions beyond raw inputs and the unit cost exactly one each in the construction, plus the stated overhead. The proof uses earlier joint products in forming the baseline itself.

## Why duplicates cost something beyond rank

If S equalled L, **every** paid wire would lie in the required span with the unit, by equality of dimensions. Fix all but two equal-column sites to cell zero. The restriction of every such wire must be
$$c+v_1(z_1)+v_2(z_2)+\epsilon(q(z_1)+q(z_2)),\qquad v_i\in V.$$
Indeed this is the displayed direct sum for a parallel pair. No two-site term survives. At least one required answer has $\epsilon=1$ since the terminal does. Consider the first product acquiring that coefficient. Its factors have coefficient zero. Discard their constants, which affect only earlier directions. Write their nonconstant local parts $u_i,v_i$ vanishing at zero. At site one, $u_1v_1$ must lie outside V. Hence $u_1,v_1$ are independent since equal bits multiply to themselves. Separability forces
$$u_1\otimes v_2+v_1\otimes u_2=0.$$
Independence gives $u_2=v_2=0$, making the required second coefficient impossible. This proves the strict lower bound. The smallest example has two parallel sites. L is 19 and [Parallel.obl](Parallel.obl) attains 20. The five-turn version costs the same 20 but the dimension argument alone now suffices.

## Complexity and replay

The subdivision in [24.5](FUTURES.md) has no repeated columns even for a loopless multigraph. On simple images the gate count is the number of basis indices except the constant and four raw directions per site. Guess an independent support, one of thirteen local basis indices per included site and one subset of the deterministically selected quotient coordinates, rejecting every invalid or unpadded field. This gives #P membership (output zero outside the simple family). The price yields $B/2^r=\sum a_j(13/2)^j$. In the subdivision proof replace 14 by $13/2$. The effective forest weight becomes $(13/2)^2/(1+13)=169/56$. The point $(1+56/169,1)$ gives the same one-call hardness. This argument does not assert membership for optimizing arbitrary repeated images.

`four.py compile` reads a path on one line. `four.py run` additionally reads the 45m spelling bits on the next line and emits basis values in support preorder starting with the empty support, lexicographic V labels, then increasing quotient mask with the global unit omitted. The initial 1 is status. `bounds` prints L, the lower and upper bounds on a validated path. The compiler materializes its outputs. Polynomial work per output by indexed operations and repeated elimination suffices, or $O((b+m+B+1)^8)$ tape steps and $O((b+m+B+1)^4)$ bits even with repeated full scans and writing the expressions. These are explicit-output bounds. The one-step continuing state update remains linear in the stored coordinates under a specified action.

The [checker](four.py) evaluates every generated wire against the direct formula on all $16^m$ inputs for nine paths, using bit-parallel truth vectors, and replays the critical parallel instance natively with failed reversals. The [three-parallel execution](Triple.obl) costs thirty. Every one of its forty output bits is compared against the direct formula on all 4,096 assignments. Both native runs include the failed opposites.

## 24.8 · An exact charge for any one parallel class

Here is a general lemma behind the sharper bound. Give the receiver every member of a local Boolean vector space V for free on each of k independent copies. Give it unit and XOR. Suppose $q\notin V+\langle1\rangle$. Even forming just $\bigoplus_i q(z_i)$ requires **at least k** shared products. The inputs can be arbitrary finite alphabets and V may contain nonlinear functions.

Choose a binary functional zero on V and unit and one on q by extending a basis. Its support U has even cardinality. Count one copy of each point of U, adding two copies of any one point if needed to make the total divisible by four. Every v in V has even weight on this multiset, q has odd weight. Thus the sum of the signs of v is divisible by four, whereas the sum of the signs of q is twice an odd integer. For the Cartesian product multiset, the sum on **any affine combination of all initial readings** factors, up to a possible minus sign. It is divisible by $4^k$. On the required sum of q's it is $2^k$ times an odd integer. Each binary product loses at most one power of two by the reverse sign expansion in [24.3](BODY.md). This proves the lemma. [Lean](Defect.lean) proves the divisibility implication for any additive integer test and any output in the shared-gate model. Construction of the multiset and the next dimension argument are written proofs.

**Apply it to an arbitrary bank.** Let W be the entire demanded span including the unit. Restrict inputs outside a largest equal-column class to zero. The restricted image of W is exactly
$$ E+\langle Q\rangle,\quad E=\langle1,V_1,\ldots,V_K\rangle,\quad Q=\bigoplus_{i=1}^K q(z_i). $$
Indeed every row now vanishes or equals the single class answer at the selected future. All these answers and the baseline can be read at the terminal. Changing a single site generates V there. Give E away for the restricted computation.

Let A be the final affine span of all wires in an s-product program for W. It includes W and has dimension at most $1+4m+s$. Project by restriction and then modulo E. The dimension of that image is at most $1+\dim A-\dim W\le 1+s-L$. This is a bound on the number of actual products needed on the restricted domain with E free. Process the restricted wires in order, replacing every wire dependent on the available span by a free combination. The operands of every later product remain available, and exactly the rank increases can require multiplication. Thus $K\le 1+s-L$ by the lemma. No claim about removing gates from the unrestricted program follows.

**Actual witness.** For the four-turn alphabet use cells $(0,0,0,5,13,12,14,10)$. Every original question has odd weight on the last five cells and is zero on cell zero. Every difference therefore has even weight. The sum on q is six. [Exhaustion](defect.py) over all 8,192 elements of V gives sign sums 0, 4, 8 with multiplicities 2,560, 5,120, 512. The extra turn has a difference of score six, breaking the premise. The repetitions are integer coefficients in a proof. They describe no observed frequencies.

For m parallel sites $B=2+13m$, $L=1+9m$. Both bounds now give $10m$, even though the dimension shortfall grows without bound. On two pairs the floor is 767 and the answer is 768. On two independent triples [the remaining interval](defect.json) is 1,658–1,659. Taking the sum of the single-class lower bounds for the excess is invalid, as the two pairs already show.
