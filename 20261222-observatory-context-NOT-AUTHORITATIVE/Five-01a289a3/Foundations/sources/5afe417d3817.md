# Finite predictive dimension selects the fair return law

**Theorem.** Let F be a normalized, splitting, strictly positive real weight on binary return words. Form disjoint pairs from the stated origin, delete AA and BB, and send AB to A and BA to B. In each window of n pairs, condition only on the number k of emitted letters. Suppose the distribution of the emitted word is F on length k for every n and every 0 ≤ k ≤ n. If the family of conditional continuation laws has finite linear span over the reals, then

    F(w) = 2^(−|w|)   for every finite word w.

The converse holds. In fact, the same conclusion follows using just the no-tie windows and the distribution of the first k outputs conditional on the pair where output k arrives, for every k and every arrival position. These arrival conditions follow from the original window hypothesis. No stationary start, irreducibility, bounded likelihood ratios, independent trials, initial equality of AB and BA or assumed order forgetting enter the proof.

This is a finite-rank statement. A finite hidden-state system with fixed continuation laws at its states meets the rank hypothesis by taking posteriors over the states. The coefficients in a finite linear representation can even be signed. A finite number of continuously varying nonlinear parameters need not imply finite rank.

## Records and operators

Write ε for the empty word and juxtaposition for concatenation. The source is the [previous return experiment](../order-memory/README.md). Its output is counted only at whole-pair boundaries. A return A spells raw 0 and a return B spells raw 11. In the earlier formalism F = U u for the raw prefix law u. Full support gives positive weight to every finite return word.

Define Q_h(y) = F(hy)/F(h). The history record permits all finite suffix questions y. Finite dimension means these functions Q_h lie in one finite-dimensional vector space. Equivalently the matrix with entries F(hy) has finite rank. Multiplying rows by positive numbers preserves rank. If Q_h(y) = Σ_i a_i(h)b_i(y), each column h ↦ F(hy) belongs to the span of h ↦ F(h)a_i(h).

Use **nonempty** histories henceforth so the initial law is free to differ from every later state. Write

    v_y(h) = F(hy),     β = v_ε,     V = span{v_y | y finite},     d = dim V.

On V define Xv(h) = v(hA), Yv(h) = v(hB). These are endomorphisms since Xv_y = v_Ay and Yv_y = v_By. They preserve the pointwise order. Set

    T = X² + Y²,    M_A = XY,    M_B = YX,    Q = M_A + M_B.

Thus T sums the two ties. Q sums the mixed pairs. Splitting implies (X+Y)β = β and (T+Q)β = β. Every column satisfies 0 ≤ v_y ≤ β. Every v in V is therefore bounded in absolute value by a finite multiple of β. We use the norm sup_h |v(h)|/β(h) on V. It is a true norm even though h runs over an infinite set.

## 1. A common suffix length and the shortest encoding

The span of columns of exact length k increases with k because v_y = v_yA + v_yB. Its union spans V. Hence for some K ≥ 1 every exact length k ≥ K spans V. This uses no assumption about the span of histories at any one length.

Let E replace A by AB and B by BA. In the shortest possible window for output w there is exactly one contributing input E(w). Reproduction supplies numbers c_n > 0 such that

    F(E(w)) = c_|w| F(w).

For k ≥ K form the linear map from V into functions on nonempty histories

    (D_k v)(h) = v(E(h)) / c_(|h|+k).

For |y| = k, D_k(v_{E(y)}) = v_y. The range contains V and the domain has dimension d. Thus the range equals V and D_k is invertible on V.

One immediate consequence is important. If v in V vanishes at all sufficiently long histories, then D_K applied enough times vanishes everywhere because E doubles every positive length. Injectivity gives v = 0. This is why a finite initial transient cannot be silently treated as a stationary phase. The empty history remains outside V.

## 2. Why arbitrarily long waits have a common exponential scale

