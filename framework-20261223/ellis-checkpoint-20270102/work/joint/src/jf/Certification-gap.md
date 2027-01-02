# The certification gap: cubic exact validation, quadratic discovery, linear randomized audit

Independent mathematical reduction, December 31, 2026. Conditional scalar-cubic interface as in [Reuse-rigidity.md](Reuse-rigidity.md) and [Quadratic-acquisition.md](Quadratic-acquisition.md). This is not an intrinsic activation or physical-binding theorem, not a Lean result, and not a general complexity separation.

## Model and three distinct tasks

Over F2 let V have dimension r and known g congruent to I. Let c be its characteristic vector, g(c,x)=g(x,x). The hidden oracle is a *stable symmetric trilinear form* C on V, with exact diagonal C(x,x,z)=g(x,z) and unit calibration C(c,x,y)=g(x,y). No promise of associativity. Let d=binom(r−1,3) and M_r=|O(r,2)|/r! as counted in Quadratic-acquisition.md. Subtract any reference coordinatewise AND cubic. The admissible calibrated forms are exactly the affine space of alternating 3-forms on V/<c>; there are 2^d distinct forms. Exactly M_r of those forms represent genuine unordered orthonormal frames by Reuse-rigidity. Each query evaluates the supplied C(x,y,z) on an actual chosen triple; binary output. Adaptation may use previous outputs, but not hidden labels or a free full tensor. Physical provenance, validity of trilinearity/calibration assumptions, and repeatable source-bound access are distinct obligations.

## 1. Exact certification requires cubic resources

**Theorem.** Deterministic exact combined task "return the unique elementary frame if it exists, otherwise refuse" requires exactly d queries on every valid input in the worst-case valid transcript; the same lower holds for zero-error randomized algorithms. Exact validity-only decision requires at least d−floor(log2 M_r) on every accepted transcript, and at most d. Thus both exact tasks have worst-case Theta(r^3) query complexity asymptotically. In contrast with the validity promise, exact frame identification needs only Theta(r^2) expected scalar queries with polynomial-time decoding.

Proof: along any accepted run, fix the internal random seed if applicable. Each scalar C query is an affine linear functional of the d defect coordinates, even when the triple was selected adaptively. All C giving the same outputs on the realized finite query sequence visit the identical decisions and stopping/output. With q queries the transcript fibre is an affine subspace of dimension at least d−q.

For the combined task the fibre must contain just one form: a distinct calibrated form either does not represent any frame (must refuse), or represents a different unique unordered frame (must output something else). Hence q≥d. For validity only, the entire accepted fibre must be a subset of the M_r valid forms: 2^(d−q)≤M_r. This proves the bound irrespective of adaptive choice. For zero-error randomized algorithms, all seeds except a measure-zero set are exact simultaneously on the finitely many input forms, so the same proof applies pathwise, including expected cost. The upper bound asks the d quotient-coordinate triple evaluations, computes the entire form and checks reuse associativity by elementary linear algebra, then recovers the atoms or rejects. QED.

This is not a contradiction with the earlier efficient algorithm: the validity promise makes the enormous affine transcript fibre irrelevant outside the legal frame orbit. Without that promise, exact proof of the frame has to rule out even every *invalid* form compatible with its responses. Small proof burden for a prescribed valid circuit is a different model.

## 2. The explicit nonassociativity tensor

Define x*y via g(x*y,z)=C(x,y,z); let M_x y=x*y. The diagonal/unit/symmetry assumptions make the product commutative, idempotent, metrically invariant and unital, but not necessarily associative. Its failure of reuse is K_x=M_x²+M_x. Reuse-rigidity proves all K_x=0 exactly when the frame exists.

For any x, K_x is self-adjoint and its associated bilinear form is **alternating**. Indeed
```
g(y,K_x y)
 = g(M_x y,M_x y) + g(y,M_x y)
 = g(M_x y,c) + C(x,y,y)
 = g(y,M_x c) + g(x,y)
 = g(y,x)+g(x,y)=0.
```
Thus a nonzero K_x has rank at least two. Moreover each entry of K_x, in any reference basis, is a Boolean polynomial of degree at most two in coordinates of x.

