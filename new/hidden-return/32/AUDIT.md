# 32.15 · Independent arithmetic and adversarial controls

![The obstruction ranks.](atlas/04.png)

Python chooses independent coordinates for the range of $Q$ and its conjugate over the split reduction $\omega\mapsto127\bmod1009$. It computes operator coordinates as outer products of a state vector and its conjugate, reducing the two factors separately. The reduction sends $\bar\omega$ to $-127$, not to $127$. Every physical row is Hermitian, so real independence agrees with independence of the complexified rows. Nonzero minors in this reduction certify lower ranks. The panel elimination uses exactly represented integers. A working entry subtracts at most 64 multiples bounded by $1008^2$ before reduction. Even the longer input products have ample binary64 headroom. Division for the floor reduction is exact on multiples and other quotients are separated from integers by at least $1/1009$.

[Rust](checks/direct.rs) uses $\omega\mapsto60\bmod241$, independently enumerates positions, reads only the two seed rows, and works directly on 135-coordinate vectors. After moving by $G$ it swaps $Gz$ back to $z$ using the reflection in $Gz-z$. This gives the plus completion on $H$. It compares the actual two-step ray with the freshly written endpoint, using the independent one-step rows for each continuation. This differs from propagating matrix discrepancies. The results are 459, 2,399 and 2,402 again. Arithmetic overflow checks are on. The upper bound and the phase-pencil proof use the separate Python and written arguments.

<!-- page -->

## 32.16 · What the positive example costs

![A balanced complex example with amplitudes scaled to unit magnitude.](atlas/02.png)

Preparation requires a supplied position address and an exact chart-dependent ray. The 49-level input and 16-label residual use six and four qubits when padded. Report 30's 50-level device also fits six qubits. A literal measure-and-prepare circuit can use 136 private outcomes, the public trit and a temporary sampler for four dependent-on-label coins. The calibrated controller stores 4,860 table entries in a direct implementation, plus a fixed deficit law. It can instead compute the tables from the eight calibrated columns. None of these engineering resources is an authenticated physical acquisition.

[solution.txt](data/solution.txt) starts with one positive denominator and then 135 rows of eight integer numerators. The solver is optional. The replay reconstructs the projection and verifies the entire system, positivity and common margins with integers. To regenerate the certificate use `python3 one.py --solve` with the recorded optional accelerator. The displayed decimals do not enter acceptance.

At input 66 the all-plus prelude $32,8$ reaches 98 then 106. With both reads taken at the last cut, the extrapolated device has joint TV error about $0.0215578$. The first marginal alone has error about $0.0214034$. These illustrate the wrong extended law. The 2,402 rank certificate excludes even a redesigned detector on the family.

<!-- page -->

## 32.17 · Verification scope

[Deletion.lean](proof/Deletion.lean) contains 19 checked statements. They cover same-endpoint agreement, fixed mixtures, pullback through extra processing, an abstract orbit-kernel implication used by the pencil proof, a subspace inclusion implication, dimension arithmetic, parity, field constants and delivery constraints. The orbit lemma takes the eigenvector propagation identity as a hypothesis. The large matrix calculations, representation exclusions, CP construction and complete theorem are written mathematics with computational certificates. They are not fully formalized in Lean.

The archived native interpreter checks 11 judgments and rejects their independent reversals. The alternate evaluator reports 11 evaluated and none skipped. The historical certifier cannot resolve `StandardComplexity`. The raw certificate and expected exit 2 are retained. Removing that one import in a separate copy yields 28 Lean declarations checked with warnings as errors. [Dependency logs](proof/Deletion.log) and [native dependencies](native/Shift.checked.log) delimit the checks. No new axioms, admissions or native-decision shortcuts are used.

[Replay](replay.sh) hashes the inputs, prepares the pinned engine and modules, reruns the preceding core, checks the five exact calculations and Rust, performs Lean and native controls and regenerates the report, five plates and offline atlas. Browser tests cover all 135 inputs with varied phases, every width from 13 to 49, all three layouts and a failing two-turn example. Display controls use rounded arithmetic. Changing phase by dragging is a design comparison, not an extra legal command.

An early fixture reversed the order of two noncommuting endpoint turns. Its direct bit check failed. The corrected order and the rejected reverse appear together in [Shift.obl](native/Shift.obl). A separate display control checks the **joint** discrepancy, since testing the marginal in its place would give the wrong reference value.

<!-- page -->

## 32.18 · What would close the gap

![Two-turn generic exclusion by dimension.](atlas/05.png)

The 13–50 interval at $1/15$ twice is unchanged. There are three important remaining possibilities.

1. A nonprojected write family need not place the identity anywhere in its affine span. The balance test only restricts fixed combinations that exist.
2. Even among balanced deletions, changing the complex vector can change the pencils. For the chosen vector, a gate need not agree with the old action on the 48 common directions. Neither variation is excluded by the two-turn proof.
3. A design in the exceptional rank locus might pass both linear screens. At that point positivity and a common physical first instrument still matter. [Report 31's dual](../31/RELEASE.md) gives the exact conditional feasibility problem after fixing the terminal apparatus.

The new search target at width 49 has $\dim\mathcal D_2\le2288$, strict increases through layer five, and no nonuniform fixed write mixture. These constraints precede channel synthesis. The [handoff](HANDOFF.md) lists the exact data needed to test alternatives.
