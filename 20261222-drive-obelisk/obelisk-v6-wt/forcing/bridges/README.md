# What does each bridge cost?

The sharpest reduction here concerns the exchange on signed collections. A label occurs once. Two yes-or-no distinctions at that label select the least rule up to reversing all its outputs. If the empty input must give a minimum reading, a single distinction suffices.

These are different ways to spend assumptions. I compare rules by which input-to-output connections they require, and separately count how many readings must be distinguishable. There is no common unit here for pricing a symmetry, a restriction on detectors, and an extra comparison. The proofs quantify over the indicated classes, with no cutoff on set size or integer coefficients.

## From otherness to reversible records

**Keep the encounter.** Given symmetric, irreflexive otherness on any set, use each encounter $(x,y)$ and its reverse $(y,x)$. Neither endpoint has to select a preferred partner. The two positions record which endpoint is being viewed. There is no ordering of the underlying set.

This construction has a uniqueness property. Any reversible system with reversal $J$ and endpoint readout $p$ that displays other endpoints on reversal has exactly one map into these encounters preserving both operations. It sends $b$ to $(p(b),p(Jb))$. The encounter set can be empty. Projection onto the original points is bijective precisely when every point has exactly one neighbor. On a bare nonempty set, choosing a different partner in a way that respects every permutation is possible exactly at size two. [Proofs on arbitrary sets](Partners.lean)

**The four names require a construction.** In the [two-slot construction](../consequences/Quarter.lean), each slot records either endpoint of one encounter or the whole pair. Omit the all-whole record. Reversing both slots pairs the eight records. Choose representatives in the following order.

| Name | First slot | Second slot |
|---|---|---|
| is | here | whole |
| isn't | whole | here |
| both | here | here |
| neither | here | there |

**Combine records.** Allow commutative addition and identify reversal with additive inverse. On any set with an involution this gives the free abelian group modulo just those relations. With no fixed points, it has one independent generator per reversal pair. Equal positive repetitions cancel in this input group exactly when reversal has no fixed points. Reversal alone leaves room for a faithful model where two independent pairs combine in different orders with different results. [Construction and counterexamples](Collections.lean)

The four integers $(a,b,s,t)$ below simply count signed copies in table order. No distance, angle, ratio or geometric shape enters the construction.

## Select the exchange without choosing the operator in advance

Write $[u]$ for one reading $w(u)$. Addition inside a bracket merges inputs. Outside it adds readings. For a fixed nonempty label $z$ require, for all $x,y$,

$$
\boxed{[x+y]+[x-y]\ \longleftrightarrow\ [z+Tx]+[Ty].}
$$

The arrow means the two totals agree. Empty inputs give $w(z)=w(0)$ immediately. For real readings the earlier exchange, which also put $z$ in the last bracket, has exactly the same solutions for every map in the search, including singular ones. [Single occurrence](Once.lean) · [Equivalence](Transfer.lean)

Allow every additive map commuting with slot exchange and reversal of the second slot. The [column calculation](GeneralLocal.lean) gives the entire family

$$
T(a,b,s,t)=(pa+e(s+t),\ pb+e(s-t),\ qs+f(a+b),\ qt+f(a-b))
$$

for integers $p,q,e,f$. A connection is present if a named input contributes a nonzero coefficient to a named output. A rule is **least** when it qualifies and every qualifying rule contains every one of its connections.

