# The two quarter turns: one condition, two operators (Dec 25)

Agent-written, 2026-12-25 (UTC). The Dec 22 synthesis: "The later Beal predictive-state minimum supplies a different route to a quarter turn. They are compatible, but the bridge identifying their measures and carriers is not yet proven." (Q258). Check: `../tools/bridge_check.py` (log beside it), exact fractions, 10 of 10 pass.

## The test

- **Beal's model:** states (a, b), one step (a, b) → (b, not a). The step is one cycle through all four states, so its only stationary law is uniform (derived; `../tools/one_premise_check.py` check 6 now solves for it). Using that law as the comparison's measure is a choice: Q234's source says "Both the invariant carrier and the comparison's physical/classical measure must be specified." (Q259). (corrected Dec 28, audit L1-47)
- **The operator route (Q234):** record P, signed answer T, J = 2P − I. When PTP = 0, (JT)² = −I on the minimal carrier.
- **Applied to Beal's model:** take the record as the current reading and the answer as the next reading, as a sign. The sign reading is supplied here. (corrected Dec 28, audit L1-48)

## What comes out (corrected after the third audit)

- **The operator route's condition holds.** With the current reading as record, the next reading as signed answer, and the step's stationary law (uniform) as the measure, PTP = 0: given the current reading, the next reading is evenly split. (corrected Dec 28, audit M4a-34) So the operator route applies to Beal's system with the step's stationary law (uniform) as the measure. (corrected Dec 28, audit L1-49) That is the "compatible" of Q258, made exact for this record.
- **The operator route's turn:** (JT)² = −I on all four functions; the minimal carrier is everything here. JT turns two planes: (constant, answer) and (record, record × answer).
- **Beal's step, acting on functions:** U⁴ = I, but U² ≠ −I. U turns one plane, (record, answer), sending the record to the answer and the answer to minus the record. It leaves the constant fixed and negates record × answer.
- **For this record they are not conjugate.** (JT)² = −I and U² ≠ −I, and conjugation keeps squares. Each is a quarter turn on its own plane, and the planes differ.

## Every record choice

There are 15 ways to split the four states into record classes. For the next reading as answer, 3 of them meet PTP = 0. Checked:
- For all 3, JT is not Beal's step in the state basis. The constant is a function of every record, JT sends it to minus the answer, and Beal's step fixes it.
- For the two nontrivial records, JT and U are not conjugate either ((JT)² = −I).
- For the trivial record (nothing recorded), JT and U have the same traces of all powers. Both have order 4 with four distinct eigenvalues, so they are conjugate: the same operator in some other coordinates. (Corrected: the first version said no record choice joins them.)

Within the operator route, JT sends a record function f to minus answer × f, which is the answer itself only when f = −1.

## So (my reading)

With a real record (the current reading), the two routes meet in one condition and one right angle, but they turn different planes. Beal's step turns the record into the answer; the operator route turns the constant into the answer. Only when nothing is recorded do the two coincide up to a change of coordinates. The other session's bridge 2 (`beal-pickup-20261223/NEW-RESULTS.md`, section 9) calls the quarter turn one object. That holds for the angle and, for the trivial record only, up to coordinates. It does not hold as an operator identity with a real record.

## Limits

- One model (Beal's two-reading record) and the next reading as the answer.
- The sign reading is supplied.
