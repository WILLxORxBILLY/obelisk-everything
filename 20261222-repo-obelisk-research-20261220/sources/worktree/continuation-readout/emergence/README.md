# When an encounter forces its own third action

[Lean proofs](Third.lean) · [Kernel output](lean.log) · [Independent finite checks](verify.py) · [Results](verify.log)

## Result

Two actors a,b can force both a shared third profile c and the unique action of c. Their actions need not be given by the same rule. Neither has to be told to move the other, respect a label permutation, or use an addition table. The decisive condition concerns which lost readings can be repaired. The result distinguishes an action determined by a comparison table from an action that physically occurs.

## Setting

Use any set of distinct comparison profiles with a symmetric Boolean comparison B and silent diagonal. A probe p asks a position x for B(x,p). Distinct profiles differ somewhere. There is no assumption of finiteness, a vector space, or even an operation combining positions. The proof uses XOR to denote disagreement of truth values.

For actor a let N(a) be the probes comparing positively with a. Let Q_a(x) keep the readings of x outside N(a), masking the rest. This is an audit of the given table. The actor is never instructed to delete anything.

Every recovery and minimum claim below uses [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean). The abbreviation Rec in the Lean file is its left side. A target is recoverable exactly when it is constant on equal readings. For a target position b the individual identification question is whether x equals b. For the whole table the target is x itself.

Call a critical if, for every p in N(a), the record (Q_a(x), B(x,p)) recovers x. Call an action F live at a if it preserves every pairwise comparison, fixes every position outside N(a), and changes at least one position. It need not be assumed surjective or involutive.

## Local derivation from two actions

Assume B(a,b)=1. Suppose a,b are critical and have live actions F,G respectively. No conditions are imposed on other actors.

1. If F moves u, then Q_a(u)=Q_a(Fu). Every probe retained by Q_a is fixed, and the comparison table is preserved. The recovery theorem therefore rules out recovering identity from Q_a. Each single restored positive probe repairs identity by criticality. A silent probe cannot help. Exactly one extra binary reading is necessary and sufficient. See Third.noQuiet and Third.minimum.
2. At **every** positive probe p, u and Fu must give opposite answers. Otherwise restoring p would leave two positions in one fibre. At every silent probe they agree. Thus B(Fu,p) equals B(u,p) XOR B(a,p). If a positive partner x stayed fixed, the answer at x would have to change and stay the same. Consequently every positive partner moves. For arbitrary x,p we have

       B(Fx,p) = B(x,p) XOR (B(a,x) AND B(a,p)).

   This is Third.forced. Involution follows by applying the formula twice. Distinct profiles give uniqueness. Nothing about a second action was needed for this step.
3. At the two endpoints the forced formulas give B(Fb,p) = B(a,p) XOR B(b,p) = B(Ga,p). Separation gives c = Fb = Ga. Testing at a and b shows c differs from both and compares positively with both. This is a shared result of the two directed actions. It is not a claim that both physical registers are simultaneously overwritten.
4. Conjugate G by F. Preservation of B and involution give exactly the same formula for FGF with actor Fb = c. Reversing the roles gives GFG with actor Ga = c. Uniqueness gives FGF = GFG on the whole table. Transport the repair test at b through the permutation F. The silent set, hidden probes, and every one-probe decoder condition transfer to c. Thus c is itself critical, FGF is live at c, and any live action at c agrees with FGF. See Third.reusable and Third.inheritance.
5. The composite F after G sends a to b, b to c and c to a. The third action exchanges a and b. No word of length zero, one or two in F and G exchanges both, as checked in Third.shortest. Three calls suffice and are necessary in that menu. This counts function compositions, not bits or elapsed time.

The same local argument now applies to the pairs b,c and c,a. No additional primitive for c is needed. The construction on these three labels closes. It does not entail indefinitely many new labels.

## Static converse

Third.characterization proves an equivalence for the entire table. Every positive pair a,b has a position c representing their disagreement on every probe if and only if both conditions below hold at every a.

* After masking N(a), every b in N(a) loses individual identifiability.
* Restoring any one probe in N(a) recovers the entire position.

For sufficiency, choose another position in b's fibre, which exists by the recovery theorem. The one-probe repairs force opposite answers everywhere inside N(a). Outside they agree. The alternative therefore represents exactly the disagreement, and is unique.

For necessity the representative itself witnesses the loss. To see why any one reading suffices, take two rows agreeing on the silent probes. If they agree at one active probe p they agree at every active neighbor q of p. Indeed the representative of p,q is silent at a because both p and q are active there. Agreement on this silent probe and at p gives agreement at q. For any active q not adjacent to p, the representative of a,p is active and adjacent to both p and q. Agreement therefore propagates in at most two steps. This is Third.linked and the proof of Third.characterization.

Third.actionCriterion proves a second equivalent test. Each position with a positive partner is critical and admits some live action. In the forward direction the actions are constructed as mathematical functions from the table. The converse uses only a change somewhere per active actor. The characterization does not prove that every table satisfies the tests.

## Why weaker premises fail

* Two positions with ordinary inequality have a positive comparison but no third position. This refutes unconditional emergence.
* Five mutually different positions admit the involutions F = (1 2)(3 4) and G = (0 3)(2 4). They fix their actors 0,1, preserve every comparison and move every positive partner. Yet F(1)=2 and G(0)=3. The repaired record for actor 0 and probe 1 collides on positions 2,3. By the recovery theorem this probe fails. See Third.split and Third.badRepair.
* Third.Six supplies a stronger static counterexample. Its six comparison rows, encoded with probe zero in the low bit, are 46,45,27,23,12,3. Every active target loses individual identifiability. A specially chosen single Boolean tag per actor restores all identities, and no tag at all fails, directly by the recovery theorem in Third.Six.exactBit. Yet hiding the positive probes of 0 gives position 2 the unique alternative 3, while doing the reverse gives 0 the unique alternative 1. No shared disagreement profile exists for this pair. The freedom to restore **any responding probe** matters.

## Concrete example and checks

Take the ten unordered pairs of five names. Two pairs compare positively if they share exactly one name. Acting by 12 exchanges the names 1 and 2 everywhere. Acting by 23 exchanges 2 and 3. Both directed encounters yield 13. Its action also exchanges 14 with 34 and 15 with 35. The response on these other positions is determined. The table lacks a silent row and has no assumed addition operation.

Run bash replay.sh in this folder with the existing adjacent v7 checkout. It uses Lean 4.36.0 and lean -j1 -DwarningAsError=true against the prebuilt recovery module, then runs the Python checker. The checker screened 22,101 labeled nonempty separated symmetric tables on two through six positions. It checked the exact characterization, enumerated all permitted actions on the passing small tables, and checked the ten-position example and the binary alternating tables in dimensions two, four and six.

## Relation to earlier work

The [silent witness argument](../../forced-third/README.md) uses an ambient alternating space. The [witness exchange study](../../witness-exchange/README.md) starts from two specified endpoints and derives a matching and braid identity. Here the actors are given and the moved endpoints are unknown. The proof derives the shared endpoint, identifies the action it can perform and transfers the same recovery condition to it. The [earlier routing study](../crossing/README.md) assumed conditional multiplication. The present result concerns comparison profiles. It makes no identification with a quaternionic lift or physical twist.
