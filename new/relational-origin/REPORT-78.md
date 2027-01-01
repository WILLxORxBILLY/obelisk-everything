# 78 · What survives the passage of a refusal?

[76 · Reuse](REPORT-76.md) · [77 · The extra rule](REPORT-77.md) · [79 · The actual gate](REPORT-79.md) · [Explorer](refusal.html) · [Lean](refusal/Release.lean)

**Otherness and lawful composition do not force a refusal to persist at the same two roles.** In fact, in the unrestricted resident menu, the first possible breach of a specific refusal has an exact distance in the current comparison graph. If all positive routes between its ends are cut, it survives without an added law. Otherwise composition supplies a word that breaks it.

The distinction is between an old answer, a transported encounter and the current occupants of two positions. Keeping the first, or preserving the second under F19, does not settle the third.

## What is being claimed

Use the same positive-write interpretation as in [75](REPORT-75.md). A resident is an occupied position with current profile $v_i$. A comparison answer is $B(v_i,v_j)$. A **silent pair** has answer zero. An **issued refusal** additionally requires an admitted request and its negative response. If `turn` is evaluated on that pair the result is stationary. A **live obligation** would additionally entitle some continuation to rely on the same zero at those roles. We test the last inference even granting the issued response. We do not equate a zero with a delivered response.

One effective resident write by a into j replaces $v_j$ by $T_a v_j=v_j+a$. All other positions retain their profiles. No grade casts, new positions, assigned identities or history are needed. Silent attempts can be included as grade identities. A release, if specified, ends the particular reliance obligation. In the countermodel the interval includes the witnessed update and **no release**. F12 permits that formulation. Defining every update as release would answer a different question.

## The smallest obstruction, including lawful composition

Take $B(w,x)=0$ and $B(a,w)=B(a,x)=1$. An actual declined attempt by w on x may precede the following single positive write. By F8 and F18,

$$ B(w,T_a x)=B(w,x)+B(w,a)B(a,x)=1,\qquad B(T_a w,T_a x)=0. $$

The two possible current answers are maximally different. The declined operation on the old x stays declined in the trace. Repeating the probe on the changed x would succeed. A second use of a restores x at grade level. For a signed return use the inverse product on the return leg. No public record is forced to conflate the two traces.

One effective write is necessary and sufficient. With two roles their only off-diagonal comparison is invariant under either allowed write. A silent pair alone admits neither effective direction. Thus **three active roles** are minimal. F2 alone allows the three-vertex path $w-a-x$, whose endpoint profiles agree. To require distinct nonzero silent profiles add one anchor z and just the edge $x-z$. The four-vertex path has an invertible alternating matrix (its only perfect matching pairs w with a, x with z). The extra anchor distinguishes the two endpoints and never writes. Rank four is minimal under this separation requirement, since on the rank-two F5 plane different nonzero profiles always hit. In particular no duplicate profile is needed for the obstruction.

[Wedge.obl](refusal/Wedge.obl) uses this four-anchor model. The lines from w to a and a to x compose successfully, even though w and x compare silently. The program checks the stationary turn, the flip and its restoration. On the eight profiles with $B(a,x)=1$, the single future reading $B(w,x)$ updates by complementation under every a turn. It defines an exact reversible two-state quotient. The two replies are distinguished at the empty continuation and each determines the entire later reply sequence. The native `reuse` and `reversible` checks succeed, and `force` on the earlier zero **forces the following one** for this specified update. Determination can force change.

## F19 supplies the correct residual

The crossing identity is $T_aT_w=T_{T_aw}T_a$. Applied to the old stationary request, the left side gives $T_a x$ and the right side leaves $T_a x$ stationary under the **transported** actor $T_a w$. Replacing it by w in the example gives $T_a x+w$ instead. The native test verifies the crossing on the four basis inputs against all four readers. Linearity extends it to their span. There is no contradiction to lawful passage. The old operand and the operand on the far side play different roles.

