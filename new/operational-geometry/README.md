# What an enacted turn tells us about geometry

[3D laboratory](index.html) · [Universal theorem](Reconstruction.md) · [Locality and reader gates](Locality.md) · [Blueprint and entropy](Processor.md) · [Lean](Operational.lean) · [Verification](CHECKS.md)

**There is no cube-selecting axiom made solely of the common execution record.** Two nonisomorphic site geometries agree on the complete comparison and production law, on the live response of the processor, on the exchanged pair and on every one-hop test for updates that both sense and write through the five given ports. Even arbitrary nonlinear functions of those five sensor readings are insufficient in the specified update model.

There is a weaker physical requirement than knowing the neighborhoods or having an oracle for locality. Permit an actuator to challenge the three other elementary sites anonymously. Obtain one bit about the number of independent responses. **Exactly one** and **at least two** are the two minimal sufficient symmetric instruments under single-answer coarsening. The optimal costs are seven and eight calls respectively. This result works for every admissible completion of the pinned path. It requires no exterior address, measurement of length, location in a box, preferred direction, or promise of which geometry was built.

The essential additional fact is that the responding inputs are the actual elementary places. The execution words can process such a binding. They cannot authenticate it from the unbound algebra. The distinction between these two statements is experimentally consequential.

![The common path and the change from site 8 to site 41](plates/comparison.png)

## I · The experiment

