# Rung 1: claims to be checked by an independent reader (agent-written, 2026-11-11)

Numbers are from notes/rung1_main_results.txt (8 seeds), notes/rung1_holdout_results.txt (seeds 1-7)
and notes/rung1_variant_*.txt (3 seeds each). "AUC" = chance a random "figures" agent reads above a
random "does not" agent, readings within 0.005 treated as equal.

C1. Habit learners in a settled group do not answer what they observe: P_anywhere 0.000 in all_coord
    and all_coord_turb; 0.136 to 0.158 in unsettled groups (coord_contra, thin).
C2. Planners read 0.001 on P_anywhere in a never-disturbed settled group and 0.174 after a turbulent history.
C3. P_now, R, M, B_random cannot separate settled coordinators from indifferent agents (AUC 0.49 to 0.58,
    both families); P_anywhere and P_now separate contrarians and thin-group coordinators from indifferent
    (AUC 0.99 to 1.00).
C4. K_value_act reads settled coordinators at 0.64 to 0.69 and indifferent, private-goal and complier
    agents at about 0; it reads coordinators and contrarians in unsettled groups BELOW indifferent
    (AUC 0.10 to 0.24). I attribute this to the statistic (distance to baseline runs minus the spread
    among baseline runs), which goes negative when removing the payoff moves an agent toward
    patternless choice. Check whether that explanation is right.
C5. D tracks use of the group's name: private-goal agents whose private name is the group's read 0.81
    to 0.83, compliers 0.76 to 0.77, habit contrarians 0.002.
C6. R (records only, small outside pushes) is near useless: overall AUC 0.51 (habit), 0.61 (planners).
C7. The fixed combination P_anywhere + max(0, K_value_act) has overall AUC 0.94 in both families on the
    held-out seeds and 0.87 to 0.98 across the seven setting variants; behind an enforcer it is weak for
    habit learners (0.62 to 0.70 main; 0.41 to 1.00 across variants).
C8. Removing the enforcer: coordinators keep the name (0.98 before, 0.98 later); compliers fall to
    chance (0.93 before, 0.33 to 0.34 later). In the mixed group coordinators fall to 0.80 (habit) or
    0.93 (planners).
C9. Under takeover by 8 of 24, remaining coordinators' use of the original name falls from 0.98 to 0.03
    (habit) while K_value_act stays at 0.69; P_anywhere is about 0 throughout.
C10. Indifferent agents read within 0.002 of zero on every handle, on average.
C11. In the graded group the combination's rank agreement with the built-in share is 0.90 (habit) and
     0.82 (planners).
C12. The blindness of response handles to settled habit learners flips in two of eight settings: softer
     choice (tau 0.2: P_now AUC 1.00) and no constant term in the learning rule after a turbulent history
     (P_anywhere AUC 1.00).