More generally let G be any common word of F18 turns applied to the target. Its unique matching actor profile on the full generated space is $Gw$ if all comparisons must agree. Even preserving only old zeros forces that same nonzero profile on the full domain. Indeed $B(w,x)=0\Rightarrow B(u,Gx)=0$ for all x implies that $B(G^{-1}u,-)$ vanishes on the kernel of $B(w,-)$. Over the binary field it is zero or the latter functional. For nonzero u,w, F8 nondegeneracy excludes zero, so $u=Gw$. The statement uses the full domain, including all silent probes. If w is zero, universal silence forces u zero. If u may collapse to zero, that vacuous option has to be included.

On a restricted probe set D the exact condition instead is

$$G^{-1}u\in\operatorname{span}(D\cap w^\perp)^\perp.$$

This is a comparison condition on available profiles. It does not issue $Gw$ as a permitted port. For two independent invertible common words G and H on the two arguments, preserving all old zeros on **all** pairs therefore forces $G=H$, by applying the preceding argument to each nonzero w. The converse is F18. This is a rigidity of common transport, with no existential physical conclusion.

## The exact local rule, including simultaneous moves

The following test uses only which existing residents an actor hits and which of those actually move. Supply a family L of presently silent pairs whose negative answers are to remain usable. For a proposed common turn by a let $h_i=B(a,v_i)$ and let $s_i$ indicate participation in this turn. Put $v'_i=v_i+s_i h_i a$. The signed orientation of the product is immaterial to this comparison. Bilinearity, symmetry and self-silence give

$$ B(v'_i,v'_j)=B(v_i,v_j)+(s_i+s_j)h_i h_j. $$

Build a graph on the sites hit by a. Join i and j exactly for an obligation in L between them. Call the selected sites M. Then

**Theorem 1.** The old obligations that fail are exactly the edges crossing from M to its complement. All survive iff M is a union of connected components. With required movers R and required fixed sites F among the hits, the least permitted set containing R is the union of its components, and it exists iff this union misses F. With releases allowed the minimum number of pair obligations to lift is the minimum R–F edge cut.

Proof. The displayed formula gives a rise precisely on an edge with unequal selection bits. Equality propagates along paths. Selecting exactly the components meeting R works when disjoint from F. With releases, for any admissible M every crossing edge must be lifted and lifting exactly those edges suffices. Minimize this cardinality over M. Required and held sets must themselves be disjoint. If only single-target writes are permitted, the sole moving site must have degree zero in this graph. Testing one prescribed pair is the two-vertex version. [Lean](refusal/Release.lean) proves the comparison identity, pair criterion, propagation, least closure, fixed-side obstruction and iteration across unreleased edges.

This is the most permissive **step relation** preserving the given active obligations, uniform over actions of this form. Removing a further restriction outside a crossing is safe for those replies. Allowing a single crossing gives a one-step counterexample at a reachable cut. The step test iterates by induction until release. If each negative comparison is immediately protected, recompute the graph at each cut. If only actually delivered refusals are binding, use exactly those still outstanding. Granting either entitlement is additional. No optimality over different obligations or actuator menus is asserted.

The same identity gives an exact accounting for a purely sequential pass over one required component. With each member turned once and no new obligations added during that pass, after a prefix S the initially silent obligations currently positive are precisely its edge boundary. The least possible peak is the graph's cutwidth. With $f(\varnothing)=0$, compute

$$f(S)=\min_{v\in S}\max\{f(S\setminus\{v\}),|\partial S|\}.$$

Condition on the last vertex and then attain the bound by appending it to an optimal order for the smaller set. The boundary is measured in the original component. This counts concurrent conflicts. It is different from a permanent release count. No nontrivial connected block can be serialized without a conflict at a visible intermediate cut. Hiding cuts or committing several writes atomically is a new permission.

## How long can one refusal survive without a guard?

