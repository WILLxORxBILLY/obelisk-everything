# Ordinary means as a record of a length alternative

[Original checks](Prime.py) · [New decoder](Decoder.py) · [Lean](Moments.lean) · [Output](replay.log)

**New here.** A decoder from the moments alone reaches the full parity obstruction, even against an even length. The later pickup had used additional observations to recover the scale and take a square root. Centering on the observed mean lets us read an ordinary count directly. This answers question 3 of §6 of the [December 23 pickup](../../../../beal-pickup-20261223/NEW-RESULTS.md). It does not settle all lengths outside the parity test.

## Sources and separation of tasks

Read [the synthesis, §§4–5](../../../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) with T03 in [the split OCR](../../../../recovery-20261228/reports/RECOVERED-THREADS.md.parts). T03-B0033 through B0019 cover 10:17–10:30, B0018 through B0014 the unequal lengths, and B0013 through B0001 the prime argument and status changes. The recorded 10:41 status of the quadratic range was written, then reported Lean-checked by 10:47. B0004 starts an algorithm, with no completed answer visible. The [later pickup](../../../../beal-pickup-20261223/NEW-RESULTS.md) §1 gives the prime decoder. Sections 2a and 2d give the parity theorem and a costlier decoder. The [witness source](../../../../beal-pickup-20261223/b16_decoder.py) supplies exact entries missing from the screen excerpts. No lost Lean development is assumed available.

For a nonempty list write Mⱼ for the average of its jth powers. These are **ordinary power means** in the thread's terminology, without a jth root. Repetitions count. There are two different questions.

* For the entropy comparison take positive lists, require the means of their logarithms to agree, and ask about the first differing Mₖ. Geometric means agree exactly when product(A)^m = product(B)^n for lengths n,m.
* For the late decoder use ordinary M₁ through Mⱼ alone on rational entries. The length alternative of interest has to be nonconstant. No positivity or logarithmic tie is needed. The sharp witnesses here do **not** establish sharpness for entropy comparisons.

## The December 21 prime restriction and a reconstruction

**Theorem.** Let p be prime, p ≥ 5. For rational lists of lengths p and m with

    0 < m < p(p−1)/2,     p ∤ m,

equality of M₁ through Mₚ₋₁ implies that every entry of both lists equals a common value. Thus the record decides the query “nonconstant length p” on the stated alternatives. If constant lists of both lengths are to be identified by length, they can coincide. If m is a multiple of p, repeating any p-list suffices to defeat the query. The range is sufficient. It is not an exact classification of the possible lengths.

Here is a direct proof. Clear denominators and assume a nonconstant collision. Denote the p-list by A and the other by B. Since m is invertible modulo p, all sums of powers of A through p−1 vanish modulo p, including the sum of its zeroth powers. Interpolation at the p residues shows that every occupancy is divisible by p. Hence A lies in one residue class. Translate both lists to put that class at 0. The binomial theorem preserves all equalities. It follows that

    p^(j−1) divides the sum of jth powers of B,    1 ≤ j ≤ p−1.

Write cᵣ for the counts of B at nonzero residues. The vector r cᵣ annihilates powers 1 through p−2 modulo p. These rows have rank p−2 on the nonzero residues by polynomial interpolation, and the constant vector annihilates them. Hence

    r cᵣ ≡ −sum(B) mod p.

A nonzero constant forces the least nonnegative remainders of the counts to permute 1 through p−1. Their sum alone is p(p−1)/2. So all cᵣ are divisible by p.

At most (p−3)/2 nonzero classes occur. If r is one, let S be the occupied nonzero classes and put

    g(X) = X³ ∏_{t∈S, t≠r} (X−t)²,
    f(X) = g(X) (1−a(X−r)),     a ≡ g′(r)/g(r) mod p.

