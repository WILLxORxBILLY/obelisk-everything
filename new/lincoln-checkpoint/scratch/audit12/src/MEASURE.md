# The weights the bare process gives itself (Dec 25; corrected after audit)

Agent-written, 2026-12-25 (UTC). It builds on the adopted decisions: F2 read as witnessed, reading I, and no priority in the bare frame (`SYMMETRY-PREMISE.md`). Check: `../tools/measure_check.py` (log beside it). No new quotes; the sources are those already cited (Q313 `produce`, Q316 the symmetry rule, Q325 F6). Where a sentence is my reading, it says so.

## The question

Earlier sections had to supply a measure: equal weight per case, or fair switches. The audit flagged that (`../audit-20261224/A.jsonl`, A-04, A-20). The bare process performs every positive comparison, and each performed comparison leaves a new item with profile `produce(u, v)` = u + v. Does it fix its own weights?

## What the counts show

- **Every meaning gets the same number of items, after every round, if every nonzero meaning starts with one item.** That start is a modelling choice: F1 and F7 do not say every nonzero profile is held by an item. From the minimal start of F2 (two items x and y at N = 4), the counts stay unequal: 1, 1, 0, then 1, 1, 2, then 5, 5, 2, then 21, 21, 50, then 2,101, 2,101, 882 (checked). At N = 16: 1, 9, 649, 3,369,609, 90,834,118,503,049 items per nonzero meaning. Checked by recurrence at N = 4 and 16, and by listing every item for three rounds at N = 4.
- **The number follows one rule:** c(r+1) = c(r) + (N/2)·(c(r)² − c(r−1)²). Each nonzero meaning w is the sum u + v for exactly N/2 positive ordered pairs, so every meaning gains alike. Checked.
- Rounds are ordered by need: each round's comparisons need the traces of the round before. There is no clock here, and none is missing. (Corrected Dec 26, adherence audit: grouping the comparisons into rounds is a session's chosen schedule, not forced. The register's traces are ordered sequences of single enacted interactions (F20), and the Blueprint allows merging orders "only under a proved interchange law", which turns do not satisfy (F19). Every share and weight result depends on this choice; see `../PREMISE-LEDGER.md`.)

## The only weights the bare frame allows

- Items with the same meaning can be swapped freely (same comparison row), and the turns carry any nonzero meaning to any other (one orbit). Checked.
- Every meaning has the same number of items. So the symmetries carry any item to any other: checked by brute force at N = 4 after round 1 (9 of 9).
- Applied to a choice of weights, the register's rule (Q316) then leaves one answer: **equal weight on every item.** Seen through meanings, that is equal weight on the N − 1 nonzero meanings.

So, from that start, the measure is not supplied: it is what the no-priority rule leaves (my reading: Q316 applied to weights, as to any deterministic choice). From the minimal start the symmetries do not carry every item to every other, and equal weight per item is not forced.

## What a single reading then gives

A probe reads 1 on a share (N/2)/(N − 1) of the items: 2/3 at N = 4 and 8/15 at N = 16, entropy 0.9968 bit. Checked. It is not exactly 1/2. Over all N meanings a probe is evenly split, but the zero meaning is never produced: a positive comparison of u and v always gives u + v ≠ 0. So the reading leans toward "other" by 1/(2(N − 1)) more than an even split. The cause is that the zero meaning, which every probe reads as 0, is never produced. (Corrected: version 43 called this lean "the share nothing would have taken"; that share would be 1/N.) (Corrected Dec 25: version 43 read this as "otherness is slightly more common than sameness". That holds for the full family only. In other families of the next section sameness leads.) As the rank grows, the full family's share tends to 1/2.

## The constant-1 case: withdrawn (corrected Dec 25 after audit)

Version 43 said that with the constant 1 the process fills with nothing. That needed a silent comparison to leave a new item with profile 0. It conflicts with three things:
- "a silent one produces nothing" (`ROOTS.md`);
- reading I's "old meaning", since no item has meaning 0;
- the other branch's definition of a trace's profile as the turned target, which for a silent pair is y.

With the turned target, the share stays 2/3 every round at N = 4 and no zero-meaning items appear (checked). So the flood was an artifact of one reading, and it is withdrawn.

## How this meets earlier results (my reading)

- The finite-law theorem's fair law 2^(−length) needed full support, a supplied pair reader and finite rank. The bare process gives near-fair single readings with none of those, off by the missing zero meaning.
- The equal weights here are on items and their meanings. They are not the "equal weight per case" used in the evenly-split check of "Following the math", which is about cases in a record class. Whether the two coincide is not shown.

## Limits

- Single readings only. Joint readings by two probes are not independent under this measure; not worked out here.
- Exhaustive at N = 4 for three rounds; recurrence at N = 4 and 16.

## The process never forgets its start (Dec 25)

Check: `../tools/start_memory_check.py` (log beside it), exact integers. Still under P1, P2 and reading I.

