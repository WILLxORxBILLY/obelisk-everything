# Can one five-point realization survive every extension?

[PairFold 14 §B](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ffec601215d79d32e91393a13a71b52cb56604c/new/paper-frontier/14/Orders.md) · [15 §A](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ffec601215d79d32e91393a13a71b52cb56604c/new/paper-frontier/15/Closure.md) · [15 §C](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ffec601215d79d32e91393a13a71b52cb56604c/new/paper-frontier/15/Completions.md) · [Native tests](experiment.py) · [Receipts](evidence.json)

PairFold 15 tests a common reversible rule for *relative face signs*. Its all-minus table is possible on the eight-letter panel with an internal controller. Here we ask for more. Require a single family of anticommuting endpoint involutions whose **ordered products**, and therefore quarter-turns, realize the calibrated edge actions. One of the very same panels fails, although each pair of proposed additions passes.

## A conditional algebraic theorem

Use the nondegenerate binary chart with rows from [six](pins/Return6.obl) or [eight](pins/Return8.obl). In the rational linear word algebra take $G_xG_y=(-1)^{L(x)\cdot y}G_{x+y}$, where $L(e_i)=e_i+\sum_{j<i} B(e_i,e_j)e_j$. Thus $q(x)=L(x)\cdot x$ and $G_x^2=(-1)^{q(x)}$. We allow real coefficients too. These are additional signed and additive operations. All statements concern this full algebra unless indicated otherwise.

Let W be the rank-four parent span. The five axes $H_i=G_{h_i}$ use the following lists in order.

| Chart | $h_i$ | $\Omega=H_0H_1H_2H_3H_4$ |
|---|---|---|
| Six | 48,29,61,26,10 | $-1$ |
| Eight | 96,132,164,131,195 | $+1$ |

Every $H_i$ squares to one, distinct axes anticommute, and their degrees sum to zero. Every pair product $C=H_iH_j$ squares to minus one. Thus $(1+C)^{-1}=(1-C)/2$. Conjugation by $1+C$ sends $(H_i,H_j)$ to $(-H_j,H_i)$ and fixes the three other axes. Its square acts by conjugation by C. This is an algebraic quarter-turn. No normalization of a state vector is needed.

Choose mutually hitting new residuals $z\in W^\perp$ from [the chart](pins/data.json), with $q(z)=1$. Their edge grades to old points are $h_i+z$. Require the old oriented pair products $H_iH_j$, the new products $-H_iG_z$ and $-G_zG_w$ in the indicated order. These signs fix a convention. Negating all new endpoints changes the cross convention to plus.

**Theorem.** There is one family $T_i,T_z$ of anticommuting involutions realizing these products if and only if

$$
\exists v\in W^\perp:\qquad q(v)=0,\qquad B(v,z)=1\quad\text{for every addition}.
$$

This holds even when arbitrary linear combinations in the rational or real word algebra are permitted as endpoints. The product condition itself is equivalent to preserving the corresponding oriented quarter-turn **adjoints on the full word algebra**. Indeed its center consists of scalars since conjugation by a hitting word flips each nonzero component. Equality of two such adjoints implies $1+C'=\lambda(1+C)$ with $\lambda\ne0$. Since $C'^2=C^2=-1$ the C coefficient $2\lambda(\lambda-1)$ in the square must vanish. Thus $C'=C$. A restriction to grade responses would lose this implication.

*Proof.* The old products imply that $T_i H_i=G$ is independent of i, by multiplying $T_iT_j=H_iH_j$ on the left by $T_i$ and on the right by $H_j$. Every $H_i$ conjugates G to its inverse since $T_i^2=1$. Hence G commutes with all even products. Each $H_i$ itself is a signed product of four other axes by the scalar volume relation. Consequently G commutes with each $H_i$ and $G^2=1$. The cross equations now require $T_z=-GG_z=G_zG$, where anticommutation of G with $G_z$ follows by squaring $-GG_z$. Conversely these relations on G give all products, squares and commutations by substitution.

Write $G=\sum_v c_vG_v$. The commuting and anticommuting requirements restrict its support to $v\perp W$ with $B(v,z)=1$ for all additions. The identity coefficient of $G^2$ is $\sum_v(-1)^{q(v)} c_v^2=1$, so at least one such degree has $q(v)=0$. Conversely a single $G_v$ at such a degree works. This proves the claim. Over complex coefficients the same support condition without $q(v)=0$ suffices and is necessary, since an odd square can be corrected by a scalar square root of minus one. The triangle obstruction below survives either choice.

A fixed actual $H_i$ already forces $G=1$, as does the old signed volume since $\prod_i T_i=\Omega G$. Any one additional endpoint is then impossible. In contrast all old even words including every old oriented quarter-turn and its actual inverse agree exactly for all solutions. The distinction is visible to an odd word. It cannot be learned by repeating the even operations.

## A sharp failure and repair on the actual panel

