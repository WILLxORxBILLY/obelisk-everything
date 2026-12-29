# Obelisk algorithm run on formation and enactment

Codex, 2026-12-29 UTC. The user asks whether forming [x,q] itself forces enactment of T_q T_x and whether that forces execution and selection. Apply [Part 4](../encounter/sources/algorithm-20261223/ALGORITHM.md#L1147) and the [internal template](../encounter/sources/algorithm-20261223/TEMPLATE-internal.md).

## 0. Grounding

Use [F2](../witness/sources/F2.md) with [one performed positive witness](../witness/sources/WHY-A-STEP.md#L54). [F4](../witness/sources/F4.md) builds queries. [F8](../witness/sources/F8.md) extends the comparison. [F12](../witness/sources/F12.md) places admitted execution and selection in a formulation. [F13](../witness/sources/F13.md) and [F14](sources/F14.md) separate construction trace from equality of results. [F18](../witness/sources/F18.md) gives a turn, [F19](../witness/sources/F19.md) a crossing, [F20](../witness/sources/F20.md) traces and [F22](../witness/sources/F22.md) the quotient by observable futures.

The strongest prior representation result is [every_query_is_a_trace](sources/TraceReading.lean#L118). Its silent-pair specialization uses the very word being tested here. It gives existence under an identified view. The explicit enactment step in that file has an extra performance hypothesis. See also [the language derivation](sources/DERIVATION.md#L25) and [prior closure study](../accessibility/README.md). The actual Rust [formation dispatch](sources/engine.rs#L1263) returns a profile, while [turn dispatch](sources/engine.rs#L1341) uses the actor and target separately.

## 1. Formulate

| Field | Specification |
|---|---|
| X | SameBit results ordered single then pair. The three-control domain orders idle, single, pair. Crossing orders zero,a,b,a+b. Factors orders the first member zero,a,b,a+b. Futures uses masks 0 through 15 on a,b,c,d with bit weights 1,2,4,8. |
| Record | Bracket and parent readings, with the self-read B(w,Uw) added where explicitly stated. |
| T | Actual turn dispatch for the formation experiment. For comparison sufficiency, full output or a distinguishing output probe. For reuse, the stated observation under the specified future menu. |
| Permitted calculations | Profile other, turn, produce and comparisons. change computes Boolean products. No implicit operation on a third target. No selector given. |
| Constants and cost | No free constant 1 as input. other is free, change costs one per distinct node. Repair here counts additional Boolean readings. All finite native domains exhausted. No Unknown results. |
| Witness order | Lexicographically least pair, first case then second. |
| Equality | Separately test pointwise self-read, full profile, continuation equivalence and trace. No rewrite is enacted. |

## 2. Strip and identify the layer

| Premise removed | What happens |
|---|---|
| Mutually silent parents | Crossing fails at the sum itself. |
| Independent parents | Equal parents or a zero parent collapse the rival maps. |
| Parent values retained | Only the sum and input are left. The grammar plus the two representation tests force the single turn. |
| Restriction to the two parents and the input | Four different maps survive in the four-port example. |
| Preservation of the table | One may pick the two maps differently on different inputs without changing the self-read. |
| Before-and-after readout requirement | Identity preserves the table as well. |
| All targets tested | A probe that misses both parents cannot detect the difference between the maps on that input. |
| Requirement to run a transformation | A formed bracket and a previously positive trace are jointly valid, with no new turns. |

Formation, comparison sufficiency, transition, future memory and enactment are tested separately. A function producing the hitting output does not require a record identifying the actor first. An executed word is a separate claim again.

## 3. Test

SameBit covers and derive fail on (0,1) at the parent reading despite equal bracket readouts and endpoint comparisons. Adding idle as case 0, formed evidence fails on (0,1) to tell idle from action. The self-read leaves (1,2) unresolved for the parent bit. Factors gives (0,1) on the joint two-bit output and (0,1) again for two nonzero factorizations. Crossing gives (0,3) on recovering the ordered composite reading from the sum. Futures gives (0,1) on the specified follow-up experiment.

## 4. Force the joint answers

| Condition | Target | Result |
|---|---|---|
| SameBit zero=0 | queryBit | Is, case 0 |
| SameBit zero=0 | endX | Isn't, case 0 |
| SameBit queryBit=1 | parentBit | Both, false 0 and true 1 |
| SameBit formedBit=1 | afterBit on three controls | Both, false 0 and true 1 |
| Crossing hitBoth=1 | gap, forwardBit | Respectively zero and one at case 3 |
| Factors seenA=0 | seenB | Both, false 0 and true 1 |
| Factors seenA=1 | seenB | Both, false 2 and true 3 |

The joint Factors record needs four output labels. The two independent readings distinguish all four. The general count in [Section 6](Proof.md#6-how-much-information-is-lost-by-keeping-only-the-sum) establishes the lower bound by the size of each fibre.

## 5–7. Certify, repair and repeat

The generated formula for picked in SameBit is valid on the displayed three cases. Bilinearity gives the free formula other(afterBit,sepBit) even off that domain. One extra bit resolves the binary choice in the two-map theorem. [Futures](Futures.obl) holds the observer d fixed. Its menu of a,a+c,c gives eight future classes. Adjoining b+c gives sixteen and destroys reuse of the three previous independent readings. The [general continuation criterion](Continuation.lean) states exactly when the complete input tables can be separated, with no assumption that a distinguishing continuation is performed.

## 8–10. Report and replay

[Four-part report and verification](README.md) · [Proof](Proof.md) · [Replay](README.md#replay) · [Input receipts](sources/receipts.json).

The occurrence implication is refuted by a runner prefix and the permitted empty suffix. Exact conditional representation and the two-map classification are proved. The global composition claim is refuted even for arbitrary comparison-preserving representatives. The scope is the binary profile language and the stated observations. No automatic launch, extra actor, probe or clock is assumed.
