# Can a relationship recognize its own transformation without a stored past?

**Yes, for a specified starting assignment of roles.** A comparison needed to try the two futures can carry the change of role. The original value of a different, initially unknown contact can then be recovered from the current graph. This works through arbitrarily many uses. Allowing either starting assignment produces an exact counterexample.

[Lean results](Probe.lean) · [Axiom report](probe.log) · [Checks](verify.log) · [Predecessor](../trial/Report.md)

## Question and inputs

The old record is the entire labeled contact graph at the end of the evaluation, including any response obtainable by a common later sequence of graph operations. The target is the original value of link 1–6 and whether it changed. “Recognize” means that the answer can be made into an actual condition for another interaction. The exposure of a bit is a mechanical fact. Its subjective interpretation is open.

The seven original charges are basis elements of a binary vector space. Their alternating bilinear form B gives the contacts. A scheduled actor u changes x to x + B(x,u)u. A missing contact idles. All steps are involutions. Contact graphs, charge decompositions and original states are different records. Only contacts are used by the mechanism.

Write z = 2, a = 5, b,c = the two alternatives 3 and 4 in chosen order, i = 1, s = 6, t = 0. The original fixed graph on 2 through 6 has edges 2–5, 3–5, 4–5 and all four links to 6. Vary the six links of 0 arbitrarily and the five remaining links of 1 independently. This gives 2,048 inputs in one role class. For the physical three-link report restrict to D = B(i,b) ⊕ B(i,c) = 1, leaving 1,024. Either starting value r = B(i,s) is admissible. No link is initialized with a copy of r.

The second role class interchanges labels 2 and 5 in the first. The forecast addresses, comparison law, allowed inputs, slot for the transfer, monitor addresses and interpretation of an open link are supplied. The two procedures are alternatives under test. H describes which was performed. No turn receives H as a data input. Selecting which procedure to run is outside the theorem.

## Why a reference is present

For either recipient j the proposed real path is a→j followed by j→z. Its rehearsal is a→z followed by j→z. Requiring both paths to have both contacts active is equivalent to

    B(j,a) = 1       B(z,a) = 1       B(z,j) = 0.

