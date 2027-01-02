# A 45-check experiment

[Resource theorem](Quantum.md) · [Calculations](verify.log)

**Prediction.** For two cells, at local dimension four on each side and with the complete one-question table exact for all sixteen offsets, the least possible mean failure probability is **1/15**. The same lower bound holds at minimum local dimensions for any n≥2. Attainment is asserted here for n=2.

## Protocol

1. Calibrate fixed left and right single-question detectors on all offsets d using equation (1) of the [resource theorem](Quantum.md). These are sixteen different source states in the two-cell case. Each input label is local. The right detector gets no flag distinguishing calibration from audit.
2. For the audit prepare d=0 before drawing the questions. Use a uniform random line {x,y,x+y} with independent x,y and B(x,y)=0. Fix an ordering on each line. Give the first two labels to the left station. Collect two signs a,b. The left measurement can be arbitrary, including an adaptive local procedure.
3. Give one of the three labels, uniformly and privately, to the right. Its single answer must equal a, b or ab according to the chosen label. No communication or extra shared seed is available. Score the probability of failure, equally weighted over the 15 lines and three challenges in the two-cell case. Each trial uses a fresh preparation.

The guarantee is for mean error. It does not guarantee three failures in every finite block. The proof assumes exact calibration. Empirical calibration estimates alone cannot be substituted into the theorem without a stability bound.

## Proof

By [§C](Quantum.md) the left operators have a nondegenerate alternating commutator form K, possibly different from B. For a line put z=x+y and denote the left POVM by E_ab. At offset zero the reference is maximally entangled. A right single measurement acts on that state as the corresponding calibrated left observable. With D=2ⁿ, mean success on this line is therefore

    1/2 + (1/(6D)) Σ_{a,b} Tr E_ab (a Aₓ + b Aᵧ + ab A_z).              (4)

The POVM sums to I. The maximum eigenvalue of the expression in parentheses bounds the gain after dividing by six. Three cases exhaust the possibilities.

| Line | Largest eigenvalue at most | Error at least |
|---|---:|---:|
| Commuting, Aₓ Aᵧ = A_z | 3 | 0 |
| Commuting, Aₓ Aᵧ = −A_z | 1 | 1/3 |
| K(x,y)=1 | √3 | (1−1/√3)/2 |

In the second case the three signed eigenvalues have negative product. In the last case all three operators anticommute in pairs, so the square of the sum is 3I. Equation (4) bounds even measurements that sacrifice the individual marginals on purpose.

### If K differs from B

The alternating difference K+B has rank at least two. For at least 3m/4 choices of x its row is nonzero, where m=4ⁿ. For each such x the two functionals B(x,·) and K(x,·) are distinct and nonzero by nondegeneracy. Exactly m/4 labels y give B(x,y)=0 and K(x,y)=1. None equals zero or x. The total number of ordered admissible pairs is (m−1)(m/2−2). Each unordered line contributes six pairs with identical commutation status. The fraction of anticommuting lines thus exceeds 3/8. The resulting error is greater than

    (3/8) (1−1/√3)/2 > 1/15.

In the two-cell enumeration, 15 of the 28 nondegenerate forms have eight anticommuting lines, 12 have ten and one has none. The check excludes degenerate forms for the reason proved in §C. If degeneracy were allowed there would be a second form with zero anticommuting lines, namely the zero form.

### If K equals B

Restrict to any nondegenerate four-dimensional symplectic subspace. Its 15 lines have the two-qubit Pauli signs up to changing the signs of individual operators. Indeed, choose four symplectic generators and multiply them in the same order as the ordinary two-cell matrices, inserting the same powers of i to make the representatives Hermitian. Their multiplication rules then agree, and the actual representatives differ only by sign. This argument works inside a larger representation.

For clarity, the sign obstruction has a short proof. On this four-dimensional space choose two anticommuting pairs X,Z in separate factors and write Y=iXZ. The six rows and columns of

    XI    IX    XX
    IZ    ZI    ZZ
    XZ    ZX    YY

are compatible triples. Five products are +I and one is −I, since XX times ZZ is −YY. Changing any sign affects two lines. Thus at least one of these six lines fails positive multiplication in every sign choice. Average over all symplectic changes of basis of the grid. The line action is transitive, since any independent orthogonal pair extends to a symplectic basis. At least 1/6 of the 15 lines must fail, hence at least three by integrality. Averaging the four-dimensional restrictions gives at least a fifth of all lines for n≥2. Every line lies in equally many such subspaces by the same symmetry.

Consequently the overall error is at least (1/5)(1/3)=1/15. This argument uses the established Mermin–Peres sign obstruction and two-qubit contextuality geometry. See [the doily and its Pauli observables](https://www.nature.com/articles/s41598-022-13079-3) and [contextuality-degree calculations](https://arxiv.org/abs/2305.10225). The physical assumption here is an exactly calibrated, dimension-limited simulator of a specified classical response table. This test does not refute quantum mechanics.

### Two-cell attainment

Use the Bell construction of §B and the ordinary unsigned tensor Pauli representatives. On each compatible line jointly measure the first two observables on the left. The first two challenges always pass. The third fails precisely for the three negative lines. The result is 3/45. The [script](verify.py) recomputes the trace of each joint effect against the Bell state, checks all 32,768 sign choices, and enumerates the 64 alternating forms. In particular 640 sign choices attain three negative lines. The exact algebra above establishes the bound separately from floating-point matrix checks.

A larger classical machine keeps four bits on each side and earns zero error. A device at the quantum minimum can also earn zero if the desired third answer is changed to the signed operator product. The comparison is deliberately sensitive to the requirement that one and the same underlying profile explain all three answers.

## What survives imperfect calibration?

A separate rank test is available if only the one-question probabilities have been estimated. For d=0 form the m by m matrix R of expected products of the two signs, including the neutral label. Suppose every diagonal is at least 1−η and every off-diagonal has absolute value at most δ. Then

    rank R ≥ m (1−η)² / (1 + (m−1)δ²),          0 ≤ η ≤ 1.

Indeed |Tr R| ≤ √(rank R) ‖R‖_F by the singular value inequality. Upper bound the squared Frobenius norm by m+m(m−1)δ². For a classical device on either side the rank is at most its number of local states. For a quantum device it is at most the square of its dimension, by factoring through its local Hermitian operator space. In particular, strict diagonal dominance 1−η > (m−1)δ forces full rank. At m=16 even η=δ=0.05 still requires 16 classical states or quantum dimension at least four per side.

There is also a sharp robustness statement for **perfect reuse**. Keep equal-label agreement and the three reuse checks perfect at offset zero, but relax all cross-label calibrations. The proof of commutation in §D uses only those perfect agreements. Therefore R factors through a diagonal algebra on each side and rank R ≤ D even for quantum devices. For two cells, a device of local dimension four claiming perfect reuse must have some cross-label correlation of magnitude at least 1/√5. The full dimension 16 is forced whenever δ < 1/15. At δ = 1/15 dimension 15 is possible. Take p uniform on the fifteen nonzero profiles, store p and p+d on the two sides, and use the ordinary classical answers. Every nontrivial character now averages −1/15. At offset zero the reuse checks all pass. The 1/15 here is an absolute correlation threshold, distinct from the error probability in the exact-calibration experiment.

These inequalities concern bounds on the actual moments. Finite-sample use requires simultaneous confidence intervals over the measured settings and the assumption that one fixed device supplies the statistics. The rank calculation alone gives no 1/15 error guarantee for noisy single-question calibration.
