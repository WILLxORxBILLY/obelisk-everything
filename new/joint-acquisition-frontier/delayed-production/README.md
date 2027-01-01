# Delay quantization: when self-generated older expressions can sustain positive production
**January 1, 2027 — new all-size theorem, sharp finite horizon, and exact raw-feedback rate.**

[Mathematical atlas](delay-atlas.svg) · [Exact verifier](verify.js) · [Preceding restored charter](https://github.com/WILLxORxBILLY/obelisk-everything/blob/890c6352db576f1aab60eb7d26f8902ce8afb84a/new/joint-acquisition-frontier/RESTORED-FOUNDATIONAL-CHARTER-20270101.md)

## Why this question is foundational

The original December 21 5:27–5:47 Fork work found a conditional obstruction to nonzero raw scale-preserving self-return s=g s², g<1, and asked whether already generated smaller-depth expressions could supply the complementary factor for continuing participation. The precise missing cap derivation is not reconstructed here; see [original algorithm walkthrough §1.14](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4e55549d9fce8b6c72efdcfde647feca1faec91a/algorithm-20261223/ALGORITHM.md), and [history ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2927c299f7af64086ca1e3372cb32d4aeb477bd7/new/entropy-geometric-frontier-20261228/history/README.md). The newly surfaced [OpenAI Vacuum Gravitational Collapse I, §1.5–1.6](https://github.com/openai/math/blob/main/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/paper.pdf) proposes a classical contracting/expanding wave model and alternating path sets that preserve a finite rule while wavelength changes. This is motivation to ask whether feedback cadence and continued participation can arise in Obelisk independently of any spacetime, clock, intensity or probability law. It is NOT evidence that Obelisk realizes the Einstein solution or a physical hypercomputer.

**Core result:** a fixed delayed self-production law has an exact mod-three admissibility quantization in arbitrary rank. The forever productive comparison geometry is *forced* to be rank two. All other fixed delays admit a sharp finite horizon and an intrinsic refusal. A conditional scalar lift further yields a sharp nontrivial optimal feedback cadence: for maximum delay two, the best asymptotic amplitude-loss rate is attained by **1,1,2**, not always oldest or simple alternation. Thus logical recurrence, temporal admissibility and shrinking physical scale are constrained by the SAME underlying grade calculations, without a stipulated metric in the grade theorem.

## 1. The F12 experiment and premises

Use only the F8 alternating binary comparison B, original dictionary `produce(x,y)=B(x,y)(x+y)` and F18 positive turn (positive addition of actor to target). [Dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md), [F18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md), [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4e55549d9fce8b6c72efdcfde647feca1faec91a/algorithm-20261223/ALGORITHM.md).

* X: every list of D+1 initial grades in a binary alternating space, allowing arbitrary rank and degeneracy of the restricted form. Cases are the initial D+1 role comparison matrices in lexicographic upper-triangle order. Every such matrix is realizable, even embedded into a nondegenerate alternating space.
* Legal menu: at ordinal n≥D, offer the current grade q_n and the stored grade q_{n-D}. Their comparison is the guard. If positive, produce q_{n+1}=q_n+q_{n-D}; if not, the required positive-production run has failed. Stored grades remain available under this declared menu. The integer D counts production ordinals; it is not physical time or a derived scheduler.
* S: comparison bits exposed by successive offers; T: continued positive participation, plus the entire initial comparison table when asking for recovery. Costs: scalar comparisons, positive productions, choice of retained historical grades; scalar time, phase, probability, readout and physical occurrence are NOT supplied at this layer.
* We first evaluate the formal recurrence q_{n+1}=q_n+q_{n-D} even where it would be refused, solely to construct the cases and exact first refusal. It agrees with actual positive production through every successful prefix. No new native word.

## 2. Theorem A — fixed-delay classification, sharp finite endpoint, exact force

Let m=D(D+1)/2 and D≥1. Then:

1. There exists an indefinitely positive fixed-delay run iff D≡1 (mod 3).
2. If D≠1 (mod 3), **at most m consecutive offers can be positive** and m is attained by a finite initial comparison geometry. Attempt m+1 is necessarily silent if the preceding m were positive.
3. For every D, the first m hypothetical comparison answers determine the entire initial comparison table, uniquely, even without prescribing positivity. In particular, m positive answers specify one unique table. If D≡1 (mod 3), it has entries **B(q_i,q_j)=1 iff i≢j (mod 3)**. Its rank is exactly two. Thus every indefinitely positive fixed-delay run has exactly the initial three-class comparison geometry; if the span of the initial grades has separating comparison, it is itself two-dimensional. Additional grade directions can be silent within the used span and seen by outside probes, so do not claim all physical identities are reconstructed.
4. For an unknown arbitrary initial alternating table, m scalar bit answers are also an exact information-theoretic lower bound for identifying the table; in the eligible case m affirmative reports certify the unique indefinitely productive table. These are conditional offered observations, not free external access or a proof that the offers must occur.

### Proof

Free initial coordinate space W=F₂^(D+1) with basis e₀,…,e_D. Let A e_i=e_{i+1} for i<D and A e_D=e_D+e₀. A is invertible, e₀ cyclic, and its characteristic polynomial is
  p_D(t)=t^(D+1)+t^D+1.
The hypothetical grades are images of A^n e₀ under the linear map e_i↦q_i. Pull back any actual B to W. The guard for ordinal n satisfies
  B(q_n,q_{n-D})=B(q_n,q_{n+1}),
because B(q_n,q_n)=0. Thus guards are one alternating linear form evaluated on the exterior-square trajectory
  w_r=(∧²A)^r (e_D∧A e_D), r=n−D.

Three elementary algebraic facts give the entire result.

**(a) Simple roots.** p_D is square-free over F₂: for even D its derivative is t^D; for odd D it is t^(D−1). The constant term is 1, so no root vanishes. In an algebraic closure A is diagonalizable with distinct roots alpha of p_D.

**(b) Distinct products.** For every root alpha, alpha^D (alpha+1)=1. If z=alpha beta for two distinct roots, then (alpha+1)(beta+1)=z^(−D), hence alpha+beta=z^(−D)+z+1. Their sum and product determine their unordered pair as roots of t²+(alpha+beta)t+z. Consequently **all m pairwise products of distinct roots are distinct**.

**(c) Cyclic exterior observation.** e_D is cyclic since e_D=A^D e₀ and A invertible. Its components c_alpha in the eigenbasis are all nonzero. The coefficient of e_alpha∧e_beta in e_D∧A e_D is c_alpha c_beta(alpha+beta)≠0. By (b), the first m powers w₀,…,w_(m−1) are linearly independent by the Vandermonde determinant, hence a basis of ∧²W. The initial table therefore corresponds bijectively to its first m hypothetical guard bits. This is the exact collision/force/derive reduction: no smaller full-bit record can distinguish all 2^m tables. In particular the all-positive prefix of length m is attainable with the unique linear functional that equals 1 on those m basis vectors.

Let f(t) be the characteristic (also cyclic minimal) polynomial of ∧²A, degree m. If its roots exclude 1, f(1)=1 in F₂. The recurrence f(∧²A)w₀=0 gives an odd relation among w₀,…,w_m. All m+1 guard answers cannot equal 1. Since the first m are independent, m positives are attainable and the next bit is forced 0.

Now 1 occurs iff two distinct p_D-roots are reciprocal. If alpha beta=1, (b) implies alpha+beta=1, so both roots solve t²+t+1=0 and have multiplicative order 3. Substituting alpha gives alpha^(D+2)=1, i.e. D≡1 mod3. Conversely when D≡1 mod3 these reciprocal roots occur. The period-three witness in any positive charge plane with independent pair a,b is q_i=a,b,a+b according to i mod3. The old grade at n−D is then the immediately preceding phase, so it is positive with q_n and their sum is q_(n+1). That witness produces the stated matrix and is positive forever. By (c) no other comparison table can pass the first m positive answers. This table has rank two because it factors through the two independent charge directions a,b; its first two rows are independent. If the used span has radical, quotienting by that radical makes the same plane, not an assertion about exterior probes.

For invalid delays the sharp attained alternating table can be realized on W with that form, then embedded into a separating alternating space of dimension 2(D+1) by the comparison matrix [[B,I],[I,0]] if necessary. This establishes existence within allowed finite initial forms, not that every such form is already attainable from the original E/U stock. On the original actual positive pair a=1,b=2 (E), or a=14,b=13 (U), seed the rank-two period-three sequence with consecutive positive productions and hold the needed ordinal references; every eligible D works. This uses no arbitrary new grade installation beyond legal `produce`.

## 3. The raw scalar lift: scale preservation versus shrinking computation

The next results are explicitly conditional on the historical kind of raw product law: each successful production has scalar magnitude s_(n+1)=g s_n s_(n-d_n), fixed 0<g<1, initial 0<s≤1, with retained older positive operand, positive grade guard and allowed integer 1≤d_n≤D. The law is not a consequence of B, and the precise historical cap is not rederived. No normalization is inserted. Let b_n=g s_n, x_n=−log b_n>0. Then
  b_(n+1)=b_n b_(n-d_n),
  x_(n+1)=x_n+x_(n-d_n).

This converts the nonlinear amplitude problem into an additive **genealogical depth** problem. All newly generated amplitudes decrease strictly; exact nonzero scale-preserving return cannot be saved by a subcritical product of any of these bounded operands. The positive grade may nevertheless repeat forever. It is not the same information question as amplitude preservation. If indefinitely using a single older amplitude bounded away from zero, scale may decay exponentially; if both operand ages tend to infinity and their magnitudes vanish, the ratio s_(n+1)/s_n goes to zero. Such a relation is not a physical time law.

### Theorem B — sharp rate for eligible maximum age; strict gap for ineligible oldest feedback

With bounded positive age d_n≤D and a continuing legal run, let lambda_D>1 solve lambda_D^(D+1)=lambda_D^D+1. After initial generated history the x's increase and x_(n+1)≤2x_n. The least possible growth exponent is at least lambda_D (comparison with the slowest additive recurrence x_(n+1)=x_n+x_(n-D)). If D≡1 mod3 it is attained on the original rank-two triangle; by the primitive recurrence and Perron theorem x_n=Theta(lambda_D^n) for positive initial x. Therefore raw amplitudes decay doubly exponentially in production count. Grade recurrence and nonzero real amplitude are maintained mathematically at every finite stage, not in a claimed infinite-time physical experiment.

If D≠1 mod3, the theorem above forces at least one shorter-age choice in every m+1 offers of any indefinitely positive schedule (otherwise a D-only block would refuse). This forces a **strict** asymptotic loss penalty even for adaptive schedules and arbitrary rank. Here is a quantitative all-size bound.

v_n=(x_n,x_(n−1),…,x_(n−D)). The minimal oldest-delay matrix M_D sends v to (v₀+v_D,v₀,…,v_(D−1)); its strictly positive left Perron vector l with l₀=1 has l_j=(lambda_D−1)lambda_D^(j−1) for j≥1 and sum l_i=lambda_D^D. Let S_n=l·v_n. Every step gives S_(n+1)≥lambda_D S_n. On a shorter delay step, the extra first coordinate is at least x_(n−D+1)−x_(n−D)=x_(n−D−d_(n−D)) ≥2^(−2D)x_n once all earlier entries were generated. Thus the short step has S_(n+1)≥(lambda_D+2^(−2D)/lambda_D^D) S_n. Multiply these inequalities with short-step density at least 1/(m+1). It yields
  liminf x_n^(1/n) ≥ lambda_D [1 + 2^(−2D)/lambda_D^(D+1)]^(1/(m+1)) > lambda_D.
This bound need not be optimal; the strict gap is forced by the native comparison refusal. No particular metric, stochastic law, or exterior feedback time was needed for the grade obstruction.

## 4. Theorem C — exact optimal adaptive cadence when D=2

There is a sharper all-size-in-ambient-rank theorem for the first ineligible delay. For any positive generated history, B(q_n,q_(n−1))=1 at adjacent successful productions. If a positive delay-two step occurs at n, q_(n+1)=q_n+q_(n−2). The next delay-two guard is B(q_(n+1),q_(n−1))=1+1=0 once the two prior adjacent pairs were generated. Thus no consecutive 2's are possible. Delay 1 is always positive. On the rank-two triangle the periodic schedule **1,1,2** is legal forever: two consecutive delay-one productions return the three involved grades to distinct charge phases, so the next delay-two is active. The grade triangle and positive guard continue in each repeated block.

For the conditional scalar lift, the exact best asymptotic x-growth factor is
  **lambda_opt=(2+sqrt(3))^(1/3) = 1.551133518…**.
An alternating 1,2 schedule gives sqrt(1+sqrt(2))≈1.553773974; delay-one-only gives the golden ratio≈1.618034. The superficially cheaper always-two root≈1.465571 is impossible as a perpetual positive service.

**Proof of the exact optimum, not just the periodic witness.** On v=(x_n,x_(n−1)) the delay-one matrix is F=[[1,1],[1,0]]. An adjacent block 1,2 acts by A=[[1,2],[1,1]]; a run of k≥1 ones followed by 2 acts by A F^(k−1), using actual x recurrence, not a preset transition table. Every schedule after a finite prefix decomposes into such blocks and possibly an infinite terminal run of ones.

Set μ=2+sqrt3, λ=μ^(1/3), z=(sqrt3−1)/2 and l=(1,z). Then l A F=μ l exactly. For r=x_n/x_(n−1)∈[1,2], the ratio l Fv/(l v)=( (1+z)r+1)/(r+z) is decreasing and exceeds λ at r=2. F sends [1,2] into itself. Thus each k≥2 block has l A F^(k−1)v = μ l F^(k−2)v ≥ λ^(k+1) l v.

For k=1 blocks the ratio l A v/(l v)=((1+z)r+2+z)/(r+z) is decreasing. After at most three completed blocks the boundary ratio lies in invariant interval I=[34/25,178/125]. Indeed A as a ratio map is (r+2)/(r+1), F is 1+1/r. After one block from [1,2] the ratio lies in [4/3,3/2]; after another it is in [15/11,10/7] (any nonzero F iteration here stays in [3/2,7/4]); after a third it enters I. A(I)⊂I and A F^j(I)⊂I for j≥1. At r=178/125, l A v/(l v)>2.4063>λ²; the accompanying checker verifies these with exact rational bounds on sqrt3 (no floating certificate). Therefore each k=1 block also multiplies l v by at least λ². A finite starting factor is irrelevant; the same lower bound holds across all subsequent blocks and any tail of F. If a partial block ends in ones, F's lower bound still holds. This proves liminf x_n^(1/n)≥λ for every indefinitely legal schedule age≤2. Repeating 1,1,2 yields A F each three steps, strictly positive Perron eigenvalue μ and x_n=Theta(λ^n), so equality.

This is a first exact variable-age optimization, not a claim that all maximum-age D schedules are solved. It illustrates the genuine principle: computation may persist on shrinking scales using a strategically mixed reference cadence; blindly using the oldest stored operand is not always lawful, and the fastest apparent scalar economy is not an admissible solution. Logical grade continuity requires a specific geometry of memory and comparison, and gives a provable resource price.

## 5. What would be needed to turn shrinking recurrence into computation in finite physical time?

The grade theorem does not require a metric, energy law or clock. The raw scalar lift produces nonzero amplitudes at every finite stage and x_n diverges. If one later **supplies** a duration law such as Δt_n proportional to s_n^α with α>0, the mathematical durations are summable, but that is not an implementation of them. An absolute read noise floor does not shrink automatically. If normalized grade codewords have diameter at most 2, actual magnitude s_n makes their Euclidean diameter at most 2s_n under that separate observation model; uniform radius-η robust separation is impossible once s_n≤η. Given x_n=Theta(λ^n), a fixed absolute resolution 2^{-b} permits at most O(log b) generations before that threshold; conversely relative readout or a separately maintained record may change the price. Bit complexity for fixed absolute grid is not the same as floating-point exponent storage or actual physical energy.

Consequently three independent obligations are unavoidable in a putative accelerating computer: legality of the actual feedback schedule (settled here for the stated menu), a physical amplitude/time/energy/error evolution law (not settled), and causal extraction of the required logical output (not settled). A visible singularity or infinitely many mathematical steps alone does not give a finite observer a readable answer or decide an uncomputable problem. This is the precise way to compare with the gravitational wave manuscript without imported mechanics.

## 6. Verification, novelty boundary, next attack

Run `node verify.js`. Independent exact bit-level elimination constructs every initial table for all D=1..36 and verifies all first m observations, the next outcome and unique rank-two entries in the eligible cases. Additional 48,000 positive grade transitions use the actual E/U comparison masks from [closed-actor-history-width.cjs](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61ad61e0d0934deb9e783fc261231998e677d163/new/joint-acquisition-frontier/closed-actor-history-width.cjs). Exact rational inequalities check the D=2 optimality argument. [Atlas](delay-atlas.svg) depicts exact valid delay classes, sharp endpoints and growth rates. This is a new written theorem with independent V8 checks, not a fresh native interpreter execution or Lean formalization. The code uses only the exact declared native-grade algebra for fixtures; it does not execute any imported source or simulate physical spacetime.

Primary adjacent mathematical literature: [Gorodetsky, Linear Recurring Sequences Over Finite Fields](https://thesis.caltech.edu/3856/) for finite-field recurrence spectra, [Keith Conrad, Selmer polynomial irreducibility](https://kconrad.math.uconn.edu/blurbs/ringtheory/irredselmerpoly.pdf) for an analogous reciprocal-root argument over characteristic zero. These are not claims that these sources prove our particular exterior-square classification or scalar-switching optimum. Exact worldwide priority remains to be checked. The comparison classification, force of intrinsic two-dimensional geometry, sharp horizon and cadence reduction are the substantive Obelisk result. It does not purport to solve quantum gravity, hypercomputation, or the original cap from missing source material.

**Follow through:** apply the fixed-delay theorem to the actual complementary-expression and two-bank native menus, with a relevant proof that retained sources are available and no artificial normalization. Derive the exact minimal exponent for general D not congruent to 1, characterize which wider menus escape the rank-two limitation and construct genuine native programs. Separately test whether an admissible actual contact can refresh the complement without introducing a new primitive or assuming a physical time law. Connect directly to entropy and hidden-return sessions when their current turns complete, using the exact source and controls.

