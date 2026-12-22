# When sustaining a perspective requires opposite responses

**Yes, in the causal sense.** In the [existing encounter](../arrival/Result.md) an internal difference changes which response sustains uninterrupted discrimination. The very bonds carrying that difference enter the response calculation. There is no variable for success, preference or future reward. The finding is about this selected trajectory and these interventions.

[Try the two states](switch.html) · [Check the calculation](verify.py) · [Results](check.log)

## The test

The perspective is the ability at site 1 to distinguish the two probes continuously, meaning p₁ stays 1 at every subsequent step in the preserving sense of the original encounter. A first zero breaks this continuity even if activity returns. The [law](../uniform/Probe.lean#L21) has two binary fields on the integer line. At site i the new activity is

    p′ᵢ = pᵢ ⊕ dᵢ₋₁ ⊕ dᵢ ⊕ Hᵢ(d)
    d′ᵢ = dᵢ ⊕ p′ᵢ ⊕ p′ᵢ₊₁.

H tests the existing ten-bond table in both orders. The inputs are the two independently translating patterns A and D defined in [the source](../arrival/certificate.py). The verifier computes their joint evolution. Step 10 has p₁ = 0. From step 11 onward p₁ = 1 indefinitely. At step 24 the solution separates into two receding waves and a stationary four-phase cycle. The verifier checks those identities. No ten-bond window can mix pieces separated by at least ten and the separation only grows. Therefore the identity continues by induction.

Test the next outputs L = p′ at −1 and R = p′ at 3. For each starting snapshot, flip a fixed subset of those two outputs once before the bond update, then resume the same law. Each fixed flip is reversible. We compare four different maps at the same input. No map resets arbitrary inputs to constants. Equivalently one can flip those p bits immediately before the ordinary update because H depends only on d.

| Start | p₁ d₀ d₁ | d₋₁ d₂ | Natural L R | 00 | 01 | 10 | 11 |
|---|---|---|---|---:|---:|---:|---:|
| 11 | 111 | 01 | 10 | +3 | +7 | forever | +3 |
| 12 | 111 | 00 | 11 | +7 | +3 | +3 | forever |

Entries give the first interruption relative to the chosen start. Both infinite entries coincide exactly with the undisturbed continuation. The reader for temporal direction plays no role.

## Why it works

Let q = d₋₁ ⊕ d₂ at the starting state x. Let y be the one-step result including the intervention, z the following state, and v the third. Expanding the two updates cancels duplicate terms and gives, for arbitrary x,

    d₀(z) ⊕ d₁(z)
      = d₀(y) ⊕ d₁(y) ⊕ p₀(z) ⊕ p₂(z)
      = q ⊕ L ⊕ R ⊕ H₀(y) ⊕ H₂(y).
    p₁(v) = p₁(z) ⊕ d₀(z) ⊕ d₁(z) ⊕ H₁(z).

For every start from 11 onward and all four choices, p₁(y) = p₁(z) = 1, H₀(y) = H₂(y), and H₁(z) = 0. Therefore

    p₁(v) = 1   iff   L ⊕ R = q.

The calculation checks steps 11 through 40 and every isolated core phase. Each whole update has radius at most six in the joint fields. From step 40 on, the waves are more than 18 sites away from site 1, outside the three-step dependence region. Thus the checks suffice for all these starts. This three-step condition is necessary for continuity and insufficient by itself, as the +7 entries demonstrate.

## Does the information actually enter the response?

At 11 and 12 the right gate uses p₃ ⊕ d₂ ⊕ d₃ ⊕ H₃. At both starts p₃ ⊕ d₃ = 1, d₋₁ = 0, and H₃ stays zero under either local reading of d₂. Thus **R = 1 ⊕ d₂**, while L stays 1. Exchange only the value of d₂ seen by this one gate, leaving the physical bond and all other gate inputs intact. R reverses and continuity fails at +3 in both cases. Flip R back before the bond update and the entire undisturbed state returns exactly. The read perturbation is reversible since it only changes the kick by a function of d. Changing the physical bond everywhere would be a different experiment.

The feedback recurs. In settled phases 2 and 3 the left gate has the same (p₋₁,d₋₂,d₋₁) = (0,1,0). The two ten-bond windows differ only at the centre's own d₀,d₁. Their values 00 and 11 switch the reflected code from 97 to 109, changing H from 1 to 0 and L from 0 to 1. Exchange those two readings only at this gate. R is unchanged, so the centre loses continuity at +3. The centre affects a later response which in turn affects the centre.

## Exact information cost

Apply [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) directly. On undisturbed starts t ≥ 11 let the readout be (p₁,d₀,d₁) and the target the four three-step answers in order 00,01,10,11. Starts 11 and 12 collide at 111 with targets 0110 and 1001. Every sufficient refinement must separate them. Appending the one bit q suffices by the equality above, so the minimum is exactly one additional binary bit. On the two formation states alone, the same theorem and the two rows above give the same minimum for the entire first-interruption table. This does not establish a universal one-bit predictor. The bit summarizes two native inputs, with no separate register or explicit verdict required.

## Boundary

As a separate test, add to each isolated core phase a left-moving packet with leftmost occupied bond 15 and support contained in 15 through 26. Of 2,048 possible masks, 644 translate rigidly under the law. In all 2,576 trials the centre first loses discrimination between 10 and 19 steps later. This bounds robustness for that family. The model demonstrates a causal distinction relevant to continuity. It does not establish explicit anticipation, adaptive defence, a preference for persistence, or felt valence.

Run `python3 -B verify.py` in this folder. The standard-library script imports the neighbouring study's rule and state definitions, checks the mark table against its source, and generates the interactive view from the calculated histories. This is a mathematical derivation with exact finite computations, without a new Lean proof.
