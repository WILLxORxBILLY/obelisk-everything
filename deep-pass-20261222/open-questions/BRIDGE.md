# The two quarter turns: one condition, two operators (Dec 25)

Agent-written, 2026-12-25 (UTC). The Dec 22 synthesis: "The later Beal predictive-state minimum supplies a different route to a quarter turn. They are compatible, but the bridge identifying their measures and carriers is not yet proven." (Q258). Check: `../tools/bridge_check.py` (log beside it), exact fractions, 8 of 8 pass.

## The test

- **Beal's model:** states (a, b), one step (a, b) → (b, not a). The step is one cycle through all four states, so its only stationary law is uniform. That measure is derived here, not supplied.
- **The operator route (Q234):** record P, signed answer T, J = 2P − I. When PTP = 0, (JT)² = −I on the minimal carrier.
- **Applied to Beal's model:** take the record as the current reading and the answer as the next reading, as a sign. The sign reading is supplied (`ROOTS.md`).

## What comes out

- **The condition holds:** PTP = 0, since given the current reading the next reading is evenly split. So both routes apply to one and the same system, with Beal's own measure. That is the "compatible" of Q258, made exact.
- **The operator route's turn:** (JT)² = −I on all four functions; the minimal carrier is everything here. JT turns two planes: (constant, answer) and (record, record × answer).
- **Beal's step, acting on functions:** U⁴ = I, but U² ≠ −I. U turns one plane, (record, answer), sending the record to the answer and the answer to minus the record. It leaves the constant fixed and negates record × answer.
- **They are not one operator in any coordinates.** (JT)² = −I and U² ≠ −I, and a change of basis keeps squares.

## So (my reading)

The two routes agree on the condition: an answer evenly split by the record. Both then give a right angle. But they take it in different planes:
- Beal's step turns the record into the answer.
- The operator route turns the constant into the answer.

"The quarter turn is one object" holds for the angle and the condition, not for the operator. The other session's bridge 2 (branch `claude/charming-lamport-jwhw0a`, `beal-pickup-20261223/NEW-RESULTS.md` section 9) compares the one-step angle of the reading 0011; that is consistent with this. As an operator identity, the bridge does not hold.

## Limits

- One record choice (the current reading) and one model (Beal's two-reading record).
- The sign reading is supplied.

## Every record choice (Dec 25)

There are 15 ways to split Beal's four states into record classes. For the next reading as the answer, 3 of them meet PTP = 0, so the operator route applies. For none of them is JT equal to Beal's step, or even of the same square (check 9).

The general reason is one line. The constant function is always a function of the record. JT sends it to minus the answer, because the answer averages to zero within each class. Beal's step leaves the constant fixed. So the two never coincide, whatever the record. Within the operator route, JT sends a record function f to minus answer × f, never to the answer itself unless f is constant.
