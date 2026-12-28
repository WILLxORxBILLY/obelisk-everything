# The Fixed Neighbor Theorem

Let G be the full simple graph of distinct exchanges on distinct pairs, joined when they commute. Suppose G admits a presentation by the harmonic projective line over an associative division ring D of characteristic zero satisfying the Obelisk port law. Then **G determines unique agreement, the ports, and the guarded operation up to relabeling, even among rival presentations satisfying only the port law**.

This is a written proof. [Probe.lean](Probe.lean) proves the graph reduction and the obstruction for arbitrary port models. [Algebra.lean](Algebra.lean) checks the noncommutative square exclusions used below. The construction of the projective model, its coordinate transformations, the parametrization and the deductions linking them to the two files are written mathematics. This does not classify arbitrary port models as projective lines.

## The record

A graph candidate at X is an involutive automorphism fixing precisely X and its neighbors. Write T for the true conjugation by X in a chosen presentation. For any vertex Y consider the set

$$
 B_X(Y)=\{ W\in N(X) : \exists P,\ W\sim P\ \land\ Y\sim P\}.
$$

Each W is a vertex of the input graph. Renaming the graph renames the whole set. A candidate at X fixes each W individually. It follows by mapping the witnessing P in both directions that a candidate preserves the set exactly. No assumption is made about the candidate's action on ports, agreement, or conjugation. In particular, P is free to move.

Call two vertices touching if their distinct exchanges share a fixed port. The guarded port theorem identifies touching with agreement at exactly one input. We prove that for every Y touching X,

$$
 B_X^{-1}(B_X(Y))=\{Y,T(Y)\}.
$$

This expression denotes the fibre of the map taking a vertex to its set. Since a touching Y lies outside the fixed set, the candidate must take it to T(Y). The [touch test](../second_involution/Contact.lean) then gives uniqueness of the candidate and the previous [graph decoder](../universal_graph/README.md) recovers every legal realization's agreement and its stars. The argument needs the projective presentation only on one side. The problem includes the entire infinite graph. There is no claimed fixed finite observation bound.

## The chart

Take right lines in D², represented by columns (z,1) or (1,0) for infinity. Write X = {∞,0}. Exchange at this pair is F(z) = −z. At any other distinct pair transport F by a projective linear transformation. This is well defined because the pair stabilizer consists of diagonal and antidiagonal matrices, which commute with F as projective maps. All projective transformations preserve exchange and act by automorphisms of the graph. This is a construction of specific automorphisms. The proposed rival has no such hypothesis.

Two distinct points form a basis. After putting X at infinity and zero, invert if necessary to take the shared endpoint to infinity and scale on the left to write Y = {∞,1}. Its exchange is z ↦ 2−z on finite points. By the guarded swap criterion, the full open neighborhood of X comprises the pairs W_t = {t,−t}, t nonzero. Their exchanges are

$$
 W_t(z)=t z^{-1}t,
$$

with zero and infinity interchanged. The representing matrix has off-diagonal entries t and t⁻¹. The two signs of t index the same vertex. These coordinates are used only inside the proof.

### The exclusion forced by the law

The law in this chart rules out a²+b² = −1, with **no commutation assumption** on a,b. Indeed in the [port law](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean), set the reference pair to ∞,0 and the second pair to ∞,1/2. Its exchange takes 0 to 1. The allowed samples include 0 and every W_t(1) = t². On finite inputs pull by p is translation by −p and push by q is translation by q, since the exchange at 0,p carries infinity to p/2 for nonzero p. Taking the auxiliary pair equal makes its guarded action the identity. The two compared outputs at a finite z are z−p−1 and z+q, which the law requires to differ. This is precisely the needed exclusion. The prior [division-ring construction](../../forcing/consequences/Countermodel.md) supplies the converse check and a noncommutative example.

In particular t² = −1 is impossible. This prevents triangles at X, since a common neighbor of X and W_t would be W_s with t s⁻¹ t = −s, hence (s⁻¹t)² = −1. Thus B_X(X) is empty.

## Which fixed neighbors respond?

For t nonzero, let M(t) mean W_t belongs to B_X(Y). Then

$$
 M(t)\iff \exists r\ne 0,\quad rt=tr,\quad r^2+t^2=1.
$$

A common neighbor is a pair {u,v} exchanged by both W_t and Y. Neither endpoint can be infinity since Y fixes it. Neither can be zero since W_t would send it to infinity. So v = 2−u = t u⁻¹ t. Put g = t⁻¹u. Then g+g⁻¹ = 2t⁻¹, so g commutes with t. Thus u commutes with t and u(2−u) = t². Take r = u−1, nonzero because the endpoints differ. Conversely the displayed equations give the required distinct nonzero endpoints 1+r,1−r. This proves the formula without treating D as commutative.