- **From F2's minimal start (x and y only, N = 4), the shares never settle.** The newest traces dominate the count. The new x-items come from (y, x + y), the new y-items from (x, x + y), and the new (x + y)-items from (x, y). To leading order, the new x-items number 2ac and the new (x + y)-items 2a², where a and c are the current x and x + y counts. So the ratio c/a tends to flip to its reciprocal each round (2, 0.4, 2.381, 0.420, 2.382, …), and it does so for ever. Checked for 12 rounds from this start. The even split is a fixed point, but a departure from it never decays. Checked: the product of successive ratios tends to 1 while each ratio stays far from 1.
- **The meanings ever reached are exactly the positive closure of the start.** Close the start under "add u + v for every positive pair". From the basis e1, f1, e2, f2 (two planes that compare silently) only 6 of the 15 meanings are reached, because the planes never mix. From any basis at N = 16 the reach is 6 or 10 (90 and 750 of the 840 bases), never all 15 (corrected after the third audit). Checked for four starts and all bases.
- **An item silent to every other item never takes part.** Its share falls to 0 (6.7 × 10⁻⁵⁷ after 8 rounds). Checked.
- **A start with one item for every member of a closed family stays uniform on that family**, and the full start is one case of this. The basis start of two silent planes does not stay uniform. Checked. (Corrected after the third audit: version 49 said only a start fixed by every symmetry stays uniform.)

So the process's own weights carry its start for ever: which meanings exist at all, and in what ratio. Equal weight per meaning comes out only if the start already has it. My reading: in this frame, a measure is not produced by running. It is a fact about where the running began.

(Corrected Dec 26, `whole_fibre_check.py`, last section: the ratio is carried for ever only in the one-qubit family and between exactly tied silent pieces; in other split reaches the leading piece takes all. Whenever the reach hangs together and has more than 3 meanings, the shares end at exactly equal weight from every start tested, and the start is remembered only through which family it reaches. The Dec 25 runs counted two traces per pair.)

## Which family the process lives in (Dec 25)

Check: `../tools/families_check.py` (log beside it), exact. Quotes Q345 to Q348.

**What the process reaches is a classified object.** The bare process adds u + v for every positive pair, so what it reaches is closed under positive thirds. The population study works with the same closure: "A positive pair has its whole-profile sum as its third." (Q348). The Zoom classification takes exactly that hypothesis: "A positive pair includes its sum in S. Each transvection with axis in S permutes S." (Q345). And: "This classifies finite separated populations closed on positive disagreement, with the zero row adjoined for the total count." (Q346). Its status: "The argument below is not a Lean formalization or a priority claim." (Q347).

The connected families are: the full nonzero space, the edges on d + 1 or d + 2 marks, and the two quadratic value-one sets. The classification's hypotheses are that the population is separated, connected, closed under positive thirds, and spans a nondegenerate space. So, from a connected start whose span is nondegenerate, the bare process reaches one of these families in that span, and which one is fixed by the given comparison table. (Corrected after the third audit. A start such as e1, f1, e1 + e2 spans a degenerate space, with e2 in the radical, and falls outside the classification. The six-point set at rank 4 is reached only from a disconnected start.)

**From one item per member, every family stays uniform, and the single reading is a property of the family.** Checked at ranks 4 and 6:

| Rank | Family | Members | A member reads 1 on |
|---|---|---:|---:|
| 4 | full nonzero (= edges on 6 marks) | 15 | 8/15 |
| 4 | edges on 5 marks (= the larger quadratic set) | 10 | 3/5 |
| 4 | the smaller quadratic set (two triangles, not connected) | 6 | 1/3 |
| 6 | full nonzero | 63 | 32/63 |
| 6 | the larger quadratic set | 36 | 5/9 |
| 6 | the smaller quadratic set (= edges on 8 marks) | 28 | 3/7 |
| 6 | edges on 7 marks | 21 | 10/21 |

The coincidences at rank 4 and 6 are the ones the classification states.

**So (my reading).** From one item per member, the process's own weights stay uniform on the family; from other starts they keep the start's imbalance. So the weights depend on the family and on the start. A single reading by a member of the family is then fixed by the family. Otherness leads in some families (8/15, 3/5, 32/63, 5/9) and sameness in others (3/7, 10/21; and 1/3 for the six-point set, which is not connected). For edges on N marks the share is 4(N − 2)/(N(N − 1)), which falls toward 0 as N grows.

So "which weights" comes down to "which family", and that is a fact about the given otherness table (F2), which the register leaves supplied.

## Two readings at once (Dec 26)

Check: `../tools/joint_check.py` (log beside it), exact. Each family carries its own uniform weight. So take two distinct probes p and q in a family, and read a member w with that weight. Does the correlation of their ±1 readings depend on how p and q compare with each other?