Take $z=\mathrm{is}+\mathrm{both}$ and $v=\mathrm{isn't}+\mathrm{neither}$. Require the existence of a single real reading satisfying the exchange with

$$
w(\mathrm{is})\ne w(0),\qquad w(v)\ne w(0).
$$

No magnitudes or signs are specified. The readings can agree with each other.

**[Minimum theorem](Minimum.lean).** Exactly $H$ and $-H$ are least, where

$$
H(a,b,s,t)=(-s-t,\ t-s,\ a+b,\ a-b).
$$

In record language, [fill](../reduction/IncidenceH.lean) a whole slot both ways and combine the results. For two filled slots, erase each in turn, combine, and reverse. Overall reversal preserves the same readings.

The first distinction requires connections in both directions between the two halves of the table. Least support then drops the diagonal terms. Iterating the remaining rule gives $T^2=2ef\,I$. The exchange doubles the response above baseline under $T$ and forces quadratic scaling under repetition, so $(ef)^2=1$. Equal signs would make $v$ invisible. This leaves the two overall reversals. Requiring visibility on the complementary probe for **every** nonempty label yields the same minimum. [Support](Fewest.lean) · [Signs](Local.lean) · [All labels](GeneralLocal.lean)

## Why the two distinctions matter

Here are three possible readings at the same label. The numbers are witnesses computed after choosing the rules.

| Rule | Empty | is | isn't + neither |
|---|---:|---:|---:|
| Fill and erase $H$ | 0 | 1 | 8 |
| Same signs $e=f=1$, $p=q=0$ | 0 | 1 | 0 |
| Diagonal $(a,b,2s,2t)$ | 0 | 0 | 8 |

The four individual names hide the sign choice. Mixing names exposes it. More strongly, for **any** nonempty label and **any** single inequality $w(u)\ne w(v)$, that inequality cannot uniquely select the least rule up to reversal. The [integer count](../reduction/Count.lean) splits as the same-sign reading plus a reading valid for the diagonal map. If the sum distinguishes two inputs, at least one summand does too. One rival has the same connections and the other lacks required ones. [General obstruction](Fewest.lean)

The diagonal witness can dip below its empty reading. Adding $w(0)\le w(u)$ for all $u$ makes the mixed probe alone sufficient. This trades one observed distinction for a condition on every possible input. [Minimum with a lower bound](Floor.lean)

## The price of a shorter law

For a finite list over **any** set, allow a baseline, singleton contributions and symmetric pair contributions. Inserting a reversed pair must be invisible both alone and beside any one spectator. Reversing a singleton must preserve its reading. These three tests are independent and suffice for cancellation in every context. With $Q=w-w(0)$ they force

$$Q(x+y)+Q(x-y)=2Q(x)+2Q(y).$$

If equal doubles can be cancelled, singleton contributions alone give a constant reading. Pairs already permit a nonconstant one on any free reversal pair. [Proofs and parity counterexample](Interactions.lean)

For readings of signed collections in this pair class with reversal-invariant singleton scores, the selected exchange reduces to

$$
\boxed{[z+Hx]+[0]\ \longleftrightarrow\ [x]+[x].}
$$

[One input](OneInput.lean) · [Exact equivalence](FrameTest.lean)

Without that restriction, even a finite family of homogeneous linear equalities on one-input terms made from the input, the label, merge, reversal and $H$ cannot isolate the count up to scale and offset. Each term scales the count by a fixed integer factor. One can double just the values divisible by a suitably chosen prime and preserve the tests. [Construction](Unary.lean) · [Lower bound](Terms.lean)

## What still separates exchange from measurement

For $z=m\,\mathrm{is}$ with $m>0$, form the formal difference

$$
\Delta=[\mathrm{is}+\mathrm{both}]-[\mathrm{both}]-[\mathrm{is}]+[0].
$$

In the integer span of the moves, $k\Delta$ vanishes **exactly when** $2m$ divides $k$. This holds for either exchange alone and even for both together with $[0]=0$. A witness is $(a-b)(s-t)-2tb$ modulo $2m$. It respects both exchanges and gives $\Delta$ value one. The reverse implication follows by constructing the repeated relation. [Witness](Repeat.lean) · [Exact order](Mixed.lean)

Thus cancelling a shared term differs from cancelling repetitions of a whole equality. No fixed positive multiplier resolves this obstruction across labels. Real readings erase it. Connecting the [port axiom](Cancellation.lean) to that choice of readings remains open.

For the selected rule and nonempty label, every real reading is a constant plus a multiple of the squared complex overlap with the complementary state. For a nonconstant reading and nonempty input, normalizing against its partner gives the two-outcome Born formula. [Prediction theorem](Minimum.lean) · [Representation and normalization](../reduction/README.md)

This conditional result leaves the physical interpretation, composition of systems, and dynamics open. The combinatorial tests above do not establish that otherness alone requires this record construction or these detector assumptions.

## Replay

From the unpacked archive, point the script at a built Obelisk v6 checkout with its Lean dependencies.

    bash forcing/bridges/check.sh /path/to/obelisk-v6
    (cd forcing/bridges && shasum -a 256 -c SHA256SUMS)

The [clean log](check.txt) records the checkout revision, Lean version, and reported proof dependencies. The [script](check.sh) rebuilds 68 modules in a temporary directory with warnings treated as errors.