This step handles periodicity. Put q_n = c_(n+1)/c_n. For n ≥ 1 this is the probability of another mixed pair after E(h) for any h of length n, by summing the two coded extensions. Thus 0 < q_n < 1.

For every k ≥ K the map D_k D_(k+1)⁻¹ acts on V by multiplying the value at each h by q_(|h|+k). Call such a function a multiplier. Sums, products, differences and constants are multipliers.

Choose d histories h_i whose evaluations determine every vector in V. They exist since evaluations separate V, so they span its dual. For each h there is some h_i for which

    q_(|h|+k) = q_(|h_i|+k)   simultaneously for all k ≥ K.

Otherwise, for every i choose a k_i witnessing a difference. Multiply β by the product over i of the multipliers q_(|·|+k_i) − q_(|h_i|+k_i). The result belongs to V, vanishes at every h_i, and is nonzero at h. This contradicts separation. Therefore the sequence q has only finitely many distinct tails starting beyond K, so two tails coincide. It is eventually periodic.

Let m ≥ 1 be the least period on that eventual cycle. The shifted multiplier sequences themselves are periodic from their first positive index. Indeed their difference from their translate by m, multiplied by β, is a vector of V vanishing eventually, so it vanishes everywhere. On positive lengths the shifted sequences separate the residue classes modulo m. Otherwise two different cyclic translates agree on every subsequent term, contradicting minimality of m. The indicator of each residue class is a multiplier. For a chosen class and each other class, take a shifted sequence separating them, subtract its value at the other class and divide by the nonzero difference. The product is the desired indicator.

The period m must be odd. For even m the indicator of odd length times β would be nonzero in V and killed by D_K. Hence doubling permutes the residues. This excludes an invisible two-phase clock without postulating phase invariance.

There is a periodic function b on positive lengths with b(2n) = q_n for all sufficiently large n, obtained by pulling the eventual cycle back along doubling modulo m. Its values lie in (0,1). It is a multiplier by the preceding indicator construction. Now

    (Qβ)(E(h)) = c_(n+1) F(h) = q_n β(E(h)),   n = |h|.

Consequently D_K(Qβ − bβ) vanishes eventually, hence everywhere, and Qβ = bβ by injectivity. This also extends the periodic formula to the initially omitted positive lengths.

Write t_j = 1 − b(j). We have (Tβ)(h) = t_|h| β(h). Each application of T advances the physical length by two. Since m is odd, each orbit visits every residue once per period. Thus, with ρ = (∏_j t_j)^(1/m) in (0,1),

    T^m β = ρ^m β.

In particular T/ρ is power bounded in the stated norm. Its m-th power is positive and fixes β, so that power has norm at most one. All remaining powers are bounded using the finitely many remainders modulo m.

## 3. Pooling over all windows preserves the full rank even in the long-wait limit

For 0 < s < 1 define the positive maps

    L_s = (1−s) Σ_{j≥0} s^j (T/ρ)^j = (1−s)(I−sT/ρ)⁻¹,
    B_a(s) = L_s M_a,       H_s = B_A(s) + B_B(s).

The power bound proves norm convergence. These maps weight a gap of j discarded pairs before each emission by (1−s)(s/ρ)^j. The parameter s is an algebraic device in the proof. It does not change the assumed law or impose a waiting-time distribution.

Every matrix entry of L_s in a fixed basis is rational in s by the inverse formula, and all entries stay bounded by the power bound. Each therefore has a finite limit as s increases to one, by canceling any removable polynomial zero. Denote the limit L. The resolvent identity gives

    (I−T/ρ)L = 0.

Also Lβ is strictly positive, uniformly relative to β. Indeed the subsequence of gap lengths divisible by m contributes (1−s)/(1−s^m) times β, which tends to β/m. Since Qβ ≥ δβ for δ = min_j b(j) > 0, one has H_s β ≥ (δ/m)β for all s in (0,1). The same lower bound iterates, giving H_s^k β ≥ (δ/m)^k β.