A source of positive answers, enough for the whole proof, is

$$
 t(s)=2s(1+s^2)^{-1},\quad r(s)=(1-s^2)(1+s^2)^{-1}
 \qquad (s\ne0,\ s^2\ne1).
$$

All calculations here lie in the commutative subfield generated by the single element s. The denominator is nonzero by the exclusion. In particular M(3/5) holds, so X cannot have the desired profile.

## No second scale

Suppose Y′ = {∞,d} with d nonzero has the same profile as Y. Left multiplication by d⁻¹ yields M(t) iff M(d⁻¹t) for every nonzero t. If d² ≠ 1, take t = t(d). Both d⁻¹t and dt must respond, and they are

$$
 2(1+d^2)^{-1}=1+e,\qquad 2d^2(1+d^2)^{-1}=1-e,
 \qquad e=(1-d^2)(1+d^2)^{-1}\ne0.
$$

The respective square witnesses a,b commute with e. Then

$$
 (a+b)^2+(a-b)^2+(2e)^2=0.
$$

Divide by (2e)², which is legitimate because both numerators commute with 2e. This contradicts the exclusion. Hence d² = 1 and d = ±1. [Checked core](Algebra.lean#L21)

## No inversion

We next show that for nonzero a,b it is impossible to have

$$
 M(t) \Longrightarrow M(a t^{-1} b)\qquad\text{for every }t\ne0 .
$$

Put h = ab. For a positive central rational λ let s = λba. Whenever s² ≠ 1 take t = t(s). The order of the factors matters. Direct multiplication gives

$$
 y=a t^{-1}b=\tfrac12(\lambda^{-1}+\lambda h^2).
$$

Use λ = 12/25 or 60/169. At least one is admissible, since their squares differ and ba is invertible. For either value write Cy = A+B h² = L. If M(y) holds with square witness r then R = Cr commutes with L and R²+L²=C². In the table each of the two alternatives (k,j) on the same row satisfies

$$
 L^2-C^2=(L-k)^2+(jh)^2 .
$$

| λ | A | B | C | (k,j) | (k,j) |
|---|---:|---:|---:|---|---|
| 12/25 | 625 | 144 | 600 | (450,360) | (800,480) |
| 60/169 | 28561 | 3600 | 20280 | (8450,7800) | (48672,18720) |

For clarity, these numbers arise by taking m²+n²=l² for (m,n,l) equal to (4,3,5) or (12,5,13). Set λ = mn/l², A = l⁴, B = m²n², C = 2mnl², k = 2i²l² and j = 2mnil, with i either m or n. Expanding verifies both coefficients and the constant term.

Choose k with L−k nonzero. There is always one since the two shifts differ. Both R and jh commute with L−k. Dividing the identity

$$
 R^2+(jh)^2+(L-k)^2=0
$$

by (L−k)² violates the exclusion. No commutation between R and h is used. [First check](Algebra.lean#L50) · [Second check](Algebra.lean#L83)

## Exhaustion of competing vertices

* A putative Y′ = {0,d}, with d nonzero, is carried to Y by z ↦ d z⁻¹. This preserves X and sends W_t to W_{d t⁻¹}. Equality of the two profiles would give the forbidden inversion with a = d, b = 1.
* A putative Y′ = {a,b} with both endpoints finite and nonzero is stabilized by z ↦ a z⁻¹ b. This projective map interchanges a and b, stabilizes X, and sends W_t to W_{a t⁻¹ b}. The profile of Y′ is therefore invariant under this permutation of the tests. Equality with B_X(Y) again contradicts the inversion result.
* X and vertices through infinity have already been dealt with. Conversely Y and T(Y) have the same profile by the graph argument, and are distinct.

This exhausts all vertices. In particular the earlier division-ring example defeats the old two-mark triangle shortcut while still admitting a unique candidate at every center. The proof does not imply that every port model has such a chart or these projective maps.

## The Fourfold Obstruction Theorem

There is also a coordinate-free consequence. For a completely arbitrary port model, failure of recovery forces, at every center X, infinitely many touching Y for which at least four distinct vertices have the same B_X profile. Indeed by the earlier [infinite drift result](../second_involution/Narrow.lean#L60) there is a single candidate u disagreeing with T on infinitely many touching Y. Each gives Y, T(Y), u(Y) and u(T(Y)). They are distinct by involutivity, the common fixed set and disagreement. Their four profiles coincide. The sets need not all be different.

Consequently at one center it suffices that at most finitely many touching Y have profile fibres of size four or more. [Lean proof and direct use of Obelisk.recovery_iff_constant_on_fibres](Probe.lean#L43)

This is a sufficient test. An individual profile collision does not establish a second automorphism. Any proposed rival must extend simultaneously to the entire graph. The original graph supplies all the data on the recovery side. If the criterion holds the minimum additional information is zero.
