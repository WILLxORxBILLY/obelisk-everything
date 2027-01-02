# Analytic coverage at arbitrary nesting depth

[CoverTrees.lean](CoverTrees.lean) proves the following results in `Stable.Cover` about the actual compact anchored ratio closure `Stable.base I`. One additional, distinguished label is at infinity. The finite affine label set is $I$. The construction concerns the mathematical realization and uses the complex norm for selecting charts.

* `cover` gives every point an open chart of complex dimension `card I − 2` when at least two affine labels remain. In particular `nine` gives dimension six for eight affine labels and infinity. No ansatz on the limiting tree enters the hypothesis.
* `chartNodes` describes every edge divisor throughout a leaf insertion chart. The exceptional pair is the new coordinate hyperplane. All other nodes come from the smaller chart by pullback. `oldEquation` and `newEquation` exhibit the corresponding edges uniformly in the parameters.
* `Axes` and `cover` carry the divisor description through the entire induction. At most six nodes occur for nine labels. `transition` compares all active linear equations across different choices of chart by simultaneous holomorphic fifth-root multipliers.
* `rootCover` and `rootNine` split the actual simultaneous root graph over an open neighborhood. `finiteSheets` gives a finite family covering the compactification and represents each object up to an arrow extending to a local sheet.

## Selecting a chart at a singular configuration

For smooth distinct marks choose a closest pair $a,s$, then a closest remaining mark $b$ to $a$. Write

$$
r_{aik}=\frac{z_i-z_a}{z_k-z_a},\qquad t=r_{asb}.
$$

For every old $k\ne a$, both $|t|$ and $|r_{abk}|$ are at most one. Furthermore

$$
 |1-t r_{abk}|=\frac{|z_k-z_s|}{|z_k-z_a|}\ge\frac12 .
$$

The triangle inequality and closest-pair condition give this last estimate. The collinear triple $0,1,2$ with $(z_a,z_s,z_b)=(0,1,2)$ attains equality. Choosing only a short pair relative to its anchor can fail. For marks $0,1,1+\epsilon$ with these same roles the last expression tends to zero.

At any closure point, finiteness permits fixing the three labels on a family of smooth configurations meeting every neighborhood. The packed second coordinate of each required ratio stays at least one half. Only after establishing this positivity does `safe` pass the complex estimate to the limit. Deletion along an injection is continuous and preserves the closure by `missed`. Induction deletes $s$, applies the smaller chart, and reinserts $s$ using [Blowup.lean](Blowup.lean). In the two-label case the chart is zero-dimensional.

For homogeneous data $A,B$, write $F=\mathrm{family}(A,B)$ and let $q$ read off the chart. The precise open sets of the homeomorphism `Recipe.Readout.chart` are

$$
 U\cap F^{-1}(W)\quad\longleftrightarrow\quad
 \mathrm{base}(I)\cap (W\cap q^{-1}(U)).
$$

See `domain` and `target`. The inverse readout is analytic on every admissible plot, hence `overlap` proves analytic transitions in either direction. This argument does not claim the packed real coordinates themselves are holomorphic.

## Why no extra divisor can hide in the insertion

Let $\pi$ identify the new mark $s$ with $a$, fixing every old label. An edge is a proper subset containing at least two affine labels. Its node test uses a chosen inside anchor and asks that every inside-to-outside ratio vanish there. The theorem `node` proves equivalence with the test at all inside anchors. For a change from $a$ to $h$, the ratio is

$$
r_{hik}=\frac{r_{aik}-r_{ahk}}{1-r_{ahk}}.
$$

At the node both terms in the numerator vanish. The proof `cert` establishes finiteness and vanishing at the new anchor from this continuous expression on the dense smooth locus. It avoids assuming the new reading is finite.

If the edge contains an old $h\ne a$, set $f=1-t r_{abh}$, finite and nonzero by the chart guard. On smooth configurations

