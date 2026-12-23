# Obelisk algorithm run: <title>

Template. Agent-written, 2026-12-23. Fill every field. Delete nothing; write "none" where empty. See `ALGORITHM.md`, Part 4.

- Run by: <person or session>
- Date and time (UTC): <...>
- Order or question, exact words, with file and date: "<...>"

## 0. Grounding

- Words used (dictionary words in `code`): <...>
- Register items used (D1 to D7, F1 to F22): <...>
- Named results used, each with declaration, file and hypotheses: <...>
- Adjacent language (any other word, marked): <...>

## 1. Formulation (F12)

| Field | Content |
|---|---|
| X, cases, in fixed order `0..N-1` | <...> |
| S, readings (record) | <...> |
| Constant 1 declared? | yes / no |
| T, required answer | <...> |
| 𝒜, allowed constructions and interactions (A1 law, A2 selector if any) | <...> |
| C, cost: `other` 0, `change` 1 per distinct node; work bound for Unknown (steps or cases) | <...> |
| Repair measure: frozen supplement / re-encoding / fewest probes from menu <list> | <...> |
| Witness order: least pair, first index then second | <...> |
| E, required equality for any rewrite (F14) | <...> |

## 2. Premises, stripped (`CANON.md` question 1)

| Premise | Removed: does the conclusion survive? | If not: the case that breaks it |
|---|---|---|
| <...> | yes / no | <...> |

## 3. Test (`covers`)

- Result: Determined / Collision(i₀, j₀)
- If collision: cases i₀ and j₀, their shared record, their two answers: <...>

## 4. Force (`force`), per record value that matters

| Record value | Answer: Is / Isn't / Both / Neither / Unknown | Least witnesses | If Unknown: the bound that ran out |
|---|---|---|---|
| <...> | <...> | <...> | <...> |

## 5. Certificate

- `derive`: formula, or least twin: <...>
- `prove` / `refute` lines and their recorded evidence: <...>
- Lean or other checks: declaration, file, hypotheses, `#print axioms` output: <...>
- Receipts, and whether two runs matched: <...>

## 6. Repeat after composition (`reuse`, `compile`)

- Step or composition applied: <...>
- Test again: <...>

## 7. Report (four sections)

1. **What is forced.** <result, smallest premises, certificate>
2. **What is supplied.** <each premise, each collision witness, each choice>
3. **Minimum repair.** <measure; lower bound against every permitted rival; construction that meets it; where the added distinction could come from, or "the count does not say">
4. **Next irreducible reduction.** <the remaining implication, with quantifiers, and the obstruction that survives the repair>

## 8. Outcome

Prove / Reduce / Unify / Refute: <which, and the one-line statement>

## 9. Scope

- Exactly what is claimed, for which 𝓕, in which file: <...>
- What is not claimed: <...>
- Status of each claim: Lean / written / finite / refuted / open: <...>
