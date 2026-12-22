## 13. Can an encounter create the first difference?

**Follow-up to the linked [joint-record thread](codex://threads/01a2899b-5992-7090-a1d1-14c379c83d8a).** Its substantive answer came at 09:03 on December 18, after the 08:49:50 cutoff for the broader search. Its [last question](/Users/will/.codex/sessions/2026/12/18/rollout-2026-12-18T08-43-09-01a2899b-5992-7090-a1d1-14c379c83d8a.jsonl#L101) was “HAVEN'T WE BEEN HERE?” Yes. The earlier record includes both the obstruction and the comparison laws.

### What was already established

| Chicago time | Result |
|---|---|
| [Dec 17 · 05:38](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T21-25-02-01a26737-41e2-70f3-9efd-ef08cc89ff66_01a26848-5b1e-7181-b52f-a3ad7ed9d024.jsonl#L6078) | The parent conversation asks whether two charges can differ without ever expressing that difference in any relationship. |
| [08:29 · PARTICIPATION](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T20-58-29-01a26729-6475-7ff0-818c-8d816bf2cc13_01a26830-0c95-7083-b295-4e96d401fdb0.jsonl#L9785) | [Implicit.threshold](../participation-trace/implicit/Trace.lean#L99) already proves the fourth-witness criterion for **any** two different recipients of the same actor, even without equal initial profiles. The written edge count is 2(d−2) for degree d. |
| [08:40 · parent thread](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T21-25-02-01a26737-41e2-70f3-9efd-ef08cc89ff66_01a26848-5b1e-7181-b52f-a3ad7ed9d024.jsonl#L6934) | [Isolation](../encounter-bridge/Isolation.md#L34) explicitly describes the two initially identical leaves, their subsequent separation and the problem of addressing them if they had literally been collapsed. |
| [08:58 · PARTICIPATION](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T20-58-29-01a26729-6475-7ff0-818c-8d816bf2cc13_01a26830-0c95-7083-b295-4e96d401fdb0.jsonl#L10454) | [Roles.split](../participation-trace/exhaustion/Roles.lean#L55) and [Roles.unchanged](../participation-trace/exhaustion/Roles.lean#L81) give the two sides of the first-split test. |
| [Dec 18 · 04:00](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T20-58-29-01a26729-6475-7ff0-818c-8d816bf2cc13_01a26830-0c95-7083-b295-4e96d401fdb0.jsonl#L15329) | [Anonymous selection](../participation-trace/selector/README.md#L17) requires the endpoints of a uniquely selected directed contact to be fixed by every current symmetry. |
| [09:03 · linked fork](/Users/will/.codex/sessions/2026/12/18/rollout-2026-12-18T08-43-09-01a2899b-5992-7090-a1d1-14c379c83d8a.jsonl#L94) | [Silence.lean](../encounter-bridge/Silence.lean#L75) packages these statements as decoder conditions alongside collapse and stability. Its [log](../encounter-bridge/silence.log) lists twelve declarations. The final question about separate addressability was already present in Isolation. |

### A deterministic consequence can have no deterministic choice of cause

Start with AC and BC and no AB. A and B have identical comparison rows. C acting on A toggles AB. So does C acting on B. Both actions produce the same triangle on the same tracked positions.

**The outcome can be specified anonymously. The recipient cannot be selected uniquely from this graph alone.** Swapping A and B preserves the input. Any deterministic selector respecting relabeling must return a directed action fixed by that swap. Neither of the two candidate actions is fixed. But their common successor, the triangle, is fixed. A rule may specify that graph without naming a recipient. That does not establish that either individual action was executed. An extra premise is needed even to require one of the two actions to occur.

Add a fourth neighbor D of C. Acting on A now also toggles AD. Acting on B instead toggles BD. The two labeled outputs differ, so a reader with tracked positions can infer which action occurred. Exchanging A and B still identifies the two anonymous outputs. Adding D supplies a trace for the tracked observer, while leaving the original selection symmetry intact.

**Stronger consequence for the same update.** A deterministic policy that chooses one directed move from the current graph alone and respects relabeling can never split this initially equal pair in any finite number of steps. The transposition of A and B fixes the initial graph. It must fix both selected endpoints, so neither can be A or B. Their rows remain equal by Roles.unchanged. The transposition remains a symmetry and induction repeats. This deduction concerns an individual move selector, with no asymmetric starting memory. A bulk update, a relation of possible successors, or an externally supplied choice has different semantics.

### What this changes about the language

The compiler must keep separate the **number of occurrences**, their **current comparison roles**, the **actions a controller can select**, and the **evidence left by an actual choice**. One shared role can have two occupants. Keeping only one occupant destroys the three-position example. Keeping two occupants supplies multiplicity without giving an anonymous controller a way to select one by name.

For a fixed starting graph and a promised action by C on one of the two leaves, the final graph is determined in the degree-two example. The event identity costs one additional bit. If a program requests only the resulting graph, that bit is unnecessary. If it requests which of two tracked recipients was used, the bit is indispensable. If it must locally choose a specific recipient, a record of the later outcome cannot supply the missing prior choice.

[Internal identity](../minimum-recovery/intrinsic-identity/README.md#L7) and [birth and death of roles](../participation-trace/exhaustion/README.md#L13) already distinguish a relation from the multiplicity of its representatives. A difference never expressed so far can matter later. A difference invisible to every permitted common continuation has no operational test in that interface. Neither statement settles the existence of extra physical identities.