**In the full family, no.** The covariance of the two ±1 readings is the same for probes that compare positively and for probes that compare silently: −16/225 at rank 4 and −64/3,969 at rank 6, which is −N/(N − 1)²; the correlation is −1/(N − 2) (checked). (Corrected after the fourth audit: these numbers are covariances; version 51 called them correlations.) Over the whole space, zero included, every two distinct probes read exactly uncorrelated. That is the standard fact that the ±1 readings are characters of the space, and distinct characters are orthogonal (checked). The small negative correlation is the missing zero meaning again. At rank 4, the edges on 6 marks are the full family and behave the same (checked), as the classification says.

**In every other family tested (ranks 4 and 6, one item per member), yes.** The covariance is one number for positive pairs and another for silent pairs. Checked:

| Rank | Family | Positive pairs | Silent pairs |
|---|---|---:|---:|
| 4 | edges on 5 marks (= the larger quadratic set) | −6/25 | 4/25 |
| 4 | the smaller quadratic set (two triangles) | 2/9 | −4/9 |
| 6 | the larger quadratic set | −10/81 | 8/81 |
| 6 | the smaller quadratic set (= edges on 8 marks) | 6/49 | −8/49 |
| 6 | edges on 7 marks | 20/441 | −64/441 |

**So (my reading).** The full space hides from its readings how its probes compare. Whether two probes are other to each other, and so whether their order matters, cannot be seen in the joint statistics of what they read. Every smaller family shows it. In plain words: the full space is the one where readings are as independent as they can be (orthogonal, up to the missing nothing), and that independence is exactly what hides the otherness between the probes themselves.

**Limits.** Pairs of readings only; single-member draws with the family's own weight; ranks 4 and 6.

## Many readings at once, in the full family (Dec 26)

Check: `../tools/many_readings_check.py` (log beside it): every independent set of probes at N = 16, and 40 random independent sets for each k at N = 64.

**The result.** Take k probes, none of which is a sum of the others. Read a member w of the full family with its own weight (uniform on the nonzero meanings). Then each of the 2^k reading patterns occurs N/2^k times, except the all-silent pattern, which occurs once fewer (checked). With a full set of d probes (k = d), each pattern occurs once and the all-silent pattern never: the readings name w, and w is never nothing.
- For probes that are sums of others, the readings add the same way (checked).
- The single-reading share (N/2)/(N − 1) and the pair correlation −N/(N − 1)² of the earlier sections are the cases k = 1 and k = 2.

**So (my reading).** Under its own weight, the full family's readings are as uniform as possible, with one exception: the pattern "silent to every probe", which would mean "nothing", is one short. Every pattern of readings is equally likely except "nothing". The full family's weight knows only that what is read is not nothing. This joins the three earlier findings into one fact:
- a single reading leans toward "other";
- two readings carry a small negative correlation;
- the readings hide how the probes compare.

**Limits.** The full family only. For the other families, joint readings already show how the probes compare (previous section); more than two readings are worked out there only as far as the next section goes (up to three probes).

## What fixes the joint law of several readings (Dec 26)

Check: `../tools/probe_relations_check.py` (log beside it). Exhaustive at rank 4; at rank 6, all pairs, and all triples for three families; for the full family and the 36-member quadratic set, 6,000 random triples (fixed seed).

**The result.** In every family, with its own weight (one item per member), the joint law of two or three readings is fixed by two things:
- how the probes compare with each other;
- whether one probe is the sum of the others.

In the full family only the sums matter: probes that compare differently but have the same sums read alike. In every other connected family the comparisons matter too (checked). The six-point set at rank 4, which is not connected, is fixed by comparisons and sums as well, but is not counted among the connected families.

**So (my reading).** What the probes are to each other fixes what they read together. A smaller family turns the comparisons among the probes into reading statistics, so it can measure them. The full family cannot: its readings depend only on which probes are sums of which, and that is the "nothing is one short" fact of the previous section.

**Limits.** Two and three probes; ranks 4 and 6; sampled triples at rank 6.

## The Born tie route and the process weights (Dec 26, corrected after audit H)

Check: `../tools/born_weights_check.py` (log beside it), exact. Quotes Q350 to Q353.

**The route.** The minimum-recovery study derives the qubit Born rule from a tie requirement. Two preparations are compared "with the same randomly chosen charge i, then forget i." (Q350). Its counting holds "for any fixed sampling weights a,b,c ≥ 0 summing to one." (Q351). The tie requirement then forces "a = c and b = c. All three weights are 1/3." (Q352), and gives p = (1 + s·n)/2. The study states the catch itself: "The tie principle is equivalent to the probability rule in these protocols, so it is an empirical assumption, not a logical consequence of difference." (Q353).

**What the process gives.**
- At rank 2 the full family is exactly the three charges X, Y, Z. The bare process (decisions 1 to 4, reading I), started with one item per charge, keeps their weights at 1/3 each after every round (checked).
- So, from that start, the process's own weights are the same 1/3 that the tie requirement forces. Identifying the study's classical random choice of which test to run with item counts in the process is my reading.
- From F2's minimal start (two charges only) the weights are never 1/3; they settle into a two-step cycle, about 0.41, 0.41, 0.17 and then 0.23, 0.23, 0.54 (checked).
- With weights 1/3, the study's counting gives d = (s·n)/3, and the Born rule p = (1 + s·n)/2 is the same statement as the study's p = 2 − 3q (checked on 200 random cases).

