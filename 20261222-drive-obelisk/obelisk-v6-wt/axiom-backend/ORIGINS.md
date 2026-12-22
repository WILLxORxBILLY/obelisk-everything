# When did the six assumptions appear?

On December 10, 2026 two conversations used **P1 and P2 for different things**. One assistant response named directions and changes. The general theory used the labels for putting four distinctions on a line and making two exchanges projective. The results about changes appear in [C4–C6](../../obelisk-v6/THEORY.md#L252). Neither naming decision establishes the universal basis. See [the primary records and the later correction](EVIDENCE.md).

## The two exchanges

The [December 9 transcript](../../obelisk-v4/context/03-research/sources/gemini-2026-12-09-capsule/chat-A-combinatorial-foundations.md#L274) names the pairs. The [December 11 follow-up](codex://threads/01a267c5-5c63-7a83-9d43-d949105ef3ca) subsequently makes emergence of the dualities the goal.

| Pair | Action on the four names |
|---|---|
| is ↔ is not | [onIs](../../obelisk-v6/core/ObeliskV6/Bridges/DistinctionGroup.lean#L53) fixes both and neither. |
| neither ↔ both | [onBoth](../../obelisk-v6/core/ObeliskV6/Bridges/DistinctionGroup.lean#L59) fixes is and is not. |

The two permutations commute on the names. The minus sign concerns their [matrix representatives](../../obelisk-v6/core/ObeliskV6/Forms/HarmonicQuadruple.lean#L20). The [projective construction](../../obelisk-target/emergent-cone/frontier-conversation.md#L5504) adds a way to represent the exchanges. It [lists its four modeling choices](../../obelisk-target/emergent-cone/frontier-conversation.md#L6250).

## A construction for fixed directions

At 10:20 a.m. Chicago time on December 10 the user [asked for the foundation in formal terms](/Users/will/.claude/projects/-Users-will-Developer-obelisk-v6/04dc68fd-0b59-4ea9-9196-2cb362243faf.jsonl#L11882). The [answer in that session](/Users/will/.claude/projects/-Users-will-Developer-obelisk-v6/04dc68fd-0b59-4ea9-9196-2cb362243faf.jsonl#L11889) calls it “two primitives, one definition”.

1. **P1. Directions.** A direction is a nonzero vector in a two-dimensional space, up to multiplication by a nonzero scalar.
2. **P2. Changes.** A linear change is considered up to addition of a scalar multiple of the identity. Its traceless representative is A = M − tr(M) I/2.

A port is a direction [v] for which v ∧ Av = 0. Adding a scalar multiple of v to Av leaves this expression unchanged. [The construction](../../obelisk-target/emergent-cone/third-formulation.md#L7) and [the Lean implementation](../../obelisk-v6/core/ObeliskV6/Forms/Traceless.lean#L8) give the same incidence test.

The [real reconstruction](../../obelisk-target/emergent-cone/frontier-conversation.md#L7003) obtains the exterior, boundary, interior and apex from two, one, zero or all fixed directions. The rational Lean proof [requires a nonzero square for two rational ports](../../obelisk-v6/core/ObeliskV6/Forms/Traceless.lean#L186). It proves [the square law](../../obelisk-v6/core/ObeliskV6/Forms/Traceless.lean#L80) and [the shared-port characterization of the boundary](../../obelisk-v6/core/ObeliskV6/Forms/SharedPort.lean#L319).

This is also where the proof gives a precise limit. Multiplying A by any nonzero scalar preserves all its fixed directions. In particular A and −A have identical ports. Incidence alone cannot select an absolute scale or a preferred half. See [the original qualification](../../obelisk-target/emergent-cone/frontier-conversation.md#L7030) and [the two Lean theorems for the corresponding form](../../obelisk-v6/core/ObeliskV6/Bridges/OneForm.lean#L79).

## How the numbering diverged

All times below are Chicago time on December 10, 2026. The early times are Git author times for the cited v6 implementations.

| Time | Record |
|---|---|
| 2:18 a.m. | [HarmonicQuadruple](https://github.com/WILLxORxBILLY/obelisk-v6/blob/c6986d7e427e884dfe1a1a93133b99cf8bf25f02/ObeliskV6/Forms/HarmonicQuadruple.lean#L6-L12) assumes a line and projective exchanges. [BinaryForm](https://github.com/WILLxORxBILLY/obelisk-v6/blob/c6986d7e427e884dfe1a1a93133b99cf8bf25f02/ObeliskV6/Forms/BinaryForm.lean#L12-L14) adds positive mixtures and comparison. |
| 2:59 a.m. | [FormBoundary](https://github.com/WILLxORxBILLY/obelisk-v6/blob/6cb497850e64e487ccbf5748c0b5882e2cfb3156/ObeliskV6/Bridges/FormBoundary.lean#L11-L15) explicitly uses the chart r² = x² + z² to connect the form to the locked file. |
| 3:24 a.m. | [Traceless](https://github.com/WILLxORxBILLY/obelisk-v6/blob/45860bc918e197decb13855270678bd2e555a398/ObeliskV6/Forms/Traceless.lean#L8-L35) implements the alternative derivation from fixed directions. |
| 5:17 and 5:33 a.m. | [Hermitian](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a372d4119bf7e27fc10c3d72a41b43d2ac326dcc/core/ObeliskV6/Forms/Hermitian.lean#L6-L9) extends the scalars. [ManyCells](https://github.com/WILLxORxBILLY/obelisk-v6/blob/c0c22cd88ac7d387cefa15482e93fb8bc046c2db/core/ObeliskV6/Bridges/ManyCells.lean#L11-L20) uses products of copies. |
| 10:19–10:20 a.m. | [The reduction conversation](/Users/will/.claude/projects/-Users-will-Developer-obelisk-v6/04dc68fd-0b59-4ea9-9196-2cb362243faf.jsonl#L11861) names directions and changes P1 and P2. |
| 10:49–10:59 a.m. | [A separate conversation started a general-theory draft](/Users/will/.claude/projects/-Users-will-Developer-obelisk-v6/75f38321-8be2-4a1e-b2be-dd877115f779.jsonl#L12151) and [reported three routes](/Users/will/.claude/projects/-Users-will-Developer-obelisk-v6/75f38321-8be2-4a1e-b2be-dd877115f779.jsonl#L12296). The two session records share history through the [same 10:17 a.m. response](/Users/will/.claude/projects/-Users-will-Developer-obelisk-v6/04dc68fd-0b59-4ea9-9196-2cb362243faf.jsonl#L11800), also [present in the drafting session](/Users/will/.claude/projects/-Users-will-Developer-obelisk-v6/75f38321-8be2-4a1e-b2be-dd877115f779.jsonl#L11833). The 10:20 exchange is absent from that drafting history. |
| 7:26:55 p.m. | The original commit `a378ddb`, identified in [the cherry-pick message](https://github.com/WILLxORxBILLY/obelisk-v6/commit/0fa795a741ef7a19f4da2fafb5c7145c34b080f1), groups the projective route and its extensions as P1–P6. |
| 8:38:07 p.m. | [The cherry-pick on the history leading to main](https://github.com/WILLxORxBILLY/obelisk-v6/blob/0fa795a741ef7a19f4da2fafb5c7145c34b080f1/THEORY.md#L32-L57) records the six under “Axioms.” P1–P4 are for that proof of the main theorem. P5 and P6 extend it. |

Within this backend, bare P IDs refer to [the published System P](AXIOMS.md). The two original exchanges, the fixed-direction construction and System P have different inputs. No single pair has been verified here as sufficient for the entire proof library.
