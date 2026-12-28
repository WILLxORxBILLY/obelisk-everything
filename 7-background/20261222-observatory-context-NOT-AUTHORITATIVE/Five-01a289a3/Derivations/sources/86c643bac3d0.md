# Where the shared probe comes from

[Interactive experiment](atlas.html) · [Lean](Overlap.lean) · [Enumeration](check.py) · [Output](check.log)

There are three distinct questions. A positive comparison provides a common mathematical witness at once. Overlap among the comparisons actually available to a record is an incidence property. Reuse of a particular physical object is stronger still. The [earlier access proof](../shared-probe/README.md) and [duplication argument](../Otherness-Actuality/Shared.md) explain why these claims differ.

Take any symmetric yes/no comparison D, silent on the diagonal, and one positive pair A,B. A question compares two distinct positions. Regard reversing a question or repeating it as the same question. We are given no incidence pattern in advance. A position is one argument shared wherever it appears in the same assignment. This is a mathematical model of dependence. No time ordering, XOR update, execution schedule or physical identity is assumed.

## The Endpoint Theorem

For the single edge D(A,B)=1, the probe B already distinguishes A and B, since D(B,B)=0. This is existence in a table. To see why it cannot force execution, compare positions 1,2 and separately positions 3,4. All four assignments of the two answer bits occur by varying the positions over A,B. The questions need never share a position. Even the incidence relation of a disjoint matching can have distinct rows, one partner per position.

## The Location Theorem

Fix an available question on positions u,v. Consider assignments with all marks A except for a single B placed either at u or at v. **The complete answer record distinguishes those two possibilities if and only if another question shares exactly one endpoint with this question.**

The original question answers yes in both cases. Every question outside the pair answers no in both. So a distinguishing question must touch exactly one endpoint, and any such question suffices. The result uses only the two possible assignments and one positive pair. It requires neither the all-A record nor arbitrary independent settings. The profile change for a single mark and the incidence equivalence are proved in Lean.

There is a stronger binary version. From any fixed assignment over A,B, exchange the label at u alone or v alone. Exactly the incident answers change, whichever mark originally occupies the position. Thus the location test is independent of the chosen background.

This isolates the extra demand. Detecting that two things differ requires one question. Detecting **where** that difference lies, using only those comparisons, forces a second question sharing an argument. Location distinguishability is a substantive condition. A hidden label or an unrelated extra sensor would bypass the inference.

## The Four Outcomes Theorem

Select the two forced questions and write their positions as x–y–z. Project the record onto those two questions. Agreement and the three single-change alternatives give

| Position of B, all others A | xy | yz |
|---|---:|---:|
| None | 0 | 0 |
| x | 1 | 0 |
| y | 1 | 1 |
| z | 0 | 1 |

No third mark was supplied. These four alternatives suffice to realize the complete record square. If all four can be prepared, even the third comparison xz can be inferred on this binary subdomain. It is positive exactly for 10 and 01, by inspection. Cycling the three positions permutes the three nonzero records and fixes agreement, giving the [previous obstruction to opposition](../opposition-from-otherness/README.md). The table does not authorize a physical change of roles. The two-assignment Location Theorem by itself does not supply the other two preparations.

## The Anonymous Reconstruction Theorem

Suppose one can obtain the collection of answer patterns from placing B once among A marks at each possible position, without being told which position produced which pattern. The support of each pattern is exactly the set of questions incident on that position. Two question labels overlap exactly when some such pattern has a one in both coordinates.

Even if repeated patterns have been discarded, the entire incidence structure on participating positions can be reconstructed up to relabeling. Each support with at least two questions identifies a unique position since distinct simple edges share at most one endpoint. Attach its listed questions there. Complete each edge with fresh private endpoints until it has two. Exactly the degree-one positions were missing from the first pass. Isolated positions cannot be counted this way. Single-change access is an additional observation protocol.

## The Two Thirds Theorem

For n ≥ 3, distinguishing every single-change location from every other and from no change requires exactly

    ceil(2n/3) comparisons

at minimum. The exact feasibility condition is that every connected component have at least three positions. An isolated position gives no change. An isolated edge confuses its two endpoints. Conversely, two distinct positions with identical nonempty incident sets can only be the two ends of an isolated edge. Each connected component on s positions needs at least s−1 comparisons. At most floor(n/3) components fit. Partition into triples, placing any remainder in one triple, and take a tree on each part. This attains the bound. When n is divisible by three, every minimum layout consists of disjoint three-position paths. For n=2 location is impossible without an additional position or another kind of observation.

## The Missing Pattern Theorem

Now discard access to individual changes. Suppose only the **set of attainable joint answer strings** is known. Assume every assignment using the two witnesses A,B is permitted. Extra assignments are allowed. Then any impossible string forces a cycle of comparisons. A forest would realize every string by choosing a root label and propagating the same or the opposite mark along each edge as requested. Conversely the full cube always admits a disjoint realization, one private pair per question. This characterizes when the observed set alone excludes every disjoint layout in this model.

For **three distinct questions**, a single impossible answer string forces a triangle. Indeed two distinct questions realize all four binary patterns. If any endpoint occurs only once, first realize the desired other two answers, then set that private endpoint to realize the last. Without a private endpoint, six endpoint occurrences occupy at most three positions. Three distinct pairs on those positions form a triangle. Lean verifies the result on arbitrary position types, without a bound on the number of unused positions. Any two questions alone have all four outcomes whether they overlap or not. Three is sharp for this observation protocol.

For two witness labels only, the response set is exactly 000, 011, 101 and 110 on a triangle. More generally, an inclusion-minimal collection of questions missing a pattern is then a single simple cycle. Every forest has full support, and each cycle is already dependent since walking around it returns the starting label. Its feasible strings have even parity. This last minimality conclusion is restricted to the two-label case.

## The Triangle Spectrum Theorem

If every assignment over the entire value set is permitted, a triangle has exactly **4, 5, 7 or 8** attainable patterns. The four even patterns always occur. The all-positive pattern appears precisely when the value relation contains a positive triangle. A single-positive pattern appears precisely when some three values have only one positive pair. Permuting those three realizes all three single-positive patterns.

Exactly four outcomes force the whole relation to be inequality across two classes. Fix a reference a and color x by D(a,x). A triangle with exactly one positive edge or with three positive edges is impossible. Therefore D(x,y) is one precisely when the two colors differ. Both colors occur by the positive witness. Lean verifies this coloring implication.

## The Correlated Inputs Theorem

If assignments may be arbitrarily restricted, **every set of answer strings** has a disjoint realization. For each desired string, place A at the first endpoint of each private pair and place A or B at the second according to the requested bit. Permit only those assignments. In particular even the exact four triangle patterns can come from six disjoint positions. A missing pattern must mean impossibility under the stated preparation model, not an outcome absent from a finite sample.

Even a forced common mathematical position can be implemented by perfectly synchronized copies. Answer data alone cannot identify an individual physical token.

## Evidence

Run `lean Overlap.lean` and `python3 check.py` here. Lean verifies the single-change and location implications, two-question freedom, the missing-triple implication, binary triangle parity and the two-color consequence. The general counting, reconstruction and cycle proofs are handwritten. The checker covers all 455 three-edge layouts on six positions, all 33,866 simple layouts on two through six positions for the location tests, nonempty comparison tables through six labels, all six-position binary layouts for the minimal cycle check and all 256 subsets of the three-bit answer cube for the correlated counterexample. The earlier [path result](../shared-probe/README.md) asks when a specified missing comparison can be recovered given the layout. Here the layout itself is unknown. No priority claim is made.
