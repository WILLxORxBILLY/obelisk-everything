# What the unsigned data can determine

## Signs of actual counts

Use the [intrinsic polar form](RIGIDITY.md) to label the fifteen nonconstant parity questions by $\chi_g(x)=(-1)^{B(g,x)}$. This is just an indexing of the full dual, since $B$ is nondegenerate. On the six points $D$, measured from origin $o$ relative to the seven-point centre, put

$$S_o(g)=\sum_{x\in D}\chi_g(x+o).$$

At zero this is six. At nonzero $g$, each punctured plane contributes three if the question vanishes on the plane and minus one otherwise, before translation. Translation multiplies the result by $\chi_g(o)$. Hence

$$S_o(g)=-2(-1)^{Q_o(g)},\qquad Q_o(g)=Q(g)+B(o,g)\quad(g\ne0).$$

Thus four yes versus two no, or the reverse, already encodes the selected square **bit** with a fixed convention. At the original centre it is one for a positive sum. At another origin a different refinement emerges. The numbers here are signed counts. Giving them the role of squares in a group would require an identification.

One gap squares each normalized mean, losing these signs. For three independent uniform draws $X,Y,Z$ with repeats, set $G=X+Y$, $H=X+Z$. For distinct nonzero question labels $g,h$,

$$\mathbb E[\chi_g(G)\chi_h(H)] =
\frac{S_o(g)S_o(h)S_o(g+h)}{216}
=-\frac{(-1)^{B(g,h)}}{27}.$$

This is independent of the origin. [Phase](Phase.lean) verifies the integral factorization and the rational bias on all 216 ordered triples. This is the character version of [common endpoints](Incidence.lean).

There is also an origin-free uniqueness statement by hand. Every possible pair of reported gaps is unchanged by translating all three states. Conversely, when two probability laws have the same joint gap law and no vanishing parity means, their Fourier means agree up to translation. Setting one question to zero gives equality of the squares. The ratios $r_g$ of the means are signs and the triple products give $r_g r_h r_{g+h}=1$. Thus $r$ is a character on the dual, hence evaluation at one translation. Inversion proves the claim. This distinguishes the six- and nine-point laws in [the census](RIGIDITY.md), which agree on the entire one-gap distribution. It still cannot restore a discarded centre.

## One central sign, no prescribed commutator

Take a normalized associative sign cocycle $b$ on the four-bit XOR group. Assume no formula for its commutator $K(x,y)=b(x,y)+b(y,x)$. Test just whether $f(x)=b(x,x)$ is invariant under every invertible linear relabeling preserving the six doubled directions. Such invariance would hold if every relabeling lifted to a group automorphism preserving the central sign.

**Dichotomy.** Either $f=0,K=0$, or $f=Q,K=B$. Consequently, if at least one pair fails to commute, this test forces the quaternionic squares on both planes and fixes the whole multiplication up to representative signs.

* The cocycle identities give $f(x+y)=f(x)+f(y)+K(x,y)$ and additivity of $K$ in each slot.
* The relabelings include independent permutations of each triple and interchange of the two triples. There are only three orbits, zero, the six axial directions and the nine mixed ones. Write $\alpha,\beta$ for the two nonzero-orbit square values.
* For $x,y$ nonzero on opposite axes, $K(x,y)=\beta+\alpha+\alpha=\beta$. A linear function on a binary plane taking the same value at all three nonzero vectors must vanish. Thus $\beta=0$, leaving only $\alpha$. Polarization gives the asserted dichotomy.

[Natural](Natural.lean) verifies this without prescribing $B$ in the cocycle hypotheses. The last step uses [Gauge](Gauge.lean). In the trivial case all elements commute and square to one, so a basis gives a splitting. Both alternatives exist. In the noncommuting case the symmetry applies to the **class** of multiplication tables. No single table can itself stay unchanged under all relabelings. Swapping two axial directions while preserving the table would make their two products equal. This contradicts the derived commutator. A change of representatives is genuinely needed.

## A larger central kernel

Even the size of the kernel can be left open under a stronger symmetry hypothesis. This is a conditional group calculation. Suppose $E$ surjects onto the label group with **central** kernel $A$, every linear symmetry above lifts to an automorphism fixing $A$ **pointwise**, and $E$ is nonabelian.

Commutators are independent of lifts and biadditive, since they are central. Each has order dividing two, since every square belongs to $A$. The preceding orbit argument for cross-plane pairs forces all such commutators to vanish. Symmetry makes every same-plane commutator of distinct nonzero labels one common $t\in A$. Noncommutation implies $t\ne1$.

On either plane take lifts $x,y$ of independent labels. Lift the relabelings taking the first label to the sum, and the second to the sum. The two images have the form $xyc,xyd$ with $c,d\in A$. Since the squares are fixed pointwise,

$$x^2=(xyc)^2,\qquad y^2=(xyd)^2,\qquad (xy)^2=t x^2 y^2.$$

Thus $(xd)^2=(yc)^2=((xd)(yc))^2=t$ and $(xd)(yc)=t(yc)(xd)$. [Arbitrary](Arbitrary.lean) proves this normalization from two automorphisms in any group. The following structural conclusion uses a hand argument. The adjusted lifts from both planes generate a subgroup $H$ isomorphic to $Q_8\circ Q_8$. Indeed they commute across planes and can be collected in fixed order with exponents zero or one and a single factor $1$ or $t$. Their 16 images distinguish all the words up to that factor, which is nontrivial. Hence $|H|=32$, $H\cap A=\langle t\rangle$ and $E=AH$. The whole extension can be larger, for example by adjoining independent central factors.

The hypothesis is realizable. On each $Q_8$, permute $i,j,k$ and multiply all three images by the sign of the permutation. This preserves their multiplication and fixes $-1$. These actions and factor exchange descend to the central product. Every label symmetry permutes the two triples and their members, so all lift. This last construction is by hand.

Pointwise fixing matters. For independent kernel signs take $Q_8\times Q_8$. Exchange of factors then exchanges their two signs, allowing two distinct commutators. Dropping noncommutation admits the plain binary group. The original repeated-gap counts by themselves require none of these extension hypotheses.
