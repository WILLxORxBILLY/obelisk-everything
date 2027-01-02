# Nested insertions and simultaneous fifth roots

`Blowup.lean` works inside the mathematical complex ratio model of
`Compact.lean`. The input is the actual closure of the configuration
embedding. No smoothing curve or bound on the depth of a collision is
part of the input. The use of complex numbers and analytic maps here is
an implementation choice after passing to that model.

## One more label

For the old finite labels let $r_{hik}=(z_i-z_h)/(z_k-z_h)$ on the
configuration locus. Use the compact encoding from `Plumbing.lean`
for a homogeneous pair $[A:B]$, including $B=0$. Repeated labels
have their defined values from the embedding, including zero in the
case of a zero denominator. Write $*$ for the new label and take
distinct old labels $a,b$. The new coordinate is $t=r_{a*b}$.
On honest configurations it prescribes

$$z_*=z_a+t(z_b-z_a).$$

For each $i\ne a$, require $r_{abi}$ finite and
$1-t r_{abi}\ne0$. These open conditions allow $t=0$.
For distinct old $h,i$ the following table gives the entire added
homogeneous data, apart from constant repeated entries.

| Triple | Homogeneous pair |
| --- | --- |
| $h * i$, $h=a$ | $[N:D]=[t r_{abi}:1]$ |
| $h * i$, $h\ne a$ | $[N:D]=[A_{hai}(1-t r_{abh}):B_{hai}]$ |
| $h i *$ | $[D:N]$ |
| $* h i$ | $[N:N-D]$ |

The already verified old pair never vanishes simultaneously. The
noncollision factor in the second row preserves this property, and
the last two rows are invertible changes of a pair. Thus all triples
are analytic as homogeneous data, even where their readings are infinite.
For a concrete failure without the factor condition take
$z_a=0,z_b=1,z_i=1+\varepsilon$ and let $\varepsilon\to0$.
At $h=b,t=1$, $B_{bai}=0$ in the limit and $1-t r_{abb}=0$.
The second row would produce $[0:0]$. Indeed $t=1+c\varepsilon$
allows different limits of $r_{b*i}$ for different $c$.
This is a mathematical check of the guard, independent of the Lean proof.

`normal`, `regular` and `allValues` establish the formulas.
`perturb` uses open product neighborhoods, the old dense smooth samples
and avoidance of a finite set in the new complex coordinate. Thus
`recipe` maps into the actual closure. `readNew`, `inverse` and
`insert` certify the two inverse maps by density. Specifically, restrict
the parameter domain to `domain` intersected with the inverse image
of `region`. On the configuration side restrict the closure to
`region` intersected with the inverse image of `domain` under the
new readout. `Recipe.Readout.chart` is the homeomorphism between these
sets. The closest-pair choice, relabeling and global coverage are separate
steps in `CoverTrees.lean`.

## Changing the anchor on the boundary

For an inside set $S$, a gauge $(a,i,k)$ has $a,i\in S$, $a\ne i$,
$k\notin S$ and all ratios $r_{aji},r_{ajk}$ for $j\in S$ and
$r_{akl}$ for $l\notin S$ finite. For another gauge $(b,j,l)$ define

$$u=(r_{aji}-r_{abi}) r_{akl}(1-r_{bal}).$$

On distinct points this is
$[(z_j-z_b)/(z_i-z_a)] [(z_k-z_a)/(z_l-z_b)]$.
By continuity the transformation $u r_{aik}=r_{bjl}$, inverse
identity and cocycle survive on the closure. In particular $u$ is a
unit even when both defining functions vanish. Cancellation of a
vanishing boundary parameter would be invalid here.

* `Gauge.transform`, `inverse` and `cocycle` in the gauge namespace
  verify the formulas. `Gauge.analytic`, `germ` and `lift` give an
  analytic unit and local fifth root on plots.
* `pairGauge` and `pairNode` identify the new two-label divisor
  with $t=0$, for either chosen anchor. `Gauge.grow` preserves each
  old reading when the new leaf follows $a$ across the old cut.
* `Named.compare` converts each named equation to any valid canonical
  frame. `simultaneous` chooses all unit roots on one neighborhood.
  Inactive labels are retained as free fifth roots of unity in
  `activeWithin`. Their independent choices are explicit in the result.

## Resolving a root graph

Let $J$ index the active edges at the chart center. Suppose each
named active reading agrees as a germ with a linear form $v_j$ on
the finite dimensional complex space $X$, and the simultaneous
map $v:X\to\mathbb C^J$ is surjective. Lean constructs a right
inverse $T$. With fifth powers taken componentwise define

$$D(x)=x+T(v(x)^5-v(x)),\qquad H(r,x)=x+T(r-v(x)).$$

The graph $r^5=v(x)$ over $U$ has chart $H$ with inverse
$x\mapsto(v(x),D(x))$ on $V=D^{-1}(U)$. The identities follow from
$vT=1$ and hold at intersections of any number of boundary components.
`lowerHol` and `raiseHol` prove ambient analyticity and `unfoldGraph`
gives the homeomorphism. `resolvedWithin` combines these with the
simultaneous change of equations, producing a homeomorphism

$$\operatorname{graph}_U(\text{canonical equations})
\simeq V\times\mu_5^{\{\text{inactive edges}\}}.$$

Both open sets contain the chosen center, and $U$ can be required to
lie inside any prescribed neighborhood. The conclusion in Lean is a
homeomorphism plus separate analytic formulas for its component
constructions. This file does not assert a global choice of roots,
a global period map, a physical realization or the braid index.

Finally the active deck operators on the split chart are
$A_a(x)=H(a\,v(x),D(x))$ for $a\in\mu_5^J$.
`deckNormal`, `deckCoarse`, `deckMul`, `deckFixed` and `deckHol`
verify the normal characters, invariance downstairs, composition,
the exact fixed locus and analyticity. In particular $A_a(x)=x$
precisely when each index has $a_j=1$ or $v_j(x)=0$. This treats
simultaneously vanishing active coordinates without dividing by them.
`deckOrbit` also identifies every fiber of $D$ with a single deck orbit.
