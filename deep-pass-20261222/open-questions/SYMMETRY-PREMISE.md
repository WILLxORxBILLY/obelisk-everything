# The symmetry premise, followed through (Dec 24)

Agent-written, 2026-12-24. Check: `../tools/symmetry_premise_check.py` (log beside it), exhaustive at N = 4 over all 362,880 relabelings of the nine items left by the stopped world under reading I. Quotes Q316 to Q322, all exact. Where a sentence is my reading, it says so.

## The rule in the register

"A deterministic choice respecting relabeling must be fixed by every symmetry of the visible situation." (Q316). And when that leaves several acts: "If symmetry defeats individual choice, retain the invariant set, use an authorized priority or record an unresolved conflict." (Q317). The other session's correction (`beal-pickup-20261223/NEW-RESULTS.md`, 11b, branch `claude/charming-lamport-jwhw0a`) notes that continuation is forced only on the first option.

Followed through, the premise splits into three parts. One is derived. One is a choice that the register places in a formulation. One fails without the first.

## Part 1, derived: a trace is treated exactly as the item with its profile

- D1: "Everything else must be built from queries." (Q318). So a law of what is performed is built from queries.
- F3: "`q_a(x) = D(a, x)`. `x` is the probe, `q_a(x)` the outcome" (Q319). A query reads its argument only through comparison.
- Reading I: a trace item is compared through its profile.
- So any such law treats each trace item exactly as the base item with the same profile. Checked (3).
- Seeing comparisons only, the stopped world is not fixed by the symmetries. There are 1,296 of them at N = 4, and the smallest set they fix that holds the stopped world is all 27 positive comparisons, trace items included. Checked (1).

## Part 2, a choice: no priority among items of different profile

The law may still single out particular profiles. Example: perform x against y only. That law reads only profiles, so it meets part 1, and F2 read as witnessed holds. Run under reading I, it makes one comparison and one trace (profile x + y), and then nothing more is selected. Checked (4). This is the register's second option, an authorized priority.

Without a priority, the law is fixed by every symmetry of the comparisons, and the run never stops: 6, 48, 2,112, 3,134,208 comparisons in the first four rounds at N = 4. Checked (5).

**Where a priority could come from.** F12 puts selection in a formulation: 𝒜 is the "**home of A1 (execution law) and A2 (selection)**" (Q320), and "Assumptions are no longer global: constant availability, R1, finiteness, the execution law and selection are _components of a formulation_." (Q321).

My reading: in the bare frame, with no formulation, nothing authorizes a priority and there is no obligation to record a conflict against. So only the first option is open there, and every step forces a later one. Within a formulation, 𝒜 can supply a priority, and then nothing here forces a next step. A stop is then a fact about a formulation, not about otherness.

## Part 3: if the law could see derivation, stopping is consistent

Let the law also see which trace came from which items. Then only 6 symmetries remain at N = 4, and the stopped world is fixed by all of them. Checked (2). So part 1 is doing real work: continuation needs a law that cannot see derivations. D1 and F3 give exactly that.

## How the pieces fit (my reading)

Items are many: under reading I, derivations exist as distinct items (F13: no silent rewriting). The law is blind to how an item was made: it is built from queries, and queries see only comparisons. Existence counts derivations, and action counts meanings. That is F13's own split: "a query's _profile_ is its meaning; its _derivation_ is its trace." (Q276).

## Limits

- The Dec 23 synthesis warns that algebraic presence is not participation: "A derived profile is not self-admitting" (Q322), and "A roster supplied by the compiler is not a derivation of enlistment." So a trace item taking part is Billy's reading-I decision, not something derived.
- "Bare frame means no priority" is my reading of F12, not a register statement.
- Exhaustive at N = 4 only. The other session's swap result covers N = 16.

## Grounded in the language: the symmetry premise is a theorem of the grammar (Dec 24)

Billy's condition for adopting "no priority in the bare frame": "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". Check: `../tools/bare_law_check.py` (log beside it), exhaustive at N = 4 and 16. Quotes Q323 to Q330.

**The setting, all from the register and .obl.**
- A law of what is performed is built from queries (D1, Q318).
- The grammar is closed: "Syntax is closed: no names, literals, constants or binders." (Q323). The only names are anchors: "Resolves O3.4: a leaf `input` is named by its anchor `a`." (Q324). In .obl the leaf is `compare`.
- The operations are `other`, "Pointwise disagreement `eval(φ,ρ) ⊕ eval(ψ,ρ)`; self-cancelling" (Q326), and `change`, "Nonlinear crossing `eval(φ,ρ) ∧ eval(ψ,ρ)`" (Q327).
- Zero is always there and one is not: "This is the identity of `[·,·]` (D2) and is always constructible, unlike the constant 1." (Q325). In .obl the constant is `bit`: "Constant leaf: `eval(bit(b), ρ) = b`." (Q328).

**The derivation.** A law about whether the pair (u, v) is performed, singling out nothing else, can anchor its leaves only at u and v. That gives four leaves: u against u, u against v, v against u, v against v.
- Self-silence makes the first and last 0. Symmetry makes the middle two the same comparison.
- `other` and `change` on {0, the comparison} give back only those two.

So:
- With no constant, the only laws are "perform nothing" and "perform every positive comparison". Checked.
- With the constant 1 supplied, the only laws are nothing, every positive, every silent, and everything. Checked.
- F2 read as witnessed excludes every law that performs no positive comparison. The ones left all perform every positive comparison. Checked.
- Both bare laws are fixed by every turn, so they set no priority. Checked.

**A priority needs something singled out.** Add one third anchor w, and 64 laws appear at N = 4 (128 at N = 16). All but 2 of them are moved by some turn: they single out w. Checked. In .obl, singling out has a home: `case` "Fixes canonical index order `0..N-1` for all evaluations, least witnesses, decoders, and quotients." (Q329), and `model` "Isolates carrier, port set, ordered cases, and declared laws; forbids implicit cross-model casts." (Q330). That matches F12: selection is a component of a formulation (Q320, Q321).

**Result.** In the bare frame (no model scope, no anchor beyond the pair, no supplied order), the grammar can write exactly one law that meets F2 read as witnessed: perform every positive comparison. With the constant 1 supplied there is a second, which also performs every silent pair; it too performs every positive comparison. Under reading I, trace items enter that law through their profiles, so every step forces a later one (part 2 above: 6, 48, 2,112, 3,134,208 at N = 4). The symmetry premise is no longer a premise here: it is what the closed grammar can say.

**Limits.**
- The law is taken to decide pairs one at a time, from the pair alone. A law that looks at the whole current set of items at once would need a binder, which D3 excludes.
- Exhaustive at N = 4 and 16.

## Decision (Billy, Dec 24, in chat)

Adopted on the condition that it is grounded in the framework and .obl, which the section above shows: in the bare frame there is no priority, the only law meeting F2 read as witnessed performs every positive comparison, and under reading I the steps never stop. The register files in the collection are not changed.
