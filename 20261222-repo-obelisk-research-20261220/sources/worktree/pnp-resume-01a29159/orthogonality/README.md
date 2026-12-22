# From the signed distinction to the cost of one recovered bit

[December 12](01a26848.md#L137) · [December 13–17](01a26fb9.md#L319) · [December 18](01a288cc.md) · [21 Lean signatures and axiom reports](audit.log)

The strongest connection is literal. The finite circuit objective in PanelCost takes its scores from Asymptotic.E. The proof of zero entropy in PanelEntropy invokes the original Obelisk recovery theorem. Cycle 7 returns from circuit cost to the same language’s escaping pairs and residual entropy. These are dependencies in the proofs.

## 1. Two perpendiculars on the same pair

The first [December 12 assertion](01a26848.md#L137) was “orthogonality is entropy”. For weighted sign records u,v, let q be the weight of disagreement. Then their weighted product average is 1−2q. [RelationalEntropy.signs](../../../obelisk-v7/ObeliskV6/Analysis/Record/Entropy.lean#L16) says the disagreement carries one Shannon bit exactly at zero product average. Both identical and opposite records have zero disagreement entropy. [recover_bits](../../../obelisk-v7/ObeliskV6/Analysis/Record/Entropy.lean#L58) recovers the entropy from an independent self-disagreement rate 2p(1−p). The rate cannot distinguish p from 1−p. Recovering a law up to orientation, its entropy, and the realized bit are three different requests.

By [turn 3790](01a26848.md#L951), the right-hand argument had become a distinction (x,y). The sign vector of a question q on this pair is v=(σq(x),σq(y)). Write c=(1,1), d=(1,−1).

| Reading | v·c | v·d | Reading entropy on fair pair | Remaining entropy of an opposite target |
|---|---:|---:|---:|---:|
| Same answer | ±2 | 0 | 0 | 1 |
| Different answers | 0 | ±2 | 1 | 0 |

This table is my joint reading of [paired](../../../obelisk-v7/ObeliskV6/Analysis/Record/Perp.lean#L93), signs and [pair_bits](../../../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L29). It reconciles the apparent reversal. Orthogonality to the constant direction means balance. Orthogonality to the difference direction means blindness. For the fair opposite pair, H(reading)+H(target | reading)=1. For a panel use the entropy of the joint row, never the sum of the individual entropies. Ten duplicate separating readings still convey one bit.

## 2. The same witness survives through four definitions

Fix a record R, binary target b, and a pair x,y. The witness is

    R(x) = R(y),    b(x) ≠ b(y).

* [Record recovery](../../../obelisk-v7/ObeliskV6/Analysis/Record/Perp.lean#L37) fails exactly when such a pair exists. This part works for arbitrary target types. The double perpendicular consists of all questions constant on the hidden pairs.
* [Essentiality](../../../obelisk-v7/ObeliskV6/Analysis/Record/Perp.lean#L73) localizes the witness. Starting with successful recovery, deleting one essential reading exposes a pair on which that reading and the target both differ. This proves necessity relative to that menu. It gives no minimum over redesigned menus.
* [Finite signed logic](../../../obelisk-v7/ObeliskV6/Analysis/Record/Calculus.lean#L114) equates a collision with failure of derivability for finite S. Your [intervention at 3797](01a26848.md#L1013) matters. From the signed mark, [x ≠ (−1)^y x] = x AND y. With XOR and a true constant one can express the decoder. Finite support characterizes what a finite expression uses.
* [Panel entropy](../../../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L46) defines E via determination, then proves it is the greatest attainable conditional Shannon entropy over fair opposite-answer pairs, adjoining zero. The [decoder theorem](../../../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L66) calls the same fibre theorem. One collided pair suffices. No typical-input frequency is implied.

For an exact bit, the maximum over pairs retains precisely the yes/no question of recoverability. It deliberately forgets how many collisions there are, their probability under any other distribution and how much work would remove them.

## 3. The missing cost is already a definition

[SignCircuitCut](../../../obelisk-v7/ObeliskV6/Analysis/Information/SignCircuitCut.lean#L124) realizes the change operation through a commutator and then permits shared wires. [PanelCost](../../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L18) chooses w readings of one shared program. Only change gates are charged. The final decoder is arbitrary and free.

For positive width w and budget s, the order of choices is

    min over shared programs Q of cost ≤ s
        max over opposite target pairs (x,y)
            H(target | joint output of Q on the fair pair).

[minimum and threshold](../../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L84) prove that the value is 1 exactly below J_w and 0 from J_w onward. [one](../../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L128) proves J₁ equals AND cost. A unary decoder can only keep, flip or discard the bit. A wide free decoder changes the task. If all input bits may be passed through, the decoder can carry the entire target truth table.

A useful check on this order of choices is the identity record versus a constant record on the same balanced bit. Both see the same target entropy before reading. The first leaves zero and the second leaves one. More generally each budget-limited program may have its own bad pair. A single fixed pair defeating every program is a different assertion.

## 4. The original question becomes asymptotic

[Turn 4168](01a26848.md#L1126) came after the calculus discussion. On an infinite stream the individual coordinates distinguish every two streams. The property “ever true” still has no finite support, as [Limit](../../minimum-recovery/calculus/Limit.lean#L41) illustrates with a blank stream and a single spike. This is the exact distinction between using the entire record and using a finite expression.

[Asymptotic.escape](../../minimum-recovery/asymptotic/Asymptotic.lean#L55) lets the pair move. For an exhausting sequence of finite panels, each question must eventually be present forever. No nesting is required. When finite derivation fails, choose a collided opposite pair at each stage. Every fixed question eventually agrees on the sequence. Conversely any finite expression uses finitely many tests and therefore eventually agrees as well.

[escapes_iff and finite_iff_zero](../../../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L76) turn this into an exact dichotomy. One stage at zero suffices for finite derivability. Otherwise every stage has one bit left. With nonnested panels an early zero need not persist immediately, though finite support guarantees eventual zero.

[StandardComplexity](../../fundamental-9d56c052/lean/StandardComplexity.lean#L1415) identifies P with its asymptotic double annihilator. It proves P = NP iff their annihilators coincide. For a supplied NP-complete language and exhausting P panels it also proves equality iff some stage has E = 0. [The nonuniform counterpoint](../../fundamental-9d56c052/lean/StandardComplexity.lean#L1492) is explicit. Even arbitrary advice bits depending on length alone defeat countable exhaustion. There is no identical enumeration argument for P/poly.

[Cycle 7, lines 1255–1292](../../pnp-cycle7/StandaloneComplexityBridge.lean#L1255) already joins the programs. Under its NP membership and superpolynomial scalar cost or sign-class exclusion hypotheses it concludes all four results together. The language escapes P/poly, P differs from NP, an escaping sequence exists for that language, and every stage of every exhausting P panel leaves one bit for that language. The proof passes through nonmembership in P and finite support. It does not identify an individual circuit collision with a uniform sequence or establish the converse.

## 5. The boundary, force and memory branches

[December 13, turns 7901–8058](01a26fb9.md#L352) asked for the boundary to be put back into the explanation. The files distinguish three operations.

1. [FormEntropy](../../../obelisk-v7/ObeliskV6/Analysis/Information/FormEntropy.lean#L118) identifies the lateral boundary by equality of two entropy values under the stated profile hypotheses. Equality of two values need not maximize either. The curvature computation for its specified profile gives 1/2 away from degeneracy.
2. [OneBitBarrier](../../../obelisk-v7/ObeliskV6/Analysis/Information/OneBitBarrier.lean) distinguishes the fair law carrying a bit from the fold of a sure response paying a bit. A coherent path can have pure state and fair readout together.
3. [SupportCurvature](../../../obelisk-v7/ObeliskV6/Analysis/Record/SupportCurvature.lean#L13) takes a Boolean indicating whether the second reading is attainable. Under equal weight per distinct attainable reading the entropy in bits is 0 or 1 and the log-partition second derivative at zero is 0 or 1/4 respectively. Its [recovery theorem](../../../obelisk-v7/ObeliskV6/Analysis/Record/SupportCurvature.lean#L60) uses the same fibre criterion. The support bit enters the potential as an argument. Reading it back does not establish the cost of acquiring it.

A mixed target fibre has two attainable labels. If the labels are given equal weight, the support calculation agrees with the panel's worst-pair bit. This is a synthesis across the files. It requires equal weight on labels, not on all completions. A fibre with 99 negative completions and one positive completion has one worst-pair bit and only h₂(0.01) bits under uniform completion sampling.

[December 17, turn 11217](01a26fb9.md#L2131) reports 3ⁿ−n−1 for simultaneous affine readout of its entire continuation table. [UnifiedDots](../../fundamental-9d56c052/lean/UnifiedDots.lean#L267) applies the same recovery predicate to the target consisting of all future observations. A complete continuation record must distinguish histories whenever any future separates them. A single verdict may merge many of them. This is why the session's multi-output count cannot be assigned to the single verdict. I did not reverify that count here.

## Evidence boundary

The three local transcript files are selected user and final-answer messages extracted from raw rollouts by [read.py](read.py). Heading numbers are original rollout line numbers. Historical instructions and citations inside excerpts belong to those exchanges. [Audit.lean](Audit.lean) queried 21 existing declarations and their axioms using compiled imports, with no sorryAx reported. The curvature, memory, sign-circuit implementation and Cycle 7 source were read separately. No full rebuild, new separation result or literature-priority claim.
