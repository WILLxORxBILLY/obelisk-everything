# Can new actors disguise an impossible product?

Fix an old XOR query. A positive tree can give the same replies on the old table even if it uses a different parity of starting names. Enlarge the table and allow **all** the added names as seeds in the competing positive trees. Could an old query have a positive lookalike on every larger table without having any positive tree with its own parity?

**No.** Test the original table and all enlargements by at most two names. If each admits any positive lookalike, even a different one each time, there is a single positive tree on the original names that works everywhere. On a connected table one extra name suffices. The only missing parities needing two probes are sums of an odd number of at least three isolated starting positions.

This is a comparison of possible tables in the sense of [Future.extension](../../../3-studies/otherness/Otherness-Discoveries-2006/input/Future/Future.lean). There is no instruction to generate a probe or to enact a positive product. Seeds are included in positive closure. The question differs from the [independent realization study](../../../3-studies/otherness/Obelisk-Independent-Realization/presence/README.md), which asks whether an available single item represents a query. Here the competitor may be any finite positive construction.

## Proof for finite connected starts

Let $x$ be the old query's parity. Recall $S,H,R,R_0$ from the [classification](GEOMETRY.md). If $x\in S$, a witnessing tree stays legal and gives the right answers on all probes in every extension. Its original internal comparisons are unchanged. If the old row of $x$ is already missing, the original table witnesses failure. Otherwise write $x=s+r$ for $s\in S$, $r\in R$. By [the uniform fibre theorem](ORBIT.md), the only remaining case is $r\notin H$.

There are exactly two possibilities. In either, a single choice of extra probe works simultaneously for **all** the remaining old failures. Keep the original table test as well.

1. **Charge changes.** Here $H=R_0<R$ and $q(x)=0$. Extend the nonzero linear functional $q|_R$ to $V$ and use it as the extra column $p$. The enlarged matrix is
   $$D'=\begin{pmatrix}D&p\\p^\top&0\end{pmatrix}.$$
   Since $p$ is nonzero on $R$, it lies outside $\operatorname{im}D$. Thus $D v + b p=0$ forces $b=0$ and $v\in R$. The remaining equation gives $v\in R_0$. Hence the enlarged radical is exactly $R_0\times\{0\}$. All lifts of the new profile of $(x,0)$ still have charge zero. Every positive tree, including one using the added actor, has charge one.
2. **Charge agrees.** Here $H<R_0=R$. The [exceptional geometry](GEOMETRY.md#the-one-missing-bit-in-a-fibre) maps old names onto generating edges on $4m\ge8$ sites. Its kernel on parities is $H$. The images of $s$ and $x$ are a pair and its complement. Attach a new site by one edge to any old site, and use the edge as the extra name. This preserves all old comparisons. There are now an odd number of sites. Intersection parity is nondegenerate on their even subsets, and the edges span, so equal rows require equal subsets. Every positive tree maps to a pair. The old complement has at least six sites, so cannot be represented.

The second case is visible on the [seven-position path](logs/separate.txt). One probe at an endpoint separates all 28 complementary masks. This proof uses both the index bound and the structure of its exceptional case.

## Arbitrary components

A positive product stays inside one connected component. If the old row is attained and nonzero it is supported in exactly one active component. If $x$ uses any position outside that component, add a probe touching exactly one such position. Now the target answers positively in two components, which no single positive tree can do. Otherwise use the connected argument inside the active component. The target retains its nonzero old entry there.

A represented zero row requires an isolated seed, since a positive product always meets both parents. Add a probe touching **every** isolate. There are now no isolated seeds. If $x$ also uses a non-isolate, choose the entry at one such position to make the new bit zero. This also works with no such position whenever $x$ uses an even number of isolates. The zero target is now missing.

That leaves an odd sum of isolates only. One isolate is itself attainable. For an odd sum of at least three, every single added probe gets either zero or one from each summand, and the XOR is one of those bits. That particular old isolate represents the whole enlarged row. Two mutually silent probes, each touching a different one of the selected isolates and nothing else, give a row nonzero in two components. This proves sharpness, with five starting names minimal under witnessed positivity.

## Infinite starts

The same result for each fixed finite query follows by ordinary propositional compactness. In a connected component with an edge take any finite connected induced subtable containing the support and an edge. Such subtables are cofinal, by adjoining finitely many paths. If the query has a positive representative of its row on the full table, also include that finite tree. It stays a representative on every such subtable. If its **parity** is unattainable on the full table it remains so on each subtable.

For every candidate positive tree on the enlarged names impose the condition that it is illegal or differs in answer from the fixed query at some probe. For compactness we need a condition on only finitely many entries. We can enforce this by testing the new column against one fixed finite radical difference.

Require first that the new column $p$ detect a fixed old radical difference $r=x+s$ between the query and an old representative $s$. This is a finite condition. For each candidate tree whose parity uses the new name oddly, equality of old replies would imply $p$ equals a sum of old rows, impossible since $p(r)=1$. For a candidate using the new name evenly, ignore it if its old replies already differ from the target. For every remaining candidate require illegality or a different new answer. This is a condition on finitely many entries of $p$. Every finite list of these conditions holds on a large enough connected subtable by the finite proof. Indeed the finite separating probe must detect $r$, or $s$ would still work. All candidates with even new multiplicity and matching old replies still match those old replies upon restriction. Compactness supplies the desired column on the whole component. The argument for different components uses only finite support and carries over directly.

## Consequence for a whole family

Assume the [restriction compatibility condition](UNIFORM.md). On a finite old table suppose every extension by zero through three names admits a positive formula for that table's proposed replies. Then [the triple theorem](THREE.md) first gives a single old XOR query valid everywhere. The separation theorem just proved makes its parity attainable. Conversely a fixed old positive tree works on every extension. With infinite old tables the same equivalence holds for tests of **all** sizes by [Uniform.uniform](Uniform.lean).

Even **positive** fits on two extra probes do not suffice in general for families. In the [star example](native/STAR.md), add the row of the centre $O$ to the nonlinear answer. The three local candidates now become $O$, $(O*A)*B$ and $(O*A)*C$. Both internal gates in each product are positive. Thus the old two-probe fits are positive on every enlarged table. The triple obstruction survives adding any old XOR query. This last deduction is by hand from the checked star data.

## Verification scope

These are hand proofs. [separate.py](separate.py) independently searches for separating probes, allowing every new actor in the closure. Run `python3 -IB separate.py | diff -u logs/separate.txt -`. The [log](logs/separate.txt) covers every nonempty graph on two through seven positions up to exact permutations, counting named graphs by orbit sizes. It checks the two-probe characterization after computing the minima. In size seven this includes 1,043 classes, representing 2,097,151 labelled graphs. The turn shortcut for closure follows from [Orbit.union_orbits](Orbit.lean). This enumeration does not prove the infinite result.
