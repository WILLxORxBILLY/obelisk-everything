# The Two-Row Exterior Theorem

Consider an eight-equation binary linear constraint system with a five-row odd dependency. An outside variable occurs in none of the five. **If at least one of the other three equations contains no outside variable, every finite-dimensional solution gives a signed tensor Pauli solution in no greater dimension.** In particular the two minimum dimensions agree. Multiplicities, signs and edge splittings are arbitrary. This is a written proof with a finite binary calculation and selected Lean lemmas. It is a self-review, pending external audit.

[Interactive proof atlas](index.html) · [Local dimension proof](Dimension.md) · [Lean](Probe.lean) · [Exact computation](six.py)

## 1. What the record forced

Rows consist of commuting Hermitian involutions with specified product ±I on a nonzero finite-dimensional complex space. The five distinguished rows have even column degrees and odd total sign bit. We use the [previous pentagram proof](../petersen/README.md) through the following specific steps.

* Merge identical columns by multiplying their commuting factors. Lift by placing the product on one occurrence. Delete variables of empty support. After the outside eliminations below every weight-four core factor commutes with every core factor, so fix its joint signs on a nonzero sector. All outside words needed after elimination are words of core factors. There is no restriction to a sector of a heavy operator before eliminating a potentially noncommuting outside variable.
* At the ten K₅ edges, called sites, the total products P are the multiplicity-amplified three-qubit pentagram. Distinct sites commute factorwise except possibly at Petersen neighbors, namely disjoint edges. Every factor at e has core expansion supported on I and P_e. All three neighbors' P letters implement the same conjugation on that site.
* Use the Petersen Commutator Theorem for two internally commuting families whose totals commute with both families. All cross commutators become signs on a joint sector. Indeed in the replacement at a third site the total cancels before testing the third factor. The endpoint slide only needs that the opposite total commute with the sliding letter. The same proof applies to internally **signed** families with scalar totals. Moving an internally signed replacement to the end changes its word by a scalar disappearing in the commutator. The endpoint slide uses an ordered product and requires no internal swaps.
* A signed family with scalar total exchanges by signs with P on a joint sector by the triangle-flip proof there. The centrality in these two steps is relative to all surviving site factors. Only once signed exchanges hold do we collect products up to signs.

Use additive notation for same-site products of commuting involutions. The outside support mask D is the set of nonempty subsets of a,b,c realized off the core. Permute these names freely. Here is the precise coverage of the proof, including some systems with outside variables in all three rows.

|Case|D up to permutation|Labelled count|
|---|---|---:|
|Earlier closed and shared results|empty or {abc}|2|
|Marked|{c} plus any subset of {ab,abc}|12|
|Linked|{a,c}, {a,c,ac}, or {c,ac}|12|
|Double|{ab}|3|

Every subset of {a,c,ac} falls in the table. The union over the three choices of two rows has 19 masks, including the empty mask. The table covers 29 altogether. See [native.py](native.py). This is a sufficient condition. No count here weights masks by frequency of systems.

### The Marked Erasure Theorem

When c has an outside singleton, erase c, saving its remaining pairwise commutations. Merge identical nonempty columns of the surviving rows. Mark a merged column exactly when *every* copy used c. Require all marked products to commute with each other. This is exact in both models. In the forward direction all the products used in this test commute elementwise across classes. In the reverse direction put each merged value on an unmarked copy when possible and otherwise on a marked copy. One private c variable receives the signed product of the tested terms, the rest identity. This is again a Hermitian involution, Pauli when the inputs are Pauli. If two rows have private variables a double outside just on those two can first be discarded by absorbing it in each private product.

For the Marked case the remaining outside is absent or a single shared product W on a,b. Eliminate W by solving row a. The aggregates A,B of the two memberships have proportional totals, each commuting with both families. Their exchanges are signed by Petersen rerouting. Thus F=A+B is a signed family of scalar total, with signed P exchanges. If there is no W, A also has scalar total and signed P exchanges. At a site write H for the ab tag. The four tags ab,a,b,empty are
     
    H, A+H, A+F+H, P+F+H.

