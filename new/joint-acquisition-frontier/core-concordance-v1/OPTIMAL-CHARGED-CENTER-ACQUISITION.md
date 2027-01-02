# Core concordance XXX — fourteen exact center reads, 92-unit optimal charged panel and three forced chart distinctions

2027-01-02. Continuation of [XXIX](ATTAINABLE-JOINT-FUSION-MEMORY-238.md), which proved the actual joint compiler's accessible fixed-grade kernel is K_E×K_U with each K=ker σ of alternating 16×16 binary matrices, dimension119. We now reduce its acquisition problem by the original force/collision/least repair discipline. A center-vector read is a declared read of the relative character shift M(x,·) on one chosen grade x, with the other grade fixed. It is **not** an already implemented physical read. No inference that the original signed Pauli comparison exposes categorical center labels.

## 1. All-size sharp acquisition law

Let V have even dimension d with nondegenerate alternating C. Unknown M is an alternating form subject to σ_C(M)=0, where σ_C pairs M with the inverse symplectic bivector. A vector read at x returns M(x,·), the whole d-bit row (one relation M(x,x)=0). For a set of queries spanning U of rank k, all invisible differences factor through V/U. The invisible space is exactly

    Alt(V/U) ∩ ker σ_C.

Its dimension is binom(d−k,2)−ε, where ε is one if the induced bivector is nonzero and zero otherwise. Equivalently ε=1 iff Ann(U) contains covectors whose pairing under C⁻¹ is nonzero. This follows directly by evaluating σ on forms supported on the annihilator. Therefore the exact read rank is

    binom(d,2)−1 − binom(d−k,2)+ε.

At k≤d−3 there are at least two independent invisible differences regardless of the choice of reads, so no algorithm can identify every feasible M. The same collision rules out even adaptive algorithms: follow their deterministic zero-response route; any nonzero invisible M gives identical responses and choices. Exact randomized zero-error can be treated by conditioning on its internal control. At k=d−2, an annihilator plane nondegenerate under C⁻¹ makes the difference space zero. Thus the exact minimum is **d−2 full vector reads** (d≥4), versus d−1 for an unconstrained alternating form. The one norm constraint saves an entire vector setting, not just one scalar bit.

For the joint kernel of XXIX the two data forms are independently attainable, so one cannot rely on cross-chart correlations. A common set of d−2 vector settings suffices precisely when its common annihilator plane is nondegenerate in both inverse forms. At d=16, a fixed optimal menu requires 14 settings, and no adaptive common menu of 13 can succeed. If one chart remains unreadable after a transcript, independently vary its attainable kernel residue without varying the other.

Any prefix of an optimal ordered 14-setting menu has nondegenerate inverse-form restriction in its annihilator, because the final plane is contained there. Its exact one-chart read ranks for k=0..14 are

    0,15,29,42,54,65,75,84,92,99,105,110,114,117,119.

Thus both charts gain 30,28,26,...,4 independent bits per successive setting; exact cumulative rank 238. This is a probability-free acquisition hierarchy derived from the actual conditional record, not a thermodynamic entropy measure. When every individual output component may be chosen freely, 119 independent scalar queries per chart suffice and are necessary. In original common grade coordinates omit any one common nonzero coefficient of σ from the 120 basis-pair tests and reconstruct it using the norm relation. There are 16 such common opposite-block coordinates in the real E/U pair; the replay also records them.

## 2. Actual E/U charged menu: exact conditional weighted optimum

Use the original XXV eligibility and standalone FLO-nullity catalogue tariff: B_E(a,b)=B_U(a,b)=1 and eta_E(a,b)=eta_U(a,b) for the charged grade (a,b), and max of its two chart standalone nullity prices. Equal chart supports mean both endpoint masks agree. These numbers price the previously proved conditional **charged rotation supply**; the following is a weighted probe *selection* theorem using that tariff, not proof of the cost of reading a center vector on hardware.

Exact census of the 18,304 shared signed charged triples:

| max tariff | candidate count | span of cumulative cheap pool |
|---:|---:|---:|
|6|126|12|
|10|2610|16|
|14|12386|16|
|18|3182|16|

