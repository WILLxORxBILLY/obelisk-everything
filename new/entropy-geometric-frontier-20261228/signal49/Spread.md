# Nine labels now, 135 on the next question

## When can a record replace calibration?

Keep the [hidden set H](Fusion.md), the [positive angular family](Acquisition.md), certain acceptance on target and the false cap $1/100$. The following is a different resource from a message about h. Install a deterministic grade label on **each** side, computed independently on the two grades by the same map. Both grades belong to H. Compare labels before the terminal test. Reject a mismatch. Within a class every ordered pair is allowed. Give the receiver the class, the late target and t matched extra copies, with no other information about h or the data grade. All h are possible for every pair. Only the return test is required. This can use existing classical grade access before encoding. Access to a coherent state alone does not grant such a label.

**Exact dichotomy.** With $0\le t\le172$, every class must be pairwise silent. This suffices already at $t=0$. At 173 copies no label is needed. Indeed within a class, a charged difference d yields the same [symmetric-subspace lower bound](Acquisition.md) even for that single d. Fix the target of the pair. All true h for that target still force the full true subspace. The extremizer w exists for this very d. Conversely, if all differences are singular use the blind projector within classes. No classical probabilities were used to choose classes.

Silence means $B(x,y)=0$, equivalently $q(x+y)=0$ here. The span of every safe class is totally singular, by polarization. Conversely every subset of such a space works. This characterization is necessary even if a different measurement is chosen for every label and every late target. At the miss allowance of [Acquisition](Acquisition.md) all labels can be dropped without copies. The jump concerns exact support.

## The price on the actual masks

A totally singular space has dimension at most four by nondegeneracy. At most 12 of its elements are hidden. To see this restrict the charge of the first four-space to it. A linear term on the polar radical gives half ones. Otherwise it descends to a nondegenerate form of dimension $2j$. The square of its character sum is $2^{2j}$ by summing against translates, so for positive j the fraction of ones is at most $3/4$. Rank zero with no linear term gives zero. This uses the same restriction as [Integration 30.4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d036dad8afb9944289a24bdedf3a3c022712078/new/integration/report-30/04-calibration.md), which counts fixed relative signs. Here a thirteenth hidden grade forces **173 matched copies** within that class under the stated calibration contract.

Hence at least nine labels are necessary. The following nine bases generate totally singular four-spaces with pairwise trivial intersection, checked directly by [binary sums](panels.py).

~~~text
 96 102 105 144       74  88 107 135       60  66 106 131
 24  65 109 130       25  75 100 133       26  79  98 147
 28  57  70 132       30  56  67 145       31  59  72 129
~~~

Their $9\cdot15=135$ nonzero vectors partition **all** nonzero singular grades S. The hidden slices have five sizes 12 and four sizes 10. Thus nine is exact on H and S. The latter also follows from the point bound $135/15$. This is an orthogonal spread. The construction is a certificate on the historical basis. Computing its address can use the eight comparison bits, inverse chart and a stored table of 256 four-bit entries including invalid codes. The price in labels does not promise a four-query implementation.

### Restrict the readout itself

For fixed linear queries on H let K be their common kernel. Safety is equivalent to K totally singular since $H+H=V$. Thus exactly four independent unrestricted comparisons suffice, using a singular four-space as its own annihilator. They give 16 attained outputs. [Enumeration](panels.log) checks all 270 such kernels by extending every singular space one vector at a time. Even at higher rank there are at least 16 attained outputs, since a singular kernel extends to a maximal one.

With **only charged comparison actors**, exactly six fixed binary readings are necessary. Generally in split dimension $2m$ whenever the input differences exhaust V, a safe fixed charged bank requires rank at least $m+2$, for $m\ge2$, and this suffices. Indeed its span must equal $K^\perp$. Modulo K the nonsingular quotient is split of dimension $2(m-\dim K)$, by splitting off a hyperbolic pair through each kernel basis vector. At quotient dimension zero there are no charged vectors. At two only one of the three nonzero vectors is charged. Neither generates the required space. In split dimension at least four every singular basis vector is the difference of two charged vectors by adding a charged vector on another hyperbolic pair. Differences of charged lifts also generate K. Take a singular kernel of dimension $m-2$.

On this chart six readers can be prepared in **exactly three** binary productions starting at the eight. Keep $1,8,32,64,128$ and produce $3,7,23$ by adding $2,4,16$ in order to 1, using 23 as the sixth reader. The omitted leaves are mutually silent. Since $J^2=I$, the omitted dual rows $J_i$ are charged with those same mutual comparisons. The kernel comprises their even sums, all singular. Every source must appear in some dependency, else its charged dual row is invisible. With at most two binary gates and six outputs covering eight leaves, the dependency graph must be six disjoint trees with exactly two gates, by the edge count. At the first hit two leaves occur together in just one output. Their dual sum is invisible and charged because the pair hits. This contradicts safety. All claims concern fixed queries, without adaptive lower bounds or free branching.

## The one-step collapse of compression

Let any safe address R be defined on S. For every charged actor a, the turn $T_a x=x+B(a,x)a$ stays in S and
$$
       B(a,x)=[R(T_a x)\ne R(x)].
$$
A miss fixes the grade. On a hit the difference is a, which cannot be internal to a safe class. Thus the present address and its possible next addresses under **just the eight original actors** determine every basis comparison and hence the grade. Consequently any reusable refinement predicting even these one-step addresses has exactly 135 classes. Eight fixed bits suffice and are necessary. Relative to the spread address alone, 15 possibilities remain per class, costing four further fixed-length bits given the address. Four independent restricted basis comparisons suffice per class, selected by ordinary elimination on its four-space. For initial H only, the refinement separates 100, requiring seven bits for the initial grade. Full future service reaches S since the eight turns are transitive there. [Orbit replay](panels.py) checks this and the single refinement $9\to135$. [Lean](lean/Section.lean) proves the general implication from hit separation and miss identity.

A single executed move with its old and new address reveals **one** comparison. Eight counterfactual successors cost access to copies or restored input, or instead read eight comparisons directly. Two synchronous turns on both grades preserve their difference charge, so a permanently bound pair can retain its earlier safety verdict. Independent later queries create the stronger cost. This explains how 4-bit routing, a 6-reader charged test, 8-bit reusable storage and 173-copy calibration can all be exact for different interfaces on the same incidence.