For a word y write B_y(s) for the ordered product of its letter maps. The following is the main rank claim.

**Claim.** For fixed k ≥ K, any linear relation among the limits of B_y(s)β for |y| = k is also a relation among the v_y.

**Proof.** Let x be any nonempty word of length n. For each raw return history h whose last pair is its n-th emission and whose emitted word is x, put mass

    F(h) (1−s)^n (s/ρ)^(|h|/2−n)

on the evaluation functional v ↦ v(h)/β(h). Normalize the resulting positive combination to obtain a functional ℓ_x,s with ℓ_x,s(β) = 1. It has norm one in our norm. Its normalizer is positive by the no-tie encoding and finite as justified below.

For each window of N pairs the weight of seeing x as the first n outputs by the end of the window is a constant depending only on N and n times F(x). To see this, sum the reproduction identities over all output lengths at least n and all suffixes of x, using splitting. Subtract the value for N−1, extending those shorter histories by one unrestricted pair. The result is precisely the mass of histories arriving at output n at N with emitted word x. It too is a constant times F(x). This argument never fixes the tie positions. Summing with the gap weights above gives the normalizer a_n(s) F(x) for some common positive a_n(s).

For convergence at the initial state, first separate its first pair. If it is a tie, the two resulting nonempty histories permit the stated power bound for every remaining gap. If it is mixed, the first output has arrived and the remaining gaps use the same bound. More explicitly, at a nonempty history the total weight of j further ties divided by the prefix mass is at most Cρ^j, uniformly. At the empty history the same estimate holds with C enlarged by a factor at most 1/ρ for a first tie. Summing a product of n such geometric bounds converges for each s < 1. This avoids any hidden assumption that the initial law is a mixture of later states.

Cut a history arriving at xy immediately after the n-th emission. Its gap weights factor exactly across that cut, and the conditional continuation starts at a nonempty history. Therefore

    ℓ_x,s(B_y(s)β) = a_(n+k)(s) F(xy) / (a_n(s) F(x)).

Sum this over all y of length k. The coefficient a_(n+k)(s)/a_n(s) is precisely ℓ_x,s(H_s^k β), bounded below by (δ/m)^k. Thus if Σ_y r_y B_y(s)β tends to zero, applying the norm-one functional and using this lower bound gives Σ_y r_y F(xy) = 0. This works for every nonempty x. It proves the claim.

The limiting columns therefore span at least d dimensions. Each has the form L M_a applied to a vector of V because k ≥ 1. Thus L has full range. The identity (I−T/ρ)L = 0 now yields

    T = ρ I   on V.

This is the decisive use of finite predictive dimension. A limit that eliminated even one independent direction would contradict reproduction of the fixed-length predictions. No argument from entropy maximization or a presumed equality of future laws was used.

## 4. Two uses of the same code remove every bias

From T = ρI, X² commutes with Y and Y² commutes with X. Thus Q = XY + YX commutes with X and with Y. In particular Q commutes with XY. Equivalently, the sum of both mixed blocks can be slid past the code for A without changing any continuation weight starting at a nonempty history.

Evaluate that identity on encoded histories E(h) and encoded suffixes E(v). Both sides contain the same term with two copies of AB. Cancel it. The remaining encoded words have the same length, so their positive common scale cancels by the shortest-window identity. This gives

    F(hABv) = F(hBAv)         (h nonempty).

Apply this new equality with E(h) and E(v) as context. The two middle blocks are themselves the codes for A and B. Cancel the common scale once more. We have

    F(hAv) = F(hBv)           (h nonempty).

Splitting gives F(hw) = F(h) 2^(−|w|) for nonempty h. This leaves just a possible bias in the first return. Let p = F(B). Compare two pairs with exactly one mixed pair. Its position is equally likely to be first or second, since each pair has mixed probability 1/2 independently of the first return. The conditional probability of emitting B is (p+1/2)/2. Reproduction makes this equal to p, forcing p = 1/2. If using only the arrival formulation, condition instead on the first output arriving at pair two. That pair is independently fair, so reproduction gives p = 1/2 directly.