**So (my reading).** In the study the weights are not a second input: its counting holds for any weights, and the tie requirement forces them to 1/3 (Q351, Q352). So the process's 1/3 removes no premise of the route. What it shows is consistency: from a full start, the frame's own weights agree with what the tie requirement forces, and from the minimal start they do not. The Born rule is not derived here; the tie requirement, equivalent to the rule (Q353), is still its one premise. (Corrected after audit H: the first version called the weights one of "two inputs" and said the process supplied it.)

**Limits.** Rank 2 (one qubit) only. The weights need the full start. The study's Lean proofs were not rerun.

## Counting constructed terms: when readings even out (Dec 26, corrected after audit H)

Check: `../tools/construction_check.py` (log beside it), exact fractions.

(Corrected 2026-12-26. The first version of this section said that from any spanning start every reading tends to 1/2, and from the minimal start is 1/2 at every n. Both are false: see the third point below. It also claimed fairness for items; the next section shows constructed terms are not items.)

**The counting.** Weigh all terms built with `other` from n leaves drawn from the start equally. This equal weight per term of one size is a supplied choice of counting; neither reading I nor D3 gives it.

**The result.**
- A probe's reading of a term is the parity of its leaves' readings, because comparison is bilinear (F8). So the share of terms a probe reads as 1 is exactly (1 − (1 − 2r)^n)/2, where r is the share of the start that the probe reads as 1. This is the piling-up rule for XOR. Checked exactly for every probe and n = 1 to 12, at ranks 2 and 4, from six starts.
- The share tends to 1/2 exactly when 0 < r < 1, that is, when the probe reads some start items as 1 and some as 0.
- A probe that reads every start item as 1 (r = 1) gives 1, 0, 1, 0 for ever; one that reads all as 0 stays 0. Every basis start has a probe with r = 1, because the comparison is nondegenerate. F2's minimal start x, y has one too: x + y. So from these starts not every reading evens out. From the full start every probe has 0 < r < 1, so every reading tends to 1/2.
- The zero meaning's share tends to 1/N only from starts like the full start. From a basis start it is 0 at every odd n.

**So (my reading).** Counting constructed terms evens readings out only from a start that no probe reads all alike. The same start-dependence as in the process comes back: the minimal start keeps a parity flip. The counting is a fact about the meaning space, not about items (next section).

## Are constructed terms items? The theory says no (Dec 26)

Billy, on whether to adopt "constructed terms are items": "Idk, search deeply and follow the obelisk math and logic and theory". Check: `../tools/constructed_items_check.py` (log beside it). It runs the .obl force judgment over two readings and four starts at rank 4:
- reading A: the items are the start plus the performed traces (decisions 1 to 4);
- reading C: every term built with `other` is an item.

| Question | Reading A | Reading C |
|---|---|---|
| the zero meaning is an item | ForcedFalse | ForcedTrue |
| every performed trace is a new item (decision 2) | ForcedTrue | ForcedFalse |

**Why.**
- Under A, zero never appears. Comparison is alternating (F7), so no pair u, u is positive. A positive pair has u ≠ v, so its trace u + v is never zero.
- Under C, every trace that can be performed is already in U, because it is a term built with `other`. So no performance makes a new item, against decision 2 ("a performed trace is a new item"). Under C, zero is always an item, since `[p,p]` is constructible (F6).

**What the material says.**
- .obl's `line` "rejects 1-end idle collapse `p == q`" (Q361). The idle self-pair is no state.
- A search of the whole collection agrees. The language reference: "A generated profile need not have an original item representing it." (Q362). The .obl checker: "cannot implicitly cast Profile to Port[{}]: generated profiles are not boundary ports" (Q363). A study of admission: "Granting every nonzero query a port fails immediately in the rank-ten example." (Q364). The implementation edition (Dec 20): "A generated profile is a denotation. An admitted actor is an occurrence with permission." (Q365). No source puts a weight on derivations.
- The newest Drive synthesis (Dec 23) says of a derived profile: "This derived ninth profile is already algebraically present in the first eight-dimensional space." (Q359) "A derived profile is not self-admitting" (Q322). "A roster supplied by the compiler is not a derivation of enlistment." (Q360).

**So (my reading).** The math and the material agree. A constructed term is *present*, as a meaning in the comparison space, but it is not an *item*: it does not take part until it is performed. Reading C contradicts decision 2 and .obl's no-idle rule. So it should not be adopted.

**What this does to the previous section.** The piling-up result is a fact about the meaning space, not a weight on items, and even there readings even out only from starts that no probe reads all alike. Under the adopted decisions, items come only from the start and from performances. So the weights are still the process's, and they still depend on the start, as `OBELISK-ON-ITSELF.md` found. The open question stays the start.

