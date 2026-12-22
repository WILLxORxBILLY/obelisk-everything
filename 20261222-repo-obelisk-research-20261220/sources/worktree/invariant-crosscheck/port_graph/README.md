# The Anonymous Ports Theorem

**The full commutation graph of the rational projective line uniquely determines its ports, unique agreement and the normalized exchange operation, even among arbitrary models of the Obelisk port axiom.** Fixing a graph isomorphism fixes exactly one compatible bijection of the ports. Different graph isomorphisms may induce different bijections.

[Lean theorem for all rival models](Rival.lean#L137) · [Decoder](Probe.lean#L10) · [Rational construction](Rational.lean#L60) · [Anonymous record](Fibre.lean#L22) · [Proof receipts](verified.log)

The input is a simple graph. Its vertices are all distinct exchange functions for distinct port pairs. An edge says two different functions commute. Vertex names carry no information. The hidden presentation may enumerate functions in any order. It has the [Obelisk port law](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean) and three distinct ports. The theorem concerns every such presentation whose graph is isomorphic to the graph of the rational projective line. The isomorphism and the rational coordinates are used to prove correctness. Neither occurs in the decoder.

The graph is infinite. Quantifying over it is a mathematical definition. No finite observation cutoff or running time is asserted. The normalized operation S has S(a,a,c) = c by Obelisk's convention. The graph specifies the whole static operation, so any subsequent finite composition of exchanges can be evaluated on the recovered ports by substitution. No claim about a physical time evolution or P versus NP enters the proof.

## The Two Marks Theorem

For a vertex T mark X when X differs from T and they have a common neighbor. For three distinct vertices X,Y,Z run every T. Keep the triple exactly when **no T marks exactly two of them**. Declare two vertices to touch when they belong to some kept triple. These definitions use equality and adjacency only.

On the rational line the kept triples are precisely the three sides of a triangle of ports. Touch is therefore unique agreement. The proof has two parts.

1. Write [t,a] for the determinant of homogeneous coordinates. If T has endpoints t,s, give a port a the weight w(a) = [t,a][s,a]. Then T marks the pair ab precisely when w(a)w(b) is a nonzero square. To see this, move T to infinity and zero. Every neighbor is a pair r,−r whose exchange acts by r²/u. It also neighbors ab exactly when ab = r² in these coordinates. An endpoint coinciding with either end of T gives a zero determinant and rules out marking. Changing coordinates rescales the four-bracket product by a nonzero square. For sides ab,ac,bc the first two square tests multiply to the third times w(a)². This proves the positive implication in each order. [Square test](Coordinates.lean#L117)
2. In any other triple some endpoint occurs exactly once. Otherwise at most three endpoints would accommodate all six occurrences, forcing the three sides. A test marks the other two sides and misses the side containing that private endpoint. The construction below proves existence even when the obvious test degenerates. [Exposure](Rational.lean#L35)

Here is the arithmetic behind the second step. Move the private endpoint to zero and one endpoint on the other two sides to infinity. The other endpoints on those two sides take at most three nonzero finite values. Fill unused slots with distinct nonzero rationals so that a,b,c are distinct. This proof device creates no new vertex in the record. The side to miss is now {0,q}.

Use the cubic U(t) = (t−a)(t−b)(t−c), V = U′ and W = U″/2. Define

$$
 A=4UW-V^2,\qquad D=A^2,\qquad E=VA-8U^2,\qquad N=tD-8UE.
$$

Choose a test with endpoints t and s = N(t)/D(t). At each root e of U, with h=e−t, expansion gives

$$
 (t-e)(s-e)=\left(\frac{8U^2+4UVh+Ah^2}{Ah}\right)^2.
$$

For all sufficiently small nonzero t the three squares are nonzero and D is positive. Indeed D(a) and D(b) are nonzero, and N−eD cannot vanish identically since N(a)/D(a)=a and N(b)/D(b)=b. Only finitely many bad values need be avoided. [Polynomial identity](Osculation.lean) · [Exceptional cases](Separation.lean#L66)

For q at infinity we need ts negative or zero. For finite q we need ts(t−q)(s−q) negative or zero. If q is a cubic root its extra factor is positive. In these cases choose the sign of t opposite the sign of N near zero. When N(0)=0, the identity N′ = −3D + 24tUA − 12VE gives N′(0)=−3D(0)<0, so tN(t)<0 nearby. Here U(0) is nonzero and E(0)=0 forces A(0) nonzero.

For other finite q use the same sign argument with N(t)(t−q)(N(t)−qD(t)). If N(0)=0 the added factor at zero is q²D(0)>0. If N(0)=qD(0) is nonzero, choose t=0 and s=q directly. The test equals the side to miss, which by definition cannot mark itself. Strict negativity in the other cases guarantees different test endpoints. All arithmetic and the choice of a rational parameter on the required side of zero are proved in Lean.

## The Fourth Vertex Theorem

Given two touching vertices X,Y, consider all W meeting both, allowing equality. Require a fourth U distinct from X,Y,W that meets each of them. Keep W exactly when this succeeds. Collect the resulting subsets over **every** touching pair and identify equal subsets. These subsets are the recovered ports. [Definition and proof](Probe.lean)

To verify it, write X=ab and Y=ac in the hidden model. Each common meeting vertex either contains a or equals bc. A fourth vertex through a exists away from finitely many choices. The exceptional bc cannot have a fourth vertex meeting all three. A pair through a would have to include b or c as well, making it X or Y. Thus the subset consists of exactly the exchanges through a. Every port occurs, and two different ports yield different subsets.

For different recovered ports A,B there is a unique vertex F in both subsets. For a query C look for a neighbor of F in C. If there is one, return the other recovered port containing that neighbor. If there is none, return C. This uses the checked equivalence between adjacency to the pair CD and F(C)=D for distinct C,D. For A=B return C. [Operation decoder](Reconstruct.lean#L101)

For arbitrary models with three distinct ports a graph isomorphism preserves unique agreement **if and only if** it admits a unique port bijection conjugating every exchange and the whole normalized table. [General equivalence](Lift.lean#L69)

## The Rival Exclusion Theorem

A theorem about the rational model's own symmetries would leave a loophole. An entirely different model might have an isomorphic graph. Here is why this cannot alter the recovered incidence.

* Conjugating exchanges by X is a graph automorphism. Its fixed vertices are exactly X and its neighbors. On the rational graph every automorphism preserves the two-mark test and thus lifts to ports. Such a lift with this fixed set must equal X. Indeed each moved pair {p,Xp} is preserved, so the lift sends p to either p or Xp. Its fixed ports form a finite set. If it fixes p then each other fixed q makes pq a fixed vertex, so either pq=X or q=Xp. The lift agrees with X outside a finite set. Exchange preservation extends this to each remaining port by writing it as an exchange of three ports outside that set. [Cofinite argument](Action.lean) · [Rigidity](Rigidity.lean#L11)
* Therefore any graph isomorphism from a rival carries conjugation to conjugation. In every model two incident exchanges X,Y have an incident midpoint Z with ZXZ=Y, by the port law's center property. They cannot commute, and they cannot satisfy XYX=YXY. The braid equality contradicts the port sentence with both offsets sampled at Y(b), where X=ab and Y=ac. [Two consequences of the port law](Rigidity.lean#L65)
* Suppose such a pair became disjoint on the rational side. Put X at infinity and zero. Write Y={a,b}, with distinct finite nonzero endpoints. Define the order-independent rational number J(Y)=4(a+b)²/(a−b)². Its midpoint Z also avoids infinity and zero. For Z={u,v}, the endpoints of Y are (u+v)/2 and 2uv/(u+v), in either order. Substitution gives **J(Y)=(J(Z)−2)²**. Values 0,1,4 are forbidden. They imply commutation, the braid equality, or a zero endpoint, respectively. [Exact calculation](Trace.lean)
* This descent cannot continue. The reduced denominator of J(Y) is the square of that of J(Z). If the latter exceeds one it strictly decreases on passing to Z. Otherwise both are nonnegative integers. The midpoint value cannot be 2 or 3 either, since its predecessor would be 0 or 1. Thus it is at least 5 and strictly less than J(Y). Lean uses the lexicographic order of denominator and absolute numerator. [Descent](Descent.lean)
* Consequently every rival incidence maps to a rational incidence. The fourth-vertex construction is monotone in the touching relation. Each rival star therefore maps inside a rational star. Two different rival ports cannot map into the same star. Pairing both with a port mapping elsewhere would collapse two distinct exchanges. Such a port exists by surjectivity on vertices. The resulting injection acts on both endpoints of every pair and therefore reflects incidence too. [Reflection and conclusion](Rival.lean)

## The Fibre Theorem

For this graph class the exact minimum extra information is zero. [The Lean result](Fibre.lean#L36) applies Obelisk.recovery_iff_constant_on_fibres directly to arbitrary anonymous enumerations. For arbitrary models on a fixed carrier, a side record suffices exactly when each remaining equal-record pair admits a unique compatible port bijection. [Exact condition](Fibre.lean#L45)

The two-mark implication itself can fail for other graphs. In the [division-ring witness](../../forcing/consequences/Countermodel.md), the test at infinity and zero marks the sides from 1 to U and from U to (1+v)²/U while missing the third. This is a failure of a step in the rational proof. It supplies no two incompatible presentations of a single graph. The general graph problem remains open here. The division-ring construction is a written deduction. Its saved algebraic collision lemma and the independent incidence counterexample were replayed in [Lean](prior/adversaries.log).

## The Unused Diagonal Theorem

The raw function H has unused entries H(a,a,c). Replacing all of them by c in one model and a in another gives identical graphs. No bijection conjugates those two raw tables, since the identity diagonal is invariant under relabeling. For the two specified tables the exact minimum repair is one bit. The necessity and attaining decoder use Obelisk.recovery_iff_constant_on_fibres directly. [Collision and repair](Diagonal.lean#L32)

## Verification

Run `sh verify.sh` in this study with the shared Lean 4.36.0 cache. Each module is checked separately with `lean -j1 -DwarningAsError=true`. The script checks the printed dependencies against propext, Classical.choice and Quot.sound. For full replay with the sibling studies available use `sh verify.sh full`. Use `sh verify.sh receipts` to audit the saved first-pass logs without rerunning the compiler. The previous comparison and operation proofs were loaded through copies in prior, with import names disambiguated. Snapshot checks, prior fixtures, adversarial replays and the current proof receipts are separate. No Lake builds or native decisions are used.

For a fresh extraction without local object files, use `sh bootstrap.sh` to compile just the copied dependencies, the new modules and the diagram tests. This requires the read-only v7 dependency cache at the path in env.sh. [73 theorem declarations](receipt.log) were checked in 14 modules. The [diagram test](diagram.cjs) independently enumerates exact harmonic edges and derived incidences in the displayed finite samples, then checks control changes and projections at seven widths.

In the first example T has endpoints 2 and 50, A has infinity and zero, B has infinity and one, and D has infinity and two. The common neighbors P and Q have endpoints {−10,10} and {−6,8}. T shares endpoint 2 with D, so T cannot mark D even in the full graph. This single witness rejects ABD. Changing D to C={0,1} gives a third path through {10/3,10/17}. The proof over all tests is what certifies ABC. The final view uses derived unique agreement on five vertices. A, B, D and E contain infinity. C touches only A and B among those four. Spatial coordinates encode a drawing layout and carry no mathematical input.