Lift a to an integer. This polynomial has terms of degrees 3 through at most p−1. Its sum over B vanishes modulo p². Outside class r both value and first derivative vanish modulo p. At r the derivative vanishes but f(r) is a unit. Expansion modulo p² gives p² dividing cᵣ, impossible. Thus both lists lie in the same class. Divide by p and repeat. Nonzero integer differences cannot be divisible by every power of p.

**Earlier odd-prime range.** The descent also recovers a version including p=3. For an odd prime, 0<m<2p and p ∤ m, use ordinary means through degree p. After the same translation, powers 2 through p of B vanish modulo p. On nonzero residues these p−1 powers form an invertible matrix. Every nonzero count is a multiple of p. There could only be one occupied nonzero residue r and it would have count p. But then the sum of pth powers is p r^p modulo p², since lifting a representative leaves its pth power unchanged modulo p². This contradicts divisibility by p^(p−1). Descent finishes as before. This is the additional power used by the earlier argument (T03-B0017).

**Sharp consecutive records.** T03-B0003 contains damaged OCR. Use the corrected seven-list data in the synthesis and the later exact lists.

| Lists | Common means | First disagreement | Absolute gap |
|---|---|---|---|
| 0 1 2 3 4 versus 0 2 2 4 | 2, 6, 20 | 354/5 versus 72 | 6/5 |
| 1 through 7 versus 1² 2³ 4⁵ 6³ 7², superscripts indicating multiplicity | 4, 20, 112, 668, 4144 | 184820/7 versus 26396 | 48/7 |

On a grid of denominator D the first difference at j is at least j!/(pmDʲ). After scaling, replace powers by falling factorials. Lower terms cancel and integer falling factorials are multiples of j!. Both rows attain the bound at D=1. A uniform error strictly below half the bound on each mean separates that coordinate when the lower true means agree. Without scale control, multiplying both lists by a small positive rational shrinks every gap. For general lengths n,m, the same argument inserts gcd(n,m) in the numerator.

**Algorithm of the later pickup, independently implemented in [Prime.py](Prime.py).** Compute centered moments Cⱼ. Return false if C₂=0. Write v for the p-adic valuation, v(0)=∞, and let e be the minimum of floor(v(Cⱼ)/j) over 2 ≤ j ≤ p−1. Accept in either case

1. v(Cⱼ) ≥ (e+1)j−1 throughout.
2. Every Cⱼ/p^(ej) has residue (1−j)σʲ for a single nonzero σ. Divide the third normalized moment by twice the second to recover σ.

To verify, shift and scale the underlying list as xᵢ = c+pᵏuᵢ with uᵢ p-integral and not all congruent modulo p. For length p write s = sum(uᵢ). If s is a unit, expanding the centered powers of puᵢ−s and averaging gives residues (1−j)(−s)ʲ. Thus e=k−1 and test 2 holds. Otherwise the centered uᵢ are integral at p. At least one centered power sum is a unit by the interpolation argument above, giving e=k−1 and test 1.

For length m, center uᵢ to get zᵢ, integral at p. Here e ≥ k. Test 1 would force the sums of zᵢʲ to be divisible by p^(j−1), and e>k would do so as well. The isolation proof above rules this out since the zᵢ are not all congruent. At e=k, test 2 implies that zᵢ−σ have first mean −σ and higher means zero modulo p by the binomial theorem. The reciprocal occupancy contradiction applies. All modular arguments allow denominators prime to p.

## New result — the parity decoder needs no additional mean

Given exact M₁,…,Mⱼ for J ≥ 2, put H=2ᴶ. Fix an odd length n<H and any number of alternative positive lengths m<H. Require for each m

    no even a with 0<a<n and b with 0≤b≤m satisfy ma ≡ nb mod H.   (∗)

This is precisely the elementary parity exclusion. An odd a in a mixed count congruence can be complemented along with b, making a even. The endpoints a=0 or a=n force b=0 or b=m by invertibility of n. In particular (∗) holds for coprime n,m with nm<H. The congruence would be an equality and force n to divide a.