## The process forgets its start beyond one qubit (Dec 26)

Billy: "Idk, forcibly using obelisk algorithm. Find new breakthroughs if they exist. This is how we answer questions". Check: `../tools/whole_fibre_check.py` (log beside it).

**The fibre.** Of what the register fixes, decisions 1 to 4 leave the start open: F2's given otherness table on the starting items. That table also fixes the meanings (spanned by the items' own rows, F7) and the comparison (extended bilinearly, F8). (This corrects version 65's "two unrecorded things": the comparison table is the start's own.) The runs also make choices the decisions do not fix: one trace per performed pair, weights as item counts per meaning round by round, each pair performed once, and a finite start (F7 notes finite rank is not implied by F1 and F2). A symmetric yes/no table with no self-otherness is a graph, so the fibre is every finite graph with at least one edge. All of them up to 6 items were run, up to relabelling: 202 starting tables.

**Why the limit is simple.** Counts grow so fast that each round's newest items swamp all older ones. So the shares follow one map: a meaning's new share is the sum, over positive pairs adding up to it, of the products of their shares. Iterated from the exact state after 11 rounds; cross-checked against the exact process for 20 rounds.

**What the force judgment returns over the whole fibre:**

| Question | Verdict |
|---|---|
| a step happens; no last step | ForcedTrue |
| no performance makes zero | true by the alternating form (the run pairs only distinct meanings, so this is not a test) |
| the shares settle into a limit of period at most 2 | ForcedTrue |
| the shares end at equal weight on what is reached | Free |
| ... given that the reached family hangs together (positive pairs connect it) and has more than 3 meanings | **ForcedTrue** |
| every connected reached family has the same number of positive pairs per meaning | ForcedTrue |

| Reached family | Meanings | Contraction ratio | Starts | Ending at equal weight |
|---|---|---|---|---|
| hangs together | 3 (one qubit) | 1 | 36 | 5 |
| hangs together | 10 | 2/3 | 65 | 65 |
| hangs together | 15 (full rank 4) | 1/2 | 41 | 41 |
| hangs together | 21 | 3/5 | 11 | 11 |
| hangs together | 36 | 2/5 | 32 | 32 |
| splits into silent pieces | 6, 9, 13 | – | 17 | 1 |

With the record "does the reach hang together, and how many meanings", every group was checked (corrected after audit I: the first version reported only the least collision). It fails to settle the limit in two groups: the 3-meaning family, and the split 6-meaning reaches (1 of 13 ends at equal weight). Everywhere else it settles it.

**Why (the contraction).** At equal weight on a family where every meaning has m positive pairs, a small departure ε moves to (1/m)·Aε, where A counts, for each meaning w, the members u with B(u, w) = 1 and u + w in the family. For the full family of rank 2k:
- A is the comparison graph on the nonzero meanings, whose other eigenvalues are ±2^(k−1);
- m = 2^(2k−2);
- so the ratio is 2^(1−k): 1 at rank 2, 1/2 at rank 4, 1/4 at rank 6.

For edges on d marks, A is the triangular graph (pairs sharing one mark), with eigenvalues 2(d − 2), d − 4 and −2, and m = d − 2. So the ratio is max(d − 4, 2)/(d − 2) for d ≥ 5: 2/3, 1/2, 3/5, 2/3, 5/7, 3/4 at d = 5 to 10 (`contraction_ratio_check.py`). It stays below 1 but rises toward 1. (Corrected after audit I: the first version fitted a wrong pattern to d = 3, 5, 7.) A ratio below 1 makes equal weight attracting near itself. That every start in the family reaches it is checked over the fibre and on random larger tables, not proved.

**So (my reading).** This reverses the Dec 25 conclusion that "a measure is not produced by running":
- **Beyond one qubit, equal weight is produced by running** (here "a measure" means the limiting share of item counts per meaning). From every starting table checked whose reach hangs together and has more than 3 meanings, the process forgets everything about its start except which family it reaches, and ends at exactly equal weight per meaning. The start's lasting trace is the family, the positive closure of the start.
- **One qubit is the one connected exception.** Its ratio is exactly 1, so a departure from equal weight neither grows nor decays, and the start is remembered for ever. That is the case the Dec 25 section measured. So equal weights 1/3 at one qubit are not produced by running; at higher ranks, connected, equal weight was produced from every start checked.
- **Split reaches** (silent pieces) do not keep their balance: between pieces a share goes roughly as its square, so the leading piece takes all the weight, unless the pieces are exactly tied (checked; corrected after audit I). The start decides which piece wins.

