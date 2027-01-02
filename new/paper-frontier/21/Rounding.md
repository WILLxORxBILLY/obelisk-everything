# A · Removing the first continuum

## Theorem 21.1

For any real orthogonal four-dimensional solution to [the six mounted charts](../17/Construction.md), on charge zero one quaternion slot can be replaced throughout by signed quaternion units with two bits of tag per actor. The other slot can stay unchanged. All square signs are preserved. For [the 254 records](../20/Stripe.md), choose a slot having the length character on a two-element side as in [19.1](../19/Axis.md). That slot admits the replacement. This is an existence reduction. The original maps need not be conjugate to the replacements.

The obstruction below concerns division by four in an **integer** matrix. A successful mod-two computation on square angles alone would be inadequate. This is a computer-assisted argument.

## Source and reduction

Use [orientation](../18/Spin.md), [the product classification](../18/Product.md), [19.1](../19/Axis.md) and [the rank-two exclusion](../20/Exclusion.md). At a hit the charge change is $Q(a)+B(t,a)=0$. The grade orders of two commissioned actors agree at the endpoint. In the signed contract their maps differ by minus on every input. A common invertible continuation keeps this difference. Nine legal comparisons therefore make two linked triangle returns anticommute.

The only relevant choices are as follows.

* For ranks one and one, the cross tensors share length on one side. Each slot has a two-element side. This side has surface zero. They must be opposite sides by complementarity. Choose the slot in which the shared side has the two-element action. The other side in that slot has surface one.
* For ranks one and zero take the nonzero tensor. Both its factors are length. Choose a two-element side. The opposite surface in the same slot can be zero or one.

Call the chosen side fixed. In suitable vertex frames its triangles are the half turn about the transported line. Write lifts on active edges in the chosen slot in path order as
$$e^{i\pi x_e}j^{d_e}.$$
The orientation bit $d$ has zero periods on the fixed side. On the other side it is the nonzero character paired with length. Its ten triangle values are the sums of edge labels on triples of five letters. The first six determine the rest. The permitted letter permutations give 15 cases with fixed core and 6 with fixed residual, including the all-one case in each. The mask on the other side is the actual axis orientation, since conjugation of the fixed imaginary unit by an opposite return gives precisely the lifted commutator.