The fair source attains the hypotheses. Its rank is one, and each prescribed output of length k from n pairs has mass binomial(n,k) 2^(−n−k). The unique raw law assigns each path alternative probability 1/2 and the forced triangle return probability one. Erasure of every exhaustive return experiment and the earlier calibration criterion follow from the fair law. No assertion about selecting an individual history follows.

## 5. A finite verification bound when rank is known

Let r be an upper bound for the rank **including the empty history**. One may take r = d+1 if only the tail dimension d is known. Write F(w) = α X_w β in that full space using the letter actions above and evaluation at the empty history for α. The full space has dimension at most one more than V by restriction. In the next display all matrices are on the full space. For an indeterminate z let G = (I−zT)⁻¹. It exists over rational functions and as a power series at zero. The generating function of window masses for a specified output w of length k is

    S_w(z) = α G (z M_w₁ G) … (z M_wₖ G) β.

This sums all k+1 gaps, now including trailing ties. Summing over all outputs of length k gives C_k(z) = α G (zQG)^k β. Reproduction is equivalent to the vanishing for every word of S_w(z) − F(w) C_k(z). The right term is the product of two linear representations on the same word, obtained by tensoring their initial rows, transitions and terminal columns. Taking the direct sum with the left term represents the difference in at most D = r+r² dimensions over the field of rational functions.

The span of the initial row advanced by words of length at most j either grows at the next length or is already invariant under both letters. Unless the initial row is zero, the span starts at dimension one. Hence vanishing on words of lengths through D−1 forces vanishing on every word. For each word of length k, clear the common denominator det(I−zT)^(k+1). Adjugate entries have degree at most r−1 and the k emitted letters contribute z^k. Thus the numerator degree is at most (k+1)r−1. The denominator has constant term one. It suffices to check all feasible n,k in the rectangle

    k ≤ r² + r − 1,      n ≤ r(r² + r) − 1,      k ≤ n.

Here n counts input pairs. These are sufficient bounds, with no optimality claim. They test the window identities exactly assuming a certified rank bound and a legitimate full-support process. Finite samples alone cannot certify equality of real weights. Once the theorem is known, equality to the fair law itself can be checked more economically by comparing a rank-r representation to the rank-one fair law through word length r by the same span argument.

## 6. Necessity of the hypotheses

