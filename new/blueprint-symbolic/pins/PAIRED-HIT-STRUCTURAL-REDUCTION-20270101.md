# All-size admission and signed counting from the paired-hit rules — Jan 1, 2027

Companion to [generated controller](ALGORITHM-DERIVED-CONTROLLER-20270101.md), from the same [Blueprint 24 §2–3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1f933a5861ad81c6aa9864153a18506f087e9bc/new/blueprint-transfer/REPORT-24.md). This deletes the suffix-search recursion and compresses the signed prefix-count recursion. It does not remove the grammar, installation, or committed issuance premises. It is an exact arithmetic proof and finite replay, not a new native interpreter or Lean run.

## 1. Guard and the exact trap

Take n labeled active actors, each used exactly twice; let P be those initially comparing positively and N the rest. Every distinct pair compares positively, self-pairing vanishes. Let c_j ∈ {0,1,2} be its hit count, k = sum c_j. Comparison is 1_P(j) XOR (k mod 2) XOR (c_j mod 2). At an even zero-based paid position, one may open unused P or close open N; at an odd paid position one may open N or close P. Thus open(P) − open(N) = k mod 2. In this statement opening/closing means first/second hit only.

**Theorem.** On any count profile satisfying that balance, the remainder can complete exactly unless (i) every P is already closed, (ii) no N is open and (iii) some N is unused.

Necessity: in the exceptional case k is even; neither opening P nor closing N is legal, yet not all actors are closed.

Sufficiency: if k is odd, an open P exists. Retain one while processing every unused N by its consecutive odd/even open/close pair. Then close a P. At an even slot, if an N is open, close it to reach the odd case. Otherwise, if there is an unused N, the nonexceptional hypothesis provides an unused P; open it to reach the odd case. When no unused N remains, alternate closing an N and closing a P until all open actors are closed, using an initial P close if k is odd; process remaining unused P in consecutive even/odd pairs. Each step is allowed, terminates and honors quotas. A prescribed stationary E at an even paid cut can be inserted without changing counts or comparisons, provided its guard is identically zero at that cut and the required issue is allowed. The fixture's E initially compares zero and pairs 1 with each active actor, so its guard is k mod 2. The statement is only about existence of a finish, not causing the E encounter.

The unsigned reverse reachability test follows by reversing the word (length 2n even) and replacing c by 2−c, with the same initial types. With signed requests, reachability still requires a nonzero signed prefix count, as below.

For A,C initially positive, B,D negative, the dead-end predicate is:
```
A₂ AND C₂ AND NOT odd(B) AND NOT odd(D) AND NOT(B₂ AND D₂).
```

## 2. Admission must precede projection

The Gram fixture gives 251 locally legal prefixes, 231 extendable prefixes, 44 completed words. Exactly 18 locally legal offers from extendable prefixes lead to dead states. Here is a collision in the proposed 4-bit forward record y, despite all local comparison and quota requirements passing:

| Prefix | counts A,B,C,D | e,p | grade | y | Completion |
|---|---|---|---:|---|---|
| AACBEBC | 2,2,2,0 | 1,0 | 128 | 1111 | Impossible |
| CDDCE | 0,0,2,2 | 1,0 | 128 | 1111 | Possible |

The first is obtained by attempting C after AACBEB; the second is a genuine live prefix. Membership of a destination grade and compressed code among attained records **cannot** replace checking the source and proposed letter. Evaluate the exact trap before projecting. Likewise evaluating only local hit/quota accepts dead AACC after AAC. The first theorem replaces L in the prior controller; its N recurrence is needed for signed reachability and exact unlabelled history.

## 3. Signed prefix counts use polynomially many aggregate cases

Let C(c,e) = (number of even, number of odd inversion-parity prefixes to c,e), where inversion parity counts paid-letter inversions in the fixed original label order. E is excluded from that parity. Quota, guard and prescribed even E cut depend only on actor type and count; no supplied weights/probabilities.