**Limits.** Starting tables up to 6 items (ranks up to 6). One trace per performed pair; two per pair (the earlier scripts' count) is the same as doubling the start. Equal-weight limits do not depend on it; the one-qubit swing does (its phase values change). Convergence from every start is checked, not proved; the contraction ratios for the full and edges families are proved from the graph spectra. The cross-check against the exact process covers two 4-item starts; the newest-items map is valid because cross terms with older items are smaller by about the square root of the count.

## One qubit exactly, and larger tables (Dec 26)

Checks: `../tools/one_qubit_check.py` and `../tools/larger_tables_check.py` (logs beside them).

**One qubit: an exact reciprocal cycle.** At rank 2 each of the three meanings comes from exactly one positive pair, made of the other two. So a meaning's new share is proportional to the product of the other two shares, which is the product of all three divided by its own. Each step of the map therefore sends the shares to their reciprocals, normalised, and two steps give back the same shares (exact for shares all positive, checked on 200 points; the process's own start, with a zero share, is not returned to: the swing is set by the early rounds). Two consequences, checked in the exact process from four starts:
- the shares alternate for ever between a split and its reciprocal; this is the memory the Dec 25 section found;
- the two phases multiply to the same number for every meaning, so their geometric mean is exactly the equal split 1/3, 1/3, 1/3, from every start.

So at one qubit equal weight is not where the process ends, but it is the exact centre of its two phases.

**Larger tables.** 60 random starting tables of 7 to 9 items (ranks up to 8, fixed seed). All 57 whose reach hangs together end at equal weight, in families of 10, 15, 21, 36, 63, 120, 136 and 255 meanings. The contraction ratios:
- full families: 1/2, 1/4, 1/8 at ranks 4, 6, 8, which is 2^(1−k), as proved;
- quadratic sets (nonsingular vectors of a quadratic form): 2/3, 2/5, 2/9 for the elliptic sets of 10, 36, 136 meanings at ranks 4, 6, 8, and 2/3, 2/7 for the hyperbolic sets of 28 and 120 at ranks 6, 8 (the hyperbolic set of 6 at rank 4 splits into silent pieces). These fit 2/(2^(k−1) ± 1). In a quadratic set the sum of a positive pair stays in the set, so the matrix is the comparison graph on the set. Computed, not separately proved (`contraction_ratio_check.py`).
- edges on d marks: max(d − 4, 2)/(d − 2), rising toward 1.

**So (my reading).** In every connected family above one qubit that was checked (up to rank 8), equal weight attracts. For the full and quadratic families it attracts more strongly as the rank grows; for the edges families less so, with the ratio rising toward 1. At one qubit equal weight is the exact geometric centre of a lasting two-phase swing.

## Quantities that move one way (Dec 26)

Check: `../tools/monotone_check.py` (log beside it). Convergence to equal weight is checked, not proved. A standard route to a proof is a quantity that moves one way at every step. Six candidates were tested along the share map: every connected reach with more than 3 meanings up to 6 items (149), and 29 random tables of 7 to 9 items, for 40 steps. A quantity passes if it never moves the wrong way, and moves strictly while the shares are still visibly unequal.

| Quantity | Up to 6 items | Random 7 to 9 items |
|---|---|---|
| entropy rises | 149 of 149 | 29 of 29 |
| largest share / smallest share falls | 149 of 149 | 29 of 29 |
| sum of log shares rises | 149 of 149 | 29 of 29 |
| sum of squared shares falls | 149 of 149 | 29 of 29 |
| smallest share rises | 123 of 149 | 27 of 29 |
| largest share falls | 118 of 149 | 28 of 29 |

At one qubit the map sends shares to their reciprocals, which leaves the ratio of the largest share to the smallest exactly unchanged (checked). So that ratio is conserved at one qubit, and fell at every step in every larger connected family tested. None of the first four can serve as a general proof: from some arbitrary shares each moves the wrong way (next sections; audit J checked this for all four). A proof along the process's own paths would also need to show the paths avoid those shares, and that the quantity moves strictly except at equal weight.

**A fix found on the way.** The first run started the map after 4 exact rounds. On one 9-item table the reach was then still filling (246 of its 255 meanings), and the map can never create a missing meaning. That gave a false counterexample. `whole_fibre_check.py` now runs exact rounds until the reach is complete, and the three checks that use it were rerun: all pass.

## Deeper: the map as a draw, a global attractor, and why no simple proof (Dec 26)

Check: `../tools/two_step_log_check.py` (log beside it).

**The map, read as a draw.** A meaning's new share is proportional to the sum, over positive pairs adding up to it, of their shares multiplied. That is exactly this: draw two items independently by their current shares; keep the pair only if the two compare positive (are other to each other); the new item is their sum. So each generation is the sum of two independent draws from the last, given that the two are other.

**Equal weight attracts from everywhere, not only from the process's starts.** On 11 families (full at ranks 4, 6, 8; edges on 5, 7, 9 marks; quadratic sets of 10, 28, 36, 120, 136), the map was run from arbitrary shares with every meaning present: 400 starts per family (60 for the largest), some extremely lopsided (largest/smallest share ratios up to about 10^14), some near equal weight. Every start ended at equal weight, to within 10^-11.

