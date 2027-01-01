# 24 · Separate resource accounts

![Allocation, execution, evidence](visual/ledger.svg)

## 1 · State at a quiescent boundary

| Retained quantity | Price | Access conditions |
|---|---|---|
| Installed packet | 8 original residents, 9 after J, 10 after W | Each grade needs 8 bits and its orientation 1 in this encoding. At peak this is 90 packed bits, including the current target. Rust stores four byte fields per occupied role. |
| Mutable Graph | 10 rows of 16 bits in Rust | The 45 above-diagonal comparisons are determined by the grades. Graph is updated and checked, never counted as independent history. |
| Residual controller only | 85 nodes, 116 accepted edges, peak 15 nodes per grade | Four extra bits at fixed grade if only the forward service is required. |
| Unlabelled recovery | 231 reached nodes, 230 tree edges, peak 59 per grade | Six extra bits over grade for the base code. Index and class are jointly packed. |
| Independent late errors, unknown starting orientation | 103 alternatives above one signed bank | Seven extra bits total, one byte in Rust. This **replaces** the six-bit code. No free sign register, terminal bit or previous actor. |
| Installation | 1 layout choice, ordered slots, five address bindings, two fixed entry schedules with their inverses, calibrated signed basis, stable comparison and exclusive update capability | These are program, wiring and access resources. The fixed slot labels are supplied. No search for their physical identity occurs. |

The bank choice is an explicit tag. Program and environment also include the comparison masks, address maps and finite command language. A direct listing of nine offered letters at three bits each costs 27 bits. Specifying one of 44 whole words needs at least six fixed bits if the caller stores an index. The test harness supplies a command sequence, two fault bits, a starting sign mask, a direction and calls for service. It retains a trace for testing. This data is external to the inverse API. A real drive still needs invocation, a pending request and a return opportunity. The ability to reach the next call is an assumption.

## 2 · Structural actions and observations

| Stage | Effective actions | Other obligations |
|---|---:|---|
| Birth J, silent 64, preparation | 7 | Two occupied parents at the birth, one exceptional write on their retained incidence, five positive turns |
| Birth W | 1 | The actual ordered X and A, both kept |
| Push | 8 | Nine invocations, including one admitted miss. One protected sample of the sign of $WA^{-1}$ at the last commitment |
| Diagnose and repair | 0–2 nonidentity corrections | Two later sign evaluations, two conditional correction sites even on a clean run |
| Pop | 8 | Nine inverse invocations, including one inverse of an admitted miss |
| Release W, reverse preparation and silent write, release J | 8 | Both releases verify current parents, true right inverses for the writes |
| Total | **32 plus 0–2** | Two additional stationary committed transfers. Exogenous fault injections are test interventions. |

The 24-action terminal reference protocol in the prior work restores the endpoint without requiring the eight productive inverse hits. Replaying the actual inverse history accounts for the extra eight here. The earlier 22-action temporal protocol omits W. A freely selected target would be a different optimization. These counts describe the attained schedule. They establish no universal structural-action minimum.

The independent-fault diagnostic takes three sign samples across time and emits two data bits in addition to the predictable $p$. A relative product uses an inverse and two binary products. Recovering the baseline uses another inverse and a product. The service also reads resident signs for actual signed execution and exposes signs in each returned event. These are extra accesses. Retaining diagnostics or demanding reconstruction of a fault after repair costs output storage. Reversal of the inhabitants does not reset a recorder outside the gate.

## 3 · The connection tariff

Adopt the directed partial-footprint menu of [Origin 73](pins/REPORT-73.md). At a single software request boundary count demand and egress separately and count an in-place register as one leg. Assume the response updates the same held resources under that boundary. The following table states exactly the grouping used by [the check](ledger.py).

| Operation | Windows | Legs per window | Payload legs |
|---|---:|---:|---:|
| Two births, silent pair of writes, ten installation turns | 14 | 4 | 28 |
| Two retirements | 2 | 5 | 6 |
| Ordinary gate step with actor, X, W and code | 17 | 6 | 68 |
| Last push additionally accesses A for the baseline | 1 | 7 | 5 |
| Diagnosis and corrections under a common loan on X, W, A and code | 1 | 6 | 4 |
| Total | **35** | **181 leg uses** | **111** |