H commutes with all A,B. Solve missing-tag equations locally by binary elimination in H,A, keeping A fixed in the no-W case. Retain consistency relations on the fixed letters. Free letters have signed mutual exchanges and signed exchanges with F. Only exchanges with P may remain unsigned. The W test, when needed, is a test with the ordered total of A up to sign. All marked commutations are therefore covered by the one-flip case of [the dimension proof](Dimension.md). Preserve the actual A,B aggregate exchanges in reconstruction. In the shared case the relative total sign follows by collecting the same F product with the same A,B signs, and defines W consistently in both rows. In the absent case retain both scalar totals.

### The Linked Product Theorem

For Linked erase c as above. A projected outside on a is absorbed as the signed total X of the on-core a family, meaning the ordered product of all X_e, with heavy factors included. For {c,ac} the outside is marked, so test this word against every marked core tag. In the other cases it need not be tested. Row b is closed, with aggregate G, hence has signed exchanges with P. At a site let H be the ab tag. In order ab,a,b,empty the tags are

    H, X+H, G+H, P+G+X+H.

Here X in the display denotes X_e. The H and X letters all commute across sites by row a. H commutes with G everywhere. Solve missing-tag equations locally in H,X, retaining a subset as free letters. In addition to the one P flip there are at most two independent G actions at each site because the three neighboring G actions sum to zero. The only potentially unsigned exchanges are H against the flip and X against the flip and these two G directions. Require all original site pair tests, X-family commutation, and when marked the outside word test. [The dimension proof](Dimension.md) gives the bound, preserving the b total. Recover the outside then the c singleton by their respective row signs.

### The Double Product Theorem

Let the sole outside type be ab. Eliminate its product W by solving a. Write A,B for on-core aggregates in rows a,b and G for row c. The totals of A,B are proportional and commute with both families. They need not commute with G. Put

    U = ac tag, V = bc tag, H = abc tag, Z = ab tag + H,
    X = A+Z, Y = B+Z, F = A+B = X+Y.

Z commutes with all A,B. Thus X,Y have signed mutual exchanges by the Petersen argument for A,B. F has scalar total after collecting the A,B totals. F,G are signed families of scalar total, so P,F,G have signed mutual exchanges on a joint sector. The fixed letters will be P,F,G. In order a,b,c,ab,ac,bc,abc,empty the tags are

    X+U, X+F+V, G+U+V+H, Z+H, U, V, H, P+F+Z+G+U+V+H.

If c-only and empty are both present, set U to identity when a-only exists, otherwise U=X. Likewise drop V when b-only exists, otherwise V=Y. Absorb dropped factors into their singles and the empty class according to the display. This keeps A,B,G, every required commutation and every absence. In particular U,V now exchange by signs with F there.

**The cross transfer.** At every remaining e, absence of c-only or empty gives, respectively,

    U+V = G+H   or   U+V = P+F+G+Z+H.

For f neighboring e use group commutators [x,y]=xyx⁻¹y⁻¹. Since U commutes with X and V with Y, and X_f,Y_f commute,

    K = [U_e,F_f] = [U_e,Y_f] = [U_e V_e,Y_f] = [S_e,Y_f],

where S_e is G_e or (P F G)_e. H,Z commute with Y. This is the [Lean crossTransfer identity](Probe.lean) followed by cancellation.

Here is the full centrality check. At sites k outside N(e), including e, U_e commutes with all factors at k. If k neighbors f, replace F_f via its scalar total. Inside the commutator only the two other neighbors of e remain, up to scalar, and neither neighbors k by absence of four-cycles. If k does not neighbor f use the original expression. For k in N(e), every factor at k commutes with F_f and Y_f, including when k=f. The first expression then commutes with U,V,H,Z,X,G at k since each commutes with U_e. The last expression commutes with P_k and F_k since their exchanges with S_e are signed. This spans the local factors. Hence K is central and a sign on a joint sector. Interchange U,V and X,Y for the other commutator. Consequently X,Z,U,V,H have signed mutual exchanges (use Y=X+F for the X,V pair), and signed exchanges with F.

Only X and possibly Z can still have unsigned exchanges with G. When empty is absent the display expresses Z in P,F,G,U,V,H so its G exchanges are signed. When empty exists and ab-only is absent Z=H. Otherwise with empty and ab-only available, set Z to identity by putting H on ab-only. This modifies both A and B by the same commuting Z factors, changes the inferred W consistently, and frees the old Z into empty. In the case with c-only present, empty absent and both ab-only and abc available, use Z+H as the ab-only factor and set H to identity, keeping the ab-only factor unchanged. The lost H is absorbed in c-only. Both totals change by the same product of H's, which commute with the a,b factors. Check the empty formula using the new Z equal to old Z+H.

