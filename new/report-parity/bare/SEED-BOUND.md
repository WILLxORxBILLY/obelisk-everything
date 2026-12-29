# What the two seed actors force

Test each original actor $x,y$ on **every active pair** of generated readings. Allow arbitrary loss. With right carrying at just these two actors the maximum number of reached readings is **16**. Testing both sides at these actors lowers the maximum to **10**. In either case precisely two additional ground comparisons suffice for global right carrying. With the two-sided seed promise they also give global left carrying.

We identify generated readings by the equality relation on all legal trees, keeping the ordered starts fixed. This ignores unused values and products of silent pairs.

| Promise at both seeds | Maximum states | Readings up to renaming | Global R and L | Global R alone | Neither global |
|---|---:|---:|---:|---:|---:|
| R | 16 | 29 | 8 | 8 | 13 |
| R and L | 10 | 15 | 8 | 0 | 7 |

## What can remain visible

Start from the [fourteen-state table](UNIVERSAL.md) for right carrying or the eight-state table for two-sided carrying. Retain two extra answers for exactly the two direct products $x*y$ and $y*x$. Specifically, keep the following data.

* The meaning and the sign, with the sign bit starting at zero and updating by XOR of child signs and the reverse-order bit.
* The first leaf for the right-only premise.
* Whether the tree is a leaf, a direct product of the two leaves, or any other product. Call the last kind **ordinary**.

The kind of an output is direct exactly when both inputs are leaves. Thus all tests use closed trees built from the original two seeds. There are two leaves, two direct products and either twelve or six ordinary answers. The representatives in [the log](logs/seed_bound.txt) reach every one.

The two seed actors carry in these tables on the indicated sides. After dropping the extra direct distinction this holds by the original table. For a seed actor, both sides of a carrying equation give ordinary products. Indeed, a direct product has meaning $Z$ so the seed acts on it, and a turn applied to the two makers leaves at most one seed meaning available as an actual leaf. This proves the bounds are attained.

## Independent finite derivation of the upper bounds

[`seed_bound.py`](seed_bound.py) starts with the two distinct leaves and only consults meanings in constructing the classes. At each layer add a tree for every still missing active product of current class representatives. Then repeat the following sound deductions to closure.

1. Equal input classes give equal products.
2. For each of the two seed turns under test, compute both sides of carrying on each available product. Equate them whenever all needed lookups exist. A silent turn uses its input unchanged.

No inference is made for a missing product. The numbers of classes after the first four layers are $4,10,44,16$ for right turns and $4,10,24,10$ for both sides. After layer four every active product has a representative, with 170 or 66 ordered cells. Only then does the script compare classes to tags. They agree exactly.

Each merge is forced in every reading meeting the promise. Since the final product table is complete on active inputs, induction reduces any legal tree to its class representative. This proves the upper bounds for arbitrary generated readings, including readings with no size bound given in advance. The finite derivation is a Python check.

## All identifications

Every reading under the promise is therefore a quotient of the indicated finite table. Its identifications must respect meaning and products on both sides. On the ordinary part keep or drop the sign $S$ and first leaf $F$ independently, taking $F=0$ for the two-sided premise. These are the only possibilities.

Indeed, if opposite signs are identified, multiply the two states on the left by any common ordinary partner of another meaning. This identifies the two signs with the same freely chosen first leaf. Vary the partner meaning and repeat to cover every ordinary state. If different first leaves are identified, the signs in that collision either agree or can already be ignored. Multiplying on the right by ordinary partners propagates that collision to either sign and every meaning. This is the [ordinary quotient argument](QUOTIENTS.md).

Every tag has an ordinary counterpart with its same meaning, sign and first leaf. If any tags coincide, their ordinary counterparts must coincide. To see this, multiply on the right by the same ordinary partner of another meaning. The outputs are ordinary and the operation preserves the distinction of any retained sign or first leaf. Consequently a leaf or direct tag can merge into the ordinary part only at its own counterpart.

For each choice of $S,F$ there are two cases.

* **Both direct tags merge into the ordinary part.** Each leaf may independently stay separate or merge with its ordinary counterpart. This gives four choices.
* **At least one direct tag stays exceptional.** Both leaves must stay separate, because replacing either leaf by its ordinary counterpart in the two direct products makes both products ordinary. Choose any nonempty subset of direct tags to keep separate. This gives three choices. If $S=F=0$, there is one further possibility, identifying the two exceptional direct tags with each other.

These identifications all respect products. A leaf distinction is needed to make a direct output exceptional. A direct exception itself is never used in determining any subsequent product. Thus the counts are $4\cdot7+1=29$ and $2\cdot7+1=15$. Independently the script starts from the discrete partition, tries every same-meaning pair merge, propagates it through all partners in both slots and repeats on each new partition. This reaches every congruence because adding pairs already in a target congruence never forces an identification outside it. The script checks the stated fields, actors and sizes for each resulting partition.

## Which actors fail