**Why no simple proof yet.**
- In the readings: in exploratory runs (not in a check script), the largest departure across the probes' readings could grow for a step at rank 4, so it is no contraction there.
- The quantities that move one way along the process's own paths (previous section) each move the wrong way from some arbitrary shares (the check tests the sum of logs; audit J checked the other three). Taken two steps at a time, the sum of log shares does best in random sampling, where it fell only from very lopsided shares. But that was sampling: a targeted search finds falls from shares with a largest/smallest ratio of only 44 (edges on 9 marks, exact; `../tools/region_counterexample_check.py`). (Corrected after audit J: the first version gave a threshold of about 10,000 and cited exact arithmetic that the check does not do.)
- At one qubit two steps return the same shares, so the two-step sum of logs is exactly conserved there, as the largest/smallest ratio is for one step.

**So (my reading).** Equal weight looks like the global attractor of every connected family above one qubit. A proof needs a quantity that works for all shares, or an argument about the paths themselves; neither is done.

## A region near equal weight, and where it fails (Dec 26, corrected after audit J)

Check: `../tools/two_step_region_check.py` (log beside it).

**The gap.** Let the gap be the sum of log shares at equal weight minus the sum of log shares now. It is zero exactly at equal weight, and grows the more lopsided the shares are. Gap per meaning below G means the geometric mean of the shares is at least e^(−G) times the equal share.

**What was tested, and what failed.**
- The largest/smallest ratio as the region: paths do leave it; in exploratory runs (not in a check script) lopsidedness grew for a while before shrinking.
- Gap per meaning below 2 and below 1.2: a search that actively tries to make the gap grow found double steps that do (the check covers 1.2).
- **Gap per meaning below 0.6: the search found none.** On 7 families (full rank 4; edges on 5, 7, 9 marks; quadratic sets of 10, 28, 36), every double step it found removed some of the remaining gap. (The first version gave "at least about 4/N"; a stronger search by audit J found removals as small as 0.57/N on edges with 9 marks, so the figure was an artifact of a weak search.)

**But the region is not safe in general (audit J, exact).** On edges with 11 marks, shares with gap per meaning 0.600 move to 0.734 in two steps, so the region is left (`../tools/region_counterexample_check.py`, exact rational arithmetic). And on edges with 9 marks, the two-step sum of logs falls from shares with a largest/smallest ratio of only 44. So the "never left" region holds, by search, only on the 7 families searched; on the edges families the safe region shrinks as they grow, consistent with their contraction ratio tending to 1. (The first version claimed the region for every family, and a fall threshold of about 10,000; both were wrong.)

**What a full proof still needs.** A family-by-family safe region (or a quantity that works everywhere), proved rather than searched for, and an argument that every path enters it. Neither is done.

My reading: near equal weight the full family and the quadratic sets behave simply, but the edges (free-fermion) families get harder to control as they grow.

## Far from equal weight: what pulls (Dec 26)

Check: `../tools/far_region_check.py` (log beside it).

**The skeleton.** When shares are extremely lopsided, each sum of products is dominated by its largest term. So in log terms the map becomes max-plus: a meaning's new log-share is the largest, over positive pairs adding up to it, of the sum of their log-shares. This skeleton is scale-free.

**The skeleton does not reliably pull shares together.** Generic arrangements keep part of their starting spread of log-shares: a median of 4% to 17% depending on the family at step 400, the same as at step 200 in 95% to 100% of starts (the check compares steps 200 and 400; it does not prove a cycle). Some grid arrangements (log-shares 0, 1, 2) keep at least their starting spread; others collapse to spread 0. So the largest-term part alone does not reliably bring a lopsided start in. (Corrected after audit J: the first version said grid starts keep twice their spread and that the skeleton never brings a start in, and cited exact integer arithmetic that no check script does.)

**The real map does.** Computed in log space (so astronomically lopsided starts do not underflow), it reached log-spread 0.5 from every start tested: log-spreads 10, 100, 1,000 and 10,000, and the grid arrangements scaled up. The number of steps grows with the starting log-spread (from 10,000 it took hundreds to tens of thousands of steps). Whether the growth is proportional is not shown: the counts are uneven, and the check only requires that steps from 10,000 exceed three times steps from 100.

**So (my reading).** What the skeleton drops is how many pairs contribute to each meaning. That count adds at most about log(2m) to a log-share in one step, and it is exactly what breaks the skeleton's cycles and pulls the shares in, steadily, from however far out. Near equal weight the geometric-mean contraction (previous section) takes over. A proof would need to show that the count always wins against the skeleton's cycles; that is not done.

(An artifact was caught on the way: a run that did not re-centre the values let them grow to about 2^400, where rounding made the spread look like 0.)

## The families are the Pauli Lie algebras (Dec 26)

Check: `../tools/operator_reading_check.py` (log beside it), explicit matrices.

