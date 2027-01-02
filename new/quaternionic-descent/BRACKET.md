# An optimal physical intervention for three control algebras

One carrier, one calibrated path, three possible laboratory control rules. The **optimal worst-case probability that a process of zero joint fidelity passes** the following single endpoint test is

| Allowed unitary at each private gap on the 32-level port | Optimal false pass | Grade turns sufficient and necessary in the worst case |
|---|---:|---:|
| Real orthogonal O(32) | 1/496 | 9 |
| Quaternionic unitary Sp(16), represented on the same complex port | 1/495 | 9 |
| General U(32) | 1/1023 | 9 |

Sp(16) is compact, on 16 quaternionic coordinates. The optimization permits arbitrary distributions on the indicated group. The depth claim prices grade-changing transvections in the corresponding native pulse implementation, with separate mask costs. There are at least two slots. The actual apparatus and target unitaries may be complex, with arbitrary finite quantum memory. Only the *intervention group* varies. Hold the Bell preparation, endpoint projector and exposed port fixed. Inferring a microscopic field from the numbers would require extra premises.

## 1. A proof that works between arbitrary operations

Use the [terminal experiment](CONTINUITY.md) in dimension d. At each of the n−1 exposed gaps independently insert a private uniform grade mask followed by a rotation word sending each basis matrix Jₓ to a scalar times J_{O x} under conjugation. Mask and word are independent. Store the other half of a maximally entangled input outside the device. Read just the terminal projection on the ideal Bell state for the chosen sequence, **including the particular interventions**. Equivalently apply the entrywise conjugate of the ideal unitary on the stored half and test for the original Bell state. No challenge may be transmitted to the device except through its exposed carrier. Include histories and discarded environments in the slot isometries Vⱼ. The device can carry its own memory around every intervention.

Let p be mean acceptance. Set τ=tr_system/d, Aⱼ=τ[(Uⱼ†⊗I)Vⱼ] and ξⱼ=Aⱼξⱼ₋₁ with ξ₀ normalized initial memory. Then F=‖ξₙ‖² is the success probability on separate Bell inputs and ideal projections at all slots, the joint process fidelity. Write κ=max_{x≠0,y} Pr[Ox=y]. **For arbitrary targets** Uⱼ, even when conjugation disperses a grade over many labels,

    F ≤ p ≤ F + κ(1−F).

**Proof by the first discrepancy.** Starting with the ideal prefix, decompose the next output relative to the ideal slot, with memory ξⱼ₋₁, into Jₓ Uⱼ with vector coefficients mₓ. The identity coefficient is ξⱼ. The total mass of the remaining coefficients is ‖ξⱼ₋₁‖²−‖ξⱼ‖². The gap multiplies each term relative to the ideal by a character of its independent mask, times a phase independent of that mask, and changes x to Ox. The ideal prefix including the gap cancels on the right inside the normalized endpoint trace. Distinct characters therefore kill every cross term, including with the still perfect prefix. If there is no next gap only x=0 passes.

For nonzero x, condition on the remaining interventions. Treat the entire future actual process as one isometry T and the entire future ideal as one unitary L. At residual grade y the endpoint success amplitude in memory is

    K_y mₓ,      K_y=τ[(L† ⊗ I) T (J_y ⊗ I)].

The normalized trace is cyclic in scalar system factors. Parseval in the orthonormal unitary basis gives Σ_y K_y†K_y=I by taking the normalized system trace of T†T. Averaging the unknown image y of x contributes at most κ‖mₓ‖², regardless of what the future apparatus does. Recurse on the zero coefficient alone. The nonnegative terms account for at most κ times the telescoping losses. The never-deviating term contributes exactly F. No Clifford promise is needed on the Uⱼ. In particular a route-controlled positive pulse generally fails that promise. ∎

