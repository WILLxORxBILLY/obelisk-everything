# One premise: an expression continues as itself (Dec 24, first round)

Agent-written, 2026-12-24. Check: `../tools/one_premise_check.py`, log beside it (7 of 7 pass). Plain Python, brute force over every rule.

## The premise, in two parts

- **Identity:** a repeated question remains itself. Once a reading is shown, it is shown again at the next step at least once.
- **Continuation:** change never stops. Both readings keep coming back.

These are two of the three conditions under which the record already derives the crossing: "Require a repeated question to remain itself, reversibility in y at each x, and some change to a partner. Then necessarily" F(x,y) = x ⊕ s(x ⊕ y) (Q244). The .obl dictionary states the second as "Zero Idle State" (Q246).

## The model

The overnight Beal model: the record keeps the last few readings, and a fixed rule gives the next reading from the record. The two conditions are asked only of the paths that recur. Reachability, reversibility and minimum memory are not assumed.

## What comes out

1. A record of one reading cannot carry an expression: no rule meets both conditions.
2. With a record of two readings, exactly one rule of the 16 meets both: the next reading is "not the first". That is (a, b) → (b, not a), the quarter turn.
3. Its states form one cycle through all four pairs, 00 → 01 → 11 → 10 → 00. So reachability and reversibility come out; they are not put in. These are the two premises the overnight session left open (`q5-008`, `q6-017`).
4. Each condition alone is not enough: continuation alone leaves 4 rules, identity alone 8.
5. Minimum memory is not needed as a chosen principle here. The register defines state as "The state is the equivalence class of traces with identical observable futures:" (Q245). The shown word 0011… has exactly four future classes, so the state is the pair by that definition.
6. Weights: on the single cycle the only law that stays the same from step to step gives each pair 1/4. Then one reading leaves the next reading evenly split (1 bit, the condition under which the quarter turn appears, Q234), and two readings force it (0 bits).

## What is still not closed

- **The size of the record.** With three readings, 12 rules meet both conditions (periods 4, 5 and 6). So "two readings" does work: it is the smallest record that can carry an expression at all, since one cannot.
- **Occurrence.** Continuation is part of the premise. So this does not derive, from the bare primitives, that a step happens. It shows that if being an expression means identity plus continuation, then the turn, the order, reachability, reversibility, the state and the local weights all follow in this model. The countermodels against bare occurrence (`q6-001` to `q6-005`) stand.
- **Other routes not yet tied in.** The required handoff with 29 classes, the general weight theorems and the full algebra are different models. This round does not show that they follow from the premise.
