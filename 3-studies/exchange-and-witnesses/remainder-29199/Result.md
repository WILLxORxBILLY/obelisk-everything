# What determines an elementary change?

[Explore the four orders](index.html) · [Lean](Probe.lean) · [axioms](lean.log) · [finite tests](test.log) · [program](verify.py)

## Starting point and record

The [Dec 11 turns](../axiom-backend/EVIDENCE.md) say “1. positivity exists” and separately “the dualities emerge”. [Alternatives](../axiom-backend/Alternatives.lean) gets two occupancy answers given a world and its predicate universe. In the reading of positivity as Nonempty, the one-element world has no distinct second element. Even on two elements the same positivity supports both OR and XOR with zero identity, symmetry and associativity. Duplicate insensitivity differs. Positivity does not select between them.

A single positivity test applied to already admitted alternatives gives Nonempty(A+B) iff Nonempty(A) or Nonempty(B). Applied to already admitted pairs it gives Nonempty(A×B) iff both are nonempty. These two input constructions are extra. The [D5](../../../ArkenOS/qntm-oblsk/obelisk/spec/D5/text.md) cost model charges one product on independent bits. [Both.obl](Both.obl) certifies the joint answer costs exactly one, since OR = XOR xor AND. XOR and constants alone have even parity across four cases, AND has odd parity. If a single public OR answer is the record, (1,0) and (1,1) collide. Knowing the whole law is different from knowing a single output.

The [earlier proof](../common-29199/Probe.lean) forced max on a chain given an idle element, symmetry, idempotence and monotonicity. The [microscopic implementation](../common-29199/paths.py) supplied unit edits and filtered them by changed reading. [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) defines state by all admitted future observations and explicitly leaves enactment open.

## One supplied table

Take a finite set L with an associative, commutative, idempotent operation U and identity 0. Define x≤z iff U(x,z)=z. Idempotence gives reflexivity, symmetry gives antisymmetry of this order, associativity gives transitivity and the least-upper-bound law. The identity gives bottom. Common lower bounds of a,b include bottom and are closed under U, so folding all of them produces their greatest member I. Thus U alone determines the meet, with no second gate table. Conversely on an existing lattice monotonicity, retaining both inputs and idempotence force U by comparison with the duplicate of the least upper bound.

Every such table has a faithful union representation S(a)={t | a≰t}. Indeed S(a)⊆S(b) iff a≤b (test t=b), and S(U(a,b))=S(a)∪S(b). S(I(a,b)) is the largest represented support inside the literal intersection. Literal equality requires intersection closure of the particular representation. For arbitrary admitted supports even union may be absent.

## Deriving edits by Obelisk recovery

Allow each y in L as a separate partner test. For z≥x record D(x,z)={y | U(x,y)≠U(z,y)}. For z,w≥x,

    D(x,z) ⊆ D(x,w)  iff  z≤w.

Forward, w masks its own extension and therefore z. Backward, use monotonicity. This recovers the order of extensions using only which answers differ. D is empty exactly at x. The minimal nonempty profiles are therefore precisely covers. Missing tests can destroy this conclusion, for example testing only bottom makes all strict extensions from x look alike as change indicators.

For x<z the following are equivalent on any lattice.

1. z covers x.
2. For every y, if U changes then I stays fixed.

For a cover, x∨(z∧y) lies between x and z. Equality to z prevents a join change. Equality to x forces x∧y=z∧y. Conversely any skipped x<t<z used as the partner changes both outputs. Hence if every extension must be realizable by a sequence of monotone one-slot steps available independently of partner, and every step must satisfy 2, precisely the covers are allowed. A cover cannot be decomposed further. This is a statement about which moves qualify. It neither schedules moves nor proves they occur.

## Complete persistent record

On ordered pairs allow one cover in one slot at a time. Mark it visible if U changes. Use undirected connectivity, equivalently require equality of the invariant along every forward edge. The previous theorem makes I invariant along visible edges. Silent components are exactly U fibres in every finite lattice. Raise both entries one at a time to their join to reach (U,U) silently.

To have every cover change exactly one answer, the exact additional condition is modularity. In a modular lattice comparable x≤z with equal join and meet against y coincide by the modular law. Conversely the comparable expressions

    r=x∨(y∧z) ≤ s=(x∨y)∧z,  x≤z

