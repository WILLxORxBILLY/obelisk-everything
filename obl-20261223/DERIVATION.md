# .obl, derived

One chain. Each step uses only the steps before it. The name in brackets is the Lean theorem in `checks/Obl.lean`. That file imports nothing. Lean 4.36 accepts all of it, with no gaps.

`+` is XOR, `·` is AND.

## 1. Start

Two things are other: `D(a,b) = 1`. Otherness goes both ways, and a thing is not other to itself. That is all that is put in.

## 2. `other`

Compare two answers. The comparison goes both ways, is silent on itself, and is not always silent. Only one rule does this: XOR. So `other` is not chosen. [`other_is_forced`]

## 3. Is, isn't, both, neither

Ask the pair about itself.

| | against a | against b |
|---|---|---|
| a | 0 | 1 |
| b | 1 | 0 |
| a + b | 1 | 1 |
| a + a | 0 | 0 |

Four charges, closed under `other`. Nothing else can be made from the pair.

## 4. The comparison of charges

Let comparison respect `other`: `B(u+v, w) = B(u,w) + B(v,w)`. Then one pair that is other fixes the whole table:

`B(u,v) = u₁·v₂ + u₂·v₁` [`comparison_is_forced`]

## 5. `change`

Write each charge as a swap and a mark. To join u and v, move the mark of u past the swap of v. The price is `u₂·v₁`. That product is `change`.

- Join in one order: `u₂·v₁`. In the other order: `v₂·u₁`.
- Their XOR is `B(u,v)`. [`order_is_otherness`]

So `change` is what one order costs, and otherness is the difference between the two orders. **Two things are other exactly when their order matters.** Step 1 has come back as a result.

The charge of the joined step is the same in both orders. Only one sign differs, and only when the two are other. [`orders_differ_by_one_sign`]

## 6. The turn

`T_a(x) = x + B(a,x)·a`

- It undoes itself. [`turn_turn`]
- It keeps every comparison. [`turn_keeps`]
- When a and x are other, `T_a(x) = T_x(a)`: the same result whichever acts. [`same_result`]
- A turn passes through a turn: `T_a T_b = T_c T_a`, with `c = T_a(b)`. [`crossing`]
- On the four charges, a rule that adds no witness and keeps what is other can only be the turn, or nothing. [`idle_or_turn`]

## 7. Superposition

Give the swap X and the mark Z whole-number amounts. From step 5, `XZ = -ZX`. [`orders_differ_by_sign`]

- `(xX + zZ)² = x² + z²`. A sum of questions is again a question. [`superposed_question`]
- Two sums are other exactly when `x·u + z·w = 0`, at right angles. [`right_angles`]
- Let `E = XZ`. Then `E² = -1`. [`square_is_minus`]
- Pass Z through `p + qE`. The result is `(p² - q²)Z + 2pq·X`. [`pass_Z`]
- That is one question again, and not a mix, only if p = 0, q = 0, or p = ±q. [`balanced`]
- So the one true mix that carries questions to questions is `1 + E`. It takes Z to X, which is the turn. Twice, it takes Z to -Z. [`balanced_is_turn`]

The turn of step 6 is the equal sum of "no step" and "step".

## 8. The record and force

A record r answers q exactly when equal records give equal answers. [`recover_iff`]

At one record value, let m cases say yes and n say no.

| m | n | |
|---|---|---|
| > 0 | 0 | Is |
| 0 | > 0 | Isn't |
| > 0 | > 0 | Both |
| 0 | 0 | Neither |

There is always one answer, and only one. [`force_unique`]

## 9. Force and the sign are one measure

Ask q, keep only the record, ask q again. The return fails by

`(m + n)² - (m - n)² = 4mn` [`failure`]

- Zero exactly when the answer is forced. [`forced_iff`]
- Full exactly when m = n. [`balanced_iff`]

So Is and Isn't are the clean return. Balanced Both is the full failure, and there the signed return, done twice, is `-1` (`obl_checks.py`, exact fractions, 1,500 cases). That is the E of step 7. Force measures how far a state is from a quarter turn.

## 10. The expression

An expression has a state S, puts something on a port, and takes what comes back:

`put : S → Out`, `take : S → In → S`

- **Markovian.** Two pasts that leave the same state have the same future. [`present_is_enough`]
- "Same future" stays true after any reply, so it is itself a state. [`same_futures_step`]
- No record that is enough can keep less. [`least_state`]
- **The sign is in the state.** After one `1 + E`, the odds of the two starts are alike. After two, the starts are told apart. A rule on the odds alone takes alike to alike. [`odds_look_alike`, `difference_returns`, `odds_are_not_the_state`]

## 11. The meeting

Two expressions on one port. Each takes what the other puts.

Exchange one of them for any expression with the same future at the port. The other goes through exactly the same states, for any number of meetings. [`inside_stays_inside`]

So the inside never crosses. Only what is put on the port does.

## 12. The next step

An expression holds the set U of cases still open to it. A reply to q closes the cases that disagree.

**Which questions are steps?** Exactly the free ones. If U forces q, the reply changes nothing. If U leaves q at Both, every reply changes the state. [`step_iff_free`]

So the present state itself says which steps there are. Nothing outside it is needed.

**In what order?**

- Two questions: the order does not matter. Both orders leave the same state. [`questions_commute`] Asking again adds nothing. [`question_once`]
- Two turns: the order matters exactly when the two are other. [`order_matters_iff`]
- Two signed steps: the two orders give the same charge, and differ by one sign exactly when they are other. [`orders_differ_by_one_sign`]

So, for a given set of steps, order is a real choice only between steps that are other.

- Joined signed steps: the order leaves one sign, and step 10 puts that sign in the state.
- Turns: the two orders end in different places. The order is then a difference in what is done. It is fixed by the state of the expression that does it, because `put` is a function of S: one state, one next step.

**No selector is needed above the expressions.** Free or forced is read from the state. Order between silent steps changes nothing. Order between steps that are other is part of the state that makes them.

## 13. It closes

Step 1: two things are other. Step 5: that means their order matters. Step 12: for a given set of steps, order is the only choice, and it exists exactly where two steps are other. The start and the end are one statement.

In four lines:

1. `other` is the only comparison.
2. `change` is what order costs.
3. Force is whether a question comes back.
4. A step is a question that the present state leaves free.

## What is put in, and not derived

- That comparison respects `other` (step 4).
- That amounts can be added and can cancel (step 7).
- That an expression has a state, and that the state gives what it puts and how it takes (step 10). This is what an expression is.
- That a reply is a fact about the case that holds, and does not alter that case (step 12). Turns do alter it, and they are treated separately.
