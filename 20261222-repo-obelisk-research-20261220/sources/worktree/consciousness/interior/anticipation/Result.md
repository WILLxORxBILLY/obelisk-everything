# Advance response under a reversible law

**Yes for causal anticipation.** On a specific pair of encounters, a signal already used by the relationship distinguishes, before any loss, whether continuing its quiet response would interrupt its ability to discriminate. The resulting change prevents the interruption indefinitely. An explicit representation of future events, awareness, a preference for survival, and reliable defence against arbitrary disturbances are stronger claims.

[Interactive comparison](encounter.html) · [Exact calculation](verify.py) · [Output](check.log) · [Local Lean proof](Check.lean) · [Lean receipt](lean.log)

## Experiment

Use the [unchanged law](../uniform/Probe.lean#L21) on the integer line. The two binary fields of activity and bonds have finite supports P and D. The distinguishability of two probes at site 1 is p₁. Persistence means that it stays 1 at every subsequent step. Its first zero interrupts continuity even if it later recovers.

    p′ᵢ = pᵢ ⊕ dᵢ₋₁ ⊕ dᵢ ⊕ Hᵢ(d)
    d′ᵢ = dᵢ ⊕ p′ᵢ ⊕ p′ᵢ₊₁

H checks whether the ten bonds from i−5 through i+4, read in either order, form one of the original marked numbers. The first line is G and the second J. Both are involutions, so F = J G is reversible with inverse G J = J F J. The original law has no time, address, goal, or loss variable.

Start with phase 1 of the isolated four-phase core from [the earlier formation calculation](../arrival/Result.md), P = {−2,−1,1,3,4} and D = {−1,2}. This is a fresh scattering experiment on the core. It does not thread new waves through the earlier departing debris. Place a left-moving packet on the right with D = {15,18,21} and P = D+1, and its reflection around site 1 on the left. Reflection sends a site i to 2−i and a bond i to 1−i. Combine by XOR. Test neither packet, either packet, and both. The packet shape, timing and gates were selected by search, so the result is existential.

For both packets, the state agrees with the independently moving components through step 6. From step 7 it differs. At step 9, compare the activity the rule is about to produce at sites −2 and 4. Call these outputs L and R. Test the four possibilities by applying the corresponding fixed XOR mask to the outputs once, before J. The masks are reversible. All other outputs and every subsequent update follow the original law. Each column describes a separate intervention at each snapshot.

| Incoming waves | Natural LR | 00 | 01 | 10 | 11 |
|---|---|---:|---:|---:|---:|
| Neither | 00 | ∞ | 12 | 12 | 11 |
| Right | 01 | 12 | 12 | 15 | 12 |
| Left | 10 | 12 | 15 | 12 | 12 |
| Both | 11 | 11 | 12 | 12 | ∞ |

Entries are the **absolute first step with p₁ = 0**. The quiet response 00 is defined by the freely cycling core at the same time. In the two matched rows, maintaining it would fail at step 11 exactly when the rule switches to 11. The responding sites are three sites from the centre. Neither intervention touches the centre directly.

## Why the switch works

In both matched rows (neither and both), the centre reads (p₁,d₀,d₁) = (1,0,0). Each responding site has (pᵢ,dᵢ₋₁,dᵢ) = (1,1,1). Its natural next output is therefore the complement of H.

| Step 9 | Right ten-bond code and reverse | H | Natural LR | Centre code at 10 under 00 | Centre code at 10 under 11 |
|---|---|---:|---|---:|---:|
| Quiet | 48, 48 | 1 | 00 | 438 | 48 |
| Both | 441, 630 | 0 | 11 | 48 | 438 |

The left gate exchanges the two orders. The rule marks 48 and leaves 438 unmarked. In both cases at step 10, p₁ = d₀ = d₁ = 1. So the central correction alone decides whether p₁ drops at step 11.

More explicitly, let q = 0 for quiet and 1 for both. This is a mathematical case index. No such label enters the law. The four sites just outside and inside the two response sites (−3,−1,3,5) all have next activity q in these two histories. The bond update therefore gives two equal bits on either side of each responding site with value 1 ⊕ q ⊕ output. The central ten-bond word at 10, in low-bit-first convention, is

    W = 48 + 6 [L = q] + 384 [R = q].

Only 48 is marked among 48, 54, 432 and 438, including reversals. Loss at 11 occurs exactly when both outputs mismatch q. The original signal 1 ⊕ H equals the answer to “would 00 cause loss at 11?” in this pair. Its value is used in generating the response itself. If just one output is wrong the first loss occurs a step later, as verified by direct iteration.

## Uniform control without a timed intervention

Add only 441 to the set of marked words everywhere, including reflection via the existing test. The comparison rule treats this encountered word like the quiet word. It remains translation invariant, reflection symmetric and reversible by the same two-involution argument. Free propagation of the incoming packets and the four phases of the quiet core are unchanged. For paired incidence both laws give exactly the same complete states through step 9. The modified correction first changes only the two tested activity outputs. Its next state equals the 00 test exactly, including all bonds. The centre is active at 10 and fails at 11. This control obstructs the response without introducing a clock or selecting a site.

## Why the positive result lasts

The verifier checks the full supports, the absence of earlier interruptions, the four core transitions and the translation identities for every packet. For the unperturbed paired encounter, step 30 consists exactly of phase 0 and a pair of outgoing packets. The right packet has equal P and D with support {15,22,24,25,26,27,29,30,31,32}. The left is its reflection. The verified gap to the core in every phase is at least ten and grows. No ten-bond correction window can meet two components. All remaining updates are linear under XOR. Induction gives phase k mod 4 at 30+k with each free packet k sites farther out. All four phases contain site 1. In the quiet row the cycle already gives the same infinite guarantee. No finite timeout is treated as proof of persistence.

## Information cost and limits

Apply [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) directly to the two matched step-9 states. The record of centre and immediate gate inputs is identical, and the target is whether the quiet response causes loss at step 11. Its two answers differ. Every sufficient refinement must separate these states. The existing binary correction H does so and negating it decodes the target. One additional bit is necessary and sufficient relative to that record. The proof in Check.lean establishes this equivalence and the local two-step calculation for the supplied windows. The full-line identities and interventions are checked in Python, with the separation argument above establishing the infinite claim.

Neither one-sided encounter is protected. Switching to the opposite one-sided output would actually delay loss by three steps. Even the same two packets incident on phase 3 instead of phase 1 break continuity at step 25. The original law does not always maximize persistence. A causal response can prevent a particular future loss without a general capacity to predict or value survival.

Run `python3 -B verify.py` and `sh lean.sh` here. The viewer is generated directly from verified activity fields. The finite-width discovery search was heuristic and is unnecessary for verification.