**Theorem.** One decoder, taking only n and the J ordinary means, decides whether the rational list has length n and is nonconstant under these promises. In particular it covers the entire parity range of the pickup and its finer count test, including (n,m,J)=(11,56,10) and (7,57,6). No distribution on inputs or postulated observation of the actual list is required.

**Procedure.** Reject if the centered second moment vanishes. Compute centered moments about the observed mean μ. For an integer scale s form

    Bⱼ(s) = average binomial((xᵢ−μ)/2ˢ,j),    1 ≤ j ≤ J.

This is a fixed linear combination of the centered moments at that scale. Take s maximal such that all Bⱼ have odd denominators. Compute

    z ≡ ∑_{j=1}^J (−2)^(j−1) Bⱼ(s) mod H.

Accept iff the least residue of nz is even, positive and strictly below n.

**Finding s.** For the generating series Fₛ(t) with coefficients Bⱼ(s) and constant 1, replacing t by 2t+t² gives Fₛ₋₁(t) through order J. So the passing scales are downward closed. Small enough s passes by clearing powers of two from the moments and allowing J extra factors of two for all j! denominators. Large s fails because B₂(s)=C₂/2^(2s+1) is nonzero. [Decoder.py](Decoder.py) uses these explicit bounds and binary search.

**Proof.** Let L be the true length, and k the least 2-adic valuation of any nonzero xᵢ−μ. At any scale s≤k the normalized entries have odd denominators. For such y the binomial coefficients are 2-integral. Moreover

    ∑_{j=1}^J (−2)^(j−1) binomial(y,j) ≡ [y odd] mod H.

For nonnegative integers this follows by expanding (1−2)ʸ. For rationals with odd denominator take a nonnegative integer representative modulo 2^(J+v₂(J!)), enough to divide through every j! and retain J bits.

If scale k+1 passed, substitute t=−2 into the series identity from k+1 to k. All discarded terms from the substitution have degree >J and integral coefficients at 2. The degree-J truncation at k must therefore have value 1 modulo 2^(J+1), because 2t+t² vanishes. Multiplying by L and applying the displayed identity forces the number of odd normalized entries at k to vanish modulo H. That count lies in [1,L] with L<H, impossible. Therefore s≤k even for an even true length.

At the selected scale Lz is congruent to the number b of odd entries. For odd L=n, scale k itself passes by averaging, so s=k. The count is nonzero and even since centered entries sum to zero. Hence the candidate is accepted. For L=m, acceptance would give a=nz mod H and ma ≡ nb mod H, contradicting (∗). This proves the claim. It is a promise decoder. For example the list of six zeros and a one can fool this parity implementation at n=5,J=4. The prime theorem handles that case.

## Reconstructing the logarithmic problem

For positive lists with equal log averages and ordinary means agreeing through k−1, let M(k) be the smallest *combined* length with Mₖ different. Use k≥1.

**Equal lengths.** Each list needs at least k+1 entries by Newton's identities and the product. Over the reals take any monic polynomial with k+1 distinct positive roots and add a sufficiently small nonzero multiple of X. The roots stay positive and real, and precisely the coefficient controlling the kth power sum changes. For rational lists the construction U=A∪qB and W=B∪qA, q positive rational other than one, transforms any equal-size integer example with matching lower powers into an equal-product one. Its power-sum differences are multiplied by 1−qʲ. [Prime.py](Prime.py) verifies the recovered depth 2, 7 and 8 examples. The degree-eight bounds from these arguments are 9 through 12 per side. No exact minimum there is asserted.