Here the graph has a different meaning. Its edges are **positive** comparisons. Keep two distinct positions W and C. Let S be a fixed menu of eligible internal actors. Work on the induced positive graph on $S\cup\{W,C\}$. Actors may themselves change. Every legal action is a resident positive write with source in S or at an endpoint. Each internal actor may act on C whenever positive. Additional destinations are allowed. No excluded position can be used later as a source. Until release, there is no bound on the choice or number of these steps. If a formulation withholds some of these direct writes, the lower bound remains but the upper bound may fail.

**Theorem 2.** For an initially silent pair the exact minimum number of effective writes until it becomes positive is $d(W,C)-1$ for finite distance d, and infinity for disconnected endpoints. Keeping W and every internal actor fixed as payloads already attains the finite bound by writing C alone.

Proof. A write $i\to j$ keeps the edge ij, toggles the links from j to the other neighbors of i, and changes no other edge. Inactive destinations outside the induced graph have no effect. In the new graph take a simple shortest path. A newly created link through j can be replaced by two old edges via i. If two incident new links occur together, replace the two-edge segment through j by two edges through i. In all cases this gives an old walk of length at most one greater, even if a vertex repeats. Thus no update connects components or shortens distance by more than one. The grade operation is involutive, giving the reverse bound too.

Conversely take a shortest path $W=v_0,v_1,\ldots,v_d=C$. It has no chord. Use $v_{d-1},\ldots,v_1$ successively on C. Each actor hits exactly the next path member among the accumulated summands, so each call is effective. W hits only the last added summand $v_1$. This attains the lower bound. The argument needs no measurement of an actual shortest path to establish the existence claim.

![A five-edge path and the four effective writes that first join its endpoints](evidence/rf-distance.svg)

Consequently the weakest structural condition for **this** refusal to be safe on every continuation of that menu is separation of the endpoints in the initial induced graph. For entry protection through at most k effective writes the exact test is $d>k+1$. If one can only retire internal actors, the minimum retirements are exactly a minimum internal vertex separator. This is distinct from the edge cut of Theorem 1. There need be no greatest safe actor menu. In a four-vertex chain each interior actor alone is safe, their union is unsafe. This explains why a single weakest permission set cannot be inferred without a specified order on repairs.

## Two maximal static menus for a whole W row

For this corollary W itself may not act. Each enabled other actor may write any distinct resident on a hit, including W. Only the actor menu is fixed. Use the hot and cold terminology of [77](REPORT-77.md). A hot actor hits W. A cold position is another position silent to W.

* **Protect just the entry zeros.** Exclude precisely hot actors hitting some entry cold position. Each excluded actor alone could promote that position. Conversely any path from W to an old cold position through eligible actors has a first hot-to-cold edge, impossible after this exclusion. Apply Theorem 2.
* **Protect all zeros as they arise.** Exclude precisely hot actors hitting any other non-W position. An actor hitting a cold position violates the rule in one write. If it hits another hot position, writing that position twice first drops its reply and then raises it. Both steps remain effective. Conversely, each surviving hot actor meets only W. Cold actors cannot write W or these isolated hot actors. Their writes preserve the W row and all those isolations. An isolated hot actor can write only W, preserving the row and the isolations too. Induct. The same classification holds with W held fixed as a destination.

The menus are maximal by inclusion because every excluded actor individually gives a counterexample. On E the first menu is P3, P4 and J. The second is P3 and J. On U both menus are P2 and J. These are mathematical restrictions on control, without a mechanism for granting them. A live step rule can be less restrictive than a static actor menu. In particular it can permit one drop while disabling the immediate repetition.

**Conclusion.** The primitive algebra determines how a refusal is transported, how it can fail and exactly which static separations suffice in this model. It never identifies an old negative reply with an indefinite entitlement at its former positions. [79](REPORT-79.md) tests that proposed identification against the actual gate, including the consequences of demanding it for composites.
