# What the comparison table forgot

**Two things were conflated.** A table saying which charges distinguish one another supplies no rule for combining them. Even after a composition law has been supplied, its products in opposite orders can be different actions with the same comparison profile. These losses have different tests.

[Interactive experiment](index.html) · [Lean](Probe.lean) · [Axiom report](check.log) · [Native calculations](audit.log) · [Checked receipts](verify.log) · [Control replays](replay.log)

## Source check

The December 11 user messages include [“1. positivity exists” and “two alternatives”](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T19-01-57-01a267c5-5c63-7a83-9d43-d949105ef3ca.jsonl#L428), [“there exist fields”](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T19-27-28-01a267c5-5c63-7a83-9d43-d949105ef3ca_01a267dc-b8f1-7331-9085-714505a48737.jsonl#L9), the [two exchanges](</Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T19-27-28-01a267c5-5c63-7a83-9d43-d949105ef3ca_01a267dc-b8f1-7331-9085-714505a48737.jsonl#L136>), [“the dualities emerge”](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T19-27-28-01a267c5-5c63-7a83-9d43-d949105ef3ca_01a267dc-b8f1-7331-9085-714505a48737.jsonl#L260), and [“it is just charge and otherness” followed by “or does positivity imply that?”](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T19-27-28-01a267c5-5c63-7a83-9d43-d949105ef3ca_01a267dc-b8f1-7331-9085-714505a48737.jsonl#L304). A separate user turn says [“the axiom is the algebra. y = binary x sign”](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T21-24-50-01a267ee-2449-7160-a1e8-b336bef780db_01a26848-2f9d-7b00-b62b-1bb136fe2c57.jsonl#L1316). These messages do not identify all those statements as equivalent. I tested a possible algebraic reading. The hypotheses below are my choices.

The [earlier model](../README.md) supplied a completed binary comparison space, identified charges with identical rows, then asked how an actor changes a target. That adds structure to bare otherness and also omits the distinction between actions and their rows. The signed algebra of [BinarySign](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/BinarySign.lean) already retains a phase. The loss occurs in our translation to the comparison table, not throughout Obelisk.

## What follows if encounters compose?

Use a symmetric binary comparison B with false diagonal, separated rows and a representative of the disagreement of every two rows. Write a+b for that representative. This supplies a candidate, with no requirement that an interaction produce it. Include the zero row. Require that for each positive pair a,b there exists a different neighbor of a silent to b. The 15 active profiles satisfy this. The three active profiles fail it.

Suppose actions compose associatively. Take a positive comparison to mean that the two actions give different products in opposite orders. Demand that the **profile** of a product be recoverable from the two input profiles. On positives the result must be active and differ from the right input. The earlier copying rule meets these last two conditions.

[Descent](Probe.lean#L191) uses Obelisk.recovery_iff_constant_on_fibres. It gives an associative product m on profiles. Silent inputs commute. A probe commuting with both inputs commutes with their product by regrouping, so joint silence is inherited. No separate restriction on new witnesses is needed on this reading.

[The theorem](Probe.lean#L476) forces m(a,b) = a+b for **all pairs**. It assumes neither conservation, cancellation, agreement of both orders on positive profiles, a privileged first generative encounter, nor symmetry under all renamings. A separate [existing theorem](/Users/will/Developer/obelisk-v7/WALL.md#L24334) assumes full commutativity and covariance under all transvections and needs just one nonzero positive product. Our result trades those assumptions for local hypotheses. It does not subsume that theorem.

### Why a single copy is impossible

1. Confinement and motion leave a or a+b on a positive pair. Suppose ab=a. Regrouping a(ba) shows aa=a. Such an idempotent absorbs every positive neighbor on the right, since otherwise repeating a would fix a positive target.
2. For every neighbor x of a, xa is another idempotent adjacent to a. Distinct idempotents around a must see one another. If p and q were silent, (pa)q=p(aq) would give pq=p, and the reverse gives qp=q, contradicting commutation.
3. The extra neighbor condition now produces three pairwise positive idempotents a,b,c with c different from a+b. Take b to be the first neighbor product. Choose y positive to a, silent to b and different from b. Then c=ya works by the two output options.
4. Left multiplication by a+b exchanges a and b and fixes c. Left multiplication by a+c exchanges a and c and fixes b. Regrouping their composition requires a single profile t sending a to c and c to b. But at=a, so t and a cannot be silent. The only choices for t are c and a+c. These send c to c and a respectively. Neither sends it to b.
5. Thus every positive product is the row sum. Every square is silent to every probe. Regrouping then undoes a repeat on active targets. Applying these facts to each probe gives the full row formula, including silent products.

## The two dualities

For a positive pair a,b, read w by its two answers B(a,w), B(b,w). The four profiles a,b,aa,ab realize 01,10,00,11. Multiplication by the product ab complements both answers on **every** w. Hence 01 ↔ 10 and 00 ↔ 11. Calling those pairs “is / isn't” and “neither / both” is an interpretation. The pairing itself is derived. The two reference probes are supplied. No globally preferred pair is selected.

This uses total algebraic multiplication, including silent pairs. One possible directed update writes the product only on positive contacts and otherwise leaves the target alone. Under that additional identification, the update is forced to be x ↦ x + B(a,x)a. It preserves distinctions since applying the same update twice restores x. The second application sees the same contact bit because B(a,a) is zero. It cannot implement the entire complement in one step, since zero stays zero. Its associativity was never assumed. The earlier erasure result still stands for a free update.

## What the comparisons cannot recover

In the concrete model on 16 profiles each action also carries a Boolean sign. Multiply by adding masks and adding the two signs plus the crossing of the first Z mask with the second X mask modulo two. This convention attains the bound. It is not uniquely forced. The native calculation tests every signed triple.

| Question | Record | Exact extra information |
|---|---|---|
| Which product profile under the theorem? | Two ordered rows | None |
| Which actual product of a fixed positive pair taken in either order? | Resulting row | One bit |
| Which of 32 signed actions? | Its entire row | One bit in this model |
| Copy or multiply, under the two-law promise? | Both input rows | One comparison of output with actor |

The lower bounds and attaining refinements use [orderCost](Probe.lean#L248), [minSign](Probe.lean#L322) and [lawCost](Probe.lean#L370) directly against Obelisk.recovery_iff_constant_on_fibres. The order bit is a lower bound on distinct action values, not an extra observer or a stored history requirement. Future products followed only by row readings cannot detect the sign, since equal profiles are preserved under multiplication on either side. An action-sensitive observation requires a richer interface.

### Controls

* Keep the same signed states and the entire commutation test. Replace each positive product with the left input and keep silent products unchanged. The competitor fails associativity on 17,760 of 32,768 signed triples. On positive-sign 1,2,4 the two parenthesizations yield masks 5 and 1. This isolates regrouping under the other listed conditions.
* Shrink to the three active charges and zero. Use zero as identity and always take the first nonzero input. The product is associative, its noncommutation table is exact, and it copies on every positive pair. This isolates the extra neighborhood condition.
* Keep the full signed algebra unchanged and independently specify what is physically written at a contact. Either copying or multiplication is still possible. The premise identifying the written profile with the composite action remains substantive. No derivation of that premise from positivity or a bare relation is claimed.

Run `bash check.sh >check.log`, `bash replay.sh >replay.log`, `python3 -B audit.py >audit.log`, then `python3 -B verify.py >verify.log` here. The Lean check uses the earlier local Capacity and Generation objects and the shared read-only cache. The native launcher checks its own SHA-256. Each request contains the expected result digest. The local compiler checks the same finite repair questions. During this run its 15-second limit interrupted the last control replay. The [retry](resume.sh) checked all 11 local results and byte-compared the earlier outputs. See the end of the [log](replay.log). No priority claim is made.