$$
 r_{hsa}=f,\qquad r_{ahs}\,t r_{abh}=1,\qquad
 r_{hsi}=f r_{hai},\qquad r_{his}=r_{hia}/f .
$$

The first two identities rule out separating $s$ from $a$ at a node with this $h$ inside. The last two transfer all required vanishing tests from the old node, including when the new mark is outside. Restricting to old labels proves the converse. Thus the edge is exactly $\pi^{-1}(D)$ for a unique old node $D$. If no such $h$ exists, the only possibility is $\{a,s\}$, characterized by $t=0$ via `Blowup.pairNode`.

## Independent equations at every depth

The inductive witness `Axes` contains a finite set $K$ of size $d=|I|-2$, an injection $D$ into the edges, and linear functionals $L_k$ on the chart space $X$. The map $y\mapsto(L_k(y))_{k\in K}$ is surjective. The two crucial assertions hold on the entire parameter domain $U$.

$$
 e\text{ is a node at }F(y)\iff
 \exists k\in K,\ e=D_k\ \wedge\ L_k(y)=0,\qquad
 L_k(y)=r_{a_k i_k b_k}(F(y)).
$$

Each named triple satisfies the adapted gauge inequalities. At insertion, `extendAxes` appends the last projection on $X\times\mathbb C$ and carries all earlier readings along first projection. The formulas `Blowup.pairGauge` and `Blowup.Gauge.grow` keep each named triple valid. The gauge is stronger than agreement on the zero set. For example replacing $L_k$ with $L_k^2$ would preserve that set while destroying the simple vanishing needed for a root coordinate. `renameAxes` handles permutations. `atMostSix` bounds the number of active nodes among the nine labels.

For two charts with a common point, let $\phi$ denote the analytic base transition obtained from `overlap`. The theorem `transition` selects jointly surjective linear coordinates for all active edges on each side and exhibits a single open neighborhood of the source point on which

$$
 M_e(\phi(y))=P_e(y)^5 L_e(y),\qquad P_e(y)\ne0.
$$

Here every $P_e$ is analytic. `compareReadings` gets the unit by comparing gauges before taking roots. This works when both sides vanish at the center. A local choice of multiplier on each overlap need not give a strict cocycle of chosen fifth roots.

## Root graph coverage

Write $H_x$ for the edges inactive at $x$, and $\mu_5=\{w\in\mathbb C:w^5=1\}$. For **every valid patch** $i$ at $x$, `At.root` constructs an ambient open $T\ni x$ inside the patch and a nonempty open $V$ in a $d$-dimensional complex space, with a homeomorphism

$$
 \{(y,s):y\in T\cap\mathrm{base}(I),\ s_e^5=t_{i,e}(y)\ \forall e\}
 \ \simeq\ V\times \mu_5^{H_x}.
$$

The proof applies `Blowup.resolvedWithin` to the active independent readings and transports the result to the original graph via `graphChart`. The latter sends $(y,s)$ to $(s,q(y))$, shrinking inside the actual parameter domain and valid patch. `discreteInactive` proves the factor is discrete and `finiteInactive` proves finiteness. These choices describe sheets of the root equations. At a zero root the automorphism multiplier is retained by the arrow definition in [Atlas.lean](Atlas.lean).

`finiteTiles` uses compactness to extract a finite family of these neighborhoods covering the base. `finitePresentation` relates each object to a representative in one of the selected graphs. `finiteSheets` applies [Incidence.lean](Incidence.lean) to extend such an arrow to a local sheet. Compactness is used for existence and gives no practical count of the charts.

The graph splitting is formalized as a homeomorphism. The active equation comparisons are analytic on source neighborhoods. The file does not bundle all split homeomorphisms with an analytic groupoid compatibility proof, identify the moduli functor, or construct a period line.

## Replay

Build `Blowup` and `PairChart` first with their dependencies, then run `lean -DwarningAsError=true CoverTrees.lean` in the same Lean environment. The file prints 33 axiom checks. Each uses only `propext`, `Classical.choice` and `Quot.sound`.