- **Drop finite dimension.** The positive [recursive expansion family](Bias.lean) passes every pooled window. At a biased parameter it has no finite signed predictive representation, as [proved previously](Memory.lean#L627).
- **Drop complete window reproduction.** A biased start followed by independent fair returns has full rank at most two and tail rank one. It reproduces for every no-tie window. Allow one tie in two pairs and its emitted B rate is (p+1/2)/2. Thus the no-tie identities do not suffice.
- **Keep only finite dimension and structural possibilities.** Every independent source with 0 < p < 1 has rank one and the same support for every future and grouped test. The target law differs. By the Obelisk fibre criterion an added tag works exactly when it distinguishes all rates. Recording p attains this minimum separation. This is a statement about the independent family and does not require a real-valued sensor for a known reproducing law.
- **Drop positive feasibility.** If one tests only feasible outputs and permits a source that never emits, the constant-A source evades the positive-length comparisons. Our result uses positive support. We do not claim it is the weakest possible regularity condition.

## Proof and verification boundary

The full argument above is a written proof. The [Lean file](Probe.lean) verifies parts of the proof and a conditional theorem with explicit analytic hypotheses. In particular, [fromWindows](Probe.lean#L457) still requires the readout maps and limit properties. The reduction to an odd cycle in §2, the construction and limits in §3 and the verification bound in §5 are written deductions. The finite checks below do not establish the general result.

- [saturate](Probe.lean#L141), [pullAuto](Probe.lean#L178), [noTransient](Probe.lean#L199) and [periodic](Probe.lean#L413) cover the exact-length span, invertibility, absence of transient columns, and eventual periodicity. [finiteFromMixture](Probe.lean#L218) permits arbitrary real coefficients over a finite family.
- [limitingRead](Probe.lean#L443), [squeeze](Probe.lean#L288) and [fromLimit](Probe.lean#L307) implement the dimension argument. The operator named drift is T. [scalarForcesFair](Probe.lean#L98) and its preceding identities prove the decoding argument and apply the earlier result on order forgetting. The conclusions are equality of the raw laws, erasure in the earlier exhaustive-test sense and calibration. [fairWitness](Probe.lean#L490) verifies the fair example.
- [legalMenus](Probe.lean#L499) uses the guarded continuation result. [missingClosure](Probe.lean#L317) states the independent-family collision and minimum repair directly using Obelisk.recovery_iff_constant_on_fibres. For the record of allowed tests in Refinement.read the target is the whole law. An injective tag on rates is necessary and sufficient. With the rate itself the decoder uses the corresponding independent return law.

### How the written argument supplies the limit hypotheses

Fix a saturated length K ≥ 1 and let s run through (j+1)/(j+2), j ≥ 0. For nonempty h use the linear map

    (R_s v)(h) = F(h) ℓ_h,s(v) / ℓ_h,s(H_s^K β).

The formula in §3 gives R_s(B_y(s)β) = v_y for every length-K word y. The pointwise bound is F(h) (m/δ)^K ‖v‖. This also forces R_s applied to the error between B_y(s)β and its limit to converge pointwise to zero.

For completeness the pointwise limit of R_s on each fixed v exists. Write h = ax with first letter a, set w = B_x(s)v and let ā be the other letter. Before normalization, the weighted evaluation defining ℓ_h,s(v) is

    (1−s) w(aā) + (s/ρ) [ (B_a(s)w)(AA) + (B_a(s)w)(BB) ].

The first term emits immediately. The second starts with a tie and continues from a nonempty history. This expression is rational in s, also when v is replaced by H_s^K β. The common normalization cancels in R_s. A bounded rational function on this interval has a finite limit at one. Finally B_y(s)β converges in V to a vector in the image of L, since K is positive. Continuity of T and (I−T/ρ)L = 0 give the required drift limit with t = ρ. These are exactly the inputs to fromWindows.

### Reproduction and visual checks

Run `bash replay.sh` here with the shared read-only cache. [Input replay](inputs.log) verifies saved source hashes, compares the preceding adversaries and calculations with their logs and checks the prior order-memory module locally. [Lean output](probe.log) and [audit](audit.log) cover the new file using Lean 4.36.0 with `lean -j1 -DwarningAsError=true`. The audit checks the printed axioms of 33 new results and four imports against propext, Classical.choice and Quot.sound. [Topic queries](canon.log) and [matched signatures](signatures.log) preserve the initial route checks. No native geometry calculation or historical priority claim is involved.

[Exact enumeration](check.py) tests 343 triples of initial B rate, A-to-B rate and B-to-A rate on the interior eighths grid. Only (1/2,1/2,1/2) passes all windows through three pairs. [Arithmetic receipt](arithmetic.log). This checks examples, with no extrapolation from the grid.

The interactive comparison conditions on exactly two emissions. Placement pairs i < j are equiprobable in the three displayed families. For the biased start, the first emission sees the initial return with probability 2/n. For the symmetric Markov source, the indicators of switching are independent Bernoulli variables with rate p. The first emission ends in the opposite letter, and the j−i unconstrained between-pair switches give output switch probability [1+(1−2p)^(j−i)]/2. In the recursive example, each pair independently requests the next parent letter with probability 1/2, so each placement reads the same two parent letters in law. [Control tests](test-visual.cjs) exercise all 147 settings and check both finite families against direct enumeration through eight input pairs. [Visual receipt](visual.log).