* Six gives $z=4$ and exactly two eligible degrees 40,44. Compare [locked](Locked.obl) to [40](Six40.obl) and [44](Six44.obl).
* Eight gives five nonzero singular residual axes $A=(55,86,105,231,239)$ in $W^\perp$. They hit pairwise. Every odd residual is an edge $a+b$ between two members of A, so $B(v,a+b)=1$ precisely when the singular candidate v is one endpoint. Each full four-star therefore requires its unique centre v, with $G=\pm G_v$ even for unrestricted real combinations. Full availability of the four-star *after* announcement does not authorize rewriting a previously measured endpoint.
* The early U8 panel requires $97,216,185$ from the three edges on $55,86,239$. The three pairwise witnesses are 55,86,239 in lexicographic pair order. The sum of all three residuals is zero, contradicting three simultaneous ones. Across all subsets of mutually hitting additions the numbers passing are 10/10, 30/30, 20/30 and 5/5 in sizes one through four. Three is minimal for a pairwise-satisfiable failure here. [Triangle](Triangle.obl) exhibits the failed last addition after the first two.
* A stronger no-go survives alternate central signs and ungraded unital extensions preserving the old pair words. The product of four disjoint calibrated edge products covering the eight letters has total degree zero and is a nonzero central scalar. The product of eight pairwise anticommuting invertibles anticommutes with each factor. These statements contradict one another in characteristic different from two.
* [Repair](Repair.obl) appends a **supplied** orthogonal hyperbolic plane with singular r = 256 and t = 512 pairing to one. Replace the third residual by $185+r$ and choose $v=55+t$. These satisfy the criterion and retain the projected edge grades. Exactly seven of the 28 full edge grades change. In a split enlargement with original components fixed on projection, added endpoint offsets cannot all be equal by the volume obstruction. Edge differences change precisely across offset classes. Every nonconstant partition of eight has at least seven cross pairs, attained here. A positive nonsingular alternating enlargement requires at least two added dimensions. This is an exact repair price for that changed service. Keeping all literal edge products fixed precludes a repair of this kind.

## The derived geometry of the available references

On rank eight, use the real linear word algebra and the inverse-word adjoint $G_x^*=G_x^{-1}$. These two choices are explicit. Self-adjoint endpoints impose $G^*=G$ from $T_i=H_i G$. The commutant of the old axes has basis precisely the sixteen residual words. Its self-adjoint part has basis 1 and the five singular words $G_a$ with $a\in A$. They anticommute pairwise. Thus
$$
G=c1+\sum_a r_aG_a,\qquad G^2=1
\iff c^2+\sum_a r_a^2=1,\qquad cr_a=0\ \text{for every }a.
$$
This gives two isolated choices and a four-sphere. Rational coefficients give its rational points. A single added residual edge selects its exact coordinate circle on this sphere. Two incident additions select the two opposite points at their intersection. The three circles of the U8 triangle meet pairwise but have empty triple intersection. No choice of superposition of the five residual grades fixes the failure.

The same example detects a real composition defect. Both W and its perpendicular have six self-adjoint and ten skew basis words. They commute across the decomposition. Each global word is a unique product up to a sign. The global self-adjoint dimension is therefore $6^2+10^2=136$ and local self-adjoint products only span 36. For any skew word in each part, their product K is self-adjoint and squares to one. The functionals $X\mapsto\tau((1\pm K)X)$ with identity-coefficient trace have unit weight and are positive on squares by $1\pm K=(1\pm K)^*(1\pm K)/2$. They agree on every separate product effect and take opposite values on K. The 100 choices of K are independent directions. Supplying a **common** scalar $j^*=-j, j^2=-1$ and complexifying both parts turns each skew factor into a self-adjoint one after multiplication by j, so local products span all 256 Hermitian directions. Availability of those extra local effects and actual joint tests is separate from their algebraic existence.

## What an actual reference would have to separate

Restrict the old chart to common *homogeneous* shifts $G=\pm G_v$ and allow all five future stars or no shift. The old even products cannot distinguish any of the twelve settings. A volume **grade** probe gives $B(v,x)$ by comparing ordered products against a delivered word $G_x$. The six shifts $0,55,86,105,231,239$ have all fifteen nonzero differences of $W^\perp$, so a fixed binary linear panel needs four probes. Grades $1,2,8,16$ attain this. An adaptive strategy first probes 1. On a hit use 16, otherwise use 2 and 8. Six possible values require worst depth at least three, exactly attained. Restricting to the original W as probes gives no information. The residual overall sign is still independent. Within this probe menu plus an independent calibrated sign reading, exact signed volume costs five fixed or four adaptive readings. [Panel](Panel.obl) tests the literal commutators and unresolved sign. Compare [Star55](Star55.obl) and [Tilt](Tilt.obl) to see that even the full chart's pair words agree under simultaneous negation.

These prices are conditional on access to delivered volume and probe words. A decoder cannot acquire them from the old even trace. A detached signed answer need not refer to the same physical resident or occurrence.

## Checking the boundary

Run `B=/absolute/path/to/obelisk-lang bash verify.sh` here. With the pinned Git objects present use `CHECK_REFS=1` as well. The [input digests](pins.sha256) protect the local copies of [data](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ffec601215d79d32e91393a13a71b52cb56604c/new/paper-frontier/15/data.json), [six](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ffec601215d79d32e91393a13a71b52cb56604c/new/paper-frontier/15/6/Return6.obl) and [eight](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ffec601215d79d32e91393a13a71b52cb56604c/new/paper-frontier/15/8/Return8.obl). The runner reads the published basis tables and parent lists. It does not replay the earlier resident passes.

Fourteen new model files and 110 individual verdict reversals check every computed word, bit and profile against a separate binary evaluator, including source hashes and exact failure indices. Each of thirteen chart files issues eight turns for the two orders and both reversals of a selected square. The emitted signs check each of four term comparisons in its parent sums. In negative controls even a passing grade return can have a failed signed panel. The literal section is an input implemented by `word`, products, inverses and signs by `enact`. The additive quarter-turn argument and the unrestricted-algebra necessity proof are written mathematics. No native sum gate, physical preparation, operational probability or event is asserted.