A separate access to A is priced even if A is the actor. At an $n$-leg window, test implications on the used subset of the legs. Any leg with no outgoing implication admits a spurious singleton. A directed cycle of length $n$ forces every nonempty closed subset to be full. Thus 181 directed uses are sharp for these partitions, or 146 bidirectional uses by connected trees. [The exhaustive masks](evidence/costs.log) check this for sizes 3 through 7. Neither test excludes zero uses or repeated complete uses. Authority to commit a particular return once and disable its demand is separate. Rust supplies this at the service boundary. These are conditional physical interface prices, never a claim that the CPU performed 181 physical association tests.

For an example of a finer decomposition, replace the last seven-leg step by six legs plus a separate four-leg W,A sample. Split diagnosis into a five-leg relative read, a three-leg target sample and two three-leg corrections. If all intermediate answers and code logic remain internal, this adds four windows and eleven directed uses, reaching 39 windows and 192 uses. Exposed intermediate links, independently interruptible Graph or code writes, and a remote evaluator require separate protection. The CLI itself receives ten grade/sign pairs, one base code and only on push a label. That is 207 operand handoffs over 18 requests, plus the 18 returns, the model, invocation, status and file transport. This link is trusted as computation and checked against a separately computed Rust transition. It is outside the proposed physical leg tariff.

## 4 · Implementation footprint

Each successful return encodes letter, address, actor grade and sign, guard, old grade/sign/base, new grade/sign/base and held W grade/sign. With field widths $3,4,8,1,1,8,1,6,8,1,6,8,1$ this packet costs 56 packed bits, or 13 bytes in the Rust array. A separate success or error result distinguishes illegal commands. The 18 packets would cost 1,008 packed bits if archived verbatim. Their base indices are projections of the joint state. The protected terminal recoding takes place inside the service, using the same W. No packet is needed as a later inverse input.

A literal full program uses 2,734 integer leaves in its core controller tables. The push and pop template subsets use 2,041 and 1,271 leaves respectively. The full program also has terminal recoding arrays of lengths 59, 103 and 103, grade and chart constants, selected addresses, issuer literals and assertions. Rust stores the [231-row table](controller.tsv), maps and read-only program data. The table is generated once from the finite language. Expansion in prefixes can grow exponentially with a larger horizon. The small code theorem concerns retained distinctions, with no claim of a polynomial compiler for arbitrary history languages.

Counts from [the source audit](evidence/costs.log) cover assignment expressions, including verification work. The three terminal judgments are separate. Each ternary multiplication costs two binary products.

| Native form | Assignments | Pair comparisons | Turns / crossings / productions | Binary signed products | Inverses | Sign calls |
|---|---:|---:|---:|---:|---:|---:|
| Whole program, either layout | 611 | 439 | 10 / 18 / 2 | 126 | 19 | 85 |
| One occupied push template, before inserting pins | 36 | 98 | 0 / 1 / 0 | 2 | 0 | 4 |
| One pop template, before inserting pins | 34 | 98 | 0 / 1 / 0 | 2 | 1 | 4 |

Both positive productions are counted. The whole program uses 48 or 50 XOR calls and 621 indexed reads. Its 48,816 or 48,840 source bytes include 64 signed chart-building products from the eight declared axes. These counts are separate from running the step kernel 18 times. The latter repeats layout and grade checks, and reserializes the ten role values on each handoff. [The expanded-source audit](evidence/footprint.log) reports the minimum, maximum and sum by layout over the 352 runs per layout, including the inserted pins. Across the 18 CLI inputs there are 1,017 assignments, 1,764 comparisons and 72 sign calls. Total source traffic is 166,602–166,842 bytes on E and 168,538–168,759 bytes on U. Rust also computes the expected update, validates ranks and payloads and operates the structural stages outside those CLI executions. The harness, files, evaluator environment, process creation, emitted JSON and browser frames use extra space and time. No packed bound is a bound on the RAM of this implementation.

