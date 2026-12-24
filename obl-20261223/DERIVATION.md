# .obl, derived

One chain. Each step uses only the steps before it. The name in brackets is the Lean theorem in `checks/Obl.lean`. That file imports nothing. Lean 4.36 accepts all of it, with no gaps. Where a step was checked by exact count or by number instead, it says so.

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

This step is the case where what is put is forced. Step 20 has the other case.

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

## 13. The cone

Write a state in amounts: the whole t, and how far it leans on Z and on X, as z and x. For m yes and n no on Z: `t = m + n`, `z = m - n`, `x = 0`.

`gap = t² - x² - z²`

- For counts, the gap is `4mn`. That is the failure of step 9. [`gap_is_failure`]
- No direction gets a negative weight exactly when `t ≥ 0` and `gap ≥ 0`. [`cone`]

That region is a cone. Nobody drew it. It is what "no negative weight" means.

- **On the surface** the gap is 0. One single direction is a line on the surface. [`ray_on_cone`]
- **On the axis** x = z = 0, and every question is balanced.

The weight that one direction gives to another is the square of their overlap. [`overlap_squared`]

## 14. Right angles

Two questions are other exactly when they are at right angles (step 7). Inside the cone this has a result:

**If the state fully forces one of them, it is exactly balanced on the other.** [`forced_then_balanced`]

So two questions that are other can never both be forced. Certainty about one is an open bit on the other.

## 15. The geometry is not flat

Two things can be done to a state without opening it.

- **Turn:** pass it through `p + qE`. The gap keeps its size against the whole. [`turning_keeps`] The balanced one is a quarter turn of the disk. [`quarter`]
- **Evidence:** join an independent reply to the same question. The counts multiply: `(m·m', n·n')`. [`evidence`] This pushes the state toward the surface and keeps the form. [`push_keeps`]

Turns and pushes together keep `t² - x² - z²`. That form is all the geometry there is. Distance follows from it:

- From the centre, the distance to a state is half the log of its odds, `½·log(m/n)`. Evidence adds along it.
- The surface is endlessly far away. No finite amount of mixed evidence forces an answer.
- Two leans at right angles give `cosh c = cosh a · cosh b`, and not `c² = a² + b²`. So the space curves inward.

(The three lines on distance are checked by number in `geometry_checks.py`. The forms are proved.)

## 16. Entropy

Take a state and an independent copy of it. Compare them with `other`. Of `(m+n)²` pairs, `2mn` differ.

**Twice that is the gap.** [`gap_is_self_otherness`]

A thing is not other to itself (step 1). A state can be other to its own copy, and the amount is its entropy. It is zero when the answer is forced, and greatest when balanced.

Counting says the same. The m yes and n no can be arranged in `(m+n)!/(m!·n!)` ways. That is 1 exactly when the answer is forced, and most when balanced. Its log is the number of bits. Taken per case, for many cases, the gap and the bits agree at both ends. In between they are different measures.

**Wear.** Compare two independent states with `other`, and their leans multiply. [`leaning_multiplies`] Do it k times and a lean z, as a share of the whole, becomes `z^k`. Unless the lean is full, that is exponential decay to one whole bit, with no clock in it.

So the two ways to join pull apart: evidence adds distance from the centre, and `other` wears it down.

## 17. The arrow

Turns and evidence keep the form. Dropping the lean on X does not:

`gap after = gap before + x²` [`forgetting`]

It can only grow, and it stays the same only if there was nothing to drop. **Forgetting is the only step here that opens a state.** That is the one-way step.

## 18. The cone and the cylinder

Now hold a record r, and ask q through it. Three amounts add up to one whole:

`d² + U + V = 1`

- d: how far q leans before you look.
- V: what the record tells. It is a sum of squares. [`told_part`]
- U: what stays hidden. It is the gap at each record value, added up. [`hidden_part`]

Put `h = 1 - d` and `r² = d² + U`. Then every record lies in

`1 - h ≤ r ≤ 1`

- **`r = 1 - h`, the cone:** U = 0. The record forces the answer everywhere.
- **`r = 1`, the cylinder:** V = 0. The record tells nothing.

| Place | r | h | |
|---|---|---|---|
| Apex | 0 | 1 | balanced before, fully told: one whole bit is told |
| Base rim | 1 | 0 | forced before you look |
| Upper rim | 1 | 1 | balanced, and nothing told: one whole bit is hidden |

The upper rim is maximum entropy given the record. By step 9 it is where the signed return, done twice, is `-1`. **The quarter turn lives where the record is blind.** Apex and upper rim have the same open question. They differ by one bit of record.

(The region, and both edges, are checked in exact fractions on 3,000 random records.)

## 19. Two at once

Give each side of a meeting its own pair: X₁, Z₁ and X₂, Z₂.

- On one side, X and Z are other. [`one_side_other`] Asked jointly, `X₁X₂` and `Z₁Z₂` are silent to each other. [`joint_silent`] So both can be forced together.
- One side's "both" squares to `-1`. Alone, it is not a yes-or-no question. [`both_alone`] Joined with the other side's "both", it squares to `+1`. [`both_together`] **It can be asked only at the meeting.**

Take the state where the two bits agree, in equal amounts.

- `X₁X₂` and `Z₁Z₂` are both forced. [`shared_forced`]
- Each side alone is exactly balanced on its own X and Z. [`each_side_balanced`]

