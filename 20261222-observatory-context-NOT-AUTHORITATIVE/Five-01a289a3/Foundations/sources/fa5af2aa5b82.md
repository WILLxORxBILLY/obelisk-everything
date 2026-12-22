# Eleven sites, two deletion checks and a nonlinear counterexample

**The proposed universal pair-product obstruction is false.** It fails even on a genuinely non-affine 49-edge record. The unrestricted upper bound improves to **1,610,612,736** from 1,879,048,192. The lower bound stays at **1,073,741,824**. No five-step walk or impossibility proof is claimed.

[Interactive atlas](index.html) · [Construction](bound.json) · [Independent checker](independent.py) · [Output](independent.log) · [Formal lemmas](Probe.lean) · [Axioms](lean.log)

The menu consists of binary settings on the 55 edges in lexicographic order on sites 0 through 10. Target every word on every nontrivial cut in the fixed preparation, exact joint law and future cut model of the [original study](../../../../../../../README.md). A cut is indexed by the bit mask of its unique even side. There are 462 balanced cuts of width 30 and 561 smaller cuts. Unless specified, signs are encoded by bits with XOR as multiplication. All claims are internal to this model.

## 1. What the record forced

### The Two-Check Deletion Theorem

Take the 55 integers in the field columns of [bound.json](bound.json) as binary column masks on a 31-bit seed x. Edge e receives the parity of x AND its mask. Let p = 266338304 and q = 1342177280. Keep a row precisely when at least one of the two binary inner products with p and q is 1.

The columns have rank 31, so there are no duplicate settings. The checks have rank two. Exactly 2²⁹ seeds are removed. For each cut C the columns crossing C are independent. Thus every prescribed crossing word is attained before deletion. The entry shift[C] is a 31-bit vector annihilated by all crossing columns and detected by at least one of p and q. If a seed was deleted, XOR with that vector preserves its word and moves the seed out of class 00. This gives a decoder for every cut, including the smaller cuts.

| Smaller side | Cut count | Shift label map on cut kernel has rank 1 | Rank 2 |
|---|---:|---:|---:|
| 1 | 11 | 1 | 10 |
| 2 | 55 | 6 | 49 |
| 3 | 165 | 4 | 161 |
| 4 | 330 | 78 | 252 |
| 5 | 462 | 462 | 0 |

Hence 2³⁰ ≤ N(11) ≤ 2³¹ − 2²⁹ = 3·2²⁹. The saving against the [previous upper bound](../../../../../../../Integrality.md) is 268,435,456 settings. Compared with the lower endpoint the new excess is still 536,870,912.

[bound.py](bound.py) and [bound.txt](bound.txt) generate the object. [independent.py](independent.py) needs only the standard library and the saved bound and pair witnesses. It reconstructs the cuts by smaller sides and checks every explicit shift and rank directly without the search routines. The discovery trail is [parentsearch.cpp](parentsearch.cpp) and [parentsearch.txt](parentsearch.txt), last line. The affirmative proof is independent of search completeness.

### The Fibre Product Filter Theorem

Let Ω be arbitrary with 2³⁰ rows. Retain arbitrary functions on the first 49 edges. Label the other six edges 0 through 5 in order 78, 79, 7–10, 89, 8–10, 9–10. H(C) is the subset crossing C. For every nonempty U contained in some H(C) let K(U) be the real functions summing to zero on every visible fibre of every balanced C with U contained in H(C).

Every balanced visible word must have 2^|H(C)| rows. Given these counts, completion on balanced cuts is equivalent to choosing the same six signs f_i everywhere with f_U = ∏_{i in U} f_i in K(U). Expanding ∏(1+y_i f_i)/2, with one factor of 1/2 per edge, proves the count of any desired label y is one. On a smaller cut demand that every visible word occurs and every hidden word occurs at least once over it. The expansion counts these words too, but uniformity is unnecessary.

| Order | Distinct products | Balanced incidences | All incidences |
|---|---:|---:|---:|
| 1 | 6 | 1,512 | 3,072 |
| 2 | 15 | 1,932 | 3,840 |
| 3 | 16 | 1,064 | 2,048 |
| 4 | 3 | 210 | 384 |
| Total | 40 | 4,718 | 9,344 |

One may safely shrink candidate spaces by the equations f_U f_V = f_W whenever W is the symmetric difference and all three products occur. In particular, for spaces A, B, D for these three products, take the linear map from A tensor B to real functions modulo D induced by pointwise multiplication. Every actual pair gives a pure tensor in its kernel. Contract the kernel against all linear functionals on B and span the results in A. This retains the true first factor because its partner is nonzero. Intersect A with each such restriction, iterating in any order. Also intersect D with the span of products AB. This gives necessary conditions for arbitrary records. The exact nonlinear witness filter in Probe.lean expresses simultaneous compatible choices one step at a time. The tensor relaxation is a written deduction.

If two rows of a balanced visible fibre remain indistinguishable by every surviving function on every crossing hidden edge, completion is impossible. For a smaller fibre, fewer than 2^|H(C)| distinguishable classes also rules out completion. The individual pair tests alone can miss this.