**Renaming lemma.** For any permutation of labels, the parity change on every word having multiplicities c is the mod-two sum of c_i c_j over pairs whose relative label order is inverted. Indeed for every such pair each of the c_i c_j occurrence pairs switches its inversion indicator; all other pairs are unchanged. Thus only the order of odd-count labels matters.

Let z=(u_P,o_P,u_N,o_N), unused and open counts in both classes; closed counts follow by subtraction from each class size. Canonicalize to all P before N, then within each class order labels by counts 0,1,2. Preserve the order among open labels within each class. Renaming is a bijection of legal prefixes, including prescribed E issue. By the lemma, exchanging the original c for canonical profile changes parity by precisely b(c) = number modulo 2 of original open N labels preceding original open P labels. Therefore C(c,e)=swap^{b(c)} F(z,e), with F the even/odd pair for the canonical count profile.

Compute F from canonical c of z (in the canonical P-before-N labeling) in increasing k+e. Root has (1,0). For each actor j with c_j>0, put d=c−1_j. If the predecessor is in phase and the guard there is positive, add C(d,e) with parity toggled by sum_{i>j} d_i mod 2. At the required E cut, include the identical count predecessor with e=0 when e=1, and forbid active predecessors crossing the cut before E. Replace every C(d,e) by swap^{b(d)} F(z(d),e); b(d)=0 in this canonical labeling. This is an acyclic dynamic program. Invalid phases contribute (0,0). It counts *labeled* prefixes, not orbits; every distinct candidate last actor supplies its summand. This is the exact signed N from the previous proof.

An immediate check: if two or more open actors are of the same initial type, their transposition preserves the profile and changes inversion parity, so C_even=C_odd. This balance is combinatorial and does not assume a probability prior or a balanced measurement.

For p=|P|, q=|N| the number of aggregate profiles is at most binom(p+2,2)·binom(q+2,2) times two E flags. Each has at most n+1 incoming terms; O(n^5) arithmetic terms and O(n^4) stored integer pairs, versus a generic labeled 3^n grid. Counts can have O(n log n) bits because prefixes are words of length at most 2n+1 over n+1 symbols. This is a bound for the **count recurrence**, not a claim that all grade-local profile enumeration, minimal repair selection, or optimal native code allocation at arbitrary n is polynomial. The original finite grade-index construction can use these counts without relying on its installed table; price the transient arithmetic/storage and actual read access. No assumption of free inverse, physical occurrence or issuance.

## 4. Exact controls

The [admission replay](paired-hit-admission.cjs) independently evaluates the Gram guard, enumerates the 251 prefixes, and checks all 1,155 admitted-prefix/letter cases. It tests the trap against explicit recursion on 86,526 balanced profiles with up to 9 actors (all class sizes). Independently, [signed count replay](paired-hit-signed-count.cjs) compares the aggregate algorithm to the labeled signed recursion for 250,956 profile/phase cases through 8 actors; both no-E and even-cut versions, including interleaved original labels. The fixture gives 28 positive/16 negative completions, 85 live signed profiles, 231 prefixes, maximum grade fibre 59. Aggregate memo is 68 pairs for that fixture and the tested query scope. Counts and full control details in [replay output](paired-hit-replay.json).

All finite arithmetic replays executed directly in V8 with equivalent strict assertion functions; supplied Node scripts are self-contained. No fresh native .obl execution. Background research supplied the exact unsigned trap and destination collision; the signed parity aggregation, all-size bound and independent tests were derived additionally here.

## 5. Existing Blueprint assignment, no extra user paste

Make the two collided destinations the first acceptance/denial control in the existing [algorithm-first wave](ALGORITHM-FIRST-NEXT-WAVE-20270101.md). In the unchanged native language calculate source/letter admission using the count guard plus the trap **before** applying y. Use aggregate signed prefix counts in the interval rank/pop construction, compare all paid and stationary edges, and price the live reads, integer arithmetic and temporary memory separately. Reproduce the old 85/231/59 and then fault-protected 103 with the original assumptions; the latter is not re-proved here. Do not pass a precomputed table back under a new name, or confuse exact semantic admission with actual event issuance.