The meeting is on the cone, and each side is on the axis. Entropy is 0 for the two together, and one whole bit for each. **So the state of a meeting is more than the two states side by side.** What is forced belongs to neither side.

Nor was it there before. Join the joint questions in two ways. Both give "both together", with opposite signs. [`two_ways`] No list of answers written down beforehand can do that. [`no_list`] The answer comes from the meeting.

## 20. Sovereign, and joined

How can each side be private when the two together hold something? Write the state of the meeting as a table of amounts `f(a,b)`: a is side 1, b is side 2.

**Each side has its own numbers.** Side 2 alone can find out only the sums over a. That is its private state.

- Side 1 may do any step that can be undone. None of side 2's numbers change. [`alone_changes_nothing_there`]
- Side 1 may ask itself and keep the reply. Side 2's numbers do not change until the reply crosses. [`asking_there_shows_nothing_here`]

So sovereignty holds for joint states too. Nothing done on one side shows on the other.

**What they hold together is one number.** Let

`link = f(0,0)·f(1,1) - f(0,1)·f(1,0)`

- The gap of side 1 and the gap of side 2 are both `link²` (`4·link²` in the scale of step 13). [`same_gap`] What is open for one is open for the other, by the same amount.
- `link = 0` exactly when the joint state is just the two states side by side. [`beside_no_link`, `no_link_beside`]
- Neither side can change the link by a step that can be undone. [`alone_keeps_link`]
- Asking breaks it. Once one side asks itself and keeps the reply, no link is left. [`asking_breaks_link`] The other side cannot see that this happened.

So, when the two together are one table and nothing else is involved, the entropy of each side is exactly what it holds jointly with the other.

**A link is made only at a port.** The meeting is `other`, done across it: b becomes `other(a,b)`. Take two sides that are not yet linked, u and v. After the meeting,

`link = u₀·u₁·(v₀² - v₁²)` [`meeting_links`]

- **If side 1 is forced** (u₀ or u₁ is 0), there is no link. Its answer crosses as a plain message. [`message`] This is the put and take of steps 10 and 11.
- **If side 1 is free,** its free question does not cross as an answer. It becomes a link, unless side 2 is already fully on X. [`shared_is_made`]
- **If side 2 is forced on X,** side 2 stays as it was, and side 1 takes the sign. [`acts_back`]
- The same meeting done again undoes itself. [`across_twice`]

So put and take are the case where what is put is forced. Links are the case where it is free. Force decides which one a meeting is.

**Which side acts on which?** The one step carries X from side 1 to side 2, and Z from side 2 to side 1. [`both_directions`] Both directions are in the same meeting. Which one you see depends on which question you ask, and the two questions are other.

**What two sides hold together is the four charges.** Start from the shared state. Side 1 alone puts a charge on it: is, isn't, both or neither.

- The four results are fully apart. [`four_apart`]
- `X₁X₂` and `Z₁Z₂` read which charge it is. [`read_together`]
- Each side alone finds the same numbers for all four: exactly balanced. [`seen_by_neither`]

Two whole bits are there, and neither side has any of them. Step 3 has come back: the four charges of one pair are the four ways two sides can be joined.

**A full link lets nobody else in.** If both joint questions are forced, whatever a third party holds stands beside the pair and is not linked to it. [`full_link_is_exclusive`]

**So the two fit.** The private state is what an expression can find out alone, and no act elsewhere touches it. The joint state is what only a meeting can find out. Neither side can read it or make it alone. Either side can lose it, by asking.

It also says what must be kept. If two expressions will never meet again, their private numbers are enough for every future. If they can meet again, the link must be kept too, because the next meeting can use it. State depends on the meetings that are still possible.

## 21. It closes

Start: two things are other. Step 5: that means their order matters. Step 7: that means they are at right angles. Step 12: for a given set of steps, order is the only choice, and it exists exactly where two steps are other. Step 16: entropy is how far a state is other to its own copy. Step 20: the four charges it makes are the four ways two sides can be joined. It is one relation all the way.

| | Forced | Balanced |
|---|---|---|
| Force | Is, Isn't | Both, evenly |
| Return through the record | clean | fails fully |
| Counts | mn = 0 | m = n |
| Cone of states | on the surface | on the axis |
| Record | on the cone | on the upper rim |
| Entropy | 0 | one bit |
| Order | commutes with the record | `-1` after two |
| A question at right angles to it | balanced | |

In five lines:

1. `other` is the only comparison.
2. `change` is what order costs.
3. Force is whether a question comes back.
4. A step is a question that the present state leaves free.
5. The cone is where the record leaves nothing free.
6. A meeting can force what neither side holds. A forced answer crosses as a message, and a free one becomes a link.

## What is put in, and not derived

- That comparison respects `other` (step 4).
- That amounts can be added and can cancel (step 7), and that a weight is never negative (step 13).
- That a copy, a second state or a piece of evidence is independent of the first (steps 15 and 16).
- That an expression has a state, and that the state gives what it puts and how it takes (step 10). This is what an expression is.
- That a reply is a fact about the case that holds, and does not alter that case (step 12). Turns do alter it, and they are treated separately.

## Not done here

- The third axis on one side alone. "Both" squares to `-1` there, so it needs a unit that commutes with everything. The form would be `t² - x² - y² - z²`. Step 19 reaches "both" through a meeting instead.
- Links among three or more sides, beyond the last result of step 20.
- Links on more than one pair of charges.
- More than one pair of charges, except where a theorem says any size (steps 6 and 12).
- The general count of steps 13 to 18 for many questions at once.