There is an accompanying four-input curvature-like tensor
```
R(x,y,z,w)=g(x*z,y*w)+g(x*w,y*z).
```
It is alternating in the two input pairs, invariant upon exchanging them and satisfies the cyclic three-term identity by expanding the six terms. Invariance of g identifies R=0 exactly with pairwise commutation of M_x, hence with associativity. This is a genuine algebraic analogy to a curvature obstruction; no physical spacetime curvature or connection is inferred. It gives another scalar nonadaptive verification option at cost 4r cubic queries per trial.

## 3. High-confidence one-sided linear-cost audit

**Theorem.** Given a fixed calibrated C as above, a one-sided randomized tester returns "pass" with certainty when C has a frame, and rejects any other C with probability at least 3/16 in a single trial of 2r scalar queries. For failure probability ≤delta, repeat t=ceil(log(1/delta)/log(16/13)) independent trials. The cost is O(r log(1/delta)), rather than cubic. A pass is a high-confidence test, NOT a proof of exact validity.

Algorithm: pick independent uniform x,y in V. Recover u=x*y from its r coordinate queries, then recover v=x*u from r more. Reject if v≠u.

Proof: on a genuine frame, M_x²=M_x, so never reject. If not genuine, there exists x with nonzero K_x. Some matrix entry of K_x is a nonzero Boolean polynomial of degree ≤2. A nonzero Boolean multilinear polynomial of degree ≤D is nonzero on at least fraction 2^-D of its Boolean cube; prove by choosing a maximal-degree monomial and taking the finite difference in those coordinates, which is the constant one on every remaining assignment. Each such subcube contains a nonzero value. Thus Pr_x(K_x≠0)≥1/4. Conditional on this, nonzero alternating bilinear rank is at least 2, so Pr_y(K_xy≠0)≥3/4 by rank-nullity. Multiply for ≥3/16. Independent trials bound missed rejection by (13/16)^t. QED.

If only trilinearity is promised, rather than full calibration, randomized checks of symmetry (swap adjacent inputs), diagonal and characteristic-unit calibration have constant detection probability for each violated linear/multilinear identity (total degrees ≤3), using constant scalar probes per trial. They can precede the reuse audit with a separately budgeted error. For arbitrary changing black-box responses neither trilinearity nor stable-input promise follows; the proof explicitly does not certify source binding or history, or promise success under adversarially noisy replies.

For r=5 and r=6 exhaustive finite tests of all calibrated tensors give an even stronger minimum *observed* single-trial rejection probability 27/64. This is a finite calculation, not a proved all-r optimum. See certification-check.mjs for exact integer enumeration and rank-based probability counts.

## 4. Validated acquisition with small error

Combine this verifier with the promised quadratic decoder. To obtain arbitrary error probability delta>0, first run enough independent reuse tests that invalid C passes with probability at most delta/r (for r≥4). Reject whenever any test fails. On pass use the recursive frame decoder as a candidate generator: explicitly test each reconstructed cell projection for idempotence, nontrivial splitting, and nonalternating orthonormalizable child subspaces; if any consistency check fails, reject. On arbitrary data it either rejects or produces an actual g-orthonormal frame after at most r−1 nontrivial splits, hence at most O(r³) scalar probes. It never rejects a true frame and terminates with that frame. For an invalid tensor the probability of a false output is at most delta/r≤delta. Its costly reconstruction branch has probability ≤delta/r, so expected work on arbitrary calibrated input is

```
O(r² + r log(r/delta)).
```
For valid frames the expected reconstruction cost is ≤r(r−1), plus the audit. A final independent random cubic test against the returned frame can further reduce missed invalidity by the alternating-three-form distance lower bound in Quadratic-acquisition. No claim that a successful high-confidence audit is an exact certificate.

**Consequences:** an efficient executable receiver can choose between a promised exact structural decoder, stringent complete certification, and a much cheaper but explicitly probabilistic compliance check. The gap is a precise model instance of the December distinction between force, acquisition, and legal realization, and of the later OBL separation between a supplied representation and discovering/certifying it. It also gives Papers/CliffordNet a useful falsifiable research objective: train/select candidate geometry, use a physically available joint cubic oracle to test reuse, and only claim a global elementary representation with the stated error/certificate criteria. This is a binary model, not an asserted identification with a real learned network. Genuine source-bound measurements, private apparatus, progress and allocation of query cost remain physical premises.
