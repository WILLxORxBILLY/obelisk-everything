# Common-shift proof

Run `python3 -B railproof/replay.py` from the study directory with Lean 4.36.0 on PATH. The driver builds [Signs](../lean/Signs.lean) and [Rail](Rail.lean) in fresh temporary storage and checks [eleven receipts](axioms.txt).

The kernel checks the actual E and U schedules, every installation guard and the selected addresses. The five actors are shifted by 63 and the address combinations yield 94 and 97. The remaining argument uses bilinearity and induction on the affine span. For every x in 128 + span(H) and either b, let y = x XOR b·63. Both shift detectors pair with y to give b. The two turns and XOR return mask b·63, hence decode x. The shifted actor and target preserve the hit in both orders. A hit toggles b while a miss leaves it alone. The last theorem covers arbitrary finite words of the five axes, including refusals.

These proofs concern grade values and given actions. They grant no port cast, event binding or autonomous issuance.
