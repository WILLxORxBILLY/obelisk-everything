# When the interior becomes unavoidable

**Obelisk · 11 December 2026 · A conditional theorem and its converse**

Take the cell already in Obelisk's locked example. Swap its two setpoint depths. The result is exactly the example point in the interior. Now give someone a complete assignment that uses this interior point **once**. Can they change the pairings everywhere, preserve all the recorded totals and put every name in the cell domain?

**Deciding whether that repair is possible takes polynomial time if and only if $\mathrm P=\mathrm{NP}$.** This holds even when keeping either side fixed makes repair visibly impossible on a triangle. The only varying input needed is which names appear together. The same two rational depths suffice for every formula. In Obelisk’s own matrix chart the quantity to minimize is the sum of positive remainder determinants. On these instances the answer is exactly zero or $5/64$.

[Move the interior point](index.html#lab) · [Inspect the reduction](TwoSides.lean) · [Run a formula](repair.py) · [Check the logs](verify.log)

## What Obelisk supplies

The [locked primitives](/Users/will/Developer/obelisk-v6/core/Obelisk/Primitives.lean#L54-L84) define a cell by two tests. Its two setpoints must belong to the cone, and the site itself must be exterior, including the interface. On one meridian the [pair coordinates](/Users/will/Developer/obelisk-v6/core/Obelisk/Pairs.lean#L30-L72) are $x=1-h$ and $y=r$. Cell membership is exactly $0<x\le y\le1$. The [swap](/Users/will/Developer/obelisk-v6/core/Obelisk/Geometry.lean#L31) exchanges the depths.

Take any $0<a<b\le1$. Write $C$ for the strict cell and $A,B$ for its two projections in this note. Here $A$ is a local label for the first projection. The apex never enters. The last column uses the existing examples $a=1/2,b=3/4$.

| Point | Depths $(x,y)$ | Bits $[x=a],[y=b]$ | Actual $(r,h)$ |
|---|---|---|---|
| $A$ · radial setpoint | $(a,a)$ | 10 | $(1/2,1/2)$ |
| $B$ · vertical setpoint | $(b,b)$ | 01 | $(3/4,1/4)$ |
| $C$ · sample cell | $(a,b)$ | 11 | $(3/4,1/2)$ |
| $I$ · swapped cell | $(b,a)$ | 00 | $(1/2,1/4)$ |

**All four pass the two setpoint tests.** Only $I$ fails the site test $1-h\le r$. The signed departure $r+h-1=y-x$ takes values $0,0,b-a,a-b$ respectively. [OneSite.samples](OneSite.lean) verifies the exact examples, including the strict interior and the swap.

**The added experiment.** Take the [separate radial and vertical records](/Users/will/Developer/obelisk-v6/core/Obelisk/Readings/SetpointPairing.lean#L52) of $A,B,C$, each occurring once. Read each list up to permutation. Require those same two lists on each specified triple of distinct names. A name denotes one point wherever it occurs. This experiment adds shared observations to the geometry. The primitives alone do not demand a network or any particular triple.

The radial list is $[a,a,b]$ and the vertical list is $[a,b,b]$. Look for the single radial $b$ and the single vertical $a$. If they occur at distinct positions we have $B,A,C$. If they coincide we have $I,C,C$. These exhaust all nine orders, six in the cell domain and three with an interior point. Even the sum of signed departures is identical in both cases.

## The invariant is a minimum overlap

Write $H$ for the incidence matrix of the triples. Every name occurs. Let $\mathcal E$ consist of subsets of names that meet each triple exactly once. The names receiving radial $b$ form one such set $R$, and those receiving vertical $a$ form another $V$. Conversely every ordered pair of these sets specifies the two depths of every point. The interior names are **exactly** $R\cap V$. Thus

$$
\boxed{D(H)=\min_{R,V\in\mathcal E}|R\cap V|.}
$$

[Overlap.supports](Overlap.lean) proves the stronger statement for any prescribed set of interior names. It is realizable exactly when it is an intersection of two exact covers. Taking the smallest cardinality gives the displayed invariant. Count each name once even if it occurs in many rows. Put $D=+\infty$ when there is no matching of the records even with the interior allowed. This number is independent of the strict depths, the meridian, and all row and name permutations. If $a=b$ the experiment collapses to a single point. A successful all-cell assignment exists exactly at $D=0$.

### Read the overlap from the remainder form

There is a way to recover $D$ directly from the [Obelisk matrix chart](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/FormBoundary.lean#L97-L111). Write $M_i=\rho_i-h_i\mathbf{1}/2$ for the remainder, with $\rho_i=(\mathbf{1}+u_i X+v_i Z)/2$ and $u_i^2+v_i^2=r_i^2$. The choice $(u_i,v_i)=(r_i,0)$ always works here. The following calculation is independent of that choice.

$$
4\det M_i=(1-h_i)^2-r_i^2=x_i^2-y_i^2.
$$

The two setpoints give zero. The strict cell gives $-(b^2-a^2)/4$ and its swap gives $+(b^2-a^2)/4$. Write $[t]_+=\max(t,0)$. For any allowed assignment the positive part therefore selects precisely the interior names. [FormOverlap.on_record](FormOverlap.lean) checks this from the existing remainder form, for every name and any valid chart reading. Summing once per name gives

$$
\boxed{\min_{\text{same records}}\sum_i[\det M_i]_+
=\frac{b^2-a^2}{4}\,D(H).}
$$

For the locked sample, the coefficient is $5/64$. Thus the formula construction below asks whether the least possible positive determinant sum is **zero or exactly $5/64$**, regardless of the number of clauses. The location of the positive term may move. The gap does not shrink.

A signed sum would miss the distinction. On every row the sum of determinants is $-(b^2-a^2)/4$ in both pairings. A diagnostic must retain the individual signs before summing. The choice to minimize positive parts is an observable defined here. The matrix chart supplies its normalization. Neither the chart nor this identity specifies a physical relaxation process for reaching the minimum.

For a version expressed directly in Obelisk's departure, let $d_i$ be the number of occurrences of name $i$. Each use of the interior raises the sum of absolute departures on its row from $b-a$ to $3(b-a)$. In a regular system with every $d_i=d$ and $m$ rows,

$$
\min\sum_{i}d\,|r_i+h_i-1|=(b-a)\big(m+2dD(H)\big).
$$

For nonuniform incidence the same calculation minimizes the weighted overlap $\sum_{i\in R\cap V} d_i$. This explains exactly what a measurement of absolute departure would add to signed totals.

Take a cubic graph. Its edges are names, and its vertices give triples. Now $R,V$ are perfect matchings. Removing two disjoint matchings would leave a third. The [exact enumeration](evidence.py) compares two networks of ten rows and fifteen names with the same binary nullity six.

| Network | Single matchings | Ordered pairs | All cells | Exactly one interior | Minimum |
|---|---:|---:|---:|---:|---:|
| Pentagonal prism | 11 | 121 | 30 | 30 | 0 |
| Petersen | 6 | 36 | 0 | 30 | 1 |

On Petersen the six equal pairs put five names inside. The thirty unequal pairs put one inside. **Each of the fifteen names is the sole interior point in exactly two assignments.** No individual name must stay inside. The need for one survives every reassignment. [Full histogram](evidence.log)

### Every local choice survives, yet the global choice can fail

Suppose each name occurs twice, joining two different rows. Regard the rows as vertices and the names as edges. Assume this cubic graph is simple and **bridgeless**, meaning that deleting any one edge leaves its component connected. Then **every one of the nine possible ordered readings at any single vertex extends to a full assignment of the endpoint lists**, with interior points permitted elsewhere. In particular, every name can individually take any of the four points.

To see this, give every edge weight $1/3$. The weights at a vertex sum to one. Every set of an odd number of vertices has an odd number of edges leaving it, by counting degrees. That number is at least three because there is no bridge. Thus every odd cut has weight at least one. By [Edmonds' matching polytope theorem, stated as Theorem 2 here](https://home.zcu.cz/~kaisert/papers/union.pdf#page=3), these weights are a convex combination of perfect matchings. Every edge therefore occurs in some matching. At the chosen vertex pick one matching through the desired radial position and another through the desired vertical position. They can be chosen independently. This realizes the specified row.

There is also a sharp bound. Write $n$ for the number of names. Each matching contains $n/3$ names. [Kaiser, Král’ and Norine, Theorem 1](https://home.zcu.cz/~kaisert/papers/union.pdf#page=2) guarantee a pair covering at least $3n/5$ distinct names. By inclusion and exclusion,

$$
0\le D(H)=\frac{2n}{3}-\max_{R,V}|R\cup V|
\le \left\lfloor\frac{n}{15}\right\rfloor .
$$

So fewer than fifteen names guarantee a cell-only solution in this class. Petersen attains equality at fifteen. This is a translation of an existing extremal matching theorem into the geometry. The graph-theoretic bound and the matching facts about Petersen are established results.

A bridge behaves differently. Each side of a bridge has odd order by the same degree count, so **every** perfect matching must cross it. If a relaxed assignment exists, the bridge name is individually forced into the interior. In the bridgeless case every single position is free, yet simultaneous avoidance is still NP-complete. To restrict [Holyer's cubic problem](https://epubs.siam.org/doi/abs/10.1137/0210055) to this case, send any input with a bridge to Petersen, a fixed negative instance, and leave every other input unchanged.

The full local support statement and the bound apply to the bridgeless cubic family. The formula construction below allows names with other occurrence counts. It proves the separate promise about a supplied assignment with one interior point.

## Fix one side and the remaining problem is linear time

Keep $R$ fixed. Delete its one name from every triple, leaving an edge between the other two names. A disjoint $V$ must choose exactly one end of every remaining edge. This is precisely a two-coloring. One traversal returns a repair or an odd cycle certifying that this particular $R$ cannot work. Interchanging radial and vertical gives the other test. [Overlap.fixed_side](Overlap.lean) checks this equivalence.

This also explains Petersen. The complement of each perfect matching consists of two five-cycles. No choice of first matching leaves a bipartite complement. The [interactive enumeration](index.html#lab) lets you change both matchings.

The two stages have different costs. With one assignment fixed, finding a compatible second one is easy. With both free, the choice of first assignment must anticipate the global compatibility of the second. In the cubic case even finding a first matching on its own has a [polynomial algorithm of Edmonds](https://ftp.eecs.umich.edu/~pettie/matching/Edmonds-paths-trees-flowers.pdf). The paired problem includes [Holyer's cubic edge-coloring problem](https://epubs.siam.org/doi/abs/10.1137/0210055).

## One interior point can carry any 3-SAT question

Here is the explicit reduction. It proves a stronger statement than hardness on arbitrary inputs. The input includes a complete assignment with just one interior name $z$, plus a short certificate that neither one-sided repair works.

1. **Make a connection.** For an edge $xy$ require one ordinary record on $(x,y,p)$ with a new private name $p$. When all three are cells, this is feasible exactly when $x\ne y$ in point values. The missing third value is unique. This is [OneSite.edge_iff](OneSite.lean).
2. **Encode truth.** Make a triangle of names $r,t,o$. Normalize their values to $C,A,B$ respectively. The ordinary all-cell records permit every permutation, so the triangle needs no prescribed colors. Make each variable and its negation adjacent to $o$ and to each other. They must take opposite Boolean values $C,A$. Include a switch $s$ and its negation the same way.
3. **Test a clause.** A new triangle with each corner joined to one of three Boolean inputs is feasible exactly when the inputs are not all equal. If they agree, only two values are available on the whole triangle. Otherwise put the two Boolean values opposite suitable inputs and the spare value at the remaining corner. Call this condition $N$. For each signed clause $(x,y,w)$ use fresh complementary pairs for $u,v$ and impose
$$
N(\neg s,x,u),\qquad N(\neg u,y,v),\qquad N(\neg v,w,\mathrm{false}).
$$
These extend exactly when $\neg s\lor x\lor y\lor w$. If every term is false, the first two tests force $u=v=\mathrm{true}$ and the last fails. Otherwise choose $u=\neg(\neg s\lor x)$ and $v=\neg(\neg u\lor y)$. Hence $s$ can be true exactly for a satisfiable formula. [Inevitable.contract](Inevitable.lean) checks the arbitrary list of clauses.
4. **Expose the interior.** Add a final row $(r,s,z)$ with a fresh $z$. Supply $s=\mathrm{false}$, all variables false, $u=v=\mathrm{false}$ in every clause, and fill the private points locally. The final triple is $C,C,I$. Every other point is a cell. If the formula is satisfiable, take $s=\mathrm{true}$ and the final row becomes $C,A,B$. Conversely an all-cell last row forces $r\ne s$. Normalizing the triangle now gives $s=\mathrm{true}$ and a satisfying assignment. In the variant where only $z$ may be interior, unsatisfiability forces $r=s$, so the only possible last row is $C,C,I$. This last conclusion also holds without choosing a palette orientation.
5. **Block each separate repair.** Add paths $r$–$l$–$s$ and $r$–$q$–$s$. In the supplied solution take $l=A,q=B$. These paths never restrict the values of the two ends, since at least one third value always exists. In an all-cell solution $r\ne s$ forces $l=q=z$. The supplied $l,q$ differ in both depths. Both endpoint assignments must therefore change. More explicitly, freezing the radial assignment leaves the triangle $r,l,s$ in the residual graph. Freezing the vertical one leaves $r,q,s$. [TwoSides.lean](TwoSides.lean) checks the free paths, supplied assignment, simultaneous equivalence and required changes without assuming a palette for the latter.

With $k$ variables that occur and $m$ clauses the augmented graph has $7+2k+13m$ vertices and $10+3k+24m$ edges. Add one private name per edge and the last name $z$. This gives $11+3k+24m$ records. All names may change value in the repair. Only the recorded totals and the occurrences of names are fixed.

$$
\boxed{D(H_F)=\begin{cases}0& F\text{ satisfiable},\\1&F\text{ unsatisfiable}.\end{cases}}
$$

The supplied witness gives the upper bound even if other locations are allowed to carry the interior. In this unrestricted version $D=1$ alone makes no assertion about which name is inside.

## What follows from P = NP

Given an integer bound and a list of records, a candidate pair of exact covers certifies $D\le k$ in polynomial time. Assuming $\mathrm P=\mathrm{NP}$, decide each threshold and find the minimum by binary search. Recover the assignment by successively fixing the two bits of each name, asking whether a completion still exists. Every such question has the same polynomially checkable witness. For a finite minimum one may also ask, name by name, whether some minimum avoids it or uses it. Thus the assumption yields the minimum, a witness, and both the union and intersection of the optimal interior sets.

Conversely, deciding whether to remove even the one supplied interior point solves [3-SAT](https://theory.stanford.edu/~trevisan/notes/complexitynotes01.pdf#page=14) by the construction above. A polynomial procedure deciding inevitability also suffices by flipping its answer. The [P versus NP question](https://www.claymath.org/millennium/p-vs-np/) remains open. No step bounds the unrestricted search by a polynomial without that assumption. Nor does the assumption here give an exact count of all repairs.

[repair.py](repair.py) constructs the rows and supplied points, then discards the formula during the repair search. It propagates permitted point values and branches when propagation stops. On every success it checks the original depth lists and decodes a truth assignment. On all 4,161 ordered formulas using two variables and up to two clauses, both one-sided repairs failed, yet 4,157 joint repairs succeeded. Direct truth tables agreed in every case. The [two matched examples](repair.log) have 97 names and 62 records each. Replacing one repeated positive clause by its negation changes the answer from zero interior names to one.

## A second derivation inside Obelisk

For a nonempty connected network with one strict rational seed, [Join.lean](Join.lean) checks equivalence of the following existence questions.

* Do the endpoint records have an all-cell realization?
* Can two binary vectors $u,v$ satisfy $Hu=Hv=0$ over $\mathbb F_2$ and cover every name, so $(u_i,v_i)\ne(0,0)$?
* Can nonzero two-cell words close under addition on every triple, commuting both before and after the existing [triality turn](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/EmergentTriality.lean#L148-L204)?
* Can complex numbers $|z_i|=1$ sum to zero on every triple?

The two bits in the first table come directly from setpoints. On any all-cell row each bit occurs twice. Conversely three nonzero pairs summing to zero must be $10,01,11$ in some order. The two commutator readings select a single three-word orbit throughout the connected network. Unit complex phases summing to zero form an equilateral triple, and shared names propagate its unordered set.

These are equivalences of feasibility. The [triality calculation](triality/README.md) shows what the second reading costs. On Petersen the first reading admits 720 assignments. The second leaves none. The turn can change commutation, so it is not simultaneous unitary conjugation. Interpreting the phases as perfect messages requires the additional preparation and readout assumptions in the [previous experiment](../inevitability/README.md). The geometry alone supplies no physical computation of an NP witness.

## What the solver can eliminate today

[records.py](records.py) takes rows of the form `["1/2","3/4","x","y","z"]`. It computes an exact all-cell count, an actual point assignment and every pair of names forced to coincide. Across different strict seeds a shared name must be their common diagonal point, if one exists. [Endpoint.different_seeds_force_agreement](Endpoint.lean) checks that claim. After intersecting the allowed corners, the solver fixes shared points using a reference triangle for each seed, factors out its six permutations, and multiplies independent counts. In [the example](case.log), four assignments survive and $x=y$ in all four.

For one seed the [binary fold](solver/README.md) retains only the two partial parity sums crossing each cut. If $w$ is the maximum dimension of the intersection of the two column spans for the supplied tree, at most $3^w$ entries survive per cut. For $w=O(\log n)$ this gives unconditional polynomial time, including counts and equality witnesses. A chain of 512 rows has $3\cdot2^{512}$ assignments and needed at most nine entries. Conversely, certain complete bipartite examples require exponentially many explicit entries in the side size on every tree even though the total count has a short formula. A lower bound for these tables leaves open other representations.

The [longer-row analysis](profiles/README.md) separates the number of compatible cell types from row length. Already five occurrences can support six pairwise compatible cells. The three choices here follow specifically from the seed and its two projections.

## Reproduce the work

~~~sh
python3 -B records.py < case.json
echo '[[1,1,1],[-1,-1,-1]]' | python3 -B repair.py
python3 -B repair.py --check
python3 -B verify.py
~~~

Python uses only the standard library. The last command also needs Lean 4.36.0 and the compiled v6 core and Mathlib. Set `OBELISK_REPO` if the v6 checkout is elsewhere. The local checkout used here was `ceac0e4a57cbd69af78431688a9c2bbad9e34909`. [verify.py](verify.py) builds the ten proof files one at a time in a temporary directory and compares saved output for all eight Python runs. [Verification transcript](verify.log)

Lean checks the geometry, the determinant contribution, interior sets and one-sided test, bit extraction and inverse, typed local constructions and their extension over arbitrary clause lists, the two paths, the triality result and the phase equivalences. The explicit graph assembly, input-size bounds and complexity arguments are written proofs. Python checks the implementations on finite cases. Nothing changes the locked core. Source links to the v6 checkout and previous experiments refer to the local workspace. The [offline reader](index.html) bundles all four chapters and the interactive calculation. Rebuilding it with [render.cjs](render.cjs) requires Node, marked 4.3.0 and KaTeX 0.16.22.