**Unequal lengths, independent proof of the sharp real minimum** Mℝ(k)=2 floor(k/2)+3. Write n≤m. If the lists have different empirical laws, their cumulative distribution difference F is nonzero on some intervals. Integration by parts makes F orthogonal to 1/x and powers 0 through k−2 on the positive support interval. Hence F must change sign at least k times, ignoring zeros. Otherwise a polynomial with one root at each sign transition divided by x would match its signs. On the other hand there are at most 2n−1 changes. Every positive run starts at a positive jump and every negative run ends at one. More precisely, if F starts negative and ends positive, each upward crossing can pay for two runs, giving at most 2n runs total. Starting positive or ending negative also consumes a positive jump for the corresponding outer run. Thus n≥floor(k/2)+1. Unequal lengths give the bound and equal lengths already require 2k+2.

For attainment take k=2n−1 first. Use the nodes cos((2i−1)π/(2r)), i=1,…,r, for r=n,n+1. Their averages of cos(jθ) vanish for 1≤j<2r by the geometric sum, and equal −1 at j=2r. Consequently the ordinary means of these two sets agree through k and differ at k+1. The nodes of the two sets are disjoint by parity after cross multiplication of angles.

Write Dⱼ for their mean differences allowing the nodes to vary. Replace each node x by 1+t x. Impose D₁ through Dₖ₋₁ equal to zero, and impose

    ∑_{j≥k} (−1)^(j+1) t^(j−k) Dⱼ/j = 0.

At t=0 these k equations hold. Their derivatives in any k distinct nodes form a Vandermonde matrix up to nonzero factors. The implicit function theorem gives solutions for small t>0. The last equation now enforces equal log averages, and Dₖ has nonzero linear term because Dₖ₊₁ was nonzero. The positive transformed lists therefore differ first at k. For even k start from the construction for k+1, with the same lengths. Perturb to keep the log and lower means equal while varying the kth difference. The gradients with entries proportional to 1/x,1,…,x^(k−1) are independent on k+1 distinct positive nodes, so the same theorem applies.

**Rational separation.** At k=3 the pair [45,28] and [49,36,36,25] attains total six. A total of five would require lengths 2 and 3. Centering and clearing denominators forces 3a²=2(x²+xy+y²). Then a is even and reduction modulo 2 after division by 2 forces x,y even. Descent leaves only constant lists. For k=2p−2 or 2p−1, p odd prime, a total below 2p+3 would require p against p+1 or p+2, since equal lengths fail the Newton bound. The prime theorem excludes these for p≥5. At p=3 the earlier odd-prime descent through degree three excludes both 4 and 5. The parity test (∗) alone does not exclude 4 here. The real minimum in this family is 2p+1.

These statements restrict the arithmetic records that can tie in the small-storage comparison. They do not turn the moment index into an execution cost. A successful length decoder means the query is constant on every attained record fibre. With the sharp pair and one fewer mean the binary query is ambiguous and one extra truthful bit suffices. A numerical entropy for that ambiguity still needs a law.

## Replay and scope

Run `sh replay.sh` with Lean 4.36.0 and Python 3.12. [Moments.lean](Moments.lean) verifies the arithmetic implication from (∗), the sufficient product bound, the case (7,57,6) and exact small witnesses. The scale lemma, general prime theorem and real attainment are written proofs. [Prime.py](Prime.py) and [Decoder.py](Decoder.py) supply exact independent tests, including all 2,547 count comparisons for the tested ranges and 7,705 small-list checks of the parity procedure. See [the log](replay.log) for the tested bounds and axiom reports.

The [periodic embedding](../predictive/Cycles.md) explains when the arithmetic obstruction controls a storage comparison. For two cycles with vertices and transitions weighted rationally, a tie in the paired coefficients through p−1 gives equality of both sets of ordinary moments separately. In the triangular range both X and Y lists must then be constant with their respective common values. The two loss curves agree identically near zero. Thus, when these two cycles of lengths p and m have distinct curves, the comparison terminates by p−1 at latest under those promises. An even earlier exit holds under the parity criterion. One needs the surprise and occupancy tests as well to follow the order of the expansion. This is a bound on how deep a real comparison must go given **rational** observations.
