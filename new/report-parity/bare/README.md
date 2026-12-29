# Does a bare pair force the turn to carry firing?

**It forces preservation of which pairs fire and of the resulting meaning. It leaves room for different derivations with different readings.** The distinction is already visible with the two original makers as the only inputs.

Use [the framework's single-pair definitions][source]. Write $u*v$ for the ordered product of two other meanings. Write $R_c u=u*c$ on an active comparison and $R_c u=u$ otherwise. For an active pair the equation in question is

$$R_c(u*v)=(R_c u)*(R_c v).$$

There is a separate version with $c$ on the left. The meaning map takes both equations to true statements by [F18][f18]. [Origin.preserves](Origin.lean) proves this for every `Reading`, including preservation of the positive comparison on the right.

## The first split

Take $u=c=x$ and $v=y$. The two sides become

$$L=[[x,y],x],\qquad U=[x,[y,x]].$$

Both are legal by the original `Made` rules. Neither side consumes a seed. Both use two positive nodes, the same leaf list $x,y,x$, the same meaning $y$ and the same sign. Both are made. **Their roots have different makers.** Decision 2 retains ordered constructions. No repeated identical firing or scheduling convention enters. Switching the side and taking $(c,u,v)=(x,y,x)$ interchanges these two trees.

This is a failure at depth two for the record itself. Already [F13][f13] distinguishes a derivation from its profile. Even ignoring all labels except the leaf list, depth at most one admits no such ambiguity. A crossing of an active pair must have a nested product on at least one side. Either $c$ acts on its product, or it has that product's meaning and acts on both makers. A silent step writes no product here.

The coarsest possible counterexample by **number of reached values retaining meaning** has four values. Split just $y$ according to whether its left maker means $x$, giving the seed $y$ the default value. Leave $x,z$ alone. Every active product is computed from its two readings. The two trees give the two readings of $y$. With three values there is only one per meaning since $x,y,[x,y]$ must be present. The [proof](Origin.lean) checks the four witnesses, the two failures and the positive theorem for injective meaning projection. This four-value question discards information and singles out a meaning.

## Keeping both makers recoverable and distinguishing their order

A stronger counterexample reads the two seeds as $x_0,y_0$. At a positive node, add the two children's subscripts modulo three and add one in the cyclic orders $xy,yz,zx$, subtracting one in reverse. This is a function on the existing trees. Its residue is the number of forward nodes minus the number of reverse nodes modulo three. The firing condition only reads the underlying meaning.

| Route | First firing | Second firing |
|---|---|---|
| Turn the result | $x_0*y_0=z_1$ | $z_1*x_0=y_2$ |
| Turn the makers | $y_0*x_0=z_2$ | $x_0*z_2=y_1$ |

Both orders of every positive pair differ. Given the product and either maker, the third-meaning equation recovers the other meaning and subtraction recovers its subscript. Every turn on either side is reversible. Six copies give identity. Each permutation of the meanings lifts to a symmetry of the products, negating the subscripts on odd permutations. Thus the choice of cyclic orientation only names the answers. [Seed](Seed.lean) proves these properties and that all nine values are reached. The [native witness](native/README.md) checks the route and the two controls in the language.

None of these questions is installed as a firing law. [The least retained state](../crossed/state/Bare.lean) asks which meanings are present. It agrees at the bare pair. The [charged sign](../crossed/live/Charged.lean) also carries. An additional trace question can read distinctions to which both are blind.

[Sources, prior claims and verification](INDEX.md)

[source]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/TwoIsForced.lean#L5
[f18]: ../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md
[f13]: ../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md

## When does carrying follow?

[Four tests after cyclic return](RETURN.md) give a necessary and sufficient criterion at the bare pair. [All four are independent](PROBES.md). [The native examples](native/ROUND.md) show why even cyclic return and access to the quaternionic sign leave a genuine question.

## How small can a symmetric counterexample be?

With recovery of either maker, [two answers per meaning](BINARY.md) already suffice for a positive theorem if the symmetries act transitively on meanings. The first possible failure then has **nine reached states**. Even imposing full symmetry, order distinction and cyclic return leaves [one nine-state class](CENSUS.md) in which every actor fails. Requiring fourth powers on both sides while dropping cyclic return gives a different [sharp twelve-state example](FOURTH.md). Its [native witness](native/FOURTH.md) uses only the two seeds as inputs.

## What can a carrying reading keep?

[The three exact bounds](UNIVERSAL.md) are 6 with recovery and right carrying, 8 with carrying on both sides even with loss, and 14 with only right carrying. The last reading can retain the first leaf. [Optimal tests on legal trees](SUITE.md) decide the three questions with 20, 36 and 118 comparisons respectively. [Even one carrying actor](PERIOD.md) restricts every active return time to a multiple of four if opposite orders are always distinguished.

Under cyclic return, [four comparisons are optimal](CYCLE-SUITE.md) even for an adaptive test that can compare arbitrary legal trees. The four shortest comparisons cost 20 written firings in all. Their failures distinguish the 15 smallest proper refinements retaining the sign.

[Exactly 16 right-carrying readings](QUOTIENTS.md) occur up to renaming and restriction to reached states. If right carrying holds, [one comparison identifies left carrying](UPGRADE.md). If it fails on the left the first leaf is recoverable everywhere.

## Do the two original actors suffice?

[Test both seeds on every reached active pair](LOCAL.md). With recovery of the second maker this suffices for global right carrying. With loss, six states suffice for both seeds to pass on both sides while their very first product fails on the original pair.

[What the two seed actors force](SEED-BOUND.md) gives the full classification with loss. Right carrying at both seeds leaves at most 16 states. Testing both sides at those seeds leaves at most 10. In either case, take any actor of the third meaning and test the two seed orders to decide global right carrying.