Solve all absences in X,Z,U,V,H by local elimination. If a-only or b-only is absent, X equals U or V+F, so only P flips can be unsigned. Otherwise at most two independent letters besides X need remain. With both c-only and empty missing, two independent equations on U,V,H,Z prescribe U+V+H and Z. With only c-only missing, Z is dropped or H and U+V+H is prescribed. With only empty missing, at most three variables remain among U,V and the ab-only tag, with their sum prescribed. With neither missing, U,V have already dropped and Z is dropped or H. Further absences can only decrease nullity. Thus the [six-coordinate bound](Dimension.md) applies. Require all site pair tests including the actual A,B exchange signs. Preserve the scalar total of F and the c product. Reconstruct W from a. The same collecting signs give the b product, and W commutes with every a,b factor by the two expressions for it. This completes the proof.

## 2. What it did NOT force

### The Erasure Collision Theorem

Use an unsplit pentagram, in site order 01,02,03,04,12,13,14,23,24,34 with only star 4 negative. Copy stars 2 and 3 as a,b. In positive c put a private variable and the pair 01,02 on one input, 01,23 on the other. The fixed record is the seven rows after deleting c. The target bit is infeasibility. The first input has minimum eight by the displayed core and signed product decoder. The second forces disjoint core factors to commute, impossible in every dimension. This is a collision between two systems after erasure. It gives no gap within a system.

## 3. Exact minimum repair

On precisely these two inputs with no future observations, Obelisk.recovery_iff_constant_on_fibres precludes a decoder from the erased record. Observe one bit saying whether the marked pair is disjoint. The decoder returns that bit. This proves the exact minimum of one binary observation on this domain. [Probe.lean](Probe.lean) proves both fibre implications and [native.py](native.py) checks the two products, comparison rank and finite repair.

## 4. Next foundational reduction

99 labels are outside this proof. For example D={ab,ac} has no private erasure and A,B need no longer have proportional totals. D={a,b,c} leaves three commutation tests and no scalar extra family. Each outside variable in both examples occurs in at most two rows. Thus the per-variable interpretation of the question remains open. A gap on any remaining pentagram still requires dimension at least 16 by the prior multiplicity-one proof. The unrestricted eight-row question also includes other shortest odd dependencies. No noncentral gap has been established here.

### Audit boundary

The proof assumes the earlier pentagram core and triangle arguments and the stated finite-dimensional representation facts. [Dimension.md](Dimension.md) spells out the local extension. The kernel checks include the bypass geometry, group transfer and fibre repair. They do not formalize the representation argument or the finite rank sweep. The [replay](replay.sh) uses a scratch copy of prior controls. Native checks use the supplied read-only binaries. See [audit manifest](manifest.json), [Lean output](Probe.log), [native output](native.log) and [checksums](SHA256SUMS).

### Replay notes

Run `bash replay.sh` in this directory with the shared read-only cache and local binaries available. The 26 earlier controls, seven-row fixture, ordering collision, shared endpoint checks and earlier Lean file replay inside baseline. The new sweep in six.py uses only Python integer arithmetic. Each saved clique records the graph mask, basis, form and five vectors. verify.py generates subspaces in reduced echelon form, uses elimination for form rank and seeks the conjugator for every required pair again. It shares no imports with the generator beyond the Python standard library. This is a second implementation by the same author. The five-coordinate rankcheck.py sweep is redundant. The exploratory local.py and clique.py logs are partial or superseded, with no inference drawn from a stopped run. The atlas is offline HTML with vector graphics. Its test is a simulated DOM, without screenshot inspection. The original timed manifest is retained on replay.

The narrower condition that *each* outside variable has support size at most two allows 64 masks. The table covers 22 of those and leaves 42. In particular the first unhandled size of D in that regime is two, uniquely {ab,ac} up to relabelling. For this pair write W,V for the two outside products and absorb heavy signs. The required on-core totals are A*=±WV, B*=±W, C*=±V with W,V commuting. In the third-site replacement for [A_e,B_f], the extra V need not cancel against B_f by row incidence. This pinpoints the missing hypothesis of the Double Product argument. It does not prove that a different argument cannot supply it.