have identical joins with y (x∨y) and meets with y (y∧z). Cancellation forces equality, the modular law. In finite orders any nontrivial interval of this kind contains a cover invisible to both outputs. This condition concerns local edges. Global completeness can hold more widely, as the pentagon shows.

In a finite modular lattice lower a to m=a∧b, then b to m. Every step keeps the meet, so every step changes the join. Every pair thus connects to (m,m). Every invariant of visible steps factors through m by [Obelisk recovery](../../obelisk-v7/core/Obelisk/Recovery.lean). The Lean theorem complete also works under well-foundedness in both directions. This proves a characterization of all conserved readings, not just one example. The necessary and sufficient global test on any finite lattice is that each visible component contain a diagonal pair. There is exactly one candidate diagonal per meet.

For the earlier anonymous three-history threshold reading, a single edit changes the reading precisely when it changes the first join or the third length. Every third-length cover is visible. Thus the visible components on triples are exactly the n minima. The n² silent components and n²(n+1)/2 future classes in the [prior work](../common-29199/Result.md) answer different questions. In particular the old 64 histories have 4 conserved classes, 16 silent components and 40 future classes. The future calculation uses the old transition rule.

## Failure and exact repair

Take 0<1<2<5 and 0<3<4<5 with no further cross comparabilities. Pairs (2,4) and (4,2) are isolated under visible moves. Lowering either entry keeps join 5, as does raising it. At (1,3) lowering 1 to 0 changes join to 3 and lowering 3 to 0 changes it to 0. All three starting pairs have join 5 and meet 0. Swapping the two slots identifies the isolated pair with its transpose but still leaves the distinction from (1,3).

The [enumeration](Fork6.json) gives eight visible components on six meet values. The zero fibre splits three ways. Two binary probes are necessary even with both outputs known, and indicators of the isolated ordered pairs suffice. [Core receipt](extra.json). In the Boolean cube, fixing union at all three bits permits eight different overlaps. Three binary tests are necessary and the three XOR bits attain this [Core receipt](overlap.json). The [search](verify.py) checks all partial orders respecting a linear extension with fixed least and greatest labels through size seven, filtering for lattices. These are tables, not counts up to isomorphism. No smaller lattice splits a meet fibre.

## What the quarter turn misses

Let n=|L| and k be the number of visible components. Choose any strictly positive mass on each ordered pair. P and Q are orthogonal conditional averages onto join and visible-component readings in that weighted space. These are different operators from the earlier cylinder R and W.

The n by k matrix of joint masses contains n columns indexed by the components of (m,m). Entry (u,m) vanishes unless m≤u, and each diagonal is positive. In a linear extension this triangular minor is nonsingular. Normalizing the indicator bases preserves rank. The two spaces intersect only in constants, since together silent and visible edges connect the whole product. Hence P maps range Q onto range P, with k−n independent directions in range Q killed by P.

For a direct proof, diagonalize PQP on range P. All n eigenvalues are positive by full row rank. Only the constant has eigenvalue 1. For each remaining unit eigenvector e of eigenvalue λ put v=(Qe−λe)/sqrt(λ(1−λ)). These v are orthonormal and perpendicular to range P. On (e,v), QP−PQ sends e to sqrt(λ(1−λ))v and v to −sqrt(λ(1−λ))e. On the orthogonal complement the commutator is zero because Q preserves the constructed planes and the constant. Thus there are exactly n−1 normalized quarter turns, independently of k. Reversing commutator order reverses orientation. The six-state example has five planes and two additional independent persistent directions invisible to P. No energy interpretation or preferred probability follows.

## Checks

[Lean log](lean.log) covers the two positivity identities, singleton obstruction, join uniqueness and representation, comparison of change profiles, safe steps, modular cancellation and full invariant factorization. The finite fold, converse from intervals to covers, counts and plane theorem above are written arguments. [Verification](test.log) checks the edge and component statements by independent enumeration and commutator ranks with unit and unequal rational weights on four examples. [Viewer test](view.log) recomputes reachability from displayed neighbors in a mock DOM. To repeat from here run python3 -B verify.py, python3 draw.py, node view.js and bash ../contact-29199/check.sh using the existing frozen caches. No Lake build.
