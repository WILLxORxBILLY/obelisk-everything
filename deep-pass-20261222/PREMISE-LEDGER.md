# Premise ledger: what the deep pass's results rest on, and who supplied it (Dec 26)

Agent-written, 2026-12-26 (UTC). Billy: "Make sure everything being done is actually in adherence to obelisk and that some of these new clause sessions aren't sneaking in their own ... rules and paradigms".

Every premise the current results use is listed here, with its source:
- **R**: the register (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`), with its own tags kept;
- **B**: Billy's typed words (decisions and guidance);
- **S**: supplied by a session (an agent's choice or reading; not authoritative).

Billy's own rule: "my rule for you is that no rules unless i say there is a rule explicitly" (CLAUDE.md). So every S item is an assumption to be shown, not a rule.

## From the register (R)

| Premise | Where |
|---|---|
| U is the collection of available items | F1 |
| otherness is a symmetric yes/no table, nothing other to itself, some pair other | F2 |
| `other` is XOR; queries are trees of `other` | D2, D3 |
| four distinctions from a positive pair | F5 |
| meanings are the items' rows, a space of even rank; finite rank "must be assumed" unless U is finite | F7 |
| comparison extended bilinearly, alternating, nondegenerate | F8 |
| profile is meaning, derivation is trace | F13 |
| the turn T_a(x) = x + B(a,x)a | F18 |
| priorities, stops, laws that read history belong to a formulation | F12 (as read in SYMMETRY-PREMISE.md) |
| the Pauli table | F8 and F4 OF.3 only *propose* it ("background knowledge, not yet source-checked") |

## From Billy (B)

| Decision or guidance | His words |
|---|---|
| 1. F2's positivity is witnessed: a comparison with outcome 1 was performed | "Adopt that reading" |
| 2. Reading I: a performed trace is a new item with an old meaning | "Adopt reading I" |
| 3. No priority in the bare frame (P2) | "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". The grounding given does not meet that condition (audit, Dec 25); it stands as a premise. |
| 4. Selection reads the present state (P1) | "Present state only" |
| no clock | "there is no fucking clock" |
| method | "Follow the math and logic and theory and obelisk foundations, that is how we answer all questions" |
| authorship has no bearing; no rules unless he says so | CLAUDE.md |

## Supplied by sessions (S): used in the weights and families results

| # | Premise | Where used | Status |
|---|---|---|---|
| S1 | The process runs in rounds: each round performs every positive pair not yet performed, all at once | all process scripts | A session's choice of bookkeeping. Decisions 1 to 4 say every positive comparison is performed; they do not say in what grouping. Rounds are cuts by derivation depth, not a clock, but the grouping is chosen. Results about limits of shares depend on it. |
| S2 | Weights are counts of items per meaning | all weight results | A session's choice (earlier "my reading of Q316"). The register gives no measure. |
| S3 | One trace per performed pair (not two) | v66 on | A session's choice. It changes the one-qubit swing, not the equal-weight limits. |
| S4 | Each pair of items is performed once | all process scripts | A session's choice; nothing in B says a pair is not performed again. |
| S5 | A finite start | all | F7 says finite rank must be assumed; no B decision. |
| S6 | Shares follow the "newest items" map in the limit | v66 on | A derived method (valid asymptotically, audit I), not a premise, given S1 to S4. |
| S7 | Items read as Pauli operators; families as Lie algebras | v73 on | Interpretation only: the register proposes it, the Core builds it. As a proof tool it always exists (`lens_check.py`), so the bare-process theorems do not depend on it. Physics words (qubit, Casimir, free fermions) are names from outside mathematics, not Obelisk premises. |
| S8 | "Order of steps = order of what each step needs" | memory note on no clock; STATE | A session's reading added to Billy's "no clock"; the note's "how to apply" turns it into a rule he did not state. |
| S9 | "Records sit beside the comparison space" | memory note written by another session | A finding from a search of the sources, with a session-written "how to apply" rule. Not Billy's rule. |
| S10 | The record of a comparison composes with `other` (bilinearly) | v78 to v80 | Withdrawn after audit K. |
| S11 | Bare-process weight limits are asked from a "full start" or "every start" | weights work | The question is a session's; the register does not say weights should be asked about. |

## Outside paradigms named in the work

The Born rule, qubits, the Casimir, the Killing form, free fermions, thermalization (withdrawn), Pauli and Clifford groups. Each enters only as a mathematical tool or as a name for a structure that is already there in (V, B). None is a premise. Where the text says "my reading", it is a session's interpretation.

## What follows from this (my reading)

The bare frame's forced results rest on R and B alone: a step happens, there is no last step, reach is the positive closure, the families, partners per meaning (via a tool that always exists), and the loop theorem. The weights results add S1 to S5: rounds, counting items, one trace per pair, each pair once, finite start. They are theorems about the process as so defined, not consequences of the register and the decisions alone. If Billy wants weights to be Obelisk's own, S1 to S5 are what would need his decision or a derivation.
