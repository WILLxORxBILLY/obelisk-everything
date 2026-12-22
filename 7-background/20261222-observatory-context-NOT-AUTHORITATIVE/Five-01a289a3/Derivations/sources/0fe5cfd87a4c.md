# What does one distinction forbid?

[Rotate and edit the table](index.html) · [8100 px](triangle.png) · [Vector](triangle.svg) · [Verification](check.log)

## The Free Triangle Theorem

Suppose B is just a symmetric yes/no table with negative diagonal. Fixing B(a,b)=1 still allows all four assignments to B(a,c) and B(b,c) for three distinct positions. [Other.free](Triangle.lean) constructs all eight raw triangles. No claim about other pairs follows from a raw positive answer alone.

## The Forbidden Triangle Theorem

Call two positions distinguishable if their answers differ somewhere. For the original table itself write

    D(B)(x,y) = 1 iff some t has B(x,t) different from B(y,t).

No new external probe is needed. If B(x,y)=1 and B(y,y)=0, y already witnesses the difference. At that very column any third position must differ from one of those two answers. Across all columns it can differ from both positions. Thus D cannot have a triangle with exactly one positive pair. This follows from ordinary equality of answers. No transitivity rule on B, conservation law or bound on positions was imposed. The load-bearing input is that a given position has an answer at the same column in both comparisons. With unrelated readings in different contexts the deduction does not apply.

[Other.triangle, native and realization](Triangle.lean) give both directions. Any symmetric negative-diagonal table R avoiding this triangle is its own profile distinction table. If R(x,y) is positive, column y separates the rows. If their rows differ at t and R(x,y) were negative, the three positions would have exactly one positive edge. Thus there are no other restrictions in this model. Any partition separating the specified positive endpoints can occur, by declaring positions in different groups to compare positively. Three positive edges are possible here. For a single binary column rather than full profiles, three positives would be impossible too.

## The Fixed Point Theorem

[Other.necessary and exact_record](Triangle.lean) apply [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean) with input position x, arbitrary record r(x), and target the entire original row B(x,·). Recovery holds iff r separates every pair distinguished by D(B). The row D(B)(x,·) achieves that lower bound. Identical original rows give identical D rows, and distinct original rows are distinguished by their D rows. Therefore

    D(D(B)) = D(B).

This is equality of the two derived tables, with no assumption that a physical process repeats. Recovering original rows here is for a fixed table with a decoder allowed to depend on B. D alone does not reconstruct an unknown table. The decoder is defined only on attainable records.

## The Surviving Groups Theorem

Keep the indexed yes/no comparisons of whether the full profiles differ. Remove up to k unordered pairs, with the omitted locations known. Keep every position. There is no backup record. This experiment tests the consequences of the exclusion. Nothing demands the experiment occur. Losing a position or a raw answer is a different problem.

[Other.core_stable](Survival.lean) applies the fibre theorem to the visible comparisons and the target consisting of all equal-profile groups of size at least k+2, with their memberships. Suppose two possible tables agree on every visible comparison but split a group of size m in one of them. Pick two separated members of that group. Their edge must be missing. For each additional member at least one of its two links to them must be missing. This takes at least m−1 missing pairs. The reverse argument prevents a large group from gaining new members. This works on arbitrary position sets.

[Other.exact_finite](Survival.lean) proves the converse for finite sets over all profile assignments. Any target recoverable under every allowed omission must factor through those large groups. Isolate a member of a group of size at most k+1. At most k answers change, so omitting those pairs produces a collision. The fibre theorem requires equal targets. Repeating this argument splits every small group into singletons. These are logical equalities of target values, with no assumption that the intermediate changes occur.

[Other.exact_all](Survival.lean) handles arbitrary sets. A stable target must agree between any two tables with the same large groups whose disagreement is confined to finitely many positions, and this is sufficient. Infinitely many distinct small groups cannot necessarily be reduced by a finite chain. The proof represents profiles by sets of positions. This permits every equality pattern on the given set, since a position can be coded by the set of all positions equal to it. No upper bound on the number of different profiles is assumed.

## The Last Link Theorem

[Other.collision, one_more and threshold](Sharp.lean) use the same v7 theorem for the following particular target. Do the m specified positions all have identical profiles, where m ≥ 2? The target is guaranteed recoverable iff k < m−1. At the boundary, hide the m−1 comparisons joining one member to all others in the group. A single group and a group with just that member separated leave identical readings and opposite answers. One restored comparison from that member to any other in the group suffices for this mask. All other members are already mutually comparable. This is an exact one-bit repair for this collision. It is not a single bit chosen in advance for every mask. In particular no individual missing edge is guaranteed recoverable for unrestricted profiles.

## Replay

Run ./check.sh with Lean 4.36.0 and Python 3. MATHLIB_ROOT may point to a checkout with matching prebuilt packages. The default is ~/Developer/obelisk-v6. Recovery.lean is an unchanged copy of the read-only v7 core source. No Lake build is used. check.py tests all labeled symmetric negative-diagonal tables with one through six positions. It separately computes connected components of the collision graph at every loss budget. Two valid tables collide for some mask iff they differ on at most k unordered pairs. viewer.cjs uses Node and Playwright with PW_PATH and CHROMIUM if needed. The diagrams are layouts, not physical geometry.