Any successful 14-setting panel must contain 14 independent grades. At most 12 independent grades cost6; all others cost at least10. Therefore 12·6+2·10=92 is an unconditional minimum for the specified weighted abstract menu. The following panel attains it (a,b given as decimal 8-bit words). The cheap twelve span the whole cheap subspace. Exhaustively quotient the 2,610 tariff-ten candidates by that subspace; all fifteen nonzero quotient classes occur, and exactly sixty distinct quotient pairs yield an annihilator plane nondegenerate in both charts.

| a | b | tariff | identical supports |
|---:|---:|---:|---|
|5|48|6|yes|
|5|53|6|yes|
|5|58|6|yes|
|5|64|6|yes|
|5|185|6|yes|
|10|48|6|yes|
|10|112|6|yes|
|48|5|6|yes|
|64|5|6|yes|
|134|10|6|yes|
|104|148|6|no|
|104|252|6|no|
|3|25|10|no|
|6|51|10|yes|

Annihilator covectors are 34181 and 34234; their two inverse-form pairings equal one in both charts. This exact rank test avoids searching the 18,304 choose 14 possible panels. The selected panel has three chart-dependent support types.

**Three are necessary at cost92.** The common-placement cheap candidates have rank10, so at least two of the twelve cheap independent axes differ in placement. The union of the cheap span and the entire common-placement span has rank14, annihilator spanned by covectors 63 and 16128. Their inverse-form pairing is zero in E and U. A cost92 panel with exactly two differential axes would span that whole union (two expensive axes both common), so it would leave a nonzero invisible form. At least one expensive axis must also differ. The exhibited panel achieves three. This is sharp among all 18,304 eligible types at the optimal tariff, not merely within the prior library.

For the already-installed 16-axis library of XXV, an independent census of the 120 pairs of omitted axes finds 43 valid omissions: among the four tariff-ten axes, omit (13,15), (13,16), or (14,16) to attain 92 while retaining fourteen independent queries. No need to redesign the installed supply just to achieve the optimum; the all-bank panel above independently attains the same optimum.

## 3. Exact force and deletion replay using the archived dictionary evaluator

Generate the actual coordinate coefficient bank for each chart from the original B rows and panel. For each deleted full read, solve the homogeneous linear collision system together with σ=0; pick a nonzero attainable M. This produces 28 different deletion witnesses (14 per chart). Every other full read is exactly zero and the deleted full read changes, proving minimality at each step. The complete row matrix has rank119 modulo σ and the displayed prefix rank curve.

For each chart the generated .obl basis bank includes zero and 119 independent residue forms; it proves cover and injectivity of the full record, and four Boolean derives of target coefficients. For each deleted read the two-case bank checks refuted cover/force without the read and successful cover/force/derive after repair. The two-case compressed output indicator equals whether any component of the actual full vector differs on those two cases. This is the finite collision/force argument on exact host-generated center values, not fabricated .obl physical operations.

Ran the archived dictionary statement evaluator obl_eval2.py, source SHA256 recorded below, from the authorized recovered repository, with no new native Rust runtime installed. Results: 82 unique evaluated judgments passed (30 covers, 28 force, 22 derive, 2 perp), zero skipped. Flipping every judgment rejects all 82, zero skipped. Thirty fixture files deduplicate to sixteen equal-byte-distinct banks. The all-size theorem is the linear algebra proof, not the finite evaluator test. The original interpreter, actual physical center read, and Lean certification remain outstanding.

SHA256 of archived statement evaluator: 4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0.

Reproduce using core30-panel.py and the verified archived evaluator. The candidate and quotient exact census is core30-cost.js. Source files, receipts and all fixture bytes are reproducible from the generation program. This is a clean bridge from the force logic to the phase record: the grade-only state admits collisions; a cheapest admissible fourteen-setting abstract panel forces all 238 bits, with no redundant query settings.

## Next proof target
The previous phase result, this exact query bound, the latest adaptive reducibility proof, and Papers 24's protected comparison construction now define a single concrete design target: implement a **genuine permitted center vector read** using the original native operations and the actual coherent port interface, or prove an exact inaccessible-observable obstruction. Price its read, action, ancilla, and source costs separately. Test actual signed comparisons against same-grade witnesses from XXIX. Do not substitute the host table for a physical act. L2/L3 and environment/source stability apply only after that implementation contract is specified.
