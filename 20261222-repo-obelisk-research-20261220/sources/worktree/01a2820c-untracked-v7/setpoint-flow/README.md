# What makes the boundary return?

**The two setpoint maps already specify a signed change. A single common inventory can force the opposite field to participate. A single comparison that must generate the signed boundary algebra can force an exact period. These are different reasons to come back.**

[Run the interactive experiment](index.html) · [See which record can escape](index.html#environment) · [Read the checks](Checks.md)

## From the two fields to a possible motion

At one meridian choose marks A=¼ and B=¾. The exterior point (¾,θ,¾) projects to A and B, in that order. The interior point (¼,θ,¼) projects to B and A. Put a signed copy on each projection and subtract. The exterior contributes B−A and the interior contributes A−B. These changes are intrinsic to the two maps once signed counts are allowed. Repeating one of the changes alone gives linear accumulation. There is no oscillation in that calculation.

What if a boundary mark has **one inventory whichever field supplies its role**? On the consecutive gaps, equality of the two projected totals forces equal weight on the two lifts of every gap. It even works without a time order. A different menu can have a loop, where three entries A→B→C→A balance without any one of the three being reversed. The exact criterion for mandatory pairwise matching for every table is that the menu has no cycle.

If each use *moves* one conserved unit, and just one unit exists on one gap, A→B leaves only B available to supply a next event. The next event must be B→A. Waiting is feasible forever. The earlier [return question](../boundary-return/Activation.md) asked for closure. Here balance or finite capacity supplies an independent reason for compensation. [Read the proof and the scope of the signed action.](Boundary.md)

## A period without a demand for closure

There is a second route. Assemble m gaps, one binary side per gap. Use the native sign of a side and the permutation exchanging its two lifts. Take a fixed reference at the end and ask one question, the side of the first gap. Require that repeatedly changing **this one question in the same way** can generate all signed comparisons and exchanges by products and linear combinations.

In the local signed-word model the shortest substitution needs 2m−1 turns. Any order of these turns, repeated unchanged, works. Even longer generating words have the same period. The first 2m questions anticommute. Their signs all reverse at 2m, and the entire algebra returns at 4m. For three gaps one allowed orbit is

    Z₁ → Y₁ → X₁Z₂ → X₁Y₂ → X₁X₂Z₃ → X₁X₂Y₃ → −Z₁.

Every one of its 64 subset products is a different operator direction. Six expectation values alone do not specify a general state. Exact delayed access to the first t distinct questions needs ⌊t/2⌋ coherent qubits with classical storage available. No Hamiltonian or external return call enters this proof. It uses a finite menu, the signed representation, a reference, the allowable local axes and a generation criterion. [Read how the turns are selected and why a tilted turn can avoid exact recurrence.](Generator.md)

## What a classical record costs

Take away the local generators. Start with an arbitrary fixed quantum channel on m qubits, one sharp end question A and the simultaneous exchange J. Require field-relabeling symmetry. At lags 1 through 2m−1 suppose the delayed questions are still sharp and nonconstant but give no distinction between any preparations certain of A. Even the common answer probabilities are initially unknown.

The early answers must be 50–50. There is exactly one remaining parameter in the map on that question frame, the retained sign λ defined by T(J)=λJ. For L=2m,

    Tᴸ(A) = −λ A.
    Tᴸ(product of k different questions) = (−λ)ᵏ times that product.

Preserve J and the answer has to reverse. Erase J and all input dependence disappears by L steps. The only one-step input statistic an extra classical record can reveal is the sign R=−iAJ. For equally likely definite signs, the best possible guess from the environment succeeds with probability (1+√(1−λ²))/2. That is a limit on what could escape even if the environment is never read.

For the same device with three gaps, λ=7/25 gives **98% success** for the best record of R and **64% reversal** of the first comparison six steps later. These refer to separate preparations. The far comparison involves five factors. Its response retains only (7/25)⁵ of the original contrast. [Channel theorem](Channel.md) · [Finite-error estimate](Stability.md)

## What a laboratory could distinguish

Use three qubits with the leftmost native word bit at index zero. In the observable picture conjugate by the product of the five positive turns at X₁, Z₁Z₂, X₂, Z₂Z₃, X₃ in written matrix order, rightmost first. Use the adjoint in the state picture. To vary retention, precede the state update by a random Y₁X₂X₃ conjugation with probability (1−λ)/2. Prepare |000⟩ afresh for each lag, use no intermediate projective measurement, and measure one end at that lag.

| Retained J | Left + at lags 1–5 | Left + at 6 | Left + at 12 | Right + at 6 |
|---|---:|---:|---:|---:|
| 1 | ½ | 0 | 1 | 0 |
| 7/25 | ½ | 9/25 | 337/625 | 4874409/9765625 |
| 0 | ½ | ½ | ½ | ½ |
| −1 | ½ | 1 | 1 | 1 |

An ignored sharp read of the left side after every coherent step gives ½ at all the tested positive lags. To test the record bound use the coherent flag implementation in [section 6](Channel.md#6-which-classical-record-can-survive), with the two opposite R eigenstates proportional to |000⟩ ± i|111⟩. A randomizer which stores just its chosen branch need not expose all the available information.

The endpoint series by itself is reproducible by a classical device. In the perfect case exactly 12 hidden states are required for the two initial signs under a fixed transition and fixed readout. To test the stronger channel inference one must verify sharpness and loss on the full definite input subspaces, control the dimension and check the field symmetry. [Classical realization and lower bound](Classical.md)

## Can a step be divided?

When |λ|<1, each use removes one binary direction from the algebra that can still pass through sharply. **There is no quantum channel S on the same system with S²=T**, or with any higher integer power equal to T. The proof holds for arbitrary candidate roots. In contrast, the map seen after 2m steps always has roots of every order. This is an intrinsic difference between the individual update and a coarser observation of the same process. Different substeps, or a separate initialized clock, can still implement the update. [Proof and exact checks](Resolution.md)

There is also an intrinsic **count**. Suppose 0<|λ|<1 and the observed channel is k repeated uses with 1≤k<2m. The largest number of equal quantum steps on this system that could produce it is **exactly k**. The algebra transmitted sharply loses one binary direction per step. In the three-gap example an eight-dimensional surviving algebra means three uses. At six uses the map admits equal subdivisions of every order. This result uses the entire map. The first five single-endpoint probabilities alone are identical.

## The clock can become unreadable

[Compare 15, 17 and 18 uses](index.html#age). In the partially retaining model, if the observed map lies between completed passes, the singular values alone reveal the number of uses **and** the retention magnitude. After 15 uses of the example device, three directions have magnitude 49/625 and three have 343/15625. Their ratio reveals 7/25. Three directions have crossed twice and three have crossed three times, which adds up to 15. At 18 the count becomes ambiguous even with the entire map. Six uses with retention (7/25)³ give exactly the same result. [Proof for all sizes](Age.md) · [Native check](ages_native.txt)

The **update itself** is identifiable from the whole observed map exactly when the number of uses and the number of directions are coprime. At 15, at least four different updates fit. At 17, the underlying update is fixed. At 18, even if told the true count, at least 32 different updates fit. These are different actions in fixed laboratory coordinates. [Proof](Age.md#can-the-single-update-itself-be-recovered) · [Checks](recover.txt)

## Where time first enters

The two fields and the boundary identify the possibilities. The dualities emerge. The signed maps give an algebraic iteration parameter. A shared inventory can require a matching contribution. A reusable operation with sufficient reach can have an unavoidable sign and period. The two-field premise alone admits an idle realization with precisely the same static data. Neither occurrence, time orientation nor a conversion from steps to seconds follows. The transfer and question experiments are separate readings of that boundary. No identification of their clocks is assumed.

This is a standalone research study. General arguments are written deductions. Specific algebraic steps are checked in [Lean](Flow.lean). [Native receipts](receipts/) and [independent calculations](checks.txt) test finite cases. No experimental measurement, priority claim or change to the guarded registry is implied.
