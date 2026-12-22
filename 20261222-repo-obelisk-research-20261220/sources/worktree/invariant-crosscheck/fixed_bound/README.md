# The Opposite Port Theorem

**The complete profile of a touching exchange distinguishes it from every exchange through the opposite port whose other port is generated on the same progression, at every rational subdivision and either sign.** Even a rival outside that progression must avoid entire closed neighborhoods. Whether *every* third match is impossible remains open.

[Combined statements](Main.lean) · [Checked declarations and replays](verified.log) · [Direct recovery statement](Probe.lean#L125) · [Force calculation](force.log)

## What is being compared

The supplied structure is a ternary port table satisfying [Obelisk.One.Axiom](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean). The operation at coincident anchors is guarded by identity. The vertices are the functions at distinct pairs. In their simple graph, an edge joins distinct commuting functions. An exchange touches another when the functions agree at exactly one input. The proved port result identifies this with sharing exactly one fixed port. A touching pair already forces room for a third port by [PortGap.three](Main.lean#L9).

The record at center X contains one answer per neighbor W of X. The answer is yes precisely when W and the vertex in question have a common neighbor. The names of the test vertices are retained inside the graph. There are no port labels in this record. We allow the entire static graph and no further observations. Write

    B_X(Y) = { W adjacent to X | some P is adjacent to both W and Y }.

In a presentation, let T_X be conjugation by X. The local target for a particular touching Y is the predicate on arbitrary Z that Z belongs to {Y, T_X Y}. The original global target is unique agreement on the anonymous graph. These targets have different necessity statements.

### The Paired Fibre Theorem

The profile of X is empty because the gap in the axiom rules out triangles. Every neighbor of X has the full profile since X itself witnesses every answer. There are infinitely many such neighbors in every model with at least three ports. A touching Y gives a nonempty proper profile. Thus X and its neighbors are excluded from that fibre. [Proof](CoreGap.lean)

The genuine T_X preserves every profile. It is fixed-point-free outside the closed neighborhood. Consequently a third match Z to a touching Y automatically supplies a fourth, T_X Z. No fibre containing a touching Y has size three. The local target is decodable from this full record exactly when that fibre has no four distinct members. This is [PortGap.exact_question](Probe.lean#L125), by [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean). When possible, compare the profile with B_X(Y). Any failure gives two equal readings requiring opposite decisions, so one additional Boolean is necessary and sufficient for this particular predicate, attained by the predicate itself if arbitrary tags are allowed. This is a tag bound, with no claim that a new graph observation realizes that tag.

A graph automorphism squaring to identity and fixing exactly the closed neighborhood fixes each test individually. It therefore preserves all the answers, even if it moves every intermediate witness. The [prior reduction](FixedTests.lean) shows failure of the global target would require infinitely many touching vertices with fourfold ambiguity at each center. A single crowded fibre would not establish global failure. A universal two-member bound would suffice for global recovery with zero additional data. No port action is attributed to a candidate graph automorphism.

## How the exclusion works

Take X at the pair a,b and Y at a,c. The axiom gives the [indexed progression](../second_involution/Two.lean#L9) u with u(0) = b and u(q) = c for any requested positive step count q. It gives distinct ports and the two evaluation rules

    S(a, u(i+j), u(i)) = u(i+j+j)
    S(u(o+t), S(a,u(o),u(o+t)), u(o+i)) = u(o+j)    when i j = t² and i,j,t > 0.

Arithmetic here counts steps. We denote u(i) by its index during this proof, the port S(a,b,u(i)) by −i, the exchange at a,i by Y_i, and the exchange at i,−i by W_i. Each W_i is a neighbor of X. Refining a step into K parts reproduces every old point at index Ki by [refine_at](Far.lean#L12). There is no assertion that the indices exhaust the ports.

### The Shared Input Theorem

Suppose W marks Y via P. Commutation swaps the fixed ports of each adjacent vertex. Hence W(a) = b and P(a) = c. Evaluating WP = PW at a gives the key identity

    P(b) = W(c).

Every witness for this answer supplies the same value at b. For two positive tests W and V their outputs W(c) and V(c) belong to the very same sample set of the port law. Its gap forbids

    S(a, S(c, S(a,c,b), a), W(c)) = V(c).

This works for arbitrary W,V, including equal tests. [Proof](CoreGap.lean#L49)

### The Two Squares Theorem

Two sufficient rules for the indexed tests follow from the law. The second rules out witnesses anywhere in the ambient model.

* If c² − t² = r², 0 < r < c, the pair at c−r,c+r witnesses a yes for Y_c at W_t.
* If t² − c² = k² + s² with k,s positive, the answer is no. All indices can be cleared to a common integer scale.

For the second rule a hypothetical witness P exchanges a,c and t,−t. Conjugating P by the exchange at a,c/2 gives a neighbor A of X taking t+c to −(t−c). The following step carries the proof beyond a calculation on the displayed ports.

If an arbitrary neighbor A of X sends i·n to −j·b for positive integer indices i,n,j,b, it sends i·b to −j·n. Compose with the exchange at ±(i·n) and with X. The resulting map fixes a and 0 and sends i·n to j without the sign. It carries the entire progression of that step by induction. Undoing the two exchanges gives A(i) = −jbn. Swap the input and output using involutivity and commutation with X and repeat the argument with b steps. This is [transport](Opposite.lean) and [rescale](Exclude.lean#L11). The positive version is in [Link.lean](Link.lean).

Use this rule to get A(k) = −(k+v) with v = s²/k. In integer form, choose i n = t+c, j b = t−c, i b = k and j n = k+v. Clear denominators and double the common scale if needed. The factorization exists by taking i to be the greatest common divisor of t+c and k, then n = (t+c)/i and b = k/i. Coprimality gives b dividing t−c. The other sample comes from W_s(k) = v. At input −k these two exchanges give k+v and −v. The gap exchanges the two via the midpoint k/2, a contradiction. [Kernel statement with every integer certificate exposed](Exclude.lean#L46)

### The Opposite Port Theorem, proof

The competing vertex has anchors 0,p. If it gives a yes at W_t, the intermediate P must take 0 to p. As P commutes with W_t it sends a to W_t(p). Thus the same witness gives a yes for Y_e whenever e p = t². This uses only evaluations on a single generated progression. [Lean transfer](Far.lean#L28)

To separate Y_q and the rival, use positive p,q and choose f,g from (12,25) and (60,169). At least one satisfies fp ≠ gq. Set

    S = fp,  T = gq,  C = S²+T²,  U = 2fgq².

The following identities hold in the step counts.

| f,g | L | J |
|---|---|---|
| 12,25 | 144p² + 175q² | 360pq |
| 60,169 | 3600p² + 20111q² | 7800pq |

In each case C² = U² + L² + J². Refine the progression by K = 2JC². Put D = 2pU, t = DJC and e = DJU. Then

    t / (Kq) = 2ST / (S²+T²),    e(Kp) = t²,    t² − e² = (DJL)² + (DJ²)².

The first identity gives a yes for Y at W_t by the two distinct endpoints at indices 2(2JCq)S² and 2(2JCq)T². The other identities force a no for the rival. The [formal proof](Far.lean#L59) supplies the actual integer indices of both calculations. Sign reversal for p follows by the genuine T_X. [Both signs](Barrier.lean#L34)

### The Neighborhood Exclusion Theorem

Let Z have the same profile as Y. Suppose W is *any* neighbor of X taking c to a nonzero step of this progression, or its reflection. True conjugation T_W fixes X and sends Y to an excluded opposite-end vertex. It transports equal profiles to equal profiles, so T_W Z must have a different profile from Z. Consequently Z cannot be W, adjacent to W, or sent to its partner by T_W. The ports of W and Z may lie outside the progression. [Proof](Barrier.lean#L54)

### The Infinite Tests Theorem

For every touching Y there are infinitely many distinct positive tests and infinitely many distinct negative tests. Each selected negative test has no path of length zero, one or two to *any* member of the fibre. Conjugating by that test changes the member's profile. The proof constructs the positive family at the step ratios 2l/(l²+1) for l ≥ 2 and the negative family at 1+2n² for n ≥ 1. It proves injectivity of both families. [Construction](Depth.lean) · [Only the port axiom and the touching pair as hypotheses](Main.lean#L58)

### The Same Port Theorem

For Y at step one the alternatives at each of steps 2 through 17 are excluded, as are their reflections. Three more certified ratios are 3/2, 4/3 and 5/4. The integer cutoff is the tested range. No untested integer is inferred from the list. [Lean certificates](Same.lean)

Here is the sufficient test behind most of the certificates. For a proposed ratio d > 1 use two rational numbers t,s in (0,1) with 1−t² and 1−s² nonzero rational squares. If profiles agree, the target at 1 must answer yes at dt and the target at d must answer yes at s. Choose a positive rational u and look for a positive rational h with

    (dt)² − 1 − u⁴(d² − s²) = h².

The first forced answer gives a negative response at h. The second gives a positive response at h/u². Conjugate its witness twice by exchanges with radii 1 and u in the index calculation. The new witness responds at h with v = u⁴(d²−s²)/h, while the first responds with −(h+v). The gap excludes this. Every term is implemented by integer refinements, using [the signed responses and transfer](Link.lean) and [compare_pair](Same.lean#L9).

For d = 2 one certificate is t = 323/325, s = 13/85, u = 7/13, h = 116184/71825. The calculations use no closure of the entire port space under these step labels. The unweighted search in pairs.py compared marks at two distinct scales as if both were normalized at the same origin and unit. Its output is exploratory only. The weighted and mixed searches supplied the actual certificates. None of the Python calculations are premises of the Lean proofs.

### The Two Test Theorem

At every touching pair one can select two neighbors of the center such that the given Y answers 11 and three other touching vertices answer 00, 01 and 10. The indices of the tests are 3024 and 3402 with Y at 3510. The other vertices are the one at 3024, the conjugate of the one at 2800 by the first test and the one at 3150. F in the diagram denotes this conjugation. Edges show selected commutations. Crosses indicate the absence of any common neighbor. The layout is illustrative.

For identifying the two answers among these four possibilities, two Boolean observations are necessary and sufficient from a blank record. A count merges 01 with 10. Either named Boolean repairs it at cost one. Retaining the ordered answers costs zero more. [Lean panel and price](Probe.lean) · [Native and local checks](observation.log)

Every finite-valued record, including any fixed finite selection of answers, leaves an infinite class of touching vertices somewhere. The proof uses the infinitely many distinct exchanges on a progression through one fixed port and the infinite pigeonhole principle. [Finite record theorem](Probe.lean#L75) This says nothing about a fixed specified Y being isolable by finitely many answers.

## What the native checks establish

[force.py](force.py) checks the Boolean contradiction in the opposite-port proof. A,B denote the two exceptional equalities fp = gq. C,D are the rival's marks on the respective tests. Both exceptions cannot hold. Outside an exception, equality of profiles forces the mark and the gap forbids it.

    (¬A ∨ ¬B) ∧ (A ∨ C) ∧ (B ∨ D) ∧ (A ∨ ¬C) ∧ (B ∨ ¬D)

Both direct five-clause runs exceeded the deterministic work limit. The [graph log](oversized.log) and [fold log](oversized-fold.log) are preserved. The exact projection onto A,B is A ∧ B ∧ (¬A ∨ ¬B). The script checks this projection on all sixteen inputs and repeats it after deleting each of the five original clauses separately. Both native solvers force equality of the switch and false reference on the intact reduction. Each of the five controls admits a separating witness. The 18,432 completions are phase assignments in the intact switch graph. None separates the switch. A Boolean relaxation is not a port model.

The native calculations check finite consequences. Lean carries the universal port arguments. [Receipts](verified.log) cover eleven SHA-256 pinned reruns and the imports' required proof audits. Earlier [adversarial cases](replay.log) matched, including the old [unresolved search outcomes](local.log). [Canon queries](queries.log) are saved. All our Lean files were checked one at a time under Lean 4.36.0 with one worker and warnings as errors, using the shared cache. No Lake builds were run.

Run `sh verify.sh receipts` to audit logs and rerun pinned requests. Run `sh verify.sh` for the full sequential Lean check as well. The sibling graph studies and the read-only v7 cache are prerequisites. The local wrapper and the native kernel remain unchanged.

## Remaining question

A matching exchange might share the first port at an unexcluded scale, use a port outside the generated progression at either end, or be disjoint from X while avoiding all the excluded neighborhoods. No countermodel realizing any of these possibilities has been established. The second graph involution problem remains open.

The sharp next target is a direct port construction for two same-end candidates at arbitrary ports c,d. The comparison of their witnesses must force two outputs at one input related by the gap exchange. The proof for the doubled port shows exactly where normalization is needed. Transporting that calculation to an arbitrary d by assuming a scaling map would reintroduce the missing structure.
