# Core CIV — Sharp all-size Arf acquisition, and an exact entropy/decision separation

The new Cursor branch closes fixed/adaptive exact Arf acquisition in J8 (eight versus five comparisons). This work derives the **all-size law**, exact optimum mean cost and number of leaves, and the complete finite-budget accuracy and information frontiers. Critically, the fixed panel maximizing entropy reduction can provide **zero** improvement in optimal classification, up to half-rank. No new probability is introduced into the primitive logic: the uniform-refinement distribution is a declared averaging contract used only for statistical prices.

## Primary source concordance

- [Cursor native Arf acquisition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/31b6a6435e2ba69874e7786506a5e4618a92f4e5/new/native-arf-acquisition/PROOF.md), exact J8 label, rank-blindness, fixed 8 and adaptive 5; finite source proof.
- [Claude F13 Algorithm ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aa0f78587a/algorithm-20261223/joint-closure/LEDGER.md), J5–J9 and primitive closure: signed reference and source identity are not native grade data; one bit of entropy in the Dec21 two-case experiment is conditional on its stated fair law.
- [Claude F14 quaternionic MEMORY](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3d1d3a8c11/new/quaternionic-descent/MEMORY.md), real graded-algebra hypothesis, Arf-dependent division-algebra type, exact real silent correction prescriptions. [F14 CALIBRATION](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3d1d3a8c11/new/quaternionic-descent/CALIBRATION.md): exact expectation, guessing probability and accessible information are distinct costs; positive operator and reference access supplied.
- [V7 Hyperbolic quadrics](https://github.com/WILLxORxBILLY/obelisk-v7-ship/blob/cursor/publishable-manuscripts-19d4/pdfs/hyperbolic-quadric-supersaturation.pdf), §1: two signs of the quadratic Gauss sum, singular quadric cardinalities. The result below concerns identifying the sign of an unknown refinement, not supersaturation itself.
- Standard parity decision trees: [Chistopolskaya–Podolskii 2018](https://arxiv.org/abs/1810.08668), granularity lower bound already yields m+1 for full-rank bent quadratics; the exact-depth part is not a novel complexity class result. The new synthesis here is the explicit conditional frontier and objective-dependent panel law tied to the native refinement task. No worldwide priority claim.

## 1. General refinement contract and exact prices

On a nonsingular binary symplectic space of dimension 2m, fix Q with polar B. Each quadratic refinement has unique label d in q_d(x)=Q(x)+B(d,x). Arf(q_d)=Arf(Q)+Q(d): substitute x→x+d in the quadratic Gauss sum. Thus the unknown Arf is precisely a known full-rank quadratic in the unknown label (up to constant). An ordinary exact square-sign reading of q_d at a supplied grade p is, after removing the known offset, the linear B(d,p). The source's J8 coordinate convention relates this to its basis-square label. This is a declared square-sign oracle, not an assertion that a physical signed reader exists.

For the full 2m-dimensional label space (m≥1):

| Resource | Exact optimum |
|---|---|
| Fixed independent binary comparisons, exact | 2m |
| Adaptive worst-case comparisons, exact | m+1 |
| Adaptive expected comparisons under uniform label, exact | m+1−2^{-m} |
| Minimum leaves of any exact parity decision tree | 2^{m+1}−1 |

Fixed exact lower: a nonzero vector in the panel kernel gives d and d+a with quadratic difference Q(a)+B(d,a), which is nonconstant, hence an opposite pair. The upper is acquisition of the whole label.

The remaining assertions follow from the more general affine posterior theorem next. They agree with the independently known granularity bound and the existing Cursor finite result, rather than replacing either.

## 2. The complete affine posterior state

At any adaptive node the uniform label conditioned on exact linear answers is uniform on an affine fibre with direction K. Let dim K=2r+s, polar rank 2r, radical R dimension s. Write the induced quadratic on K after choosing an origin. Call the radical **silent** (type I) if its restricted linear part is zero, otherwise **active** (type A). The offset affects the sign of the bias but not its magnitude.

For I, the absolute conditional bias of the target sign is exactly 2^{-r}; for A it is zero. Indeed an active radical vector pairs cancelling terms. Otherwise the sign descends to a nonsingular quadratic of rank 2r whose Gauss sum has magnitude 2^r (factor any symplectic basis into two-bit planes). Thus all statistical objectives considered here depend only on (r,type), not total dimension or Arf orientation.

A informative linear query has two equally probable fibres. There are exactly these case transformations:

- If the query is nonzero on R, its restriction drops s by one, preserving r. In I both children remain I. In A the children both become I precisely when the query restriction is the active radical functional; otherwise both remain A.
- If the query kills R, nontriviality selects a symplectic dual vector v in K/R. The hyperplane lowers r by one and introduces one new radical direction v; its value differs on the two cosets by the query bit. For I the children are I and A in either order. For A the original active radical remains, so both are A.

This follows from orthogonal complements inside K and the quadratic polarization identity; the rank drop is exactly two. It is the native comparison/collision/repair rule on all affine fibres, not an exhaustive-table assumption.

Exact cost from (r,I) is depth r+1 for r≥1 (zero at r=0), mean r+1−2^{-r}, and 2^{r+1}−1 leaves. From (r,A) the corresponding costs are r+1, r+1, 2^{r+1}. Prove by induction on fibre dimension using the case transformations: in I a symplectic query produces the I/A pair at r−1. Any radical query leaves the same required costs in both children and adds at least one comparison. For A, reduction of rank gives two active children at r−1; clearing the radical sends both to I at r, which does not improve mean or leaves (equality only at r=0). The same recurrence proves the stated worst-depth optima, including the r=1 inactive child constant and active child depth one. Base I0 is already constant; A0 is a nonzero linear function. Randomization cannot improve zero-error mean since every fixed seed that is exact obeys the lower bound.

## 3. Exact finite-budget decision and entropy frontiers

Declare the uniform distribution on all refinements, not an arrival probability. For budget k, let b be absolute posterior sign bias and let φ(u)=1−h₂((1+u)/2). Bayes correctness is (1+E b)/2, mutual information with the Arf bit is E φ(b)−φ(2^{-m}). For any nondecreasing convex payoff ψ with ψ(0)=0, the same adaptive policy below maximizes E ψ(b).

For a posterior (r,A) and k≥1, any path ending silent must spend at least one query that is nonzero on the radical (clearing the original active functional), so it can lower r at most k−1 times. Therefore every attainable nonzero bias is ≤min(1,2^{k−r−1}). Attain this on all leaves by min(k−1,r) symplectic queries while active, then one radical-clearing query. At zero budget the bias is zero. For (r,I), r≥1 and 1≤k≤r, dynamic programming on the case transformations yields

\[
\max E\psi(b)=2^{-k}\psi(2^{k-r})+(1-2^{1-k})\psi(2^{k-r-1}).
\]

Proof: one symplectic query leads to I and A at r−1 with k−1 budget. Induct using the above active formula; at k=1 the result is ψ(2^{1−r})/2≥ψ(2^{-r}) by convexity. For k≥2 the proposed value is nondecreasing in k: subtract the previous value, which gives the nonnegative high-bias term plus (1−2^{2−k}) times the difference between successive lower-bias payoffs. Radical queries merely preserve the same state type and rank while consuming a query; they cannot improve the optimum. An exact construction reaches payoff ψ(1) for k≥r+1; type I at rank zero is constant. This analysis allows adaptive stopping, not just full-depth trees.

At initial full rank m, with k=0 bias 2^{-m}. For 1≤k≤m, optimal adaptive mean bias is 2^{k−m−1}; at k≥m+1 it is one. The corresponding maximum mutual information is exactly

\[
2^{-k}\phi(2^{k-m})+(1-2^{1-k})\phi(2^{k-m-1})-\phi(2^{-m})
\]
until perfect acquisition, which gives 1−φ(2^{-m}). The same policy reaches both optima; the boundary is not an information-versus-decision compromise in the adaptive model.

## 4. Fixed panels: optimal information and optimal correctness differ

Let a rank-k fixed panel have kernel K, d=2m−k=2r+s. Across its cosets, the induced radical functional is uniformly distributed over R*: d maps to B(d,−)|R, which is surjective by nonsingularity and factors through the panel quotient. Exactly a fraction 2^{-s} of fibres are silent; others have zero bias. Hence

\[
E b=2^{-(r+s)},\qquad E\phi(b)=2^{-s}\phi(2^{-r}).
\]

The feasible ranks run from r_min=max(0,d−m) to r_max=⌊d/2⌋, all integers in between attainable by selecting symplectic pairs and singles from other pairs. For accuracy, maximize r to minimize r+s=d−r. Thus best fixed mean bias is 2^{-ceil(d/2)}. For mutual information, maximize 4^r φ(2^{-r}) multiplied by fixed 2^{-d}. The expansion
\[
\phi(u)=\sum_{j\ge1}\frac{u^{2j}}{\ln2\,(2j)(2j-1)}
\]
implies φ(u)/u² strictly increases with u>0, so maximize by **minimizing** r. The optimum information panel therefore uses r_min and s=d−2r_min (subtract prior φ(2^{-m})). This is a strict distinction whenever the feasible interval of r contains more than one integer.

In particular for 1≤k≤m, the entropy-optimal fixed panel has r=m−k, s=k. Its mean posterior bias is 2^{-m}, unchanged from the prior. Yet its information gain is 2^{-k}φ(2^{k−m})−φ(2^{-m})>0. It creates rare more informative fibres and common completely ambiguous fibres, without improving Bayes correctness at all. This is an exact caution against treating entropy reduction alone as increased decisive access.

## 5. J8 numbers and native interpretation

m=4, prior correctness 17/32, exact uniform mean 79/16=4.9375 comparisons, minimum binary exact tree 31 leaves. The supplied square oracle requires no full label identification for the adaptive force decision. At four fixed comparisons optimal Bayes correctness is 5/8; the mutual-information-optimal fixed panel gives only 17/32 correctness, unchanged, while acquiring 0.0596804 bits. With four adaptive comparisons the best correctness is 3/4 and best mutual information ≈0.224812 bits; five adaptive comparisons recover the Arf bit exactly. Fixed five comparisons still give at most 5/8 correctness. See attached CSV and plate.

The signed-algebra consequences are substantial but precise: F14's real matrix type and its silent-correction parity can now be classified with m+1 exact square-sign comparisons adaptive, or all 2m fixed. Raw grade-only F18/F8 cannot query an unspecified q; the square-sign reference contract remains an independent requirement. Neither exact decision nor the most efficient information panel certifies which physical reference was returned. No P/NP separation or claim about noisy sampling follows without another interface.

## Replay

Independent exhaustive affine-fibre decision dynamic programming on both Arf types in dimensions 2,4,6 (11, 307, 26,387 affine sets per type), all fixed and adaptive budgets, exact depth/mean/leaf count, rational bias and numerical entropy evaluation checked against formulas. General theorem is analytic. No new Lean/native interpreter or physical execution. The J8 plate is formula-generated; it does not imply both fixed objectives are optimized by one panel.
