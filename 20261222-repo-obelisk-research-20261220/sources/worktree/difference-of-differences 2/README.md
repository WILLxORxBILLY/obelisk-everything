# Can a difference distinguish?

[Interactive 3D layers](index.html) · [Triangle in 8,100 pixels](prints/triangle.png) · [Obelisk in 8,100 pixels](prints/obelisk.png) · [Verification](check.log)

**Bare otherness permits a difference with no second use.** It also admits configurations in which differences distinguish other differences at every finite depth. This study gives an exact test for the first such level and an all-depth result for the sixteen-state example. It separates those statements from the execution of a second encounter.

## The Four Corners Theorem

Begin with a set and one symmetric, irreflexive yes/no relation D. A positive pair e = {a,b} is an existing difference. At any point t ask whether a and b have different relations to t. Denote that truth value by δₑ(t). For another positive pair f = {c,d}, ask whether δₑ differs at its two ends.

    D′(e,f) = D(a,c) XOR D(b,c) XOR D(a,d) XOR D(b,d).

This formula uses only the original table. It is symmetric, vanishes on the diagonal, and is independent of the order of either pair. All positive pairs are included. No external probe is selected or applied. Lean uses ordered witnesses and proves reversal invariance. Diagrams count unordered pairs once. Duplicating witnesses with identical rows does not change profiles in later layers. Every positive pair of projected points lifts by choosing representatives, and every new comparison agrees by the four-term formula.

**Scope.** The question about unequal answers is a mathematical definition. [Binary uniqueness](Other.lean) proves that a symmetric, irreflexive, nonempty relation on the two truth values must be XOR. Nothing here assumes the world physically constructs a new domain of pairs, computes XOR, or must select this question over other predicates.

## The Silent Differences Theorem

[Boundary proof](Other.lean)

All new comparisons vanish if and only if any two points with a common positive neighbor have identical rows. Equivalently every connected component containing an edge is complete bipartite. Indeed, along a path the rows then alternate between the rows of its first two vertices. These rows differ because those vertices are adjacent. Equal-row vertices cannot be adjacent, and vertices with opposite rows in this component are always adjacent. The converse follows by inspecting the two sides.

A single edge suffices to refute compulsory reuse. Even a square has four edges and no positive comparison between them. In both examples there is a difference, and it has no second-order partner.

## The Returning Triangle Theorem

For consecutive positive pairs ab and bc the four-corner expression reduces exactly to D(a,c). A triangle therefore supplies another triangle among its three differences. [Induction](Other.lean) gives a triangle at every finite depth. All three roles participate. No vertex is preferred.

Two further deductions are written arguments. On a pentagon adjacent edges compare negatively and disjoint edges positively. The resulting five-point star is again a pentagon. On a path of n vertices, edge indices compare positively exactly when they differ by two. The even and odd edge indices give disjoint paths, the largest with floor(n/2) vertices. Disjoint components never cross-compare. Thus a path has a positive comparison at depth k exactly when n ≥ 2^(k+1), counting the original table at zero. Arbitrarily deep finite survival is possible.

## The Fifteen Profiles Theorem

[General construction](Closure.lean) · [Obelisk specialization](Obelisk.lean) · [Original model](../physical-minimality/README.md)

Use the sixteen-state comparison R₁, the XOR of the two native comparisons. This choice is stronger than the three original questions. The table separates all sixteen states and the row of a coordinatewise sum is the XOR of the two rows. In general it suffices that rows separate and that each positive pair has a row representing its disagreement.

Represent a difference by that row's point z. It is active because it compares positively with either endpoint. Conversely every active x has a neighbor y. The point z representing xy is a neighbor of y, and the pair zy represents x. Comparison of two pairs agrees with the original comparison of their representatives by expanding the four terms. Induction gives exactly the active rows at every positive depth. The Lean proof uses classical choice for representatives. Uniqueness follows from separation. This is a proof of representation with no physical selector.

Only the origin is inactive in R₁. Therefore the distinct profile count is 15 at every positive depth. The number of unordered expressions grows separately. Each active label has eight positive partners, yielding four unordered representations by pairing y with x+y. Starting at multiplicity one, each new multiplicity is four times the square of the previous one.

| Depth | Unordered objects | Distinct profiles |
|---|---:|---:|
| 0 | 16 | 16 |
| 1 | 60 | 15 |
| 2 | 960 | 15 |
| 3 | 245,760 | 15 |
| 4 | 16,106,127,360 | 15 |

## The Missing Action Theorem

[Endpoint obstruction](Obelisk.lean) · [Earlier reuse proof](Reuse.lean)

XZ and XYX both end at (Y,Z) from the origin. Starting instead after X, they reach (Z,0) and (Z,X). Hence no function of the completed state and a fresh target can implement the original word on arbitrary targets. Any amount of postprocessing using the same comparison table and identical partners gives a function of the same inputs. This also rules out nesting as a means of restoring the lost bit. A retained correlation, an accessible transformation, or the original word would change the input.

Even a triangle at every depth is compatible with an empty set of performed comparisons between differences. An initial positive encounter can also occur alone. [Formal countermodels](Other.lean) impose no scheduling or continuation law. This is the gap between a comparison that is true and an interaction that takes place.

The next question is whether the two actual participants can jointly retain the missing bit under a specified local interaction while each endpoint separately loses it. The same histories XZ and XYX give a direct test. Nothing in the static pairing guarantees such a joint record.

## Reproduction

Run `./check.sh` with the pinned Lean and Python 3. The three new modules are Other, Closure and Obelisk. Reuse and 18 local dependencies are included. [Python](verify.py) enumerates all 33,867 labelled graphs of sizes one through six and checks the Obelisk counts by multiplicity. The [viewer tests](viewer.cjs) use Playwright with Chromium and accept PW_PATH and CHROMIUM environment variables. Set ART=1 to regenerate the SVGs and PNGs. [Viewer results](reader.log).