With no exceptional direct tag, global right carrying holds. Otherwise **all** actors over $X,Y$ carry on the right and **every** actor over $Z$ fails. The ordinary-output argument for seed actors works for every $X,Y$ actor. An actor over $Z$ fixes any exceptional direct output but turns both its makers into made readings, whose product is ordinary.

If $F=0$, left successes are exactly the same. If $F=1$, no actor carries on the left. Choose two ordinary inputs of the two meanings other than the actor's. The product has the actor's meaning and keeps the first input's first leaf. The product of their left turns has the actor's first leaf, which can be chosen different by varying the first input.

This explains three boundaries.

* The smallest exception has six states, with both direct orders marked together as in [LocalSplit](LOCAL.md).
* Distinguishing every reversal requires the sign. Without it, two ordinary inputs with the same first leaf fail this test. The smallest order-sensitive exception therefore has $6+2+1=9$ states. If exchanging the seeds must lift, the two exceptional orders must be marked together and remain distinct, giving a minimum of ten. Both minima are attained with $F=0$.
* Recovery of either maker excludes an exceptional direct tag. Both leaves would otherwise differ from their ordinary counterparts, distinctions erased by firing with any ordinary partner on either side. Recovering the second maker also excludes the first-leaf flag. See [Local.lean](Local.lean) for a direct positive theorem with second recovery.

## Two more comparisons are optimal

The direct tags must agree with their ordinary counterparts. Test

$$x*y=x*(x*(y*x)),\qquad y*x=y*(y*(x*y)).$$

These two comparisons are exact for global right carrying under the right seed promise. Under the two-sided seed promise they are exact for both sides.

Even with **only right seed carrying**, two comparisons decide **global carrying on both sides** if the alternative trees start with the opposite leaf. Use

$$x*y=y*(y*(y*x)),\qquad y*x=x*(x*(x*y)).$$

Each alternative still has the required sign. Its first leaf differs, so passing forces $F=0$ as well as removing both direct exceptions. This combines the [first-leaf test](UPGRADE.md) with the direct-product checks. The script verifies both pairs of tests on all the quotients.

For a lower bound follow any adaptive equality tester on the eight-state sign-and-made reading. Splitting just $x*y$ as an exceptional tag cannot alter a negative reply. It can alter a positive reply only when that exact tree is compared with a different tree of its tag. The analogous statement holds for $y*x$. The two have different signs, so a single positive reply cannot detect both splits. Hence at least two comparisons are necessary. Each costs at least four firings across its trees. A non-direct tree of meaning $Z$ needs at least three firings and depth three, since a product with two leaves already gives $Z$ and neither child of a $Z$ product can mean $Z$. Both bounds are attained by the displayed tests. This uses the [ground equality model](SUITE.md).

Run `python3 -IB seed_bound.py` in this folder to reproduce [the log](logs/seed_bound.txt). The classification and optimality arguments are by hand alongside the finite checks.

## Kernel verification and a test using an actual third actor

[Bonus.lean](Bonus.lean) constructs the sixteen answers as an original framework reading and proves reachability, carrying by the two seeds and uniqueness of the exceptional trees. [SeedTable.lean](SeedTable.lean) proves all 170 active cells in an arbitrary reading satisfying just the two right seed equations. The [generator](make_seed.py) starts from 172 literal terms, the two leaves and 170 products of representatives. It records each equality as a consequence of congruence or one application of a seed turn, with the silent and active branches checked in [SeedSteps](SeedSteps.lean). The kernel accepts the table with [no axiom dependencies](logs/SeedTable.log). This derivation is independent of the layer enumeration.

[SeedClose.normal](SeedClose.lean) extends the table to every legal tree by induction. The same file proves the two shortest tests for global right carrying in `two_iff`. [Third.both_iff](Third.lean) proves the version testing both sides. The four-turn calculation there uses ordinary products to identify the made counterpart of a direct product. It does not assume a fourth-power law for the tested reading.

An alternative test uses the actual carrying equation. **Choose any reached actor $c$ of meaning $Z$**, for instance $x*y$. Under the right seed promise, global right carrying is equivalent to these two comparisons alone.

$$x*y=(x*c)*(y*c),\qquad y*x=(y*c)*(x*c).$$

The products on the left are held because their meaning agrees with the actor's. Each right-hand side is the ordinary counterpart of that direct order. This is `third_test` in [Third.lean](Third.lean). It explains how an entire obstruction to right carrying can be detected at the original pair.

The ten-state upper bound also follows from the sixteen-state theorem with just **one** left comparison. Test the left turn by $x$ at $y,z$ with $z=x*y$. Since $y*z$ has meaning $X$, equality requires $y*z=(x*y)*(x*z)$. These two ordinary products have the same sign and different first leaves. The ordinary quotient argument removes $F$ everywhere, leaving at most ten states and giving left carrying at both seeds. The ten-state example attains this. This last deduction, the full congruence classification and the query lower bounds use the hand arguments and finite checks above.