The first two conditions express the initial contacts. The second real turn needs B(z,j+a) = 1, forcing B(z,j) = 0. Conversely these values enable both paths. The distinctive pair of roles is part of this operational premise. The labels and the decision to require the two paths are supplied. [Exact equivalence](Probe.lean#L14)

Rehearsing puts vⱼ = z + a + j at z. The forecast pⱼ asks whether t interacts with this charge. When B(b,c) = 0, B(v_b,v_c) = 0. Thus both attempts can act on t without spoiling either prediction. The compact calculation makes the same change of t by conjugation, using only turns targeted at t. [Preceding identity](Trial.lean#L254)

## The same routine twice

For each j, do the following in the displayed order. Use j = 4 and then 3, or reverse the order.

| Stage | Explicit rehearsal | Compact calculation |
|---|---|---|
| Compute and partly undo | 5→2, j→2, 2→0, j→2 | 2→0, 5→0, j→0, 5→0 |
| Transfer | 2→j | 2→j |
| Complete | 5→2 | 2→0 |
| Monitor | Repeat 3→1, 4→1 three times | Repeat 3→1, 4→1 three times |

At transfer time the charge at 2 is z+a in the rehearsal and z in the compact calculation. The same proposed contact fires only in the rehearsal. In that case j becomes vⱼ. The charge at 2 is restored. The second block can run because its recipient is still untouched. After completion both recipients hold the actual candidate charges in the rehearsal. Each can interact with 0 precisely when the corresponding forecast is true. The compact calculation leaves the original recipients in place. [Transfer and forecast theorem](Probe.lean#L32)

Let E denote a contact after the two blocks, before reading. Then

    E₂₃ = E₂₄ = H                E₅₃ = E₅₄ = 1 ⊕ H
    E₁₆ = r ⊕ H·D                 E₁₃ ⊕ E₁₄ = D.

Consequently r = E₁₆ ⊕ E₂₃·(E₁₃ ⊕ E₁₄). For D = 1 the answer uses just E₁₆ and E₂₃. The inactive initial 2–3 contact was already required by the forecast paths. The previously unknown r was never copied to an isolated register. The cost is a change in which relationships remain active. Restoring all of them would remove the evidence.

## Why three rounds work

Write P for acting on 1 first by one recipient, then by the other. For linked sources the two transvections satisfy the braid identity and P³ is the identity. For unlinked sources they commute, P² is the identity and P³ = P. [Proofs](Probe.lean#L240)

In an explicit rehearsal the first transfer links the two recipients because B(v_b,c) = 1. The second unlinks them because B(v_b,v_c) = 0. The first three monitor rounds therefore cancel. The last three act as one pair. In the compact calculation the two pairs remain identical and unlinked, so all six rounds cancel.

The sign result requires B(v_b,s) = B(v_c,s) = 1, as in the seven-node family. The surviving response changes E₁₆ by B(i,v_b) ⊕ B(i,v_c) = D. Both candidate comparisons are still present. [General charge calculation](Probe.lean#L262) · [Reference equation](Probe.lean#L282)

**Exact repetition count within this family.** Use the same n rounds of the ordered pair after each transfer. For linked sources whose current comparisons are u and t and whose comparisons with 6 are both 1, a round sends (u,t,r) to (t,t⊕u,r⊕t). The two source comparisons recover after three rounds. Either other residue leaves an input-dependent addition to r. The second pair remains complementary when D = 1 because the first pair preserves the comparison with v_b + v_c. Each second-block round therefore flips r. The first phase must cancel for all inputs and the second must be odd. Precisely n ≡ 3 mod 6 works. Both orders have the same calculation after naming the first monitor source u. The three starting bits are free in this graph family. This is a result for a specified monitor rule, with no universal clock claim. [Lean residue proof](Probe.lean#L305) · [Counts 0 through 12](repeat.log)

## Making the answer operative

Apply 1→2, 3→1, 4→1, 6→1. Write t₀ = E₁₆ and u = E₁₂. Exactly one of the two middle encounters fires because D = 1. The first turn changes links 2–j to H ⊕ u E₁ⱼ and link 2–6 to 1 ⊕ u t₀. The middle turns leave 1–2 at H and 1–6 at 1 ⊕ t₀. The last turn leaves 1–2 at H ⊕ (1 ⊕ t₀)(1 ⊕ u t₀) = 1 ⊕ r. Thus the three new links read

| Open link | Meaning |
|---|---|
| 1–2 | The original 1–6 was off |
| 1–6 | The 1–6 contact at completion was off |
| 3–5 | The contact did not change |

These are three available physical encounters. The readout changes the state, and its four turns can be reversed. No observer needs to supply the original value. This particular readout uses the stated fixed comparisons with 6. [Finite readout](Probe.lean#L109) · [Full-graph replay](repeat.py)

## Collision, exact repair and timing

The original [collision](../trial/periodic_native.log) started from row masks (12,80,97,97,98,92,62) for rehearsal and (12,48,97,97,98,94,60) for compact calculation. Both ended at (80,48,96,96,99,94,61). The original 1–6 values were 1 and 0. Every common future observation of that graph agrees by determinism.

Directly by [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean), any supplement must distinguish the two histories. A single exposed bit E₂₃ suffices together with the old 1–6 reading. In the recurring graph family with D = 1, E₁₆ is the same as in the old schedule. The claim is a one-bit information cost. Other graph contacts can and do change. [Lower bound](Probe.lean#L131) · [Attaining decoder](Probe.lean#L157) · [Exact continuation test using ObeliskSearch.memory_iff](Probe.lean#L176) · [Local receipt](tag-receipt.json)

The timing control preserves the old trial schedule and old 2,3,4→1 monitoring. Try both 2→3 and 2→4 just before the last restoration, at main turn nine. These two turns write the same two candidate charges. Suppressing them or delaying them until after restoration reproduces the collision. For this schedule even one of those two transfers suffices for the complete labeled endpoint to identify the method. Inverting the known method recovers the start. A single transfer need not retain the same three-link readout. A separate attempt to use 6 as an extra store failed to keep the old subsequent access rule on the original input. [Controls](experiment.log)

## Recurrence and the critical binary count

Use the two-block protocol repeatedly. Insert no readout between uses, or reverse the four readout steps after each use. On every use z denotes the participant in {2,5} currently unlinked from both alternatives and a the linked one. This role convention is supplied. A rehearsal exchanges those roles and the compact procedure preserves them. The comparison graph stays inside the two role classes.

Let θₖ be the 2–3 contact at the end of use k, Lₖ the 1–6 contact, Hₖ the binary method used, and assume D = 1. At each use,

    θₖ₊₁ = θₖ ⊕ Hₖ₊₁
    Lₖ₊₁ = Lₖ ⊕ Hₖ₊₁.

The current parity Lₖ ⊕ θₖ is invariant. With θ₀ = 0 it is exactly the original L₀. The network preserves the starting reference while both of its physical carriers can change. [Induction in Lean](Probe.lean#L361)

For each fixed order and method, every transition from a 1,024-graph role class is a bijection onto the indicated 1,024-graph class. The [enumeration](recurrence.log) checks every image and absence of duplicates. Reversal gives the inverse once the method is specified. Iterating only rehearsals returns every one of the 2,048 graphs after exactly four uses, a finite result.

**Exact minimum.** For N ≥ 1 allow either method at every use, an arbitrary starting graph in class zero, known length and a fixed order. Read the entire final graph, with any common future continuation. Target the full ordered sequence of methods. The graph fixes its parity. Every one of the 2^(N−1) prefixes has exactly one possible last method, and inverting that word produces an admissible start for this very endpoint. The words are all different. Directly by Obelisk.recovery_iff_constant_on_fibres every extra record must distinguish the prefixes inside the same endpoint fibre. Saving the first N−1 choices attains the lower bound. The last is the observed phase XOR the saved parity. [Full fibre](Probe.lean#L382) · [Cardinality lower bound](Probe.lean#L398) · [Decoder](Probe.lean#L415)

The exponential is forced by independent admissible method choices, onto dynamics for each choice, and demanding the complete history. The original reference survives at constant cost. A known individual starting graph, restrictions on possible histories, or a different target change the counting problem.

## Where the reference fails

If the initial role assignment is unspecified, even a full final graph need not determine the old 1–6 contact. Rehearsing from (12,80,97,97,98,92,62) and computing compactly from the opposite role assignment (40,20,122,69,70,69,60) yield (80,20,122,68,71,68,61). Their starting 1–6 bits differ. By Obelisk.recovery_iff_constant_on_fibres at least two values are required, and the starting role bit suffices via the invariant. [Explicit counterexample](recurrence.log) · [General obstruction for onto maps](Probe.lean#L221)

This pins down the meaning of “without an independently preserved past.” A copy of the past is unnecessary. The original role convention is necessary for recovering its absolute orientation on this enlarged domain. Nothing derives a spontaneous schedule, a preferred direction of time, valence or experience.

## Evidence and reproducibility

- The earlier collision and adversarial cases were rerun in a copied directory with [replay.sh](replay.sh). All earlier checks matched. The separate Cone3D detailed balance control returned without error. No claim uses an entropy arrow, a positive-energy orientation, or reversible transport to infer the interaction law.
- [Probe.lean](Probe.lean) checks the alternating-form identities, finite contact recursions, decoder, continuation test and conditional arbitrary-length theorem. The concrete graph enumeration supplies the role-class hypotheses. The reduction from the graph to scalar contacts is derived above and independently replayed. The proof does not claim Lean verification of the Python interpreter.
- Each of the two protocols was checked on 8,192 runs, from 64 choices at 0, 32 remaining choices at 1, two methods and two orders. Half the inputs have D = 1. The [native engine](native.log) and [repeated protocol receipt](repeat.log) match the constituent masks and every graph row at 468 frames over the original pair and matched controls. The Python code supplies the scheduled words and derives active steps. Native comparison independently checks the composed charges. All requests were rerun with the expected SHA-256. The [visual test](display.log) checks 680 frames and all 1,023 histories displayed across lengths one through ten.
- Run `bash verify.sh` in this folder. The [verification log](verify.log) records Lean 4.36.0 checks, warnings treated as errors, and matched exact replays. No Lake builds are used.
