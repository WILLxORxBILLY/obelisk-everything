# 24.3 · One occupied cell charges the entire bank

[Acquisition](core/README.md) · [Blueprint 28 §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3715d7ccca74d20d581dd4c8623802b26e3f0c5d/new/blueprint-incidence/REPORT-28.md) · [Protected calculation](../../PROTECTED.md) · [Benchmarks](bench/README.md)

## A general pruning theorem

On a full input cube let Y have exactly $2^r$ attained values, $r>0$. Assume **each** indicator $[Y=y]$ has some normalized Walsh coefficient with reduced denominator at least $2^h$ for a positive h. A list of Boolean functions of Y separates all y. Let D be the dimension of their span modulo constants. Any shared XOR, unit and binary product program directly producing that list pays

$$s\ge h+D-2r.$$

**Proof.** Let E be the output span with unit included. Suppose its intersection with the raw affine bank has dimension $1+e$. Select a basis of e nonconstant directions modulo constants. These have all $2^e$ possible answers since the raw cube is full. Fix an answer leaving at most $2^{r-e}$ values of Y by choosing a smallest part.

Now mark, in chronological order, those product gates at which the intersection of the available affine span with E grows. There are exactly $D-e$ such gates since the final bank contains E. Each adds one dimension. At each marked gate the product plus an affine combination of earlier wires equals some new $f_j(Y)$ in E. Store that function instead, undoing the correction by XOR whenever the product itself is needed. The e free bits and all the marked bits together separate Y.

Choose **one path**. Whenever a marked function is constant on the remaining y, replace it by this bit and drop the gate. Otherwise retain it as a test and keep the smaller nonempty side. Each such test at least halves the set, so at most $r-e$ paid tests are retained. The survivors at the end form a single value. This selection is a lower-bound argument. It gives the executing compiler no advice.

The conjunction of all retained comparisons, including the e initial ones, is the exact indicator of this cell on the **whole** domain. Up to the first failed test all substitutions agree with the original computation by induction. After a failure the conjunction stays false. For $\ell$ paid tests, the other $s-D+e$ gates can all stay. There is at least one test by separation. Forming the indicator thus costs at most
$$s-D+e+\ell+(e+\ell-1)\le s-D+2r-1.$$

A sign computed with c products has every normalized Walsh denominator dividing $2^c$. XOR with the mask is free. Expand backwards using $(-1)^{uv}=(1+(-1)^u+(-1)^v-(-1)^{u+v})/2$. Every step consumes at most one denominator power and all residual affine means are integral. Equivalently use [the reconstructed protected theorem](../../Protected.lean) with no protected outputs. Passing from the indicator bit to its sign costs at most one denominator power since the latter is one minus twice the indicator. Hence $h-1\le s-D+2r-1$, as required. This argument allows mixed gates, dependent outputs, early cancellation, arbitrary sharing and nonlinear names.

## Compute h on the attained inputs

Take m independent scalar decisions $q_i$ on full disjoint raw cubes. Require both values at each site. Let $Y=Hq$ using a rank-r row basis containing the all-ones row in its span. For each site choose a mask $u_i$ at which the normalized signed Walsh mean has odd numerator over $2^{p_i}$, $p_i>0$. Put $P=\sum_i p_i$. For the concatenated mask u,

$$
\widehat{[Hq=y]}(u)=2^{-r}\sum_{\lambda\in\mathbb F_2^r}
 (-1)^{\lambda\cdot y}
 \prod_i \mathbb E_{z_i}(-1)^{u_i\cdot z_i+(\lambda H)_i q_i(z_i)}.
$$

These are finite sums with equal weights for a proof. No physical prior is required. Exactly one character uses all columns. It contributes an odd numerator at denominator $2^P$. Every other term misses at least one positive exponent and has even numerator after clearing this denominator. Thus **every** cell has $h=P+r$ at this mask. The bound is

$$\boxed{s\ge P+D-r.}$$

For the four recovered taps $q=a+b+c+d+bc(a+d)$, six of sixteen patterns give one. The normalized zero-frequency coefficient is $1/4$. Thus $P=2m$. The cube is over the tap patterns. There are 44 spellings with unequal multiplicities but all sixteen patterns have representatives. The priced circuit gets the four taps per site and free affine equivalents. [Native synthesis](core/sign.bristol) meets the local bound.

## Exact consequences

* Literal routed output bits or every XOR of them cost exactly $2m$.
* Execute all products of one through d basis coordinates, $1\le d\le r$. Then $D=\sum_{j=1}^d\binom rj$ by uniqueness of the multilinear form on the output cube. Products through the same order of the original rows give the identical span by multilinear substitution in both directions. Compute the local signs, form the basis by XOR, then pay once per nonsingleton product by extending a smaller product. The exact shared cost is $2m+D-r$.
* The full bank costs $2m+2^r-1-r$. All subset products, all word indicators and all Boolean answer functions have the same linear span, by Möbius inversion. Listing every function changes output length. These prices allow XOR recombination. Arbitrary injective names still obey the lower bound with their own D.
* If a **free decoder** of w bits recovers Y, then $s+w\ge P+r$. Each panel word indicator is a product of w factors $(1\pm(-1)^v)/2$. Expanding gives denominator exponent at most $s+w$ on any frequency by the same reverse gate argument. A Y cell is an ordinary integer sum of disjoint word indicators. At $w=r$ the resulting lower bound is attained here. This does not charge an unexecuted decoder for forming all joint bits.

Giving the local signs for free erases the linear row bill. Reusing the same spelling twice can cancel the terminal. Without the all-ones condition the all-sites character may be missing. The first theorem still applies whenever appropriate measured coefficients exist. A large individual scalar cost alone is insufficient.

The [December screen record](../../PROVENANCE.md) for `Shared.optimal` charges each used disjoint conjunction once, even for overlapping XOR rows. With all blocks of size at least two and the total row present, $p_i=m_i-1$ gives that price plus $D-r$ for the complete products. The older protected proof also covers arbitrary overlapping linear rows without the total row. The present argument makes no general direct-sum assumption. [S₄ and HC₄](bench/README.md) show why a denominator bound may fall short. The odd-weight S₄ block charges 31. The HC₄ denominator charges eight and a separate scalar exclusion reaches nine. The pruning and simultaneous charges here are written mathematical proofs.

## Formal boundary

[Prune.lean](Prune.lean) imports the existing independent reconstruction `Protected.lean`. [Script](prune.sh) · [dependency log](Prune.log). The kernel proof starts from a normalized `Plan`. Unmarked products are entirely unrestricted affine-operand steps. A marked step requires an actual product plus affine correction equalling a named function of the class. It retains that function instead of the product. No branch is built into this program. `prune` constructs a `Can` proof on the original inputs, with all substitutions justified only on the surviving fibre and an explicit indicator rejecting everything else. `priceFromCell` derives $P+D-r$ when the list of D marked functions separates, the initial class list has size between two and $2^r$, and every singleton costs at least $P+r-1$. `usingProtected` supplies the latter implication from an exact signed mean on the archived mix interface. The normalized-list proof applies directly to the e zero case. The linear-algebra conversion of arbitrary circuits to this plan, the optional initial affine split, the Fourier sum for H and all attainment formulas are written proofs. The contrast lemmas have [separate formal checks](contrast/README.md).
