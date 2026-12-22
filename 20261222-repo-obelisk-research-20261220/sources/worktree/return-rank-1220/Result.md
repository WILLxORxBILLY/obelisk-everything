# Which return forces the square?

[Interactive figures](index.html) · [Proof](Probe.lean) · [Lean output](lean.log) · [Native checks](kernel.log) · [Preceding construction](../axiom-return-1220/Result.md)

## 1. The four-letter result

Start with ordered words on two letters + and −. At this point those are names. Juxtaposition is concatenation. No commutation, cancellation or integer-valued charge is assumed. Give each word a nonnegative reading F. Silence reads zero, and each single letter reads one. The readings may be real. For the formal version they are integer counts.

**Record.** On each row, three switches i,j,k determine which of three arbitrary words A,B,C are present, in that order. The record consists of the three two-switch frequency tables across the rows. The target is the sum of the readings of the resulting words. The empty word reads zero.

**Operational requirement.** For all A,B,C the target must be determined by that record. Even a nonlinear decoder is allowed. This assumption can fail. It is the point at which the argument can be falsified.

**Single datum.** F(+-+-)=0.

**Conclusion.** For every ordered word w with p pluses and q minuses,

    F(w) = (p−q)².

The converse holds. The law works, and it satisfies the stated return. It is enough to require equality on the following two populations for all choices of A,B,C.

| Even switches | Result | Odd switches | Result |
|---|---|---|---|
| 000 | empty | 100 | A |
| 110 | AB | 010 | B |
| 101 | AC | 001 | C |
| 011 | BC | 111 | ABC |

Dropping any one bit gives each binary pair once on each side. Hence

    F(ABC) = F(AB)+F(AC)+F(BC)−F(A)−F(B)−F(C).                 (1)

Conversely, (1) expresses the readout of any switch configuration as a sum of single and pair contributions. The pair tables determine each sum. This is an exact equivalence. A cardinality limit of three Boolean switches is sufficient for the test. Four rows on each side are necessary for a nonidentical collision, by the parity kernel in §4.