Continue [205315ff](https://github.com/WILLxORxBILLY/obelisk-everything/tree/205315ff8f069cc7f62ba44630e46e5d85cb8e47/new/geometry-identifiability). Use the same separated binary register, alternating pairing $B$, sum, turns $T_a x=x+B(a,x)a$, and positive closure $S$ on 120 profiles. An actual frame here is an unordered independent eight-element subset of $S$ whose positive productions generate all of $S$. Pairing one between sites defines a direct contact. The quadratic mark $q$ equals one precisely on $S$. This is an Ellis frame experiment, extrapolated neither to dependent starts nor to spacetime.

Fix the actual induced path
$$P=(p_0,p_1,p_2,p_3,p_4)=(32,2,1,4,64).$$
The labels are masks in the verification basis of 205315ff. Each instruction below is specified by summing *available ports*. For example mask 21 in path order means $p_0+p_2+p_4=97$ in the bank. This $z$ is the unique nonzero radical of the path. It is silent against every path site. In a cube its turn is one-hop, but so it is in 6,108 pinned noncube site sets. Its effect is not readable by a single pairing with a path port.

Here and below renaming preserves the law, the generated set and all simultaneously fixed data. In the basic experiment it fixes the pins. An ordered basis with the same Gram matrix as another has a unique linear transport. It preserves $q$ because they have the same polar form and value one on every site. It preserves $S$. Thus one can minimize the three remaining columns and their internal contacts over six permutations. A reader fixed as extra data must be accounted for before quotienting. Pinned graph counts below project back to the five-pin convention, and concrete lifts are always kept in calculations involving that reader.

The exact finite support is 89,208 physical sets and 7,632 pinned classes. A cube gives a single pinned class with 12 lifts. A direct proof of the last orbit statement is that an induced five-path on a cube uses successive direction flips $i,j,k,i$ for three different directions. Consecutive repeats retrace and repeats after one intervening step make a chord. Translations and direction permutations therefore identify all oriented such paths. [core.py](core.py) independently regenerates the whole support from the remaining $\binom{115}{3}$ triples, rejecting dependence and checking positive closure by seed turns. Turns by newly produced axes are conjugates of old turns. Hence the orbit union of the seeds is closed under all positive sums and contains precisely the generated set. All masks and multiplicities must agree with the [prior table](source/pins.tsv).

## II · The physical premise, made testable

For a call at an available nonzero actor $a$, expose an independently perturbable mode for each site outside $P$. Equivalently challenge a prepared copy of each such port by $T_a$. Let
$$h(a)=\#\{v\in F\setminus P:T_a v\ne v\}.$$
One query returns a fixed symmetric deterministic function $f(h(a))$. The ports may be permuted separately every call. Only the result is disclosed. Assume sound grouping on the same frame and that each actual exterior site is counted once. A device giving a certified symmetric result need not disclose even the individual outcomes. Trials are repeatable with operands restored. The price is the number of those calls after the path and interface are supplied. It excludes setup, addressing machinery, truth-table verification, and activation. Collective tests across calls, arbitrary compound predicates, an oracle for a shortest path and raw exterior identities are different menus.

**How to enact one call.** For a fixed reader $b$ with $B(b,a)=1$ the before/after bit difference at $v$ is
$$ B(b,T_a v)+B(b,v)=B(a,v). $$
Read the three differences, reduce symmetrically and act by $a$ again to restore each target. The two-value functions on bits $u,v,w$ are
$$E=u+v+w+uvw,\qquad M=uv+uw+vw$$
over the binary field. They test exactly one and majority. These equations explain the actual `other` and `change` expressions in [Cube.obl](native/Cube.obl) and [Twin.obl](native/Twin.obl). The detectors have the same body. Literal names and individual probe values in the test harness are for instrumentation. The classifier consumes just the seven or eight reduced bits. If individual results or the model declaration are disclosed, the lower bounds no longer describe that interface.

Both optimal binary panels below use only positive joins along the actual path and two fixed readers drawn from it. In this implementation each call uses three forward and three undo turns. This gives 42 and 48 payload turns, respectively, plus preparation, comparison, reduction and routing. No optimality of this gate count is claimed. If the same reader moves with the target, $B(T_a b,T_a v)=B(b,v)$ and every such difference vanishes. A fixed quadratic reader instead has difference $(1+Q(a))B(a,v)$. The bare seed mark is blind on all generated actors. A change of the reference condition is therefore a physical intervention.

**Why the premise is independent.** Install the same processor and the same bank in both pictured worlds, with the exterior connection absent or wired to the same three decoys. Every accessible program sees the same operands, transitions, output, refusals and restoration. All four path contacts and their lawful compositions are left as they were. The same argument allows one to install an honest exterior interface in either world. Installation is consistent and its truth is independent of the old interface. Even seeing some true responses is insufficient. On pinned mask 2436289 with columns 2, 6 and 9, the seven true counts are $2,3,1,1,1,2,1$. Selectively omitting hits can fake the cube's seven bits. Full global occurrence is not required. Soundness is local to the queried cohort and the particular symmetric answer.

## III · Sharp classification of anonymous instruments

Use bit $i$ for $p_i$. An interval of consecutive bits is a positive production. Starting from a single site, append the next one by the unique contact at the exposed end. Conversely identify the five generators with consecutive edges on six letters. Positive addition splices intersecting pairs into a pair, so the 15 nonempty intervals exhaust positive production from the path. With `other` all 31 nonzero sums are available.

**Theorem.** For either actor menu a symmetric answer $f$ decides whether the shape is a cube exactly when either

* $f(1)$ differs from all other answers, or
* $\{f(0),f(1)\}$ is disjoint from $\{f(2),f(3)\}$.

The first case decodes $E$. The second decodes $M$. Thus neither of the two weakest single-answer partitions refines the other. No single least sufficient instrument exists in this order. With the entire menu and unlimited repeat calls, sufficiency concerns the particular target predicate. It does not make the two channels equivalent per call. Without a fixed observation language the phrase “weakest axiom” has a trivial circular solution in the target predicate itself.

| Instrument | Actors in path order | Cube answers | Sharp price |
|---|---|---|---:|
| Exactly one | 2, 3, 8, 15, 24, 30, 31 | 1 0 1 1 0 1 1 | **7** |
| Majority | 1, 3, 6, 7, 12, 14, 16, 24 | 1 1 1 1 1 0 1 1 | **8** |
| Counts, positive joins only | 2, 3, 6, 7, 8, 12, 24 | 1 3 2 2 1 2 3 | **7** |
| Counts with arbitrary path sums | 1, 3, 5, 10, 24 | 2 3 1 0 3 | **5** |

The binary instruments have the same optima even when all 31 sums are allowed. The seven-bit panel is invariant as a set under reversing the path. For it use fixed readers $p_0,p_2$ and for the majority panel $p_1,p_3$, choosing one hitting the current actor. A single fixed linear reader from the path span is insufficient for either binary instrument in this before/after scheme, even across all 31 sums. The audit checks all 32 choices by restricting to the actors each reader hits. With full counts the center pin alone suffices for the displayed interval panel. Acquisition from simple contacts without counting an anonymous cohort has different costs, as in the previous checkpoint.

### Proof of sufficiency without the census

For each outside site $v$ form its five-bit column $c_v(i)=B(p_i,v)$. Write $a,b,c$ for these columns sorted as binary integers. A query $j$ counts the three odd dot products with $j$. For the seven-bit record above the only possible triples are
$$(9,18,21)\quad\text{or}\quad(10,17,21).$$
This is a small Boolean elimination. [Operational.twoTables](Operational.lean) proves it over all ordered five-bit values by kernel reduction. For each triple let $h=0,\ldots,7$ encode the three remaining contacts $ab,ac,bc$ in low-bit order. Polarization gives the seed chart on a subset of the eight slots as the parity of its size plus the number of induced links. Count its ones.

| Outside columns | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 9, 18, 21 | 144 | 136 | 136 | 144 | 136 | 144 | 144 | 136 |
| 10, 17, 21 | 128 | **120** | 128 | 136 | 128 | 136 | 144 | 136 |

Only the second row with $h=1$ survives. Its graph is exactly the reference cube in the order $P,8,128,16$. This proves the converse as well. [Operational.cube](Operational.lean) combines the two steps under the necessary 120-charge premise. [independent.py](independent.py) checks all four panels directly on all 5,984 sorted triples including repetitions, followed by all eight internal choices. They respectively leave 2, 8, 2 and 2 triples before charge and only that same cube after charge.

### Proof of necessity and prices

Every deterministic symmetric channel gives a partition of four counts. Code its output labels by first appearance. The table lists every failing partition, including those that disclose three different answers. [All 15 partitions](data/partitions.json) are checked by direct equality on all feasible rows.

| Failing partition | Ties with the cube on all 15 intervals | Ties on all 31 sums |
|---|---:|---:|
| 0000 | 7,632 | 7,632 |
| 0001 | 4 | 2 |
| 0010 | 18 | 3 |
| 0101 | 291 | 291 |
| 0110 | 52 | 52 |
| 0111 | 180 | 12 |
| 0112 | 4 | 2 |
| 0121 | 18 | 3 |

The counts include the target. Every other partition decodes one of the proved panels. For arbitrary positive query prices give each noncube a clause of actors on which its answer differs from the cube. Hit every clause at minimum total cost. Taking any unresolved clause, branch on its first chosen member, delete the clauses hit and exclude earlier members of that clause. An empty family costs zero and an empty clause is impossible. Induction proves exactness. The full cube path gives only one target response row. Even an adaptive procedure has to hit every clause along this row. Asking that list nonadaptively suffices. Thus these prices apply also to the worst-case binary decision “is it a cube?”

[audit.py](audit.py) counts 2 and 3 optimal interval panels for $E,M$, and 128 and 188 over all sums. For counts it finds 64 and 1,792. The independent check also rejects all panels one smaller for the interval experiments by direct subset search. For the five-call lower bound there is a short geometric certificate. Any four actor masks annihilate some nonzero five-bit $h$. For each of the 31 choices the [rival list](data/hyperplanes.json) gives a lawful noncube whose columns, reduced modulo $h$, are the cube's multiset. Every dot product on that hyperplane, even with matched exterior responses up to one permutation, agrees. Four do not suffice.

## IV · Consequences

The [general result](Reconstruction.md) identifies exactly which structural data a set of enactments can reconstruct and supplies growing countermodels. [Locality](Locality.md) separates true dependency measurements from assumed one-hop restrictions and gives a sharp eight-test certificate when a particular fixed reader may control a gate. [Blueprint and entropy](Processor.md) test the radical itself on the upstream implementation. None of these theorems converts an induced cube into a claim of three-dimensional physical space.