Insert Jₓ immediately after one target and J_y† immediately before the next, taking a most probable transition. The process has F=0 and passes exactly on Ox=y. Mix with an ideal flag for equality at every F. A terminal grade error attains the lower bound. The proof of [the reuse bound](CONTINUITY.md#5-why-this-controls-reuse-beyond-the-scored-runs) gives trace distance ≤√(dn(1−p)/(1−κ)) for any strategy on these same slots, including changes of route, with fixed device and initialization. A device switching behavior on future runs need not obey it.

## 2. The extra relation that changes the answer

Keep the original Jₓ on four data wires. Adjoin a path bit. Write grades as (x,b,c), integer x+256b+512c. The two new directions hit one another and are silent against the original eight. This is the common polar reading

    B₁₀(g,h)=B(x,y)+bc′+cb′.

Here and below bits add mod two. On the complexification of this **same** port use these two ordered sections

    real           J⁺_g = Xᵇ Zᶜ ⊗ Jₓ,           q⁺=q(x)+bc,
    quaternionic   J⁻_g = (iX)ᵇ (iZ)ᶜ ⊗ Jₓ,     q⁻=q(x)+bc+b+c.

The two new axes have square +I in the first section and −I in the second. Both are orthonormal unitary error bases under complex normalized trace. Since the old real span is M₁₆(ℝ), the first real span is M₃₂(ℝ). In the second the two new commuting-with-data generators anticommute with one another and square to minus. They generate ℍ exactly. The full real span is M₁₆(ℍ) by tensor product and independence. Equivalently the first commutes with complex conjugation K, the second with (XZ⊗I)K of square −I. Equality with the respective commuting algebras follows by dimension or the two-by-two block equation. Its unitary group is Sp(16). Allowing arbitrary complex scalars gives M₃₂(ℂ) in either case.

**Forcing test.** If the two path lifts are required to centralize the original full real algebra, anticommute, and have both signed squares −I, their real unital image necessarily contains a faithful copy of ℍ by simplicity. Together with that real matrix algebra they force the full quaternionic factor just described. If both squares are +I they instead force M₂(ℝ) in that role. Without the square information the actual polar table admits both. In fact the two sections even agree as channels at every individual grade. The pulse (I+J)/√2 depends on the lift and requires a skew unitary J. Physical access to those pulses, or to coherent signed squares, distinguishes the proposed controls. No scalar-field conclusion follows from uncalibrated conjugation data alone. In particular the second path pair is an added physical supply. It does not turn any original q-type mark into a measured parity.

For unrestricted complex control take J⁺ and use the skew representative J⁺_g if q⁺=1, iJ⁺_g otherwise, for each nonzero g. In all cases conjugation by a pulse gives the same native grade rule t_a(x)=x+B₁₀(a,x)a. It preserves the relevant q precisely for charged actors. The unrestricted rule can cross its two classes.

## 3. Lower bounds for all interventions

For any distribution of private gap unitaries W, insert a traceless grade x and a correction y at a single gap as above. The pass probability is the mean squared coefficient

    E |τ(J_y† W Jₓ W†)|².

It is unaffected by any other gaps. Conjugation preserves the traceless subspace. For unrestricted control all 1023 coefficient squares sum to one. For real control take x skew. The conjugate is skew real and the 496 corresponding coordinates suffice. For quaternionic control take x traceless self-adjoint in M₁₆(ℍ). The conjugate stays there and the 495 coordinates suffice. These counts follow directly from q⁺ and q⁻. Thus some fixed correction achieves at least the reciprocal shown in the table, even against continuous distributions and correlated choices across gaps. The argument works up to an overall scalar on W. It is a minimax statement for this Bell experiment.

## 4. Achieving the bounds on native words

The two added positive *seed actors* for the real run are 768 and 257. For the quaternionic run take 262 and 518. Run produce on hits against these ten directions, retaining new readings. The [original Rust algorithm](NATIVE.md) compiles the full reversible action on all 1024 cases, completing the silent grade domain by other. The [real](bracket.obl) and [quaternionic](fields.obl) programs produce precisely the 496 and 528 charged actors respectively, as verified by [bracket.py](bracket.py) and [fields.py](fields.py). The programs certify the comparison and reversible geometry. The ordered sections and the laboratory identification are additional. A seed span of rank below ten leaves a nonzero perpendicular offset fixed by every generated turn. Grade masks change it only by an invisible scalar. Two added independent directions are necessary in this seed model. Real operations on path and data separately also leave XZ⊗I fixed up to sign. A genuinely coupled intervention is needed.

Choose these chronological lists, with a fair coin between rows in each of the first two groups. Relabel every actor of a chosen list by **one common uniform** q-isometry in that group, or by a uniform symplectic map in the last group. The relabeling is classical. Before the list use the independent ten-bit mask. Every mask needs at most four positive pulses since pair sums of charged actors cover all grades and a pulse squared gives its grade, up to scalar.

| Group | Chronological native masks | Fixed charged, singular | Hit charged, singular |
|---|---|---:|---:|
| Real | 927 332 684 990 969 283 793 651 76 | 1, 0 | 240, 272 |
| Real | 838 309 488 675 523 788 192 304 | 1, 2 | 240, 240 |
| Quaternionic | 243 181 5 178 208 753 78 617 | 2, 1 | 256, 256 |
| Quaternionic | 990 479 843 495 875 355 777 503 754 | 0, 1 | 288, 256 |
| Complex | 109 497 350 154 1005 579 122 987 550 | 1 overall | 512 overall |

Exclude zero. On ordered pairs within each type the orbits are equality, hit and distinct silence. For the first two groups the native traversal checks all such pairs under just the ten generators. For unrestricted symplectic maps this follows by extending the pair to symplectic frames. For a silent independent pair first choose duals by nondegeneracy and adjust one by a primal vector to make the duals silent. Hit pairs already form a hyperbolic plane. Complete in the perpendicular. Thus a conjugated word has a uniform coefficient on each pair orbit. For a sector of size m and hit degree h, the mean fixed and hit counts in the table are 1 and h. The third count is m−1−h. Dividing each count by its pair-orbit size m times the corresponding degree gives exactly 1/m on **every** image. This proves attainment by §1.

For sampling, use the ordered hyperbolic pairs (6,33),(9,18),(105,106),(151,255) from [calibration](calibration.py), then (256,512). Choose the image of each pair uniformly in the remaining complement, first a nonzero vector of the required type, then a hitting partner of that type. For q⁻ the last pair is anisotropic. Splitting off each plane leaves the prescribed type by multiplicativity of the quadratic Gauss sum. Thus completion counts at each depth are constant. In the symplectic case forget types entirely. The samplers check the counts and the extended actions.

Every k-turn word fixes the perpendicular of its span. At k≤8 this gives ≥3 fixed nonzero grades, forcing some diagonal probability ≥3/1023, larger than any optimum. In the real and quaternionic uniform designs the expected fixed count is two. Since each word fixes at least 19−2k nonzero grades, 8.5 expected turns is also optimal for exact uniformity on both sectors. In the complex case the same argument gives nine. All costs exclude physical routing, mask sampling and readout. Sampled conjugators need no on-device implementation.

## 5. What an experimental number would locate

With targets I,G,I and distinct calibrated physical gaps bracketing the site, F=1 forces the first isometry to deliver the actual input there with a fixed memory. On that memory the next isometry acts as G on every state and the final one delivers the result. Use G=diag(I,±Rₐ) or G=diag(I,−I). A wrong relative sign at the middle slot gives F=0 if its action there on the reached zero-prefix memory is the opposite controlled gate times a fixed memory output. An idle middle when a conditional central minus is required has the same bound. The real design therefore permits p≤1/496 in these nulls, even if the surrounding apparatus tries to compensate. Uniform scalar changes on the entire port remain invisible. A direct route Z at the specified site *is* the requested conditional minus channel. Use [separate internal cuts](BALANCED.md) to test its proposed origin.

For the real design one can also bound the state at any exposed gap by aligning the ideal prefix on the isolated reference as in [Continuity §4](CONTINUITY.md). With Bell mass a, antisymmetric mass c and remaining mass s one has

    p ≤ a + c/496 + s/527.

Apply the suffix proof at this cut, dephasing all preceding discrepancies as a single input. The upper bounds for a replacement carrier, real separability and complex separability respectively are **3/1024, 9/272, 559/16864**. They are sharp. Extend the extremizing four commuting masks in Continuity by 256 for the path. The resulting five independent generators still have rank-one common eigenprojections, now in dimension 32. Use uniform grade and inverse around the gap or the indicated dephasing subgroups. The same argument gives 2/1024 for full replacement with the unrestricted complex design.

[The ten-wire implementation](ROUTE.md) gives a sharper distinction for retained versus escaped route records and solves a separate setting-leak problem. Run the finite replay with

~~~sh
python3 -B bracket.py "$OBELISK_LANG"
python3 -B fields.py "$OBELISK_LANG"
lean Bracket.lean
python3 -B route.py
~~~

The ten-wire circuits implement the real design. The two other samplers and native transition checks are logical schedules. No device or physical process was probed.