## 2. What it did NOT force

### The Seven Missing Parities Theorem

The concrete [716651.audit](716651.audit) stores 49 masks V and six more X on 30 seed bits. All 15 pairs pass simultaneously on the same record with the same six signs. Each of the 15,345 projected cut tests has full rank. [audit.py](audit.py) and [independent.py](independent.py) check all product requests. The 33 products other than the four stars and three four-cycles always pass. Each of the seven exceptional products is identically +1. Every nontrivial hidden split has exactly that one dependency. Consequently 896 cuts lose one bit each, including all 434 balanced cuts that split the four hidden sites. The other 127 cuts pass. This is a counterexample to necessity of pair failure, not a solution. It is distinct from the upper-bound menu.

### The Nonlinear Intersection Counterexample Theorem

The conjecture quantified over every eligible 49-edge record and asserted the existence of a pair i,j for which span(K(i) K(j)) intersects K(ij) only at zero. Here is a counterexample whose image is not affine under any row reindexing.

Use V of seed 716651. Write a = 266338304, b = 268435456 and D = 246308190829599. For every 30-bit x the visible vector is

    V(x) XOR D · ((a dot x) AND (b dot x)).

Here D is a mask on the 49 physical outputs. An anchor of 30 unaltered independent crossing bits indexes all rows. The 49 augmented masks (V_e,D_e) have rank 31 and the quadratic bit is independent of the 30 linear coordinate functions and the constant. The image contains zero, has size 2³⁰ and spans 31 dimensions. No reindexing can make it an affine flat.

For any visible cut the expectation of a nontrivial output character is zero. When its coefficient on the added bit vanishes, use independence of the old visible columns. Otherwise the only possible nonzero means are at frequencies 0,a,b,a XOR b, since the quadratic sign has exactly that support. [warped.py](warped.py) checks that every one of the four forbidden augmented masks is outside every visible crossing span. Thus every visible projection remains uniform on all 1,023 cuts.

For the intersection test it suffices to use functions of six bits y, the four parities of the consecutive seven-bit seed blocks and seed bits 28 and 29. Given a cut, project the kernel of its augmented crossing map onto the seven coordinates (y,extra bit). For each visible word its solution space in the 31-bit domain is a coset. Each possible seven-coordinate value in the projected coset occurs equally often. Intersect with the graph of the quadratic bit, which depends only on y. The resulting sets of y values are exactly the cells used in [exact.py](exact.py). Every cell used is attained, witnessed by any seed with one of its y values. Thus exact rational elimination on these 64 inputs computes the restricted K spaces.

[tensor.py](tensor.py) computes a basis of the restricted product span P and restricted joint kernel J. It uses dim(P)+dim(J)−dim(P+J). The dimensions below are exact on this six-bit subspace and lower bounds in the full problem.

| Pair indices | 01 | 02 | 03 | 04 | 05 | 12 | 13 | 14 | 15 | 23 | 24 | 25 | 34 | 35 | 45 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Intersection |16|4|19|5|16|8|15|21|2|21|4|3|10|4|4|

Every entry is positive. [tensor.log](tensor.log) saves the dimensions. This refutation requires neither the billion-frequency census nor a symmetry restriction on prospective solutions.

### The Unfactorable Pair Theorem

On that same nonlinear record edges 78 and 7–10 allow respectively 14 and 5 balanced Boolean choices modulo flips. **Zero pairs coexist**, although the restricted intersection has dimension four. The smaller tests leave 12 and 3 individual choices. Here is why these counts cover arbitrary signs on all rows.

Write f for the sign and g for its product with the quadratic sign. Orthogonality to pulled-back visible characters forbids the coefficients of f on masks (w,0) and of g on masks (w,1) lying in any relevant augmented span. [warped.cpp](warped.cpp) exhausts all these masks by testing orthogonality against each kernel basis. In each coset of span(a,b) the transform from f to g is the four-by-four matrix with entries +1/2 except at offsets a XOR b where it is −1/2. Let m and n count the surviving positions on the two sides. When m+n<4 there is no survivor by the support inequality mn≥4, obtained by Cauchy–Schwarz on each output. For m+n>4 the dimension is m+n−4, since all entries are nonzero and any three-by-three minor is invertible by orthogonality. For equality the only possible exception is m=n=2, where a vanishing two-by-two minor gives dimension one. [blocks.cpp](blocks.cpp) tests that minor exactly.

The six full kernel dimensions are 9,15,6,10,6,4. For five edges, excluding 79, all surviving blocks use only the six y parities. [blocks.txt](blocks.txt) and [blocks.log](blocks.log) record the complete surviving blocks. [exact.py](exact.py) checks the reduced ranks, enumerates every ±1 choice on free coordinates by rational back substitution and directly tests the resulting signs on the projected fibres. [nonlinear.log](nonlinear.log) and [nonlinear.json](nonlinear.json) contain all results. In particular, each pair in the star 7–10,8–10,9–10 is attainable individually on all cuts, while the star has no common solution. No Boolean classification is asserted here for 79.

## 3. Exact minimum repair

### The Seven-Bit Deletion Limit Theorem

