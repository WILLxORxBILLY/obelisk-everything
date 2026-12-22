# December 8 and the proposed Obelisk language

**Start with an expression that can act, receive a reply and change its own state.** The December 8 implementation already did this. The new language contributes a way of asking which pieces of that state an implementation must retain. The signed-word operations implement a narrower family of transformations.

[Original instruction and actual write events](timeline.txt) · [First draft](first-draft.lean) · [Corrected source](replay/CoreInvariants.lean) · [Runnable comparison](pulse.ob) · [Lean obstruction](Probe.lean#L63)

## Which beginning?

Chicago local time, CST in December. The step times mark the logged start of each operation, to the second. The original session is Antigravity 8fc7aef0-d034-45b4-9da6-1729fc6a28e8. The [session print](../../../obelisk-v4/context/03-research/sources/downloads/new-project-gemini-v4-session-print.txt#L183) preserves the surrounding exchange. The [extraction](recover.py) reads the session database and recovers the first file contents directly from the tool argument.

| Time | Event |
|---|---|
| Dec 8, 6:00:50 pm · 149 | Will starts over from expressions that exist, compete and compose, with multiple causes of evolution. |
| 6:02:12 pm · 151 | “good. now lets make this compose and compile combinatorially. rigorous” |
| 6:45:17 pm · 153 | Will asks for a more abstract formulation of the physical energy analogy. |
| 7:08:29 pm · 159 | Will calls the invariants “the actual source code” and requests combinatorial, logical and geometric rigor. |
| 7:13:08 pm · 164 | First write of CoreInvariants.lean, 45,843 bytes. The filesystem records creation at 7:13:09.729 pm. |
| 7:13:16 and 7:14:44 pm | First two Lean invocations fail. Preserve that distinction when citing the draft. |
| 7:15:13 pm · 176 | First successful Lean invocation. More edits follow. |
| 7:16:55 and 7:17:00 pm | Final edit and successful check of the 55,792-byte checkpoint. |
| 7:18:20 pm · 188 | Exact rival controls pass. |
| Dec 9, 12:00:58 am | v4 commit b121260 captures the checked file byte for byte. |
| 3:44:32 am | [A report of the first 105-declaration number-free core](../../../obelisk-v4/context/03-research/sources/claude-theory-chat-2026-12-09/05-number-free-core-report.md) was pasted. This bounds the delivery time. The separate chat's original write time is unknown. |
| 11:59:22 am | v4 commit 392fc5b records the extended number-free core with 144 source declarations and 258 theorem constants including generated ones. |
| 10:02:47 pm | [Claude session line 2255](/Users/will/.claude/projects/-Users-will-Developer-obelisk-v4/ca8e5032-b7b6-4664-a7f4-8c495a1cc694.jsonl#L2255) writes the executable kernel files in the local Canonicle project. Commit ca2a2ca follows at 10:05:44 pm. [Origin](../../../canonicle/docs/origin.md) and byte comparison establish the exact core used. |

The earlier Lean work has a different scope. The [October 12 frozen import](https://github.com/WILLxORxBILLY/canonicle/tree/612b6bb0535e648d7f1bce84e0418ea529715fb4/oversight/research/obelisk/proofs) already contains six Lean files, including the [bounded scalar core](October.lean). The import is an upper bound on initial authorship. The v3 repository opened with Lean on November 22, v5 added its primitives December 4, and the present v7 Git lineage has a December 5 Lemma 0. The historical question answered to the second here is when the v4 combinatorial language was actually put into Lean.

## What to keep

| Question | December work | From-scratch prototype | Design consequence |
|---|---|---|---|
| What is an expression? | [A lens between two screens](first-draft.lean#L42) has private state, a forward action and a return update. | A signed word occupies a hole between two actions. | Use the lens as the general expression type. A word may be data inside it. |
| What is composition? | [Serial composition](first-draft.lean#L92) passes an action forward and a reply backward. It keeps both private states. Parallel composition is separate. | LWR multiplies a single word in order. | Give serial wiring, parallel placement and ordered multiplication different operators. |
| What is competition? | The [design discussion](../../../obelisk-v4/context/03-research/sources/downloads/new-project-gemini-v4-session-print.txt#L317) compares rival expressions on common boundaries. | compare asks whether future observations can distinguish two words. | Compare implementations on the same typed interface. A separator alone does not specify fitness, preference or elimination. |
| What must persist? | The two components retain their own states. The old code exhibits observable memory. | The compiler finds the smallest record for its admitted futures. | Keep identities and permissions stable while compressing private representations only where the interface licenses it. |
| What is the four-state value? | [Cell4](replay/number-free/lean/ObeliskCore_NumberFree.lean#L64) has two support bits, OR merge and commutative polarity multiplication. Its mirror swaps the rails. | XZ and ZX have opposite signs. The new dual exchanges generators and adjusts the phase. | Give the distinct operations distinct names. No decoder of Cell4.mul alone can reconstruct order. |
| What causes change? | The first design records multiple causes. Its [referee](replay/number-free/lean/CoreInvariants_RefereeWitnesses.lean#L1162) shows some assumptions were too weak to force the intended resource meanings. | Menus specify permitted actions. | Keep causes, eligibility and selection rules explicit. The old resource axioms alone cannot choose a winner. |
| What is geometry doing? | Order constrains which cells paste. Signed defects add. Opposite defects may cancel. | The site check and sign example are separate. | Preserve the direction of a path and its signed defect until the requested read is known. |
| When can a loop run? | The later number-free file defines guarded feedback and supplies failures of unrestricted feedback. | Repeating an already specified update is unambiguous. | An instantaneous cyclic wiring requires its own consistency rule. |

## The decisive comparison

In the [original pulse example](first-draft.lean#L646) both ports initially return zero. The current reply therefore loses information. A subsequent probe distinguishes all three reachable states.

| Private state | Reply to p0 | Reply to p1 |
|---|---:|---:|
| rest | 0 | 0 |
| primed0 | 0 | 1 |
| primed1 | −1 | 0 |

Three different reply pairs force at least three states. The table itself attains three. [Lean proves](Probe.lean#L20) that any record which can answer both next probes must be injective. This is a classical finite-state witness. Its historical name includes “quantum”, but the trace alone proves no specifically quantum effect.

The most revealing experiment is p1 alone versus four p0 probes followed by p1. The last replies are 0 and 1. For every width and every fixed pair L,R, four repetitions of W ↦ LWR return W exactly. The masks reset after two steps. The remaining phase increment is even and disappears after the next two. [Proof](Probe.lean#L63) · [Axiom log](proof.log)

Consequently **no assignment of p0 to one fixed two-sided word action can reproduce these replies using the word alone**, even if p1 may read an arbitrary integer function of that word. This scope excludes a separate controller, extra history, changing the action on each invocation or a new state-update primitive. A Boolean program with a register can implement the example. The obstruction concerns the restricted transition law.

The [separate experimental syntax](pulse.ob) implements the missing stateful update. [The interpreter](compare.py) checks every state and input against the original Lean code, minimizes the reachable deterministic machine and checks closure after compression. All six rows match, which gives agreement on every finite sequence by induction. A second comparison constructs a mirror feeding a latch from scratch and checks the actual December 9 diagram on every triple of private state, incoming action and returning reply. All 64 forward, return and successor triples agree. The test uses the full table, including inputs beyond the narrower certified domain. [Output](comparison.log)

This is a finite comparison harness, separate from the [signed compiler](../native/ob). It does not implement the whole v4 system. The history suggests placing the new compiler **inside** the original expression-and-wiring design. That would let one express the original behavior and then ask for the smallest representation preserving it.

## Checks

Run `sh run.sh` in this directory. The original archive is checked from an isolated copy using Lean 4.36.0, one file at a time and no Lake builds. [Six-file verification](verification.log) · [Nine original controls](controls.log) · [Six pulse transitions](actual.log#L36) · [64 diagram transitions](cells.log). The proof projects the December 8 update cases into a standalone definition to avoid a namespace conflict with the December 9 kernel. The comparison evaluates the actual unmodified December 8 declarations with an appended printer, and imports the cached December 9 kernel. The raw draft remains uncorrected.