The algebra of (1) has an important antecedent in [Sorkin's third-order interference sum rule](https://arxiv.org/pdf/gr-qc/9401003#page=4). Here the inputs are ordered words selected by switches, the observations are frequency tables and the target is a total. The sum rule alone does not identify a square, select amplitudes, or imply quantum physics. The following return and minimality argument uses the ordered-word domain.

### Proof, with order still available

Write D(A,B)=F(AB)−F(A)−F(B). Equation (1) is exactly additivity of D in each slot separately, with order retained. Split off one letter at a time. For a word w,

    F(w) = length(w) + Σ_{i<j} D(wᵢ,wⱼ).                       (2)

The ordered pair contributions were deduced. We did not ask the instrument to implement Cartesian self-comparison. The indices need not be adjacent.

Let α,β,γ,δ be D(++), D(−−), D(+−), D(−+) respectively, with the two letters taken as separate inputs. For fixed counts p,q the formula is

    p+q + α·choose(p,2) + β·choose(q,2) + γ·(pq−I) + δ·I,

where I counts minus-before-plus subsequences. For two of each letter the endpoints I=0 and 4 occur at ++−− and −−++. The word +−+− has I=1. A nonnegative affine function on those endpoints that is zero at an interior point is identically zero. Thus δ=γ. **Order has disappeared from the reading.**

Write H(k) for the common reading on k of each letter. Its degree is at most two, H(0)=H(2)=0 and H(1),H(3)≥0. Hence H vanishes identically. In particular γ=δ=−2 and α+β=4. Put α=2+d and β=2−d. Then

    F(w) = (p−q)² + d (p−q)(p+q−1)/2.

For counts (n+1,n) and (n,n+1) the outputs are 1+nd and 1−nd. Nonnegativity for arbitrarily long words forces d=0. This proves the claim for real readings. For integer readings n=2 suffices. The Lean proof uses this finite strengthening. The converse follows directly by expanding the square on three concatenated words.

### Exact classification of the single datum

Among tests requiring a single word to read zero, the sufficient tests are **exactly** balanced words containing both +− and −+ as ordered subsequences. Necessity of balance follows from the candidate square. For m copies of each sign the inversion count must lie strictly between 0 and m². The same affine proof gives γ=δ, then H(0)=H(m)=0, H(1),H(m+1)≥0 with m≥2. This again forces H≡0. At an endpoint add the number of absent opposite-order pairs to the square. The rival is nonnegative, still pairwise recoverable and still zero on that word.

More generally **no single prescribed square value on any word of length ≤3** determines the law. There are at most three pairs of positions and four ordered letter types. Add the number of occurrences of any missing type to the square. This changes some future answer while preserving the observed value, the units and (1). Four is sharp. The four shortest zero witnesses are +−+−, +−−+, −++− and −+−+. The single-return classification and the real-valued extension are written proofs. The canonical +−+− case for unbounded integer readings is [Lean-checked](Probe.lean#L279).

### Removing hypotheses

* Drop pair recovery. The fourth power and absolute count difference both meet the single return and the unit calibration.
* Drop nonnegativity. Add I−choose(p,2) to the square. The result vanishes at +−+− and gives −1 at ++−−.
* Drop equal unit readings. With s=p−q, the law 2s²+s has unequal positive singleton readings and remains nonnegative on integers.
* Retain only F(+−)=0. Adding choose(p,2) to the square preserves that test.
* Require (1) only on triples of individual letters. Change a value on a word of length five. The new rule passes those tests. Substitution of compound histories matters.

## 2. What must an instrument carry?

Two histories are equivalent when every common appended word has the same reading. The empty continuation gives s². A single + gives (s+1)². Subtraction recovers

    s = [F(w+)−F(w)−1]/2.

Thus equality under all future appends is exactly equality of s. Concatenation adds s. Every integer is attained. The quotient of ordered words by future equivalence is the additive group of integers. In particular inverse, cancellation and commutativity are conclusions for the observable quotient. They need not hold on raw histories. [Lean](Probe.lean#L245) verifies both directions.

For words of lengths 0 through L there are exactly L+1 present readings and 2L+1 distinct future profiles. At each nonzero square the missing information is one sign bit. Both signs occur and one sign is sufficient. Fixed-width storage of the entire future profile needs ceil(log₂(2L+1)) bits. The all-length quotient is infinite. [Native replay](words.log) verifies the present and future counts through L=7 (255 words), using the empty append and one extra + as the complete test. No claim that storing arbitrary syntax costs this little.

**Multiplication.** The polarization of the recovered reading is

    [F(uv)−F(u)−F(v)]/2 = s(u)s(v).

This also supplies a finite implementation when substitution is allowed. Replace + in u by v and − by v with every letter reversed in sign. The net of the substituted word is s(u)s(v). This works by counting, including zero. On the quotient these operations give ordinary integer addition and multiplication. The raw substitution and the ability to retain a continuation are model permissions.

## 3. Recovering the geometry without postulating a squared response

For a paired record with two ordered reply streams let the recovered charges be a,b. The readings of the two streams are a²,b². Reading their concatenation provides ab by polarization. A collection of such paired records with totals pooled across rows has the sufficient table

    A = Σa²,    B = Σab,    D = Σb².

The table determines the reading of every integral linear probe since it gives Au²+2Buv+Dv². The two coordinate probes and their sum recover every entry. Thus it is the coarsest sufficient partition for those targets. No continuity is required. Now

    (A+D)²−(2B)²−(A−D)² = 4(AD−B²)
                              = 4 Σ_{i<j}(aᵢbⱼ−aⱼbᵢ)².

Every rational positive semidefinite ray is attainable. For A>0 decompose into the two outer products in directions (1,B/A),(0,1) with weights A,D−B²/A. Clear denominators by common rescaling and integer repetitions. For A=0 the cross term vanishes. The real closed cone is the completion. The invariant subtraction producing the original height, the sign convention on the boundary and the exterior product reading remain as in the [prior derivation](../axiom-return-1220/Result.md). The advancement here is upstream. The squared reading and signed count used there have separate operational proofs now.

## 4. Exact cost of a failed implication

The [original v7 kernel](../../obelisk-v7/core/ObeliskV6/Cocycles/OrderThree.lean#L38) proves that the difference of any two three-bit tables with equal pair margins is k times the parity vector, where k is the difference at 000. For a general table of readings g the exact output difference is

    k · [g000 + g110 + g101 + g011 − g100 − g010 − g001 − g111].

[exactGap and criterion](Probe.lean#L23) join this kernel to [Obelisk recovery](../../obelisk-v7/core/Obelisk/Recovery.lean). The signed integer proof includes ordinary populations. Conversely every nonzero gap already has the nonnegative four-row witness in §1. Each nontrivial difference has at least four positive and four negative unit entries counting multiplicity. The native case construction independently enumerates sizes one through four.

If every cell of every pair marginal equals N, the fibre consists of exactly N+1 populations. Put j in each even cell and N−j in each odd cell, with 0≤j≤N. A nonzero bracket above distinguishes all N+1. Every adequate repair needs at least that many labels. The binary digits of j attain the lower bound of ceil(log₂(N+1)) bits. If the bracket vanishes, no supplement is needed for that reading. This uses unrestricted finite encodings, not an assertion that physical probing is free.

The figure uses g(i,j,k)=f(ni+j−k), for an even f with f(0)=0. Its even-minus-odd gap is

    f(n+1)+f(n−1)−2f(n)−2f(1).

The family is a complete test over all integer n. Zero gap implies f(n)=f(1)n² by induction from 0 and 1, then evenness. Conversely every such square works for every triple of integer coefficients. This route assumes the integer inputs. Section 1 removes that assumption. In the separate all-positive native example s=i+j+k, the raw totals are 12 versus 12 for square, 0 versus 4 for parity, and 48 versus 84 for fourth power. The app uses a different sign and lets n vary.

## 5. Why two inputs can mislead

Here is a second classification using a different record. Let f be an even nonnegative rational-valued function on the integers with f(0)=0 and f(1)=1. For arbitrary finite lists of integer pairs (x,y), retain only

    Σ f(x),    Σ f(y),    Σ f(x+y).

Demand recovery of Σ f(ux+vy) for all integer u,v. The only possibilities are **square and parity**. This result assumes the integral probe menu, not projective equivalence of amplitudes with different sizes.

For every integer n compare the following two lists:

    (n,0)     (n+2,−1)    (n+1,−2)
    (n+1,0)   (n,−1)      (n+2,−2).

The histograms of x, y and x+y agree up to signs. In fact x+y agrees with signs as well. The probe x−y therefore requires

    f(n)+2f(n+3) = 2f(n+1)+f(n+4).

Write t=f(2). The cases n=−1,0 give f(3)=1+2t and f(4)=4t. Write t=p/q with p nonnegative and q positive integers. Compare p copies of (1,0) to q copies of (2,0), padding with zeros if needed. The retained triples agree. Reading twice the first coordinate gives pt=qf(4), hence t²=4t. Evenness and the recurrence propagate the initial values uniquely. For t=0 this gives parity, for t=4 the square. Both satisfy the recurrence. Square sufficiency follows by expanding the quadratic. For parity reduce u,v mod 2. The target is one of zero or the three retained values.

[planarFork](Probe.lean#L105) checks the algebraic fork. The construction of the populations, propagation, sufficiency and classification are written deductions. [Native controls](plane.log) include the hybrid (n²+parity(n))/2. It passes the trade but fails the doubling probe. Rationality matters. With real outputs one can encode two statistics by an irrational mixture, for instance (n²+√2 parity(n))/(1+√2). Each pooled number determines its two integer coefficients uniquely. That law passes every planar probe. The three-switch proof requires no rationality.

For either pure law the three probes are necessary in this menu. Even among four-row populations on the four binary pairs, the counts of 10,01,11 have independent effects. For square the rows (1,0,1),(0,1,1),(1,1,4) have rank three. For parity the last row is (1,1,0), also rank three. Direct enumeration gives an attaining three-probe repair and excludes any two from this menu. Injective arbitrary recodings of multiple numbers as one are outside that lower bound.

## 6. General charges and the obstruction to XOR accumulation

For an abelian group of charges with even reading f vanishing at zero, define

    B(a,b)=[f(a+b)−f(a)−f(b)]/2.

The even-minus-odd gap equals 2[B(a,c)+B(b,c)−B(a+b,c)]. Thus the gap vanishes for all triples exactly when B is biadditive, since it is symmetric. Taking opposite arguments gives B(a,a)=f(a). Every finite-order element has zero reading over the rationals or reals, since m B(a,a)=B(ma,a)=0. In particular a pure XOR accumulator cannot support a nonzero such reading. [General Lean checks](Probe.lean#L129) include the exact gap and the order-two obstruction.

The bit can still determine which operation to perform. The multiplicity of that operation must survive somewhere if the nonzero square is to be recovered for arbitrary returns. In the two-letter theorem the smallest such history quotient is infinite. This separates operational sign from accumulated charge.

## 7. Scope, validation and files

The comparison of three bit switches and the no-third-order identity have prior mathematical antecedents. I claim a derivation in this model, not literature priority. The starting question from the sessions was what permits the comparison geometry to recur. The present result replaces a particular all-pairs counting mechanism with a checkable sufficiency requirement and a single return value. The requirement itself is additional to existence. A system allowed to retain a genuine third-order effect need not obey it. A finite implementation can only cover a bounded range of the exact unbounded quotient.

* [Lean checks](lean.log) cover 24 local theorems plus the imported recovery theorem, using [check.sh](check.sh), no builds. The integer-word result uses inequalities on words of at most five letters to determine the local coefficients and structural induction for the rest. The real extension and the general sharp classification are written proofs.
* [kernel.py](kernel.py) checks population collisions and constructs native requests 0–60 in batches of twelve. [Labels](native-labels.json) match flattened step order. The Python code computes the records and target columns. The pinned native Core verifies finite factorization, collisions and minimum additional probe counts on those columns, with expected digests replayed. [plane.py](plane.py) generates batches 100 and 110. [words.py](words.py) generates batch 200. [Example input](native-input200.json) and [output](native-output200.json). No numerical search establishes the unbounded statements.
* [Frozen emergence replay](emergence.log) includes the nonround join of locally round contexts. [Detailed balance](rival.log) is a separate control. Pair marginals here come from actual populations. The argument does not assume arbitrary locally compatible tables glue to a joint law.
* [Visualization](index.html), [rendered snapshot](full.png), [control tests](test.cjs) and [test log](controls.log). Orthographic projection of the Boolean cube has no mathematical role. The charts plot signed gaps and attainable totals without interpolating between integer samples.