By [19's actor rank check](../19/axis.py) and [the direct check](matrix.py) every flat binary column modulo vertex differences has a unique representative on the 70 actors vanishing on both four-edge stars. Indeed there are 62 periods, actor columns off the stars span modulo vertex columns, and the eight stars form a grade basis. All actor representatives of one class differ by a grade-linear mask. The seven dead edges are omitted everywhere. Choose the orientation frame to realize this actor representative for $d$.

## The exact threshold

Let $A_d$ be the face by edge matrix. When the running bit is $p$, a forward edge contributes $(-1)^p$ before adding its bit. A backward edge contributes $-(-1)^p$ after adding its bit. The signed lift condition is
$$ A_dx=r\pmod{2} $$
for an integer column $r$, including the powers of $j$. Changes of angular coordinates at vertices allow a spanning tree to be set to zero.

**Lemma.** For every feasible integer right side to admit a solution with $2x$ integral it is necessary and sufficient that no nonzero Smith invariant of $A_d$ be divisible by four. After [19's three-side elimination](../19/schedule.py) the remaining 62-column matrix $M$ is even. The criterion is exactly
$$\operatorname{rank}_{\mathbb Q}(M/2)=\operatorname{rank}_{\mathbb F_2}(M/2\bmod 2).$$

Indeed row and column operations invertible over the integers preserve the question. A nonzero Smith entry maps the circle onto itself and maps the four half-integer classes to a set containing 1 exactly when that entry is nonzero modulo four. The scalar equation $4x=1$ is the sharp failure. Each three-side elimination uses a unit pivot. The remaining entries are even since the free columns already account for all 62 binary degrees of freedom. Eliminating tree columns loses no constraint, as every edge column can be changed by a twisted vertex gradient to vanish on that tree, over the integers too. The gradient vanishes around each face by flatness of $d$.

In particular we need only show that **every flat binary class lifting to a twisted solution modulo four lifts over the integers**. On a Smith entry divisible by four the binary one would lift modulo four and fail integrally. Odd entries or twice odd entries require a zero bit. Free entries always lift.

## A small search for a possible failure

Let $l$ be a binary class with a mod-four lift. Make it an actor column in star gauge, subtracting a twisted vertex gradient if needed. Try $l+2b$ modulo four. On a square of actors $x,y$, write $s_x,s_y$ for same-direction occurrence flags relative to increasing grade. Dividing the even row by two gives the condition

$$\sum_{e\in f} b_e=d_x l_y+d_y l_x+
 s_x(1+d_x)l_x+s_y(1+d_y)l_y\pmod 2.$$

For instance the two $x$ coefficients contribute one after division exactly if they agree. Their sign comparison is $d_y+s_x(1+d_x)$. The analogous comparison for $y$ gives the formula. [space.py](space.py) eliminates $b$ first with off-diagonal products and diagonal terms formal. The extra constant bit retained in the code is ignored. The resulting system has rank 802. Of these rows 737 independent ones are generated by
$$d(a)l(b)+d(b)l(a)=0$$
on linked triangle pairs. This is checked by combined row rank. Equivalently two nonzero two-bit names on a link must agree. [torsion.py](torsion.py) uses these simple implications plus the 65 remaining rows.

Two sources of integral lifts let us remove large subspaces without branching.

1. The bit $d$ lifts to the integer column $d$ since $j$ reverses the axis. Its signed sum telescopes as the difference of two prefix bits, also on reversed edges.
2. For a single actor $x$ try values $+1,-1$ on its occurrences and zero elsewhere. To cancel across a square the two signs must differ by the bit $d_y+s_x(1+d_x)$. Propagate from each component root. The resulting affine cycle conditions are sufficient for an integral lift of that actor indicator. The procedure allows disconnected occurrence graphs.

Suppose a failure exists. Adding $d$ lets us set $l$ zero at the first root triangle of opposite period one. That triangle reads just one nonstar coordinate. Then remove every liftable nonstar singleton present in $l$. This cannot turn on the chosen coordinate. For **both** $l$ and $l+d$, every one of the 256 grade masks must leave some supported actor without the singleton certificate. Otherwise the class lifts, by adding the individual integer columns and a vertex gradient. The Boolean test needs just the forward implication from successful cycles to certified status. This relaxation retains every failure.

Finally all triangles of period zero have commuting lifts in this projection. At one grade any two linked ones therefore anticommute in the other lift. Their imaginary directions would have to be perpendicular by quaternion multiplication. Isolates can use arbitrary lines. We reject impossible subsets using [18's common-perpendicular recursion](../18/Local.md). Every template is checked for a common grade and a complete branching contradiction before applying the 1,440 verified symmetries. With fixed core we may lexicographically sort the five rows of ten mixed orientation bits, as all core pair bits vanish. This operation precedes the normalization of $l$.

## Closing all 21 cases

[Left](left.log) and [right](right.log) are exhaustive SAT runs. Each test line gives the case and 70 digits $l+2d$ in increasing actor order. A cut line proves an additional impossible subset. Otherwise the exact orientation is sent to the integer test and all remaining $l$ at that orientation can be skipped. A tested orientation can recur before a cut, so the matrix check explicitly verifies uniqueness in this run. Each case ends in UNSAT.

For the 4,009 listed assignments [matrix.py](matrix.py) rechecks the tree and each pivot of the pinned recovery recipe. [rank.cpp](rank.cpp) sets a unit vector on each seed, then solves 2,317 faces in order over the integers and checks all 11,950 faces. With ten waves the coefficients on the propagated edges are bounded by $3^{10}$. It selects independent rows of $M/2$ modulo two. Exact elimination on those rows computes one rational null vector for every free coordinate by clearing the pivot denominators. The free coordinates make the vectors independent. The code checks every dot product on the **full** matrix. All reduced entries and kernel coefficients are bounded by $10^7$ with larger intermediates in signed 64-bit arithmetic. A failure returns a negative code and invalidates the replay.

| Common rank | 55 | 56 | 57 | 58 | 59 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| [Orientations](ranks.log) | 3 | 4 | 18 | 26 | 116 | 3,842 |

Thus every potential failure has been excluded. No assumption of generic rank, angle tolerance or small denominator enters the test. Take a half-integral solution for the **actual** right side. The resulting lifts are signed quaternion units. Their two projected bits are flat and can be put in actor gauge by vertex changes in the four-group. Independent edge signs in this slot can be transferred to the other lift. This proves the theorem. For the length side the triangle tag is still the fixed unit, since its orientation bit is zero and its pairing with some opposite triangle is one. Both product surfaces survive.

The integer criterion and the spin cover are standard mathematics. The particular normalization, exhaustive obstruction calculation and consequence here concern the commissioned six-chart system. The finite search is exponential in general. This gives no cost-free physical orientation reference.
