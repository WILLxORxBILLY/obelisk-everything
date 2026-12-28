# Six states, fifteen gaps

One target in the [earlier parity study](../IDEALS.md) is to attain the sharp lower threshold on every parity of the nonzero gaps **with one law**. Here we ask when that law could arise from independently preparing two records from the same population. The target and the preparation model are hypotheses. Neither is a rule of Obelisk.

[Study index](INDEX.md) · [Lean theorem](SixLaw.lean) · [Gap geometry](Incidence.lean) · [Native reconstruction](native/SixGaps.obl)

The six-point law follows from the conditional gap test. The original seven determine a quadratic form unsigned. Quaternionic multiplication requires a further connection between turns and signed products. [The exact group theorem](TRANSPORT.md) and [the dihedral control](SIGNS.md) locate that boundary.

## Start from the seven records

Take the [historical seven-ideal example](../../../3-studies/exchange-and-witnesses/exponential-29199/Read.md#the-seven-state-witness-and-generalization), in the coordinate order $L,R,B,C$ of [SevenIdeal.obl](../SevenIdeal.obl). XOR each row with the row `lr`, namely 1100. The difference of any two rows stays the same.

| Site | Original | Translated | Required probability under the test |
|---|---|---|---:|
| lr | 1100 | 0000 | 0 |
| r | 0100 | 1000 | 1/6 |
| l | 1000 | 0100 | 1/6 |
| empty | 0000 | 1100 | 1/6 |
| lrb | 1110 | 0010 | 1/6 |
| lrc | 1101 | 0001 | 1/6 |
| lrbc | 1111 | 0011 | 1/6 |

The centre is a possible state. It gets zero statistical mass under this particular test. The original independent fair switches put positive mass there and do not pass the test.

## Necessity and sufficiency

Take two independent draws $X,Y$ of this seven-state table, with arbitrary common probability vector $p$. Let $G=X\oplus Y$ and $C=\Pr[G=0]$. Require $C<1$. Then the conditional distribution given $G\ne0$ is uniform on the 15 nonzero words **if and only if** $p$ is the last column above.

Write $z$ for the centre mass and $a_i,b_j$ for the two triples of noncentral masses. Let $c=(1-C)/15>0$ be the required unconditioned mass at each nonzero gap.

1. Every mixed gap has just one unordered representation. Thus $2a_i b_j=c$ for every $i,j$. All six masses are positive. Holding either index fixed shows that each triple is constant, say $x$ and $y$. Equal weighting within a plane follows from the gap condition.
2. A nonzero first-axis gap comes from its endpoint and zero, or the other two points on that axis. For the other axis the argument reverses. Therefore
   $$2xy=2zx+2x^2=2zy+2y^2.$$
   Dividing gives $y=z+x$ and $x=z+y$. Hence $z=0$ and $x=y=1/6$.
3. Conversely, on six equally weighted points there are 36 equally probable ordered pairs. Six give zero. Each of the other 15 gaps occurs exactly twice. Thus $C=1/6$ and each nonzero gap has mass $1/18$, or $1/15$ after conditioning.

[SixLaw.six_iff](SixLaw.lean) works directly with the earlier `ReportParity.reportMass` on all 49 ordered pairs. `six_iff_squared` gives the equivalent equal-squared-mean condition for the 15 nonempty state parities via [TwoDraws](../TwoDraws.lean). The six-point law gives each squared mean $1/6-1/18=1/9$. After conditioning, every nonempty gap parity is odd with probability $8/15$. By the [fixed-law entropy theorem](../Uniform.lean) each then has exactly $h_2(8/15)$ bits, the sharp simultaneous bound.

Removing the positive-gap premise lets every point mass pass the unconditioned equality test. Removing independence also changes the conclusion. For example, choose a nonzero gap uniformly, then a representing unordered pair uniformly, then either order fairly. The two marginals agree, the centre now has positive probability, and the gap is still uniform. That construction illustrates the failure of necessity without independence.

## Two different ways to see the pairing

Let $D$ be the six selected points. Define $q(a,b)=a\oplus b\oplus ab$ and $Q(u,v)=q(u)\oplus q(v)$. Then $Q=1$ exactly on $D$. Write $r(g)$ for the number of unordered representations of $g$ by two **different** members of the original seven. For $g\ne0$,

$$r(g)=1+Q(g).$$

Thus the original seven-point table recovers this particular quadratic function by a multiplicity count. Its polarization is

$$B(g,h)=Q(g+h)+Q(g)+Q(h)
=\det(g_L,h_L)+\det(g_R,h_R) \quad\text{in }\mathbb F_2.$$

Now discard the centre. Each nonzero gap still identifies one edge of the complete graph on six vertices. [Six.shared](Incidence.lean) proves that $B(g,h)$ is the parity of their common endpoints. For **distinct nonzero** gaps this means

$$B(g,h)=1\quad\Longleftrightarrow\quad
\exists i,j,k\in D:\ g=i+j,\ h=i+k.$$

This requires no probability. With three independent uniform preparations the joint probability of these two gaps from one common source is $1/216$ if the edges meet, and zero if they are disjoint. In contrast, a single gap histogram after discarding the centre is constant away from zero. A second comparison sharing an expression reveals structure that the single histogram omits.

The F18 transvection $T_g(h)=h+B(g,h)g$ on gaps simply swaps the two vertex names of the edge $g$. On the six actual points it may also take a translation to perform that swap. The translation is zero precisely for the six directions with $Q(g)=1$. These are proved identities of the given tables. No contact has been scheduled, no sign has been made observable, and no group-valued dynamics has been assumed.

[What selects the quaternionic squares?](SIGNS.md) gives the turn criterion, all 16 choices of origin, an explicit dihedral control and a classification up to changes of representatives.

## How exceptional is six?

* [Dimensions](DIMENSION.md) proves that the centre disappears only at axis dimensions $(2,2)$. Without any axes assumed, the only sets with exactly one unordered pair for every nonzero gap in a positive-dimensional binary cube have sizes 2, 3 and 6 in dimensions 1, 2 and 4.
* [Unequal preparations](Different.md) classifies independent draws from two possibly different seven-site laws by hand. The collision probability then fills $[1/16,1/6]$. Only the upper endpoint forces both preparations to be the uniform six. A checked example gives all 49 ordered pairs positive mass, including after symmetrizing to equal dependent marginals.

[Affine classification and the full cube](RIGIDITY.md) recovers the two planes from any saturated seven and shows that the six-point preparation is the only possibility up to affine change of coordinates even with a support allowance of eight. A nine-point law can duplicate its entire gap histogram. [EntropyLink](EntropyLink.lean) proves the entropy equivalence on the original seven directly on conditioned ordered pairs. Every other common law with $C<1$ strictly misses the bound on some parity.

[Signed counts and symmetry](SYMMETRY.md) derives the shared-source bias $\pm1/27$. In a supplied central sign extension, invariance of squares under the full seven-point symmetry and one noncommuting pair suffice to derive both $Q$ and $B$. A separate theorem treats arbitrary central kernels under stronger hypotheses.

## When does an actual quaternion subgroup follow?

[Transport of active products](TRANSPORT.md) takes a group mapping onto the four-bit labels and tests the right turn on every lift over the six doubled directions. Under that condition a single noncommuting pair anywhere forces an embedded $Q_8$. No kernel size or central sign is postulated in this theorem. Requiring even one more nonzero direction to carry the products forces the group to be abelian of exponent dividing two. The named six are maximal by inclusion. Other choices can have ten directions.

The [native return test](native/Returns.obl) compares actual words in the quaternionic and dihedral presentations. [The proof index](INDEX.md) separates general Lean results, hand arguments, Python enumerations and native judgments.