For the new 31-bit parent, suppose membership in the deletion set may depend only on the four seven-block parities and the three remaining seed bits. The exact maximum deletable fraction is 1/4, even for an arbitrary Boolean decision on these seven bits. The projected kernel steps for balanced cuts include 8,65,73. Every balanced word has just two possible seeds, so two deleted classes cannot differ by any of those three labels. Since 8 XOR 65 = 73, the 128 labels partition into 32 four-element cliques. At most one label per clique may be deleted. The two checks attain the limit. This also proves that among homogeneous linear deletion rules on the whole parent, two checks are minimal. Indeed all 462 balanced kernel equations demanding a single nonzero check have coefficient rank 31 and augmented rank 32. This last fact does not prohibit nonlinear rules on the whole parent.

[receipt.py](receipt.py) checks recovery of the four choices from the clique label with two probes. [Native receipt](blocks-checked.json) · [Local result](blocks-local.out) · [Digest](receipt.log). This is a finite recovery control. The all-cut proof uses the rank and shift certificates above.

## 4. Next foundational reduction

### The Six Surviving Labels Theorem

The computational scope is the specific family in [frob.cpp](frob.cpp). Sites 0–6 rotate, the 28 spokes are unit coordinates, and the three singleton distances 1,2,4 use cyclic translates of three masks. Each mask is generated by doubling the seven-site indices, rotating the first three spoke blocks and cycling the last two bits through 1,2,3. In the initial mask the first two seven-block parities are fixed to zero. All 2²⁶ remaining seeds are tested. These are supplied choices. The counts in [pool4.log](pool4.log) and [pool5.log](pool5.log) give 24,804 with passing visible projections. Restrict the screening witnesses to linear functions of six fixed parities. Exactly 1,662 seeds admit some witness for every pair separately, with 42 admitting a common six-sign assignment passing all pairs. The computational tests on these selected records allow arbitrary nonlinear missing signs.

[batch.py](batch.py) certifies six labelled variants per representative by explicit site permutations and comparing normalized basis coordinates. [family.py](family.py) checks the order-three symmetry on all visible columns and transports two full character censuses to the other edges. [two.cpp](two.cpp) checks the 2³⁰ frequencies by bit masks of 64 at a time. A character survives exactly when nonconstant on every relevant balanced visible kernel. For seed 716651 the two-orbit method agrees byte-for-byte with the direct six-edge enumeration.

For retained linear records a surviving frequency x on one edge is impossible if for every candidate y on another edge the sum x XOR y is forbidden and has a unique representation by the current two lists. Its product coefficient would then be a single nonzero term. Repeating this deletion is sound regardless of cancellation at repeated sums. Higher product supports are restricted to allowed frequencies in the sumsets for every decomposition. Iterate further using the symmetric-difference identities. Only necessary tests are used. [eliminate.py](eliminate.py) implements these operations. A nonzero visible kernel vector annihilating all possible crossing frequencies witnesses two indistinguishable rows.

| Reason for exclusion | Representatives |
|---|---:|
| Pair filtering emptied a domain | 83 |
| Pair filtering forced indistinguishable rows | 161 |
| Higher products emptied a domain | 25 |
| Higher products forced indistinguishable rows | 3 |
| Smaller cut lacked enough hidden words | 3 |
| Independent character lists forced a failed star | 1 |
| Unresolved | 1 |

For seeds 23618238, 23694422 and 49306675 the respective masks 1035, 1035 and 1037 add only two dimensions of possible character variation, while three hidden bits require eight words. Four possible classes cannot supply eight. For 57231403, the three star domains have ten linearly independent characters each. Squaring a sign makes each nonconstant frequency vanish. Unique pair sums therefore force a single character per edge. [condition.py](condition.py) tests the 1,000 triples and [condition.log](condition.log) records none surviving. [totals.py](totals.py) and [totals.log](totals.log) check the classification and give 1,656 exclusions. All 42 shared-pair cases have balanced collisions after pruning.

The one remaining representative is **14241230**. The three edges meeting site 10 start with 1,129 frequencies each. [star.py](star.py) and [star.log](star.log) find eight linear triples for balanced cuts and none after smaller cuts. The remaining question in this family concerns **nonlinear** signs. The unrestricted question additionally quantifies over all other records, including those without these symmetries. The pair-product refutation eliminates one proposed universal proof route. It does not decide equality.

### Verification scope

Self-review against [the prior statement](../session-check/Results.md), with the original fixtures replayed in [replay.log](replay.log). [Probe.lean](Probe.lean) proves general deletion, clique, exact compatibility, collision and recovery lemmas. [Lean 4.36 log](lean.log) reports only standard axioms. Numerical ranks, search counts, Walsh reductions and application of the lemmas are exact programs and written deductions. No Lake build ran.

Run bash receipts.sh for compact checks. Run bash restart.sh for the search and larger replays from this folder. The batch phase reuses saved spectra and certificates when available. The two broadest raw spectra are handled separately. The 224 MB nonlinear mask stream is regenerated by warped.sh and identified by warped.sha. [visual.log](visual.log) checks the interaction logic in a simulated DOM. The atlas uses no external assets.
