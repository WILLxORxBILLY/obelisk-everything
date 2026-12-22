# The inactive contacts that determine selection at Γ

[Interactive experiment](Index.html) · [Census](classes.csv) · [Obstructions](obstructions.json) · [Native four-input program](Four.obl) · [Core replay](receipt.json) · [Research synthesis](Report.md)

## Exact question

Keep the [receiver D contact law](../participation-trace/selector/Probe.lean#L168) and the [earlier two-direction repair calculation](../gamma-joint-01a2913b/Report.md). Change only which static pairs are adjacent, preserving each static degree. When does the resulting repair comparison define a unique viable action? When can the graph alone distinguish a viable actor? What is the minimum additional contact information at a particular decision? These are finite results for the stated family. They supply no new law requiring a repair to be enacted.

The motivating distinction is the loss of response to a change under otherwise accurate compression in [Pélissier](https://arxiv.org/abs/2612.16195). I used a finite rewiring intervention. There is no continuous parameter, derivative or waiting-time model. The [zero-error distributed compression paper](https://arxiv.org/abs/2612.16398) motivates specifying probe access. Its coding rates do not give the small-case lower bounds here.

## 1 · Audit scope

Let M be the adjacency rows of a simple undirected graph on B,C,E,F,G,H,I,J with degrees 3,3,5,5,5,4,4,3 in this order. Bits run from least significant to most significant. D has a fixed leaf A and is additionally linked to the static ports in mask x. For a static sender i, Lᵢ contains its strictly lower-degree static neighbors. The sender is admitted precisely if xᵢ = 1 and exactly one bit of x lies in Lᵢ. The next mask is x XOR Mᵢ. Degrees of the two compared active ports both rise by one, so static degrees suffice. Only D can receive. Viable edges form the greatest fixed point obtained by repeatedly removing dead ends. This is an admissible-future calculation on current states. No schedule is present.

For a candidate pair (i,D), take the least hypothetical extension making the repeated ordered F19 crossing admissible in **both** initial directions. Preserve the old graph as an induced subgraph. Split outside ports by whether they touch i alone, D alone or both. Each group needs one dedicated outside-degree-zero vertex. A already supplies D's. A new sender leaf and new common marker supply the other two. If the three resulting group sizes are a,b,c, a member of the first group with positive external degree d needs at least max(0, a + max(b,c) − 1 − d) further contacts. Rotate the formula for the other groups. Silent helper ports can supply all the deficits. This follows from the [three-phase proof](../gamma-joint-01a2913b/Report.md#2--exhaust-the-joint-crossing-without-a-clock). [independent.py](independent.py) instead computes shortages by explicitly updating the graph through both sets of three phases and checks the repaired graphs directly. The original marker identity and admission of other pairs need not be preserved by this virtual extension.

The cost record is the descending list of required additional contacts on the eight static ports, with zero at the sender and on silent ports. The three fixed new edges are common to every candidate. A least candidate has no larger entry at every rank than every competitor. When no least list exists, retain all undominated candidates. Comparing ranks ignores physical endpoint names. No scalar exchange rate or tie preference is supplied.

## 2 · The degree-controlled census

[census.py](census.py) fills each upper-triangular adjacency row with exactly its outstanding degree. Each labelled graph appears once. An independent recurrence that removes a maximum-degree vertex and recurses on residual sorted degree lists also gives 4,078. Every isomorphism preserves degree, so the 3! × 2! × 3! permutations inside degree groups suffice to partition the family into 87 disjoint orbits. D and A stay marked. One representative per orbit is used below. These fractions describe classes, with no probability model.

|Scope|All classes|With viable states|With a live choice|Unique least at every live choice|
|---|---:|---:|---:|---:|
|Degree sequence fixed|87|58|53|10|
|Also full binary rank|35|26|25|6|
|Full rank and at least 18 branching preparations|16|16|16|2|

In labelled counts, 594 of 2,718 branching graphs have unique least candidates everywhere. The original graph belongs to the ten. Its 97 viable preparations, 119 events, all ranked lists and all 18 decisions reproduce the saved result. The 7,509 events in the independent check count one representative per class. No computation here asserts that a new graph has the old 29 operating classes.

## 3 · An exact alternative to uniqueness

Fix a prepared graph P = (M,x), and let H be the permutations preserving M and x. The Pareto menu U(P) respects relabelling by construction.

**Lemma.** On a finite isomorphism-closed family of prepared graphs an equivariant deterministic choice in U exists exactly when each H fixes at least one member of U(P).

Necessity follows by applying a symmetry to the proposed answer. For sufficiency choose a representative of every orbit and one fixed member of its menu. Transport the member by a relabelling to every other point. Two transports differ by a stabilizer element, so the answer is well-defined. This existence proof does not select which fixed member to use, give a local distributed algorithm, or force a physical action.

[symmetry.py](symmetry.py) applies this test. Ten branching classes always have a unique least choice. In 21 more every preparation has a fixed undominated option, but at least one preparation fails uniqueness. In each of the remaining 22 classes there is an actual two-actor menu swapped by a symmetry. The last obstruction persists if the cost rule is dropped entirely. Thus 31 of 53 branching classes permit some equivariant choice on all viable states. Only ten obtain it from the stated comparison alone.

Across representatives 383 preparations have multiple undominated options. In 220 no undominated actor is fixed. Of these, 152 pairs compare positively, 36 are silent yet fail admission in at least one order and 32 admit both orders to the same endpoint. Thirteen of the 220 have another, dominated actor. Every one of the 22 obstructed graph classes contains a case with no third actor and no legal commuting two-send diamond. Treating every tie as an exchange of independent sends therefore fails.

A concrete obstruction uses static rows 14,13,59,87,236,212,184,112 and mask 237. Only H and I are viable. They compare positively, so sending either removes the other's positive contact. A symmetry interchanges them. An equivariant unordered set of alternatives remains well-defined. Any rule returning one of them deterministically needs a distinguishable extra input or a different target.

## 4 · The exact decision at 56

Fix mask 56, the active triangle F,G,H and precisely the viable menu F,G. Both senders have static degree five. H has degree four and is the unique lower common witness for both. E and I are the unique inactive static vertices of degrees five and four respectively. The other three inactive vertices have degree three. These designations use the prepared comparison structure.

For a candidate s, let eₛ and iₛ be its contacts with E and I. There are three inactive neighbors of s. Under the earlier extension, the sender-only, D-only and shared group sizes are 4,1,3. The inactive neighbors of s need 7 minus their static degree in additional contacts. The two active common neighbors contribute 3 and 2. The remaining positions give zeros. Replacing a degree-three neighbor by E changes one 4 to 2, while replacing it by I changes one 4 to 3. Sorting gives a chain.

|Contacts to E,I|Sorted deficits|Total new links including the three compulsory ones|
|---|---|---:|
|00|4 4 4 3 2 0 0 0|20|
|01|4 4 3 3 2 0 0 0|19|
|10|4 4 3 2 2 0 0 0|18|
|11|4 3 3 2 2 0 0 0|17|

Thus comparing 2eₛ + iₛ is a consequence of the derived deficits. The larger value has the smaller demand. The coefficients summarize degree differences rather than an assigned objective. The row 00 is algebraic and never attained in the viable matched domain. This two-bit profile compares against inactive ports E,I. They need not compare positively with one another, so there is no inference that E,I are an F5 frame.

**Flip.** The original rows 76,84,59,181,110,156,147,104 become 76,84,107,181,234,156,23,56 by replacing E–G and I–J with E–I and G–J. The full-rank graph changes isomorphism class. F keeps profile 10 while G changes from 11 to 01. Both G and F remain viable. Only the preferred sender changes among the visible choices. The successor for G changes as well. No claim of identical full histories is made.

[All 34 degree-preserving two-edge switches](switches.json) give 170 matched branching preparation comparisons with the same viable menu. Seven become ties and four flip. Restricting to full-rank non-isomorphic changes gives 16 switches, 71 matched comparisons, four ties and one flip. A change in an endpoint row is required for these flips. If x, degrees, menu and the contenders’ rows are fixed, the deficits are fixed as well.

## 5 · Information and computation have different prices

The full-rank 56 study includes 156 labelled wirings, representing 15 isomorphism classes with the preparation marked. F wins 48, G wins 48 and 60 tie. Rank removal adds 126 cases and preserves the derived ordering. On the full-rank domain, a second neighborhood refinement separates 36 of the tied cases. In the other 24 an actual automorphism exchanges the actors. Neighborhood refinement starts with degree and active status and then appends the multiset of neighbor colors. Refinement revealing a difference does not say which actor should win.

The target is the three-valued comparison result, including the tie. The decoder knows the family, preparation and menu. It can request individual unmodified static adjacency entries. Among the 28 possible entries, the **unique** sufficient fixed set of size at most four is EF, EG, FI, GI. [verify.py](verify.py) tests every subset of size zero through four and independently tests adaptive queries by recursion. A residual set can be answered at depth d if it is homogeneous or a query splits it into two sets answerable at d−1. All depths below four fail. The [pinned Core replay](receipt.json) verifies recovery from the four values and failure upon each deletion. The raw-probe lower bound is not a four-bit lower bound for arbitrary encoders.

For the two output bits meaning strictly prefer F and strictly prefer G, put f = EF XOR FI, g = EG XOR GI and r = f XOR g. On the eight attained joint input words,

    preferF = r XOR change(GI, f)
    preferG = r XOR change(FI, g)

Both bits zero report a tie. [Four.obl](Four.obl) checks all 156 labelled inputs. Here change is [F9](../../../ArkenOS/qntm-oblsk/obelisk/spec/F9/text.md) on Boolean readings. With at most one shared change in a circuit using XOR and optional constants, some nonzero linear combination of the two outputs cancels the product and is affine in the four inputs. No one of the three output combinations agrees with any of the 32 affine functions on the eight words. Thus two products are necessary and sufficient for this two-bit task. The gate count excludes sensing, identifying E and I, storing the graph, and calculating viability. Extrapolating the displayed circuit to unseen input words is not justified.

## 6 · Reproduce

Run [run.sh](run.sh) from this study. It checks both pinned executables and rebuilds the census, independent update test, [fixed and adaptive probe checks](verify.log), [symmetry classifications](symmetry.log), [native language certificate](Four.json), [interactive index](Index.html) and simulated-document tests. [Complete run log](run.log). The counts are exact finite computations. The orbit and deficit arguments are written proofs. This is a new study with no new Lean theorem or claim of priority. The local files in the frozen checkouts were read only.

## 7 · A compatibility geometry that ordinary topology cannot price

This is a separate calculation on the original 97 preparations, using the [clockless data](../gamma-witness-01a2913b/closure.json) and [earlier definition of availability](../gamma-witness-01a2913b/Report.md). A basin is the set of starts leading to the same recurrent cycle. For each start x take its set P(x) of endpoints over arbitrary positive lengths. Given a group S and x in S, ask for each viable sender i at x whether every member of S capable of reaching a particular y in P(x) had positive contact i. Group S is valid if this answer is independent of y for every such x and i. Earlier work proves this test and the finiteness of the reachability calculation. [complex.py](complex.py) recomputes the groups by checking each subset in every basin.

Let V contain the valid nonempty groups. Define K by taking all nonempty subsets of groups in V, with the empty simplex implicit. Let F contain every nonempty set whose every pair lies in K. Then V ⊆ K ⊆ F. The first inclusion can be strict because removing a competing explanation can create a newly recoverable comparison. The second can be strict because separate pairs can need different groups to witness compatibility. In the table, the price of a family is the fewest blocks of a partition of the basin that belong to the family. The largest minimal obstruction is the largest cardinality of a nonface of K all of whose proper subsets are faces.

|Basin|Starts|Valid groups|Nonempty faces|Largest minimal obstruction|Price V|Price K|Pairwise price F|
|---|---:|---:|---:|---:|---:|---:|---:|
|1|12|743|2,055|2|2|2|2|
|2|10|107|113|3|4|4|4|
|3|16|887|1,327|2|5|5|5|
|4|10|159|189|3|3|3|2|
|5|14|229|253|3|7|7|6|
|6|7|71|71|2|2|2|2|
|7|15|1,466|8,198|2|2|2|2|
|8|13|491|1,190|3|3|3|3|

**In this finite example pairs and triples suffice to recover K in every basin.** Keeping the pairwise relation alone changes the optimal price in two of eight basins. Closing V downward leaves the optimum unchanged in all eight while adding invalid sets in seven. The marked family matters even when the integer optimum is unchanged. For example {42,98} is invalid on its own but belongs to the valid group {42,98,182}.

The critical basin has eight maximal faces, all containing 254. This follows also from a general lemma. Suppose a recurrent start r can reach exactly the common cycle and is positive on every question asked in the basin. Adding r to a valid group cannot introduce a negative rival. Every cycle member was already reachable from every existing start, and the extra explanation is positive for their questions. For r itself all its endpoints have the same possible starts. Thus adjoining r preserves validity. It follows that K is a cone. Here 254 has E,F,G,H,I positive and the only endpoints from 254 are 98,109,241,254. The singleton is valid as well.

There are 43 minimal excluded pairs and nine minimal excluded triples. In particular {42,75,98} is a missing triangle. Its three edges bound the sum of the three triangles obtained by adjoining 254 to each edge over the binary field. The full simplex counts are 14,48,78,69,34,9,1. The boundary ranks over the binary field are 0,13,35,43,26,8,1,0. The complex is contractible while its pairwise price is too small. Basins 1 and 5 are both cones and their true prices are 2 and 7. Thus homotopy type by itself cannot determine the required record size. This is an internal compatibility geometry. No spatial metric, force scale, physical continuity or spacetime has been inferred.

[Calculation and maximal faces](complex.log)