**The operator reading.** The register proposes reading the comparison space as Pauli operators: F8 gives the table as "background knowledge, not yet source-checked", F4 lists it as the proposal OF.3, and F18 speaks of "the Pauli reading". The Core's signed words supply it from the collection's side (`FROM-OTHERNESS-TO-LIE-ALGEBRAS.md`, step 3a). Checked here with explicit matrices:
- **Full family of rank 2n:** exactly the nonidentity n-qubit Paulis (n = 1, 2, 3). Two of them anticommute exactly when B = 1, and their product is, up to a phase, the Pauli of the sum.
- **Edges on d marks:** they have exactly the combinatorics of the Majorana pair operators iγ_aγ_b (Jordan–Wigner, d = 4, 6): two anticommute exactly when they share one mark, and their product is the pair on the two unshared marks. As sets the Jordan–Wigner pairs span a space with a radical (the parity commutes with every pair), so they are not themselves reaches; odd d is not checked.
- **Hyperbolic quadratic sets (6, 28, ...):** exactly the antisymmetric Paulis, a basis of so(2^n).
- **Elliptic quadratic sets (10, 36, ...):** the Paulis W with JWᵀJ⁻¹ = −W, a basis of sp(2^n) (with real Paulis this is the real form sp(2^n, R); the sets are the same under any phase convention).

For two Paulis the commutator is 2PQ when they anticommute and 0 when they commute. So a family closed under positive pairs is a set of Paulis closed under commutators: a Lie algebra.

**This matches a published classification.** "Full classification of Pauli Lie algebras" (Aguilar, Cichy, Eisert, Bittel, arXiv 2408.00081, 2024), Theorem 2: a set of Paulis with connected anticommutation graph generates, up to "controlled" direct sums, exactly so(n+1) (free fermions), sp(2^n), so(2^n) or su(2^n). Theorem 2 is stated for minimal (Lie-algebraically independent) generating sets. The collection's five connected families (edges on d+1 or d+2 marks, the two quadratic sets, the full space; `Zoom/Classification.md`, via Seven's graph-mutation theorem) are of these same types, so the two agree on the types; they are not the same classification, since their objects and scope differ (corrected after audit J). The 6-set splitting into two silent triangles is so(4) = su(2) ⊕ su(2). A later paper, "Dynamical Lie algebras generated by Pauli strings and quadratic spaces over F₂" (arXiv 2603.08373), works in quadratic-form terms like the collection's; only its title and abstract were seen here.

**What the process is, in these terms (my reading).** Draw two operators of the algebra by their shares, keep them if they anticommute, and take their product. Each step is a commutator of two random basis elements. The limits found above become statements about these algebras:

| Algebra | Equal weight attracts at ratio |
|---|---|
| su(2) (one qubit) | 1: never forgets its start |
| su(2^n), n ≥ 2 (all Paulis) | 2^(1−n): fast, faster with size |
| so(2^n), sp(2^n) | about 2/(2^(n−1) ± 1): fast |
| so(d), free fermions (Majorana pairs) | max(d−4, 2)/(d−2): slower and slower as modes grow |

So the exponentially large algebras mix ever faster as they grow, while the free-fermion algebra mixes ever more slowly, though it still reaches equal weight at every finite size. (The first version said this echoes that free fermions do not thermalize; audit J notes the analogy points the wrong way, since here they do reach equal weight. Withdrawn.)

**Limits.** The matrix checks cover up to 3 qubits and 6 modes. The outside classification is cited from its own statement, not re-proved here.

## The process as a law of readings (Dec 26)

Check: `../tools/reading_law_check.py` (log beside it). Billy: "Follow the math and logic and theory and obelisk foundations, that is how we answer all questions".

Obelisk's own observables are readings: a probe a reads a meaning v as B(a, v). Over the current shares p, write the probe's reading bias as r(a) = Σ_v p(v)·(−1)^B(a,v); it reads 1 with share (1 − r(a))/2. Each generation is the sum of two independent draws given that they are other. Working that through in readings gives an exact law:

r′(a) = [ r(a)² − W(a) ] / [ 1 − W(0) ],  with W(a) = Σ_b p(b)·(−1)^B(a,b)·r(a + b).

- **r(a)²:** for two independent items, the reading of their sum is the product of their readings (`other` is XOR, and comparison is bilinear, F8).
- **W(a):** the correction for keeping only pairs that are other. It comes from the comparisons of the probe with every meaning, weighted by the shares.
- **1 − W(0):** twice the chance that two draws are other.

Checked against the share map on the full family at ranks 2, 4 and 6, for 150 random shares (largest error 4 × 10⁻¹⁴). A first derivation dropped the factor (−1)^B(a,b) in W and failed the check.

**So (my reading).** The bare process can be stated entirely in Obelisk's own observables, with no operators: every probe's next reading is fixed by the present readings and shares. Composition multiplies readings, and the otherness of the pair corrects the product. This is a reformulation, not yet a proof of convergence, but it puts the question in the frame's own terms: does every probe's bias tend to the family's equal-weight bias?
